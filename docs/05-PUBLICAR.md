# 05 · Publicar — cómo subir el reporte a GitHub Pages

## Modelo de publicación

Cada cliente tiene **su propio repo de GitHub** (`reportes-<slug>`) con la siguiente
estructura:

```
reportes-<cliente>/
├── index.html                              ← página neutra (noindex), no expone clientes
└── <slug>-<token>/                         ← carpeta no adivinable
    ├── mayo-2026.html                      ← reporte del mes
    ├── junio-2026.html                     ← próximo mes
    └── assets/
        ├── lr-brand.css
        └── iso.png
```

**¿Por qué un repo por cliente?**
- Aísla la información: si un cliente quisiera ser el dueño de su repo, se transfiere.
- Configuración independiente de Pages, dominios, etc.
- El nombre del repo NO expone qué clientes hay en el sistema (cada uno es independiente).

**¿Por qué carpeta con token?**
- Seguridad por enlace no adivinable. Sin el token de 8 chars (`f2ddf2b2`), no
  hay forma de llegar al reporte aunque se sepa el nombre del repo.
- Permite reutilizar el mismo token todos los meses: el cliente memoriza/guarda
  una sola URL base y solo cambia el nombre del archivo.

---

## Crear un reporte nuevo desde cero (cliente nuevo)

```bash
# 1. Hacer scaffold con el script (genera token automático)
bash scripts/scaffold-reporte.sh kryolan "Kryolan Colombia" "Mayo 2026"

# El script imprime al final algo como:
#   FOLDER:  /Users/realjuanfe/Desktop/lareal-reportes-template/build/kryolan-f2ddf2b2
#   INDEX:   .../kryolan-f2ddf2b2/mayo-2026.html
#   TOKEN:   f2ddf2b2

# 2. Editar el HTML siguiendo docs/02-SECCIONES.md y docs/01-DATOS.md.

# 3. Verificar que no quedan variables {{}} sin reemplazar
grep -c '{{' <ruta-al-html>   # debe dar 0

# 4. Mover la carpeta a su ubicación final (fuera del template)
mv build/kryolan-f2ddf2b2 ~/Desktop/reportes-kryolan/
cp index.html ~/Desktop/reportes-kryolan/index.html   # del template

# 5. Inicializar git, crear repo y enable Pages
cd ~/Desktop/reportes-kryolan
git init -b main
git add .
git commit -m "Reporte mayo 2026 <Cliente>"
gh repo create reportes-kryolan --public --source=. --push \
  --description "Reportes de marketing LA REAL para Kryolan Colombia"
gh api repos/juanfelareal/reportes-kryolan/pages -X POST \
  -f build_type=legacy -f 'source[branch]=main' -f 'source[path]=/'

# 6. Esperar el build y verificar:
until curl -sf -o /dev/null "https://juanfelareal.github.io/reportes-kryolan/kryolan-<token>/mayo-2026.html"; do sleep 8; done
echo "LIVE"
```

URL final del cliente:
```
https://juanfelareal.github.io/reportes-kryolan/kryolan-<token>/mayo-2026.html
```

---

## Agregar reporte de un mes nuevo (cliente existente)

```bash
# 1. Ir al repo existente del cliente
cd ~/Desktop/reportes-kryolan

# 2. Copiar la plantilla al folder del cliente (que ya tiene su token)
cp /Users/realjuanfe/Desktop/lareal-reportes-template/plantilla/reporte.html \
   kryolan-f2ddf2b2/junio-2026.html

# 3. Editar el HTML

# 4. Commit y push
git add .
git -c user.email="juanfelipeleonleon@gmail.com" -c user.name="juanfelareal" \
  commit -m "Reporte junio 2026 Kryolan Colombia"
git push
```

El cliente accede a la misma URL base, solo cambia el archivo del mes:
```
https://juanfelareal.github.io/reportes-kryolan/kryolan-f2ddf2b2/junio-2026.html
```

---

## Cuenta GitHub usada

- **Usuario:** `juanfelareal`
- **Repos públicos por cliente:** `reportes-<slug>` (la cuenta Free no permite
  Pages en repos privados, por eso son públicos pero con URL no adivinable)
- **Build type:** `legacy` (no workflow)

---

## Pasar a dominio propio (futuro)

Cuando consolidemos en `reportes.larealmarketing.com` (subdominio sobre el dominio
de la agencia en Hostinger):

1. **DNS primero** (Hostinger): crear CNAME `reportes` → `juanfelareal.github.io`
2. **Cuando propague:** crear archivo `CNAME` en la raíz de cada repo con
   `reportes.larealmarketing.com`, commit + push.
3. **GitHub repo → Settings → Pages:** verificar que el custom domain está en
   `reportes.larealmarketing.com` y activar **Enforce HTTPS**.
4. Las URLs cambiarían a algo como:
   `https://reportes.larealmarketing.com/kryolan-f2ddf2b2/mayo-2026.html`
   pero solo si consolidamos en un monorepo. Si seguimos con un repo por cliente,
   GitHub Pages no comparte el dominio entre repos automáticamente — habría que
   migrar a monorepo `lareal-reportes` o usar `<cliente>.reportes.larealmarketing.com`.

**Recomendación cuando llegue el momento:** migrar a monorepo `lareal-reportes`
con carpeta por cliente (estructura idéntica al monorepo `lareal-growth-advisor`).
Las URLs se mantienen no adivinables porque la carpeta sigue siendo `<slug>-<token>/`.

---

## Tabla resumen de URLs activas

| Cliente | Repo | URL pública |
|---|---|---|
| Dulcey Shoes | `juanfelareal/reportes-dulcey` | `juanfelareal.github.io/reportes-dulcey/dulcey-dffbc2c4/mayo-2026.html` |
| Kryolan Colombia | `juanfelareal/reportes-kryolan` | `juanfelareal.github.io/reportes-kryolan/kryolan-f2ddf2b2/mayo-2026.html` |

(Mantener esta tabla actualizada cada vez que se cree un cliente nuevo.)
