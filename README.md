# LA REAL · Reportes mensuales — Template

Sistema reutilizable para generar **reportes mensuales de marketing** para clientes de
LA REAL. Cada reporte es una landing HTML estática, con diseño editorial premium (papel/
tinta + Inter Tight + acento verde), publicada en GitHub Pages bajo una URL no
adivinable.

Es el sistema usado para producir, por ejemplo, los reportes de **Dulcey Shoes** y
**Kryolan Colombia**.

---

## Estructura del repo

```
lareal-reportes-template/
├── README.md                 ← estás aquí
├── plantilla/
│   ├── reporte.html          ← HTML con variables {{}} y placeholders
│   └── assets/
│       ├── lr-brand.css      ← brand system completo (papel/tinta/verde)
│       └── iso.png           ← isotipo LA REAL
├── docs/
│   ├── 01-DATOS.md           ← qué insumos pedir al cliente, qué extraer y dónde va cada cosa
│   ├── 02-SECCIONES.md       ← qué contiene cada una de las 8 secciones del reporte
│   ├── 03-VARIANTES.md       ← variantes (con/sin email, con/sin foco temático, con/sin contra-entrega)
│   ├── 04-TONO.md            ← reglas de tono reportorial, frases prohibidas y preferidas
│   └── 05-PUBLICAR.md        ← cómo publicar en GitHub Pages con URL no adivinable
├── ejemplos/
│   └── demo-mayo-2026/       ← ejemplo navegable con datos de muestra
└── scripts/
    └── scaffold-reporte.sh   ← script para crear carpeta de cliente con plantilla copiada
```

---

## Flujo para hacer un reporte nuevo (5 pasos)

### 1. Recibir insumos del cliente
- PDF del reporte de Orbit (`orbit.larealmarketing.com`)
- Excel/CSV de pedidos del mes desde Shopify (opcional, para reconciliar)
- Sitio web del cliente (opcional, para co-branding)

Ver `docs/01-DATOS.md` para el detalle de qué métricas extraer.

### 2. Hacer scaffold del reporte

```bash
bash scripts/scaffold-reporte.sh <slug> "<CLIENTE>" "<MES_ANIO>"
# Ejemplo:
bash scripts/scaffold-reporte.sh kryolan "Kryolan Colombia" "Mayo 2026"
```

Esto:
- Crea una carpeta `<slug>-<token>/` con un token aleatorio (URL no adivinable)
- Copia plantilla + assets
- Reemplaza `{{CLIENTE}}`, `{{MES_ANIO}}`, `{{PERIODO_INICIO}}`, `{{PERIODO_FIN}}` y `{{FECHA_EMISION}}` con los valores correctos

### 3. Llenar el reporte
Editar el HTML resultante con los datos del cliente. Ver:
- `docs/02-SECCIONES.md` — qué va en cada sección
- `docs/03-VARIANTES.md` — qué hacer si no hay email, hay contra-entrega, etc.
- `docs/04-TONO.md` — cómo redactar análisis y prioridades sin lenguaje persuasivo

### 4. Verificar en local
Levantar un server local (Python, `npx serve`, etc.) y revisar:
- Que no queden `{{}}` sin reemplazar: `grep -c '{{' <slug>-<token>/<mes>.html` debe dar 0
- Que se ve bien en móvil
- Que las cifras suman/cuadran entre secciones (venta total vs suma de campañas, etc.)

### 5. Publicar
Ver `docs/05-PUBLICAR.md`. Resumen:

```bash
gh repo create reportes-<slug> --public --source=. --push
gh api repos/juanfelareal/reportes-<slug>/pages -X POST \
  -f build_type=legacy -f 'source[branch]=main' -f 'source[path]=/'
```

URL final del cliente:
`https://juanfelareal.github.io/reportes-<slug>/<slug>-<token>/<mes-anio>.html`

---

## Diseño en una línea

**Papel cremoso (#ECE5D6) + tinta (#0A192B) + acento verde LA REAL (#44BF47) ·
Inter Tight para display y body · Space Mono para labels · estilo editorial,
factual, sin lenguaje persuasivo.**

Detalles completos en `plantilla/assets/lr-brand.css` y `docs/04-TONO.md`.

---

## Lecciones aprendidas (lo que NO hacer)

- **No usar tono "vendehumo"**: nada de "movimos la aguja", "ganaron y perdieron",
  "el rediseño pagó". Tono reportorial, no editorial.
- **No omitir contra-entrega**: si el cliente vende contra-entrega, Shopify reporta
  solo el abono inicial (~$20K) y no el valor real del pedido. Hay que reconciliar
  con el Excel/CSV de pedidos. Ver `docs/03-VARIANTES.md`.
- **No publicar con URL adivinable**: cada reporte vive bajo `<slug>-<token>/` con
  token de 8 chars aleatorios. Sin el enlace exacto no se llega.
- **No olvidar `noindex`**: ya está en la plantilla, dejarlo.
- **No subir el ejemplo con datos reales**: el `ejemplos/` de este repo usa una
  marca demo. Los reportes reales viven en repos separados por cliente.
