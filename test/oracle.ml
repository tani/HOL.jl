(* ------------------------------------------------------------------------- *)
(* Independent OCaml side of the parity comparison.                          *)
(*                                                                           *)
(* tools/parity.sh appends this file to [open Hol_lib;;], the pinned theorem *)
(* database (bound to [theorems]) and the compiler-derived list              *)
(* [visible_theorems]. The single argument names the snapshot to write.      *)
(* test/parity.jl produces the same rows from the Julia port; keep the two   *)
(* encodings, row names and test inputs in step.                             *)
(* ------------------------------------------------------------------------- *)

check_axioms();;

let parity_fail msg =
  prerr_endline ("parity oracle: " ^ msg);
  Stdlib.exit 1;;

(* Structural syntax encoding: binder names are replaced by de Bruijn indices,
   every other name, type and constant is preserved. *)

let parity_count b n =
  Buffer.add_string b (string_of_int n);
  Buffer.add_char b ';';;

let parity_string b s =
  Buffer.add_string b (string_of_int (String.length s));
  Buffer.add_char b ':';
  String.iter
    (fun c -> Buffer.add_string b (Printf.sprintf "%02x" (Char.code c))) s;;

let rec parity_type b ty =
  if is_vartype ty then
   (Buffer.add_char b 'V'; parity_string b (dest_vartype ty))
  else
    let name,args = dest_type ty in
    Buffer.add_char b 'T';
    parity_string b name;
    parity_count b (length args);
    List.iter (parity_type b) args;;

let rec parity_position v env i =
  match env with
    [] -> None
  | w::rest -> if Stdlib.(=) v w then Some i
               else parity_position v rest (i + 1);;

let rec parity_term b env tm =
  if is_var tm then
    match parity_position tm env 0 with
      Some i -> Buffer.add_char b 'B'; parity_count b i
    | None ->
        let name,ty = dest_var tm in
        Buffer.add_char b 'F'; parity_string b name; parity_type b ty
  else if is_const tm then
    let name,ty = dest_const tm in
   (Buffer.add_char b 'C'; parity_string b name; parity_type b ty)
  else if is_comb tm then
    let f,x = dest_comb tm in
   (Buffer.add_char b 'A'; parity_term b env f; parity_term b env x)
  else
    let v,body = dest_abs tm in
    Buffer.add_char b 'L';
    parity_type b (snd(dest_var v));
    parity_term b (v::env) body;;

let parity_encode f x =
  let b = Buffer.create 256 in
  f b x;
  Buffer.contents b;;

let parity_thm th =
  let asl,c = dest_thm th in
  let b = Buffer.create 256 in
  Buffer.add_char b 'S';
  parity_count b (length asl);
  List.iter (Buffer.add_string b)
    (List.sort Stdlib.compare
       (List.map (parity_encode (fun b t -> parity_term b [] t)) asl));
  parity_term b [] c;
  Buffer.contents b;;

(* ------------------------------------------------------------------------- *)
(* Snapshot of the theory before any test extends it.                        *)
(* ------------------------------------------------------------------------- *)

let parity_channel =
  if Array.length Sys.argv <> 2 then parity_fail "usage: oracle <output.tsv>"
  else open_out_bin Sys.argv.(1);;

let parity_keys : (string * string, unit) Hashtbl.t = Hashtbl.create 8192;;

let parity_row category key value =
  if key = "" || value = "" then
    parity_fail ("empty row in category " ^ category);
  if Hashtbl.mem parity_keys (category,key) then
    parity_fail ("duplicate row " ^ category ^ " " ^ key);
  Hashtbl.add parity_keys (category,key) ();
  Printf.fprintf parity_channel "%s\t%s\t%s\n" category key value;;

List.iter
  (fun (name,arity) -> parity_row "type" name (parity_encode parity_count arity))
  (types());;

List.iter
  (fun (name,ty) -> parity_row "constant" name (parity_encode parity_type ty))
  (constants());;

List.iteri
  (fun i th -> parity_row "definition" (string_of_int i) (parity_thm th))
  (List.rev (definitions()));;

List.iteri
  (fun i th -> parity_row "axiom" (string_of_int i) (parity_thm th))
  (List.rev (axioms()));;

let parity_named : (string, string) Hashtbl.t = Hashtbl.create 8192;;

List.iter
  (fun (name,th) -> Hashtbl.add parity_named name (parity_thm th))
  visible_theorems;;

List.iter
  (fun (name,th) ->
     let enc = parity_thm th in
     match Hashtbl.find_opt parity_named name with
       Some enc' ->
         if enc <> enc' then
           parity_fail ("database entry differs from visible binding: " ^ name)
     | None -> Hashtbl.add parity_named name enc)
  !theorems;;

List.iter
  (fun (name,enc) -> parity_row "theorem" name enc)
  (List.sort Stdlib.compare
     (Hashtbl.fold (fun name enc l -> (name,enc)::l) parity_named []));;

(* ------------------------------------------------------------------------- *)
(* Matched operations. A logical failure is [Failure]; anything else aborts. *)
(* ------------------------------------------------------------------------- *)

