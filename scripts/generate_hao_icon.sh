#!/bin/zsh
set -euo pipefail

root_dir="$(cd "$(dirname "$0")/.." && pwd)"
tmp_dir="$root_dir/tmp/appicon"
svg_path="$tmp_dir/hao-icon.svg"
preview_dir="$tmp_dir/preview"
output_path="${1:-$root_dir/TexasTimer/Assets.xcassets/AppIcon.appiconset/AppIcon.png}"

mkdir -p "$tmp_dir" "$preview_dir" "$(dirname "$output_path")"

cat > "$svg_path" <<'SVG'
<svg width="1024" height="1024" viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="bg" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#f7e3a8"/>
      <stop offset="52%" stop-color="#e4b85a"/>
      <stop offset="100%" stop-color="#bf7823"/>
    </linearGradient>
    <radialGradient id="halo" cx="50%" cy="34%" r="48%">
      <stop offset="0%" stop-color="#fff7e2" stop-opacity="0.92"/>
      <stop offset="100%" stop-color="#fff7e2" stop-opacity="0"/>
    </radialGradient>
    <filter id="shadow" x="-20%" y="-20%" width="140%" height="140%">
      <feDropShadow dx="0" dy="18" stdDeviation="18" flood-color="#66310b" flood-opacity="0.35"/>
    </filter>
  </defs>

  <rect width="1024" height="1024" rx="228" fill="url(#bg)"/>
  <rect width="1024" height="1024" rx="228" fill="#e6be65" fill-opacity="0.34"/>
  <circle cx="512" cy="348" r="356" fill="url(#halo)"/>
  <rect y="804" width="1024" height="220" fill="#8e3d15" fill-opacity="0.18"/>
  <rect x="52" y="52" width="920" height="920" rx="190" fill="none" stroke="#fff2ca" stroke-opacity="0.58" stroke-width="18"/>
  <path d="M180 216C314 120 682 118 844 198C860 206 852 252 824 266C670 342 376 344 208 286C182 276 160 230 180 216Z" fill="#fff7ea" fill-opacity="0.24"/>
  <text x="512" y="634" text-anchor="middle" font-size="620" font-family="Kaiti SC, STKaiti, BiauKai, serif" font-weight="700" fill="#6f250a" filter="url(#shadow)">昊</text>
</svg>
SVG

qlmanage -t -s 1024 -o "$preview_dir" "$svg_path" >/dev/null

generated_png="$preview_dir/$(basename "$svg_path").png"
if [[ ! -f "$generated_png" ]]; then
  echo "Failed to render SVG preview" >&2
  exit 1
fi

sips -z 1024 1024 "$generated_png" --out "$output_path" >/dev/null
echo "$output_path"
