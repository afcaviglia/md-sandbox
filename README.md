# md-sandbox

Colección de proyectos y ejemplos reproducibles de simulación molecular, desde
sistemas sencillos hasta modelos biomoleculares y de grano grueso.

## Proyectos

| Ruta | Tema |
| --- | --- |
| [`00-basics/`](00-basics/) | Agua, argón y dipéptido de alanina |
| [`00-basics/water-box/`](00-basics/water-box/) | Preparación y equilibrado de una caja de agua con GROMACS |
| [`01-soluble-protein/`](01-soluble-protein/) | Flujo completo de proteínas solubles y comparación entre motores |
| [`02-idp-and-cg/`](02-idp-and-cg/) | Proteínas intrínsecamente desordenadas y grano grueso |
| [`03-membranes-micelles/`](03-membranes-micelles/) | Autoensamblaje, micelas y bicapas |
| [`04-transmembrane/`](04-transmembrane/) | Hélices modelo y canales transmembrana |
| [`05-mesoscale-cg/`](05-mesoscale-cg/) | Crowding citoplasmático y cápsides virales |

## Herramientas

| Ruta | Uso |
| --- | --- |
| [`benchmarks/`](benchmarks/) | Mediciones de rendimiento y resultados CSV |
| [`utils/`](utils/) | Utilidades reutilizables de Tcl, Python, Bash y Vim |

## Empezar: caja de agua

Se necesita una instalación de GROMACS que incluya el campo de fuerza
`amber99sb-ildn` y el archivo `spc216.gro`. Desde la raíz del repositorio:

```bash
bash 00-basics/water-box/scripts/prepare.sh
bash 00-basics/water-box/scripts/run_bench.sh
```

Los resultados de preparación se guardan en `00-basics/water-box/work/` y se
excluyen de Git. El benchmark añade sus mediciones a
`benchmarks/results.csv`. Consulte el
[README de la caja de agua](00-basics/water-box/README.md) para más detalles.
