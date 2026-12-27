(* ------------------------------------------------------------------------- *)
(* Proof tracing for upstream HOL Light (camlp5 pa_j syntax).                *)
(*                                                                           *)
(* This fragment is inserted immediately after "include Hol;;". It shadows    *)
(* the primitive rules and declarations, remembers the first derivation of    *)
(* every sequent, and writes dependency-ordered ProofTape instructions for   *)
(* the objects that are actually queried.                                    *)
(*                                                                           *)
(* A rule is remembered only after its premises exist, and only if its        *)
(* conclusion has no earlier derivation, so the stored graph is acyclic.     *)
(* ------------------------------------------------------------------------- *)

(* Structural tables. The bounded hash picks a bucket; each bucket is a      *)
(* balanced map, so terms agreeing on the hashed prefix cost a logarithmic   *)
(* number of comparisons instead of a linear chain.                          *)

module Trace_table (Key : sig type t end) = struct
  module Bucket = Map.Make(struct
    type t = Key.t
    let compare = Stdlib.compare
  end)
  let size = 1 lsl 20
  let create () = Array.make size Bucket.empty
  let slot key = Hashtbl.hash_param 128 256 key land (size - 1)
  let find table key = Bucket.find_opt key table.(slot key)
  let add_new table key value =
    let i = slot key in
    table.(i) <-
      Bucket.update key
        (function None -> Some value | present -> present) table.(i)
end;;

