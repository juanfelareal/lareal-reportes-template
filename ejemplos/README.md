# Ejemplos

## 1. Plantilla cruda (después de scaffold)

En `00-plantilla-scaffolded/` está el resultado de correr el script de scaffold
con datos de un cliente "Marca Demo". El HTML tiene la identidad básica
reemplazada (`{{CLIENTE}}`, `{{MES_ANIO}}`, `{{PERIODO_*}}`, `{{FECHA_EMISION}}`),
pero los campos analíticos siguen como `{{}}`.

Sirve para ver visualmente cómo queda la estructura antes de llenarla con los
datos del cliente.

Para verla en local:

```bash
python3 -m http.server 8771 --directory ejemplos/00-plantilla-scaffolded
# abrir http://localhost:8771/mayo-2026.html
```

## 2. Reportes reales en producción

Estos son ejemplos "gold" reales que ya están publicados para clientes. Los
links son válidos y se pueden estudiar como referencia de un reporte completo:

### Kryolan Colombia · Mayo 2026
- URL: https://juanfelareal.github.io/reportes-kryolan/kryolan-f2ddf2b2/mayo-2026.html
- Repo: https://github.com/juanfelareal/reportes-kryolan
- **Variantes aplicadas:** D (mes con foco temático: Día de la Madre)
- **Variantes NO aplicadas:** A (email activo), B (sin contra-entrega)

### Dulcey Shoes · Mayo 2026
- URL: https://juanfelareal.github.io/reportes-dulcey/dulcey-dffbc2c4/mayo-2026.html
- Repo: https://github.com/juanfelareal/reportes-dulcey
- **Variantes aplicadas:** A (sin email activo), B (con contra-entrega — ajuste de $5.74M), D (mes con foco: rediseño web → +33% conversión)

Ver `docs/03-VARIANTES.md` para entender qué cambia en cada variante.

---

**Nota:** los reportes reales tienen URL no adivinable por diseño. Los links de
arriba son los oficiales — no compartirlos fuera del contexto del kit.
