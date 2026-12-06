(** * Utilities for proofs and tactics
    This file contains helper tactics and common utilities used across
    the Rocq Marked Regex development. *)

From Stdlib Require Import List Arith Lia.
Import ListNotations.

(** ** Defining a new tactic for strong inductions *)

(** This new tactic [strong_induction] is very
useful to prove properties on lists or integers
that cannot be proved with simple induction. *)

Theorem strong_induction_nat :
  forall P : nat -> Prop,
    (forall n, (forall k, k < n -> P k) -> P n) ->
    forall n, P n.
Proof.
  intros P. intros H.
  assert (forall n, (forall k, k < n -> P k)). 
  - intros n. induction n. 
    + intros. inversion H0.
    + intros. case (k <? n) eqn:H1. 
      * apply Nat.ltb_lt in H1. apply IHn. assumption.
      * apply H in IHn. apply Nat.ltb_ge in H1.
      assert (k=n). 
      apply Nat.le_antisymm. apply Nat.lt_succ_r. assumption. assumption.
      rewrite H2. assumption. 
  - intros n. apply (H n) in H0. assumption.
Qed.

Theorem strong_induction_list :
  forall (A : Type) (P : list A -> Prop),
  P [] -> 
  (forall l, (forall l', length l' < length l -> P l') -> P l) ->
  forall l : list A, P l.
Proof. (* AI generated proof *)
  intros A P Hnil Hstep l.
  (* We perform strong induction on the length of l. *)
  remember (length l) as n eqn:Hn.
  (* Define a predicate on nats that says:
       Q n := for all lists of length n, P that list.
  *)
  set (Q := fun n => forall l', length l' = n -> P l').
  (* We will prove Q n using strong_induction_nat *)
  assert (Q n) as HQ.
  {
    apply strong_induction_nat.
    intro n0.
    intros IH.                (* IH : forall k < n0, Q k *)
    unfold Q.                 (* Show: forall l', length l' = n0 -> P l' *)
    intros l' Hlen.
    destruct l' as [|x xs].
    - (* l' = [] *)
      simpl in Hlen. subst. apply Hnil.
    - (* l' = x :: xs *)
      simpl in Hlen. subst n0.
      apply Hstep.                    (* Need ∀ l'', length l'' < S (length xs) → P l'' *)
      intros l'' Hlt.
      (* Use IH on lists of smaller length *)
      apply (IH (length l'')) in Hlt. (* Hlt : length l'' < S (length xs) *)
      unfold Q in Hlt.
      apply Hlt. reflexivity.
  }
  unfold Q in HQ.
  apply HQ. symmetry. assumption.
Qed.

Ltac strong_induction x :=
  match type of x with
  | nat =>
      induction x using strong_induction_nat
  | list _ =>
      induction x using strong_induction_list
  end.

(** ** Useful lemmas about [firstn] and [skipn] that should be standard *)

Lemma firstn_length_concat : forall (A : Type) (w1 w2 : list A),
  firstn (length w1) (w1 ++ w2) = w1.
Proof.
  intros.
  rewrite firstn_app.
  replace (length w1 - length w1) with 0 by lia.
  rewrite firstn_all. simpl. apply app_nil_r.
Qed.

Lemma skipn_length_concat : forall (A : Type) (w1 w2 : list A),
  skipn (length w1) (w1 ++ w2) = w2.
Proof.
  intros A w1 w2.
  induction w1 as [|x w1' IH].
    simpl.
    reflexivity.
    simpl.
    rewrite IH.
    reflexivity.
Qed.

(** ** Helper lemma for the correctness of accept. *)

Lemma concat_filter_nonempty {A} (ws : list (list A)) :
  concat (filter (fun x => negb (match x with [] => true | _ => false end)) ws)
  = concat ws.
Proof.
  induction ws as [| x ws IH]; simpl; [reflexivity |].
  destruct x as [| a x']; simpl; [exact IH |].
  rewrite IH. reflexivity.
Qed.