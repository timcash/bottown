#!/bin/bash
# Player install only. Can also be piped to bash. No Git, compiler or sudo.
(
set -euo pipefail
fail() { echo "Bottown: $*" >&2; exit 1; }
case "$(uname -sm)" in
    'Darwin arm64') platform=macos-arm64; dest=${BOTTOWN_INSTALL_DIR:-"$HOME/Applications"} ;;
    'Linux x86_64') platform=linux-x86_64; dest=${BOTTOWN_INSTALL_DIR:-"$HOME/Games/Bottown"} ;;
    *) fail 'Use Apple Silicon macOS, x86-64 Linux/SteamOS or install.ps1 on Windows x64.' ;;
esac
version=${BOTTOWN_VERSION:-latest}
base=https://github.com/timcash/bottown/releases
if [[ $version == latest ]]; then base=$base/latest/download
elif [[ $version =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then base=$base/download/$version
else fail 'BOTTOWN_VERSION must be latest or vX.Y.Z.'; fi
mkdir -p "$dest"
stage=$(mktemp -d "$dest/.install.XXXXXX")
trap 'rm -rf "$stage"' EXIT
asset=Bottown-$platform.tar.gz
fetch() {
    curl -qfsSL --proto '=https' --proto-redir '=https' --retry 3 --connect-timeout 20 "$base/$1" -o "$stage/$1"
}
echo "Fetching $asset ($version)"
fetch "$asset.sha256"
fetch "$asset"
read -r expected filename <"$stage/$asset.sha256"
if [[ $platform == macos-arm64 ]]; then digest=$(shasum -a 256 "$stage/$asset")
else digest=$(sha256sum "$stage/$asset"); fi
[[ $filename == "$asset" && ${digest%% *} == "$expected" ]] || fail 'Checksum mismatch. Current game unchanged.'
tar -xzf "$stage/$asset" -C "$stage"
if [[ $platform == macos-arm64 ]]; then
    app="$dest/Bottown.app"
    backup=
    codesign --verify --strict "$stage/Bottown.app"
    if [[ -e $app ]]; then
        [[ $(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$app/Contents/Info.plist") == com.timcash.bottown ]] ||
            fail "Unrecognized application at $app"
        backup=$(mktemp -d "$dest/.Bottown.previous.XXXXXX")
        mv "$app" "$backup/Bottown.app"
    fi
    if ! mv "$stage/Bottown.app" "$app"; then
        if [[ -n ${backup:-} ]]; then mv "$backup/Bottown.app" "$app"; fi
        fail 'Could not install the application.'
    fi
    if [[ -n ${backup:-} ]]; then rm -rf "$backup"; fi
    echo "Open $app to play."
else
    # Keep Steam's shortcut path, player settings, existing takes and live database.
    "$stage/Bottown" --preflight >/dev/null 2>&1 || fail 'Game self-test failed.'
    cp "$stage"/LICENSE.* "$stage"/NOTICE.* "$dest/"
    mv -f "$stage/Bottown" "$dest/Bottown"
    echo "Run $dest/Bottown to play. On Steam Deck add it to Steam as a non-Steam game."
fi
)
