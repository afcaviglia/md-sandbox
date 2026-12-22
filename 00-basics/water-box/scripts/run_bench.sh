#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"
REPO_DIR="$(cd -- "$PROJECT_DIR/../.." && pwd)"
WORK_DIR="$PROJECT_DIR/work"
RESULTS="$REPO_DIR/benchmarks/results.csv"
GMX_BIN="${GMX:-gmx}"
STEPS="${1:-5000}"

if [[ ! "$STEPS" =~ ^[1-9][0-9]*$ ]]; then
    printf 'Error: el número de pasos debe ser un entero positivo.\n' >&2
    exit 1
fi

if ! command -v "$GMX_BIN" >/dev/null 2>&1; then
    printf 'Error: no se encontró GROMACS (%s).\n' "$GMX_BIN" >&2
    exit 1
fi

if [[ ! -f "$WORK_DIR/nvt.tpr" ]]; then
    printf 'Error: ejecute primero scripts/prepare.sh para generar nvt.tpr.\n' >&2
    exit 1
fi

BENCH_DIR="$(mktemp -d "$WORK_DIR/benchmark.XXXXXX")"
trap 'rm -rf "$BENCH_DIR"' EXIT

START_NS="$(date +%s%N)"
"$GMX_BIN" mdrun \
    -s "$WORK_DIR/nvt.tpr" \
    -deffnm "$BENCH_DIR/run" \
    -nsteps "$STEPS"
END_NS="$(date +%s%N)"
ELAPSED="$(awk -v start="$START_NS" -v end="$END_NS" \
    'BEGIN { printf "%.3f", (end - start) / 1000000000 }')"

printf '%s,"%s",%s,%s\n' \
    "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
    "$(hostname | tr -d '"')" \
    "$STEPS" \
    "$ELAPSED" >> "$RESULTS"
printf 'Benchmark registrado: %s s (%s pasos).\n' "$ELAPSED" "$STEPS"
