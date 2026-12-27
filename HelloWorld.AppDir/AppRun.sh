#!/bin/sh

set -e

# https://github.com/dylanaraps/pure-sh-bible
dirname() {
	# Usage: dirname "path"
	[ -n "${1:-}" ] || return 1
	dir="$1"
	dir="${dir%%"${dir##*[!/]}"}"
	if [ "${dir##*/*}" ]; then
		dir=.
	fi
	dir="${dir%/*}"
	dir="${dir%%"${dir##*[!/]}"}"
	printf '%s\n' "${dir:-/}"
}

basename() {
	# Usage: basename "path" ["suffix"]
	[ -n "${1:-}" ] || return 1
	dir="${1%"${1##*[!/]}"}"
	dir="${dir##*/}"
	dir="${dir%"${2:-}"}"
	printf '%s\n' "${dir:-/}"
}

_readlink() {
	if [ "${1:-}" = '-f' ] && [ -n "${2:-}" ] && cd -P "$2" 2>/dev/null; then
		echo "$PWD"
	else 
		command readlink "$@"
	fi
}

# if [ -f "${APPDIR}/AppRun.lib" ]; then
# 	. "${APPDIR}/AppRun.lib"
# 	for hook in $APPDIR/bin/*.hook; do
# 		[ -e "$hook" ] || continue
# 		. "$hook"
# 	done
# fi

HERE="$(dirname "$(_readlink -f "$0")")"
export PATH="${HERE}/bin:${PATH}"
exec "${HERE}/bin/scrips.sh" "$@"
