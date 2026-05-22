# Resumen de Traducciones WooCommerce - Martimpeberat

**Fecha:** 2026-04-04

---

## ✅ SOLUCIONES QUE FUNCIONARON

### 1. Activar el tema hijo
El tema hijo `ocstudio-child` NO estaba activo. Los filtros de traducción en `functions.php` no se cargaban.

**Solución:**
```sql
-- En la base de datos
UPDATE wp_options SET option_value = 'ocstudio-child' WHERE option_name = 'stylesheet';
UPDATE wp_options SET option_value = 'Divi' WHERE option_name = 'template';
```

### 2. Eliminar WPML desactivado
WPML estaba desactivado pero dejando datos que causaban conflictos.

**Solución:** Ejecutar script SQL para eliminar:
- Todas las tablas `wp_icl_*`
- Todas las opciones con nombres que contengan `icl_`, `wpml_`, `sitepress`

### 3. Filtro correcto para estados de pedidos
WooCommerce 7.9.0 usa `wc_order_statuses` NO `woocommerce_order_statuses`.

**En `functions.php` del tema hijo:**
```php
// CORRECTO
add_filter('wc_order_statuses', function($statuses) {
    return [
        'wc-pending'    => 'Pendiente de pago',
        'wc-processing' => 'Procesando',
        'wc-on-hold'    => 'En espera',
        'wc-completed'  => 'Completado',
        'wc-cancelled'  => 'Cancelado',
        'wc-refunded'   => 'Reembolsado',
        'wc-failed'     => 'Fallido',
    ];
}, 999);
```

### 4. MU-Plugin para forzar traducciones de WooCommerce
WooCommerce textdomain se carga como `NOOP_Translations` (vacío). El filtro `gettext` intercepta TODAS las strings.

**Archivo:** `wp-content/mu-plugins/woocommerce-translations-fix.php`
```php
<?php
/**
 * Plugin Name: WooCommerce Translations Fix
 * Description: Fuerza traducciones de WooCommerce en español
 * Version: 11.0
 */

// Cache para las traducciones
$GLOBALS['martimpe_woo_translations'] = null;

function martimpe_get_woo_translation($text) {
    static $mo = null;

    if ($mo === null) {
        $mo_file = WP_CONTENT_DIR . '/languages/plugins/woocommerce-es_ES.mo';
        if (file_exists($mo_file)) {
            $mo = new MO();
            $mo->import_from_file($mo_file);
        }
    }

    if ($mo && isset($mo->entries[$text])) {
        return $mo->entries[$text]->translations[0] ?? $text;
    }

    return $text;
}

// Filtro gettext para TODAS las strings de WooCommerce
add_filter('gettext', function($translation, $text, $domain) {
    if ($domain === 'woocommerce') {
        $translated = martimpe_get_woo_translation($text);
        if ($translated !== $text) {
            return $translated;
        }
    }
    return $translation;
}, 10, 3);

// Filtros adicionales para plurales y contexto
add_filter('ngettext', function($translation, $single, $plural, $number, $domain) {
    if ($domain === 'woocommerce') {
        $key = $number === 1 ? $single : $plural;
        $translated = martimpe_get_woo_translation($key);
        if ($translated !== $key) {
            return $translated;
        }
    }
    return $translation;
}, 10, 5);

add_filter('gettext_with_context', function($translation, $text, $context, $domain) {
    if ($domain === 'woocommerce') {
        $translated = martimpe_get_woo_translation($text);
        if ($translated !== $text) {
            return $translated;
        }
    }
    return $translation;
}, 10, 4);

// Forzar locale español
add_filter('locale', function($locale) {
    return 'es_ES';
}, 1);

add_filter('plugin_locale', function($locale, $domain) {
    if ($domain === 'woocommerce') {
        return 'es_ES';
    }
    return $locale;
}, 1, 2);

// Actualizar labels de post statuses
add_action('init', function() {
    global $wp_post_statuses;

    $translations = [
        'wc-pending'    => 'Pendiente de pago',
        'wc-processing' => 'Procesando',
        'wc-on-hold'    => 'En espera',
        'wc-completed'  => 'Completado',
        'wc-cancelled'  => 'Cancelado',
        'wc-refunded'   => 'Reembolsado',
        'wc-failed'     => 'Fallido',
    ];

    foreach ($translations as $status => $label) {
        if (isset($wp_post_statuses[$status])) {
            $wp_post_statuses[$status]->label = $label;
            if (isset($wp_post_statuses[$status]->labels)) {
                $wp_post_statuses[$status]->labels->name = $label;
                $wp_post_statuses[$status]->labels->singular_name = $label;
            }
        }
    }
}, 999);
```

### 5. Filtros gettext en functions.php (ya existían)
El tema hijo ya tenía filtros `gettext` para traducir strings específicos. Estos complementan el MU-plugin.

---

## ❌ SOLUCIONES QUE NO FUNCIONARON

### 1. Usar `load_textdomain()` directamente
```php
// NO FUNCIONÓ
load_textdomain('woocommerce', $mo_file);
```
El textdomain se reseteaba a `NOOP_Translations` después de cargar.

