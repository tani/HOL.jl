(* Linked after the instrumented upstream library. Only this build-time process
   knows the proof graph. Requests name roots by sequent, never by an unchecked
   theorem ID. The reply is the new prefix of a single append-only proof tape. *)
open Recorded_hol

let byte () = input_byte stdin
let word = Bytes.create 4
let integer () =
  really_input stdin word 0 4;
  Int32.to_int (Bytes.get_int32_le word 0)
let string () = really_input_string stdin (integer ())
let items read = List.init (integer ()) (fun _ -> read ())

(* Read in wire order explicitly: OCaml does not specify argument order. *)
let rec read_ty () =
  match byte () with
  | 1 -> mk_vartype (string ())
  | 2 -> let name = string () in mk_type (name, items read_ty)
  | _ -> failwith "bad request type"

let rec read_term () =
  match byte () with
  | 3 -> let name = string () in mk_var (name, read_ty ())
  | 4 -> let name = string () in mk_mconst (name, read_ty ())
  | 5 -> let fn = read_term () in mk_comb (fn, read_term ())
  | 6 -> let var = read_term () in mk_abs (var, read_term ())
  | _ -> failwith "bad request term"

let read_proof () =
  let hyps = items read_term in
  let goal = read_term () in
  try Trace.lookup (hyps, goal) with Not_found ->
    failwith ("upstream did not derive: " ^ string_of_term goal)

let request = function
  | 1 -> Trace.proof (read_proof ())
  | 2 -> Trace.term (read_term ())
  | 3 -> Trace.ty (read_ty ())
  | 4 ->
      let fresh = integer () in
      let invented = integer () in
      let goal = read_term () in
      (match Hashtbl.find_opt Trace.advances (fresh, invented, goal) with
       | Some (f, i) ->
           Trace.put f; Trace.put i;
           Trace.proof (Trace.lookup ([], goal))
       | None -> failwith (Printf.sprintf "unmatched prove (%d,%d): %s" fresh invented (string_of_term goal)))
  | (17 | 18) as op -> Trace.declare op [] 0 None (Some (read_term ())) None
  | 19 -> let names = List.init 3 (fun _ -> string ()) in
          Trace.declare 19 names 0 None None (Some (read_proof ()))
  | 20 -> let name = string () in Trace.declare 20 [name] (integer ()) None None None
  | 21 -> let name = string () in Trace.declare 21 [name] 0 (Some (read_ty ())) None None
  | _ -> failwith "unknown proof request"

let put n =
  Bytes.set_int32_le word 0 (Int32.of_int n);
  output proof_output word 0 4

let rec serve () =
  match byte () with
  | 0 -> Trace.finish ()
  | op ->
      let id = request op in
      put id;
      put (Buffer.length Trace.buf);
      Buffer.output_buffer proof_output Trace.buf;
      Buffer.clear Trace.buf;
      flush proof_output;
      serve ()

let () = check_axioms (); serve ()
