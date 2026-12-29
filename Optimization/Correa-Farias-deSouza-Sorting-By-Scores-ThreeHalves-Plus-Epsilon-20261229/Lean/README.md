# Lean verification of the exact rational stock-size transfer

Thirty-eight theorems in the actual finite rational model; 76 standard-or-fewer axiom reports across a fresh proof module and standalone importer. No admissions or custom axioms. The main results `guessed_balanced_stock` prove exact clipped virtual balancing, filler count and stock-height feasibility, and `actual_tagged_decode` proves tagged rotation, deletion and unclipping for an arbitrary balanced stock order. `approximation_factor` checks the exact 3/2+ε arithmetic. The geometric guess loop, bit complexity and the external classical stock-size approximation solver remain prose; not a fully formalized complexity theorem.

Reproduce with `CLONECHAIN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh` and built/fetched Mathlib cache. All pinned dependency commits checked. [Fresh build receipt](receipt.txt). Source SHA-256 f3564540d50e16bb31e56c107e7c69fabd232c912dda99740a0ba412d5173c7d.
