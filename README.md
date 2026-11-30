# Mauricio Cerón Medina's CV

Résumé in Spanish and English, written in [groff/mom](https://www.schaffter.ca/mom/mom-01.html) and compiled to PDF with `pdfmom`.

## Build

```sh
./build.sh es     # cv_es.pdf
./build.sh en     # cv_en.pdf
./build.sh all    # both
```

Requires `groff` (with `pdfmom`). The fonts are bundled in `fonts/`.

## Layout

| File | Contents |
|---|---|
| `cv_es.mom`, `cv_en.mom` | The content of each version. Edit these. |
| `head.mom` | Page size, margins, colors and base font |
| `macros.mom` | Template macros: `H` (section), `CVJOB` (entry), `CVB` (bullet), `CVSK`/`CVSKL` (skills), `CONTACT` |
| `build.sh` | Registers the fonts with groff and runs `pdfmom` |
| `fonts/` | Ubuntu and icon fonts converted to Type 1 (gropdf cannot embed TrueType) |

## Notes

- Both versions use US Letter and take two pages each. `.ne 1.3i` before *Projects* keeps a project from splitting across pages.
- The links in the PDF (email, GitHub, LinkedIn, repos, EF SET certificate) are `pdfhref` annotations; the text looks plain.
- Typography: [Ubuntu](https://design.ubuntu.com/font) (Ubuntu Font Licence 1.0, text in `fonts/UFL.txt`). The icons are Font Awesome glyphs taken from a Nerd Font.
- Nothing needs changing when you move to another machine: `build.sh` regenerates `fonts/devpdf/download` with the local paths.
