# Linux Sysadmin Toolkit

Raccolta essenziale di script Bash e note operative per la diagnostica di sistema, il controllo dei servizi e la verifica della rete su ambienti **GNU/Linux** (Arch Linux, Debian, Red Hat).

## Contenuti

- `sys-health-check.sh`: audit rapido dello stato del sistema, risorse, servizi falliti (`systemd`), porte in ascolto e log recenti.
- `net-diag.sh`: verifica interfacce di rete, tabella di routing, risoluzione DNS e test di raggiungibilità.

## Utilizzo rapido

```bash
chmod +x sys-health-check.sh net-diag.sh
./sys-health-check.sh
./net-diag.sh 1.1.1.1 example.com
