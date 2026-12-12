# paso.R
#
# Corre un paso del pipeline del paquete siesv (SIE-sv, Fase 1: SV1-03 y SV1-05). Lo usa el Makefile:
#   Rscript scripts/paso.R paso_extraer_bcr_ipp
# Carga el paquete desde el repositorio con pkgload::load_all() (no se instala) y llama a la funcion
# paso_*() que se nombra. Falla de forma visible si el nombre no es un paso.

args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1 || !grepl("^paso_[a-z0-9_]+$", args)) {
  stop("FALLO VISIBLE: uso: Rscript scripts/paso.R paso_<nombre>")
}
pkgload::load_all(here::here(), quiet = TRUE)
if (!exists(args, mode = "function")) stop("FALLO VISIBLE: siesv no tiene el paso ", args, "().")
get(args, mode = "function")()
