# CV — Mauricio Cerón Medina

Currículum en español e inglés, escrito en [groff/mom](https://www.schaffter.ca/mom/mom-01.html) y compilado a PDF con `pdfmom`.

## Compilar

```sh
./build.sh es     # cv_es.pdf
./build.sh en     # cv_en.pdf
./build.sh all    # ambos
```

Requiere `groff` (con `pdfmom`). Las fuentes ya vienen en `fonts/`.

## Estructura

| Archivo | Contenido |
|---|---|
| `cv_es.mom`, `cv_en.mom` | El contenido de cada versión. **Aquí se edita.** |
| `head.mom` | Página, márgenes, colores y fuente base |
| `macros.mom` | Macros de la plantilla: `H` (sección), `CVJOB` (entrada), `CVB` (viñeta), `CVSK`/`CVSKL` (habilidades), `CONTACT` |
| `build.sh` | Registra las fuentes en groff y ejecuta `pdfmom` |
| `fonts/` | Ubuntu e iconos convertidos a Type 1 (gropdf no incrusta TrueType) |

## Notas

- Ambas versiones son hojas carta; cada una ocupa dos páginas. `.ne 1.3i` antes de *Proyectos* evita que un proyecto se parta entre hojas.
- Los enlaces del PDF (correo, GitHub, LinkedIn, repos, certificado EF SET) son anotaciones `pdfhref`; el texto se ve normal.
- Tipografía: [Ubuntu](https://design.ubuntu.com/font) (licencia Ubuntu Font Licence). Los iconos salen de glifos Font Awesome incluidos en una Nerd Font.
- Al cambiar de máquina no hay que tocar nada: `build.sh` regenera `fonts/devpdf/download` con las rutas locales.
