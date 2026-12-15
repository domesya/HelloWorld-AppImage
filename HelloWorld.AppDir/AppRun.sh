#!/bin/sh

set -e

# https://github.com/dylanaraps/pure-sh-bible
dirname() {
	# Usage: dirname "path"
	[ -n "${1:-}" ] || return 1
	dir="$1"
	dir="${dir%%"${dir##*[!/]}"}"
	[ "${dir##*/*}" ] && dir=.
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

_readlink() (
	if [ "${1:-}" = '-f' ] && [ -n "${2:-}" ]; then
		_target="$2"
	else
		_target="${1:-}"
	fi
	if [ -e "$_target" ]; then
		if [ -d "$_target" ]; then
			cd -P "$_target" && pwd -P
		else
			_dir="$(dirname "$_target")"
			_base="$(basename "$_target")"
			cd -P "$_dir" && printf '%s/%s\n' "$(pwd -P)" "$_base"
		fi
		return 0;
	fi 
	command readlink "$@"
)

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
