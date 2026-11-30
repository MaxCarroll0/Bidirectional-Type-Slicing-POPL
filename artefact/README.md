# Bidirectional Type Slicing: artefact

The artefact for the paper *Bidirectional Type Slicing* (PACMPL 11, POPL,
Article 48, <https://doi.org/10.1145/3871750>). This directory holds it in full,
so the archived snapshot of the repository is the artefact.

The artefact is a snapshot at the date of publishing. Hazel and its type
slicing implementation continue to develop, so the Hazel build here is not the
current version; later versions of this archive may follow.

| File | Contents |
| --- | --- |
| `POPL2027-mechanisation.tar.gz` | The Agda mechanisation, its Nix flake and scripts, the type-check results we obtained, and a copy of the cross-reference PDF. |
| `POPL2027-hazel-web.tar.gz` | A prebuilt, static build of the Hazel web IDE with type slicing, runnable on localhost, with the paper's examples as an importable scratchpad. |
| `mechanisation-crossref.pdf` | Every numbered result of the paper mapped to its Agda declaration, with a mechanisation status, plus the justification of each postulate. |

Each tarball carries its own `README.md` explaining how to verify or run it; the
sources of those are `mechanisation/README.md` and `hazel-web/README.md` here.

The latest version of type slicing in Hazel runs directly in a browser, linked
from <https://maxcarroll0.github.io/blog/BidirectionalTypeSlicing/>.

## Rebuilding the artefact

```
scripts/build-artifacts.sh [all|mechanisation|hazel]   # assembles the tarballs and the crossref into dist/
scripts/make-submission-diff.sh   # rebuilds export/main-diff-vs-submission.pdf
```

`build-artifacts.sh` needs two sources that this repository does not track: the
Agda development, which has its own repository, and the compiled Hazel site,
which is a build output. Point it at them with `MECHANISATION_REPO`
(a clone of <https://github.com/MaxCarroll0/polymorphic-type-slicing-mechanisation>),
`MECHANISATION_REF` and `HAZEL_WWW`, or let it use its defaults. It type-checks
the staged Agda tree with `nix build` and must run inside `nix develop` for
`latexmk`. Copy the results from `dist/` into this directory before tagging a
release; each tagged GitHub release is archived by Zenodo.
