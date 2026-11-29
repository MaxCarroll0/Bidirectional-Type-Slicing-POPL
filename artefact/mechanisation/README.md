# Agda mechanisation

The Agda development accompanying *Bidirectional Type Slicing*. It mechanises
the core bidirectional calculus with explicit System F polymorphism, the slice
lattices and their laws, synthesis and analysis slices with their metatheory,
term-minimal slice calculation, full type slices, the context-classification and
error-marking metatheory, slicing of marked (ill-typed) derivations, and the
static gradual guarantees.

## What is here

| Path | Contents |
| --- | --- |
| `all.agda` | Imports the whole development; type-checking this checks everything. |
| `Core/` | Types, expressions, contexts, assumptions; precision, consistency and the slice lattices. |
| `Semantics/` | Bidirectional statics, context typing, dynamics, elaboration, error marking, graduality. |
| `Slicing/` | Synthesis, analysis and full slices, their calculation, minimality, and the counterexamples. |
| `scripts/` | `scan-postulates-and-holes.hs`, the inventory tool run by the build. |
| `flake.nix`, `flake.lock` | Pinned Agda and standard library; the reproducible check. |
| `TYPECHECK_RESULTS/` | The result of the check we ran before publishing (see below). |
| `mechanisation-crossref.pdf`, `.tex` | Maps every numbered result in the paper to its Agda declaration. |
| `PROVENANCE` | The upstream commit this bundle was cut from. |

`mechanisation-crossref.pdf` is the entry point for a reader: it lists each
theorem, lemma, definition and counterexample of the paper against the file and
declaration name that mechanises it, together with a status (fully formalised,
or formalised but resting on a justified postulate). Its section 3 lists every
postulate with a justification.

## Verifying the type-check with Nix

This needs no Agda installation. With Nix and flakes available:

```
nix build
```

The derivation deliberately succeeds even when Agda rejects the development, so
that the log is always recoverable. Read the status file to learn whether
type-checking itself passed:

```
cat result/TYPECHECK_RESULTS/status                  # PASS agda exit=0 ... or FAIL ...
less result/TYPECHECK_RESULTS/build.log              # full Agda output
less result/TYPECHECK_RESULTS/postulates_and_holes.txt
```

`result/out/` holds the checked sources together with their `.agdai`
interfaces. The `TYPECHECK_RESULTS/` directory shipped at the top level of this
bundle is the output of the same build run before publication, so it can be
compared against yours.

If Nix is not installed:

```
curl --proto '=https' --tlsv1.2 -sSf -L \
  https://install.determinate.systems/nix | sh -s -- install
```

The check takes on the order of twenty minutes on a laptop and needs a few GB
of RAM.

## Verifying it by hand

The versions below are the ones the flake pins; the development is sensitive to
both, and will not check against materially older ones.

1. Install Agda 2.8.0.
2. Fetch the Agda standard library 2.3:
   `git clone --branch v2.3 https://github.com/agda/agda-stdlib`
3. Register it so Agda can find it, by adding the path to
   `agda-stdlib/standard-library.agda-lib` to your Agda libraries file
   (usually `~/.agda/libraries`). `.agda-lib` here declares
   `depend: standard-library`.
4. Type-check the development, treating warnings as errors:

```
agda -W error all.agda
```

A clean exit with no output means the check passed.

## Postulates and holes

This bundle ships exactly the modules the check covers: every file here is
imported, directly or transitively, by `all.agda`. None contains a live hole,
so nothing the development depends on is left as an unproved fragment. The
inventory in `TYPECHECK_RESULTS/postulates_and_holes.txt` is produced by
scanning every file in the tree, and reports no holes.

The postulates are intentional and each is listed with a justification in
section 3 of `mechanisation-crossref.pdf`, which classifies all sixteen.

Two results of the paper are deliberately outside the mechanisation: the
finiteness of the slice lattices, assumed where it is needed, and the NP-hardness
result, which is pen-and-paper. The cross-reference marks both.

## Working on it interactively

```
nix develop      # Agda plus the pinned standard library on PATH
agda all.agda
```
