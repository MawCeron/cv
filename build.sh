#!/bin/sh
# usage: ./build.sh es|en|all   -> cv_<lang>.pdf
# Registers the bundled fonts (Ubuntu, Icons) with groff, then runs pdfmom.
set -e
cd "$(dirname "$0")"
F="$PWD/fonts"
# gropdf needs absolute font paths: build the download file from the system one + ours
SYS=$(find /usr/share/groff /usr/lib/groff -path '*font/devpdf/download' 2>/dev/null | head -1)
{ cat "$SYS"; sed "s#\t\([^\t]*\)\$#\t$F/\1#" "$F/download.custom"; } > "$F/devpdf/download"
export GROFF_FONT_PATH="$F"
for l in $( [ "$1" = all ] && echo "es en" || echo "$1" ); do
  pdfmom -Kutf8 "cv_$l.mom" > "cv_$l.pdf"
done
