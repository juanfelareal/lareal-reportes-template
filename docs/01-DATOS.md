# 01 · Datos — qué pedir al cliente y dónde va cada cifra

## Insumos requeridos

### Obligatorios
1. **PDF del reporte Orbit** del cliente para el mes que se va a reportar
   (descargado de `orbit.larealmarketing.com`). Contiene todas las métricas
   de pauta digital, email y Shopify ya consolidadas.

### Opcionales (para reconciliar / enriquecer)
2. **Excel/CSV de pedidos del mes** exportado desde Shopify
   - Solo necesario si el cliente vende contra-entrega (el PDF reporta el abono
     inicial, no el valor real del pedido — hay que recalcular).
3. **Sitio web del cliente** para co-branding (si quieres incorporar logo del cliente).

---

## Mapa de extracción: PDF Orbit → plantilla

El PDF de Orbit tiene 4 secciones. Esta tabla mapea cada cifra del PDF a la variable
correspondiente en `plantilla/reporte.html`.

### Sección Orbit 01 / Métricas combinadas

| Cifra en PDF | Variable plantilla | Sección plantilla |
|---|---|---|
| Venta total confirmada | `{{VENTA_TOTAL}}` | Hero · KPIs 01 |
| Δ vs período ant. (venta) | `{{VENTA_DELTA}}` | KPIs 01 |
| Inversión total | (calcular) → ver abajo | varios |
| ROAS real | `{{ROAS_REAL}}` | KPIs 01 |
| Δ vs período ant. (ROAS) | `{{ROAS_DELTA}}` | KPIs 01 |
| Costo por pedido | `{{COSTO_PEDIDO}}` | KPIs 01 |
| Δ vs período ant. (costo/pedido) | `{{COSTO_PEDIDO_DELTA}}` | KPIs 01 |
| % Inversión | (no va directo, sirve para análisis) | Hallazgos 07 |
| Margen después de ads | `{{MARGEN}}` | KPIs 01 |
| Δ vs período ant. (margen) | `{{MARGEN_DELTA}}` | KPIs 01 |

### Sección Orbit 02 / Email marketing

Si el cliente **tiene email activo**:

| Cifra en PDF | Variable plantilla | Sección plantilla |
|---|---|---|
| Nº de campañas (header) | `{{EMAIL_CAMPANIAS}}` | Canal email |
| Correos enviados | `{{EMAIL_ENVIOS}}` | Canal email |
| Tasa de apertura | `{{EMAIL_APERTURA}}` | Canal email |
| Tasa de clics | `{{EMAIL_CLICS}}` | Canal email |
| Ventas atribuidas | `{{EMAIL_VENTAS}}` | Canal email |
| Pedidos atribuidos | `{{EMAIL_PEDIDOS}}` | Canal email |
| Pedidos clientes nuevos / recurrentes | usar en `{{EMAIL_NOTA}}` | Canal email |

Si el cliente **NO tiene email activo**: ver `docs/03-VARIANTES.md`.

### Sección Orbit 03 / Facebook Ads

| Cifra en PDF | Variable plantilla | Sección plantilla |
|---|---|---|
| Inversión (Pauta total) | `{{INVERSION_PAUTA}}` | Canal pauta |
| Impresiones | (informativo, suele no ir) | — |
| Clics | (informativo, suele no ir) | — |
| CTR | `{{FB_CTR}}` | Canal pauta |
| Conversiones | `{{FB_CONVERSIONES}}` | Canal pauta |
| Costo por compra | `{{FB_COSTO_COMPRA}}` | Canal pauta |
| ROAS Facebook | `{{ROAS_FB}}` | Canal pauta |

Y por cada campaña del **detalle por campaña** del PDF:

