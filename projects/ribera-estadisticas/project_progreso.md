---
name: Progreso y seguimiento del proyecto
description: Estado actual de implementacion, hitos completados y pendientes de Ribera Estadisticas
type: project
originSessionId: 015c6844-b1c0-44c9-aa13-c10303ba5d01
---
## Estado actual (2026-05-10)

**Infraestructura lista:**
- Repositorio Git conectado a GitHub (https://github.com/grovercs/ribera-estadisticas)
- Laravel 13.7.0 + PHP 8.4.20 + MySQL 8.0.18 (WAMP)
- Conexión ERP SQL Server via pdo_sqlsrv (host 192.168.200.105, DB INTEGRAL) ✓ Drivers instalados en Apache
- Tailscale VPN configurado para acceso remoto

**Hitos completados:**
1. **Conexión ERP** — Acceso directo a SQL Server con credenciales validadas
2. **Importación de maestros** — 600k+ registros en MySQL:
   - Familias: 207 | Subfamilias: 1.433 | Vendedores: 70
   - Productos: 300.306 | Clientes: 16.954 | Stocks: 280.340
3. **Importación transaccional** — Ventas detalladas desde CSV (cabeceras + líneas)
4. **Dashboard optimizado** — KPIs desde SQL Server en tiempo real (cache 5 min), evolución mensual, Top Clientes, Top Productos
5. **Sistema de Alertas** — 4 tipos implementados: stock bajo, clientes dormidos, baja rotación, caída de ventas
6. **Módulo Familias/Subfamilias** — Listado con métricas, totales, gráfico Top 10, drill-down a detalle de familia con paginación de productos
7. **Comparación Avanzada (Power BI style)** — 
   - Filtros jerárquicos: Año, Familia, Subfamilia
   - KPIs financieros: Ventas, Δ Ventas, Δ Ticket, Δ Clientes, Concentración Top 10
   - Tabla detallada de productos: facturación, crecimiento %, ticket medio, operaciones
   - Gráficos interactivos: evolución mensual, ranking familias, comparativa productos
   - Datos en tiempo real desde SQL Server (hist_ventas_cabecera, hist_ventas_linea)
8. **Limpieza de datos** — Comando `app:clean-erp-codes` para quitar espacios en códigos
9. **Autonomía de trabajo** — Script CLAUDE.md creado para saltar permisos automáticamente
10. **Cuadro de Mando por Tiendas (Store Dashboard)** — Rediseño para coincidir con dashboard .NET:
    - Ventas por periodo: Hoy, Ayer, Quincena, Anteriores, Año Actual, Año Anterior
    - Facturas de Venta (usando tipo_venta IN (2,4,5) como el .NET)
    - Impagados y Pendientes de cobro
    - Márgenes Comerciales (venta, coste, margen %, usando TODOS los tipo_venta)
    - Albaranes de Compra (tipo_compra = 2)
    - Facturas de Compras y Gastos (tipo_compra = 1)
    - Pagos Pendientes por vencimiento
    - Filtro configurable para "Anteriores": 1, 2, 3, 5, 10 años o todo el histórico
    - Conversión de stdClass a array para evitar errores de serialización en caché

**Métricas financieras implementadas:**
- Crecimiento interanual (%) en Ventas, Ticket medio, Clientes
- Concentración Top 10 (% ventas en productos principales)
- Ticket medio por producto (ventas / operaciones)
- Ranking dinámico por familias y productos
- Márgenes comerciales por tienda (venta, coste, margen €, margen %)

**Pendientes:**
- Verificar coincidencia exacta de números con dashboard .NET (Anteriores muestra 697K tickets en Vielha, .NET muestra 971K)
- Importar maestro de proveedores y compras (erp_suppliers existe pero falta explotar)
- Añadir exportación a Excel/CSV en comparativas
- Guardar vistas favoritas de comparativas

**Decisiones clave tomadas:**
1. Usar `.env.local` para secretos y nunca versionarlo.
2. Proceder con autonomía dentro de una tarea asignada; detenerse al final y preguntar "¿Con qué seguimos?"
3. Si me atasco, consultar al usuario antes de insistir o aplicar workarounds.
4. Usar PHP 8.4.20 de WAMP para todas las operaciones de Composer/Artisan.
5. Los códigos ERP vienen con espacios: aplicar TRIM en todos los importadores.
6. Maestros en MySQL local; transaccional en SQL Server en tiempo real.
7. Drivers SQL Server (pdo_sqlsrv, sqlsrv) instalados en Apache para producción.
8. Para caché: convertir stdClass a array, Carbon a string (Y-m-d H:i:s)
9. tipo_venta (2,4,5) para Ventas y Facturas de Venta; SIN filtro para Márgenes; tipo_compra (1) para Facturas Compra, (2) para Albaranes
