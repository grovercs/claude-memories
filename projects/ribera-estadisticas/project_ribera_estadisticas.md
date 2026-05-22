---
name: Proyecto Ribera Estadísticas
description: Sistema de BI propio para empresa de materiales de construcción, reemplazo de PowerBI/Tableau
type: project
originSessionId: e86c0e86-e226-479b-ad32-f2063673b5aa
---
## Visión
Crear un software de inteligencia de negocio propio, accesible vía web privada, que lea datos del ERP actual (vía Excel/CSV/API) y genere dashboards y alertas comerciales.

## Módulos principales
1. **Panel de dirección** — Vista general: ventas día/mes/año, comparativa año anterior, margen bruto, ticket medio, clientes activos, evolución mensual, ranking familias rentables.
2. **Ventas** — Filtros por fecha, cliente, comercial, familia, marca, almacén, proveedor. Indicadores: ventas totales, unidades, margen, descuentos, productos más vendidos, productos con caída.
3. **Stock** — Stock actual, stock mínimo, productos bajo mínimo, productos sin movimiento, rotación, stock por almacén, días estimados hasta rotura.
4. **Clientes** — Activos, dormidos, bajada de compras, nuevos, compras por cliente, margen por cliente, familias compradas, productos potenciales no comprados.
5. **Proveedores** — Compras por proveedor, productos de cada proveedor, margen por proveedor, plazos de entrega, incidencias, comparativa entre proveedores.
6. **Alertas** — Producto bajo stock, producto con mucho stock y poca venta, margen demasiado bajo, venta por debajo de precio recomendado, producto estrella próximo a agotarse.

## Entrada de datos
- Conexión directa a base de datos del ERP (ideal)
- Archivos CSV o Excel (actual, por exportación manual)
- API del programa de gestión (si existe)
- Lectura de facturas, albaranes, tickets y movimientos de stock

## Seguridad
- Lectura SOLO, no modifica el ERP principal.
- Copia datos propia para análisis.

## Roles y permisos
- **Dirección:** ve todo
- **Administración:** ventas, compras y clientes
- **Comerciales:** solo sus clientes
- **Almacén:** stock y reposición
- **Compras:** proveedores y previsiones

## Primera versión mínima (MVP)
1. Importación de ventas
2. Importación de productos
3. Relación de clientes
4. Dashboard de ventas
5. Ranking de productos
6. Margen por familia
7. Stock bajo mínimo
8. Clientes que han dejado de comprar

## Estado actual (2026-05-02)
- Conexión directa al ERP SQL Server vía Tailscale VPN funcionando.
- Maestros ERP importados a MySQL: familias (207), subfamilias (1.433), vendedores (70), productos (300.306), clientes (16.954), stocks (280.340).
- Ventas detalladas importadas desde CSV: cabeceras y líneas de venta.
- Módulo Comparativa Histórica ERP funcionando (consulta SQL Server bajo demanda 2012-2020).
- Vista Productos/Stock enriquecida con filtros por familia, subfamilia, búsqueda y ordenación.
- **PENDIENTE:** Mejorar rendimiento de consultas masivas. Crear índices adicionales si es necesario.
- **PENDIENTE:** Enriquecer Dashboard con datos de maestros importados.
- **PENDIENTE:** Módulo de Clientes con los 16.954 registros importados.
- **PENDIENTE:** Módulo de Proveedores (aún no se han importado compras ni proveedores).
1. **Análisis** — Cómo se exporta y qué informes necesita dirección ✅
2. **Diseño de base de datos** — Tablas e indicadores ✅
3. **Importador** — Sistema que lee Excel, CSV y SQL Server ✅
4. **Dashboard** — Paneles con filtros ✅ (en progreso)
5. **Alertas** — Avisos automáticos (esqueleto creado)
6. **Inteligencia comercial** — Recomendaciones, previsiones y detección de oportunidades (pendiente)

**Why:** Necesita independencia de software de terceros y una herramienta a medida para su modelo de negocio específico de materiales de construcción.
**How to apply:** Priorizar funcionalidad comercial sobre complejidad técnica. Validar cada fase con datos reales antes de avanzar.
