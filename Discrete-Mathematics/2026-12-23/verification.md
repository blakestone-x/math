# Verification · 23 December 2026

## Compiler

Run from this directory with Git and elan. The script clones the dependency into an ignored directory and reads the locked Mathlib package from it. For an existing checkout pass its path as the first argument. The first complete build of the published lower certificates takes tens of minutes. Use `QUICK=1 ./verify.sh` to omit that build and TwoSided.lean.

```sh
./verify.sh
```

[Captured compiler output](lean-verification.txt) · Lean v4.36.0 · Mathlib [fc4f59e](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842) · [minimum overlap definitions](https://github.com/hhmm-umr/erdos-36-lower-bound/blob/f6e6945ff01d8a3170f05c0c16c5d9737f861df8/Erdos36LowerBound/Defs.lean). The check was replayed with a local checkout of the pinned dependency. The graph files import Mathlib and each other. The overlap upper bound imports only the definitions. No published lower estimate is assumed by that proof. The separate TwoSided.lean file imports the full lower theorem. I rebuilt it from the pinned source.

**LEAN-VERIFIED** · Each named conclusion reports only propext, Classical.choice and Quot.sound. The local sources contain no proof placeholders, native decision shortcuts or new axioms. The formal statements are compared with the sources on the [circulant](circulants/README.md) and [overlap](overlap/README.md) pages.

| File | Check |
| --- | --- |
| [Lift.lean](circulants/Lift.lean) | Both signed covers, interpolation on every triple and the reduction for arbitrary integers |
| [Pad.lean](circulants/Pad.lean) | Extend a symmetric set to the exact degree when order and degree have opposite parity |
| [Exact.lean](circulants/Exact.lean) | The explicit order bound for every degree from 27 trillion onward and exact diameter three |
| [Mixed.lean](circulants/Mixed.lean) | Even order via $q^2(q+1)$ for odd degree. Uniform estimate for $D\ge3\cdot10^{24}$ |
| [Comparison.lean](circulants/Comparison.lean) | Asymptotic lower bound for all degrees and strict improvement over $255/4096$ from $4.8\cdot10^{27}$ |
| [Band.lean](overlap/Band.lean) | 115 upper bounds on $M(n)$ by explicit balanced partitions, including the whole interval through 96 |
| [TwoSided.lean](overlap/TwoSided.lean) | Only two consecutive values possible at each of the 115 orders |

## Independent computations

Use Python 3.10 or later with assertions enabled. All scripts use the standard library.

```sh
python3 circulants/seeds.py
python3 circulants/mixed.py
python3 overlap/check_masks.py
python3 overlap/verify_band.py overlap/w.txt 96
python3 cosets/sun_check.py
python3 cosets/sun_recheck.py
```

[Recorded output](computations.txt). The mask comparison checks every literal against the corresponding word. The direct pair count also checks that the displayed maximum is attained. The scan of prior bounds in the same script is a finite comparison against declared inputs. The coset computation has a [second implementation and separate audit](cosets/sun-audit.md).

**PARTIAL** · The two coset scripts agree, but the group-theoretic proof has no Lean formalization. No script is used as an axiom by a Lean file. The [growing-diameter argument](circulants/rate.md) and the alternative transfer via Truth Mines are separate informal deductions. The direct mixed-radix construction for all degrees is machine-checked.