module Trace = struct

  type rule =
      Drefl of term
    | Dtrans of thm * thm
    | Dmk_comb of thm * thm
    | Dabs of term * thm
    | Dbeta of term
    | Dassume of term
    | Deq_mp of thm * thm
    | Ddeduct of thm * thm
    | Dinst_type of (hol_type * hol_type) list * thm
    | Dinst of (term * term) list * thm
    | Ddeclared

  (* "id" is the 1-based proof-table index, or 0 while not yet emitted. *)
  type node = { th : thm; rule : rule; mutable id : int }

  type declaration =
    { opcode : int;
      names : string list;
      arity : int;
      decl_ty : hol_type option;
      decl_tm : term option;
      premise : thm option;
      results : thm list }

  module Sequents = Trace_table(struct type t = term list * term end)
  module Terms = Trace_table(struct type t = term end)
  module Types = Trace_table(struct type t = hol_type end)

  let sequents : node Sequents.Bucket.t array = Sequents.create ()
  let terms : int Terms.Bucket.t array = Terms.create ()
  let types : int Types.Bucket.t array = Types.create ()

  let type_count = ref 0
  let term_count = ref 0
  let proof_count = ref 0

  let declarations : declaration Queue.t = Queue.create ()

  let record th rule =
    Sequents.add_new sequents (dest_thm th) { th = th; rule = rule; id = 0 };
    th

  let declaration opcode names arity decl_ty decl_tm premise results =
    List.iter (fun th -> let _ = record th Ddeclared in ()) results;
    Queue.add
      { opcode = opcode; names = names; arity = arity; decl_ty = decl_ty;
        decl_tm = decl_tm; premise = premise; results = results }
      declarations

  let node_of sequent =
    match Sequents.find sequents sequent with
      Some node -> node
    | None -> raise Not_found

  let lookup sequent = (node_of sequent).th

  (* Skipping a tactic in the translated initializers must not renumber later
     generated variables or the parser's invented type variables. *)
  let fresh = ref 1
  let invented = ref 0
  let advances = Hashtbl.create 4096
  let proving goal run =
    let before = (!fresh,!invented,goal) in
    let th = run () in
    Hashtbl.replace advances before (!fresh,!invented);
    th

  (* Binary tape output; all integers are little-endian int32. *)

  let buf = Buffer.create 65536

  let put n = Buffer.add_int32_le buf (Int32.of_int n)

  let put_string s =
    put (String.length s);
    Buffer.add_string buf s

  let put_opcode op = Buffer.add_uint8 buf op

  let emit1 op a =
    put_opcode op; put a

  let emit2 op a b =
    put_opcode op; put a; put b

  let next counter =
    counter := !counter + 1;
    !counter

  let rec ty (t : hol_type) : int =
    match Types.find types t with
      Some i -> i
    | None ->
        (match t with
           Tyvar name ->
             put_opcode 1; put_string name
         | Tyapp(name,args) ->
             let ids = List.map ty args in
             put_opcode 2; put_string name; put (List.length ids);
             List.iter put ids);
        let i = next type_count in
        Types.add_new types t i;
        i

  let rec term (tm : term) : int =
    match Terms.find terms tm with
      Some i -> i
    | None ->
        (match tm with
           Var(name,vty) ->
             let a = ty vty in
             put_opcode 3; put_string name; put a
         | Const(name,cty) ->
             let a = ty cty in
             put_opcode 4; put_string name; put a
         | Comb(f,x) ->
             let a = term f in
             let b = term x in
             emit2 5 a b
         | Abs(v,body) ->
             let a = term v in
             let b = term body in
             emit2 6 a b);
        let i = next term_count in
        Terms.add_new terms tm i;
        i

  let instantiation op premise_id index theta =
    let pairs =
      List.map (fun (r,v) -> let i = index r in let j = index v in (i,j))
        theta in
    emit2 op premise_id (List.length pairs);
    List.iter (fun (i,j) -> put i; put j) pairs

  let rec number node : int =
    if node.id > 0 then node.id else begin
      (match node.rule with
         Drefl tm -> emit1 7 (term tm)
       | Dtrans(th1,th2) -> binary 8 th1 th2
       | Dmk_comb(th1,th2) -> binary 9 th1 th2
       | Dabs(v,th) ->
           let a = term v in
           let b = proof th in
           emit2 10 a b
       | Dbeta tm -> emit1 11 (term tm)
       | Dassume tm -> emit1 12 (term tm)
       | Deq_mp(th1,th2) -> binary 13 th1 th2
       | Ddeduct(th1,th2) -> binary 14 th1 th2
       | Dinst_type(theta,th) -> instantiation 15 (proof th) ty theta
       | Dinst(theta,th) -> instantiation 16 (proof th) term theta
       | Ddeclared ->
           failwith "Trace: proof depends on a declaration not yet requested");
      node.id <- next proof_count;
      node.id
    end

  and proof (th : thm) : int = number (node_of (dest_thm th))

  and binary op th1 th2 =
    let a = proof th1 in
    let b = proof th2 in
    emit2 op a b

  (* Emit the next declaration made by upstream, checking that the request    *)
  (* describes exactly that declaration. Returns the first new proof index,   *)
  (* or 0 for type and constant declarations.                                 *)

  let declare opcode names arity decl_ty decl_tm premise =
    let d =
      match Queue.take_opt declarations with
        Some d -> d
      | None -> failwith "Trace.declare: no declaration remains" in
    if not (d.opcode = opcode && d.names = names && d.arity = arity &&
            Stdlib.compare d.decl_ty decl_ty = 0 &&
            Stdlib.compare d.decl_tm decl_tm = 0 &&
            Stdlib.compare (Option.map dest_thm d.premise)
                           (Option.map dest_thm premise) = 0)
    then failwith
      ("Trace.declare: request " ^ string_of_int opcode ^ " " ^
       String.concat " " names ^ " does not match upstream declaration " ^
       string_of_int d.opcode ^ " " ^ String.concat " " d.names);
    (match opcode with
       17 | 18 ->
         (match decl_tm with
            Some tm -> emit1 opcode (term tm)
          | None -> failwith "Trace.declare: missing term")
     | 19 ->
         (match premise with
            Some th ->
              let a = proof th in
              put_opcode 19;
              List.iter put_string names;
              put a
          | None -> failwith "Trace.declare: missing theorem")
     | 20 ->
         put_opcode 20; List.iter put_string names; put arity
     | 21 ->
         (match decl_ty with
            Some t ->
              let a = ty t in
              put_opcode 21; List.iter put_string names; put a
          | None -> failwith "Trace.declare: missing type")
     | _ -> failwith "Trace.declare: unknown opcode");
    let first = !proof_count + 1 in
    List.iter
      (fun th ->
         let i = next proof_count in
         let node = node_of (dest_thm th) in
         if node.id = 0 then node.id <- i)
      d.results;
    if d.results = [] then 0 else first

  let finish () =
    if not (Queue.is_empty declarations) then
      failwith ("Trace.finish: " ^ string_of_int (Queue.length declarations) ^
                " upstream declarations were never requested")

end;;

(* ------------------------------------------------------------------------- *)
(* Shadow the primitive rules.                                               *)
(* ------------------------------------------------------------------------- *)

let REFL tm = Trace.record (Hol.REFL tm) (Trace.Drefl tm);;

let TRANS th1 th2 =
  Trace.record (Hol.TRANS th1 th2) (Trace.Dtrans(th1,th2));;

let MK_COMB(th1,th2) =
  Trace.record (Hol.MK_COMB(th1,th2)) (Trace.Dmk_comb(th1,th2));;

let ABS v th = Trace.record (Hol.ABS v th) (Trace.Dabs(v,th));;

let BETA tm = Trace.record (Hol.BETA tm) (Trace.Dbeta tm);;

let ASSUME tm = Trace.record (Hol.ASSUME tm) (Trace.Dassume tm);;

let EQ_MP th1 th2 =
  Trace.record (Hol.EQ_MP th1 th2) (Trace.Deq_mp(th1,th2));;

let DEDUCT_ANTISYM_RULE th1 th2 =
  Trace.record (Hol.DEDUCT_ANTISYM_RULE th1 th2) (Trace.Ddeduct(th1,th2));;

let INST_TYPE theta th =
  Trace.record (Hol.INST_TYPE theta th) (Trace.Dinst_type(theta,th));;

let INST theta th =
  Trace.record (Hol.INST theta th) (Trace.Dinst(theta,th));;

(* ------------------------------------------------------------------------- *)
(* Shadow the declarations; only successful ones are logged.                 *)
(* ------------------------------------------------------------------------- *)

let new_type(name,arity) =
  Hol.new_type(name,arity);
  Trace.declaration 20 [name] arity None None None [];;

let new_constant(name,ty) =
  Hol.new_constant(name,ty);
  Trace.declaration 21 [name] 0 (Some ty) None None [];;

let new_axiom tm =
  let th = Hol.new_axiom tm in
  Trace.declaration 17 [] 0 None (Some tm) None [th];
  th;;

let new_basic_definition tm =
  let th = Hol.new_basic_definition tm in
  Trace.declaration 18 [] 0 None (Some tm) None [th];
  th;;

let new_basic_type_definition tyname (absname,repname) th =
  let (absth,repth) as result =
    Hol.new_basic_type_definition tyname (absname,repname) th in
  Trace.declaration 19 [tyname;absname;repname] 0 None None (Some th)
    [absth;repth];
  result;;
