# 03 · Variantes — adaptaciones según el caso del cliente

La plantilla viene con la **variante completa** (todas las secciones, email activo,
foco temático). Estas son las adaptaciones cuando el caso del cliente difiere.

---

## Variante A · Cliente SIN email marketing activo

**Caso:** el cliente todavía no opera email o no envió campañas en el mes.

**Ejemplo:** Dulcey Shoes mayo 2026.

**Cambios en la plantilla:**

1. En la **sección 03** (Resultados por canal), reemplazar la tarjeta de email
   por la variante `muted`. La plantilla ya tiene el bloque comentado — descomentar:

```html
<article class="channel muted">
  <header class="channel-head">
    <span class="name">Email marketing</span>
    <span class="channel-tag">Owned</span>
  </header>
  <div class="channel-metric">
    <span class="amount dim">—</span>
    <span class="unit">Sin campañas registradas en {{MES}}</span>
    <span class="delta">Período anterior: sin actividad</span>
  </div>
  <p class="channel-note">El canal de email permanece inactivo. Está identificado como prioridad operativa para {{MES_SIGUIENTE}} (ver sección 08).</p>
</article>
```

2. En **sección 07** (Hallazgos), incluir como **decisión operativa** la activación
   del canal:

```
Tag: Decisión operativa
Título: Email marketing sin actividad
Texto: Durante {{MES}} no se ejecutaron campañas ni flujos automatizados de email.
En e-commerce de [vertical del cliente], este canal suele representar entre el 20%
y el 30% del revenue. Se planifica activación para {{MES_SIGUIENTE}}.
```

3. En **sección 08** (Prioridades), incluir "Activación de email marketing" como
   una de las prioridades del mes siguiente.

---

## Variante B · Cliente CON contra-entrega

**Caso:** el cliente vende contra-entrega y Shopify registra solo el abono
inicial ($20K típicamente), no el valor real del pedido.

**Ejemplo:** Dulcey Shoes mayo 2026 (29 pedidos contra-entrega ajustados).

**Cambios:**

1. **Reconciliar venta** antes de armar el reporte. Ver `docs/01-DATOS.md` →
   sección "Reconciliación cuando hay contra-entrega".

2. En la **sección 01**, dejar el bloque `atrib-note` con la explicación del
   ajuste. Ejemplo de copy:

```
Label: Nota sobre la corrección
Texto: Shopify reportó $XX.XXM en pedidos del mes. La venta neta real fue
$YY.YYM (+$Z.ZZM de ajuste). La diferencia viene de N pedidos contra-entrega:
en Shopify aparecen registrados con un abono inicial de $20.000 (el costo del
envío que paga el cliente), y el saldo se confirma al momento de la entrega.
Las cifras de este reporte usan el valor real del pedido entregado.
```

3. En **todas las secciones que muestren venta o ticket promedio**, usar la cifra
   reconciliada — no la del PDF crudo.

4. En la nota al pie del reporte (opcional), agregar si el cliente también vende
   por WhatsApp sin trazabilidad:

```html
<div class="wrap" style="padding-block: 12px 48px; font-family: var(--mono); font-size: 11px; letter-spacing: .14em; color: color-mix(in srgb, var(--ink) 45%, transparent); text-align: center;">
  Este reporte solo incluye ventas registradas en Shopify. No incluye ventas por
  WhatsApp, que según la marca representan aproximadamente el X% del total.
</div>
```

---

## Variante C · Mes SIN foco temático

**Caso:** mes "normal", sin temporada/lanzamiento/rediseño que justifique destacar
una métrica única.

**Cambios:**

1. **Borrar la sección 02 completa** (el callout). La numeración sigue siendo
   `01 → 03 → 04 → ...` o se puede renumerar — recomendación: renumerar para
   mantener consistencia (01, 02, 03, etc.).

2. En el **lead del hero**, omitir la frase del foco operativo. Quedaría algo
   como: "Venta neta real del mes: $X.XXM COP con $Y.YYM de inversión publicitaria.
   ROAS real combinado de Z.ZZx. A continuación, el desglose por canal, las
   campañas de pauta, el detalle de Shopify y las prioridades para [mes siguiente]."

---

## Variante D · Mes CON callout (foco temático destacable)

**Caso:** hubo un evento del mes que cuenta una historia clara — Día de la Madre,
Black Friday, rediseño web, lanzamiento de línea, etc.

**Ejemplo Kryolan:** Día de la Madre · +181% venta vs abril.
**Ejemplo Dulcey:** rediseño web · +33% conversión vs abril.

**Cómo elegir la cifra:**
- Que sea **inequívocamente atribuible** al foco (no inflar)
- Que sea **comparable contra el período anterior** (de preferencia mismo mes año pasado, o mes inmediatamente anterior)
- Que use un signo grande (≥+30%, ≥-20%) para que tenga peso visual

**Tono del párrafo:**
- Explicar **por qué** la cifra es lo que es
- Sin verbos persuasivos ("pagó", "movió la aguja", "demostró")
- Sin signos de exclamación

---

## Variante E · Cliente con co-branding (logo del cliente en footer)

**Caso:** quieres incorporar el logo del cliente al reporte para darle más
identidad visual (no obligatorio, pero ayuda en clientes premium).

**Cambios:**

1. Conseguir el logo del cliente (idealmente PNG con fondo transparente).
2. Optimizar: `sips -Z 400 input.png -s format png --out cliente-logo.png`
3. Guardarlo en la carpeta `<slug>-<token>/cliente-logo.png`.
4. Agregar al final del nav o en el footer un `<img src="cliente-logo.png" alt="{{CLIENTE}}" style="height: 28px; opacity: .65;">`

No es una variante muy explorada todavía — usar criterio caso por caso.

---

## Variante F · ROAS Facebook MAYOR al ROAS real (caso atípico)

**Caso:** Facebook reporta más ventas de las que registró Shopify. Esto pasa
cuando hay sobre-atribución (clicks que no terminaron en compra atribuidos
igual) o cuando el cliente devolvió mucho.

**Cambios:**

1. En la `atrib-note` de la sección 04, cambiar el copy. En lugar de hablar
   de "sub-reporta", explicar que la diferencia se debe a sobre-atribución de
   plataforma o devoluciones.

2. En **hallazgos**, incluir esto como un `Punto de atención` — la pauta podría
   no estar generando todo el revenue que la plataforma se adjudica.

---

## Tabla resumen de variantes

| Caso | Sección 02 callout | Canal email | Nota Shopify | Variante |
|---|---|---|---|---|
| Cliente con todo (mes con foco + email + contra-entrega) | ✅ | activo | con corrección | A + B + D |
| Cliente con foco temático, todo limpio | ✅ | activo | sin nota | D |
| Cliente sin email, con contra-entrega | ✅/❌ | muted | con corrección | A + B |
| Cliente sin email, todo limpio | ❌ | muted | sin nota | A + C |
| Mes normal sin foco | ❌ | activo | sin nota | C |
