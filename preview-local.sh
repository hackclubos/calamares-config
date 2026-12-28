#!/usr/bin/env bash
set -eu
(( EUID != 0 )) || { echo "Run the preview without sudo." >&2; exit 1; }
cd "$(dirname "$0")"
src=examples/calamares-config-prototype
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
cp -R "$src" "$tmp/config"
cd "$tmp/config"
ln -s /usr/share/calamares/qml qml
cat >>branding/hackclub/branding.desc <<'YAML'

images: {}
slideshow: show.qml
YAML
cat >branding/hackclub/show.qml <<'QML'
import QtQuick 2.15
Rectangle {
    color: "#10131A"
    Text { anchors.centerIn: parent; color: "white"; text: "Hack Club Linux | UI Preview" }
}
QML
# Keep the host preview independent of system keyboard and disk settings.
sed -i -e '/^      - keyboard$/d' -e '/^      - partition$/d' settings.conf
if [[ ! -d /usr/lib/calamares/modules/packagechooser ]]; then
    echo "Limited preview: packagechooser unavailable. Using netinstall for software selection." >&2
    sed -i '/^instances:/,/^sequence:/{ /^sequence:/!d; }; /- packagechooser@/d' settings.conf
fi
grep -qx 'backend: dummy' modules/packages.conf
[[ $(sed -n '/^  - exec:/,/^  - show:/p' settings.conf) == $'  - exec:\n      - packages\n  - show:' ]] || exit 1
XDG_CACHE_HOME="$tmp" calamares --debug --config "$PWD"
