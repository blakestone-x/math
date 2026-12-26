# Araújo et al complete finite even-k classification, independent fresh two-module standalone PASS

Root fresh compiled exact module pair in <fresh build directory> with official Lean 4.30.0-rc1 and pinned restored Mathlib. Independent standalone invocation -j1 --root=<fresh object directory> Check.lean with LEAN_PATH fresh object then all deps .lake/build/lib/lean. Exit0; all 31 axiom reports subsets of standard [propext, Classical.choice, Quot.sound]. Earlier independent exact direct necessity source replay also passed 21 reports. Both exact sources read and semantic checks completed.

Exact staged source hashes:
KComplete.lean 11095 B SHA1e9cc157329e74d143c61382c3a639bed00ca62a7e554a8bfc182284eed93c9b.
KCompleteEven.lean 8083 B SHAdf4036df7babf761cf8f13a508f0d865bb90b0b174b74dcdf81e5eef454c4424.
Check.lean 2045 B SHA9d289c54d8a22a9377a7818e349c2057f7b5d0772207d621fc2668fd8c61315f.
Actual fresh objects KComplete.olean570984 B SHAadf876e219add91e201c05e4220ccffaacec2720d6ded32546b9c87b30fe577b; KCompleteEven.olean447512 B SHA62c3019904c3a6c7b83aa8ffb5df8cf0f470f9945169f75909729f0b494a157a.

Semantic PASS. Exact source arXiv2608.25092 Def15.1 and Problem15.8 printed p60, source complete regularity union groups p50. Actual [Semigroup S][Fintype S], f and x→x(f(x))^k bijections, positive powers only k,l>0. Necessity checked separately: finite ideal-cardinality permutation, J(x²)=J(x), explicit finite stability and x unit in local eSe. New sufficiency starts local GroupElement x (true mutual inverse/identity in S). Pigeonhole equality X^(m+1)=X^(n+1) for m<n; local inverse Y left cancels one X by YX=E and E identity on positive X powers. Iterating gives X^(d+1)=X for d=n−m>0. Adding d to any strictly positive exponent preserves value, hence the product E of periods over all x is a uniform positive period, even empty case product1. Coprime l,E yields positive r by ZMod unit inverse residue plus E; l*r=1+E*t with t≥0. Taking r-th powers proves x^l map injective, then finite bijective. Theta for power f x=x^l exactly equals x^(1+kl) (single element powers associative, no commutativity assumption). For even k, each prime p|E choose residue r(p)=2 if p|k+1 else1. In first case p odd (k+1 odd), r nonzero mod p and 1+2k≡−1 mod p; in second r=1 and 1+k nonzero. CRT across distinct prime factors, add E to ensure exponent l>0, both gcd conditions. No need prime powers because coprimality only. Edge E=1 vacuous CRT and positive l. Thus every finite completely regular semigroup admits explicit power k-complete mapping for every even k≥2. Last theorem actual_even_k_classification gives iff with original necessity, not merely candidate or abstract axiom. Odd k≥3 retains only necessity here; k=1 excluded; no infinite claim, no priority assertion.

