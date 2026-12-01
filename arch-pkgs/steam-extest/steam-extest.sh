#!/bin/sh
set -eu

file=/usr/bin/steam

if [ ! -f "$file" ]; then
    exit 0
fi

if grep -q '^export LD_""PRELOAD=/usr/lib/libextest.so$' "$file"; then
    exit 0
fi

tmp="$(mktemp)"

{
    IFS= read -r shebang
    printf '%s\n' "$shebang"
    printf '[ "$XDG_CURRENT_DESKTOP" != "gamescope" ] && export LD_""PRELOAD=/usr/lib/libextest.so\n'
    cat
} < "$file" > "$tmp"

install -m 755 "$tmp" "$file"
rm -f "$tmp"

