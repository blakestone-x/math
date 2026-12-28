# LatinDifference: exact finite tensor-permutation difference bounds

Source: Huh arXiv:2605.29885v1 and Balister–Illingworth–Scott–Tamitegama arXiv:2612.23357v1; scalar-query manuscript §2.2. This formalizes the actual finite combinatorial bound used in the independent scalar Boolean tensor-entry observation model, not the ordinary product-cell query model.

The formal triple type is an actual function Fin 3→Q for finite Q. A Latin support is a finite set P of triples with bijective projection onto each ordered pair of distinct coordinates. `support op` is the genuine multiplication tensor, i.e. triples satisfying op(x0)(x1)=x2. The module proves the Latin property from actual row/column bijections, and specializes to Mathlib Group via multiplication equivalences. No assumed combinatorial count replaces the group table.

The theorem establishes exact single-coordinate support fiber cardinal kn and exact double-coordinate support fiber cardinal k². It derives the lower bound for the number of positives having exactly one moved coordinate, the upper bound for the number meeting moved labels, and uses pair projection injectivity to prove every exactly-one moved positive lies in P minus its simultaneous relabeling. Conversely any changed positive meets a moved label. The two halves of the symmetric difference have equal cardinality because the relabeling is a permutation. The final theorem `group_difference_bounds` states for every finite group and permutation, k=moved-cardinality, n=group-cardinality and D the actual finite symmetric difference between true and relabeled support:
```
6*k*(n-2*k) ≤ D.card ∧ D.card ≤ 6*k*n
```
Natural subtraction handles k>n/2 correctly (lower bound then zero). The corresponding theorem for every finite Latin operation is `operation_difference_bounds`. The positive-half estimate and exact-one support obstruction are separately available. These are all exact finite statements, not asymptotic stand-ins.

Excluded: the stochastic scalar-query threshold/survival laws, factorial moments, simultaneous cycle-union O(1) argument, BIST homomorphism stability and statistical identification. These remain manuscript mathematics and prior inputs. No efficient reconstruction algorithm or HyperCube minimizer claim from this module.

## Reproduction
Save exact source as LatinDifference.lean, checker Check.lean and wrapper build.sh. The wrapper verifies Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and every dependency git revision, including Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Supply compatible prebuilt objects and run:
```sh
LEAN_BIN=lean LATINDIFF_DEPS=/path/to/pinned/.lake/packages bash build.sh
```
Fresh author replay EXIT0 proof and standalone importer. 25 distinct/50 reports (20 full standard,3 propext/Quot.sound,2 propext), zero warnings/errors/admissions, no native_decide/custom axioms. Source 16776B SHA256 85995ab2434c50ced8669576f510f7e17533c2ed78351259a167fd56a31c2432. Check 2199B SHA256 28641af5c6e04593f12d8466e416496dfa5a24f27d19d27958fab9fdd33c0cf9. Build 1641B SHA256 c88c27ad1ea8816859d83b1b46265872a43828ca6d1a968c65c8e9c43a765580. Author log SHA256 89f4129015442553929fe23b2194f773bdadc75bba3b04840fda0952fe99fecf. Independent director object + importer reproduced all 50 standard/fewer axiom reports for 25 declarations with zero warnings/errors. SHA256 matched. Not public CI certification.
