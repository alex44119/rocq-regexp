
type bool =
| True
| False

type nat =
| O
| S of nat

type ('a, 'b) prod =
| Pair of 'a * 'b

val fst : ('a1, 'a2) prod -> 'a1

val snd : ('a1, 'a2) prod -> 'a2

type 'a list =
| Nil
| Cons of 'a * 'a list

val length : 'a1 list -> nat

val app : 'a1 list -> 'a1 list -> 'a1 list

type sumbool =
| Left
| Right

val add : nat -> nat -> nat

val map : ('a1 -> 'a2) -> 'a1 list -> 'a2 list

val seq : nat -> nat -> nat list

val firstn : nat -> 'a1 list -> 'a1 list

val skipn : nat -> 'a1 list -> 'a1 list

val existsb : ('a1 -> bool) -> 'a1 list -> bool

val forallb : ('a1 -> bool) -> 'a1 list -> bool

type 'a reg =
| Nil0
| Eps
| Sym of 'a
| Alt of 'a reg * 'a reg
| Seq of 'a reg * 'a reg
| Rep of 'a reg

val f_split : 'a1 list -> nat -> ('a1 list, 'a1 list) prod

val generate_all_splits : 'a1 list -> ('a1 list, 'a1 list) prod list

val add_in : 'a1 -> 'a1 list list -> 'a1 list list

val add_out : 'a1 -> 'a1 list list -> 'a1 list list

val generate_all_parts : 'a1 list -> 'a1 list list list

val eqb : ('a1 -> 'a1 -> sumbool) -> 'a1 -> 'a1 -> bool

val acceptb : ('a1 -> 'a1 -> sumbool) -> 'a1 reg -> 'a1 list -> bool