let parity_succeeds name f =
  try
    let th = f () in
    parity_row "test" name (parity_thm th);
    th
  with Failure msg -> parity_fail (name ^ " failed: " ^ msg);;

let parity_rejects name f =
  match try Some(f ()) with Failure _ -> None with
    Some th -> parity_fail (name ^ " unexpectedly proved " ^ string_of_thm th)
  | None -> parity_row "test" name "fail";;

let parity_rhs name expected f =
  let th = parity_succeeds name f in
  if not(aconv (rand(concl th)) expected) then
    parity_fail (name ^ " produced " ^ string_of_thm th);;

let parity_identity = `p ==> p`;;

parity_succeeds "identity.itaut" (fun () -> ITAUT parity_identity);;
parity_succeeds "identity.meson" (fun () -> MESON [] parity_identity);;
parity_succeeds "identity.metis"
  (fun () -> prove(parity_identity, METIS_TAC []));;
parity_succeeds "identity.leancop" (fun () -> LEANCOP [] parity_identity);;
parity_succeeds "identity.nanocop" (fun () -> NANOCOP [] parity_identity);;

parity_succeeds "sat.contrapositive"
  (fun () -> SAT_RULE `(p ==> q) <=> (~q ==> ~p)`);;
parity_rejects "sat.invalid" (fun () -> SAT_RULE `p ==> q`);;
parity_succeeds "smt.congruence"
  (fun () -> SMT [] `(f a = (a:A)) ==> (f(f a) = a)`);;
parity_rejects "smt.invalid" (fun () -> SMT [] `p ==> q`);;

parity_rhs "conv.num_compute" `10`
  (fun () -> NUM_COMPUTE_CONV `(\x. x + (1 + 2)) (3 + 4)`);;
parity_rhs "conv.length" `3` (fun () -> LENGTH_CONV `LENGTH[1;2;3]`);;

parity_succeeds "real.transitive"
  (fun () -> REAL_ARITH `x:real < y /\ y < z ==> x < z`);;
parity_rejects "real.invalid"
  (fun () -> REAL_ARITH `abs x < &1 ==> x < &0`);;

(* Benign repetition of a recursive definition (UnitTests/basic_tests.ml). *)

let parity_benign () =
  define `(h_benign:A list -> num) [] = 0 /\
          h_benign (CONS _ t) = 1 + h_benign t`;;

let parity_first = parity_succeeds "define.benign" parity_benign;;
let parity_defined = length (definitions()), length (constants());;
let parity_second = parity_succeeds "define.benign_repeat" parity_benign;;

if parity_defined <> (length (definitions()), length (constants())) ||
   parity_thm parity_first <> parity_thm parity_second
then parity_fail "benign redefinition changed the theory";;

(* Logical equivalents of the executable declarations of the Julia DSL. *)

let parity_tree_ind,parity_tree_rec =
  define_type
    "parity_tree = Parity_leaf A | Parity_node parity_tree parity_tree";;

parity_succeeds "datatype.induction" (fun () -> parity_tree_ind);;
parity_succeeds "datatype.recursion" (fun () -> parity_tree_rec);;

let parity_double =
  parity_succeeds "define.double"
    (fun () -> new_definition `parity_double (n:num) = n + n`);;

let parity_leaves =
  parity_succeeds "define.leaves"
    (fun () -> new_recursive_definition parity_tree_rec
       `parity_leaves (Parity_leaf (x:A)) = 1 /\
        parity_leaves (Parity_node (l:(A)parity_tree) r) =
          parity_leaves l + parity_leaves r`);;

let parity_list_size =
  parity_succeeds "define.list_size"
    (fun () -> define
       `parity_list_size ([]:(A)list) = 0 /\
        parity_list_size (CONS x xs) = 1 + parity_list_size xs`);;

parity_succeeds "native.double_law"
  (fun () -> prove(`!n:num. parity_double n = n + n`,
                   REWRITE_TAC[parity_double]));;
parity_succeeds "native.leaves_value"
  (fun () -> prove
     (`parity_leaves (Parity_node (Parity_leaf 3) (Parity_leaf 4)) = 2`,
      REWRITE_TAC[parity_leaves] THEN ARITH_TAC));;
parity_succeeds "native.list_size_value"
  (fun () -> prove
     (`parity_list_size [2;3;4] = 3`,
      REWRITE_TAC[parity_list_size] THEN ARITH_TAC));;
parity_succeeds "native.map_double"
  (fun () -> prove
     (`MAP parity_double [1;2;3] = [2;4;6]`,
      REWRITE_TAC[MAP; parity_double] THEN ARITH_TAC));;

parity_succeeds "native.num_sub" (fun () -> NUM_REDUCE_CONV `2 - 5`);;
parity_succeeds "native.num_div_zero" (fun () -> NUM_REDUCE_CONV `7 DIV 0`);;
parity_succeeds "native.num_mod_zero" (fun () -> NUM_REDUCE_CONV `7 MOD 0`);;
parity_succeeds "native.int_div"
  (fun () -> INT_REDUCE_CONV `(-- &7:int) div (-- &3)`);;
parity_succeeds "native.int_rem"
  (fun () -> INT_REDUCE_CONV `(-- &7:int) rem (-- &3)`);;

check_axioms();;

close_out parity_channel;;
