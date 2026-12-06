#!/usr/bin/env bash
set -euo pipefail

# Verifica rapida (sola lettura) di servizi systemd e permessi di file/cartelle.
# Uso: ./svc-perm-check.sh [servizio1 servizio2 ...] [percorso1 percorso2 ...]

DEFAULT_SERVICES=("ssh" "sshd" "NetworkManager" "systemd-journald")
DEFAULT_PATHS=("/etc/passwd" "/etc/shadow" "/etc/sudoers" "/etc/ssh/sshd_config")

SERVICES=()
PATHS=()

for arg in "$@"; do
  if [[ "$arg" == /* ]]; then
    PATHS+=("$arg")
  else
    SERVICES+=("$arg")
  fi
done

if [ "${#SERVICES[@]}" -eq 0 ]; then
  SERVICES=("${DEFAULT_SERVICES[@]}")
fi

if [ "${#PATHS[@]}" -eq 0 ]; then
  PATHS=("${DEFAULT_PATHS[@]}")
fi

echo "=== STATO SERVIZI (SYSTEMD) ==="
if command -v systemctl >/dev/null 2>&1; then
  for svc in "${SERVICES[@]}"; do
    active=$(systemctl is-active "$svc" 2>/dev/null || true)
    enabled=$(systemctl is-enabled "$svc" 2>/dev/null || true)
    printf "%-24s active=%-12s enabled=%-12s\n" "$svc" "${active:-unknown}" "${enabled:-unknown}"
  done
else
  echo "systemctl non disponibile su questo sistema."
fi

echo ""
echo "=== PERMESSI E PROPRIETARI ==="
for p in "${PATHS[@]}"; do
  if [ -e "$p" ]; then
    stat -c "%A %U:%G %n" "$p"
  else
    echo "MANCANTE: $p"
  fi
done
