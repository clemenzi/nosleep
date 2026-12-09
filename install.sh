#!/bin/sh
set -eu

fail() {
    printf 'install.sh: %s\n' "$*" >&2
    exit 1
}

[ "$(/usr/bin/uname -s)" = Darwin ] || fail 'macOS is required.'

destination=/usr/local/bin
[ ! -d "$destination/nosleep" ] || fail "$destination/nosleep is a directory."

cli=''
case "$0" in
    install.sh|*/install.sh) cli="$(/usr/bin/dirname "$0")/nosleep" ;;
esac

if [ ! -f "$cli" ]; then
    cli=$(/usr/bin/mktemp)
    trap 'rm -f "$cli"' EXIT
    /usr/bin/curl -fsSL \
        https://raw.githubusercontent.com/clemenzi/nosleep/main/nosleep \
        -o "$cli" || fail 'Could not download nosleep. If you have a checkout, run ./install.sh from it.'
fi
/bin/sh -n "$cli"

if [ ! -d "$destination" ]; then
    /usr/bin/sudo /usr/bin/install -d -m 755 "$destination"
fi
/usr/bin/sudo /usr/bin/install -S -m 755 "$cli" "$destination/nosleep"
printf 'Installed %s/nosleep\n' "$destination"
