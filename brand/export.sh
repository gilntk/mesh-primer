#!/usr/bin/env bash
# Render the brand masters in brand/ into the files the site uses.
# Run from the repo root:  ./brand/export.sh
#
# Needs:
#   rsvg-convert   brew install librsvg
#   ImageMagick    brew install imagemagick
#   Fonts for the link preview image: Space Grotesk and Inter
#                  brew install --cask font-space-grotesk font-inter
#
# Outputs are committed, so the publish build needs none of these tools.
# Rerun this script whenever a master in brand/ changes.
set -euo pipefail
cd "$(dirname "$0")/.."

command -v rsvg-convert >/dev/null || { echo "Missing rsvg-convert (brew install librsvg)"; exit 1; }
if command -v magick >/dev/null; then IM=magick; elif command -v convert >/dev/null; then IM=convert;
else echo "Missing ImageMagick (brew install imagemagick)"; exit 1; fi

mkdir -p images
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT

# SVGs the site serves as-is.
cp brand/logo.svg       images/logo.svg
cp brand/logo-small.svg images/favicon.svg
cp brand/hero-mesh.svg  images/hero-mesh.svg

# Link preview image, shown when a link is shared (Facebook, Discord, and so on).
rsvg-convert -w 1200 -h 630 brand/link-preview.svg -o images/link-preview.png

# Home screen icon for iPhone and iPad: 180 px, opaque white background.
rsvg-convert -w 140 -h 140 brand/logo-small.svg -o "$tmp/touch.png"
$IM "$tmp/touch.png" -background white -gravity center -extent 180x180 -flatten images/apple-touch-icon.png

# General-purpose square PNG (avatars, YouTube, slides).
rsvg-convert -w 512 -h 512 brand/logo.svg -o images/logo-512.png

# favicon.ico for older browsers: 16, 32, and 48 px from the small mark.
for s in 16 32 48; do rsvg-convert -w $s -h $s brand/logo-small.svg -o "$tmp/fav-$s.png"; done
$IM "$tmp/fav-16.png" "$tmp/fav-32.png" "$tmp/fav-48.png" favicon.ico

echo "Exported: images/{logo.svg,favicon.svg,hero-mesh.svg,link-preview.png,apple-touch-icon.png,logo-512.png} and favicon.ico"
