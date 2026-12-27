(* ========================================================================= *)
(* Emit Julia source from the typed OCaml tree of inlined HOL Light.          *)
(* Source: jrh13/hol-light at 2363e2280b480f751c65f1f1975070b42eec37a2       *)
(* ========================================================================= *)

open Cmt_format
open Typedtree
open Asttypes
open Data_types

exception Gen_error of string * Location.t

let err loc msg = raise (Gen_error (msg, loc))
let loc_str loc =
  let p = loc.Location.loc_start in
  Printf.sprintf "%s:%d:%d" (Filename.basename p.Lexing.pos_fname) p.Lexing.pos_lnum (p.Lexing.pos_cnum - p.Lexing.pos_bol)

let basename loc = Filename.basename loc.Location.loc_start.Lexing.pos_fname

let uid_key (u : Shape.Uid.t) : string =
  match u with
  | Shape.Uid.Compilation_unit s -> "cu:" ^ s
  | Shape.Uid.Item { comp_unit; id; from } ->
      Printf.sprintf "item:%s:%d:%s" comp_unit id
        (match from with Unit_info.Intf -> "i" | Unit_info.Impl -> "m")
  | Shape.Uid.Local_opaque_item { comp_unit; id } ->
      Printf.sprintf "opaque:%s:%d" comp_unit id
  | Shape.Uid.Internal -> "internal"
  | Shape.Uid.Predef s -> "predef:" ^ s

let rec norm_path_flat p =
  match p with
  | Path.Pident id -> (Ident.unique_name id, Ident.name id)
  | Path.Pdot (q, s) -> let (h, n) = norm_path_flat q in (h, n ^ "." ^ s)
  | Path.Papply (a, b) ->
      let (h, n) = norm_path_flat a and (_, m) = norm_path_flat b in
      (h, n ^ "(" ^ m ^ ")")
  | Path.Pextra_ty (q, _) -> norm_path_flat q

let path_source_name p = snd (norm_path_flat p)
let ident_key id = Ident.unique_name id

(* ------------------------------------------------------------------------- *)
(* Generated identifier allocator                                             *)
(* ------------------------------------------------------------------------- *)

let counter = ref 0
let fresh prefix =
  incr counter;
  Printf.sprintf "_%s%d" prefix !counter

