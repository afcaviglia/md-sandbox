# Caja de agua

Ejemplo mínimo para crear y equilibrar una caja cúbica de agua SPC con
GROMACS. Se necesitan `gmx`, el campo de fuerza `amber99sb-ildn` y el archivo
de coordenadas `spc216.gro` proporcionado con GROMACS.

Desde la raíz del repositorio, ejecute:

```bash
bash 00-basics/water-box/scripts/prepare.sh
```

El script solvata una caja de 3 nm, minimiza su energía y ejecuta etapas NVT y
NPT. Los archivos de entrada originales permanecen intactos; los resultados
se guardan en `work/` junto a este README. Para cambiar la ubicación de salida,
pase una ruta al script:

```bash
bash 00-basics/water-box/scripts/prepare.sh /ruta/al/directorio-de-trabajo
```

Para medir el tiempo de ejecución de una etapa NVT ya preparada y añadir la
medición al CSV compartido:

```bash
bash 00-basics/water-box/scripts/run_bench.sh
```

El benchmark acepta opcionalmente el número de pasos (por defecto, 5000) y
añade una fila a `benchmarks/results.csv`.
