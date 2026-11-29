# Hazel with Type Slicing: prebuilt web IDE

A prebuilt, fully static build of the Hazel web environment extended with the
type slicing implementation described in *Bidirectional Type Slicing*. No
OCaml, opam or dune toolchain is required: the OCaml sources are already
compiled to JavaScript.

Hazel is developed rapidly, so this build is a snapshot and is not up to date
with the main branch at <https://hazel.org>. It was built from commit
`191bce43df4d5ef7c87ca7fb8f36e52976b2d06e` of <https://github.com/hazelgrove/hazel>
(branch `slicing-calculus`); `PROVENANCE` records the details.

## Running it

Serve the `www/` directory over HTTP and open the printed URL in a recent
Chrome or Firefox:

```
bash serve.sh          # http://localhost:8000/
bash serve.sh 9000     # choose another port
```

`serve.sh` needs only Python 3. The equivalent manual command is:

```
python3 -m http.server 8000 --directory www
```

HTTP is required rather than opening `www/index.html` directly: Hazel runs its
evaluator in a Web Worker, which browsers refuse to load from a `file://`
origin. Most of the editor and all of the slicing UI still work when the file is
opened directly; evaluation does not.

## Reproducing the paper's examples

`popl-examples.hazel` is a Hazel scratchpad containing the programs used in the
figures. To load it, in the running IDE press the button in the top-left, then
the floppy-disk button, then **Import Scratchpad**, and select that file.

## Trying type slicing

Hover or click an error to open its explanation bubble; the slice is the
highlighted fragment of the program, and the bubble reports the type that
fragment forces. Both synthesis and analysis slices are shown, matching the
walkthrough in the paper's overview section.
