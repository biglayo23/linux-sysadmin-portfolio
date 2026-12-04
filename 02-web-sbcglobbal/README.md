# Proyecto 02: Despliegue de Sitio Web en Producción (sbcglobbal.org)

## Arquitectura
- **Servidor:** Dell Latitude E5500 (Debian 12 Headless)
- **Servidor Web:** Apache2 (VirtualHost configurado)
- **Base de Datos:** MariaDB con usuario dedicado de privilegios mínimos
- **CMS:** WordPress
- **Exposición Segura:** Cloudflare Tunnel (`cloudflared`) sin abrir puertos en el router

## Habilidades Linux Demostradas
- Gestión de jerarquía de archivos (`/var/www/`, `/etc/apache2/`).
- Empaquetado y extracción con `tar -xzf`.
- Asignación de propiedad y permisos seguros (`chown -R www-data:www-data`, `chmod 755` / `644`).
- Administración de demonios y verificación de estado con `systemctl`.
