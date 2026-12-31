#!/bin/sh
# CineView Picons Manager | habeb-s (c) 2026
set -eu
BASE='https://raw.githubusercontent.com/habeb-s/CineView-Picons-Manager/main'
RELEASE='https://github.com/habeb-s/CineView-Picons-Manager/releases/download'
PACKAGE='enigma2-plugin-extensions-cineviewpiconsmanager'
CHECK=0
case "${1:-}" in '') ;; --check) CHECK=1;; *) echo 'Usage: installer.sh [--check]' >&2; exit 2;; esac
[ "$#" -le 1 ] || exit 2
if [ -t 1 ] && [ "${TERM:-dumb}" != dumb ] && [ -z "${NO_COLOR:-}" ]; then
 C="$(printf '\033[36m')"; G="$(printf '\033[32m')"; B="$(printf '\033[34m')"; R="$(printf '\033[31m')"; N="$(printf '\033[0m')"
else C= G= B= R= N=; fi
say(){ printf '%s%s%s\n' "$1" "$2" "$N"; }
fail(){ say "$R" "ERROR: $*" >&2; exit 1; }
ok(){ say "$G" "[OK] $*"; }
step(){ say "$B" "$*"; }
say "$C" '=================================================='
say "$C" '       CINEVIEW PICONS MANAGER | SMART INSTALLER'
say "$C" '                habeb-s (c) 2026'
say "$C" '=================================================='
for x in wget python3 openssl sha256sum mktemp awk wc; do command -v "$x" >/dev/null 2>&1 || fail "Missing utility: $x"; done
python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3,6) else 1)' || fail 'Python 3.6 or later required.'
if [ "$CHECK" = 0 ]; then
 [ "$(id -u)" = 0 ] || fail 'Root privileges required.'
 [ -d /etc/enigma2 ] || fail 'Enigma2 receiver not detected.'
 command -v opkg >/dev/null 2>&1 || fail 'opkg package manager not found.'
 printf 'Receiver: %s | Architecture: %s\n' "$(cat /proc/stb/info/model 2>/dev/null || uname -m)" "$(uname -m)"
fi
umask 077
WORK=$(mktemp -d /tmp/cineview-picons.XXXXXX) || fail 'Cannot create temporary folder.'
LOCK=/tmp/cineview-picons.install.lock
HELD=0
cleanup(){ code=$?; trap - EXIT HUP INT TERM; rm -rf "$WORK"; if [ "$HELD" = 1 ]; then rmdir "$LOCK" 2>/dev/null || :; fi; exit "$code"; }
trap cleanup EXIT
trap 'exit 1' HUP INT TERM
if [ "$CHECK" = 0 ]; then
 mkdir "$LOCK" 2>/dev/null || fail 'Another installation is running.'
 HELD=1
