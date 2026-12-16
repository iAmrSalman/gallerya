#!/bin/sh
# Renders every article's thumbnail and link-preview image from tools/thumbs/art.html with
# headless Chrome, then compresses them to JPEG with macOS's sips.
#   sh tools/thumbs/render.sh            all of them
#   sh tools/thumbs/render.sh <slug>...  only these
set -e
cd "$(dirname "$0")/../.."
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
ART="file://$PWD/tools/thumbs/art.html"
TMP=$(mktemp -d)
mkdir -p assets/thumbs assets/og
SLUGS=${*:-"stop-paying-for-icloud-without-losing-photos back-up-iphone-photos-to-usb-c-drive-without-computer iphone-external-drive-format-and-power what-verified-backup-means-checksums sync-is-not-a-backup 3-2-1-backup-rule-for-iphone-photos local-photo-backup-and-privacy"}
for s in $SLUGS; do
  for kind in thumbs og; do
    q="?a=$s"; [ "$kind" = og ] && q="$q&og=1"
    "$CHROME" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
      --force-device-scale-factor=1 --window-size=1200,630 \
      --screenshot="$TMP/$s-$kind.png" "$ART$q" >/dev/null 2>&1
    sips -s format jpeg -s formatOptions 82 "$TMP/$s-$kind.png" --out "assets/$kind/$s.jpg" >/dev/null
  done
  echo "$s"
done
rm -rf "$TMP"
