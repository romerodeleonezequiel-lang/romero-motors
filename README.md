# Romero Motors — Sitio web (proyecto final)

Tienda de autos nuevos y usados en República Dominicana.
Autor: **Carlos Romero**.

## Archivos

| Archivo | Qué es |
|---|---|
| `index.html` | Inicio: hero, 3 ventajas y tabla accesible de horarios |
| `about.html` | Nosotros: presentación de Carlos Romero, misión y visión |
| `catalog.html` | Catálogo dinámico (carga `datos.xml` + `catalogo.xsl` con JavaScript) |
| `contact.html` | Formulario con validación HTML5 + JavaScript |
| `css/styles.css` | Hoja externa: variables CSS, Flexbox, Grid, responsive y transiciones |
| `datos.xml` | 8 autos (4 nuevos, 4 usados) |
| `datos.dtd` | DTD para validar el XML |
| `catalogo.xsd` | XSD para validar el XML |
| `xslt-polyfill.min.js` | Librería de terceros que ejecuta XSLT en el navegador (licencia en `LICENSE-xslt-polyfill.txt`) |
| `catalogo.xsl` | XSLT que transforma el XML en las tarjetas del catálogo |

## Catálogo (XML + XSLT)

- Los datos viven solo en `datos.xml`. Para cambiar un precio, un año o agregar un auto, edita ese archivo.
- `catalog.html` usa `XSLTProcessor` en el navegador para transformar el XML con `catalogo.xsl` y mostrar las tarjetas. Funciona en GitHub Pages y con un servidor local.
- Chrome retiró el soporte nativo de XSLT en 2026, por eso `catalog.html` usa `xslt-polyfill.min.js`. La transformación sigue definida en `catalogo.xsl`.
- `datos.xml` conserva `<?xml-stylesheet?>`, pero abrirlo directamente solo muestra el catálogo en navegadores que todavía soportan XSLT.
- Verificado: XML bien formado, válido contra DTD y XSD, y la transformación genera las 8 tarjetas con sus precios en USD.

## Publicar en GitHub Pages (pasos)

1. En GitHub, crea un repositorio, por ejemplo `romero-motors`.
2. Sube **todos** los archivos de esta carpeta a la rama principal (`main`), manteniendo la estructura: `css/styles.css` dentro de `css/`, y `datos.xml`, `catalogo.xsl`, etc. en la raíz.
3. Ve a **Settings → Pages**.
4. En **Build and deployment → Source**, elige **Deploy from a branch**.
5. Elige la rama `main` y la carpeta `/ (root)`. Guarda.
6. Espera 1-2 minutos. Tu enlace será: `https://TU-USUARIO.github.io/romero-motors/`
7. Verifica las 4 páginas: Inicio, Nosotros, Catálogo y Contacto, y que el catálogo muestre los 8 autos.

## Probar en local

```bash
cd romero-motors
python3 -m http.server 8000
```

Abre `http://localhost:8000` (no abras los archivos con doble clic, porque el catálogo usa `fetch` y necesita un servidor).
