(** * Extraction code
    Converts the Rocq function [acceptb] in OCaml.
    This process is commonly referred to as "_extraction_". *)

From Stdlib Require Extraction.
Extraction Language OCaml.

Require Import RegAccept.

(** The extracted files are #<a href="../extraction/extracted.ml">extracted.ml</a># and #<a href="../extraction/extracted.mli">extracted.mli</a>#. *)

Set Extraction Output Directory "extraction".
Extraction "extracted.ml" acceptb.
