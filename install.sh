#!/bin/sh
set -e

SRC="$(cd "$(dirname "$0")" && pwd)/typemoon"
EPK="$SRC/fsn2/data/root/data/locale/us/epk"
if [ ! -d "$EPK" ]; then
    echo "ERROR: run this from inside the build folder." >&2
    echo "Expected to find: $EPK" >&2
    exit 1
fi

if [ -n "$1" ]; then
    TGT="$1"
else
    TGT=""
    for c in \
        "$HOME/.steam/steam/steamapps/compatdata" \
        "$HOME/.local/share/Steam/steamapps/compatdata" \
        "$HOME/.var/app/steam/steam/steamapps/compatdata" \
        "$HOME/.var/app/com.valvesoftware.Steam/steam/steamapps/compatdata"
    do
        if [ -d "$c/2396980/pfx/drive_c/users/steamuser/AppData/Local" ]; then
            TGT="$c/2396980/pfx/drive_c/users/steamuser/AppData/Local"
            break
        fi
    done
    if [ -z "$TGT" ]; then
        tmp=$(mktemp)
        for base in /media /mnt /steamapps "$HOME"; do
            find "$base" -maxdepth 4 -type d -name compatdata >>"$tmp" 2>/dev/null || true
        done
        while IFS= read -r d; do
            if [ -d "$d/2396980/pfx/drive_c/users/steamuser/AppData/Local" ]; then
                TGT="$d/2396980/pfx/drive_c/users/steamuser/AppData/Local"
                break
            fi
        done <"$tmp"
        rm -f "$tmp"
    fi
fi
if [ -z "$TGT" ]; then
    echo "ERROR: could not auto-detect the game's Steam prefix (app 2396980)." >&2
    echo "Pass the target as the first argument:" >&2
    echo '  ./install.sh "$HOME/.steam/steam/steamapps/compatdata/2396980/pfx/drive_c/users/steamuser/AppData/Local"' >&2
    exit 1
fi

echo ""
echo "Installing Mirror Moon patch - mature-explicit"
echo "  from: $SRC"
echo "  to:   $TGT/typemoon"
mkdir -p "$TGT/typemoon"
cp -a "$SRC"/. "$TGT/typemoon"/
n=$(find "$TGT/typemoon/fsn2/data/root/data/locale/us/epk" -maxdepth 1 -type f -name '*.epk' | wc -l)
echo ""
echo "Installed $n .epk files (expected 717) into:"
echo "  $TGT/typemoon/fsn2/data/root/data/locale/us/epk"
echo "To revert, delete $TGT/typemoon."
