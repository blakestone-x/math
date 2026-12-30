import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Tactic

open scoped BigOperators
namespace EmergencyCompression

variable {V J E : Type*} [Fintype V] [DecidableEq V] [Fintype J] 

def Feasible (cost : V → E → ℝ) (b : V → ℝ) : Prop :=
  ∀ e, ∃ v, cost v e ≤ b v

noncomputable def support (b : V → ℝ) : Finset V :=
  Finset.univ.filter fun v => 0 < b v

noncomputable def big (R : J → ℝ) (τ : ℝ) : Finset J :=
  Finset.univ.filter fun j => τ < R j

noncomputable def compressed (H : Finset V) (p : V → ℝ) (R : J → ℝ)
    (τ q : ℝ) (localSite : J → V) (v : V) : ℝ :=
  (if v ∈ H then p v + 2*τ else 0) +
    ∑ j ∈ big R τ, if localSite j = v then R j + q/2 else 0

omit [Fintype V] in
theorem compressed_nonnegative (H : Finset V) (p : V → ℝ) (R : J → ℝ)
    (τ q : ℝ) (localSite : J → V) (hp : ∀ v, 0 ≤ p v) (hR : ∀ j, 0 ≤ R j)
    (ht : 0 < τ) (hq : 0 ≤ q) (v : V) :
    0 ≤ compressed H p R τ q localSite v := by
  unfold compressed
  apply add_nonneg
  · split <;> linarith [hp v]
  · apply Finset.sum_nonneg
    intro j hj
    split <;> linarith [hR j]

omit [Fintype V] in
theorem heavy_retained (H : Finset V) (p : V → ℝ) (R : J → ℝ)
    (τ q : ℝ) (localSite : J → V) (hR : ∀ j, 0 ≤ R j)
    (hq : 0 ≤ q) {v : V} (hv : v ∈ H) :
    p v + 2*τ ≤ compressed H p R τ q localSite v := by
  unfold compressed
  rw [if_pos hv]
  have h : 0 ≤ ∑ j ∈ big R τ, if localSite j = v then R j + q/2 else 0 := by
    apply Finset.sum_nonneg
    intro j hj
    split <;> linarith [hR j]
  linarith

omit [Fintype V] in
theorem local_retained (H : Finset V) (p : V → ℝ) (R : J → ℝ)
    (τ q : ℝ) (localSite : J → V) (hp : ∀ v, 0 ≤ p v)
    (hR : ∀ j, 0 ≤ R j) (ht : 0 < τ) (hq : 0 ≤ q) {j : J}
    (hj : j ∈ big R τ) :
    R j + q/2 ≤ compressed H p R τ q localSite (localSite j) := by
  unfold compressed
  have h1 : 0 ≤ (if localSite j ∈ H then p (localSite j) + 2*τ else 0) := by
    split <;> linarith [hp (localSite j)]
  have h2 := Finset.single_le_sum (f := fun i => if localSite i = localSite j then R i + q/2 else 0)
    (fun i _ => by dsimp; split <;> linarith [hR i]) hj
  simp at h2
  linarith

omit [Fintype V] in
theorem compressed_feasible (H : Finset V) (p : V → ℝ) (R : J → ℝ)
    (τ q : ℝ) (localSite access : J → V) (cost : V → E → ℝ)
    (deleted : E → Prop) (component : E → J)
    (hp : ∀ v, 0 ≤ p v) (hR : ∀ j, 0 ≤ R j) (ht : 0 < τ) (hq : 0 ≤ q)
    (hD : ∀ e, deleted e → ∃ v ∈ H, cost v e ≤ p v)
    (hA : ∀ j, access j ∈ H)
    (hSmall : ∀ e, ¬ deleted e → cost (access (component e)) e ≤
       p (access (component e)) + 2 * R (component e))
    (hLarge : ∀ e, ¬ deleted e → cost (localSite (component e)) e ≤
      R (component e) + q/2) :
    Feasible cost (compressed H p R τ q localSite) := by
  intro e
  by_cases hd : deleted e
  · obtain ⟨v,hv,hc⟩ := hD e hd
    exact ⟨v, by linarith [heavy_retained H p R τ q localSite hR hq hv]⟩
  · by_cases hb : τ < R (component e)
    · exact ⟨localSite (component e), (hLarge e hd).trans
        (local_retained H p R τ q localSite hp hR ht hq (by simp [big,hb]))⟩
    · exact ⟨access (component e), by
        linarith [hSmall e hd, heavy_retained H p R τ q localSite hR hq (hA (component e))]⟩