let sanitize_ident s =
  let b = Buffer.create (String.length s + 2) in
  String.iteri (fun i c ->
    if (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') ||
       (c >= '0' && c <= '9') || c = '_' then
      Buffer.add_char b c
    else Buffer.add_char b '_') s;
  let r = Buffer.contents b in
  if r = "" then "x" else r

let local_names = Hashtbl.create 4096
let jlocal id =
  let k = ident_key id in
  match Hashtbl.find_opt local_names k with
  | Some s -> s
  | None ->
      incr counter;
      let s = Printf.sprintf "l%d_%s" !counter (sanitize_ident (Ident.name id)) in
      Hashtbl.add local_names k s;
      s

let jtemp prefix =
  incr counter;
  Printf.sprintf "t%d_%s" !counter (sanitize_ident prefix)

(* ------------------------------------------------------------------------- *)
(* Type and constructor declarations discovered in the prepass                *)
(* ------------------------------------------------------------------------- *)

type ctor_info = {
  c_sym : string;
  c_tag : int;
  c_fields : int;
  c_const : bool;
  c_exn : bool;
  c_singleton : string option;
  c_is_list : bool;
  c_is_option : bool;
  c_is_unit : bool;
  c_is_bool : bool option;
}

type label_info = {
  l_rec_sym : string;
  l_pos : int;
  l_mut : bool;
  l_name : string;
}

let ctor_map : (string, ctor_info) Hashtbl.t = Hashtbl.create 512
let ctor_loc_map : (string, ctor_info) Hashtbl.t = Hashtbl.create 512
let label_map : (string, label_info) Hashtbl.t = Hashtbl.create 256
let type_defs_by_file : (string, string list ref) Hashtbl.t = Hashtbl.create 64

let loc_key (loc : Location.t) name =
  let p = loc.Location.loc_start in
  Printf.sprintf "%s:%d:%d:%s" (Filename.basename p.Lexing.pos_fname) p.Lexing.pos_lnum (p.Lexing.pos_cnum - p.Lexing.pos_bol) name

let add_type_def file code =
  let r = match Hashtbl.find_opt type_defs_by_file file with
    | Some r -> r
    | None -> let r = ref [] in Hashtbl.add type_defs_by_file file r; r in
  r := code :: !r

let is_fusion_file loc = basename loc = "fusion.ml"

(* Only lower types with a known runtime representation. In particular an
   OCaml arrow can be any callable object, and lists erase their element type.
   Use the identities introduced by [include Hol], never a bare type name. *)
let kernel_types = ref Ident.empty

let register_kernel_types signature =
  List.iter (function
    | Types.Sig_type (id, _, _, _) ->
        let ty = match Ident.name id with
          | "term" -> Some "Term"
          | "hol_type" -> Some "HolType"
          | "thm" -> Some "Theorem"
          | _ -> None in
        Option.iter (fun t -> kernel_types := Ident.add id t !kernel_types) ty
    | _ -> ()) signature

let primitive_types = Predef.[
  path_int, "Int"; path_char, "UInt8"; path_string, "String";
  path_float, "Float64"; path_bool, "Bool"; path_unit, "Nothing";
  path_list, "PList"; path_array, "MLArray"; path_bytes, "MLBytes"
]

let rec julia_type ty =
  match Types.get_desc ty with
  | Types.Tconstr (path, _, _) ->
      (match List.find_opt (fun (p, _) -> Path.same path p) primitive_types with
       | Some (_, t) -> Some t
       | None ->
           (match path with
            | Path.Pident id -> (try Some (Ident.find_same id !kernel_types) with Not_found -> None)
            | _ -> None))
  | Types.Ttuple fields ->
      let types = List.map (fun (_, t) ->
        Option.value ~default:"Any" (julia_type t)) fields in
      Some ("Tuple{" ^ String.concat ", " types ^ "}")
  | _ -> None

let typed_name name = function
  | None -> name
  | Some t -> name ^ "::" ^ t

let field_declarations types =
  List.mapi (fun i t ->
    typed_name (Printf.sprintf "f%d" (i+1)) (julia_type t.ctyp_type) ^ ";") types
  |> String.concat "\n    "

let ctor_descriptor_tag cd =
  match cd.Data_types.cstr_tag with
  | Data_types.Cstr_constant i -> `Const i
  | Data_types.Cstr_block i -> `Block i
  | Data_types.Cstr_unboxed -> `Unboxed
  | Data_types.Cstr_extension (_, const) -> `Ext const

let register_variant_type td =
  let loc = td.typ_loc in
  if is_fusion_file loc then () else begin
    let cds = match td.typ_kind with Ttype_variant cds -> cds | _ -> [] in
    let const_i = ref 0 and block_i = ref 0 in
    List.iter (fun cd ->
      let is_const = (match cd.cd_args with Typedtree.Cstr_tuple [] -> true | _ -> false) in
      let field_types = match cd.cd_args with
        | Typedtree.Cstr_tuple ts -> ts
        | Typedtree.Cstr_record lds -> List.map (fun ld -> ld.ld_type) lds in
      let nfields = List.length field_types in
      let tag = if is_const then (let i = !const_i in incr const_i; i)
                else (let i = !block_i in incr block_i; 1000000 + i) in
      let sym = fresh "C" in
      let singleton =
        if nfields = 0 then begin
          let s = fresh "Cs" in
          add_type_def (basename loc)
            (Printf.sprintf "struct %s end\nconst %s = %s()\nml_tag(::%s) = %d\nml_fields(::%s) = ()\n" sym s sym sym tag sym);
          Some s
        end else begin
          let fields = field_declarations field_types in
          let ftuple = "(" ^ String.concat ", " (List.init nfields (fun i -> Printf.sprintf "x.f%d" (i+1))) ^ ")" in
          add_type_def (basename loc)
            (Printf.sprintf "mutable struct %s\n    %s\nend\nml_tag(::%s) = %d\nml_fields(x::%s) = %s\n" sym fields sym tag sym ftuple);
          None
        end in
      let info = {
        c_sym = sym; c_tag = tag; c_fields = nfields; c_const = is_const;
        c_exn = false; c_singleton = singleton;
        c_is_list = false; c_is_option = false; c_is_unit = false; c_is_bool = None;
      } in
      Hashtbl.replace ctor_map (uid_key cd.cd_uid) info;
      Hashtbl.replace ctor_loc_map (loc_key cd.cd_loc (Ident.name cd.cd_id)) info;
      Hashtbl.replace ctor_loc_map (loc_key cd.cd_loc (Ident.name cd.cd_id)) info
    ) cds
  end

let register_record_type td =
  let loc = td.typ_loc in
  if is_fusion_file loc then () else begin
    let lds = match td.typ_kind with Ttype_record lds -> lds | _ -> [] in
    let sym = fresh "R" in
    let fields = field_declarations (List.map (fun ld -> ld.ld_type) lds) in
    let ftuple = "(" ^ String.concat ", " (List.init (List.length lds) (fun i -> Printf.sprintf "x.f%d" (i+1))) ^ ")" in
    let kw = "mutable struct" in
    add_type_def (basename loc)
      (Printf.sprintf "%s %s\n    %s\nend\nml_tag(::%s) = 0\nml_fields(x::%s) = %s\n" kw sym fields sym sym ftuple);
    List.iteri (fun i ld ->
      let li = { l_rec_sym = sym; l_pos = i; l_mut = ld.ld_mutable = Mutable;
                 l_name = Ident.name ld.ld_id } in
      Hashtbl.replace label_map (uid_key ld.ld_uid) li;
      Hashtbl.replace label_map (loc_key ld.ld_loc (Ident.name ld.ld_id)) li;
      (* Also register by record type path/name fallback later via loc *)
    ) lds
  end

let string_bytes_literal s =
  let n = String.length s in
  let simple = ref true in
  for i = 0 to n - 1 do
    let c = Char.code s.[i] in
    if (c < 32 && c <> 8 && c <> 9 && c <> 10 && c <> 13) || c >= 127 then simple := false
  done;
  if !simple then begin
    let b = Buffer.create (n + 2) in
    Buffer.add_char b '"';
    String.iter (fun ch ->
      match ch with
      | '\\' -> Buffer.add_string b "\\\\"
      | '"' -> Buffer.add_string b "\\\""
      | '$' -> Buffer.add_string b "\\$"
      | '\n' -> Buffer.add_string b "\\n"
      | '\t' -> Buffer.add_string b "\\t"
      | '\r' -> Buffer.add_string b "\\r"
      | '\b' -> Buffer.add_string b "\\b"
      | c -> Buffer.add_char b c) s;
    Buffer.add_char b '"';
    Buffer.contents b
  end else begin
    let codes = List.init n (fun i -> string_of_int (Char.code s.[i])) in
    "ml_string_from_bytes(UInt8[" ^ String.concat ", " codes ^ "])"
  end

let exn_counter = ref 0
let unify_exn_info : ctor_info option ref = ref None
let register_exception ec =
  let loc = ec.tyexn_loc in
  if is_fusion_file loc then () else begin
    let cons = ec.tyexn_constructor in
    let exn_name = Ident.name cons.ext_id in
    let (nfields, _) = match cons.ext_kind with
      | Text_decl (_, Typedtree.Cstr_tuple ts, _) -> (List.length ts, true)
      | Text_decl (_, Typedtree.Cstr_record lds, _) -> (List.length lds, true)
      | Text_rebind _ -> (0, false) in
    match exn_name, !unify_exn_info with
    | "Unify", Some existing ->
        Hashtbl.replace ctor_map (uid_key cons.ext_type.ext_uid) existing;
        Hashtbl.replace ctor_loc_map (loc_key cons.ext_loc (Ident.name cons.ext_id)) existing
    | _ ->
        let i = !exn_counter in incr exn_counter;
        let tag = 1000000 + i in
        let sym = fresh "E" in
        let name_method =
          Printf.sprintf "ml_exn_name(::%s) = %s\n" sym (string_bytes_literal exn_name) in
        let singleton =
          if nfields = 0 then begin
            let s = fresh "Es" in
            add_type_def (basename loc)
              (Printf.sprintf "struct %s <: MLException end\nconst %s = %s()\nml_tag(::%s) = %d\nml_fields(::%s) = ()\n%s" sym s sym sym tag sym name_method);
            Some s
          end else begin
            let fields = String.concat "\n    " (List.init nfields (fun k -> Printf.sprintf "f%d;" (k+1))) in
            let ftuple = "(" ^ String.concat ", " (List.init nfields (fun k -> Printf.sprintf "x.f%d" (k+1))) ^ ")" in
            add_type_def (basename loc)
              (Printf.sprintf "mutable struct %s <: MLException\n    %s\nend\nml_tag(::%s) = %d\nml_fields(x::%s) = %s\n%s" sym fields sym tag sym ftuple name_method);
            None
          end in
        let info = {
          c_sym = sym; c_tag = tag; c_fields = nfields; c_const = nfields = 0;
          c_exn = true; c_singleton = singleton;
          c_is_list = false; c_is_option = false; c_is_unit = false; c_is_bool = None;
        } in
        if exn_name = "Unify" then unify_exn_info := Some info;
        Hashtbl.replace ctor_map (uid_key cons.ext_type.ext_uid) info;
        Hashtbl.replace ctor_loc_map (loc_key cons.ext_loc (Ident.name cons.ext_id)) info
  end

(* Prepass over all declarations, including local modules inside expressions. *)
let rec prepass_structure_items items =
  List.iter (fun it ->
    match it.str_desc with
    | Tstr_type (_, decls) -> List.iter (fun td ->
        match td.typ_kind with
        | Ttype_variant _ -> register_variant_type td
        | Ttype_record _ -> register_record_type td
        | _ -> ()) decls
    | Tstr_exception ec -> register_exception ec
    | Tstr_module mb -> prepass_module mb.mb_expr
    | Tstr_recmodule mbs -> List.iter (fun mb -> prepass_module mb.mb_expr) mbs
    | Tstr_include inc ->
        if is_fusion_file it.str_loc then register_kernel_types inc.incl_type;
        prepass_module inc.incl_mod
    | Tstr_value (_, vbs) -> List.iter (fun vb -> prepass_expr vb.vb_expr) vbs
    | Tstr_eval (e, _) -> prepass_expr e
    | _ -> ()) items
and prepass_module m =
  match m.mod_desc with
  | Tmod_structure s -> prepass_structure_items s.str_items
  | Tmod_functor (_, b) -> prepass_module b
  | Tmod_apply (a, b, _) -> prepass_module a; prepass_module b
  | Tmod_apply_unit a -> prepass_module a
  | Tmod_constraint (a, _, _, _) -> prepass_module a
  | Tmod_ident _ | Tmod_unpack _ -> ()
and prepass_expr e =
  begin match e.exp_desc with
  | Texp_let (_, vbs, body) -> List.iter (fun vb -> prepass_expr vb.vb_expr) vbs; prepass_expr body
  | Texp_function (params, body) ->
      List.iter (fun fp -> match fp.fp_kind with
        | Tparam_pat _ -> ()
        | Tparam_optional_default (_, x) -> prepass_expr x) params;
      (match body with Tfunction_body x -> prepass_expr x
       | Tfunction_cases { cases; _ } -> List.iter prepass_case cases)
  | Texp_apply (f, args) -> prepass_expr f; List.iter (function (_, Arg x) -> prepass_expr x | _ -> ()) args
  | Texp_match (x, ccases, vcases, _) ->
      prepass_expr x;
      List.iter (fun c -> Option.iter prepass_expr c.c_guard; prepass_expr c.c_rhs) ccases;
      List.iter prepass_case vcases
  | Texp_try (x, cases, _) -> prepass_expr x; List.iter prepass_case cases
  | Texp_tuple xs -> List.iter (fun (_, x) -> prepass_expr x) xs
  | Texp_construct (_, _, xs) -> List.iter prepass_expr xs
  | Texp_record { fields; extended_expression; _ } ->
      Array.iter (fun ((_ld : Data_types.label_description), def) -> match def with
        | Kept _ -> () | Overridden (_, x) -> prepass_expr x) fields;
      Option.iter prepass_expr extended_expression
  | Texp_field (x, _, _) -> prepass_expr x
  | Texp_setfield (x, _, _, y) -> prepass_expr x; prepass_expr y
  | Texp_array (_, xs) -> List.iter prepass_expr xs
  | Texp_ifthenelse (a, b, c) -> prepass_expr a; prepass_expr b; Option.iter prepass_expr c
  | Texp_sequence (a, b) -> prepass_expr a; prepass_expr b
  | Texp_while (a, b) -> prepass_expr a; prepass_expr b
  | Texp_for (_, _, a, b, _, c) -> prepass_expr a; prepass_expr b; prepass_expr c
  | Texp_assert (x, _) -> prepass_expr x
  | Texp_lazy x -> prepass_expr x
  | Texp_struct_item (it, x) ->
      (match it.str_desc with
       | Tstr_module mb -> prepass_module mb.mb_expr
       | Tstr_open od -> prepass_module od.open_expr
       | Tstr_type (_, decls) -> List.iter (fun td ->
           match td.typ_kind with
           | Ttype_variant _ -> register_variant_type td
           | Ttype_record _ -> register_record_type td
           | _ -> ()) decls
       | Tstr_exception ec -> register_exception ec
       | _ -> ());
      prepass_expr x
  | Texp_ident _ | Texp_constant _ | Texp_unreachable -> ()
  | _ -> ()
  end
and prepass_case c =
  prepass_expr c.c_rhs; Option.iter prepass_expr c.c_guard

(* ------------------------------------------------------------------------- *)
(* Module environment and name resolution                                     *)
(* ------------------------------------------------------------------------- *)

type binding =
  | BGen of string * int option
  | BLocal of string * int option
  | BExpr of string * int option
  | BExt of string
  | BKernel of string * int option

type mod_value =
  | MVInternal of module_info
  | MVExternal of string
  | MVFunctor of functor_def
  | MVKernel

and module_info = {
  mutable members : (string, binding) Hashtbl.t;
  mutable submods : (string, mod_value) Hashtbl.t;
  mutable runtime_obj : string option;
}

and functor_def = {
  fd_param : Ident.t option;
  fd_body : module_expr;
  fd_subst : (string, binding) Hashtbl.t;
  fd_mods : (string, mod_value) Hashtbl.t;
  fd_loc : Location.t;
}

let new_module_info () =
  { members = Hashtbl.create 32; submods = Hashtbl.create 8; runtime_obj = None }

let global_idents : (string, binding) Hashtbl.t = Hashtbl.create 16384
let global_mods : (string, mod_value) Hashtbl.t = Hashtbl.create 512

let root_module = new_module_info ()
let external_prefixes = ["Stdlib"; "CamlinternalFormatBasics"; "Bignum"; "Hol_loader"]

let external_module_of_ident id =
  let n = Ident.name id in
  if List.mem n external_prefixes && not (Hashtbl.mem global_mods (ident_key id)) then
    Some (MVExternal n)
  else None

type compile_ctx = {
  out : Buffer.t;
  ind : int;
  locals : (string, binding) Hashtbl.t;
  subst_values : (string, binding) Hashtbl.t;
  mod_subst : (string, mod_value) Hashtbl.t;
  dynamic : bool;
  local_context : bool;
}

let copy_ctx ?out ?(ind_delta = 0) ctx =
  { ctx with
    out = (match out with Some b -> b | None -> Buffer.create 256);
    ind = ctx.ind + ind_delta;
    locals = Hashtbl.copy ctx.locals }

let emit_line ctx s =
  Buffer.add_string ctx.out (String.make (ctx.ind * 4) ' ');
  Buffer.add_string ctx.out s;
  Buffer.add_char ctx.out '\n'

let emit_raw ctx s =
  Buffer.add_string ctx.out s

let emit_line_multi ctx s =
  if String.contains s '\n' then begin
    Buffer.add_string ctx.out (String.make (ctx.ind * 4) ' ');
    Buffer.add_string ctx.out s;
    Buffer.add_char ctx.out '\n'
  end else emit_line ctx s

let append_ctx parent sub =
  Buffer.add_string parent.out (Buffer.contents sub.out)

let bind_value ctx id b =
  let k = ident_key id in
  if ctx.local_context then Hashtbl.replace ctx.locals k b
  else if ctx.dynamic then Hashtbl.replace ctx.subst_values k b
  else Hashtbl.replace global_idents k b

let bind_module ctx id mv =
  let k = ident_key id in
  if ctx.local_context || ctx.dynamic then Hashtbl.replace ctx.mod_subst k mv
  else Hashtbl.replace global_mods k mv

let lookup_ident_binding ctx id =
  let k = ident_key id in
  match Hashtbl.find_opt ctx.locals k with
  | Some b -> Some b
  | None ->
      match Hashtbl.find_opt ctx.subst_values k with
      | Some b -> Some b
      | None -> Hashtbl.find_opt global_idents k

(* External runtime mapping is defined below; forward reference. *)
let ext_spec_ref : (string -> (string * int * bool) option * string option) ref =
  ref (fun key -> err Location.none ("no external mapping installed for " ^ key))

let resolve_module_path ctx p =
  let rec go p =
    match p with
    | Path.Pident id ->
        let k = ident_key id in
        (match Hashtbl.find_opt ctx.mod_subst k with
         | Some mv -> mv
         | None ->
             match Hashtbl.find_opt global_mods k with
             | Some mv -> mv
             | None ->
                 match external_module_of_ident id with
                 | Some mv -> mv
                 | None -> MVExternal (Ident.name id))
    | Path.Pdot (q, s) ->
        (match go q with
         | MVExternal prefix -> MVExternal (prefix ^ "." ^ s)
         | MVInternal info ->
             (match Hashtbl.find_opt info.submods s with
              | Some mv -> mv
              | None ->
                  if info.runtime_obj <> None then MVInternal info
                  else err Location.none ("unknown submodule " ^ s))
         | MVKernel -> MVKernel
         | MVFunctor _ -> err Location.none "module projection of functor")
    | Path.Papply (a, b) ->
        (* Not used by values in the pinned tree; functor applications are explicit. *)
        err Location.none ("Papply path not resolved: " ^ path_source_name p)
    | Path.Pextra_ty (q, _) -> go q
  in
  go p

let kernel_member_fn : (string -> binding option) ref = ref (fun _ -> None)
let lookup_member_value mv name =
  match mv with
  | MVExternal prefix -> Some (BExt (prefix ^ "." ^ name))
  | MVInternal info ->
      (match Hashtbl.find_opt info.members name with
       | Some b -> Some b
       | None ->
           match info.runtime_obj with
           | Some sym -> Some (BExpr (Printf.sprintf "getfield(%s, :%s)" sym (sanitize_ident name), None))
           | None -> None)
  | MVKernel -> (!kernel_member_fn) name
  | MVFunctor _ -> None

let prefix_of p s =
  String.length s >= String.length p && String.sub s 0 (String.length p) = p

type ext_value =
  | EFun of string * int
  | EConst of string

(* Mapping from normalized OCaml external names to Julia runtime primitives. *)
let lookup_external key =
  let tbl = [
    ("Stdlib.!", EFun ("ml_deref", 1));
    ("Stdlib.!=", EFun ("ml_phys_neq", 2));
    ("Stdlib.*", EFun ("ml_imul", 2));
    ("Stdlib.**", EFun ("ml_fpow", 2));
    ("Stdlib.*.", EFun ("ml_fmul", 2));
    ("Stdlib.+", EFun ("ml_iadd", 2));
    ("Stdlib.+.", EFun ("ml_fadd", 2));
    ("Stdlib.-", EFun ("ml_isub", 2));
    ("Stdlib.-.", EFun ("ml_fsub", 2));
    ("Stdlib./", EFun ("ml_idiv", 2));
    ("Stdlib./.", EFun ("ml_fdiv", 2));
    ("Stdlib.:=", EFun ("ml_assign!", 2));
    ("Stdlib.<", EFun ("ml_lt", 2));
    ("Stdlib.<=", EFun ("ml_le", 2));
    ("Stdlib.<>", EFun ("ml_neq", 2));
    ("Stdlib.=", EFun ("ml_eq", 2));
    ("Stdlib.==", EFun ("ml_phys_eq", 2));
    ("Stdlib.>", EFun ("ml_gt", 2));
    ("Stdlib.>=", EFun ("ml_ge", 2));
    ("Stdlib.@", EFun ("ml_append_list", 2));
    ("Stdlib.^", EFun ("ml_string_concat", 2));
    ("Stdlib.~-", EFun ("ml_ineg", 1));
    ("Stdlib.&&", EFun ("ml_bool_and", 2));
    ("Stdlib.||", EFun ("ml_bool_or", 2));
    ("Stdlib.abs", EFun ("ml_iabs", 1));
    ("Stdlib.abs_float", EFun ("ml_fabs", 1));
    ("Stdlib.close_in", EFun ("ml_close_in", 1));
    ("Stdlib.close_out", EFun ("ml_close_out", 1));
    ("Stdlib.compare", EFun ("ml_compare", 2));
    ("Stdlib.decr", EFun ("ml_decr", 1));
    ("Stdlib.failwith", EFun ("ml_failwith", 1));
    ("Stdlib.float_of_int", EFun ("ml_float_of_int", 1));
    ("Stdlib.floor", EFun ("ml_ffloor", 1));
    ("Stdlib.fst", EFun ("ml_fst", 1));
    ("Stdlib.ignore", EFun ("ml_ignore", 1));
    ("Stdlib.in_channel_length", EFun ("ml_in_channel_length", 1));
    ("Stdlib.incr", EFun ("ml_incr", 1));
    ("Stdlib.input_line", EFun ("ml_input_line", 1));
    ("Stdlib.int_of_float", EFun ("ml_int_of_float", 1));
    ("Stdlib.int_of_string", EFun ("ml_int_of_string", 1));
    ("Stdlib.invalid_arg", EFun ("ml_invalid_arg", 1));
    ("Stdlib.land", EFun ("ml_iland", 2));
    ("Stdlib.lnot", EFun ("ml_ilnot", 1));
    ("Stdlib.log", EFun ("ml_flog", 1));
    ("Stdlib.lor", EFun ("ml_ilor", 2));
    ("Stdlib.lsl", EFun ("ml_ilsl", 2));
    ("Stdlib.lsr", EFun ("ml_ilsr", 2));
    ("Stdlib.lxor", EFun ("ml_ilxor", 2));
    ("Stdlib.max", EFun ("ml_max", 2));
    ("Stdlib.max_int", EConst "INT63_MAX");
    ("Stdlib.min", EFun ("ml_min", 2));
    ("Stdlib.mod", EFun ("ml_imod", 2));
    ("Stdlib.not", EFun ("ml_not", 1));
    ("Stdlib.open_in", EFun ("ml_open_in", 1));
    ("Stdlib.open_in_bin", EFun ("ml_open_in_bin", 1));
    ("Stdlib.open_out", EFun ("ml_open_out", 1));
    ("Stdlib.output_string", EFun ("ml_output_string", 2));
    ("Stdlib.print_endline", EFun ("ml_print_endline", 1));
    ("Stdlib.raise", EFun ("ml_raise", 1));
    ("Stdlib.really_input_string", EFun ("ml_really_input_string", 2));
    ("Stdlib.ref", EFun ("ml_ref", 1));
    ("Stdlib.snd", EFun ("ml_snd", 1));
    ("Stdlib.sqrt", EFun ("ml_fsqrt", 1));
    ("Stdlib.string_of_float", EFun ("ml_string_of_float", 1));
    ("Stdlib.string_of_int", EFun ("ml_string_of_int", 1));
    ("Stdlib.String.compare", EFun ("ml_string_compare", 2));
    ("Stdlib.String.concat", EFun ("ml_string_concat_list", 2));
    ("Stdlib.String.escaped", EFun ("ml_string_escaped", 1));
    ("Stdlib.String.get", EFun ("ml_string_get_char", 2));
    ("Stdlib.String.length", EFun ("ml_string_length", 1));
    ("Stdlib.String.make", EFun ("ml_string_make", 2));
    ("Stdlib.String.sub", EFun ("ml_string_sub", 3));
    ("Stdlib.Char.chr", EFun ("ml_char_chr", 1));
    ("Stdlib.Char.code", EFun ("ml_char_code", 1));
    ("Stdlib.Bytes.init", EFun ("ml_bytes_init_ml", 2));
    ("Stdlib.Bytes.to_string", EFun ("ml_bytes_to_string", 1));
    ("Stdlib.Buffer.create", EFun ("ml_buffer_create", 1));
    ("Stdlib.Buffer.contents", EFun ("ml_buffer_contents", 1));
    ("Stdlib.Buffer.reset", EFun ("ml_buffer_reset", 1));
    ("Stdlib.Array.blit", EFun ("ml_array_blit", 5));
    ("Stdlib.Array.fold_left", EFun ("ml_array_fold_left", 3));
    ("Stdlib.Array.for_all", EFun ("ml_array_for_all", 2));
    ("Stdlib.Array.get", EFun ("ml_array_get", 2));
    ("Stdlib.Array.init", EFun ("ml_array_init_ml", 2));
    ("Stdlib.Array.iter", EFun ("ml_array_iter", 2));
    ("Stdlib.Array.iteri", EFun ("ml_array_iteri", 2));
    ("Stdlib.Array.length", EFun ("ml_array_length", 1));
    ("Stdlib.Array.make", EFun ("ml_array_make", 2));
    ("Stdlib.Array.map", EFun ("ml_array_map", 2));
    ("Stdlib.Array.of_list", EFun ("ml_array_of_list", 1));
    ("Stdlib.Array.set", EFun ("ml_array_set!", 3));
    ("Stdlib.Array.to_list", EFun ("ml_array_to_list", 1));
    ("Stdlib.Gc.get", EFun ("ml_gc_get", 1));
    ("Stdlib.Gc.set", EFun ("ml_gc_set", 1));
    ("Stdlib.Hashtbl.add", EFun ("ml_hashtbl_add", 3));
    ("Stdlib.Hashtbl.clear", EFun ("ml_hashtbl_clear", 1));
    ("Stdlib.Hashtbl.create", EFun ("ml_hashtbl_create", 1));
    ("Stdlib.Hashtbl.find", EFun ("ml_hashtbl_find", 2));
    ("Stdlib.Hashtbl.find_all", EFun ("ml_hashtbl_find_all", 2));
    ("Stdlib.Hashtbl.find_opt", EFun ("ml_hashtbl_find_opt", 2));
    ("Stdlib.Hashtbl.fold", EFun ("ml_hashtbl_fold", 3));
    ("Stdlib.Hashtbl.hash", EFun ("ml_hash", 1));
    ("Stdlib.Hashtbl.length", EFun ("ml_hashtbl_length", 1));
    ("Stdlib.Hashtbl.mem", EFun ("ml_hashtbl_mem", 2));
    ("Stdlib.Hashtbl.remove", EFun ("ml_hashtbl_remove", 2));
    ("Stdlib.Hashtbl.replace", EFun ("ml_hashtbl_replace", 3));
    ("Stdlib.Hashtbl.reset", EFun ("ml_hashtbl_reset", 1));
    ("Stdlib.Lazy.force", EFun ("ml_force", 1));
    ("Stdlib.List.assoc", EFun ("ml_list_assoc", 2));
    ("Stdlib.List.concat", EFun ("ml_list_concat", 1));
    ("Stdlib.List.cons", EFun ("ml_list_cons", 2));
    ("Stdlib.List.exists", EFun ("ml_list_exists", 2));
    ("Stdlib.List.filter", EFun ("ml_list_filter", 2));
    ("Stdlib.List.find", EFun ("ml_list_find", 2));
    ("Stdlib.List.fold_left", EFun ("ml_list_fold_left", 3));
    ("Stdlib.List.fold_left2", EFun ("ml_list_fold_left2", 4));
    ("Stdlib.List.fold_right", EFun ("ml_list_fold_right", 3));
    ("Stdlib.List.for_all", EFun ("ml_list_for_all", 2));
    ("Stdlib.List.for_all2", EFun ("ml_list_for_all2", 3));
    ("Stdlib.List.hd", EFun ("ml_list_hd", 1));
    ("Stdlib.List.iter", EFun ("ml_list_iter", 2));
    ("Stdlib.List.length", EFun ("ml_list_length", 1));
    ("Stdlib.List.map", EFun ("ml_list_map", 2));
    ("Stdlib.List.map2", EFun ("ml_list_map2", 3));
    ("Stdlib.List.mem", EFun ("ml_list_mem", 2));
    ("Stdlib.List.mem_assoc", EFun ("ml_list_mem_assoc", 2));
    ("Stdlib.List.mapi", EFun ("ml_list_mapi", 2));
    ("Stdlib.List.nth", EFun ("ml_list_nth", 2));
    ("Stdlib.List.partition", EFun ("ml_list_partition", 2));
    ("Stdlib.List.rev", EFun ("ml_list_rev", 1));
    ("Stdlib.List.rev_append", EFun ("ml_list_rev_append", 2));
    ("Stdlib.List.rev_map", EFun ("ml_list_rev_map", 2));
    ("Stdlib.List.sort", EFun ("ml_list_sort", 2));
    ("Stdlib.List.tl", EFun ("ml_list_tl", 1));
    ("Stdlib.List.is_empty", EFun ("ml_list_is_empty", 1));
    ("Stdlib.Printexc.to_string", EFun ("ml_printexc_to_string", 1));
    ("Stdlib.Printf.printf", EFun ("ml_printf_printf_tokens", 2));
    ("Stdlib.Printf.sprintf", EFun ("ml_printf_sprintf_tokens", 2));
    ("Stdlib.Random.bits", EFun ("ml_random_bits", 1));
    ("Stdlib.Random.init", EFun ("ml_random_init", 1));
    ("Stdlib.Random.int", EFun ("ml_random_int", 1));
    ("Stdlib.Sys.catch_break", EFun ("ml_sys_catch_break", 1));
    ("Stdlib.Sys.time", EFun ("ml_sys_time", 1));
    ("Stdlib.Format.std_formatter", EConst "ml_format_std_formatter()");
    ("Stdlib.Format.pp_infinity", EConst "1000000000");
    ("Stdlib.Format.printf", EFun ("ml_format_printf_tokens", 2));
    (* Bignum exported interface *)
    ("Bignum.num_of_int", EFun ("bn_num_of_int", 1));
    ("Bignum.int_of_num", EFun ("bn_int_of_num", 1));
    ("Bignum.float_of_num", EFun ("bn_float_of_num", 1));
    ("Bignum.add_num", EFun ("bn_add_num", 2));
    ("Bignum.abs_num", EFun ("bn_abs_num", 1));
    ("Bignum.ceiling_num", EFun ("bn_ceiling_num", 1));
    ("Bignum.compare_num", EFun ("bn_compare_num", 2));
    ("Bignum.div_num", EFun ("bn_div_num", 2));
    ("Bignum.eq_num", EFun ("bn_eq_num", 2));
    ("Bignum.floor_num", EFun ("bn_floor_num", 1));
    ("Bignum.ge_num", EFun ("bn_ge_num", 2));
    ("Bignum.gt_num", EFun ("bn_gt_num", 2));
    ("Bignum.le_num", EFun ("bn_le_num", 2));
    ("Bignum.lt_num", EFun ("bn_lt_num", 2));
    ("Bignum.max_num", EFun ("bn_max_num", 2));
    ("Bignum.minus_num", EFun ("bn_minus_num", 1));
    ("Bignum.min_num", EFun ("bn_min_num", 2));
    ("Bignum.mod_num", EFun ("bn_mod_num", 2));
    ("Bignum.mult_num", EFun ("bn_mult_num", 2));
    ("Bignum.round_num", EFun ("bn_round_num", 1));
    ("Bignum.sign_num", EFun ("bn_sign_num", 1));
    ("Bignum.sub_num", EFun ("bn_sub_num", 2));
    ("Bignum.quo_num", EFun ("bn_quo_num", 2));
    ("Bignum.is_integer_num", EFun ("bn_is_integer_num", 1));
    ("Bignum.succ_num", EFun ("bn_succ_num", 1));
    ("Bignum.string_of_num", EFun ("bn_string_of_num", 1));
    ("Bignum.num_of_string", EFun ("bn_num_of_string", 1));
    ("Bignum.big_int_of_num", EFun ("bn_big_int_of_num", 1));
    ("Bignum.num_of_big_int", EFun ("bn_num_of_big_int", 1));
    ("Bignum.pow", EFun ("bn_pow", 2));
    ("Bignum.power_num", EFun ("bn_power_num", 2));
    ("Bignum.num", EFun ("bn_num_of_int", 1));
    ("Bignum.pp_print_num", EFun ("bn_pp_print_num", 2));
    ("Bignum.print_num", EFun ("bn_print_num", 1));
    ("Bignum.numdom", EFun ("bn_numdom", 1));
    ("Bignum.gcd_num", EFun ("bn_gcd_num", 2));
    ("Bignum.=/", EFun ("bn_eq_slash", 2));
    ("Bignum.<>/", EFun ("bn_neq_slash", 2));
    ("Bignum.+/", EFun ("bn_add_slash", 2));
    ("Bignum.-/", EFun ("bn_sub_slash", 2));
    ("Bignum.//", EFun ("bn_div_slash", 2));
    ("Bignum.*/", EFun ("bn_mul_slash", 2));
    ("Bignum.</", EFun ("bn_lt_slash", 2));
    ("Bignum.>/", EFun ("bn_gt_slash", 2));
    ("Bignum.<=/", EFun ("bn_le_slash", 2));
    ("Bignum.>=/", EFun ("bn_ge_slash", 2));
    ("Bignum.**/", EFun ("bn_pow_slash", 2));
  ] in
  let merge_bignum s =
    if prefix_of "Bignum.Num." s then
      let m = String.sub s (String.length "Bignum.Num.") (String.length s - String.length "Bignum.Num.") in
      try Some (List.assoc ("Bignum." ^ m) tbl) with Not_found -> None
    else if prefix_of "Bignum.Big_int." s then None
    else if prefix_of "Bignum.NumExt." s then
      let m = String.sub s (String.length "Bignum.NumExt.") (String.length s - String.length "Bignum.NumExt.") in
      (match m with "numdom" -> Some (EFun ("bn_numdom", 1)) | "gcd_num" -> Some (EFun ("bn_gcd_num", 2)) | _ -> None)
    else None in
  (* Standard Format functions, including copied names from include Format. *)
  let format_tbl = [
    ("std_formatter", EConst "ml_format_std_formatter()");
    ("err_formatter", EConst "ml_format_err_formatter()");
    ("str_formatter", EConst "ml_format_str_formatter()");
    ("get_std_formatter", EFun ("ml_format_get_std_formatter", 1));
    ("get_err_formatter", EFun ("ml_format_get_err_formatter", 1));
    ("get_str_formatter", EFun ("ml_format_get_str_formatter", 1));
    ("flush_str_formatter", EFun ("ml_format_flush_str_formatter", 1));
    ("pp_print_string", EFun ("ml_format_pp_print_string", 2));
    ("print_string", EFun ("ml_format_print_string", 1));
    ("pp_print_substring", EFun ("ml_format_pp_print_substring", 4));
    ("print_substring", EFun ("ml_format_print_substring", 3));
    ("pp_print_bytes", EFun ("ml_format_pp_print_bytes", 2));
    ("print_bytes", EFun ("ml_format_print_bytes", 1));
    ("pp_print_as", EFun ("ml_format_pp_print_as", 3));
    ("print_as", EFun ("ml_format_print_as", 2));
    ("pp_print_int", EFun ("ml_format_pp_print_int", 2));
    ("print_int", EFun ("ml_format_print_int", 1));
    ("pp_print_float", EFun ("ml_format_pp_print_float", 2));
    ("print_float", EFun ("ml_format_print_float", 1));
    ("pp_print_char", EFun ("ml_format_pp_print_char", 2));
    ("print_char", EFun ("ml_format_print_char", 1));
    ("pp_print_bool", EFun ("ml_format_pp_print_bool", 2));
    ("print_bool", EFun ("ml_format_print_bool", 1));
    ("pp_print_nothing", EFun ("ml_format_pp_print_nothing", 2));
    ("pp_print_space", EFun ("ml_format_pp_print_space", 2));
    ("print_space", EFun ("ml_format_print_space", 1));
    ("pp_print_cut", EFun ("ml_format_pp_print_cut", 2));
    ("print_cut", EFun ("ml_format_print_cut", 1));
    ("pp_print_break", EFun ("ml_format_pp_print_break", 3));
    ("print_break", EFun ("ml_format_print_break", 2));
    ("pp_force_newline", EFun ("ml_format_pp_force_newline", 2));
    ("force_newline", EFun ("ml_format_force_newline", 1));
    ("pp_print_if_newline", EFun ("ml_format_pp_print_if_newline", 2));
    ("print_if_newline", EFun ("ml_format_print_if_newline", 1));
    ("pp_print_flush", EFun ("ml_format_pp_print_flush", 2));
    ("print_flush", EFun ("ml_format_print_flush", 1));
    ("pp_print_newline", EFun ("ml_format_pp_print_newline", 2));
    ("print_newline", EFun ("ml_format_print_newline", 1));
    ("pp_open_box", EFun ("ml_format_pp_open_box", 2));
    ("open_box", EFun ("ml_format_open_box", 1));
    ("pp_close_box", EFun ("ml_format_pp_close_box", 2));
    ("close_box", EFun ("ml_format_close_box", 1));
    ("pp_open_hbox", EFun ("ml_format_pp_open_hbox", 2));
    ("open_hbox", EFun ("ml_format_open_hbox", 1));
    ("pp_open_vbox", EFun ("ml_format_pp_open_vbox", 2));
    ("open_vbox", EFun ("ml_format_open_vbox", 1));
    ("pp_open_hvbox", EFun ("ml_format_pp_open_hvbox", 2));
    ("open_hvbox", EFun ("ml_format_open_hvbox", 1));
    ("pp_open_hovbox", EFun ("ml_format_pp_open_hovbox", 2));
    ("open_hovbox", EFun ("ml_format_open_hovbox", 1));
    ("pp_set_margin", EFun ("ml_format_pp_set_margin", 2));
    ("set_margin", EFun ("ml_format_set_margin", 1));
    ("pp_get_margin", EFun ("ml_format_pp_get_margin", 2));
    ("get_margin", EFun ("ml_format_get_margin", 1));
    ("pp_set_max_boxes", EFun ("ml_format_pp_set_max_boxes", 2));
    ("set_max_boxes", EFun ("ml_format_set_max_boxes", 1));
    ("pp_get_max_boxes", EFun ("ml_format_pp_get_max_boxes", 2));
    ("get_max_boxes", EFun ("ml_format_get_max_boxes", 1));
    ("pp_set_max_indent", EFun ("ml_format_pp_set_max_indent", 2));
    ("set_max_indent", EFun ("ml_format_set_max_indent", 1));
    ("pp_over_max_boxes", EFun ("ml_format_pp_over_max_boxes", 1));
    ("over_max_boxes", EFun ("ml_format_over_max_boxes", 1));
    ("pp_set_tags", EFun ("ml_format_pp_set_tags", 2));
    ("set_tags", EFun ("ml_format_set_tags", 1));
    ("pp_set_print_tags", EFun ("ml_format_pp_set_print_tags", 2));
    ("set_print_tags", EFun ("ml_format_set_print_tags", 1));
    ("pp_set_mark_tags", EFun ("ml_format_pp_set_mark_tags", 2));
    ("set_mark_tags", EFun ("ml_format_set_mark_tags", 1));
    ("pp_get_print_tags", EFun ("ml_format_pp_get_print_tags", 2));
    ("get_print_tags", EFun ("ml_format_get_print_tags", 1));
    ("pp_get_mark_tags", EFun ("ml_format_pp_get_mark_tags", 2));
    ("get_mark_tags", EFun ("ml_format_get_mark_tags", 1));
    ("pp_print_text", EFun ("ml_format_pp_print_text", 2));
    ("print_text", EFun ("ml_format_print_text", 1));
    ("formatter_of_buffer", EFun ("ml_format_formatter_of_buffer", 1));
    ("formatter_of_out_channel", EFun ("ml_format_formatter_of_out_channel", 1));
    ("make_formatter", EFun ("ml_format_make_formatter", 2));
    ("stdbuf", EFun ("ml_format_stdbuf", 1));
    ("get_stdbuf", EFun ("ml_format_get_stdbuf", 1));
    ("flush_str_formatter", EFun ("ml_format_flush_str_formatter", 1));
    ("pp_print_custom_break", EFun ("ml_format_pp_print_custom_break", 3));
    ("pp_print_substring_as", EFun ("ml_format_pp_print_substring_as", 5));
    ("print_substring_as", EFun ("ml_format_print_substring_as", 4));
    ("pp_open_tbox", EFun ("ml_format_pp_open_tbox", 2));
    ("pp_close_tbox", EFun ("ml_format_pp_close_tbox", 2));
    ("pp_set_tab", EFun ("ml_format_pp_set_tab", 2));
    ("pp_print_tab", EFun ("ml_format_pp_print_tab", 2));
    ("pp_print_tbreak", EFun ("ml_format_pp_print_tbreak", 3));
    ("pp_set_ellipsis_text", EFun ("ml_format_pp_set_ellipsis_text", 2));
    ("pp_get_ellipsis_text", EFun ("ml_format_pp_get_ellipsis_text", 2));
    ("pp_open_stag", EFun ("ml_format_pp_open_stag", 2));
    ("pp_close_stag", EFun ("ml_format_pp_close_stag", 2));
    ("pp_set_geometry", EFun ("ml_format_pp_set_geometry", 3));
    ("pp_get_geometry", EFun ("ml_format_pp_get_geometry", 2));
    ("pp_set_max_indent", EFun ("ml_format_pp_set_max_indent", 2));
    ("pp_get_max_indent", EFun ("ml_format_pp_get_max_indent", 2));
    ("pp_set_formatter_out_channel", EFun ("ml_format_pp_set_formatter_out_channel", 2));
    ("pp_set_formatter_output_functions", EFun ("ml_format_pp_set_formatter_output_functions", 3));
    ("pp_get_formatter_output_functions", EFun ("ml_format_pp_get_formatter_output_functions", 2));
  ] in
  if prefix_of "Stdlib.Format." key then begin
    let m = String.sub key 14 (String.length key - 14) in
    try Some (List.assoc m format_tbl) with Not_found -> merge_bignum key
  end else if prefix_of "Stdlib.List." key then begin
    try Some (List.assoc key tbl) with Not_found -> None
  end else begin
    try Some (List.assoc key tbl) with Not_found ->
      match merge_bignum key with
      | Some _ as x -> x
      | None ->
          if prefix_of "Bignum." key then begin
            let m = String.sub key 7 (String.length key - 7) in
            try Some (List.assoc ("Bignum." ^ m) tbl) with Not_found -> None
          end else None
  end

let ext_spec_ref = ref (fun key ->
  match lookup_external key with
  | Some (EFun (j, a)) -> (Some (j, a, true), None)
  | Some (EConst e) -> (None, Some e)
  | None -> (None, None))

let ext_arity key =
  match !ext_spec_ref key with
  | (Some (_, a, _), _) -> Some a
  | (None, Some _) -> None
  | _ -> None

(* Kernel interface mapping. *)
let kernel_table : (string, binding) Hashtbl.t = Hashtbl.create 128
let () =
  let add name sym arity = Hashtbl.add kernel_table name (BKernel (sym, arity)) in
  let fn name sym arity = add name sym (Some arity) in
  let const name sym = add name sym None in
  fn "types" "types" 1;
  fn "get_type_arity" "get_type_arity" 1;
  fn "new_type" "new_type" 1;
  fn "mk_type" "mk_type" 1;
  fn "mk_vartype" "mk_vartype" 1;
  fn "dest_type" "dest_type" 1;
  fn "dest_vartype" "dest_vartype" 1;
  fn "is_type" "is_type" 1;
  fn "is_vartype" "is_vartype" 1;
  fn "tyvars" "tyvars" 1;
  fn "type_subst" "type_subst" 2;
  const "bool_ty" "bool_ty";
  const "aty" "aty";
  fn "constants" "constants" 1;
  fn "get_const_type" "get_const_type" 1;
  fn "new_constant" "new_constant" 1;
  fn "type_of" "type_of" 1;
  fn "alphaorder" "alphaorder" 2;
  fn "is_var" "is_var" 1;
  fn "is_const" "is_const" 1;
  fn "is_abs" "is_abs" 1;
  fn "is_comb" "is_comb" 1;
  fn "mk_var" "mk_var" 1;
  fn "mk_const" "mk_const" 1;
  fn "mk_abs" "mk_abs" 1;
  fn "mk_comb" "mk_comb" 1;
  fn "dest_var" "dest_var" 1;
  fn "dest_const" "dest_const" 1;
  fn "dest_comb" "dest_comb" 1;
  fn "dest_abs" "dest_abs" 1;
  fn "frees" "frees" 1;
  fn "freesl" "freesl" 1;
  fn "freesin" "freesin" 2;
  fn "vfree_in" "vfree_in" 2;
  fn "type_vars_in_term" "type_vars_in_term" 1;
  fn "variant" "variant" 2;
  fn "vsubst" "vsubst" 2;
  fn "inst" "inst" 2;
  fn "rand" "rand" 1;
  fn "rator" "rator" 1;
  fn "dest_eq" "dest_eq" 1;
  fn "dest_thm" "dest_thm" 1;
  fn "hyp" "hyp" 1;
  fn "concl" "concl" 1;
  fn "REFL" "REFL" 1;
  fn "TRANS" "TRANS" 2;
  fn "MK_COMB" "MK_COMB" 1;
  fn "ABS" "ABS" 2;
  fn "BETA" "BETA" 1;
  fn "ASSUME" "ASSUME" 1;
  fn "EQ_MP" "EQ_MP" 2;
  fn "DEDUCT_ANTISYM_RULE" "DEDUCT_ANTISYM_RULE" 2;
  fn "INST_TYPE" "INST_TYPE" 2;
  fn "INST" "INST" 2;
  fn "axioms" "axioms" 1;
  fn "new_axiom" "new_axiom" 1;
  fn "definitions" "definitions" 1;
  fn "new_basic_definition" "new_basic_definition" 1;
  fn "new_basic_type_definition" "new_basic_type_definition" 3;
  fn "mk_fun_ty" "mk_fun_ty" 2;
  const "bty" "bty";
  fn "is_eq" "is_eq" 1;
  fn "mk_eq" "mk_eq" 1;
  fn "aconv" "aconv" 2;
  fn "equals_thm" "equals_thm" 2;
  kernel_member_fn := (fun name -> Hashtbl.find_opt kernel_table name)

let jconst_expr c =
  match c with
  | Const_int i -> string_of_int i
  | Const_char ch -> Printf.sprintf "UInt8(%d)" (Char.code ch)
  | Const_string (s, _, _) -> string_bytes_literal s
  | Const_float s ->
      let f = try float_of_string s with _ -> 0.0 in
      if Float.is_nan f then "NaN"
      else if f = infinity then "Inf"
      else if f = neg_infinity then "-Inf"
      else begin
        let s = Printf.sprintf "%.17g" f in
        if String.contains s '.' || String.contains s 'e' || String.contains s 'E' then s
        else s ^ ".0"
      end
  | Const_int32 i -> Printf.sprintf "Int32(%ldl)" i
  | Const_int64 i -> Printf.sprintf "Int64(%Ld)" i
  | Const_nativeint i -> Printf.sprintf "Int(%d)" (Nativeint.to_int i)

type resolved_ctor =
  | RInternal of ctor_info
  | RUnit
  | RBool of bool
  | RListNil
  | RListCons
  | ROptionNone
  | ROptionSome
  | RExternalExn of string * int * string list
  | RCamlinternal
  | RKernel of string

let lookup_internal_ctor cd =
  match Hashtbl.find_opt ctor_map (uid_key cd.cstr_uid) with
  | Some info -> Some info
  | None ->
      Hashtbl.find_opt ctor_loc_map (loc_key cd.cstr_loc cd.cstr_name)

let resolve_ctor cd loc =
  match lookup_internal_ctor cd with
  | Some info -> RInternal info
  | None ->
      match cd.cstr_name with
      | "()" -> RUnit
      | "true" -> RBool true
      | "false" -> RBool false
      | "[]" -> RListNil
      | "::" -> RListCons
      | "None" -> ROptionNone
      | "Some" -> ROptionSome
      | "Failure" -> RExternalExn ("HolError", 1, ["message"])
      | "Invalid_argument" -> RExternalExn ("Invalid_argument", 1, ["message"])
      | "Sys_error" -> RExternalExn ("Sys_error", 1, ["message"])
      | "Not_found" -> RExternalExn ("Not_found", 0, [])
      | "Division_by_zero" -> RExternalExn ("Division_by_zero", 0, [])
      | "End_of_file" -> RExternalExn ("End_of_file", 0, [])
      | "Match_failure" -> RExternalExn ("Match_failure", 1, ["message"])
      | "Assert_failure" -> RExternalExn ("Assert_failure", 1, ["message"])
      | "Stack_overflow" -> RExternalExn ("Stack_overflow", 0, [])
      | "Exit" -> RExternalExn ("Exit", 0, [])
      | "Unify" ->
          (match !unify_exn_info with Some info -> RInternal info | None -> err loc "unresolved exception Unify")
      | _ ->
          let kfile = Filename.basename cd.cstr_loc.Location.loc_start.Lexing.pos_fname in
          let tpath = path_source_name (Data_types.cstr_res_type_path cd) in
          if kfile = "fusion.ml" || tpath = "term" || tpath = "hol_type" then
            RKernel cd.cstr_name
          else
          (match cd.cstr_tag with
           | Data_types.Cstr_extension _ ->
               (* Internal extension constructor whose UID was not declared locally. *)
               err loc ("unresolved extension constructor " ^ cd.cstr_name)
           | _ ->
               (* Format constructors are handled directly by compile_format_literal. *)
               let tp = try path_source_name (Data_types.cstr_res_type_path cd) with _ -> "" in
               if prefix_of "CamlinternalFormatBasics" tp then RCamlinternal
               else err loc ("unresolved constructor " ^ cd.cstr_name ^ " of " ^ tp))

let rec path_join p =
  match p with
  | Path.Pident id -> Ident.name id
  | Path.Pdot (q, s) -> path_join q ^ "." ^ s
  | Path.Papply (a, b) -> path_join a ^ "(" ^ path_join b ^ ")"
  | Path.Pextra_ty (q, _) -> path_join q

let lookup_label ld loc =
  match Hashtbl.find_opt label_map (uid_key ld.Data_types.lbl_uid) with
  | Some li -> li
  | None ->
      (match Hashtbl.find_opt label_map (loc_key ld.lbl_loc ld.lbl_name) with
       | Some li -> li
       | None ->
           let rp = path_join (Data_types.lbl_res_type_path ld) in
           if rp = "Stdlib.ref" && ld.lbl_name = "contents" then
             { l_rec_sym = "MLRef"; l_pos = 0; l_mut = true; l_name = "contents" }
           else
             err loc ("unresolved record label " ^ rp ^ "." ^ ld.lbl_name))

let conj c1 c2 =
  if c1 = "true" then c2
  else if c2 = "true" then c1
  else "(" ^ c1 ^ ") && (" ^ c2 ^ ")"

let disj_list cs =
  let cs = List.filter (fun c -> c <> "false") cs in
  if cs = [] then "false"
  else if List.exists (fun c -> c = "true") cs then "true"
  else String.concat " || " (List.map (fun c -> "(" ^ c ^ ")") cs)

type alt = { cond : string; binds : (string * string) list }

let rec combine_alt_lists xss =
  match xss with
  | [] -> [ { cond = "true"; binds = [] } ]
  | xs :: rest ->
      let tails = combine_alt_lists rest in
      List.concat_map (fun a ->
        List.map (fun b ->
          { cond = conj a.cond b.cond; binds = a.binds @ b.binds }) tails) xs

(* Generate pure conditions and binding assignments for a value pattern. *)
let rec pattern_alts ctx (p : pattern) (scrut : string) : alt list =
  let sc = "(" ^ scrut ^ ")" in
  match p.pat_desc with
  | Tpat_any -> [ { cond = "true"; binds = [] } ]
  | Tpat_var (id, _, _) ->
      [ { cond = "true"; binds = [ (jlocal id, scrut) ] } ]
  | Tpat_alias (q, id, _, _, _) ->
      let inner = pattern_alts ctx q scrut in
      List.map (fun a -> { a with binds = (jlocal id, scrut) :: a.binds }) inner
  | Tpat_or (p1, p2, _) -> pattern_alts ctx p1 scrut @ pattern_alts ctx p2 scrut
  | Tpat_constant c ->
      [ { cond = Printf.sprintf "ml_equal(%s, %s)" sc (jconst_expr c); binds = [] } ]
  | Tpat_tuple ps ->
      let sub = List.mapi (fun i (_, q) ->
        pattern_alts ctx q (Printf.sprintf "getfield(%s, %d)" sc (i + 1))) ps in
      combine_alt_lists sub
  | Tpat_record (fields, _) ->
      (match fields with
       | [(_, (ld : Data_types.label_description), q)]
         when path_join (Data_types.lbl_res_type_path ld) = "Stdlib.ref" ->
           let sub = pattern_alts ctx q (Printf.sprintf "getfield(%s, :contents)" sc) in
           combine_alt_lists [ [ { cond = Printf.sprintf "%s isa MLRef" sc; binds = [] } ]; sub ]
       | _ ->
           let sub = List.map (fun (_, (ld : Data_types.label_description), q) ->
             let li = lookup_label ld p.pat_loc in
             pattern_alts ctx q (Printf.sprintf "getfield(%s, :f%d)" sc (li.l_pos + 1))) fields in
           combine_alt_lists sub)
  | Tpat_construct (_, cd, args, _) ->
      let rc = resolve_ctor cd p.pat_loc in
      begin match rc with
      | RUnit ->
          if args = [] then [ { cond = "true"; binds = [] } ]
          else err p.pat_loc "unit constructor with arguments"
      | RBool b ->
          if args = [] then
            [ { cond = Printf.sprintf "%s === %s" sc (if b then "true" else "false"); binds = [] } ]
          else err p.pat_loc "bool constructor with arguments"
      | RListNil ->
          if args = [] then [ { cond = Printf.sprintf "%s isa PNil" sc; binds = [] } ]
          else err p.pat_loc "nil constructor with arguments"
      | RListCons ->
          if List.length args <> 2 then err p.pat_loc "cons pattern arity"
          else
            let h = List.nth args 0 and t = List.nth args 1 in
            let alts = [ { cond = Printf.sprintf "%s isa PCons" sc; binds = [] } ] in
            let subs = [
              pattern_alts ctx h (Printf.sprintf "getfield(%s, :head)" sc);
              pattern_alts ctx t (Printf.sprintf "getfield(%s, :tail)" sc) ] in
            combine_alt_lists (alts :: subs)
      | ROptionNone ->
          if args = [] then [ { cond = Printf.sprintf "%s === nothing" sc; binds = [] } ]
          else err p.pat_loc "None constructor with arguments"
      | ROptionSome ->
          if List.length args <> 1 then err p.pat_loc "Some pattern arity"
          else
            let sub = pattern_alts ctx (List.hd args) (Printf.sprintf "getfield(%s, :value)" sc) in
            combine_alt_lists [ [ { cond = Printf.sprintf "%s isa Some" sc; binds = [] } ]; sub ]
      | RInternal info ->
          if info.c_fields <> List.length args then
            err p.pat_loc ("constructor arity mismatch for " ^ cd.cstr_name);
          let base = [ { cond = Printf.sprintf "%s isa %s" sc info.c_sym; binds = [] } ] in
          let subs = List.mapi (fun i q ->
            pattern_alts ctx q (Printf.sprintf "getfield(%s, :f%d)" sc (i + 1))) args in
          combine_alt_lists (base :: subs)
      | RExternalExn (typ, nfields, _fieldnames) ->
          if List.length args <> nfields then
            err p.pat_loc ("external exception arity mismatch for " ^ cd.cstr_name);
          let base = [ { cond = Printf.sprintf "%s isa %s" sc typ; binds = [] } ] in
          if cd.cstr_name = "Match_failure" then
            let payload = Printf.sprintf "(getfield(%s, :file), getfield(%s, :line), getfield(%s, :col))" sc sc sc in
            let sub = pattern_alts ctx (List.hd args) payload in
            combine_alt_lists (base :: [sub])
          else if nfields = 0 then base
          else
            let sub = pattern_alts ctx (List.hd args) (Printf.sprintf "getfield(%s, :message)" sc) in
            combine_alt_lists (base :: [sub])
       | RCamlinternal -> err p.pat_loc "CamlinternalFormatBasics pattern outside format"
      | RKernel name ->
          let nargs = List.length args in
          let base = [ { cond = Printf.sprintf "%s isa %s" sc
              (match name with
               | "Tyvar" -> "TypeVariable"
               | "Tyapp" -> "TypeApplication"
               | "Var" -> "Variable"
               | "Const" -> "Constant"
               | "Comb" -> "Application"
               | "Abs" -> "Abstraction"
               | _ -> err p.pat_loc ("unsupported kernel constructor pattern " ^ name)) ; binds = [] } ] in
          let fields =
            match name with
            | "Tyvar" -> ["name"]
            | "Tyapp" -> ["name"; "tyargs"]
            | "Var" -> ["name"; "ty"]
            | "Const" -> ["name"; "ty"]
            | "Comb" -> ["fn"; "arg"]
            | "Abs" -> ["binder"; "body"]
            | _ -> [] in
          if nargs <> List.length fields then err p.pat_loc ("kernel constructor pattern arity for " ^ name);
          let subs = List.mapi (fun i q ->
            let fld = List.nth fields i in
            let extract = if fld = "tyargs" then
                Printf.sprintf "ml_tyarg_list(%s)" sc
              else Printf.sprintf "getfield(%s, :%s)" sc fld in
            pattern_alts ctx q extract) args in
          combine_alt_lists (base :: subs)
      end
  | Tpat_variant _ -> err p.pat_loc "polymorphic variant pattern unsupported"
  | Tpat_array _ -> err p.pat_loc "array pattern unsupported"
  | Tpat_lazy _ -> err p.pat_loc "lazy pattern unsupported"
  | _ -> err p.pat_loc "unsupported pattern"

let pattern_alt_condition alts =
  disj_list (List.map (fun a -> a.cond) alts)

(* Emit binding assignments for a single alternative. *)
let emit_alt_binds ctx (binds : (string * string) list) =
  List.iter (fun (v, e) -> emit_line ctx (v ^ " = " ^ e)) binds

(* Return binding identifiers in a pattern (used to install local name maps). *)
let rec pat_bound_ids p =
  match p.pat_desc with
  | Tpat_var (id, _, _) -> [id]
  | Tpat_alias (q, id, _, _, _) -> id :: pat_bound_ids q
  | Tpat_tuple xs -> List.concat_map (fun (_, q) -> pat_bound_ids q) xs
  | Tpat_construct (_, _, qs, _) -> List.concat_map pat_bound_ids qs
  | Tpat_record (xs, _) -> List.concat_map (fun (_, _, q) -> pat_bound_ids q) xs
  | Tpat_or (a, b, _) -> pat_bound_ids a @ pat_bound_ids b
  | Tpat_lazy q -> pat_bound_ids q
  | Tpat_array (_, qs) -> List.concat_map pat_bound_ids qs
  | _ -> []

let install_pat_locals ctx p =
  let ids = pat_bound_ids p in
  List.iter (fun id ->
    Hashtbl.replace ctx.locals (ident_key id) (BLocal (jlocal id, None))) ids

let fresh_name prefix = jtemp prefix

let emit_throw_match ctx loc =
  let l = loc.Location.loc_start in
  emit_line ctx (Printf.sprintf "throw(Match_failure(%s, %d, %d))"
    (string_bytes_literal (Filename.basename l.Lexing.pos_fname)) l.Lexing.pos_lnum (l.Lexing.pos_cnum - l.Lexing.pos_bol))

let jtuple_string xs =
  match xs with
  | [] -> "()"
  | [x] -> "(" ^ x ^ ",)"
  | _ -> "(" ^ String.concat ", " xs ^ ")"

(* Compile a typedtree CamlinternalFormatBasics literal to a tuple of runtime
   format tokens. *)
let rec compile_format_fmt e =
  match e.exp_desc with
  | Texp_construct (_, cd, xs) ->
      begin match cd.cstr_name with
      | "End_of_format" -> []
      | "String_literal" ->
          (match xs with
           | [s; rest] ->
               let sv = match s.exp_desc with
                 | Texp_constant (Const_string (str, _, _)) -> str
                 | _ -> err s.exp_loc "non-constant format string literal" in
               ("(:lit, " ^ string_bytes_literal sv ^ ")") :: compile_format_fmt rest
           | _ -> err e.exp_loc "bad String_literal format node")
      | "Char_literal" ->
          (match xs with
           | [c; rest] ->
               let cv = match c.exp_desc with
                 | Texp_constant (Const_char ch) -> Char.code ch
                 | _ -> err c.exp_loc "non-constant format char literal" in
               (Printf.sprintf "(:char, UInt8(%d))" cv) :: compile_format_fmt rest
           | _ -> err e.exp_loc "bad Char_literal format node")
      | "Flush" ->
          (match xs with [rest] -> "(:flush,)" :: compile_format_fmt rest | _ -> err e.exp_loc "bad Flush format node")
      | "Alpha" ->
          (match xs with [rest] -> "(:alpha,)" :: compile_format_fmt rest | _ -> err e.exp_loc "bad Alpha format node")
      | "Int" ->
          (match xs with
           | [conv; padding; precision; rest] ->
               let cname = match conv.exp_desc with
                 | Texp_construct (_, c, _) -> c.cstr_name
                 | _ -> "" in
               let csym = match cname with
                 | "Int_i" | "Int_pi" | "Int_si" -> ":i"
                 | "Int_x" | "Int_Cx" -> ":x"
                 | "Int_X" | "Int_CX" -> ":X"
                 | "Int_o" | "Int_Co" -> ":o"
                 | "Int_u" | "Int_Cu" -> ":u"
                 | _ -> ":d" in
               let width = format_padding padding in
               let prec = format_precision precision in
               Printf.sprintf "(:int, %s, %d, %d)" csym width prec :: compile_format_fmt rest
           | _ -> err e.exp_loc "bad Int format node")
      | "String" ->
          (match xs with
           | [padding; rest] ->
               let width = format_padding padding in
               Printf.sprintf "(:str, %d, -1)" width :: compile_format_fmt rest
           | _ -> err e.exp_loc "bad String format node")
      | "Float" ->
          (match xs with
           | [conv; padding; precision; rest] ->
               let (flag, kind) = format_float_conv conv in
               let width = format_padding padding in
               let prec = format_precision precision in
               Printf.sprintf "(:float, :%s, :%s, %d, %d)" flag kind width prec :: compile_format_fmt rest
           | _ -> err e.exp_loc "bad Float format node")
      | _ -> err e.exp_loc ("unsupported format constructor " ^ cd.cstr_name)
      end
  | _ -> err e.exp_loc "malformed format literal node"
and format_padding e =
  match e.exp_desc with
  | Texp_construct (_, cd, xs) ->
      begin match cd.cstr_name with
      | "No_padding" -> 0
      | "Lit_padding" ->
          (match xs with
           | [padty; n] ->
               let w = match n.exp_desc with Texp_constant (Const_int i) -> i | _ -> 0 in
               let sign = match padty.exp_desc with
                 | Texp_construct (_, pcd, _) ->
                     (match pcd.cstr_name with "Left" -> 1 | "Zeros" -> 2 | _ -> 0)
                 | _ -> 0 in
               ignore sign; w
           | _ -> 0)
      | "Arg_padding" -> 0
      | _ -> 0
      end
  | _ -> 0
and format_precision e =
  match e.exp_desc with
  | Texp_construct (_, cd, xs) ->
      begin match cd.cstr_name with
      | "No_precision" -> -1
      | "Lit_precision" ->
          (match xs with [n] -> (match n.exp_desc with Texp_constant (Const_int i) -> i | _ -> -1) | _ -> -1)
      | _ -> -1
      end
  | _ -> -1
and format_float_conv e =
  match e.exp_desc with
  | Texp_tuple xs when List.length xs = 2 ->
      let fname = match (List.nth xs 0 |> snd).exp_desc with
        | Texp_construct (_, cd, _) -> cd.cstr_name | _ -> "" in
      let kname = match (List.nth xs 1 |> snd).exp_desc with
        | Texp_construct (_, cd, _) -> cd.cstr_name | _ -> "" in
      let flag = match fname with "Float_flag_p" -> "p" | "Float_flag_s" -> "s" | _ -> "" in
      let kind = match kname with
        | "Float_e" -> "e" | "Float_E" -> "E" | "Float_g" -> "g" | "Float_G" -> "G"
        | "Float_F" -> "F" | "Float_h" | "Float_H" -> "g" | _ -> "f" in
      (flag, kind)
  | Texp_construct (_, cd, _) ->
      let kind = match cd.cstr_name with
        | "Float_e" -> "e" | "Float_E" -> "E" | "Float_g" -> "g" | "Float_G" -> "G" | _ -> "f" in
      ("", kind)
  | _ -> ("", "f")

let rec compile_format_expr e =
  match e.exp_desc with
  | Texp_construct (_, cd, xs) when cd.cstr_name = "Format" ->
      (match xs with
       | [fmt; _raw] -> compile_format_fmt fmt
       | _ -> err e.exp_loc "malformed Format root")
  | Texp_construct (_, cd, _) when prefix_of "CamlinternalFormatBasics" cd.cstr_name ->
      err e.exp_loc "unexpected CamlinternalFormat constructor"
  | _ -> err e.exp_loc "format argument is not a literal format"

(* Resolve a value path to a binding. *)
let rec resolve_value_path ctx p loc =
  match p with
  | Path.Pident id ->
      (match lookup_ident_binding ctx id with
       | Some b -> b
       | None -> err loc ("unbound identifier " ^ Ident.name id))
  | Path.Pdot (q, member) ->
      let mv = resolve_module_path ctx q in
      (match lookup_member_value mv member with
       | Some b -> b
       | None -> err loc ("unresolved value member " ^ member))
  | Path.Papply _ ->
      err loc ("functor application path used as value: " ^ path_source_name p)
  | Path.Pextra_ty (q, _) -> resolve_value_path ctx q loc

let ext_value_expr loc key =
  match lookup_external key with
  | Some (EFun (j, 1)) -> j
  | Some (EFun (j, a)) -> Printf.sprintf "ml_curried(%s, %d)" j a
  | Some (EConst e) -> e
  | None -> err loc ("unmapped external primitive: " ^ key)

let binding_value_expr loc b =
  match b with
  | BGen (s, _) -> s
  | BLocal (s, _) -> s
  | BExpr (s, _) -> s
  | BExt key -> ext_value_expr loc key
  | BKernel (s, None) -> s
  | BKernel (s, Some 1) -> s
  | BKernel (s, Some n) -> Printf.sprintf "ml_curried(%s, %d)" s n

let binding_arity b =
  match b with
  | BGen (_, a) | BLocal (_, a) | BExpr (_, a) | BKernel (_, a) -> a
  | BExt key -> ext_arity key

let external_key_of_ident_exp ctx (f : expression) =
  match f.exp_desc with
  | Texp_ident (p, _, _) ->
      (try
         let b = resolve_value_path ctx p f.exp_loc in
         match b with BExt k -> Some k | _ -> None
       with Gen_error _ -> None)
  | _ -> None

type direct_target =
  | DGen of string * int
  | DExt of string * int
  | DKernel of string * int

let direct_target ctx (f : expression) =
  match f.exp_desc with
  | Texp_ident (p, _, _) ->
      (try
         let b = resolve_value_path ctx p f.exp_loc in
         match b with
         | BGen (s, Some a) | BLocal (s, Some a) | BExpr (s, Some a) ->
             Some (DGen (s, a))
         | BKernel (s, Some a) -> Some (DKernel (s, a))
         | BExt key ->
             (match lookup_external key with
              | Some (EFun (j, a)) -> Some (DExt (j, a))
              | _ -> None)
         | _ -> None
       with Gen_error _ -> None)
  | _ -> None

let compile_ctor_expr (rc : resolved_ctor) loc args =
  match rc with
  | RCamlinternal -> err loc "CamlinternalFormatBasics constructor outside literal"
  | RUnit -> "nothing"
  | RBool b -> if b then "true" else "false"
  | RListNil -> "NIL"
  | RListCons ->
      (match args with
       | [h; t] -> Printf.sprintf "PCons(%s, %s)" h t
       | _ -> err loc "cons constructor arity")
  | ROptionNone -> "nothing"
  | ROptionSome ->
      (match args with [x] -> Printf.sprintf "Some(%s)" x | _ -> err loc "Some constructor arity")
  | RInternal info ->
      if info.c_fields = 0 then
        (match info.c_singleton with Some s -> s | None -> info.c_sym ^ "()")
      else begin
        if List.length args <> info.c_fields then err loc "constructor arity mismatch";
        info.c_sym ^ "(" ^ String.concat ", " args ^ ")"
      end
  | RExternalExn (typ, nfields, _) ->
      if List.length args <> nfields then err loc ("exception constructor arity mismatch for " ^ typ);
      if typ = "Not_found" || typ = "Division_by_zero" || typ = "End_of_file"
         || typ = "Stack_overflow" || typ = "Exit" then
        typ ^ "()"
      else
        typ ^ "(" ^ String.concat ", " args ^ ")"
  | RKernel name -> err loc ("construction of kernel constructor " ^ name ^ " outside kernel")

let rec pattern_irrefutable p =
  match p.pat_desc with
  | Tpat_any | Tpat_var _ -> true
  | Tpat_alias (q, _, _, _, _) -> pattern_irrefutable q
  | Tpat_tuple xs -> List.for_all (fun (_, q) -> pattern_irrefutable q) xs
  | Tpat_record (xs, _) -> List.for_all (fun (_, _, q) -> pattern_irrefutable q) xs
  | Tpat_or (a, b, _) -> pattern_irrefutable a || pattern_irrefutable b
  | Tpat_construct (_, cd, qs, _) ->
      cd.cstr_name = "()" && List.for_all pattern_irrefutable qs
  | _ -> false

let compile_local_module_hook : (compile_ctx -> module_binding -> unit) ref =
  ref (fun _ _ -> failwith "local module hook not installed")

let emit_require_alts ctx p scr alts loc =
  match alts with
  | [ { cond = "true"; binds } ] -> emit_alt_binds ctx binds
  | _ ->
      let ids = pat_bound_ids p in
      List.iter (fun id -> emit_line ctx (jlocal id ^ " = nothing")) ids;
      List.iteri (fun i a ->
        let kw = if i = 0 then "if " else "elseif " in
        emit_line ctx (kw ^ "(" ^ a.cond ^ ")");
        let bctx = copy_ctx ~ind_delta:1 ctx in
        emit_alt_binds bctx a.binds;
        append_ctx ctx bctx) alts;
      emit_line ctx "else";
      let fctx = copy_ctx ~ind_delta:1 ctx in
      emit_throw_match fctx loc;
      append_ctx ctx fctx;
      emit_line ctx "end"

let emit_require_pattern ctx p scr loc =
  let alts = pattern_alts ctx p scr in
  install_pat_locals ctx p;
  emit_require_alts ctx p scr alts loc

let param_type fp =
  match fp.fp_kind with
  | Tparam_pat p | Tparam_optional_default (p, _) -> julia_type p.pat_type

let cases_type = function
  | c :: _ -> julia_type c.c_lhs.pat_type
  | [] -> None

let function_types params body =
  List.map param_type params @
  (match body with
   | Tfunction_body _ -> []
   | Tfunction_cases { cases; _ } -> [cases_type cases])

(* Avoid specializing on every subtype of abstract arguments and on each
   distinct higher-order function while replaying the theory. *)
let nospecialize = function
  | Some ("Int" | "UInt8" | "String" | "Float64" | "Bool" | "Nothing"
         | "MLArray" | "MLBytes" | "Theorem") -> false
  | _ -> true

let arity_of_function params body =
  List.length params + (match body with Tfunction_cases _ -> 1 | _ -> 0)

(* A local function can have a single multi-argument entry point if no
   occurrence escapes or under-applies it. Check identifiers, not names,
   including uses inside nested closures and mutually recursive bindings. *)
let local_arity id rhs scope =
  match rhs.exp_desc with
  | Texp_function (params, body) ->
      let n = arity_of_function params body in
      let rec safe_prefix i = function
        | _ when i = n -> true
        | { fp_kind = Tparam_pat p; _ } :: rest ->
            pattern_irrefutable p && safe_prefix (i + 1) rest
        | _ -> false in
      if n <= 1 || not (safe_prefix 1 params) then None else
      let is_self e = match e.exp_desc with
        | Texp_ident (Path.Pident v, _, _) -> Ident.same v id
        | _ -> false in
      let default = Tast_iterator.default_iterator in
      let exception Escapes in
      let expr (self : Tast_iterator.iterator) e =
        match e.exp_desc with
        | Texp_apply (f, args) when is_self f && List.length args = n ->
            List.iter (function
              | Nolabel, Arg x -> self.expr self x
              | _ -> raise Escapes) args
        | _ when is_self e -> raise Escapes
        | _ -> default.expr self e in
      let iter = { default with expr } in
      (try List.iter (iter.expr iter) scope; Some n with Escapes -> None)
  | _ -> None

let emit_parameter_hints ctx args types =
  List.iter2 (fun a ty ->
    if nospecialize ty then emit_line ctx ("@nospecialize " ^ a)) args types

(* Begin mutually recursive expression code generation. *)
let rec is_pure (e : expression) =
  match e.exp_desc with
  | Texp_constant _ | Texp_ident _ | Texp_function _ -> true
  | Texp_field (x, _, _) -> is_pure x
  | Texp_tuple xs -> List.for_all (fun (_, x) -> is_pure x) xs
  | Texp_construct (_, _, xs) -> List.for_all is_pure xs
  | Texp_record { fields; extended_expression; _ } ->
      (match extended_expression with None -> true | Some x -> is_pure x) &&
      Array.for_all (fun ((_ld : Data_types.label_description), def) ->
        match def with Kept _ -> true | Overridden (_, x) -> is_pure x) fields
  | Texp_array (_, xs) -> List.for_all is_pure xs
  | _ -> false

and compile_pure ctx (e : expression) : string =
  match e.exp_desc with
  | Texp_constant c -> jconst_expr c
  | Texp_ident (p, _, _) ->
      let b = resolve_value_path ctx p e.exp_loc in
      binding_value_expr e.exp_loc b
  | Texp_function (params, body) -> make_lambda_value ctx params body
  | Texp_field (x, _, (ld : Data_types.label_description)) ->
      let li = lookup_label ld e.exp_loc in
      let b = compile_pure ctx x in
      Printf.sprintf "getfield((%s), :f%d)" b (li.l_pos + 1)
  | Texp_tuple xs ->
      jtuple_string (List.map (fun (_, x) -> compile_pure ctx x) xs)
  | Texp_construct (_, cd, xs) ->
      let rc = resolve_ctor cd e.exp_loc in
      let args = List.map (compile_pure ctx) xs in
      compile_ctor_expr rc e.exp_loc args
  | Texp_record { fields; extended_expression; _ } ->
      compile_record_expr ctx fields extended_expression e.exp_loc
  | Texp_array (_, xs) ->
      "MLArray(Any[" ^ String.concat ", " (List.map (compile_pure ctx) xs) ^ "])"
  | _ -> err e.exp_loc "internal: non-pure expression in pure compiler"

and compile_record_expr ctx fields extended_expression loc =
  let nfields = Array.length fields in
  if nfields = 0 then err loc "empty record expression";
  let ((first_ld : Data_types.label_description), _) = fields.(0) in
  let first_li = lookup_label first_ld loc in
  let rec_sym = first_li.l_rec_sym in
  let vals = Array.make nfields "" in
  let base_expr =
    match extended_expression with
    | None -> None
    | Some x ->
        if is_pure x then Some (compile_pure ctx x)
        else
          let ex = compile_exp_in_rec ctx x in
          let t = fresh_name "recbase" in
          emit_line ctx (t ^ " = " ^ ex);
          Some t in
  let nonpure_fields = ref [] in
  for i = nfields - 1 downto 0 do
    let (ld : Data_types.label_description), def = fields.(i) in
    let li = lookup_label ld loc in
    match def with
    | Kept _ ->
        (match base_expr with
         | Some b -> vals.(li.l_pos) <- Printf.sprintf "getfield((%s), :f%d)" b (li.l_pos + 1)
         | None -> err loc "kept record field without base")
    | Overridden (_, x) ->
        if is_pure x then vals.(li.l_pos) <- compile_pure ctx x
        else begin
          let ex = compile_exp_in_rec ctx x in
          let t = fresh_name "rf" in
          emit_line ctx (t ^ " = " ^ ex);
          vals.(li.l_pos) <- t
        end
  done;
  ignore !nonpure_fields;
  rec_sym ^ "(" ^ String.concat ", " (Array.to_list vals) ^ ")"

and compile_exp_in_rec ctx e = compile_exp ctx e

and emit_cond_ctx ctx e =
  let ex = compile_exp ctx e in
  ex

and compile_function_body ctx params body exp_loc =
  let args = ref [] in
  List.iter (fun fp ->
    let a = fresh_name "a" in
    args := (fp, a) :: !args) params;
  let args = List.rev !args in
  let extra_case = match body with
    | Tfunction_cases { cases; param; loc; _ } ->
        let a = fresh_name "a" in
        Hashtbl.replace ctx.locals (ident_key param) (BLocal (a, None));
        Some (a, cases, loc)
    | Tfunction_body _ -> None in
  List.iter (fun (fp, a) -> emit_param_match ctx fp a) args;
  let result =
    match body with
    | Tfunction_body e -> compile_exp ctx e
    | Tfunction_cases { cases; loc; _ } ->
        let (a, cases, _l) = match extra_case with Some x -> x | None -> assert false in
        compile_match_cases ctx a (List.map (fun c -> (c.c_lhs, c.c_guard, c.c_rhs)) cases) loc in
  let all_args = List.map snd args @ (match extra_case with Some (a, _, _) -> [a] | None -> []) in
  (all_args, result)

and local_function ctx arity rhs =
  match arity, rhs.exp_desc with
  | Some _, Texp_function (params, body) ->
      let bctx = copy_ctx ~ind_delta:1 ctx in
      let args, result = compile_function_body bctx params body rhs.exp_loc in
      let types = function_types params body in
      let hints = copy_ctx ctx in
      emit_parameter_hints hints args types;
      "(" ^ String.concat ", " (List.map2 typed_name args types) ^ ") -> begin\n" ^
      Buffer.contents hints.out ^ Buffer.contents bctx.out ^ "    return " ^ result ^ "\nend"
  | _ -> compile_exp ctx rhs

and emit_param_match ctx fp arg =
  Hashtbl.replace ctx.locals (ident_key fp.fp_param) (BLocal (arg, None));
  match fp.fp_kind with
  | Tparam_pat p ->
      begin match p.pat_desc with
      | Tpat_any -> ()
      | Tpat_var (id, _, _) ->
          Hashtbl.replace ctx.locals (ident_key id) (BLocal (arg, None))
      | _ ->
          let alts = pattern_alts ctx p arg in
          install_pat_locals ctx p;
          emit_require_alts ctx p arg alts fp.fp_loc
      end
  | Tparam_optional_default _ ->
      err fp.fp_loc "optional function parameters unsupported in generated port"

and compile_match_cases ctx scrut (cases : (pattern * expression option * expression) list) fail_loc =
  (* Without guards the first matching alternative wins. A single branch
     chain avoids a flag, binder initialization and repeated fallthrough tests. *)
  let res = fresh_name "m" and donev = fresh_name "md" in
  if cases <> [] && List.for_all (fun (_, guard, _) -> Option.is_none guard) cases then begin
    let first = ref true in
    List.iter (fun (pat, _, rhs) ->
      let alts = pattern_alts ctx pat scrut in
      List.iter (fun alt ->
        let kw = if !first then "if " else "elseif " in
        first := false;
        emit_line ctx (kw ^ "(" ^ alt.cond ^ ")");
        let bctx = copy_ctx ~ind_delta:1 ctx in
        install_pat_locals bctx pat;
        emit_alt_binds bctx alt.binds;
        let re = compile_exp bctx rhs in
        emit_line bctx (res ^ " = " ^ re);
        append_ctx ctx bctx) alts) cases;
    emit_line ctx "else";
    let fctx = copy_ctx ~ind_delta:1 ctx in
    emit_throw_match fctx fail_loc;
    append_ctx ctx fctx;
    emit_line ctx "end";
    res
  end else begin
    emit_line ctx (res ^ " = nothing");
    emit_line ctx (donev ^ " = false");
    List.iter (fun (pat, guard, rhs) ->
      emit_line ctx ("if !" ^ donev);
      let cctx = copy_ctx ~ind_delta:1 ctx in
      emit_case_into cctx scrut pat guard rhs res donev;
      append_ctx ctx cctx;
      emit_line ctx "end") cases;
    emit_line ctx ("if !" ^ donev);
    let fctx = copy_ctx ~ind_delta:1 ctx in
    emit_throw_match fctx fail_loc;
    append_ctx ctx fctx;
    emit_line ctx "end";
    res
  end

and emit_case_into ctx scrut pat guard rhs res donev =
  let alts = pattern_alts ctx pat scrut in
  install_pat_locals ctx pat;
  let ids = pat_bound_ids pat in
  let emit_rhs cctx =
    match guard with
    | None ->
        let re = compile_exp cctx rhs in
        emit_line cctx (res ^ " = " ^ re);
        emit_line cctx (donev ^ " = true")
    | Some g ->
        let ge = compile_exp cctx g in
        emit_line cctx ("if (" ^ ge ^ ")");
        let gctx = copy_ctx ~ind_delta:1 cctx in
        let re = compile_exp gctx rhs in
        emit_line gctx (res ^ " = " ^ re);
        emit_line gctx (donev ^ " = true");
        append_ctx cctx gctx;
        emit_line cctx "end" in
  match alts with
  | [ { cond = "true"; binds } ] ->
      emit_alt_binds ctx binds;
      emit_rhs ctx
  | _ ->
      List.iter (fun id -> emit_line ctx (jlocal id ^ " = nothing")) ids;
      List.iteri (fun i a ->
        let kw = if i = 0 then "if " else "elseif " in
        emit_line ctx (kw ^ "(" ^ a.cond ^ ")");
        let bctx = copy_ctx ~ind_delta:1 ctx in
        emit_alt_binds bctx a.binds;
        emit_rhs bctx;
        append_ctx ctx bctx) alts;
      emit_line ctx "end"

and make_lambda_value ctx params body =
  let stages =
    List.map (fun fp -> `Param fp) params @
    (match body with
     | Tfunction_body _ -> []
     | Tfunction_cases { cases; param; loc; _ } -> [ `Cases (param, cases, loc) ]) in
  let final_exp = match body with Tfunction_body e -> Some e | _ -> None in
  let rec build parent_ctx stages =
    match stages with
    | [] ->
        (match final_exp with
         | Some e ->
             let bctx = { parent_ctx with out = Buffer.create 256; ind = parent_ctx.ind + 1;
                          locals = Hashtbl.copy parent_ctx.locals } in
            let re = compile_exp bctx e in
            let buf = Buffer.contents bctx.out in
            "() -> begin\n" ^
            buf ^ "    return " ^ re ^ "\nend"
         | None -> err Location.none "empty function stage")
    | stage :: rest ->
        let arg = fresh_name "a" in
        let ty = match stage with
          | `Param fp -> param_type fp
          | `Cases (_, cases, _) -> cases_type cases in
        let bctx = { parent_ctx with out = Buffer.create 256; ind = parent_ctx.ind + 1;
                     locals = Hashtbl.copy parent_ctx.locals } in
        let result_opt =
          match stage with
          | `Param fp ->
              emit_param_match bctx fp arg;
              if rest = [] then begin
                match final_exp with
                | Some e ->
                    let re = compile_exp bctx e in
                    Some re
                | None -> None
              end else begin
                let inner = build bctx rest in
                emit_line bctx ("return " ^ inner);
                None
              end
          | `Cases (param, cases, loc) ->
              Hashtbl.replace bctx.locals (ident_key param) (BLocal (arg, None));
              let res = compile_match_cases bctx arg
                  (List.map (fun c -> (c.c_lhs, c.c_guard, c.c_rhs)) cases) loc in
              Some res in
        let buf = Buffer.contents bctx.out in
        "(" ^ typed_name arg ty ^ ") -> begin\n" ^
        (if nospecialize ty then "    @nospecialize " ^ arg ^ "\n" else "") ^ buf ^
        (match result_opt with Some re -> "    return " ^ re ^ "\n" | None -> "") ^
        "end"
  in
  build ctx stages

