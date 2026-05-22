---
name: project-printable-orden
description: May 2026 — Redesigned printable service report (PrintableOrden) and added worker filter to orders list.
metadata: 
  node_type: memory
  type: project
  originSessionId: 726c5618-d0be-47a5-a012-3fcd74e6d765
---

**What changed (2026-05-22):**

1. **PrintableOrden.tsx (`logistica-frontend`)** was rewritten as a professional A4 report:
   - Structured sections: institutional header, service data, work detail, summary + signatures (locked together with `page-break-inside: avoid`), photo annex on new page.
   - Footer uses `position: fixed` with `@page` bottom margin to repeat on every printed page without overlapping content.
   - Logo images (`logo_fernaguez_blk.png`, etc.) were added to `public/` and are used in the report header.
   - `window.print()` is the chosen method; `html2pdf.js` was tried and reverted because it rendered blank pages.
   - Print button tooltip in `OrdenDetalle.tsx` reminds users to disable browser headers/footers.

2. **Worker filter added to orders list** in both web (`Ordenes.tsx`) and mobile (`MobileOrdenes.tsx`):
   - Dropdown menu in the header lists all workers + "All workers".
   - Filtered orders are sorted by status priority (Urgent > In Progress > Pending signature > In review > Pending > Completed > Cancelled > Archived), then by recency within each status.
   - Active filter shows a removable chip below the page title on mobile.

**Production commit:** `master@b359527` deployed via Netlify auto-deploy from GitHub.

**3. Memory sync system set up (2026-05-22):**
- Central repo `grovercs/claude-memories` on GitHub syncs Claude memories between home (Casa Vielha) and office (C:\Proyectos\antigravity\claude-memories).
- `push-memory.ps1` and `pull-memory.ps1` handle the transfer. Designed for PowerShell 5.1 compatibility (no `"` inside `"`).
- Run `pull` before starting work, `push` after finishing.

**4. PENDIENTE: Sistema de Gestión de Especialidades (2026-05-23)**
- Crear tabla `especialidades` en Supabase (migración SQL)
- Crear página `Especialidades.tsx` siguiendo el patrón exacto de `TareasFrecuentes.tsx`
- Actualizar `AltaTrabajadorModal.tsx` y `EditarTrabajadorModal.tsx` para leer especialidades dinámicamente desde Supabase en lugar de las hardcodeadas
- Añadir ruta y enlace de navegación en `App.tsx` y `Layout.tsx`
- Actualizar filtro de especialidades en `Trabajadores.tsx`
- Plan completo guardado en: `C:\Users\Estacion\.claude\plans\quirky-doodling-stallman.md`
