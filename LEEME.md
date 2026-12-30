# Template FICA-UTN — compilación local en VS Code

## Qué se cambió respecto a la versión de Overleaf

1. **Archivos principales movidos a la raíz.** `TESIS/tesis.tex` ahora es `tesis.tex` y `ANTEPROYECTO/main.tex` ahora es `anteproyecto.tex`.
   Todas las rutas del template (`.sty`, imágenes, `\input`) son relativas a la raíz. Overleaf compila desde la raíz, pero VS Code compila desde la carpeta del archivo, y por eso no encontraba nada.
2. **Compilador XeLaTeX + Biber.** El template usa `fontspec` (fuentes del sistema), que no funciona con pdfLaTeX (el compilador por defecto de VS Code). La bibliografía usa `biblatex`, que necesita Biber, no BibTeX.
3. **Fuente.** Usa Times New Roman si está instalada. Si no lo está (Linux o algunos Mac), usa TeX Gyre Termes, que es visualmente equivalente.
4. Se quitó `\usepackage[T1]{fontenc}` y un `fontspec` duplicado, que chocan con XeLaTeX.
5. Se corrigieron errores del propio template que Overleaf ignora pero que en local detienen la compilación:
   - Saltos `\\` sobrantes en los mensajes de ayuda (`anteproyectoIndicaciones.sty`) que rompían las tablas del anteproyecto.
   - Un `\newline` al inicio de una celda (`anteproyectoTesis.sty`).
   - Una llave mal colocada en la fecha (`tesisFICA.sty`) que daba error al poner el mes 10 (octubre).
   - `\include` de los datos generales cambiado por `\input`.
6. Se añadió `.vscode/settings.json` (recetas de LaTeX Workshop), `.latexmkrc` y `% !TEX root = ...` en cada subarchivo, para poder compilar con Ctrl+S desde cualquier capítulo.

## Requisitos

- Una distribución LaTeX completa: **MiKTeX** (Windows; actívale la instalación automática de paquetes) o **TeX Live** (cualquier sistema operativo). Ambas incluyen `xelatex` y `biber`.
- VS Code con la extensión **LaTeX Workshop** (James Yu).

## Uso

1. Descomprime el archivo y abre **la carpeta completa** en VS Code (Archivo → Abrir carpeta), no un archivo suelto.
2. Abre `tesis.tex` o `anteproyecto.tex` y guarda (Ctrl+S), o usa el botón verde ▶ de LaTeX Workshop.
3. La receta por defecto es *XeLaTeX ➞ Biber ➞ XeLaTeX ×2*. Para cambios rápidos sin citas nuevas puedes elegir la receta *XeLaTeX (rápido)*.
4. Si editas un capítulo (p. ej. `TESIS/CAPITULO-01/capitulo01.tex`) y guardas, compila automáticamente `tesis.tex`.

Los datos generales (nombre, carrera, tema, director) se llenan en `ANTEPROYECTO/0.0-DATOS-GENERALES/informacion.tex`, y los usan ambos documentos.

## Si aparece un error

- **"fontspec requires XeTeX or LuaTeX"**: estás compilando con pdfLaTeX. Revisa que abriste la carpeta completa (para que se lea `.vscode/settings.json`).
- **"biber: command not found"** o la bibliografía sale vacía: instala Biber (en MiKTeX: MiKTeX Console → Packages → `biber`) y vuelve a compilar.
- **"File `xxx.sty' not found"**: falta un paquete. En MiKTeX actívale la instalación automática; en TeX Live usa `tlmgr install <paquete>`.
