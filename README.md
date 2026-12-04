# Portafolio de Administración de Sistemas Linux (Nivel Linux Essentials)

Colección de implementaciones reales, optimización de servidores y scripts de automatización desarrollados sobre Debian Linux.

## Estructura del Repositorio

1. **[01-debian-zram-pihole](./01-debian-zram-pihole):** Optimización de memoria virtual con **ZRAM** en servidor Debian 12 (`Dell Latitude E5500`) y estación de trabajo Debian 13 (`Dell Inspiron 7000`), más despliegue de servidor DNS **Pi-hole**.
2. **[02-web-sbcglobbal](./02-web-sbcglobbal):** Despliegue real de `sbcglobbal.org` sobre stack LAMP (Apache, MariaDB, PHP/WordPress) expuesto de forma segura mediante Cloudflare Tunnel.
3. **[03-log-analyzer-cli](./03-log-analyzer-cli):** Script en Bash (`analizar_logs.sh`) para auditar registros de acceso HTTP, detectar ataques de fuerza bruta (`401`) y extraer IPs sospechosas mediante `grep`, `cut`, `sort` y `uniq`.
4. **[04-user-provisioning-bash](./04-user-provisioning-bash):** Script en Bash (`crear_usuarios.sh`) para aprovisionamiento masivo de usuarios y grupos (`useradd`, `groupadd`), con validación de permisos `root` (`$EUID`) y prevención de duplicados.
