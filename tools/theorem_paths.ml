(* Derive every visible theorem-valued value path of the compiled [Hol_lib]
   unit from the signature recorded in [hol_lib.cmt], independently of the
   theorem database and of the Julia port. The output is an OCaml fragment
   of direct references, so that a path which does not resolve fails to
   compile instead of being silently dropped. *)

let die fmt = Printf.ksprintf (fun s -> prerr_endline s; exit 1) fmt

let is_operator name =
  match name.[0] with
  | 'a' .. 'z' | 'A' .. 'Z' | '_' -> false
  | _ -> true

let () =
  let cmt_path, out_path, include_dirs =
    match Array.to_list Sys.argv with
    | _ :: cmt :: out :: dirs -> cmt, out, dirs
    | _ -> die "usage: theorem_paths <hol_lib.cmt> <output.ml> <include-dir>..." in
  let cmt = Cmt_format.read_cmt cmt_path in
  if cmt.cmt_modname <> "Hol_lib" then
    die "%s: not the Hol_lib unit" cmt_path;
  let signature =
    match cmt.cmt_annots with
    | Implementation structure -> structure.str_type
    | _ -> die "%s: not an implementation" cmt_path in
  Clflags.include_dirs := include_dirs;
  Compmisc.init_path ();
  let env = Env.add_signature signature (Compmisc.initial_env ()) in
  let thm_type =
    let is_hol = function
      | Types.Sig_module (id, _, _, _, _) when Ident.name id = "Hol" -> Some id
      | _ -> None in
    match List.find_map is_hol signature with
    | Some id ->
        Env.normalize_type_path None env (Path.Pdot (Path.Pident id, "thm"))
    | None -> die "kernel module Hol is not exported" in
  let is_theorem env ty =
    match Types.get_desc (Ctype.expand_head env ty) with
    | Types.Tconstr (path, [], _) ->
        Path.same (Env.normalize_type_path None env path) thm_type
    | _ -> false in
  let found = ref [] in
  (* The signature of a typed structure still lists shadowed bindings: walk it
     backwards so that only the final visible binding of each name counts. *)
  let rec walk_signature env prefix items =
    let values = Hashtbl.create 64 and modules = Hashtbl.create 16 in
    let final table id =
      let name = Ident.name id in
      if Hashtbl.mem table name then None
      else (Hashtbl.add table name (); Some (name :: prefix)) in
    List.iter (function
      | Types.Sig_value (id, description, visibility) ->
          (match final values id, visibility with
           | Some path, Exported when is_theorem env description.val_type ->
               found := List.rev path :: !found
           | _ -> ())
      | Types.Sig_module (id, _, declaration, _, visibility) ->
          (match final modules id, visibility with
           | Some path, Exported -> walk_module env path declaration.md_type
           | _ -> ())
      | _ -> ()) (List.rev items)
  and walk_module env prefix = function
    | Types.Mty_signature items ->
        walk_signature (Env.add_signature items env) prefix items
    | Types.Mty_ident path ->
        walk_module env prefix (Env.find_modtype_expansion path env)
    | Types.Mty_alias path ->
        walk_module env prefix (Env.find_module path env).md_type
    | Types.Mty_functor _ -> () in
  walk_signature env [] signature;
  let paths = List.sort compare !found in
  if paths = [] then die "no theorem-valued paths found";
  let reference components =
    match List.rev components with
    | [] -> assert false
    | value :: modules ->
        let value = if is_operator value then "( " ^ value ^ " )" else value in
        String.concat "." ("Hol_lib" :: List.rev (value :: modules)) in
  Out_channel.with_open_bin out_path (fun channel ->
    output_string channel "let visible_theorems : (string * thm) list =\n[\n";
    List.iter (fun components ->
      Printf.fprintf channel "%S,%s;\n"
        (String.concat "." components) (reference components)) paths;
    output_string channel "];;\n");
  Printf.printf "theorem_paths: %d visible theorem paths\n" (List.length paths)
