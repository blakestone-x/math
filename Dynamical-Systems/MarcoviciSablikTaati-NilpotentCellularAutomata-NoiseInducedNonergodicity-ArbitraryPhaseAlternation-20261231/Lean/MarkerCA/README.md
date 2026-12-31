# Reserved-marker nilpotent cellular automata: Lean 4 deterministic and gate-design companion

For the manuscript answering Marcovici–Sablik–Taati (2019), §6 Problem 5, this file formalizes the actual reserved-marker deterministic lift, its residue-gate separation, and exact finite independent-bit gate design for arbitrarily many alternating robust-error and contraction inequalities. The conclusion of the manuscript about noisy cellular automaton ergodicity uses independent stochastic arguments and the classical robustness theorems for NEC majority and Gács automata. Those infinite stochastic implications are **not** formalized in this packet.

## Exact formal objects

`Config A H = (ℤ × H) → Option A`, where `H` is an additive commutative group. The marker is `none` and the data symbols are `some a`. For the planar construction set `A = Bool` and `H = ℤ`, so there are exactly three symbols (`three_symbols`). For dimension one take a trivial `H`; arbitrary dimension embeds by using the other integer coordinates as `H`.

Given K gate offsets and a finite data-neighborhood array `N : Fin m → Site H`, `F` is exactly the manuscript's reserved-marker map: at each site `i` use `g` on the marker bits at `i+(j+1,0)` (`j : Fin K`), and on gate success apply the local data rule to the decoded states at `i+(K+1)N(v)`; on failure output the fixed `a0`. Every deterministic output is a data symbol.

- `F_no_marker`, `F_two_steps`: **every** configuration yields no markers after one step, and if the all-zero marker tuple fails then the second deterministic step is the fixed uniform data configuration.
- `F_not_constant`: if there is a passing tuple and a constant data input for which the base output differs from `a0`, the first map is not constant. The construction supplies two actual full configurations. This condition is met by NEC majority; it is not a general claim about every Gács local rule.
- `same_class_data`, `offset_mod`, `residue_mod`, `gate_outside_class`, `gate_sites_distinct`: all data offsets remain in the same scaled residue class, gate offsets lie outside it, and gate coordinates from distinct sites or offsets in that class never coincide. `gate_sites_distinct` concludes equality of the actual sites and the gate labels, not just equality of one coordinate. These are the precise geometric disjointness statements used by the prose independence proof.

## Exact finite distribution and gate construction

`weight p x = ∏ j, w p (x j)` is the probability mass of the actual finite independent Bernoulli-bit tuple `x : Fin K → Bool` under parameter `p`, where `w p true=p`, `w p false=1-p`. `expect` is weighted sum over **every** tuple; `expect_one` proves the masses add to one, and `weight_nonneg` proves nonnegativity for `0≤p≤1`. The product expansion and exact centered first/second-moment calculations imply

```
expect p (fun x => (∑ j, (bit (x j)-p))^2) = K*p*(1-p).
```

`cheby_gate` proves directly from these actual finite weights that any gate event forcing the empirical bit mean to differ from `p` by at least `a>0` has total acceptance mass at most `1/(4 K a²)`. No library probability theorem, sample approximation or assumed variance formula is used.

The actual gate `bandGate` accepts when the empirical mean lies within `a` of one of the prescribed marker means. It fails on all-zero tuples, has success near one at good means and near zero at separated bad means. The arbitrary-set gate is a classical existence definition; because the Boolean tuple space is finite it always corresponds to a finite truth table. No claim of an effective decision algorithm for arbitrary real sets is made.

`separated_gate_design` chooses a single integer K and this gate for arbitrary sets of prescribed noise rates (including compact sets with positive separation as in the manuscript), given the positive marker-mean separation and a distance from zero. It uses full alphabet size `s` (marker rate ε/s), neighborhood size m, and any robust threshold κ with 0<κ≤1. The formal inequalities are literally

```
∀ ε ∈ good, 1-(1-ε)*success (ε/s) g < κ
∀ ε ∈ bad,  m*(1-ε)*success (ε/s) g < 1
```

where success is the exact finite Bernoulli gate probability. They are the two scalar bounds used in the manuscript, not themselves a stochastic ergodicity theorem. `continuous_success` proves exact continuity in p by the finite product/sum formula; `robust_rate_open` and `contract_rate_open` prove openness of the two strict planar rate sets.

## Combined actual planar theorem

`NEC_N` and `NEC_t` implement the northeast-center majority rule on ℤ², with three offsets `(0,0),(1,0),(0,1)`. `NEC_separated_band_design` supplies one actual three-symbol two-step nilpotent nonconstant map, for any nonempty separated good set and arbitrary separated bad set satisfying the manuscript's bounds. `NEC_arbitrary_alternations` is the combined explicit theorem for every B≥1 and every κ∈(0,1]: it supplies a *single* K and gate g with the actual deterministic nilpotency/nonconstant statements, robust-error inequalities at the B odd-labeled rates and contraction inequalities at the B+1 even-labeled rates. The rates here are

```
r_j = κ(j+1)/(4(B+1)), j=0,...,2B,
```

an equally spaced list lying within (0,κ/2), an equivalent choice to the manuscript's separated-rate construction. `rate_bounds` verifies the prescribed list is in (0,1), and `rate_strictMono` verifies strict ordering. Open neighborhoods then follow from the two strict-rate open sets. The actual infinite-PCA error coupling, independent history law, NEC Peierls robustness, Gács theorem and stochastic ergodicity/nonergodicity conclusions remain in the paper, not in these Lean theorems.

## Replay

Set `MATHLIB_ROOT` to the built Mathlib checkout at `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, and `LEAN_BIN` to Lean `4.30.0-rc1`. Run `./build.sh`. It checks exact source hashes, compiles a fresh `.olean` in a temporary directory, and reruns all 49 local declaration axiom reports from a separate fresh-import file. Both reports must agree, with no warnings/errors or axioms outside `propext`, `Classical.choice`, `Quot.sound`. No `sorry`, `admit` or native-decide proof is used. The two finite `decide` checks use ordinary kernel reduction.

Primary mathematical source: I. Marcovici, M. Sablik, S. Taati, *Ergodicity of some classes of cellular automata subject to noise*, Electron. J. Probab. 24 (2019), no.41, [arXiv:1712.05500](https://arxiv.org/abs/1712.05500), §6 Problem 5. The manuscript’s reserved-marker construction and arbitrary-band design (detailed in the proof freeze §§6–7) are the exact formalization targets, with the earlier classical NEC and Gács robustness assumptions credited in the paper.
