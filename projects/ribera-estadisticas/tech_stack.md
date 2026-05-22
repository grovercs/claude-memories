---
name: Stack técnico y decisiones
description: Decisiones de arquitectura y tecnología para Ribera Estadísticas
type: project
originSessionId: e86c0e86-e226-479b-ad32-f2063673b5aa
---
## Stack definitivo
- **Backend:** Laravel 13.7.0 + PHP 8.4.20
- **Base de datos:** MySQL 8.0.18 (local) + SQL Server (ERP remoto via pdo_sqlsrv)
- **Frontend:** Blade + Tailwind CSS
- **Gráficos:** Chart.js
- **Importaciones:** CSV/Excel (maatwebsite/excel) + SQL Server directo
- **VPN:** Tailscale para acceso remoto al ERP
- **Servidor:** WAMP local (desarrollo)

## Decisiones tomadas
- **Blade** en lugar de Vue para el MVP (más rápido, menos complejidad)
- **Conexión directa + importación:** SQL Server para histórico bajo demanda; MySQL para maestros offline
- **Motor de dashboards propio** en lugar de rjp2525 (más control, menos dependencias)
- **Laravel Breeze** para autenticación base

## Tablas implementadas (migraciones)
- erp_families, erp_subfamilies, erp_sellers, erp_clients, erp_products, erp_warehouses, erp_stocks
- erp_sales, erp_sale_lines, erp_invoices, erp_stock_movements

## Conexión ERP
- Host: 192.168.200.105 (acceso via Tailscale)
- Base de datos: INTEGRAL
- Driver: Microsoft ODBC Driver 17 + pdo_sqlsrv
- Configuración externa: storage/app/erp-connection.json
