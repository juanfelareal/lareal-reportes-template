# 02 · Secciones — qué contiene cada bloque del reporte

El reporte tiene **8 secciones numeradas + hero + footer**. Esta es la
descripción de cada una y cuándo se usa.

---

## Hero (sin numerar)

**Función:** dar la lectura del mes en una mirada.

**Componentes:**
- Etiqueta superior con período (ej. `1 may 2026 — 31 may 2026`)
- Título fijo: `Resumen ejecutivo del período.`
- Lead: 2 frases que comuniquen (a) la venta y ROAS, (b) el contexto operativo
  del mes (foco temático, hito, etc.)
- 3 pills con métricas emblemáticas (venta, pedidos, ROAS típicamente)

**Ejemplo Kryolan:**
> Venta total confirmada del mes: $29.08M COP con $8.29M de inversión publicitaria.
> ROAS real combinado de 3.51x. El período tuvo como foco operativo la promoción
> del Día de la Madre, ejecutada de forma coordinada en pauta digital y email
> marketing durante todo el mes.

---

## 01 / Métricas combinadas

**Función:** los 4 KPIs que mandan en cualquier reporte de e-commerce.

**Componentes:**
- 4 KPIs en strip horizontal: Venta confirmada · ROAS real · Margen post-ads · Costo/pedido
- Cada KPI con su delta vs mes anterior
- **Opcional:** `atrib-note` con contexto del mes (foco temático, ajustes de cifras)

**Cuándo usar la nota de contexto:**
- Cuando hubo un foco temático del mes (Día de la Madre, etc.)
- Cuando hubo un ajuste de cifras (contra-entrega, devoluciones grandes, etc.)
- Cuando es el primer reporte y conviene aclarar metodología

Si no aplica, borrar el bloque `<aside class="atrib-note">`.

---

## 02 / Foco del mes (callout) — OPCIONAL

**Función:** destacar la métrica más representativa del enfoque operativo del mes.

**Cuándo usarla:**
- Cuando hubo un foco temático claro (Día de la Madre, Black Friday, lanzamiento, rediseño web, etc.)
- Cuando hay UNA cifra dramática que cuenta la historia del mes

**Cuándo NO usarla:**
- Mes "normal" sin enfoque destacable → borrar la sección entera

**Componentes:**
- Section-head con tag dinámico (ej. `Foco del mes`, `Rediseño web`, etc.)
- Callout con cifra grande a la derecha (ej. `+181%`, `+33%`) y narrativa a la izquierda

**Ejemplo Kryolan:**
> La venta del mes se multiplicó por 2.8 respecto a abril. → cifra: +181%

**Ejemplo Dulcey:**
> La tasa de conversión total aumentó 33% respecto a abril. → cifra: +33%

---

## 03 / Resultados por canal

**Función:** lectura paralela de los dos canales de adquisición que opera LA REAL.

**Componentes:**
- 2 tarjetas lado a lado: Email marketing + Pauta digital (Facebook Ads)
- Cada tarjeta: nombre, tag (Owned/Paid), métrica principal, 3 stats secundarias, nota explicativa

**Variantes:**
- **Cliente con email activo:** usar la variante normal (Kryolan)
- **Cliente sin email activo:** usar la variante `.muted` con amount `dim` y mensaje
  "Sin campañas registradas en {{MES}}" (Dulcey)

Ver `docs/03-VARIANTES.md`.

---

## 04 / Detalle por campaña

**Función:** transparencia total sobre cómo se gastó la pauta digital.

**Componentes:**
- Tabla con una fila por campaña activa o ejecutada en el mes
- Columnas: Campaña (nombre + objetivo + % del spend) · Estado · Inversión · Conv. · Revenue · ROAS
- Filas ordenadas por **inversión descendente**
- ROAS con clase según rango: `.good` (verde, ≥2x), `.bad` (rojo, 1-2x), `.zero` (gris, 0)
- Estados: `<span class="badge active">Activa</span>` o `<span class="badge paused">Pausada</span>`
- Al final: `atrib-note` explicando por qué el ROAS combinado puede diferir del ROAS Facebook

---

## 05 / Detalle Shopify

**Función:** lo que pasó dentro de la tienda (no atribuido a canales).

**Componentes:**
- 4 KPIs en strip: Pedidos · Ticket promedio · Clientes · Descuentos
- Cada uno con su delta vs mes anterior

**Si el cliente tiene contra-entrega:** usar el ticket recalculado (sobre la venta
real, no sobre la reportada por Shopify). Ver `docs/03-VARIANTES.md`.

---

## 06 / Top 5 productos

**Función:** mostrar qué productos están moviendo el revenue.

**Componentes:**
- Ranking numerado del 01 al 05
- Cada fila: rank · nombre · unidades · pedidos · revenue · barra de % vs líder · % del mes

**Notas de formato:**
- Nombre del producto en title case (no UPPERCASE como viene a veces en Shopify)
- La barra `--p:` es el % relativo al líder (el #1 siempre va a 100%)
- El `rank-pct` es el % sobre el revenue total del mes

---

## 07 / Análisis (Hallazgos)

**Función:** la lectura interpretativa del mes — qué decir y qué no decir.

**Componentes:**
- 4 cards en grilla 2x2
- Cada card: tag (`Hallazgo` / `Punto de atención` / `Decisión operativa`) + título + párrafo

**Reglas:**
- Tono reportorial, factual, sin lenguaje persuasivo. Ver `docs/04-TONO.md`.
- Estructura recomendada:
  1. Hallazgo positivo principal (lo que mejor funcionó)
  2. Hallazgo de concentración (qué campañas/productos mueven el volumen)
  3. Punto de atención (spend sin retorno, riesgos, dependencias)
  4. Decisión operativa (canal a activar, campaña a pausar, etc.)

---

## 08 / Prioridades próximo mes

**Función:** comprometer un plan de trabajo medible.

**Componentes:**
- 3-4 prioridades en formato `step`
- Cada step: número, timing (semana 1, semanas 1-4, continuo), título, párrafo con métrica de seguimiento

**Reglas:**
- Cada prioridad debe tener una **métrica de seguimiento** explícita
  (ej. "sostener ROAS por encima de 3x con un incremento de spend cercano al 30%")
- Tono reportorial. Decir "Reasignación de pauta sin retorno", no "Pausar las que no rinden".
- Si solo hay 3 prioridades, borrar el cuarto `<div class="step">`.

---

## Footer

**Función:** cierre confidencial.

**Contenido:**
- Logo LA REAL
- Email de contacto: `hola@lareal.co`
- Fecha de emisión
- Etiqueta: `Confidencial · <Cliente> (<Razón social>)`
