#!/bin/sh 
set -e

ARCH="${ARCH:-$(uname -m)}"
TMPDIR="${TMPDIR:-/tmp}"

SHARUN_LINK="${SHARUN_LINK:-https://github.com/VHSgunzo/sharun/releases/download/v0.8.1/sharun-$ARCH-aio}"
APPIMAGETOOL_LINK="${APPIMAGETOOL_LINK:-https://github.com/pkgforge-dev/appimagetool/releases/download/0.7.1/appimagetool-full-$ARCH-linux}"

APPIMAGETOOL="${TMPDIR}/appimagetool"
SHARUN="${TMPDIR}/sharun"

REPO="HelloWorld-AppImage"
TAG="Continuous"
UPINFO="gh-releases-zsync|$GITHUB_REPOSITORY_OWNER|$REPO|$TAG|*$ARCH.AppImage.zsync"

VERSION="0.0.0"

pacman -Syu --noconfirm wget dash

case "$ARCH" in
	x86_64|aarch64) :;;
	*) >&2 echo "Unsupported architecture"; exit 1;;
esac

_download() {
	wget --retry-connrefused --tries=30 -qO "$@"
}

if [ ! -x "$SHARUN" ]; then
	echo "Downloading sharun..."
	_download "$SHARUN" "$SHARUN_LINK"
	chmod +x "$SHARUN"
fi
if [ ! -x "$APPIMAGETOOL" ]; then
	echo "Downloading appimagetool..."
	_download "$APPIMAGETOOL" "$APPIMAGETOOL_LINK"
	chmod +x "$APPIMAGETOOL"
fi

"$SHARUN" lib4bin --hard-links --dst-dir "$PWD/HelloWorld.AppDir" /usr/bin/dash

(
	cd "$PWD/HelloWorld.AppDir"
	ln -f ./sharun ./AppRun
)

# "$APPIMAGETOOL" ~/HelloWorld.AppDir -u "$UPINFO" -o ~/dist
"$APPIMAGETOOL" "$PWD/HelloWorld.AppDir" --output "$PWD/dist"
