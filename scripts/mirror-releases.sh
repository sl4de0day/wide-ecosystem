#!/usr/bin/env bash
set -euo pipefail

OWNER="${MIRROR_OWNER:-sl4de0day}"
TARGET="${GITHUB_REPOSITORY:?GITHUB_REPOSITORY is required}"
PRODUCTS="${MIRROR_PRODUCTS:-wide-ide wide-app}"
DRY_RUN="${DRY_RUN:-0}"

product_name() {
  case "$1" in
    wide-ide) echo "Wide IDE" ;;
    wide-app) echo "Wide App" ;;
    *) echo "$1" ;;
  esac
}

release_complete() {
  local dir="$1"
  [ -f "$dir/SHA256SUMS" ] || { echo "  SHA256SUMS is not published yet"; return 1; }
  compgen -G "$dir/*.exe" >/dev/null || { echo "  Windows installer is not published yet"; return 1; }
  local listed
  listed="$(awk '{ name = $2; sub(/^\*/, "", name); print name }' "$dir/SHA256SUMS")"
  local file
  for file in "$dir"/*; do
    file="$(basename "$file")"
    [ "$file" = "SHA256SUMS" ] && continue
    grep -qxF "$file" <<<"$listed" || { echo "  $file is not in SHA256SUMS yet"; return 1; }
  done
  (cd "$dir" && sha256sum --quiet -c SHA256SUMS) || { echo "  checksum mismatch"; return 1; }
}

mirror_one() {
  local repo="$1"
  local source_repo="$OWNER/$repo"
  local name tag mirror_tag work
  name="$(product_name "$repo")"
  tag="$(gh release view -R "$source_repo" --json tagName -q .tagName)"
  mirror_tag="$repo-$tag"
  echo "$name $tag"

  if gh release view "$mirror_tag" -R "$TARGET" >/dev/null 2>&1; then
    echo "  already mirrored as $mirror_tag"
    return 0
  fi

  work="$(mktemp -d)"
  gh release download "$tag" -R "$source_repo" -D "$work"

  if ! release_complete "$work"; then
    echo "  skipped until the source release is complete"
    rm -rf "$work"
    return 0
  fi

  local notes
  notes="$(printf '%s\n\n%s\n\n%s\n' \
    "Installers for $name $tag, mirrored from [$source_repo]($GITHUB_SERVER_URL/$source_repo/releases/tag/$tag)." \
    "Every file was verified against the source SHA256SUMS before publishing. Full release notes live on the source release." \
    "Verify after download in PowerShell: \`Get-FileHash .\*.exe -Algorithm SHA256\` and compare with SHA256SUMS.")"

  if [ "$DRY_RUN" = "1" ]; then
    echo "  dry run: would publish $mirror_tag with:"
    ls -1 "$work"/*.exe "$work"/SHA256SUMS | xargs -n1 basename | sed 's/^/    /'
  else
    gh release create "$mirror_tag" -R "$TARGET" --title "$name $tag" --notes "$notes" "$work"/*.exe "$work"/SHA256SUMS
    echo "  published $mirror_tag"
  fi
  rm -rf "$work"
}

GITHUB_SERVER_URL="${GITHUB_SERVER_URL:-https://github.com}"
for product in $PRODUCTS; do
  mirror_one "$product"
done
