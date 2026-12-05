# Portafolio de Administración de Sistemas Linux

Coleccion de implementaciones reales en produccion, optimizacion de servidores y scripts de automatizacion desarrollados sobre **Debian GNU/Linux**.

## Estructura del Repositorio

| Proyecto | Enfoque Tecnico | Tecnologias Clave |
| :--- | :--- | :--- |
| **[01-debian-zram-pihole](./01-debian-zram-pihole)** | Optimizacion de memoria virtual (**ZRAM**) en servidor Debian 12 (Dell Latitude E5500) y estacion Debian 13 (Dell Inspiron 7000), mas despliegue de DNS con **Pi-hole**. | systemd, zram-tools, Pi-hole, DNS |
| **[02-web-sbcglobbal](./02-web-sbcglobbal)** | Despliegue en produccion de `sbcglobbal.org` sobre stack **LAMP**, expuesto sin abrir puertos publicos mediante **Cloudflare Tunnel**. | Apache2, MariaDB, PHP/WordPress, cloudflared |
| **[03-log-analyzer-cli](./03-log-analyzer-cli)** | Auditoria de logs HTTP en CLI (`analizar_logs.sh`) para detectar intentos de fuerza bruta (`401`) y aislar IPs sospechosas. | Bash, grep, cut, sort, uniq |
| **[04-user-provisioning-bash](./04-user-provisioning-bash)** | Aprovisionamiento automatizado de usuarios y grupos (`crear_usuarios.sh`) con validacion de privilegios `root` (`$EUID`) y prevencion de duplicados. | Bash, useradd, groupadd |
| **[05-blog-sbcglobbal](./05-blog-sbcglobbal)** | Arquitectura multi-sitio y blog tecnico (`blog.sbcglobbal.org`) aislado por VirtualHosts, MariaDB y Reverse Proxy Zero Trust. | Apache2>

## Competencias Tecnicas Demostradas

* **Administracion de Sistemas:** Gestion de servicios con `systemd`, ajuste de memoria (`ZRAM`, `swappiness`) y mantenimiento en Debian 12/13.
* **Redes y Seguridad:** Resolucion DNS local y filtrado con Pi-hole, exposicion segura de servicios web con Cloudflare Tunnel y auditoria de logs.
* **Automatizacion y Scripting:** Desarrollo de herramientas CLI en Bash con validacion de permisos y control de duplicados.

## Certificaciones y Formacion

* **LPI Linux Essentials (010-160)** — Candidato a certificacion oficial (Examen programado: diciembre 2026)
* **Certificacion LPI Linux Essentials: Temario oficial completo** — Udemy / LPI Training Partner Platinum (18.5 hrs, nov. 2026)
* **LPIC-1 (Linux Administrator)** — Proximo objetivo en ruta de aprendizaje

## Contacto

* **GitHub:** [@biglayo23](https://github.com/biglayo23)
