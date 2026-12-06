<div id="header">
  <nav class="topnav">
    <a href="toc.html">Table of contents</a>
    <a href="index.html">Index</a>
  </nav>
</div>

# Regular Expressions in Rocq

[![GitHub](https://img.shields.io/badge/GitHub-depot-blue?logo=github)](https://github.com/alex44119/rocq-marked-regexp)

## Description

The project formalizes a variant of regular expressions in Rocq, following the paper 
*[A Play on Regular Expressions](http://sebfisch.github.io/haskell-regexp/regexp-play.pdf)* [by Fischer, Huch, and Wilke (ICFP 2010)](http://sebfisch.github.io/haskell-regexp/regexp-play.pdf).

## Index

### [Reg.v](theories/Reg.v)

This first file presents the syntax and the semantics we will be using in this project.
It defines what is a *Regular Expression* (or *regexp* for short), and what it means for a word to be *accepted* by a regexp.

### [RegAccept.v](theories/RegAccept.v)

The goal of [RegAccept.v](theories/RegAccept.v) is to define a function 
`acceptb (r : regexp) (w : word) : bool`, that computes whether `w` is 
accepted by `r` or not. We then prove its correctness using the semantics 
of [Reg.v](theories/Reg.v).

### [Util.v](theories/Util.v)

This file presents some useful tactics or results that are considered too specific to be put on 
[Reg.v](theories/Reg.v) or [RegAccept.v](theories/RegAccept.v).

### [Extraction.v](theories/Extraction.v)

This files extracts `acceptb : regexp -> word -> bool` 
defined in [RegAccept.v](theories/RegAccept.v) in Ocaml.

## Reproducibility

### Environment

* **OCaml version:** 4.14.2
* **Rocq version:** 9.3.0
* **Opam version:** 2.3.0

```bash
$ rocq --version
The Rocq Prover, version 9.3
compiled with OCaml 4.14.2
$ opam --version
2.3.0
```

### Verification

After running `make` and `make doc`, the build should finish without errors.

Expected output (ending lines):

```bash
$ make
rocq makefile -f _RocqProject -o Makefile.rocq
ROCQ DEP VFILES
ROCQ compile theories/Util.v
ROCQ compile theories/Reg.v
ROCQ compile theories/RegAccept.v
ROCQ compile theories/Extraction.v
$ make doc
COQDOC -d html 
<h1>A Play on Regular Expressions</h1>
```

## License

This project is licensed under the [MIT License](LICENSE).

© 2026 Alex Martinez Rivera
