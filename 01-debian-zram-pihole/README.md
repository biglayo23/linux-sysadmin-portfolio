# Proyecto 01: Optimización de Memoria con ZRAM y Servicios de Red en Debian

## Infraestructura Implementada
1. **Servidor de Producción Headless (`Dell Latitude E5550`):**
   - **Hardware:** 4 GB RAM, 120 GB SSD.
   - **Sistema:** Debian 12 (sin entorno gráfico para minimizar consumo de RAM).
   - **Servicios:** DNS Sinkhole (**Pi-hole**), acceso remoto seguro (**Tailscale / SSH**) y alojamiento web.
   - **Objetivo ZRAM:** Ampliar la capacidad efectiva de memoria bajo carga continua y proteger la vida útil del SSD de 120 GB evitando escrituras constantes de swap en disco.

2. **Estación de Trabajo Principal (`Dell Inspiron Series 7000`):**
   - **Hardware:** Intel Core i7, 16 GB RAM, 500 GB SSD interno + 500 GB HDD externo USB.
   - **Sistema:** Debian 13 (entorno de escritorio).
   - **Objetivo ZRAM:** Optimizar la gestión de memoria en multitarea pesada y laboratorios locales sin recurrir a swap tradicional sobre el SSD.

## Configuración Técnica y Verificación
- **Paquete:** `zram-tools` (`/etc/default/zramswap`).
- **Parámetros del Kernel (`sysctl`):** Ajuste de `vm.swappiness` en `/etc/sysctl.conf` para priorizar la compresión en RAM antes de tocar almacenamiento físico.
- **Comandos de Auditoría:**
  ```bash
  free -h
  zramctl
  swapon --show
  systemctl status zramswap
  ```
