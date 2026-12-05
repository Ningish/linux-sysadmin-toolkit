
```bash
#!/usr/bin/env bash
# Audit rapido di sistema, servizi e rete per ambienti GNU/Linux

set -euo pipefail

echo "=========================================="
echo " SYSTEM HEALTH & NETWORK CHECK"
echo " Hostname : $(hostname)"
echo " Date     : $(date '+%Y-%m-%d %H:%M:%S')"
echo "=========================================="

echo -e "\n[1] KERNEL & UPTIME"
uname -srmo
uptime -p

echo -e "\n[2] MEMORIA & DISCO"
free -h | awk 'NR==1 || NR==2 {print}'
df -hT -x tmpfs -x devtmpfs

echo -e "\n[3] SERVIZI SYSTEMD FALLITI"
if command -v systemctl >/dev/null 2>&1; then
    systemctl --failed --no-pager || true
else
    echo "systemd non rilevato"
fi

echo -e "\n[4] INTERFACCE DI RETE & ROUTING"
ip -br addr
ip route show default

echo -e "\n[5] PORTE IN ASCOLTO (TCP/UDP)"
ss -tuln

echo -e "\n[6] ULTIMI ERRORI NEI LOG DI SISTEMA"
if command -v journalctl >/dev/null 2>&1; then
    journalctl -p 3 -n 10 --no-pager || true
fi