and emit_execute ctx e =
  let ex = compile_exp ctx e in
  if not (is_pure e) then
    let d = fresh_name "disc" in
    emit_line ctx (d ^ " = " ^ ex)

and emit_pattern_branch ctx alts ~on_fail =
  let ids = [] in
  ignore ids;
  match alts with
  | [ { cond = "true"; binds } ] -> emit_alt_binds ctx binds
  | _ ->
      List.iteri (fun i a ->
        let kw = if i = 0 then "if " else "elseif " in
        emit_line ctx (kw ^ "(" ^ a.cond ^ ")");
        let bctx = copy_ctx ~ind_delta:1 ctx in
        emit_alt_binds bctx a.binds;
        append_ctx ctx bctx) alts;
      emit_line ctx "else";
      let fctx = copy_ctx ~ind_delta:1 ctx in
      on_fail fctx;
      append_ctx ctx fctx;
      emit_line ctx "end"

and compile_exp ctx (e : expression) : string =
  if is_pure e then compile_pure ctx e else
  match e.exp_desc with
  | Texp_constant _ | Texp_ident _ | Texp_function _ ->
      err e.exp_loc "internal: pure descriptor reached impure compiler"
  | Texp_field (x, _, (ld : Data_types.label_description)) ->
      let li = lookup_label ld e.exp_loc in
      let be = compile_exp ctx x in
      Printf.sprintf "getfield((%s), :f%d)" be (li.l_pos + 1)
  | Texp_tuple xs ->
      let n = List.length xs in
      let vals = Array.make n "" in
      for i = n - 1 downto 0 do
        let x = List.nth xs i |> snd in
        if is_pure x then vals.(i) <- compile_pure ctx x
        else begin
          let ex = compile_exp ctx x in
          let t = fresh_name "tp" in
          emit_line ctx (t ^ " = " ^ ex);
          vals.(i) <- t
        end
      done;
      jtuple_string (Array.to_list vals)
  | Texp_array (_, xs) ->
      let n = List.length xs in
      let vals = Array.make n "" in
      for i = n - 1 downto 0 do
        let x = List.nth xs i in
        if is_pure x then vals.(i) <- compile_pure ctx x
        else begin
          let ex = compile_exp ctx x in
          let t = fresh_name "ay" in
          emit_line ctx (t ^ " = " ^ ex);
          vals.(i) <- t
        end
      done;
      "MLArray(Any[" ^ String.concat ", " (Array.to_list vals) ^ "])"
  | Texp_construct (_, cd, xs) ->
      let rc = resolve_ctor cd e.exp_loc in
      let n = List.length xs in
      let vals = Array.make n "" in
      for i = n - 1 downto 0 do
        let x = List.nth xs i in
        if is_pure x then vals.(i) <- compile_pure ctx x
        else begin
          let ex = compile_exp ctx x in
          let t = fresh_name "c" in
          emit_line ctx (t ^ " = " ^ ex);
          vals.(i) <- t
        end
      done;
      compile_ctor_expr rc e.exp_loc (Array.to_list vals)
  | Texp_record { fields; extended_expression; _ } ->
      compile_record_expr ctx fields extended_expression e.exp_loc
  | Texp_setfield (base, _, (ld : Data_types.label_description), rhs) ->
      let li = lookup_label ld e.exp_loc in
      let vexpr =
        if is_pure rhs then compile_pure ctx rhs
        else begin
          let ex = compile_exp ctx rhs in
          let t = fresh_name "sv" in
          emit_line ctx (t ^ " = " ^ ex);
          t
        end in
      let bexpr =
        if is_pure base then compile_pure ctx base
        else begin
          let ex = compile_exp ctx base in
          let t = fresh_name "sr" in
          emit_line ctx (t ^ " = " ^ ex);
          t
        end in
      emit_line ctx (Printf.sprintf "setfield!(%s, :f%d, %s)" bexpr (li.l_pos + 1) vexpr);
      "nothing"
  | Texp_ifthenelse (c, t, fopt) ->
      let ce = compile_exp ctx c in
      let res = fresh_name "ifr" in
      emit_line ctx (res ^ " = nothing");
      emit_line ctx ("if (" ^ ce ^ ")");
      let tctx = copy_ctx ~ind_delta:1 ctx in
      let re = compile_exp tctx t in
      emit_line tctx (res ^ " = " ^ re);
      append_ctx ctx tctx;
      (match fopt with
       | Some f ->
           emit_line ctx "else";
           let fctx = copy_ctx ~ind_delta:1 ctx in
           let fe = compile_exp fctx f in
           emit_line fctx (res ^ " = " ^ fe);
           append_ctx ctx fctx
       | None -> ());
      emit_line ctx "end";
      res
  | Texp_match (scrut_e, ccases, vcases, _) ->
      if vcases <> [] then err e.exp_loc "effect match cases unsupported";
      let cases = List.map (fun c ->
        match Typedtree.split_pattern c.c_lhs with
        | Some p, None -> (p, c.c_guard, c.c_rhs)
        | _ -> err c.c_lhs.pat_loc "exception/effect match clause unsupported") ccases in
      let sexpr = compile_exp ctx scrut_e in
      let sv = fresh_name "scrut" in
      emit_line ctx (sv ^ " = " ^ sexpr);
      compile_match_cases ctx sv cases e.exp_loc
  | Texp_try (body, cases, _) ->
      let res = fresh_name "tryr" in
      let donev = fresh_name "tryd" in
      emit_line ctx (res ^ " = nothing");
      emit_line ctx "try";
      let bctx = copy_ctx ~ind_delta:1 ctx in
      let be = compile_exp bctx body in
      emit_line bctx (res ^ " = " ^ be);
      append_ctx ctx bctx;
      let errv = fresh_name "exn" in
      emit_line ctx ("catch " ^ errv);
      let hctx = copy_ctx ~ind_delta:1 ctx in
      emit_line hctx ("if !(" ^ errv ^ " isa MLException); rethrow(); end");
      emit_line hctx (donev ^ " = false");
      List.iter (fun c ->
        emit_line hctx ("if !" ^ donev);
        let cctx = copy_ctx ~ind_delta:1 hctx in
        emit_case_into cctx errv c.c_lhs c.c_guard c.c_rhs res donev;
        append_ctx hctx cctx;
        emit_line hctx "end") cases;
      emit_line hctx ("if !" ^ donev ^ "; rethrow(); end");
      append_ctx ctx hctx;
      emit_line ctx "end";
      res
  | Texp_sequence (a, b) ->
      emit_execute ctx a;
      compile_exp ctx b
  | Texp_while (c, body) ->
      emit_line ctx "while true";
      let lctx = copy_ctx ~ind_delta:1 ctx in
      let ce = compile_exp lctx c in
      emit_line lctx ("if !(" ^ ce ^ "); break; end");
      emit_execute lctx body;
      append_ctx ctx lctx;
      emit_line ctx "end";
      "nothing"
  | Texp_for (id, _pat, a, b, dir, body) ->
      let ae = compile_exp ctx a in
      let at = fresh_name "lo" in
      emit_line ctx (at ^ " = " ^ ae);
      let be = compile_exp ctx b in
      let bt = fresh_name "hi" in
      emit_line ctx (bt ^ " = " ^ be);
      let jv = jlocal id in
      Hashtbl.replace ctx.locals (ident_key id) (BLocal (jv, None));
      let range = if dir = Upto then at ^ ":" ^ bt else at ^ ":-1:" ^ bt in
      emit_line ctx ("for " ^ jv ^ " = " ^ range);
      let lctx = copy_ctx ~ind_delta:1 ctx in
      emit_execute lctx body;
      append_ctx ctx lctx;
      emit_line ctx "end";
      "nothing"
  | Texp_assert (cond, loc) ->
      let ce = compile_exp ctx cond in
      let l = loc.Location.loc_start in
      emit_line ctx (Printf.sprintf "if !(%s); ml_assert_failure(%s, %d); end"
        ce (string_bytes_literal (Filename.basename l.Lexing.pos_fname)) l.Lexing.pos_lnum);
      "nothing"
  | Texp_lazy x ->
      let lz = fresh_name "lazy" in
      let bctx = { ctx with out = Buffer.create 256; ind = ctx.ind + 1;
                   locals = Hashtbl.copy ctx.locals } in
      let xe = compile_exp bctx x in
      emit_line bctx ("return " ^ xe);
      let body = Buffer.contents bctx.out in
      emit_line ctx (lz ^ " = ml_lazy(() -> begin");
      emit_raw ctx body;
      emit_line ctx "end)";
      lz
  | Texp_let (rf, vbs, body) ->
      (match rf with
       | Nonrecursive ->
           List.iter (fun vb ->
             let pat = vb.vb_pat in
             match pat.pat_desc with
             | Tpat_any ->
                 let ex = compile_exp ctx vb.vb_expr in
                 if not (is_pure vb.vb_expr) then begin
                   let d = fresh_name "d" in emit_line ctx (d ^ " = " ^ ex)
                 end
             | Tpat_var (id, _, _) ->
                 let arity = local_arity id vb.vb_expr [body] in
                 let ex = local_function ctx arity vb.vb_expr in
                 let jv = jlocal id in
                 emit_line ctx (jv ^ " = " ^ ex);
                 Hashtbl.replace ctx.locals (ident_key id) (BLocal (jv, arity))
             | _ ->
                 let ex = compile_exp ctx vb.vb_expr in
                 let tmp = fresh_name "lv" in
                 emit_line ctx (tmp ^ " = " ^ ex);
                 let alts = pattern_alts ctx pat tmp in
                 install_pat_locals ctx pat;
                 let ids = pat_bound_ids pat in
                 (match alts with
                  | [ { cond = "true"; binds } ] -> emit_alt_binds ctx binds
                  | _ ->
                      List.iter (fun id -> emit_line ctx (jlocal id ^ " = nothing")) ids;
                      emit_pattern_branch ctx alts ~on_fail:(fun fctx -> emit_throw_match fctx vb.vb_loc))
           ) vbs;
           compile_exp ctx body
       | Recursive ->
           let scope = body :: List.map (fun vb -> vb.vb_expr) vbs in
           let cells = List.map (fun vb ->
             match vb.vb_pat.pat_desc with
             | Tpat_var (id, _, _) ->
                 let cell = fresh_name "cell" in
                 emit_line ctx (cell ^ " = MLRef(nothing)");
                 let arity = local_arity id vb.vb_expr scope in
                 Hashtbl.replace ctx.locals (ident_key id) (BExpr (cell ^ "[]", arity));
                 (cell, arity)
             | _ -> err vb.vb_loc "recursive pattern binding unsupported") vbs in
           List.iter2 (fun vb (cell, arity) ->
             let ex = local_function ctx arity vb.vb_expr in
             emit_line ctx (cell ^ "[] = " ^ ex)) vbs cells;
           compile_exp ctx body)
  | Texp_apply (f, args) ->
      compile_apply ctx e f args
  | Texp_struct_item (it, rest) ->
      (match it.str_desc with
       | Tstr_module mb -> (!compile_local_module_hook) ctx mb
       | Tstr_open _ -> ()
       | Tstr_type _ | Tstr_exception _ -> ()
       | _ -> err it.str_loc "local structure item unsupported in expression");
      compile_exp ctx rest
  | Texp_unreachable -> "error(\"unreachable\")"
  | _ -> err e.exp_loc "unsupported expression form"