theorem compressed_support (H : Finset V) (p : V → ℝ) (R : J → ℝ)
    (τ q : ℝ) (localSite : J → V) :
    (support (compressed H p R τ q localSite)).card ≤ H.card + (big R τ).card := by
  classical
  have hsub : support (compressed H p R τ q localSite) ⊆ H ∪ (big R τ).image localSite := by
    intro v hv
    by_contra hn
    have hnh : v ∉ H := fun h => hn (Finset.mem_union_left _ h)
    have hnl : ∀ j ∈ big R τ, localSite j ≠ v := by
      intro j hj he
      exact hn (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨j,hj,he⟩))
    have hz : compressed H p R τ q localSite v = 0 := by
      unfold compressed
      rw [if_neg hnh]
      simp only [zero_add]
      apply Finset.sum_eq_zero
      intro j hj
      rw [if_neg (hnl j hj)]
    simp [support,hz] at hv
  exact (Finset.card_le_card hsub).trans ((Finset.card_union_le _ _).trans
    (Nat.add_le_add_left Finset.card_image_le _))

theorem compressed_sum (H : Finset V) (p : V → ℝ) (R : J → ℝ)
    (τ q : ℝ) (localSite : J → V) :
    ∑ v, compressed H p R τ q localSite v =
      (∑ v ∈ H, p v) + 2 * H.card * τ +
      (∑ j ∈ big R τ, R j) + (big R τ).card * q/2 := by
  classical
  unfold compressed
  rw [Finset.sum_add_distrib, Finset.sum_comm]
  have hH : (∑ v : V, if v ∈ H then p v + 2*τ else 0) =
      ∑ v ∈ H, (p v + 2*τ) := by simp
  rw [hH]
  have hJ : (∑ j ∈ big R τ, ∑ v : V, if localSite j = v then R j + q/2 else 0) =
      ∑ j ∈ big R τ, (R j + q/2) := by
    apply Finset.sum_congr rfl
    intro j hj
    simp
  rw [hJ, Finset.sum_add_distrib, Finset.sum_add_distrib]
  simp only [Finset.sum_const, nsmul_eq_mul]
  ring

theorem large_count (R : J → ℝ) (τ S : ℝ) (hR : ∀ j, 0 ≤ R j)
    (ht : 0 < τ) (hs : ∑ j, R j ≤ S) :
    ((big R τ).card : ℝ) ≤ S / τ := by
  apply (le_div_iff₀ ht).2
  have h1 : ((big R τ).card : ℝ)*τ ≤ ∑ j ∈ big R τ, R j := by
    simpa using (Finset.sum_le_sum (s := big R τ) (f := fun _ => τ) (g := R)
      (fun j hj => le_of_lt (by simpa [big] using hj)))
  exact h1.trans ((Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun j _ _ => hR j)).trans hs)

theorem compression_bound (H : Finset V) (p : V → ℝ) (R : J → ℝ)
    (τ q S : ℝ) (localSite : J → V) (hR : ∀ j, 0 ≤ R j)
    (ht : 0 < τ) (hq : 0 ≤ q)
    (hbudget : (∑ v ∈ H, p v) + (∑ j, R j) ≤ S)
    (hh : 0 ≤ ∑ v ∈ H, p v) :
    (∑ v, compressed H p R τ q localSite v) ≤ S + 2*H.card*τ + q*S/(2*τ) := by
  rw [compressed_sum]
  have hS : ∑ j, R j ≤ S := by linarith
  have hcnt := large_count R τ S hR ht hS
  have hmass : ∑ j ∈ big R τ, R j ≤ ∑ j, R j :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun j _ _ => hR j)
  have hmul := mul_le_mul_of_nonneg_right hcnt hq
  calc
    _ ≤ S + 2*H.card*τ + (S/τ)*q/2 := by linarith
    _ = _ := by ring

theorem harmonic_choice {K : ℕ} (a : ℕ → ℝ) (S ε : ℝ)
    (hK : 0 < K) (hε : 0 < ε) (hS : 0 < S)
    (hs : ∑ i ∈ Finset.range K, a (i+1) ≤ S)
    (hh : 4/ε^2 ≤ ∑ i ∈ Finset.range K, (1:ℝ)/(i+1)) :
    ∃ i ∈ Finset.range K, ((i+1:ℕ):ℝ)*a (i+1) ≤ ε^2*S/4 := by
  by_contra! h
  have hterm : ∀ i ∈ Finset.range K,
      (ε^2*S/4) * (1/((i:ℝ)+1)) < a (i+1) := by
    intro i hi
    have hi' := h i hi
    push_cast at hi'
    rw [mul_one_div]
    apply (div_lt_iff₀ (by positivity : 0 < (i:ℝ)+1)).2
    linarith
  have hm := Finset.sum_lt_sum (fun i hi => (hterm i hi).le)
    (show ∃ i ∈ Finset.range K, (ε^2*S/4)*(1/((i:ℝ)+1)) < a (i+1) from
      ⟨0, Finset.mem_range.mpr hK, hterm 0 (Finset.mem_range.mpr hK)⟩)
  rw [← Finset.mul_sum] at hm
  have hpos : 0 ≤ ε^2*S/4 := by positivity
  have hl := mul_le_mul_of_nonneg_left hh hpos
  have hedge : ε^2*S/4*(4/ε^2) = S := by field_simp
  rw [hedge] at hl
  linarith

