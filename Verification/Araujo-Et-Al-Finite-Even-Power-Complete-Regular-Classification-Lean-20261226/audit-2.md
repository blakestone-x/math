# Araújo–Bentz–Cameron–Hendrey–Kinyon actual finite Green necessity, exact independent direct PASS

Exact source 11095 B SHA1e9cc157329e74d143c61382c3a639bed00ca62a7e554a8bfc182284eed93c9b read in full and independently directly replayed against official pinned Lean 4.30.0-rc1 Mathlib deps via stdin exact source with #check actual_complete_regular_necessity plus generated #print axioms for all 21 theorem declarations. Exit0. All axiom reports subsets of standard [propext, Classical.choice, Quot.sound]. Root fresh standalone compilation pending.

Primary scope arXiv2608.25092v1 https://arxiv.org/pdf/2608.25092 Def15.1 and Problem15.8 printed p60 define k-complete f as bijections f and x↦x(f(x))^k. Source §11 p50 completely regular defined union of groups and commuting inverse. Lean uses actual [Semigroup S][Fintype S], finite noncommutative multiplication with associativity alone, no monoid requirement. kp uses recursion posPow x (k−1), coe_kp establishes correct positive power in WithOne for k>0; theorem k≥2, so ignores meaningless k=0 branch; f and Theta k f actual Function.Bijective. J finite actual set {a x b : a,b∈S¹}; multiplication property J(ab)⊆J(a),J(b), power decreasing. Finite cardinality inequalities w(theta(x))≤w(x) and ≤w(f(x)^k)≤w(f(x)), permutation equality of sums forces all pointwise equal; subset/cardinality equality gives exact ideals. Surjectivity f then J(y^k)=J(y) and inclusion sandwich for k≥2 imply J(y²)=J(y). Actual finite stability directly proved from positive idempotent power of u or v (pigeonhole and period multiple), iterated sandwich x=u x v, and idempotent cancellation, yields x=a x²=x² b in S¹. Two-sided-square argument E=xb=ax, both left-right identity on x and idempotent; local right inverse Y=E b E and left inverse Z=E a E satisfy equations and coincide by associativity. E,Y explicitly recoverable in S even if a,b are adjoined unit, no inverse escaping original semigroup. GroupElement x gives e²=e, e x=x e=x, e y=y e=y, xy=yx=e. This is exactly x unit in local monoid eSe (identity e and inverse y), equivalent to group element and complete regularity if all x. Local group equivalence here semantic elementary fact, not formal Mathlib subgroup construction. No converse, no classification of all k-complete group maps, no k=1 claim, no full Problem15.8 solved by this necessity alone.

Independent direct transcript:
```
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

```
