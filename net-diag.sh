#!/usr/bin/env bash
# Diagnostica di rete, DNS, routing e connettività da terminale (GNU/Linux)

set -euo pipefail

TARGET="${1:-1.1.1.1}"
DOMAIN="${2:-example.com}"

echo "=========================================="
echo " NETWORK & DNS DIAGNOSTICS"
echo " Hostname : $(hostname)"
echo " Target   : $TARGET | Domain: $DOMAIN"
echo " Date     : $(date '+%Y-%m-%d %H:%M:%S')"
echo "=========================================="

echo -e "\n[1] INTERFACCE DI RETE & STATO LINK"
ip -br link
echo ""
ip -br addr

echo -e "\n[2] TABELLA DI ROUTING"
ip route show

echo -e "\n[3] CONFIGURAZIONE DNS (/etc/resolv.conf & systemd-resolved)"
grep -v '^#' /etc/resolv.conf | grep -v '^$' || true
if command -v resolvectl >/dev/null 2>&1; then
    resolvectl status --no-pager 2>/dev/null | head -n 15 || true
fi

echo -e "\n[4] TEST CONNETTIVITÀ ICMP ($TARGET)"
ping -c 4 -W 2 "$TARGET" || echo "Ping verso $TARGET non riuscito"

echo -e "\n[5] RISOLUZIONE DNS ($DOMAIN)"
if command -v dig >/dev/null 2>&1; then
    dig +short "$DOMAIN" A "$DOMAIN" AAAA
elif command -v getent >/dev/null 2>&1; then
    getent hosts "$DOMAIN"
else
    nslookup "$DOMAIN" || true
fi

echo -e "\n[6] SOCKET ATTIVI & CONNESSIONI STABILITE"
ss -tun state established