theorem tuned_budget (k : ℕ) (q S ε : ℝ) (hk : 0 < k) (hs : 0 < S)
    (he : 0 < ε) (hgap : (k:ℝ)*q ≤ ε^2*S/4) :
    let τ := ε*S/(4*k)
    0 < τ ∧ S + 2*k*τ + q*S/(2*τ) ≤ (1+ε)*S ∧
    (k:ℝ)+S/τ = k*(1+4/ε) := by
  dsimp only
  have hk' : (0:ℝ)<k := by exact_mod_cast hk
  have ht : 0 < ε*S/(4*(k:ℝ)) := by positivity
  have h1 : 2*(k:ℝ)*(ε*S/(4*k)) = ε*S/2 := by field_simp; ring
  have h2 : q*S/(2*(ε*S/(4*k))) = 2*k*q/ε := by field_simp; ring
  have h3 : 2*(k:ℝ)*q/ε ≤ ε*S/2 := by
    apply (div_le_iff₀ he).2
    nlinarith
  refine ⟨ht, ?_, ?_⟩
  · rw [h1,h2]
    nlinarith
  · field_simp

theorem uniform_compression
    (p : V → ℝ) (cost : V → E → ℝ) (S ε : ℝ) (K : ℕ)
    (H : ℕ → Finset V) (R : ℕ → J → ℝ) (q : ℕ → ℝ)
    (localSite access : ℕ → J → V) (deleted : ℕ → E → Prop)
    (component : ℕ → E → J)
    (hp : ∀ v, 0 ≤ p v) (hS : 0 < S) (hε : 0 < ε) (hK : 0 < K)
    (hgap : ∑ i ∈ Finset.range K, q (i+1) ≤ S)
    (hh : 4/ε^2 ≤ ∑ i ∈ Finset.range K, (1:ℝ)/(i+1))
    (hcard : ∀ k, 1 ≤ k → k ≤ K → (H k).card = k)
    (hR : ∀ k j, 0 ≤ R k j) (hq : ∀ k, 0 ≤ q k)
    (hbudget : ∀ k, (∑ v ∈ H k, p v) + ∑ j, R k j ≤ S)
    (hD : ∀ k e, deleted k e → ∃ v ∈ H k, cost v e ≤ p v)
    (hA : ∀ k j, access k j ∈ H k)
    (hSmall : ∀ k e, ¬ deleted k e → cost (access k (component k e)) e ≤
       p (access k (component k e)) + 2*R k (component k e))
    (hLarge : ∀ k e, ¬ deleted k e → cost (localSite k (component k e)) e ≤
       R k (component k e) + q k/2) :
    ∃ b : V → ℝ, (∀ v, 0 ≤ b v) ∧ Feasible cost b ∧
      (∑ v, b v) ≤ (1+ε)*S ∧ ((support b).card : ℝ) ≤ K*(1+4/ε) := by
  obtain ⟨i,hi,hqi⟩ := harmonic_choice (K := K) q S ε hK hε hS hgap hh
  let k := i+1
  have hk : 0 < k := by dsimp [k]; omega
  have hkK : k ≤ K := by dsimp [k]; exact Finset.mem_range.mp hi
  have hc := hcard k (by omega) hkK
  let τ := ε*S/(4*k)
  obtain ⟨ht,hb,hn⟩ := tuned_budget k (q k) S ε hk hS hε hqi
  let b := compressed (H k) p (R k) τ (q k) (localSite k)
  have hH : 0 ≤ ∑ v ∈ H k, p v := Finset.sum_nonneg (fun v _ => hp v)
  refine ⟨b, compressed_nonnegative _ _ _ _ _ _ hp (hR k) ht (hq k),
    compressed_feasible _ _ _ _ _ _ _ _ _ _ hp (hR k) ht (hq k)
      (hD k) (hA k) (hSmall k) (hLarge k), ?_, ?_⟩
  · have he := compression_bound (H k) p (R k) τ (q k) S (localSite k)
      (hR k) ht (hq k) (hbudget k) hH
    rw [hc] at he
    exact he.trans hb
  · have hn1 := compressed_support (H k) p (R k) τ (q k) (localSite k)
    rw [hc] at hn1
    have hn2 : ((support b).card : ℝ) ≤ (k:ℝ)+(big (R k) τ).card := by exact_mod_cast hn1
    have hsR : ∑ j, R k j ≤ S := by linarith [hbudget k]
    have hn3 := large_count (R k) τ S (hR k) ht hsR
    calc
      _ ≤ (k:ℝ)+S/τ := by linarith
      _ = k*(1+4/ε) := hn
      _ ≤ K*(1+4/ε) := mul_le_mul_of_nonneg_right (by exact_mod_cast hkK) (by positivity)

