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