### 2. Usar `WP_Translation_Controller` (WordPress 6.5+)
```php
// NO FUNCIONÓ
$controller = WP_Translation_Controller::get_instance();
$controller->load_file($l10n_file, 'woocommerce', 'es_ES');
```
Las traducciones se cargaban pero `__()` seguía devolviendo inglés.

### 3. Filtro `woocommerce_order_statuses`
```php
// NO FUNCIONÓ - nombre incorrecto
add_filter('woocommerce_order_statuses', ...);
```
El filtro correcto es `wc_order_statuses`.

### 4. Cargar en hooks normales
```php
// NO FUNCIONÓ - WooCommerce resetea después
add_action('init', 'martimpe_load_translations', 999);
add_action('woocommerce_init', 'martimpe_load_translations', 999);
```
WooCommerce cargaba `NOOP_Translations` después.

---

## 📋 CHECKLIST PARA PRODUCCIÓN

### Antes de aplicar cambios:
1. [ ] Hacer backup de la base de datos
2. [ ] Verificar que el tema hijo existe y tiene `functions.php`
3. [ ] Verificar que los archivos de traducción existen:
   - `wp-content/languages/plugins/woocommerce-es_ES.mo`
   - `wp-content/languages/plugins/woocommerce-es_ES.l10n.php`

### Pasos a ejecutar:

1. [ ] **Activar tema hijo** (si no está activo)
   ```sql
   UPDATE wp_options SET option_value = 'nombre-tema-hijo' WHERE option_name = 'stylesheet';
   ```

2. [ ] **Crear MU-plugin** `wp-content/mu-plugins/woocommerce-translations-fix.php`
   - Copiar el código del punto 4 arriba

3. [ ] **Verificar filtro en functions.php** del tema hijo
   - Añadir filtro `wc_order_statuses` si no existe
   - Verificar que los filtros `gettext` están activos

4. [ ] **Limpiar WPML** (si existe y está desactivado)
   - Eliminar tablas `wp_icl_*`
   - Eliminar opciones con `icl_`, `wpml_`, `sitepress`

5. [ ] **Limpiar caché**
   - Vaciar caché de objetos
   - Vaciar caché de plugins (WP Rocket, W3 Total Cache, etc.)

---

## 📁 ARCHIVOS NECESARIOS

### wp-content/mu-plugins/woocommerce-translations-fix.php
Ver código completo arriba en punto 4.

### wp-content/themes/[tema-hijo]/functions.php
Añadir al final:
```php
// Filtro para estados de pedidos
add_filter('wc_order_statuses', function($statuses) {
    return [
        'wc-pending'    => 'Pendiente de pago',
        'wc-processing' => 'Procesando',
        'wc-on-hold'    => 'En espera',
        'wc-completed'  => 'Completado',
        'wc-cancelled'  => 'Cancelado',
        'wc-refunded'   => 'Reembolsado',
        'wc-failed'     => 'Fallido',
    ];
}, 999);

// Actualizar labels de post statuses
add_action('init', function() {
    global $wp_post_statuses;

    $translations = [
        'wc-pending'    => 'Pendiente de pago',
        'wc-processing' => 'Procesando',
        'wc-on-hold'    => 'En espera',
        'wc-completed'  => 'Completado',
        'wc-cancelled'  => 'Cancelado',
        'wc-refunded'   => 'Reembolsado',
        'wc-failed'     => 'Fallido',
    ];

    foreach ($translations as $status => $label) {
        if (isset($wp_post_statuses[$status])) {
            $wp_post_statuses[$status]->label = $label;
            if (isset($wp_post_statuses[$status]->labels)) {
                $wp_post_statuses[$status]->labels->name = $label;
                $wp_post_statuses[$status]->labels->singular_name = $label;
            }
        }
    }
}, 999);
```

---

## ⚠️ PROBLEMAS CONOCIDOS

1. **WordPress 6.5+ usa WP_Translation_Controller** que no popula `$l10n['woocommerce']`. Solución: usar filtro `gettext`.

2. **WooCommerce 7.x usa `_x()` para estados** que no siempre aplica filtros gettext. Solución: filtro `wc_order_statuses`.

3. **Temas Divi 5 con módulos legacy** pueden causar problemas de rendimiento. Mantener Divi 4.x si es posible.

---

## 🔧 DIAGNÓSTICO

Si las traducciones no funcionan, verificar:

```php
// Crear archivo test.php en la raíz de WordPress
<?php
require_once __DIR__ . '/wp-load.php';

// Verificar tema hijo
$theme = wp_get_theme();
echo "Tema: " . $theme->get('Name') . "\n";
echo "Child theme: " . (is_child_theme() ? 'Sí' : 'No') . "\n\n";

// Verificar traducciones
$tests = ['Orders', 'Products', 'Processing'];
foreach ($tests as $text) {
    echo "__('$text'): '" . __($text, 'woocommerce') . "'\n";
}

// Verificar estados
echo "\nEstados de pedidos:\n";
foreach (wc_get_order_statuses() as $key => $label) {
    echo "$key → $label\n";
}
```