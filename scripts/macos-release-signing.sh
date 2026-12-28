#!/usr/bin/env bash
# Used only by the macOS release runners. The P12 and its password are CI secrets.
set -euo pipefail

# Public fingerprints of the OTools release certificate (config/otools).
identity=71C8B1834490583C9B173EF124BA955D060C811E
certificate_sha256=c87df475854b7f0760f29efa1ebca2cbcf5cb9d8af3531d13299a2ef06c6904b

prepare() {
  : "${OTOOLS_MACOS_SIGNING_P12_BASE64:?Missing release secret OTOOLS_MACOS_SIGNING_P12_BASE64}"
  : "${OTOOLS_MACOS_SIGNING_P12_PASSWORD:?Missing release secret OTOOLS_MACOS_SIGNING_P12_PASSWORD}"
  umask 077
  local state keychain password fingerprint
  state=$(mktemp -d "${RUNNER_TEMP:?}/otools-signing.XXXXXX")
  keychain="$state/signing.keychain-db"
  security list-keychains -d user > "$state/search-list"
  printf 'OTOOLS_MACOS_SIGNING_STATE=%s\n' "$state" >> "${GITHUB_ENV:?}"
  OTOOLS_TEMP_P12="$state/signing.p12"
  trap 'rm -f -- "$OTOOLS_TEMP_P12"' EXIT
  python3 - "$OTOOLS_TEMP_P12" <<'PY'
import base64, os, pathlib, sys
encoded = "".join(os.environ["OTOOLS_MACOS_SIGNING_P12_BASE64"].split())
pathlib.Path(sys.argv[1]).write_bytes(base64.b64decode(encoded, validate=True))
PY
  password=$(python3 -c 'import secrets; print(secrets.token_urlsafe(32))')
  security create-keychain -p "$password" "$keychain"
  security set-keychain-settings -lut 21600 "$keychain"
  security unlock-keychain -p "$password" "$keychain"
  security import "$OTOOLS_TEMP_P12" -k "$keychain" -P "$OTOOLS_MACOS_SIGNING_P12_PASSWORD" -T /usr/bin/codesign
  fingerprint=$(security find-certificate -c 'OTools macOS Code Signing' -p "$keychain" \
    | openssl x509 -outform DER | shasum -a 256 | awk '{print $1}')
  if [[ "$fingerprint" != "$certificate_sha256" ]]; then
    echo 'The macOS release secret does not contain the fixed OTools signing certificate' >&2
    return 1
  fi
  security set-key-partition-list -S apple-tool:,apple:,codesign: -s -k "$password" "$keychain"
  security list-keychains -d user -s "$keychain"
  printf 'APPLE_SIGNING_IDENTITY=%s\n' "$identity" >> "$GITHUB_ENV"
}

verify_identity() {
  codesign --verify --strict --all-architectures \
    "-R=identifier \"$2\" and certificate leaf = H\"$identity\"" "$1"
}

verify() {
  local app=$1 identifier=$2 has_helper=$3
  if [[ ! -d "$app" || ! "$identifier" =~ ^[a-zA-Z0-9.-]+$ || ! "$has_helper" =~ ^(true|false)$ ]]; then
    echo 'Expected a built macOS app, its bundle identifier and whether it ships a computer helper' >&2
    return 1
  fi
  codesign --verify --deep --strict --all-architectures "$app"
  verify_identity "$app" "$identifier"
  local helper="$app/Contents/Helpers/otools-computer-helper.app"
  if [[ "$has_helper" == true || -e "$helper" || -L "$helper" ]]; then
    if [[ ! -d "$helper" || -L "$helper" ]]; then
      echo 'Missing or invalid embedded OTools Computer Helper' >&2
      return 1
    fi
    verify_identity "$helper" net.lingyun.otools.computer-helper
  fi
}

cleanup() {
  local state=${OTOOLS_MACOS_SIGNING_STATE:-}
  [[ -n "$state" ]] || return 0
  if [[ -f "$state/signing.keychain-db" ]]; then
    security delete-keychain "$state/signing.keychain-db"
  fi
  python3 - "$state/search-list" <<'PY'
import pathlib, shlex, subprocess, sys
paths = shlex.split(pathlib.Path(sys.argv[1]).read_text())
subprocess.run(["security", "list-keychains", "-d", "user", "-s", *paths], check=True)
PY
  rm -f -- "$state/signing.p12" "$state/search-list"
  rmdir -- "$state"
}

case ${1:-} in
  prepare) prepare ;;
  verify) shift; verify "$@" ;;
  cleanup) cleanup ;;
  *) echo 'Usage: macos-release-signing.sh prepare | verify APP IDENTIFIER true|false | cleanup' >&2; exit 2 ;;
esac