noncomputable def harmonic (n : ℕ) : ℝ := ∑ i ∈ Finset.range n, (1:ℝ)/(i+1)

theorem harmonic_double (n : ℕ) (hn : 0 < n) :
    harmonic n + 1/2 ≤ harmonic (n+n) := by
  unfold harmonic
  rw [Finset.sum_range_add]
  have hterm : ∀ i ∈ Finset.range n, (1:ℝ)/(2*n) ≤ 1/((n+i:ℕ)+1) := by
    intro i hi
    have hh : n+i+1 ≤ 2*n := by have := Finset.mem_range.mp hi; omega
    have hcast : ((n+i:ℕ):ℝ)+1 ≤ 2*(n:ℝ) := by exact_mod_cast hh
    apply one_div_le_one_div_of_le (by positivity)
    exact hcast
  have hs := Finset.sum_le_sum hterm
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul] at hs
  have hcancel : (n:ℝ)*(1/(2*n)) = 1/2 := by
    have : (n:ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hn)
    field_simp
  rw [hcancel] at hs
  linarith

theorem harmonic_pow_two (m : ℕ) :
    1+(m:ℝ)/2 ≤ harmonic (2^m) := by
  induction m with
  | zero => simp [harmonic]
  | succ m ih =>
    rw [pow_succ, Nat.mul_two]
    have hp := harmonic_double (2^m) (by positivity)
    push_cast
    linarith

theorem harmonic_threshold (ε : ℝ) :
    ∃ K : ℕ, 0 < K ∧ 4/ε^2 ≤ harmonic K := by
  obtain ⟨m,hm⟩ := exists_nat_gt (8/ε^2)
  have h8 : 8/ε^2 = 2*(4/ε^2) := by ring
  rw [h8] at hm
  exact ⟨2^m, by positivity, by linarith [harmonic_pow_two m]⟩

-- Source service-walk principle: each traversed edge is coverable by a
-- prefix of the walk. No exclusive edge can lie in a feasible service walk.
theorem service_walk_avoids_deleted {F : Type*} (w : F → ℝ)
    (p : ℝ) (deleted : F → Prop) (walk : List F)
    (hw : ∀ f, 0 ≤ w f) (hwalk : (walk.map w).sum ≤ p)
    (hprefix : ∀ (pre post : List F) (f : F),
       walk = pre ++ f :: post → (pre.map w).sum + w f ≤ p → ¬ deleted f) :
    ∀ f ∈ walk, ¬ deleted f := by
  intro f hf
  obtain ⟨pre,post,he⟩ := List.append_of_mem hf
  apply hprefix pre post f he
  have hnonneg : ∀ l : List F, 0 ≤ (l.map w).sum := by
    intro l
    induction l with
    | nil => simp
    | cons a l ih => simp only [List.map_cons,List.sum_cons]; linarith [hw a]
  rw [he,List.map_append,List.sum_append,List.map_cons,List.sum_cons] at hwalk
  linarith [hnonneg post]

end EmergencyCompression

#print axioms EmergencyCompression.compressed_nonnegative
#print axioms EmergencyCompression.heavy_retained
#print axioms EmergencyCompression.local_retained
#print axioms EmergencyCompression.compressed_feasible
#print axioms EmergencyCompression.compressed_support
#print axioms EmergencyCompression.compressed_sum
#print axioms EmergencyCompression.large_count
#print axioms EmergencyCompression.compression_bound
#print axioms EmergencyCompression.harmonic_choice
#print axioms EmergencyCompression.tuned_budget
#print axioms EmergencyCompression.uniform_compression
#print axioms EmergencyCompression.harmonic_double
#print axioms EmergencyCompression.harmonic_pow_two
#print axioms EmergencyCompression.harmonic_threshold
#print axioms EmergencyCompression.service_walk_avoids_deleted
