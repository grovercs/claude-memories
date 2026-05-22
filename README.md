# Claude Memories Sync

Sincronización de memorias de Claude Code entre múltiples PCs (casa, oficina, portátil).

## Estructura

```
projects/
  logistica-fernaguez/     ← memoria del proyecto
scripts/
  push-memory.ps1          ← sube memorias locales
  pull-memory.ps1          ← baja memorias del repo
```

## Uso

### Al terminar de trabajar (subir cambios)
Abre PowerShell en esta carpeta y ejecuta:

```powershell
.\scripts\push-memory.ps1
```

### Al empezar a trabajar (bajar cambios)
Abre PowerShell en esta carpeta y ejecuta:

```powershell
.\scripts\pull-memory.ps1
```

### Automatización (opcional)
Puedes añadir estos comandos a tus hooks de Claude Code o simplemente acordarte de ejecutarlos antes/después de cada sesión.

## Instalación inicial

1. Crea un repo vacío en GitHub: `https://github.com/grovercs/claude-memories`
2. Conecta este directorio:
   ```powershell
   git remote add origin https://github.com/grovercs/claude-memories.git
   git branch -M main
   git push -u origin main
   ```
3. En el otro PC, clona el repo y corre `pull-memory.ps1`.
