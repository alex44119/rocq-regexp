
type bool =
| True
| False

type nat =
| O
| S of nat

type ('a, 'b) prod =
| Pair of 'a * 'b

(** val fst : ('a1, 'a2) prod -> 'a1 **)

let fst = function
| Pair (x, _) -> x

(** val snd : ('a1, 'a2) prod -> 'a2 **)

let snd = function
| Pair (_, y) -> y

type 'a list =
| Nil
| Cons of 'a * 'a list

(** val length : 'a1 list -> nat **)

let rec length = function
| Nil -> O
| Cons (_, l') -> S (length l')

(** val app : 'a1 list -> 'a1 list -> 'a1 list **)

let rec app l m =
  match l with
  | Nil -> m
  | Cons (a, l1) -> Cons (a, (app l1 m))

type sumbool =
| Left
| Right

(** val add : nat -> nat -> nat **)

let rec add n m =
  match n with
  | O -> m
  | S p -> S (add p m)

(** val map : ('a1 -> 'a2) -> 'a1 list -> 'a2 list **)

let rec map f = function
| Nil -> Nil
| Cons (a, l0) -> Cons ((f a), (map f l0))

(** val seq : nat -> nat -> nat list **)

let rec seq start = function
| O -> Nil
| S len0 -> Cons (start, (seq (S start) len0))

(** val firstn : nat -> 'a1 list -> 'a1 list **)

let rec firstn n l =
  match n with
  | O -> Nil
  | S n0 ->
    (match l with
     | Nil -> Nil
     | Cons (a, l0) -> Cons (a, (firstn n0 l0)))

(** val skipn : nat -> 'a1 list -> 'a1 list **)

let rec skipn n l =
  match n with
  | O -> l
  | S n0 -> (match l with
             | Nil -> Nil
             | Cons (_, l0) -> skipn n0 l0)

(** val existsb : ('a1 -> bool) -> 'a1 list -> bool **)

let rec existsb f = function
| Nil -> False
| Cons (a, l0) -> (match f a with
                   | True -> True
                   | False -> existsb f l0)

(** val forallb : ('a1 -> bool) -> 'a1 list -> bool **)

let rec forallb f = function
| Nil -> True
| Cons (a, l0) -> (match f a with
                   | True -> forallb f l0
                   | False -> False)

type 'a reg =
| Nil0
| Eps
| Sym of 'a
| Alt of 'a reg * 'a reg
| Seq of 'a reg * 'a reg
| Rep of 'a reg

(** val f_split : 'a1 list -> nat -> ('a1 list, 'a1 list) prod **)

let f_split w x =
  Pair ((firstn x w), (skipn x w))

(** val generate_all_splits : 'a1 list -> ('a1 list, 'a1 list) prod list **)

let generate_all_splits w =
  map (f_split w) (seq O (add (length w) (S O)))

(** val add_in : 'a1 -> 'a1 list list -> 'a1 list list **)

let add_in e = function
| Nil -> Cons ((Cons (e, Nil)), Nil)
| Cons (h, t) -> Cons ((Cons (e, h)), t)

(** val add_out : 'a1 -> 'a1 list list -> 'a1 list list **)

let add_out e ps =
  Cons ((Cons (e, Nil)), ps)

(** val generate_all_parts : 'a1 list -> 'a1 list list list **)

let rec generate_all_parts = function
| Nil -> Cons (Nil, Nil)
| Cons (e, t) ->
  let r = generate_all_parts t in app (map (add_in e) r) (map (add_out e) r)

(** val eqb : ('a1 -> 'a1 -> sumbool) -> 'a1 -> 'a1 -> bool **)

let eqb eqDec x y =
  match eqDec x y with
  | Left -> True
  | Right -> False

(** val acceptb : ('a1 -> 'a1 -> sumbool) -> 'a1 reg -> 'a1 list -> bool **)

let rec acceptb eqDec r w =
  match r with
  | Nil0 -> False
  | Eps -> (match w with
            | Nil -> True
            | Cons (_, _) -> False)
  | Sym a ->
    (match w with
     | Nil -> False
     | Cons (b, l) ->
       (match l with
        | Nil -> eqb eqDec a b
        | Cons (_, _) -> False))
  | Alt (r1, r2) ->
    (match acceptb eqDec r1 w with
     | True -> True
     | False -> acceptb eqDec r2 w)
  | Seq (r1, r2) ->
    existsb (fun lr ->
      match acceptb eqDec r1 (fst lr) with
      | True -> acceptb eqDec r2 (snd lr)
      | False -> False) (generate_all_splits w)
  | Rep r' ->
    existsb (fun ws -> forallb (fun wi -> acceptb eqDec r' wi) ws)
      (generate_all_parts w)
