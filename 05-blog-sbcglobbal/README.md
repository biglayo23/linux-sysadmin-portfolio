# 05 - Despliegue Multi-Sitio y Blog Técnico (`blog.sbcglobbal.org`)

Implementación en producción de una plataforma de servicios técnicos y blog profesional sobre **Debian 12**, coexistiendo de forma aislada junto a la aplicación principal (`sbcglobbal.org`) en el mismo servidor headless mediante **Apache2 VirtualHosts**, bases de datos separadas en **MariaDB** y enrutamiento seguro con **Cloudflare Tunnel**.

## Problema Resuelto
* Necesidad de separar un portal de servicios y documentación técnica (`blog.sbcglobbal.org`) de un entorno de comercio electrónico (`sbcglobbal.org`) sin contratar servidores adicionales ni exponer puertos públicos en el router.
* Prevención de redirecciones mixtas HTTP/HTTPS detrás de un proxy inverso Zero Trust y protección del acceso administrativo contra ataques de fuerza bruta.

## Arquitectura e Implementación Técnica

1. **Enrutamiento Zero Trust (Cloudflare Tunnel):**
   * Creación de ruta adicional en el demonio `cloudflared` apuntando el subdominio `blog.sbcglobbal.org` hacia `http://localhost:80` sin abrir puertos entrantes en el firewall.
2. **Aislamiento en Apache2 (`VirtualHost`):**
   * Directorio independiente en `/var/www/blog.sbcglobbal.org` bajo propietario `www-data` con permisos estrictos (`755` para directorios y `644` para archivos).
   * Configuración dedicada en `/etc/apache2/sites-available/blog.sbcglobbal.org.conf` con `AllowOverride All` y módulo `rewrite` activo para URLs limpias.
3. **Aislamiento de Datos en MariaDB:**
   * Base de datos (`wp_blog_db`) y usuario dedicado (`wp_blog_user`) con privilegios restringidos exclusivamente a su esquema y prefijo de tablas personalizado (`wpb_`).
4. **Hardening de WordPress detrás de Reverse Proxy:**
   * Detección de encabezado `HTTP_X_FORWARDED_PROTO` y definición explícita de `WP_HOME` y `WP_SITEURL` en `wp-config.php`.
   * Mitigación de ataques de fuerza bruta mediante *Limit Login Attempts Reloaded*.

## Comandos de Verificación

```bash
sudo apache2ctl -S
systemctl is-active apache2 mariadb cloudflared
```

## Sitio en Producción
* **URL en vivo:** [https://blog.sbcglobbal.org](https://blog.sbcglobbal.org)
