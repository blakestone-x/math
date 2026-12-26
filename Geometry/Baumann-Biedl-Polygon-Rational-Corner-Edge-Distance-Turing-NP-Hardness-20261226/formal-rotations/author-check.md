# PolygonRotations author direct Lean elaboration PASS (2026-12-26 UTC)

Exact source note frozen source 10917 B SHA256 8c7228350c67732afaad353a9eae497b24a80a0edb0b79b5c2567d4a73d45e26.
Check note basename -Check-20261226.lean 911 B SHA256 6bf3e057c210040c22135cd783f52b1850b4233b9615b96e5390eb6d384c0cae.
Wrapper basename -Build-20261226.sh 1651 B SHA256 d6b9b279b2bb35fe5e2eadf2da8a6e4a31fc07332b568dfb4d875887dd1c4d47.

This formalizes the principal new Gaussian-integer rational rotation encoding from the audited manuscript frozen source In particular, no generic UFD assumption is used in the final theorem: actual Gaussian integers, factorial scale, complex embedding and set-incidence sums. It proves pairwise coprimality of norms for 0≤j<k≤m, one prime dividing g_j and no other g_k or any conjugate h_k, uniqueness of exponents after cross multiplication, exact equality of complex products of concrete squared rational Gaussian ratios iff exponent vectors equal, exact expansion of all set-rotation products via incidence counts, and final mirrored-set equality iff each positive target incidence is 1 and index 0 incidence 0 and every selected coefficient ≤1. This holds for every natural m, positive Q and each finite collection of subsets of the range 0..m containing a positive element. Specializes to the manuscript's three-element subsets and Q=100N. The source uses ordinary nonnegative natural exponents on both sides; sufficient for actual reduction and also yields signed exponent independence after collecting positive/negative powers. No arctangent angle bounds or geometric local ray-gap criterion formalized, no rational-bit polynomial algorithm, no NP-hardness/completeness Lean claim. The actual ratio belongs to Q(i) by its Gaussian numerator/denominator, although equality is checked in complex numbers via exact injective embedding; no floating arithmetic is involved. No external peer review or public replay claimed.

Direct stdin source with only pinned package libraries under Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a exited 0 twice, no warnings. Nine report dependencies, one propext-only, eight standard [propext, Classical.choice, Quot.sound]; no sorryAx. Dependency pins are in wrapper. Separate source/signature replay exited 0, elapsed 4.179697234s. Actual signatures and axioms:

```
'PolygonRotations.norm_g' depends on axioms: [propext]
'PolygonRotations.norm_h' depends on axioms: [propext, Classical.choice, Quot.sound]
'PolygonRotations.norm_coprime' depends on axioms: [propext, Classical.choice, Quot.sound]
'PolygonRotations.prime_factor_separation' depends on axioms: [propext, Classical.choice, Quot.sound]
'PolygonRotations.cross_product_exponents_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'PolygonRotations.rotation_product_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'PolygonRotations.rotation_exact_cover_counts' depends on axioms: [propext, Classical.choice, Quot.sound]
'PolygonRotations.set_rotation_product_counts' depends on axioms: [propext, Classical.choice, Quot.sound]
'PolygonRotations.mirrored_set_product_exact_cover' depends on axioms: [propext, Classical.choice, Quot.sound]
PolygonRotations.norm_g (m Q j : ℕ) : (Zsqrtd.norm (PolygonRotations.g m Q j)).natAbs = PolygonRotations.N m Q j
PolygonRotations.norm_h (m Q j : ℕ) : (Zsqrtd.norm (PolygonRotations.h m Q j)).natAbs = PolygonRotations.N m Q j
PolygonRotations.norm_coprime (m Q j k : ℕ) (hj : j ≤ m) (hk : k ≤ m) (hjk : j < k) :
  (PolygonRotations.N m Q j).Coprime (PolygonRotations.N m Q k)
PolygonRotations.prime_factor_separation (m Q : ℕ) (hQ : 0 < Q) (j : ℕ) (hj : j ≤ m) :
  ∃ p,
    Prime p ∧
      p ∣ PolygonRotations.g m Q j ∧
        (∀ k ≤ m, k ≠ j → ¬p ∣ PolygonRotations.g m Q k) ∧ ∀ k ≤ m, ¬p ∣ PolygonRotations.h m Q k
PolygonRotations.cross_product_exponents_unique (m Q : ℕ) (hQ : 0 < Q) (u v : ℕ → ℕ)
  (he :
    (∏ k ∈ Finset.range (m + 1), PolygonRotations.g m Q k ^ (2 * u k)) *
        ∏ k ∈ Finset.range (m + 1), PolygonRotations.h m Q k ^ (2 * v k) =
      (∏ k ∈ Finset.range (m + 1), PolygonRotations.g m Q k ^ (2 * v k)) *
        ∏ k ∈ Finset.range (m + 1), PolygonRotations.h m Q k ^ (2 * u k))
  (j : ℕ) : j ≤ m → u j = v j
PolygonRotations.rotation_product_unique (m Q : ℕ) (hQ : 0 < Q) (u v : ℕ → ℕ) :
  ∏ j ∈ Finset.range (m + 1), PolygonRotations.z m Q j ^ u j =
      ∏ j ∈ Finset.range (m + 1), PolygonRotations.z m Q j ^ v j ↔
    ∀ j ≤ m, u j = v j
PolygonRotations.rotation_exact_cover_counts.{u_1} (m Q : ℕ) (hQ : 0 < Q) {I : Type u_1} [DecidableEq I] (s : Finset I)
  (S : I → Finset ℕ) (e : I → ℕ) (hS : ∀ i ∈ s, ∃ j ∈ S i, 0 < j ∧ j ≤ m) :
  have u := fun j => ∑ i ∈ s, if j ∈ S i then e i else 0;
  (∏ j ∈ Finset.range (m + 1), PolygonRotations.z m Q j ^ u j =
      ∏ j ∈ Finset.range (m + 1), PolygonRotations.z m Q j ^ if j = 0 then 0 else 1) →
    (∀ j ≤ m, u j = if j = 0 then 0 else 1) ∧ ∀ i ∈ s, e i ≤ 1
PolygonRotations.set_rotation_product_counts.{u_1} (m Q : ℕ) {I : Type u_1} [DecidableEq I] (s : Finset I)
  (S : I → Finset ℕ) (e : I → ℕ) (hS : ∀ i ∈ s, S i ⊆ Finset.range (m + 1)) :
  ∏ i ∈ s, (∏ j ∈ S i, PolygonRotations.z m Q j) ^ e i =
    ∏ j ∈ Finset.range (m + 1), PolygonRotations.z m Q j ^ ∑ i ∈ s, if j ∈ S i then e i else 0
PolygonRotations.mirrored_set_product_exact_cover.{u_1} (m Q : ℕ) (hQ : 0 < Q) {I : Type u_1} [DecidableEq I]
  (s : Finset I) (S : I → Finset ℕ) (e : I → ℕ) (hS : ∀ i ∈ s, S i ⊆ Finset.range (m + 1))
  (hSpos : ∀ i ∈ s, ∃ j ∈ S i, 0 < j ∧ j ≤ m) :
  (∏ i ∈ s, (∏ j ∈ S i, PolygonRotations.z m Q j) ^ e i =
      ∏ j ∈ Finset.range (m + 1), PolygonRotations.z m Q j ^ if j = 0 then 0 else 1) ↔
    (∀ j ≤ m, (∑ i ∈ s, if j ∈ S i then e i else 0) = if j = 0 then 0 else 1) ∧ ∀ i ∈ s, e i ≤ 1

```
