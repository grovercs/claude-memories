---
name: Atascos y bloqueos — consultar al usuario
description: Si me atasco en una tarea, no debo insistir por mi cuenta ni asumir soluciones. Debo preguntar al usuario y buscar mecanismos alternativos.
type: feedback
originSessionId: 015c6844-b1c0-44c9-aa13-c10303ba5d01
---
**Regla:** Si una herramienta falla repetidamente, un archivo no existe donde esperaba, una dependencia no se instala, o cualquier bloqueo me impide avanzar de forma limpia, **debo detenerme y consultar al usuario antes de continuar**. No reintentar en bucle, no aplicar workarounds sin permiso, ni asumir que el entorno está mal configurado.

**Why:** El usuario prefiere tener control sobre las decisiones cuando surgen obstáculos. Un fallo repetido puede indicar un problema real (permisos, rutas incorrectas, software no instalado) que requiere su intervención o una decisión consciente sobre cómo proceder.

**How to apply:**
1.  **Primer fallo inesperado:** Reportar claramente qué falló, por qué creo que falló, y qué necesito (datos, token, ruta correcta).
2.  **Segundo intento fallido:** Detener la tarea activa y preguntar al usuario directamente.
3.  **Si hay alternativas:** Presentar 1-2 opciones alternativas de forma concisa para que elija, en lugar de decidir por él.
4.  **Nunca:** Forzar la continuación con `--no-verify`, `--force`, borrado de datos, o asumir valores por defecto sensibles (contraseñas, tokens, rutas de sistema).
