#!/usr/bin/env bash
#
# scaffold-reporte.sh
#
# Crea la carpeta inicial para un reporte mensual LA REAL:
#   - genera un token aleatorio de 8 chars (URL no adivinable)
#   - copia la plantilla HTML + assets
#   - reemplaza variables {{}} de identidad básica
#
# Uso:
#   bash scaffold-reporte.sh <slug> "<CLIENTE>" "<MES_ANIO>" [CLIENTE_LEGAL]
#
# Ejemplo:
#   bash scaffold-reporte.sh kryolan "Kryolan Colombia" "Mayo 2026" "OC Studio Ruben S.A.S."
#
# Resultado: ./build/<slug>-<token>/<mes-anio-slug>.html
#
# Después de correr: editar el HTML siguiendo docs/01-DATOS.md y publicar
# siguiendo docs/05-PUBLICAR.md.
#

set -euo pipefail

# ---------- Argumentos ----------
if [ $# -lt 3 ]; then
  cat <<EOF >&2
Uso: bash scaffold-reporte.sh <slug> "<CLIENTE>" "<MES_ANIO>" [CLIENTE_LEGAL]

  slug          - identificador corto del cliente (ej. "kryolan", "dulcey")
  CLIENTE       - nombre display (ej. "Kryolan Colombia")
  MES_ANIO      - mes y año del reporte (ej. "Mayo 2026")
  CLIENTE_LEGAL - opcional: razón social (ej. "OC Studio Ruben S.A.S.")

EOF
  exit 1
fi

SLUG="$1"
CLIENTE="$2"
MES_ANIO="$3"
CLIENTE_LEGAL="${4:-}"

# ---------- Rutas ----------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
PLANTILLA_HTML="$REPO_ROOT/plantilla/reporte.html"
PLANTILLA_ASSETS="$REPO_ROOT/plantilla/assets"
BUILD_DIR="$REPO_ROOT/build"

if [ ! -f "$PLANTILLA_HTML" ]; then
  echo "ERROR: no encuentro plantilla en $PLANTILLA_HTML" >&2
  exit 1
fi

# ---------- Token + nombre de archivo ----------
TOKEN="$(openssl rand -hex 4)"
FOLDER="$BUILD_DIR/${SLUG}-${TOKEN}"

# Convertir "Mayo 2026" → "mayo-2026" para el nombre de archivo
MES_ANIO_SLUG="$(echo "$MES_ANIO" \
  | tr '[:upper:]' '[:lower:]' \
  | tr ' ' '-' \
  | sed 's/á/a/g; s/é/e/g; s/í/i/g; s/ó/o/g; s/ú/u/g; s/ñ/n/g')"

INDEX_HTML="$FOLDER/${MES_ANIO_SLUG}.html"

# ---------- Crear carpetas y copiar plantilla ----------
mkdir -p "$FOLDER/assets"
cp "$PLANTILLA_ASSETS"/* "$FOLDER/assets/"
cp "$PLANTILLA_HTML" "$INDEX_HTML"

# ---------- Inferir período y fecha emisión ----------
# (heurística simple: si MES_ANIO es "Mayo 2026" → 1 may 2026 a 31 may 2026)
case "$(echo "$MES_ANIO" | awk '{print tolower($1)}')" in
  enero)      MES_NUM=01; MES_ABREV="ene"; ULT_DIA=31 ;;
  febrero)    MES_NUM=02; MES_ABREV="feb"; ULT_DIA=28 ;;
  marzo)      MES_NUM=03; MES_ABREV="mar"; ULT_DIA=31 ;;
  abril)      MES_NUM=04; MES_ABREV="abr"; ULT_DIA=30 ;;
  mayo)       MES_NUM=05; MES_ABREV="may"; ULT_DIA=31 ;;
  junio)      MES_NUM=06; MES_ABREV="jun"; ULT_DIA=30 ;;
  julio)      MES_NUM=07; MES_ABREV="jul"; ULT_DIA=31 ;;
  agosto)     MES_NUM=08; MES_ABREV="ago"; ULT_DIA=31 ;;
  septiembre) MES_NUM=09; MES_ABREV="sep"; ULT_DIA=30 ;;
  octubre)    MES_NUM=10; MES_ABREV="oct"; ULT_DIA=31 ;;
  noviembre)  MES_NUM=11; MES_ABREV="nov"; ULT_DIA=30 ;;
  diciembre)  MES_NUM=12; MES_ABREV="dic"; ULT_DIA=31 ;;
  *)          MES_NUM=""; MES_ABREV=""; ULT_DIA="" ;;
esac

ANIO="$(echo "$MES_ANIO" | awk '{print $2}')"

if [ -n "$MES_ABREV" ]; then
  PERIODO_INICIO="1 ${MES_ABREV} ${ANIO}"
  PERIODO_FIN="${ULT_DIA} ${MES_ABREV} ${ANIO}"
else
  PERIODO_INICIO="(definir)"
  PERIODO_FIN="(definir)"
fi

# Fecha de emisión = 1 del mes siguiente
FECHA_EMISION="1 de $(date -v+1m +%B 2>/dev/null || echo "(definir)") ${ANIO}"

# ---------- Reemplazos sed ----------
# macOS usa sed -i ''   |   Linux usaría sed -i
SED_INPLACE=(-i '')

sed "${SED_INPLACE[@]}" "s|{{CLIENTE}}|${CLIENTE}|g" "$INDEX_HTML"
sed "${SED_INPLACE[@]}" "s|{{MES_ANIO}}|${MES_ANIO}|g" "$INDEX_HTML"
sed "${SED_INPLACE[@]}" "s|{{PERIODO_INICIO}}|${PERIODO_INICIO}|g" "$INDEX_HTML"
sed "${SED_INPLACE[@]}" "s|{{PERIODO_FIN}}|${PERIODO_FIN}|g" "$INDEX_HTML"
sed "${SED_INPLACE[@]}" "s|{{FECHA_EMISION}}|${FECHA_EMISION}|g" "$INDEX_HTML"

# Cliente legal entre paréntesis (vacío si no se pasó)
if [ -n "$CLIENTE_LEGAL" ]; then
  sed "${SED_INPLACE[@]}" "s|{{CLIENTE_LEGAL_PARENTESIS}}|(${CLIENTE_LEGAL})|g" "$INDEX_HTML"
else
  sed "${SED_INPLACE[@]}" "s|{{CLIENTE_LEGAL_PARENTESIS}}||g" "$INDEX_HTML"
fi

# ---------- Reporte ----------
echo ""
echo "✓ Reporte armado con éxito"
echo ""
echo "  CLIENTE:  $CLIENTE"
echo "  MES:      $MES_ANIO"
echo "  TOKEN:    $TOKEN"
echo "  FOLDER:   $FOLDER"
echo "  INDEX:    $INDEX_HTML"
echo ""
echo "Próximos pasos:"
echo "  1. Editar el HTML — ver docs/01-DATOS.md y docs/02-SECCIONES.md"
echo "  2. Verificar que no queden variables sin llenar:"
echo "     grep -c '{{' \"$INDEX_HTML\"   # debe dar 0"
echo "  3. Publicar — ver docs/05-PUBLICAR.md"
echo ""
