# 00 — Caja de agua pura (SPC/E)

## Objetivo
Validar el pipeline EM -> NVT -> NPT, verificar propiedades físicas de referencia y medir el rendimiento (`ns/día`) en distintos servidores usando dos escalas (~4 nm y ~10 nm).

## Entorno utilizado
| Host | CPU / GPU | Motor y versión | Comando de ejecución |
| :--- | :--- | :--- | :--- |
| PC escritorio | *(--)* | GROMACS *(ver.)* | `...` |
| cluster-cpu | *64 nodes / --* | GROMACS *2023.2-spack* | `...` |
| cluster-gpu | *19 nodes / 2 per node* | GROMACS *(ver.)* | `...` |

## Reproducción rápida
1. Generar sistema: `bash scripts/prepare.sh 4` (o `10` para 100k átomos)
2. Correr EM -> NVT -> NPT y registrar `ns/día` en `../../benchmarks/results.csv`

## Métricas de validación (300 K, 1 bar)
- Densidad (`gmx energy`)
- RDF oxígeno–oxígeno (`gmx rdf`)
- Coeficiente de difusión (`gmx msd`)

