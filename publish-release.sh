#!/bin/bash
set -euo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/.local/bin:$PATH"

repo_root="$(cd -- "$(dirname -- "$0")" && pwd)"
release_dir="$repo_root/release-files"
tag=v1.0.0

shopt -s nullglob nocaseglob
sources=()
for file in "$release_dir"/*; do
  [[ -f "$file" && ! -L "$file" ]] || continue
  name="${file##*/}"
  case "$name" in
    archive-privacy-builder-*.zip)
      raw="${file%.zip}"
      if [[ -f "$raw" && ! -L "$raw" && -x "$raw" && "${raw##*/}" != *.* ]]; then continue; fi
      ;;
    *.zip|*.dmg|*.pkg|*.exe) ;;
    archive-privacy-builder-*)
      [[ "$name" != *.* && -x "$file" ]] || continue
      ;;
    *) continue ;;
  esac
  sources+=("$file")
done
if [[ ${#sources[@]} -eq 0 ]]; then
  printf '%s\n' '请先把要发布的 Mac 可执行文件或安装包拖入 release-files。' >&2
  exit 1
fi
if ! command -v gh >/dev/null 2>&1; then
  printf '%s\n' '请先安装 GitHub CLI，再运行 gh auth login。' >&2
  exit 1
fi

staging="$(mktemp -d "${TMPDIR:-/tmp}/archive-release.XXXXXX")"
trap 'rm -rf -- "$staging"' EXIT
assets=()
fingerprints=()
for file in "${sources[@]}"; do
  fingerprints+=("$(/usr/bin/stat -f '%d:%i:%z:%m:%c' "$file")")
  name="${file##*/}"
  if [[ "$name" == *.* ]]; then
    assets+=("$file")
  else
    archive="$staging/$name.zip"
    /usr/bin/zip -q -j "$archive" "$file"
    /usr/bin/unzip -tq "$archive"
    assets+=("$archive")
  fi
done

gh release upload "$tag" "${assets[@]}" --clobber \
  --repo github.com/wenping-office/ios-archive-tools-downloads

for i in "${!sources[@]}"; do
  file="${sources[$i]}"
  if [[ ! -e "$file" && ! -L "$file" ]]; then continue; fi
  if [[ -L "$file" ]] || ! current="$(/usr/bin/stat -f '%d:%i:%z:%m:%c' "$file")" || [[ "$current" != "${fingerprints[$i]}" ]]; then
    printf '发布期间文件已更改，已保留：%s\n' "$file" >&2
    continue
  fi
  if ! rm -- "$file"; then
    printf '发布已成功，请手动清理：%s\n' "$file" >&2
  fi
done
printf '已更新 %s 的发布附件。\n' "$tag"