fi
step '[1/4] Checking the current official release'
wget -qO "$WORK/version.json" "$BASE/version.json" || fail 'Could not download release manifest.'
wget -qO "$WORK/version.json.sig" "$BASE/version.json.sig" || fail 'Could not download release signature.'
cat > "$WORK/release-public.pem" <<'CINEVIEW_PUBLIC_KEY'
-----BEGIN PUBLIC KEY-----
MIIBojANBgkqhkiG9w0BAQEFAAOCAY8AMIIBigKCAYEAzKY92GuoKOQUyKzaAQtZ
0hAaGIfVYGFoZ+lwgShTHUsEsGtvVFtZAKuXL7QY6/nvadLBTa7QKBvhH1n2R3ED
iDM1K/8k0IuNg3JWrIhhQLKpL/6XCTGyNLEqNaPKpnYsCGCG9K/vawPdruPTcDDZ
hhDUdHth6jAq3XZ3lBl37NZSGHM0vk80ip7/tbn1O8Bqk9i4q3EE55HKGYkHc95P
40ATLlDMFzlnCPTGtGC58/f3ibtqCgYB3/SziGJYElHkjR5/tFEw3AxFwG6lIO/j
STdGuAzNyss6ag8fdc1lvGUHdd5NHcTAxYthvP5xuYQDw7QsJmK/ruIzNzerdQ3o
Wo4JVySHR0w4DNuYoDueQmHhLaz7kJVPpVEe/su85QSRZ5VZaLw/8vBM6QV4/DmV
3AfooSEfERldb380ePAA3dUN5JLHkjYMHgu5Mghm/WOFK2noVWA3ff4oNs/Lgf/V
nta0awvycALIs5My7oMPgMrPir9r+u7nxhpLlRTtkq4/AgMBAAE=
-----END PUBLIC KEY-----
CINEVIEW_PUBLIC_KEY
openssl dgst -sha256 -verify "$WORK/release-public.pem" -signature "$WORK/version.json.sig" "$WORK/version.json" >/dev/null || fail 'Release signature is invalid.'
python3 - "$WORK/version.json" > "$WORK/fields" <<'PYTHON' || fail 'Invalid release manifest.'
import json,re,sys
with open(sys.argv[1]) as f:m=json.load(f)
assert m['schema']==1 and m['package']=='enigma2-plugin-extensions-cineviewpiconsmanager'
v=m['version']; n=m['filename']; h=m['sha256']; size=m['bytes']
assert isinstance(v,str) and re.fullmatch(r'[0-9]+\.[0-9]+\.[0-9]+',v)
assert n=='CineView_Picons_Manager_'+v+'_all.ipk'
assert isinstance(h,str) and re.fullmatch(r'[0-9a-f]{64}',h)
assert type(size) is int and 0<size<=10485760
print(v,n,h,size)
PYTHON
IFS=' ' read -r VERSION NAME HASH BYTES < "$WORK/fields" || fail 'Manifest could not be read.'
ok "Official version: $VERSION (signature verified)"
installed_version(){ opkg status "$PACKAGE" 2>/dev/null | awk '/^Version: /{v=$2} /^Status: /{if($NF=="installed")installed=1} END{if(installed)print v}'; }
if [ "$CHECK" = 0 ]; then
 INSTALLED=$(installed_version)
 if [ "$INSTALLED" = "$VERSION" ]; then ok "Version $VERSION is already installed."; exit 0; fi
 if [ -n "$INSTALLED" ] && opkg compare-versions "$INSTALLED" gt "$VERSION" >/dev/null 2>&1; then ok "Newer version $INSTALLED is already installed; no downgrade performed."; exit 0; fi
 if [ -n "$INSTALLED" ]; then printf 'Installed: %s | Available: %s\n' "$INSTALLED" "$VERSION"; else printf 'New installation: %s\n' "$VERSION"; fi
fi
step '[2/4] Downloading the verified plugin package'
wget -qO "$WORK/$NAME" "$RELEASE/v$VERSION/$NAME" || fail 'Plugin download failed.'
step '[3/4] Verifying plugin integrity'
[ "$(wc -c < "$WORK/$NAME" | awk '{print $1}')" = "$BYTES" ] || fail 'Plugin size mismatch.'
printf '%s  %s\n' "$HASH" "$WORK/$NAME" | sha256sum -c - >/dev/null || fail 'Plugin checksum mismatch.'
ok "SHA-256 verified ($BYTES bytes)"
if [ "$CHECK" = 1 ]; then ok 'CHECK COMPLETE — no receiver files changed.'; exit 0; fi
step '[4/4] Installing CineView Picons Manager'
opkg install "$WORK/$NAME" || fail 'opkg reported an error. Review the package manager output.'
[ "$(installed_version)" = "$VERSION" ] || fail 'Installed package version could not be confirmed.'
ok "INSTALLATION SUCCESSFUL — version $VERSION"
say "$C" 'Restart the Enigma2 GUI, then open CineView Picons Manager.'
say "$C" 'Existing picons and channel lists have not been replaced by this installer.'
say "$C" 'Thank you for using CineView Picons Manager.'
