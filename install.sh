#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NONINTERACTIVE=0
[[ "${1:-}" == "--yes" || "${1:-}" == "-y" ]] && { NONINTERACTIVE=1; shift; }

REMOTE_HOSTS="${1:-}"
if [[ -z "$REMOTE_HOSTS" && "$NONINTERACTIVE" -eq 0 && -t 0 ]]; then
    read -rp "Optional remote SSH hosts to sync keys to (e.g. user@server, or leave blank): " REMOTE_HOSTS
fi

mkdir -p "${HOME}/.local/bin" "${HOME}/.config"
install -m 0755 "$DIR/bin/ai-keys" "${HOME}/.local/bin/ai-keys"
touch "${HOME}/api.keys" "${HOME}/.env.keys"
chmod 600 "${HOME}/api.keys" "${HOME}/.env.keys"
printf 'REMOTE_HOSTS="%s"\n' "$REMOTE_HOSTS" > "${HOME}/.config/ai-keyvault.conf"

for rc in "${HOME}/.bashrc" "${HOME}/.zshrc"; do
    if [[ -f "$rc" ]] && ! grep -q '\.env\.keys' "$rc"; then
        printf '\n[ -f "$HOME/.env.keys" ] && source "$HOME/.env.keys"\n' >> "$rc"
    fi
done

echo "Installed ai-keys! Run 'ai-keys edit interactive' or 'ai-keys add <key>' to start."