Independent exact 13 #check +31 report transcript:
```
KComplete.kComplete_preserves_J.{u_1} {S : Type u_1} [Semigroup S] [Fintype S] (k : ℕ) (hk : 0 < k) (f : S → S)
  (hf : KComplete.IsKComplete k f) (x : S) :
  KComplete.J ↑(KComplete.Theta k f x) = KComplete.J ↑x ∧
    KComplete.J ↑(KComplete.Theta k f x) = KComplete.J ↑(KComplete.kp (f x) k) ∧
      KComplete.J ↑(KComplete.kp (f x) k) = KComplete.J ↑(f x)
KComplete.actual_J_square_necessity.{u_1} {S : Type u_1} [Semigroup S] [Fintype S] (k : ℕ) (hk : 2 ≤ k) (f : S → S)
  (hf : KComplete.IsKComplete k f) (y : S) : KComplete.J (↑y ^ 2) = KComplete.J ↑y
KComplete.finite_monoid_idempotent_power.{u_2} {M : Type u_2} [Monoid M] [Finite M] (a : M) :
  ∃ n, 0 < n ∧ a ^ n * a ^ n = a ^ n
KComplete.finite_stability_right.{u_2} {M : Type u_2} [Monoid M] [Finite M] (a b : M) (h : ∃ u v, a = u * (a * b) * v) :
  ∃ r, a = a * b * r
KComplete.finite_stability_left.{u_2} {M : Type u_2} [Monoid M] [Finite M] (a b : M) (h : ∃ u v, a = u * (b * a) * v) :
  ∃ l, a = l * b * a
KComplete.actual_complete_regular_necessity.{u_1} {S : Type u_1} [Semigroup S] [Fintype S] (k : ℕ) (hk : 2 ≤ k)
  (f : S → S) (hf : KComplete.IsKComplete k f) : KComplete.CompletelyRegular
'KComplete.coe_posPow' depends on axioms: [propext, Quot.sound]
'KComplete.coe_kp' depends on axioms: [propext, Quot.sound]
'KComplete.mem_J' depends on axioms: [propext, Classical.choice, Quot.sound]
'KComplete.self_mem_J' depends on axioms: [propext, Classical.choice, Quot.sound]
'KComplete.J_mul_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'KComplete.J_mul_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'KComplete.J_pow_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'KComplete.sum_eq_implies_all_eq' depends on axioms: [propext, Quot.sound]
'KComplete.theta_J_subset' depends on axioms: [propext, Classical.choice, Quot.sound]
'KComplete.theta_J_kp_subset' depends on axioms: [propext, Classical.choice, Quot.sound]
'KComplete.kp_J_subset' depends on axioms: [propext, Classical.choice, Quot.sound]
'KComplete.kComplete_preserves_J' depends on axioms: [propext, Classical.choice, Quot.sound]
'KComplete.actual_J_square_necessity' depends on axioms: [propext, Classical.choice, Quot.sound]
'KComplete.finite_monoid_idempotent_power' depends on axioms: [propext, Classical.choice, Quot.sound]
'KComplete.sandwich_iter' depends on axioms: [propext]
'KComplete.finite_stability_right' depends on axioms: [propext, Classical.choice, Quot.sound]
'KComplete.finite_stability_left' depends on axioms: [propext, Classical.choice, Quot.sound]
'KComplete.coe_mul_withOne' depends on axioms: [propext, Quot.sound]
'KComplete.withOne_mul_coe' depends on axioms: [propext, Quot.sound]
'KComplete.two_sided_square_factor_group' depends on axioms: [propext, Quot.sound]
'KComplete.actual_complete_regular_necessity' depends on axioms: [propext, Classical.choice, Quot.sound]
KCompleteEven.uniform_positive_period.{u_1} {S : Type u_1} [Semigroup S] [Fintype S] (h : KComplete.CompletelyRegular) :
  ∃ E, 0 < E ∧ ∀ (x : S), ↑x ^ (E + 1) = ↑x
KCompleteEven.positive_modular_inverse (l E : ℕ) (hl : 0 < l) (hE : 0 < E) (h : l.Coprime E) :
  ∃ r t, 0 < r ∧ l * r = 1 + E * t
KCompleteEven.coprime_power_bijective.{u_1} {S : Type u_1} [Semigroup S] [Fintype S] (E l : ℕ) (hE : 0 < E) (hl : 0 < l)
  (hperiod : ∀ (x : S), ↑x ^ (E + 1) = ↑x) (hc : l.Coprime E) : Function.Bijective fun x => KComplete.kp x l
KCompleteEven.actual_power_map_kcomplete.{u_1} {S : Type u_1} [Semigroup S] [Fintype S] (k E l : ℕ) (hk : 0 < k)
  (hE : 0 < E) (hl : 0 < l) (hperiod : ∀ (x : S), ↑x ^ (E + 1) = ↑x) (h1 : l.Coprime E) (h2 : (1 + k * l).Coprime E) :
  KComplete.IsKComplete k fun x => KComplete.kp x l
KCompleteEven.even_CRT_residues (k E : ℕ) (hk : Even k) (hE : 0 < E) : ∃ l, 0 < l ∧ l.Coprime E ∧ (1 + k * l).Coprime E
KCompleteEven.actual_even_k_complete_regular_sufficiency.{u_1} {S : Type u_1} [Semigroup S] [Fintype S] (k : ℕ)
  (hk : 2 ≤ k) (heven : Even k) (h : KComplete.CompletelyRegular) :
  ∃ l, 0 < l ∧ KComplete.IsKComplete k fun x => KComplete.kp x l
KCompleteEven.actual_even_k_classification.{u_1} {S : Type u_1} [Semigroup S] [Fintype S] (k : ℕ) (hk : 2 ≤ k)
  (heven : Even k) : (∃ f, KComplete.IsKComplete k f) ↔ KComplete.CompletelyRegular
'KCompleteEven.groupElement_period' depends on axioms: [propext, Classical.choice, Quot.sound]
'KCompleteEven.positive_period_shift' depends on axioms: [propext, Quot.sound]
'KCompleteEven.positive_period_multiple' depends on axioms: [propext, Quot.sound]
'KCompleteEven.uniform_positive_period' depends on axioms: [propext, Classical.choice, Quot.sound]
'KCompleteEven.positive_modular_inverse' depends on axioms: [propext, Classical.choice, Quot.sound]
'KCompleteEven.coprime_power_bijective' depends on axioms: [propext, Classical.choice, Quot.sound]
'KCompleteEven.actual_power_map_kcomplete' depends on axioms: [propext, Classical.choice, Quot.sound]
'KCompleteEven.even_CRT_residues' depends on axioms: [propext, Classical.choice, Quot.sound]
'KCompleteEven.actual_even_k_complete_regular_sufficiency' depends on axioms: [propext, Classical.choice, Quot.sound]
'KCompleteEven.actual_even_k_classification' depends on axioms: [propext, Classical.choice, Quot.sound]

```
