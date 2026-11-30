#!/usr/bin/env bash
# Assemble the POPL2027 release tarballs into dist/: build-artifacts.sh [all|mechanisation|hazel]
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo"

mech_repo="${MECHANISATION_REPO:-$repo/../hazel-type-slicing-formalism}"
mech_ref="${MECHANISATION_REF:-marked-ctx-totality-erasure}"
hazel_www="${HAZEL_WWW:-$repo/../popl-supplement/hazel-web/www}"
dist="${DIST:-$repo/dist}"
part="${1:-all}"
case "$part" in all|mechanisation|hazel) ;; *) echo "usage: $0 [all|mechanisation|hazel]" >&2; exit 2 ;; esac

build_mechanisation() {
  git -C "$mech_repo" rev-parse --verify "$mech_ref^{commit}" >/dev/null 2>&1 \
    || { echo "error: no ref '$mech_ref' in $mech_repo (set MECHANISATION_REPO/MECHANISATION_REF)" >&2; exit 1; }
  stage="$dist/stage/mechanisation"
  rm -rf "$stage"
  mkdir -p "$stage"
  git -C "$mech_repo" archive "$mech_ref" | tar -x -C "$stage"
  rm -rf "$stage/.github" "$stage/.claude"
  rm -f "$stage/.gitignore" "$stage/.envrc"
  find "$stage" -name '*.md' -delete
  cp artefact/mechanisation/README.md "$stage/README.md"

  command -v latexmk >/dev/null || { echo "error: latexmk not on PATH; run inside 'nix develop'" >&2; exit 1; }
  crossdir="$dist/crossref"
  rm -rf "$crossdir"
  mkdir -p "$crossdir"
  cp artefact/mechanisation/mechanisation-crossref.tex "$crossdir/"
  ( cd "$crossdir" && latexmk -interaction=nonstopmode -halt-on-error -pdf -lualatex mechanisation-crossref.tex >/dev/null 2>&1 ) \
    || { echo "error: mechanisation-crossref.tex did not compile; see $crossdir/mechanisation-crossref.log" >&2; exit 1; }
  cp artefact/mechanisation/mechanisation-crossref.tex "$stage/mechanisation-crossref.tex"
  cp "$crossdir/mechanisation-crossref.pdf" "$stage/mechanisation-crossref.pdf"
  cp "$crossdir/mechanisation-crossref.pdf" "$dist/mechanisation-crossref.pdf"

  rev="$(git -C "$mech_repo" rev-parse "$mech_ref")"
  {
    echo "Agda mechanisation for Bidirectional Type Slicing (POPL 2027)."
    echo
    echo "upstream: https://github.com/MaxCarroll0/polymorphic-type-slicing-mechanisation"
    echo "branch:   ${mech_ref}"
    echo "commit:   ${rev}"
    echo "source:   https://github.com/MaxCarroll0/polymorphic-type-slicing-mechanisation/tree/${rev}"
    echo "bundled:  $(date -u +%FT%TZ)"
  } > "$stage/PROVENANCE"

  if [ -n "${TYPECHECK_RESULT:-}" ]; then
    cp -rL "$TYPECHECK_RESULT/TYPECHECK_RESULTS" "$stage/TYPECHECK_RESULTS"
  else
    nix build --no-write-lock-file "path:$stage" -o "$dist/result-mechanisation" \
      || { echo "error: the staged Agda tree did not type-check" >&2; exit 1; }
    cp -rL "$dist/result-mechanisation/TYPECHECK_RESULTS" "$stage/TYPECHECK_RESULTS"
  fi
  chmod -R u+w "$stage/TYPECHECK_RESULTS"
  grep -q '^PASS ' "$stage/TYPECHECK_RESULTS/status" \
    || { echo "error: bundled type-check did not pass: $(cat "$stage/TYPECHECK_RESULTS/status")" >&2; exit 1; }
  tar -C "$dist/stage" --owner=0 --group=0 --mtime=@1700000000 -czf "$dist/POPL2027-mechanisation.tar.gz" mechanisation
  rm -rf "$stage"
  ls -lh "$dist/POPL2027-mechanisation.tar.gz" "$dist/mechanisation-crossref.pdf"
}

build_hazel() {
  [ -f "$hazel_www/index.html" ] || { echo "error: no Hazel site at $hazel_www (set HAZEL_WWW)" >&2; exit 1; }
  hstage="$dist/stage/hazel-web"
  rm -rf "$hstage"
  mkdir -p "$hstage"
  cp -rL "$hazel_www" "$hstage/www"
  chmod -R u+w "$hstage/www"
  install -m 755 artefact/hazel-web/serve.sh "$hstage/serve.sh"
  install -m 644 artefact/hazel-web/README.md "$hstage/README.md"
  install -m 644 artefact/hazel-web/popl-examples.hazel "$hstage/popl-examples.hazel"
  install -m 644 artefact/hazel-web/PROVENANCE "$hstage/PROVENANCE"

  tar -C "$dist/stage" --owner=0 --group=0 --mtime=@1700000000 -czf "$dist/POPL2027-hazel-web.tar.gz" hazel-web
  rm -rf "$hstage"
  ls -lh "$dist/POPL2027-hazel-web.tar.gz"
}

case "$part" in
  all) build_mechanisation; build_hazel ;;
  mechanisation) build_mechanisation ;;
  hazel) build_hazel ;;
esac
