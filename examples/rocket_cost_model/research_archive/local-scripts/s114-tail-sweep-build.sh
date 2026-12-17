#!/usr/bin/env bash
set -euo pipefail
repo=<REDACTED_LOCAL_CANONICAL_WORKTREE>
out=<REDACTED_PERSONAL_SCRATCH>/Corey/s114-tail-sweep-local-20261204
mkdir -p "$out"
gcc=<REDACTED_PERSONAL_SCRATCH>/Corey/gcc-saturn-divrem-clean-20261202/install-fullsource/bin/riscv64-unknown-linux-gnu-gcc
qemu=<REDACTED_PERSONAL_SCRATCH>/Corey/gcc-saturn-divrem-clean-20261202/qemu-user/usr/bin/qemu-riscv64-static
src="$repo/examples/rocket_cost_model/microbench/s114_tail_sweep_v1/s114_tail_sweep.c"
"$gcc" -B<REDACTED_PERSONAL_HOME>/spec2017-research/toolchain/bin/ -B<REDACTED_PERSONAL_HOME>/spec2017-research/toolchain/lib/gcc/riscv64-unknown-linux-gnu/15.1.0/ -O2 -static -march=rv64gcv_zvbb -mabi=lp64d -mtune=saturn-refv256d128 -mrvv-vector-bits=scalable -fno-tree-vectorize -fno-tree-slp-vectorize -o "$out/s114-tail-sweep" "$src"
for v in 128 256; do
  "${qemu}" -cpu "rv64,v=true,vlen=$v,elen=64,vext_spec=v1.0" "$out/s114-tail-sweep" > "$out/qemu-vlen$v.log"
  rg 'SATURN_S114_TAIL\|result=complete\|failed=0' "$out/qemu-vlen$v.log"
done
sha256sum "$out/s114-tail-sweep" "$out/qemu-vlen128.log" "$out/qemu-vlen256.log"