| Cifra | Variable | Notas |
|---|---|---|
| Nombre | `{{CAMP_N_NOMBRE}}` | tal cual aparece |
| Objetivo (Ventas, Tráfico, Interacción) | `{{CAMP_N_OBJETIVO}}` | |
| % del spend (del PDF) | `{{CAMP_N_PCT_SPEND}}` | aparece debajo del nombre en el PDF |
| Estado (Activa / Pausada) | usar `<span class="badge active/paused">` | |
| Inversión | `{{CAMP_N_INVERSION}}` | |
| Conversiones | `{{CAMP_N_CONV}}` | |
| Revenue (atribuido FB) | `{{CAMP_N_REVENUE}}` | |
| ROAS | `{{CAMP_N_ROAS}}` | clase `.good` (>2x), `.bad` (1-2x), `.zero` (0) |

Ordenar las filas por inversión descendente.

### Sección Orbit 04 / Shopify

| Cifra en PDF | Variable plantilla | Sección plantilla |
|---|---|---|
| Pedidos | `{{PEDIDOS}}` | Hero (pill) · KPIs 05 |
| Δ vs período ant. (pedidos) | `{{PEDIDOS_DELTA}}` | KPIs 05 |
| Ticket promedio | `{{TICKET}}` | KPIs 05 |
| Δ vs período ant. (ticket) | `{{TICKET_DELTA}}` | KPIs 05 |
| Clientes | `{{CLIENTES}}` | KPIs 05 |
| Δ vs período ant. (clientes) | `{{CLIENTES_DELTA}}` | KPIs 05 |
| Descuentos | `{{DESCUENTOS}}` | KPIs 05 |
| Descuentos / Venta neta (calculado) | `{{DESCUENTOS_PCT}}` | KPIs 05 |

Y por cada producto del **Top 5 productos más vendidos** del PDF:

| Cifra | Variable | Notas |
|---|---|---|
| Producto | `{{PROD_N_NOMBRE}}` | en title case, no UPPERCASE |
| Unidades | `{{PROD_N_UNIDADES}}` | |
| Ingresos | `{{PROD_N_REVENUE}}` | |
| Pedidos | `{{PROD_N_PEDIDOS}}` | |
| % vs líder | `--p` en `.rank-bar-fill` | revenue / líder |
| % vs revenue total | `{{PROD_N_PCT}}` | revenue / venta total mes |

---

## Cálculos derivados (no vienen en el PDF, hay que sacarlos)

### Para el hero (3 pills)
Elegir 3 cifras emblemáticas del mes. Patrón usado:
- Pill 1: `$XX.XM venta confirmada` (la venta total)
- Pill 2: `XXX pedidos`
- Pill 3: `ROAS real X.XXx`

### Para el callout del FOCO del mes (sección 02, opcional)
Si hubo un foco temático (Día de la Madre, rediseño web, lanzamiento), elegir
la métrica más representativa del impacto. Ejemplos:
- Día de la Madre (Kryolan): `+181%` venta vs mes anterior
- Rediseño web (Dulcey): `+33%` tasa de conversión

### Para los hallazgos (sección 07)
4 cards, en este orden recomendado:
1. **Hallazgo positivo principal** — la cifra/decisión que mejor funcionó
2. **Hallazgo de concentración** — qué campañas/productos concentran el volumen
3. **Punto de atención** — spend sin retorno medible, riesgo de atribución, etc.
4. **Decisión operativa** — algo que cambia para el próximo mes (activar canal, pausar, etc.)

Ver `docs/04-TONO.md` para el lenguaje.

---

## Reconciliación cuando hay contra-entrega

Cuando el cliente vende **contra-entrega** (cliente paga ~$20K de envío al
hacer la orden, el resto al recibir el producto), Shopify registra solo los
$20K en la orden y el resto queda fuera del reporte.

Para reconciliar:
1. Pedir al cliente el Excel/CSV de pedidos del mes.
2. Filtrar los pedidos con valor exactamente $20.000 (o el valor que use el cliente para envío contra-entrega).
3. Reemplazar ese valor por el **valor real del producto entregado** (consultar al cliente o ver la app de la transportadora).
4. Recalcular venta neta, ticket promedio, margen y ROAS real.
5. Agregar la nota explicativa al final de la sección 01 (la plantilla la tiene como `atrib-note`).

Ejemplo del caso Dulcey:
- Shopify reportó: $19.14M
- Venta real (tras corregir 29 pedidos contra-entrega): $24.88M
- Ajuste: +$5.74M