and compile_apply ctx whole f args =
  let key_opt = external_key_of_ident_exp ctx f in
  let key = match key_opt with Some k -> k | None -> "" in
  if key = "Stdlib.&&" || key = "Stdlib.||" then begin
    let isand = key = "Stdlib.&&" in
    let exps = List.map (fun (_, a) -> match a with Arg x -> x | Omitted () -> err whole.exp_loc "omitted argument") args in
    match exps with
    | [lhs; rhs] ->
        let le = compile_exp ctx lhs in
        let lt = fresh_name "bl" in
        emit_line ctx (lt ^ " = " ^ le);
        let res = fresh_name "br" in
        emit_line ctx (res ^ " = " ^ (if isand then "false" else "true"));
        emit_line ctx ("if " ^ (if isand then lt else "!(" ^ lt ^ ")"));
        let rctx = copy_ctx ~ind_delta:1 ctx in
        let re = compile_exp rctx rhs in
        emit_line rctx (res ^ " = " ^ re);
        append_ctx ctx rctx;
        emit_line ctx "end";
        res
    | _ -> err whole.exp_loc "bad boolean operator application"
  end else if key = "Stdlib.Hashtbl.create" then begin
    let args2 = List.filter (fun (lbl, _) ->
      match lbl with Optional "random" -> false | _ -> true) args in
    compile_generic_apply ctx whole f args2
  end else if key = "Stdlib.Format.printf" || key = "Stdlib.Printf.printf" || key = "Stdlib.Printf.sprintf" then begin
    let fmt_expr, extra =
      match args with
      | (Nolabel, Arg fe) :: rest -> (fe, rest)
      | _ -> err whole.exp_loc "format application without literal argument" in
    let tokens = compile_format_expr fmt_expr in
    let tok_expr = jtuple_string tokens in
    let extra_exps = List.map (fun (_, a) -> match a with Arg x -> x | Omitted () -> err whole.exp_loc "omitted format argument") extra in
    let ne = List.length extra_exps in
    let vals = Array.make ne "" in
    for i = ne - 1 downto 0 do
      let x = List.nth extra_exps i in
      if is_pure x then vals.(i) <- compile_pure ctx x
      else begin
        let ex = compile_exp ctx x in
        let t = fresh_name "fa" in
        emit_line ctx (t ^ " = " ^ ex);
        vals.(i) <- t
      end
    done;
    let fname = match key with
      | "Stdlib.Format.printf" -> "ml_format_printf_tokens"
      | "Stdlib.Printf.printf" -> "ml_printf_printf_tokens"
      | _ -> "ml_printf_sprintf_tokens" in
    Printf.sprintf "%s(%s, %s)" fname tok_expr (jtuple_string (Array.to_list vals))
  end else
    compile_generic_apply ctx whole f args

