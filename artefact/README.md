# Bidirectional Type Slicing: artefact

The artefact for the paper *Bidirectional Type Slicing* (PACMPL 11, POPL,
Article 48, <https://doi.org/10.1145/3871750>). This directory holds it in full,
so the archived snapshot of the repository is the artefact.

The artefact is a snapshot taken at the time of publication. Hazel and its type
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
scripts/build-artifacts.sh        # assembles both tarballs into dist/
scripts/make-submission-diff.sh   # rebuilds export/main-diff-vs-submission.pdf
scripts/publish-release.sh        # creates or updates the GitHub releases
```

`build-artifacts.sh` needs the two large sources that are not tracked in this
repository, because they are build outputs of their own: the Agda development
and the compiled Hazel site. Point it at them with `MECHANISATION_SRC` and
`HAZEL_WWW`, or let it use its defaults. Copy the resulting tarballs into this
directory before tagging a release.
