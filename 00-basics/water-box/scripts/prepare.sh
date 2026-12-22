#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"
INPUTS="$PROJECT_DIR/inputs"
WORK_DIR="${1:-$PROJECT_DIR/work}"
GMX_BIN="${GMX:-gmx}"

if ! command -v "$GMX_BIN" >/dev/null 2>&1; then
    printf 'Error: no se encontró GROMACS (%s).\n' "$GMX_BIN" >&2
    exit 1
fi

mkdir -p "$WORK_DIR"
cp "$INPUTS/topol.top" "$WORK_DIR/topol.top"

"$GMX_BIN" solvate \
    -cs spc216.gro \
    -box 3 3 3 \
    -o "$WORK_DIR/water.gro" \
    -p "$WORK_DIR/topol.top"

"$GMX_BIN" grompp \
    -f "$INPUTS/em.mdp" \
    -c "$WORK_DIR/water.gro" \
    -p "$WORK_DIR/topol.top" \
    -o "$WORK_DIR/em.tpr"
"$GMX_BIN" mdrun -deffnm "$WORK_DIR/em"

"$GMX_BIN" grompp \
    -f "$INPUTS/nvt.mdp" \
    -c "$WORK_DIR/em.gro" \
    -p "$WORK_DIR/topol.top" \
    -o "$WORK_DIR/nvt.tpr"
"$GMX_BIN" mdrun -deffnm "$WORK_DIR/nvt"

"$GMX_BIN" grompp \
    -f "$INPUTS/npt.mdp" \
    -c "$WORK_DIR/nvt.gro" \
    -p "$WORK_DIR/topol.top" \
    -o "$WORK_DIR/npt.tpr"
"$GMX_BIN" mdrun -deffnm "$WORK_DIR/npt"
