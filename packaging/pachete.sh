#!/bin/bash
# Face arhivele complete, cu Java inclus (nu trebuie instalat nimic pe calculator):
#   Vura-Selector-Windows.zip  — dezarhivezi, pornești „Vura Selector.exe”
#   Vura-Selector-macOS.zip    — „Vura Selector.app” (cip Apple + Intel) și CITESTE.txt
#
#   bash pachete.sh <folder cu VuraSelector.jar și lame.jar> <folderul packaging> <versiune> <folder ieșire>
#
# Folosit de release.sh (local) și de fluxul GitHub din repo-ul public vura-selector-releases.
# Java vine din pachetul jdk4py de pe PyPI (runtime-uri gata făcute, câte unul pe platformă).
set -euo pipefail
JARS="$(cd "$1" && pwd)"; P="$(cd "$2" && pwd)"; VERSION="$3"; mkdir -p "$4"; OUT="$(cd "$4" && pwd)"
CACHE="${VURA_CACHE:-$HOME/.cache/vura-runtimes}"

runtime() {   # $1 = platforma wheel, $2 = folderul din cache
    local dir="$CACHE/$2"
    if [ ! -f "$dir/release" ]; then
        echo "   descarc Java pentru $2…" >&2
        local tmp; tmp=$(mktemp -d)
        python3 -m pip download --no-deps --only-binary=:all: --platform "$1" jdk4py -d "$tmp" -q >&2
        mkdir -p "$tmp/x" && unzip -q "$tmp"/*.whl -d "$tmp/x"
        rm -rf "$dir" && mkdir -p "$(dirname "$dir")" && mv "$tmp/x/jdk4py/java-runtime" "$dir"
        rm -rf "$dir/include" "$tmp"                # antetele C nu trebuie la rulare
    fi
    echo "$dir"
}
RT_WIN=$(runtime win_amd64 win)
RT_ARM=$(runtime macosx_11_0_arm64 mac-arm64)
RT_X64=$(runtime macosx_10_15_x86_64 mac-x64)

WORK=$(mktemp -d)
# ── Windows ──
W="$WORK/Vura Selector Windows"
mkdir -p "$W/app" "$W/LAME"
cp "$P/win/Vura Selector.exe" "$P/win/CITESTE.txt" "$P/win/README.txt" "$W/"
cp "$JARS/VuraSelector.jar" "$JARS/lame.jar" "$JARS/sqlite.jar" "$W/app/"
cp "$P"/LAME/* "$W/LAME/"
cp -r "$RT_WIN" "$W/runtime"
(cd "$WORK" && rm -f "$OUT/Vura-Selector-Windows.zip" && zip -qr "$OUT/Vura-Selector-Windows.zip" "Vura Selector Windows")

# ── macOS ──
M="$WORK/mac"; A="$M/Vura Selector.app/Contents"
mkdir -p "$A/MacOS" "$A/Resources/LAME" "$A/app" "$A/runtime"
sed -e "s|<key>CFBundleShortVersionString</key><string>[^<]*</string>|<key>CFBundleShortVersionString</key><string>$VERSION</string>|" \
    -e "s|<key>CFBundleVersion</key><string>[^<]*</string>|<key>CFBundleVersion</key><string>$VERSION</string>|" "$P/mac/Info.plist" > "$A/Info.plist"
cp "$P/mac/vura-selector" "$A/MacOS/" && chmod +x "$A/MacOS/vura-selector"
cp "$P/icon.icns" "$A/Resources/icon.icns"
cp "$P"/LAME/* "$A/Resources/LAME/"
cp "$JARS/VuraSelector.jar" "$JARS/lame.jar" "$JARS/sqlite.jar" "$A/app/"
cp -a "$RT_ARM" "$A/runtime/arm64"; cp -a "$RT_X64" "$A/runtime/x64"
chmod +x "$A"/runtime/*/bin/* 2>/dev/null || true
chmod +x "$A"/runtime/*/lib/jspawnhelper 2>/dev/null || true
cp "$P/mac/CITESTE.txt" "$P/mac/README.txt" "$M/"
(cd "$M" && rm -f "$OUT/Vura-Selector-macOS.zip" && zip -qry "$OUT/Vura-Selector-macOS.zip" "Vura Selector.app" CITESTE.txt README.txt)

# pentru verificare locală: folderele dezarhivate rămân în $OUT/pachete
rm -rf "$OUT/pachete" && mv "$WORK" "$OUT/pachete"
echo "Arhive gata în $OUT: Vura-Selector-Windows.zip, Vura-Selector-macOS.zip (versiunea $VERSION)"