and compile_generic_apply ctx whole f args =
  let arg_list = List.map (fun (lbl, a) ->
    match a with
    | Arg x -> x
    | Omitted () -> err whole.exp_loc "omitted argument in application") args in
  ignore args;
  let nargs = List.length arg_list in
  let vals = Array.make nargs "" in
  for i = nargs - 1 downto 0 do
    let x = List.nth arg_list i in
    if is_pure x then vals.(i) <- compile_pure ctx x
    else begin
      let ex = compile_exp ctx x in
      let t = fresh_name "ar" in
      emit_line ctx (t ^ " = " ^ ex);
      vals.(i) <- t
    end
  done;
  let arg_arr = Array.to_list vals in
  let direct = direct_target ctx f in
  (* Only use Julia identity where it coincides with OCaml equality.
     In particular, keep structural comparison for terms and nonempty
     lists and OCaml's numeric equality for floating-point values. *)
  let immediate = match arg_list, arg_arr with
    | [x; _], [a; b] ->
        (match julia_type x.exp_type with
         | Some ("Int" | "Bool" | "UInt8" | "Nothing") -> true
         | Some "PList" -> a = "NIL" || b = "NIL"
         | _ -> false)
    | _ -> false in
  match direct with
  | Some (DExt (("ml_eq" | "ml_neq") as op, 2)) when immediate ->
      let op = if op = "ml_eq" then " === " else " !== " in
      "(" ^ String.concat op arg_arr ^ ")"
  | Some (DGen (sym, a)) when nargs = a ->
      sym ^ "(" ^ String.concat ", " arg_arr ^ ")"
  | Some (DExt (jn, a)) when nargs = a ->
      jn ^ "(" ^ String.concat ", " arg_arr ^ ")"
  | Some (DKernel (sym, a)) when nargs = a ->
      sym ^ "(" ^ String.concat ", " arg_arr ^ ")"
  | _ ->
      let fval =
        if is_pure f then compile_pure ctx f
        else begin
          let ex = compile_exp ctx f in
          let t = fresh_name "fn" in
          emit_line ctx (t ^ " = " ^ ex);
          t
        end in
      if nargs = 0 then fval
      else begin
        let acc = ref ("(" ^ fval ^ ")") in
        List.iter (fun a -> acc := "(" ^ !acc ^ ")(" ^ a ^ ")") arg_arr;
        !acc
      end

(* ------------------------------------------------------------------------- *)
(* Function definitions, values, modules, and structure traversal             *)
(* ------------------------------------------------------------------------- *)

let emit_param_validation ctx fp arg =
  match fp.fp_kind with
  | Tparam_pat p ->
      if not (pattern_irrefutable p) then begin
        let alts = pattern_alts ctx p arg in
        let cond = pattern_alt_condition alts in
        if cond <> "true" then begin
          emit_line ctx ("if !(" ^ cond ^ ")");
          let bctx = copy_ctx ~ind_delta:1 ctx in
          emit_throw_match bctx fp.fp_loc;
          append_ctx ctx bctx;
          emit_line ctx "end"
        end
      end
  | Tparam_optional_default _ -> err fp.fp_loc "optional parameter unsupported"

let compile_function_def ctx name params body loc =
  let arity = arity_of_function params body in
  let fctx = { ctx with out = Buffer.create 1024; ind = ctx.ind + 1;
               locals = Hashtbl.create 32; local_context = false } in
  let (all_args, result) = compile_function_body fctx params body loc in
  emit_line fctx ("return " ^ result);
  let types = function_types params body in
  let param_flags = List.map nospecialize types in
  let declarations = List.map2 typed_name all_args types in
  let body_text = Buffer.contents fctx.out in
  Buffer.clear fctx.out;
  emit_parameter_hints fctx all_args types;
  Buffer.add_string fctx.out body_text;
  emit_line ctx ("function " ^ name ^ "(" ^ String.concat ", " declarations ^ ")");
  append_ctx ctx fctx;
  emit_line ctx "end";
  if arity > 1 then begin
    let argnames = Array.init arity (fun _ -> fresh_name "a") in
    let first_arg = argnames.(0) in
    let first_ns = List.hd param_flags in
    let uctx = { ctx with out = Buffer.create 512; ind = ctx.ind + 1;
                 locals = Hashtbl.create 16; local_context = false } in
    if first_ns then emit_line uctx ("@nospecialize " ^ first_arg);
    if params <> [] then emit_param_validation uctx (List.hd params) first_arg;
    let rec build i =
      if i >= arity then
        name ^ "(" ^ String.concat ", " (Array.to_list argnames) ^ ")"
      else begin
        let a = argnames.(i) in
        let bctx = { uctx with out = Buffer.create 256; ind = uctx.ind + 1;
                     locals = Hashtbl.create 8 } in
        if i < List.length params && i < arity - 1 then
          emit_param_validation bctx (List.nth params i) a;
        let inner = build (i + 1) in
        emit_line bctx ("return " ^ inner);
        let nsflag = List.nth param_flags i in
        "(" ^ typed_name a (List.nth types i) ^ ") -> begin\n" ^
        (if nsflag then "    @nospecialize " ^ a ^ "\n" else "") ^
        Buffer.contents bctx.out ^ "end"
      end in
    (* The first argument was checked above. A refutable middle
       pattern still needs the staged closure to fail at the right time. *)
    let chain = match arity, params with
      | 2, _ -> Printf.sprintf "Port._Bound2(%s, %s)" name first_arg
      | 3, _ :: { fp_kind = Tparam_pat p; _ } :: _ when pattern_irrefutable p ->
          Printf.sprintf "Port._Bound3(%s, %s)" name first_arg
      | _ -> build 1 in
    emit_line uctx ("return " ^ chain);
    emit_line ctx ("function " ^ name ^ "(" ^ typed_name first_arg (List.hd types) ^ ")");
    append_ctx ctx uctx;
    emit_line ctx "end"
  end

let propagated_static_arity ctx rhs =
  match rhs.exp_desc with
  | Texp_ident (p, _, _) ->
      (try
         match resolve_value_path ctx p rhs.exp_loc with
         | BGen (_, Some a) -> Some a
         | _ -> None
       with Gen_error _ -> None)
  | _ -> None

let emit_const_let ctx target build_result =
  let ictx = { ctx with out = Buffer.create 512; ind = ctx.ind + 1;
               locals = Hashtbl.create 32; local_context = false } in
  let result = build_result ictx in
  emit_line ictx result;
  emit_line ctx ("const " ^ target ^ " = let");
  append_ctx ctx ictx;
  emit_line ctx "end"

let compile_static_nonfunction_binding ctx curmod vb =
  let pat = vb.vb_pat in
  match pat.pat_desc with
  | Tpat_var (id, _, _) ->
      let bname = fresh_name "g" in
      emit_const_let ctx bname (fun ictx ->
        compile_exp ictx vb.vb_expr);
      let ar = propagated_static_arity ctx vb.vb_expr in
      let b = BGen (bname, ar) in
      bind_value ctx id b;
      Hashtbl.replace curmod.members (Ident.name id) b
  | Tpat_any ->
      let rname = fresh_name "evalres" in
      emit_const_let ctx rname (fun ictx ->
        let ex = compile_exp ictx vb.vb_expr in
        if not (is_pure vb.vb_expr) then begin
          let d = fresh_name "d" in emit_line ictx (d ^ " = " ^ ex)
        end;
        "nothing")
  | _ ->
     let ids = pat_bound_ids pat in
     let rname = fresh_name "initres" in
     emit_const_let ctx rname (fun ictx ->
        let ex = compile_exp ictx vb.vb_expr in
        let tmp = fresh_name "lv" in
        emit_line ictx (tmp ^ " = " ^ ex);
        emit_require_pattern ictx pat tmp vb.vb_loc;
        let vals = List.map (fun id -> jlocal id) ids in
        jtuple_string vals);
      List.iteri (fun i id ->
        let bname = fresh_name "g" in
        emit_line ctx (Printf.sprintf "const %s = getfield(%s, %d)" bname rname (i + 1));
        let b = BGen (bname, None) in
        bind_value ctx id b;
        Hashtbl.replace curmod.members (Ident.name id) b) ids

let compile_static_value_item ctx curmod recursive vbs =
  if recursive then begin
    let plans = List.map (fun vb ->
      match vb.vb_pat.pat_desc with
      | Tpat_var (id, _, _) ->
          begin match vb.vb_expr.exp_desc with
          | Texp_function (params, body) ->
              let ar = arity_of_function params body in
              let sym = fresh_name "g" in
              let b = BGen (sym, Some ar) in
              bind_value ctx id b;
              Hashtbl.replace curmod.members (Ident.name id) b;
              `Fun (sym, params, body, vb)
          | Texp_lazy _ ->
              let sym = fresh_name "g" in
              let b = BGen (sym, None) in
              bind_value ctx id b;
              Hashtbl.replace curmod.members (Ident.name id) b;
              `Lazy (sym, vb)
          | _ -> err vb.vb_loc "unsupported non-function recursive top-level binding"
          end
      | _ -> err vb.vb_loc "unsupported recursive pattern binding") vbs in
    List.iter (function
      | `Fun (sym, params, body, vb) ->
          compile_function_def ctx sym params body vb.vb_loc
      | `Lazy (sym, vb) ->
          emit_const_let ctx sym (fun ictx -> compile_exp ictx vb.vb_expr)
    ) plans
  end else
    List.iter (fun vb ->
      match vb.vb_pat.pat_desc, vb.vb_expr.exp_desc with
      | Tpat_var (id, _, _), Texp_function (params, body) ->
          let ar = arity_of_function params body in
          let sym = fresh_name "g" in
          let b = BGen (sym, Some ar) in
          bind_value ctx id b;
          Hashtbl.replace curmod.members (Ident.name id) b;
          compile_function_def ctx sym params body vb.vb_loc
      | _ -> compile_static_nonfunction_binding ctx curmod vb
    ) vbs

let emit_discard_if_needed ctx e ex =
  if not (is_pure e) then begin
    let d = fresh_name "d" in
    emit_line ctx (d ^ " = " ^ ex)
  end

let compile_eval_item ctx e =
  let rname = fresh_name "evalres" in
  emit_const_let ctx rname (fun ictx ->
    let ex = compile_exp ictx e in
    ignore (emit_discard_if_needed ictx e ex);
    "nothing")

(* Determine whether an expression is the inliner's loaded_files digest write. *)
let is_digest_eval e =
  match e.exp_desc with
  | Texp_apply (f, args) ->
      let fname = match f.exp_desc with
        | Texp_ident (p, _, _) -> path_join p
        | _ -> "" in
      (match args with
       | (_, Arg lhs) :: _ ->
           let lname = match lhs.exp_desc with
             | Texp_ident (p, _, _) -> path_join p
             | _ -> "" in
           fname = "Stdlib.:=" && lname = "Hol_loader.loaded_files"
       | _ -> false)
  | _ -> false

let is_host_eval file e =
  let fname = match e.exp_desc with
    | Texp_apply (f, _) ->
        (match f.exp_desc with Texp_ident (p, _, _) -> path_join p | _ -> "")
    | _ -> "" in
  (file = "system.ml" && (fname = "Stdlib.Gc.set" || fname = "Stdlib.Sys.catch_break"))

let rec compile_static_module_expr ctx m =
  match m.mod_desc with
  | Tmod_structure s ->
      let info = new_module_info () in
      compile_static_structure_items ctx info s.str_items;
      MVInternal info
  | Tmod_ident (p, _) -> resolve_module_path ctx p
  | Tmod_constraint (a, _, _, _) -> compile_static_module_expr ctx a
  | Tmod_functor (p, body) ->
      let pid = match p with
        | Typedtree.Named (Some id, _, _) -> Some id
        | _ -> None in
      MVFunctor {
        fd_param = pid; fd_body = body;
        fd_subst = Hashtbl.copy ctx.subst_values;
        fd_mods = Hashtbl.copy ctx.mod_subst;
        fd_loc = m.mod_loc;
      }
  | Tmod_apply (fa, fb, _) ->
      let fv = compile_static_module_expr ctx fa in
      let bv = compile_static_module_expr ctx fb in
      apply_functor ctx fv bv m.mod_loc
  | Tmod_apply_unit _ -> err m.mod_loc "unit functor application unsupported"
  | Tmod_unpack _ -> err m.mod_loc "first-class module unpack unsupported"

and apply_functor ctx fv bv loc =
  match fv with
  | MVExternal "Stdlib.Map.Make" -> make_std_module ctx bv false loc
  | MVExternal "Stdlib.Set.Make" -> make_std_module ctx bv true loc
  | MVFunctor fd ->
      let sv = Hashtbl.copy fd.fd_subst in
      Hashtbl.iter (fun k v -> Hashtbl.replace sv k v) ctx.subst_values;
      let ms = Hashtbl.copy fd.fd_mods in
      Hashtbl.iter (fun k v -> Hashtbl.replace ms k v) ctx.mod_subst;
      (match fd.fd_param with Some id -> Hashtbl.replace ms (ident_key id) bv | None -> ());
      let scctx = { ctx with locals = Hashtbl.create 16; subst_values = sv;
                    mod_subst = ms; dynamic = true; local_context = false } in
      compile_static_module_expr scctx fd.fd_body
  | _ -> err loc "unsupported functor application"

and make_std_module ctx bv is_set loc =
  let cmp_binding =
    match bv with
    | MVInternal info ->
        (match Hashtbl.find_opt info.members "compare" with
         | Some b -> b
         | None -> err loc "Set/Map functor argument lacks compare")
    | MVExternal prefix -> BExt (prefix ^ ".compare")
    | _ -> err loc "Set/Map functor argument is not a module with compare" in
  let cmp_expr = binding_value_expr loc cmp_binding in
  let sym = fresh_name "mod" in
  let maker = if is_set then "ml_std_set_make" else "ml_std_map_make" in
  emit_line ctx ("const " ^ sym ^ " = " ^ maker ^ "(" ^ cmp_expr ^ ")");
  let info = new_module_info () in
  info.runtime_obj <- Some sym;
  MVInternal info

and compile_static_structure_items ctx curmod items =
  List.iter (fun it -> compile_static_structure_item ctx curmod it) items

and compile_static_structure_item ctx curmod it =
  let file = basename it.str_loc in
  if file = "fusion.ml" then begin
    match it.str_desc with
    | Tstr_module mb ->
        (match mb.mb_id with
         | Some id when Ident.name id = "Hol" -> bind_module ctx id MVKernel
         | _ -> ())
    | Tstr_include inc -> compile_include ctx curmod inc
    | Tstr_value (_, vbs) ->
        List.iter (fun vb ->
          match vb.vb_pat.pat_desc with
          | Tpat_var (id, _, _) ->
              (match Hashtbl.find_opt kernel_table (Ident.name id) with
               | Some b ->
                   bind_value ctx id b;
                   Hashtbl.replace curmod.members (Ident.name id) b
               | None -> ())
          | _ -> ()) vbs
    | _ -> ()
  end else
    match it.str_desc with
    | Tstr_value (rf, vbs) ->
        compile_static_value_item ctx curmod (rf = Recursive) vbs
    | Tstr_module mb ->
        let mv = compile_static_module_expr ctx mb.mb_expr in
        (match mb.mb_id with
         | Some id ->
             bind_module ctx id mv;
             Hashtbl.replace curmod.submods (Ident.name id) mv
         | None -> ())
    | Tstr_recmodule _ -> err it.str_loc "recursive module groups unsupported"
    | Tstr_include inc -> compile_include ctx curmod inc
    | Tstr_open od -> compile_open ctx od
    | Tstr_eval (e, _) ->
        if is_digest_eval e || is_host_eval file e then ()
        else compile_eval_item ctx e
    | Tstr_exception _ | Tstr_type _ | Tstr_modtype _ | Tstr_attribute _
    | Tstr_class _ | Tstr_class_type _ | Tstr_typext _ -> ()
    | Tstr_primitive _ -> err it.str_loc "external primitive declaration unsupported"

and compile_include ctx curmod inc =
  let mv = compile_static_module_expr ctx inc.incl_mod in
  let bind_item = function
    | Types.Sig_value (id, _, _) ->
        let name = Ident.name id in
        let b = match lookup_member_value mv name with
          | Some b -> b
          | None ->
              (match mv with
               | MVExternal prefix -> BExt (prefix ^ "." ^ name)
               | _ -> err inc.incl_loc ("included value not found: " ^ name)) in
        bind_value ctx id b;
        Hashtbl.replace curmod.members name b
    | Types.Sig_module (id, _, _, _, _) ->
        let name = Ident.name id in
        let smv = match mv with
          | MVExternal prefix -> MVExternal (prefix ^ "." ^ name)
          | MVInternal info ->
              (match Hashtbl.find_opt info.submods name with
               | Some m -> m
               | None -> err inc.incl_loc ("included module not found: " ^ name))
          | MVKernel -> MVKernel
          | MVFunctor _ -> err inc.incl_loc "included functor module unsupported" in
        bind_module ctx id smv;
        Hashtbl.replace curmod.submods name smv
    | _ -> () in
  List.iter bind_item inc.incl_type

and compile_open ctx od =
  let mv = compile_static_module_expr ctx od.open_expr in
  List.iter (function
    | Types.Sig_value (id, _, _) ->
        let name = Ident.name id in
        (match lookup_member_value mv name with
         | Some b -> bind_value ctx id b
         | None ->
             (match mv with
              | MVExternal prefix -> bind_value ctx id (BExt (prefix ^ "." ^ name))
              | _ -> ()))
    | Types.Sig_module (id, _, _, _, _) ->
        let name = Ident.name id in
        (match mv with
         | MVExternal prefix -> bind_module ctx id (MVExternal (prefix ^ "." ^ name))
         | MVInternal info ->
             (match Hashtbl.find_opt info.submods name with
              | Some smv -> bind_module ctx id smv
              | None -> ())
         | _ -> ())
    | _ -> ()) od.open_bound_items

(* Local modules inside function bodies. *)
let rec compile_local_module_expr ctx m =
  match m.mod_desc with
  | Tmod_structure s ->
      let info = new_module_info () in
      compile_local_structure_items ctx info s.str_items;
      MVInternal info
  | Tmod_ident (p, _) -> resolve_module_path ctx p
  | Tmod_constraint (a, _, _, _) -> compile_local_module_expr ctx a
  | Tmod_functor _ -> err m.mod_loc "local functor unsupported"
  | Tmod_apply _ -> err m.mod_loc "local functor application unsupported"
  | Tmod_apply_unit _ -> err m.mod_loc "local unit functor application unsupported"
  | Tmod_unpack _ -> err m.mod_loc "local unpack unsupported"

and compile_local_structure_items ctx info items =
  List.iter (fun it -> compile_local_structure_item ctx info it) items

and compile_local_structure_item ctx info it =
  let file = basename it.str_loc in
  if file = "fusion.ml" then () else
  match it.str_desc with
  | Tstr_value (rf, vbs) -> compile_local_value_item ctx info (rf = Recursive) vbs
  | Tstr_module mb ->
      (match mb.mb_id with
       | None -> ignore (compile_local_module_expr ctx mb.mb_expr)
       | Some id ->
           let mv = compile_local_module_expr ctx mb.mb_expr in
           Hashtbl.replace ctx.mod_subst (ident_key id) mv;
           Hashtbl.replace info.submods (Ident.name id) mv)
  | Tstr_include inc ->
      let mv = compile_local_module_expr ctx inc.incl_mod in
      List.iter (function
        | Types.Sig_value (id, _, _) ->
            let name = Ident.name id in
            let b = match lookup_member_value mv name with
              | Some b -> b
              | None ->
                  (match mv with
                   | MVExternal prefix -> BExt (prefix ^ "." ^ name)
                   | _ -> errored_value inc.incl_loc name) in
            Hashtbl.replace ctx.locals (ident_key id) b;
            Hashtbl.replace info.members name b
        | Types.Sig_module (id, _, _, _, _) ->
            let name = Ident.name id in
            let smv = match mv with
              | MVExternal prefix -> MVExternal (prefix ^ "." ^ name)
              | MVInternal mi ->
                  (match Hashtbl.find_opt mi.submods name with
                   | Some x -> x
                   | None -> errored_module inc.incl_loc name)
              | MVKernel -> MVKernel
              | MVFunctor _ -> errored_module inc.incl_loc name in
            Hashtbl.replace ctx.mod_subst (ident_key id) smv;
            Hashtbl.replace info.submods name smv
        | _ -> ()) inc.incl_type
  | Tstr_open od ->
      let mv = compile_local_module_expr ctx od.open_expr in
      List.iter (function
        | Types.Sig_value (id, _, _) ->
            let name = Ident.name id in
            (match lookup_member_value mv name with
             | Some b -> Hashtbl.replace ctx.locals (ident_key id) b
             | None -> (match mv with MVExternal prefix -> Hashtbl.replace ctx.locals (ident_key id) (BExt (prefix ^ "." ^ name)) | _ -> ()))
        | _ -> ()) od.open_bound_items
  | Tstr_eval (e, _) -> emit_execute ctx e
  | Tstr_type _ | Tstr_exception _ | Tstr_modtype _ | Tstr_attribute _ -> ()
  | _ -> err it.str_loc "local module item unsupported"

and compile_local_value_item ctx info recursive vbs =
  if recursive then begin
    let cells = List.map (fun vb ->
      match vb.vb_pat.pat_desc with
      | Tpat_var (id, _, _) ->
          let cell = fresh_name "cell" in
          emit_line ctx (cell ^ " = MLRef(nothing)");
          let b = BExpr (cell ^ "[]", None) in
          Hashtbl.replace ctx.locals (ident_key id) b;
          Hashtbl.replace info.members (Ident.name id) b;
          (cell, vb)
      | _ -> err vb.vb_loc "local recursive pattern unsupported") vbs in
    List.iter (fun (cell, vb) ->
      let ex = compile_exp ctx vb.vb_expr in
      emit_line ctx (cell ^ "[] = " ^ ex)) cells
  end else
    List.iter (fun vb ->
      let pat = vb.vb_pat in
      match pat.pat_desc with
      | Tpat_any -> emit_execute ctx vb.vb_expr
      | Tpat_var (id, _, _) ->
          let jv = jlocal id in
          let ex = compile_exp ctx vb.vb_expr in
          emit_line ctx (jv ^ " = " ^ ex);
          let b = BLocal (jv, None) in
          Hashtbl.replace ctx.locals (ident_key id) b;
          Hashtbl.replace info.members (Ident.name id) b
      | _ ->
          let ex = compile_exp ctx vb.vb_expr in
          let tmp = fresh_name "lv" in
          emit_line ctx (tmp ^ " = " ^ ex);
          emit_require_pattern ctx pat tmp vb.vb_loc;
          List.iter (fun id ->
            let b = BLocal (jlocal id, None) in
            Hashtbl.replace ctx.locals (ident_key id) b;
            Hashtbl.replace info.members (Ident.name id) b) (pat_bound_ids pat)) vbs

and errored_value loc name = err loc ("included local value not found: " ^ name)
and errored_module loc name = err loc ("included local module not found: " ^ name)

let () =
  compile_local_module_hook := (fun ctx mb ->
    match mb.mb_id with
    | None -> ignore (compile_local_module_expr ctx mb.mb_expr)
    | Some id ->
        let lctx = { ctx with local_context = true } in
        let mv = compile_local_module_expr lctx mb.mb_expr in
        Hashtbl.replace lctx.mod_subst (ident_key id) mv;
        ())

(* ------------------------------------------------------------------------- *)
(* Source segments, binding index, and main driver                            *)
(* ------------------------------------------------------------------------- *)

type segment = {
  seg_key : string;
  seg_name : string;
  seg_buf : Buffer.t;
}

let segments : segment list ref = ref []
let seg_by_key : (string, segment) Hashtbl.t = Hashtbl.create 64
let seg_counter = ref 0
let seen_non_hol = ref false

let expected_upstream_units = [
  "system.ml"; "lib.ml"; "fusion.ml"; "basics.ml"; "nets.ml"; "printer.ml";
  "preterm.ml"; "parser.ml"; "equal.ml"; "bool.ml"; "drule.ml"; "tactics.ml";
  "itab.ml"; "simp.ml"; "theorems.ml"; "ind_defs.ml"; "class.ml"; "trivia.ml";
  "canon.ml"; "meson.ml"; "firstorder.ml"; "metis.ml"; "thecops.ml"; "quot.ml";
  "impconv.ml"; "sat.ml"; "smt.ml"; "pair.ml"; "compute.ml"; "nums.ml";
  "recursion.ml"; "arith.ml"; "wf.ml"; "calc_num.ml"; "normalizer.ml";
  "grobner.ml"; "ind_types.ml"; "lists.ml"; "realax.ml"; "calc_int.ml";
  "realarith.ml"; "real.ml"; "calc_rat.ml"; "int.ml"; "sets.ml"; "iterate.ml";
  "cart.ml"; "define.ml";
]

let create_segment key source_label =
  incr seg_counter;
  let base = Filename.remove_extension source_label in
  let name = Printf.sprintf "%03d_%s.jl" !seg_counter (sanitize_ident base) in
  let buf = Buffer.create 8192 in
  Buffer.add_string buf
    (Printf.sprintf "# Generated from HOL Light source `%s` (pinned upstream 2363e2280b480f751c65f1f1975070b42eec37a2).\n" source_label);
  Buffer.add_string buf "# Translation carries the upstream copyright and licence notice; see LICENSE.\n";
  (match Hashtbl.find_opt type_defs_by_file source_label with
   | Some r ->
       let defs = List.rev !r in
       if defs <> [] then begin
         Buffer.add_string buf (Printf.sprintf "# Type and constructor declarations from %s\n" source_label);
         List.iter (fun code ->
           Buffer.add_string buf code;
           if String.length code > 0 && code.[String.length code - 1] <> '\n' then Buffer.add_char buf '\n') defs
       end
   | None -> ());
  let seg = { seg_key = key; seg_name = name; seg_buf = buf } in
  segments := !segments @ [seg];
  Hashtbl.add seg_by_key key seg;
  seg

let get_segment key source_label =
  match Hashtbl.find_opt seg_by_key key with
  | Some seg -> seg
  | None -> create_segment key source_label

let segment_for_file file =
  if file = "hol_lib.ml" then
    if !seen_non_hol then get_segment "hol_lib_epilogue" "hol_lib_epilogue.ml"
    else get_segment "hol_lib_prologue" "hol_lib_prologue.ml"
  else begin
    if file <> "hol_lib.ml" then seen_non_hol := true;
    get_segment file file
  end

let token_of_line s =
  let s = String.trim s in
  let n = String.length s in
  let i = ref 0 in
  let ok c =
    (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') ||
    (c >= '0' && c <= '9') || c = '_' || c = '!'
  in
  while !i < n && ok s.[!i] do incr i done;
  String.sub s 0 !i

let symbols_of_segment_buf buf =
  let seen = Hashtbl.create 256 in
  let acc = ref [] in
  let add s =
    if s <> "" && not (Hashtbl.mem seen s) then begin
      Hashtbl.add seen s ();
      acc := s :: !acc
    end
  in
  let begins p line =
    String.length line >= String.length p &&
    String.sub line 0 (String.length p) = p
  in
  String.split_on_char '\n' (Buffer.contents buf) |> List.iter (fun line ->
    if begins "mutable struct " line then
      add (token_of_line (String.sub line 15 (String.length line - 15)))
    else if begins "struct " line then
      add (token_of_line (String.sub line 7 (String.length line - 7)))
    else if begins "function " line then
      add (token_of_line (String.sub line 9 (String.length line - 9)))
    else if begins "const " line then
      add (token_of_line (String.sub line 6 (String.length line - 6)))
  );
  List.rev !acc

let emit_export_chunks buf syms =
  let rec go = function
    | [] -> ()
    | xs ->
        let rec take n l acc =
          if n = 0 || l = [] then (List.rev acc, l)
          else take (n - 1) (List.tl l) (List.hd l :: acc)
        in
        let chunk, rest = take 48 xs [] in
        Buffer.add_string buf ("export " ^ String.concat ", " chunk ^ "\n");
        go rest
  in
  go syms

let segment_group seg_name =
  let n = int_of_string (String.sub seg_name 0 3) in
  if n <= 15 then `Fast1
  else if n <= 20 then `Slow1
  else if n <= 24 then `Fast2
  else `Slow2

let binding_expr_for_index b =
  match b with
  | BGen (s, _) -> Some s
  | BLocal _ -> None
  | BExpr (s, _) -> Some s
  | BKernel _ -> Some (binding_value_expr Location.none b)
  | BExt key ->
      (match lookup_external key with
       | Some _ -> Some (ext_value_expr Location.none key)
       | None -> None)

let reserved_julia = [
  "abstract"; "baremodule"; "begin"; "break"; "catch"; "const"; "continue";
  "do"; "else"; "elseif"; "end"; "export"; "false"; "finally"; "for";
  "function"; "global"; "if"; "import"; "in"; "isa"; "let"; "local";
  "macro"; "module"; "mutable"; "outer"; "primitive"; "public"; "quote";
  "return"; "struct"; "true"; "try"; "type"; "using"; "while"; "where";
]

let valid_identifier s =
  let n = String.length s in
  if n = 0 || List.mem s reserved_julia then false
  else begin
    let ok_first c = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c = '_' in
    let ok_rest c = ok_first c || (c >= '0' && c <= '9') in
    ok_first s.[0] && (let r = ref true in String.iteri (fun i c -> if i > 0 && not (ok_rest c) then r := false) s; !r)
  end

let () =
  if Array.length Sys.argv < 3 then begin
    prerr_endline "usage: emit <hol_lib.cmt> <output-dir>";
    exit 2
  end;
  let cmt_path = Sys.argv.(1) and outdir = Sys.argv.(2) in
  try
    let cmt = Cmt_format.read_cmt cmt_path in
    if cmt.cmt_modname <> "Hol_lib" then failwith ("unexpected cmt module " ^ cmt.cmt_modname);
    let structure = match cmt.cmt_annots with
      | Implementation s -> s
      | _ -> failwith "cmt is not an implementation" in
    prepass_structure_items structure.str_items;
    List.iter (fun it ->
      let loc = it.str_loc in
      let p = loc.Location.loc_start in
      let file = Filename.basename p.Lexing.pos_fname in
      let file = if file = "" || file = "_none_" then "unknown.ml" else file in
      if file <> "hol_lib.ml" then seen_non_hol := true;
      let seg = segment_for_file file in
      Buffer.add_string seg.seg_buf
        (Printf.sprintf "# source %s:%d:%d\n" file p.Lexing.pos_lnum (p.Lexing.pos_cnum - p.Lexing.pos_bol));
      let ctx = {
        out = seg.seg_buf; ind = 0;
        locals = Hashtbl.create 4; subst_values = Hashtbl.create 4;
        mod_subst = Hashtbl.create 4; dynamic = false; local_context = false;
      } in
      compile_static_structure_item ctx root_module it
    ) structure.str_items;

    (* Assemble the exact-name binding index from the final visible structure. *)
    let bindings : (string, string) Hashtbl.t = Hashtbl.create 16384 in
    let rec collect prefix info =
      Hashtbl.iter (fun name b ->
        match binding_expr_for_index b with
        | Some e -> Hashtbl.replace bindings (String.concat "." (prefix @ [name])) e
        | None -> ()) info.members;
      let subs = Hashtbl.to_seq info.submods |> List.of_seq |> List.sort (fun (a,_) (b,_) -> String.compare a b) in
      List.iter (fun (name, mv) ->
        match mv with
        | MVInternal mi -> collect (prefix @ [name]) mi
        | _ -> ()) subs in
    collect [] root_module;
    List.iter (function
      | Types.Sig_value (id, _, _) ->
          (match Hashtbl.find_opt global_idents (ident_key id) with
           | Some b ->
               (match binding_expr_for_index b with
                | Some e -> Hashtbl.replace bindings (Ident.name id) e
                | None -> ())
           | None -> ())
      | _ -> ()) structure.str_type;

    let epilogue = get_segment "hol_lib_epilogue" "hol_lib_epilogue.ml" in
    ignore epilogue;
    let entries = Hashtbl.to_seq bindings |> List.of_seq |> List.sort (fun (a,_) (b,_) -> String.compare a b) in
    let top_names = Hashtbl.to_seq root_module.members |> List.of_seq |> List.sort (fun (a,_) (b,_) -> String.compare a b) in

    List.iter (fun unit ->
      if not (Hashtbl.mem seg_by_key unit) then begin
        Printf.eprintf "emit: upstream source unit not accounted for: %s\n" unit;
        exit 1
      end) expected_upstream_units;
    let load_buf = Buffer.create 32768 in
    Buffer.add_string load_buf "# Generated by tools/emit.ml; deterministic output, do not edit.\n";
    let total_lines = ref 0 in
    let seg_symbols = Hashtbl.create 128 in
    List.iter (fun seg ->
      let content = Buffer.contents seg.seg_buf in
      Hashtbl.replace seg_symbols seg.seg_name (symbols_of_segment_buf seg.seg_buf);
      let nlines = List.length (String.split_on_char '\n' content) in
      total_lines := !total_lines + nlines;
      let path = Filename.concat outdir seg.seg_name in
      let oc = open_out_bin path in
      output_string oc content;
      close_out oc
    ) !segments;
    Buffer.add_string load_buf "module Slow\n";
    Buffer.add_string load_buf "Base.Experimental.@compiler_options compile=min\n";
    Buffer.add_string load_buf "using ..Port\n";
    Buffer.add_string load_buf "import ..Port: ml_tag, ml_fields, ml_exn_name, rand, throw\n";
    List.iter (fun seg ->
      Buffer.add_string load_buf
        (Printf.sprintf "let _hollight_t0 = time(); include(%s); if get(ENV, \"HOLLIGHT_TIMED_LOAD\", \"\") == \"1\"; println(stderr, \"TIMED %s \", time() - _hollight_t0); flush(stderr); end; end\n"
           (string_bytes_literal seg.seg_name) seg.seg_name)) !segments;
    Buffer.add_string load_buf "end\n";
    List.iter (fun seg ->
      List.iter (fun sym ->
        Buffer.add_string load_buf
          (Printf.sprintf "const %s = Slow.%s\n" sym sym))
        (Hashtbl.find seg_symbols seg.seg_name)
    ) !segments;
    Buffer.add_string load_buf "\n# Exact-name binding index for Port.binding and public API theorem resolution.\n";
    Buffer.add_string load_buf "const _BINDINGS = Dict{String,Any}(\n";
    List.iter (fun (key, expr) ->
      Buffer.add_string load_buf (Printf.sprintf "    %s => %s,\n" (string_bytes_literal key) expr)) entries;
    Buffer.add_string load_buf ")\n\n";
    Buffer.add_string load_buf "function binding(name::AbstractString)\n";
    Buffer.add_string load_buf "    key = String(name)\n";
    Buffer.add_string load_buf "    haskey(_BINDINGS, key) || throw(KeyError(key))\n";
    Buffer.add_string load_buf "    return _BINDINGS[key]\n";
    Buffer.add_string load_buf "end\n\n";
    Buffer.add_string load_buf "# Guarded aliases for legal nonconflicting top-level names.\n";
    List.iter (fun (name, b) ->
      if valid_identifier name then
        match binding_expr_for_index b with
        | Some expr ->
            Buffer.add_string load_buf
              (Printf.sprintf "if !isdefined(@__MODULE__, Symbol(%s)) && !isdefined(Base, Symbol(%s)) && !isdefined(Core, Symbol(%s))\n    const %s = %s\nend\n"
                 (string_bytes_literal name) (string_bytes_literal name) (string_bytes_literal name) name expr)
        | None -> ()) top_names;
    let loc_path = Filename.concat outdir "load.jl" in
    let oc = open_out_bin loc_path in
    output_string oc (Buffer.contents load_buf);
    close_out oc;
    Printf.eprintf "emit: %d segments, %d source lines, %d bindings\n"
      (List.length !segments) !total_lines (Hashtbl.length bindings)
  with
  | Gen_error (msg, loc) ->
      Printf.eprintf "emit: generation error at %s: %s\n" (loc_str loc) msg;
      exit 1
  | Failure msg ->
      Printf.eprintf "emit: failure: %s\n" msg;
      exit 1
