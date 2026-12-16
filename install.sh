#!/usr/bin/env bash
set -euo pipefail

LANG_CODE="fa"
VERSION="latest"
REPO="dariche-vpn/pg-subscription-template"
DEST_DIR="/var/lib/pasarguard/templates/subscription"
DEST_FILE="${DEST_DIR}/index.html"
ENV_FILE="/opt/pasarguard/.env"

usage() {
  cat <<'EOF'
Usage: install.sh [--lang en|fa|zh|ru] [--version latest|<branch-or-tag>]

Examples:
  install.sh
  install.sh --lang en
  install.sh --lang fa --version v2.0.0
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --lang)
      [[ $# -ge 2 ]] || { echo "Error: --lang needs a value (en|fa|zh|ru)." >&2; exit 1; }
      LANG_CODE="$2"
      shift 2
      ;;
    --version)
      [[ $# -ge 2 ]] || { echo "Error: --version needs a value (latest|<branch-or-tag>)." >&2; exit 1; }
      VERSION="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: unknown argument: $1" >&2
      usage
      exit 1
      ;;
  esac
done

case "$LANG_CODE" in
  en|fa|zh|ru) ;;
  *)
    echo "Error: invalid language '$LANG_CODE'. Use one of: en, fa, zh, ru." >&2
    exit 1
    ;;
esac

[[ -n "$VERSION" ]] || { echo "Error: version cannot be empty." >&2; exit 1; }

if [[ "$VERSION" == "latest" ]]; then
  VERSION="main"
fi

for command_name in curl install; do
  command -v "$command_name" >/dev/null 2>&1 || {
    echo "Error: '$command_name' is required." >&2
    exit 1
  }
done

TMP_FILE="$(mktemp)"
cleanup() {
  rm -f "$TMP_FILE"
}
trap cleanup EXIT

SOURCE_URL="https://raw.githubusercontent.com/${REPO}/${VERSION}/dist/${LANG_CODE}.html"

echo "Downloading prebuilt Dariche template (${LANG_CODE}, ${VERSION})..."
if ! curl --retry 3 --retry-delay 2 -fsSL "$SOURCE_URL" -o "$TMP_FILE"; then
  echo "Error: prebuilt file not found at $SOURCE_URL" >&2
  echo "Make sure GitHub Actions has completed successfully for this branch or tag." >&2
  exit 1
fi

if ! grep -qi '<html' "$TMP_FILE"; then
  echo "Error: downloaded file does not look like an HTML page." >&2
  exit 1
fi

mkdir -p "$DEST_DIR"
install -m 0644 "$TMP_FILE" "$DEST_FILE"

mkdir -p "$(dirname "$ENV_FILE")"
touch "$ENV_FILE"

if grep -q '^CUSTOM_TEMPLATES_DIRECTORY=' "$ENV_FILE"; then
  sed -i 's|^CUSTOM_TEMPLATES_DIRECTORY=.*|CUSTOM_TEMPLATES_DIRECTORY="/var/lib/pasarguard/templates/"|' "$ENV_FILE"
else
  echo 'CUSTOM_TEMPLATES_DIRECTORY="/var/lib/pasarguard/templates/"' >> "$ENV_FILE"
fi

if grep -q '^SUBSCRIPTION_PAGE_TEMPLATE=' "$ENV_FILE"; then
  sed -i 's|^SUBSCRIPTION_PAGE_TEMPLATE=.*|SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"|' "$ENV_FILE"
else
  echo 'SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"' >> "$ENV_FILE"
fi

if command -v pasarguard >/dev/null 2>&1; then
  pasarguard restart
  echo "Installed prebuilt Dariche template (${LANG_CODE}, ${VERSION}) and restarted PasarGuard."
else
  echo "Installed prebuilt Dariche template (${LANG_CODE}, ${VERSION}) at ${DEST_FILE}."
  echo "pasarguard command not found; restart the service manually."
fi
