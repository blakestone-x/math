# Actual Lean verification: global singular ACM high-exponent residue model

Exact source `/agent_notes/Chapman-Liu-Ma-Zhang-High-Exponent-Residue-Vector-Exact-Catenary-Three-Lean419-20261225.lean` 27725 bytes SHA256 cfd4bcf1527822819deb12ae02e46959ca4a284a23d5bd3b7b2e9c08e1da681d.
Mathematical source /agent_notes/Chapman-Liu-Ma-Zhang-Conjecture59-Global-ACM-Catenary-Exact-Algorithm-Unbounded-Gap-Disproof-High-Exponent-Prior-Corrected-v4-Review-20261225.tex.

## Full checked scope
The complete high-exponent theorem is formally proved **for its finite residue-vector additive monoid** with ambient nonnegative integer coordinate functions Fin n → ℕ, an arbitrary additive abelian residue group G and additive homomorphism ρ. Nonunit admissibility `valid` means all threshold coordinates d≤v and residue zero. Actual atoms are precisely undecomposable admissible vectors, factorizations are actual multisets of such atoms with exact sum, and chain steps have the usual multiset-gcd maximum distance. In `step_iff_distance` the common-residual witness relation is proved equivalent to max(card(s)-card(s∩t),card(t)-card(s∩t))≤N, with equal sum and genuine atoms on both sides. Chains are actual reflexive transitive closures.

`high_exponent_three`: given two distinct coordinates with positive thresholds, positive exponent L annihilating G, and all other thresholds either zero or ≥2(L−1), every two factorizations of every admissible nonunit are connected by distance≤3 chains; explicitly there exist length-four and length-three factorizations of one element that admit no distance≤2 chain. This establishes exact catenary degree 3 (zero unit is trivial). Full rounded anchor construction, residue validity, ray shift, exact short anchor, factorization existence via strong induction, shared-atom cancellation/lifting, long and short cases, and length preservation for every 2-chain all verified. No residue finiteness assumption needed beyond stated exponent. It includes arbitrary many ordinary coordinates with d=0.

Concrete all-integer checks: 2,41,13 primes; d=2^25·41^25, b=13d, a=10d, 1≤a≤b, gcd(a,b)=d, a² mod b=a, d mod13=4,a mod13=1; order of 2 in ZMod13 exactly12. `pure_actual_residue` proves for arbitrary natural x,y the actual congruence (2^x41^y mod13=1) iff 12 divides x+y. `pure_atom_characterization` exactly classifies all two-prime vectors: x,y≥25, 12|(x+y), and (x<50 or y<50 or x+y<120). `pure_catenary_three` proves exact degree in the pure model, not only witness. `zeta_six` proves min max(k,l)=6 uniquely at (6,6) for positive integer multiple-exponent admissibility. `pure_factor_witness` checked explicit v=(100,140), length4 copies of (25,35) versus length3 (25,35),(25,71),(50,34), all actual vector atoms and no 2-chain.

Not formalized: actual integer factorization-to-residue compression/lifting including arbitrary ordinary prime factors, Dirichlet and CRT general transfer; exact equivalence of pure integer valuations with the vector representation beyond checked actual residue/concrete modulus; uniform global finite algorithm and its Presburger/rectangular profile reductions; general infinite-family ζ formula. Therefore claim formal verification of the full high-exponent **vector theorem** with concrete counterexample arithmetic and pure atom witness, not the entire integer ACM disproof or whole algorithm. The paper's independent mathematical compression proof transfers the result to integers; no novelty/peer-review claim.

## Exact local compile and replay
Official Lean4.19.0 release commit 6caaee842e94, Mathlib pinned commit c44e0c8ee63ca166450922a373c7409c5d26b00b. Only import Mathlib.Analysis.MeanInequalities. Actual local OLEAN build and separate process import exit0, no warnings. 15 #check, 8 #print axioms; each only standard [propext, Classical.choice, Quot.sound]. No sorry/admit/new axioms; explicit finite arithmetic uses ordinary decision/kernel, not native_decide. Local pinned build, not public CI.
Use Lean project leanprover/lean4:v4.19.0 and lakefile:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```
`MATHLIB_NO_CACHE_ON_UPDATE=1 lake update` then `lake exe cache get Mathlib.Analysis.MeanInequalities`. Save exact source as ACMSingularCatenaryThree.lean, run `lake env lean -o ACMSingularCatenaryThree.olean ACMSingularCatenaryThree.lean`, and independently import with project directory in LEAN_PATH:
```lean
import ACMSingularCatenaryThree
#check ACM.high_exponent_three
#check ACM.exact_three
#check ACM.three_connected
#check ACM.catenary_lower_three
#check ACM.step_iff_distance
#check ACM.factor_exists
#check ACM.anchor_three
#check ACM.chain_two_length
#check ACM.pure_catenary_three
#check ACM.pure_atom_characterization
#check ACM.concrete_modulus
#check ACM.concrete_order
#check ACM.pure_actual_residue
#check ACM.zeta_six
#check ACM.pure_factor_witness
#print axioms ACM.high_exponent_three
#print axioms ACM.step_iff_distance
#print axioms ACM.pure_catenary_three
#print axioms ACM.pure_atom_characterization
#print axioms ACM.concrete_modulus
#print axioms ACM.pure_actual_residue
#print axioms ACM.zeta_six
#print axioms ACM.pure_factor_witness
```


Independent root fresh object compile and isolated import, official Lean 4.19.0 Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, exit 0. Root proposition inspection: arbitrary finite-coordinate natural vectors with additive commutative residue group, two distinct positive thresholds, global exponent L and threshold condition; every pair of factorizations of a valid vector has distance-three chain and an explicit length4/length3 witness has no distance-two chain. Thus exact c=3 for this model, and exact pure two-prime instance and ζ=6. Integer prime-residue compression/lifting links this result to the full ACM candidate mathematically, not in this Lean source.

```
'ACM.high_exponent_three' depends on axioms: [propext, Classical.choice, Quot.sound]
'ACM.pure_catenary_three' depends on axioms: [propext, Classical.choice, Quot.sound]
'ACM.zeta_six' depends on axioms: [propext, Classical.choice, Quot.sound]
'ACM.pure_factor_witness' depends on axioms: [propext, Classical.choice, Quot.sound]

```
