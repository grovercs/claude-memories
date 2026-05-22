---
name: Uso directo de Artisan
description: El usuario prefiere que use artisan directamente sin pedir permiso previo.
type: feedback
originSessionId: 015c6844-b1c0-44c9-aa13-c10303ba5d01
---
**Regla:** Usar `php artisan` directamente cuando sea necesario, sin pedir confirmación al usuario previamente.

**Why:** El usuario se frustra cuando le pido permiso para cada comando artisan, incluso después de haberlo autorizado antes. Prefiere que actúe directamente.

**How to apply:** Siempre que necesite ejecutar migraciones, generar código, seeders, o cualquier otro comando artisan, ejecutarlo directamente sin preguntar. Solo pedir confirmación para operaciones destructivas o de alto riesgo (borrar datos, resetear base de datos, etc.).
