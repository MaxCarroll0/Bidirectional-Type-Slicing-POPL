# Agda mechanisation

Agda mechanisation of *Bidirectional Type Slicing* (POPL 2027,
<https://doi.org/10.1145/3871750>). `mechanisation-crossref.pdf` maps each
result of the paper to its Agda declaration and lists the postulates.
`PROVENANCE` gives the source repository and commit.

## Check with Nix

```
nix build
cat result/TYPECHECK_RESULTS/status                    # PASS or FAIL
less result/TYPECHECK_RESULTS/build.log
less result/TYPECHECK_RESULTS/postulates_and_holes.txt
```

`TYPECHECK_RESULTS/` in this directory is our own run, for comparison.

To install Nix:

```
curl --proto '=https' --tlsv1.2 -sSf -L \
  https://install.determinate.systems/nix | sh -s -- install
```

## Check without Nix

Dependencies:

- Agda 2.8.0
- Agda standard library 2.3

1. Install Agda 2.8.0.
2. `git clone --branch v2.3 https://github.com/agda/agda-stdlib`
3. Add the path of `agda-stdlib/standard-library.agda-lib` to
   `~/.agda/libraries`.
4. Run `agda -W error all.agda` in this directory.
