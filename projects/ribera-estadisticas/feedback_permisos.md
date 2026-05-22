---
name: Permisos de herramientas
description: El usuario otorga permisos implicitos para usar herramientas de desarrollo sin preguntar cada vez.
type: feedback
originSessionId: 015c6844-b1c0-44c9-aa13-c10303ba5d01
---
**Regla:** El usuario ha otorgado permiso explicito para usar `artisan` (y por extension herramientas de desarrollo estandar como composer, npm, etc.) a lo largo de todo el proyecto. No es necesario pedir confirmacion antes de usar estos comandos.

**Why:** El usuario prefiere fluidez en el desarrollo y confia en el uso de herramientas estandar del stack.

**How to apply:**
- Usar `php artisan`, `composer`, `npm` directamente cuando sea necesario.
- Pedir permiso solo para comandos destructivos o que afecten configuraciones criticas (borrar bases de datos, cambiar .env, etc.).
- Aplicar `--force` o `--no-interaction` cuando sea apropiado para evitar prompts interactivos.
