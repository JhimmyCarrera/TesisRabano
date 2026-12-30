# Configuración de latexmk para el template FICA-UTN
# pdf_mode = 5 -> compilar con XeLaTeX (necesario por fontspec)
$pdf_mode = 5;
# Usar Biber para la bibliografía (biblatex)
$bibtex_use = 2;
@default_files = ('tesis.tex', 'anteproyecto.tex');
