---
name: beds24-integration-plan
description: "Arquitectura recomendada para integrar Bed24 como motor de reservas en landing-tossa, manteniendo hoteles-tossa como panel interno."
metadata: 
  node_type: memory
  type: project
  originSessionId: 34dff68a-0cde-423f-9f7a-279228906aa8
---

**Plan de integración Bed24 con landing-tossa**

**Contexto:** El usuario tiene tres componentes:
- **landing-tossa** (Astro): web pública de marketing + reservas directas.
- **hoteles-tossa** (React/Supabase): panel interno de operaciones para equipo de recepción.
- **Bed24**: motor de reservas recomendado, gratuito para 1 propiedad.

**Arquitectura recomendada (confirmada por usuario):**
1. Bed24 será el único source of truth para disponibilidad y reservas (web + OTAs).
2. landing-tossa embeberá el widget de Bed24 para sustituir el formulario actual de reservas.
3. hoteles-tossa se mantiene como herramienta interna: incidencias, tareas de limpieza, partes diarios, caja.
4. Opcionalmente, hoteles-tossa puede leer reservas de Bed24 vía API (integración de conveniencia, no bidireccional).

**Páginas de confirmación ya creadas:**
- /gracias-reserva/ (es), /ca/gracies-reserva/ (ca), /en/thank-you-booking/ (en), /fr/merci-reservation/ (fr)
- /error-reserva/ (es), /ca/error-reserva/ (ca), /en/booking-error/ (en), /fr/erreur-reservation/ (fr)

**Por hacer cuando Bed24 esté configurado:**
- Reemplazar formulario actual de reservas en landing-tossa por widget/embed de Bed24.
- Configurar URLs de redirección post-reserva en panel de Bed24.
- Añadir redirecciones trailingSlash en netlify.toml para las nuevas páginas.

**Why:** El usuario prefiere terminar la configuración de Bed24 primero antes de implementar la integración en la web.
**How to apply:** No tocar landing-tossa hasta que el usuario diga "vamos con Bed24". Cuando lo diga, empezar por el widget embed y las redirecciones en netlify.toml.
