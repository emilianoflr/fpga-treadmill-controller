#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ghdl_bin="${GHDL_BIN:-ghdl}"
work_dir="$(mktemp -d)"
trap 'rm -rf -- "$work_dir"' EXIT

cd "$work_dir"
"$ghdl_bin" --version
"$ghdl_bin" -a --std=08 "$project_dir/rtl/clk_1Hz.vhd" "$project_dir/rtl/petri.vhd" "$project_dir/sim/tb_petri.vhd"
"$ghdl_bin" -e --std=08 tb_petri
"$ghdl_bin" -r --std=08 tb_petri --assert-level=error --stop-time=2us
