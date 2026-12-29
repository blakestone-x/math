import Mathlib.Tactic
open scoped BigOperators
namespace UniformElectionFormal
theorem choose_two_int (m : ℕ) : 2 * (m.choose 2 : ℤ) = (m:ℤ)*((m:ℤ)-1) := by
  have h := Nat.mul_div_cancel' (even_iff_two_dvd.mp (Nat.even_mul_pred_self m))
  rw [← Nat.choose_two_right] at h
  cases m with
  | zero => decide
  | succ m =>
    have hh := congrArg (fun a : ℕ => (a : ℤ)) h
    push_cast at hh ⊢
    nlinarith
def sentinelScore (h m e : ℕ) : ℤ :=
  1-2*(h:ℤ)^2-(m:ℤ)+(4*(h:ℤ)-1)*(m:ℤ)-4*(m.choose 2:ℤ)-2*(e:ℤ)
theorem sentinel_identity (h m e : ℕ) :
    sentinelScore h m e = 1-2*((m:ℤ)-(h:ℤ))^2-2*(e:ℤ) := by
  unfold sentinelScore
  linarith [choose_two_int m]
theorem sentinel_positive_iff (h m e : ℕ) :
    0 < sentinelScore h m e ↔ m=h ∧ e=0 := by
  rw [sentinel_identity]
  constructor
  · intro H
    have he : e=0 := by
      by_contra hn
      have hh : (1:ℤ) ≤ (e:ℤ) := by omega
      nlinarith [sq_nonneg ((m:ℤ)-(h:ℤ))]
    have hm : m=h := by
      by_contra hn
      have hsplit : (m:ℤ)-(h:ℤ)≤ -1 ∨ 1≤(m:ℤ)-(h:ℤ) := by omega
      rcases hsplit with hh|hh
      · nlinarith [mul_nonneg (show 0≤(h:ℤ)-(m:ℤ)-1 by omega) (show 0≤(h:ℤ)-(m:ℤ)+1 by omega)]
      · nlinarith [mul_nonneg (show 0≤(m:ℤ)-(h:ℤ)-1 by omega) (show 0≤(m:ℤ)-(h:ℤ)+1 by omega)]
    exact ⟨hm,he⟩
  · rintro ⟨rfl,rfl⟩
    simp
theorem sentinel_nonwitness (h m e : ℕ) (hn : ¬(m=h ∧ e=0)) :
    sentinelScore h m e ≤ -1 := by
  rw [sentinel_identity]
  have hmod : (m:ℤ)-(h:ℤ)=0 ∨ (m:ℤ)-(h:ℤ)≤ -1 ∨ 1≤(m:ℤ)-(h:ℤ) := by omega
  rcases hmod with h0|hneg|hpos
  · have he : 1≤e := by omega
    rw [h0]
    norm_num
    omega
  · nlinarith [mul_nonneg (show 0≤(h:ℤ)-(m:ℤ)-1 by omega) (show 0≤(h:ℤ)-(m:ℤ)+1 by omega)]
  · nlinarith [mul_nonneg (show 0≤(m:ℤ)-(h:ℤ)-1 by omega) (show 0≤(m:ℤ)-(h:ℤ)+1 by omega)]
def edgeCount {V : Type*} [DecidableEq V] (edges : Finset (Finset V)) (W : Finset V) : ℕ :=
  (edges.filter fun e => e ⊆ W).card
theorem actual_sentinel_graph {V : Type*} [DecidableEq V] (edges : Finset (Finset V))
    (W : Finset V) (h : ℕ) :
    0 < sentinelScore h W.card (edgeCount edges W) ↔
      W.card=h ∧ ∀ e ∈ edges, ¬ e⊆W := by
  rw [sentinel_positive_iff]
  simp [edgeCount,Finset.card_eq_zero,Finset.filter_eq_empty_iff]
theorem product_min (B b q x y : ℤ) (hB : b < B) (hq : B<q) (ht : q≤B+b)
    (_hx : 0≤x) (_hy : 0≤y) (hxB : x≤B) (hyb : y≤b) (hs : x+y=q)
    (hne : x≠B) : B*(q-B)<x*y := by
  have h1 : 0<B-x := by omega
  have h2 : 0<B-y := by omega
  nlinarith [mul_pos h1 h2]
theorem product_penalty (H M p q J K : ℤ)
    (hH : 2*M < H) (hp : p<q) (hJ : |J|≤M) (hK : |K|≤M) :
    -H*q+K < -H*p+J := by
  have hM : 0≤M := (abs_nonneg J).trans hJ
  have h0 : 0≤H := by omega
  have h1 : 0≤q-p-1 := by omega
  have hj := abs_le.mp hJ
  have hk := abs_le.mp hK
  nlinarith [mul_nonneg h0 h1]
theorem rank_margin (B R M rv ru av au : ℤ)
    (hB : 1≤B) (hM : 0≤M) (hR : 2*M<R) (hRk : R≤rv-ru)
    (hv : |av|≤M) (hu : |au|≤M) :
    B*ru+au < B*rv+av := by
  have hp : 0≤rv-ru := by omega
  have hv' := abs_le.mp hv
  have hu' := abs_le.mp hu
  nlinarith [mul_nonneg (show 0≤B-1 by omega) hp]
theorem dummy_beats (H r a x : ℤ) (hr : r<H) (ha : a<0) (hx : 0≤x) :
    a+x*(-H+r)<0 := by nlinarith [mul_nonneg hx (show 0≤H-r by omega)]
theorem tie_break_strict (D F G p q : ℤ) (hD : 0<D) (hFG : F<G)
    (hP : |p-q|<D) : D*F+p < D*G+q := by
  have h := abs_lt.mp hP
  nlinarith [mul_nonneg (le_of_lt hD) (show 0≤G-F-1 by omega)]
theorem tie_break_distinct (D F G p q : ℤ) (hD : 0<D) (hpq : p≠q)
    (hP : |p-q|<D) : D*F+p ≠ D*G+q := by
  rcases lt_trichotomy F G with h|rfl|h
  · exact ne_of_lt (tie_break_strict D F G p q hD h hP)
  · omega
  · have hP' : |q-p|<D := by rwa [abs_sub_comm]
    exact ne_of_gt (tie_break_strict D G F q p hD h hP')
theorem pair_filter {V : Type*} [DecidableEq V] (C S : Finset V) (hS : S⊆C) :
    ((C.powersetCard 2).filter fun e => e⊆S) = S.powersetCard 2 := by
  ext e
  simp only [Finset.mem_filter,Finset.mem_powersetCard]
  exact ⟨fun h => ⟨h.2,h.1.2⟩,fun h => ⟨⟨h.1.trans hS,h.2⟩,h.1⟩⟩
theorem pair_linear_sum {V : Type*} [DecidableEq V] (P S : Finset V) :
    (P∩S).card = ∑ v ∈ S, (if v∈P then 1 else 0 : ℕ) := by
  rw [← Finset.sum_filter]
  have he : S.filter (fun v => v∈P) = P∩S := by ext v; simp [and_comm]
  rw [he]
  simp
theorem pair_incidence_sum {V : Type*} [DecidableEq V] (C S : Finset V)
    (e : Finset V → ℤ) :
    (∑ P ∈ C.powersetCard 2, e P * ((P∩S).card:ℤ)) =
      ∑ v ∈ S, ∑ P ∈ C.powersetCard 2, (if v∈P then e P else 0) := by
  simp only [pair_linear_sum,Nat.cast_sum,Nat.cast_ite,Nat.cast_one,Nat.cast_zero,Finset.mul_sum,mul_ite,mul_one,mul_zero]
  rw [Finset.sum_comm]
theorem pair_gain_scaled (A B β τ : ℤ) (_hB : 0≤B)
    (h : 0≤A*(β+τ)) : A*(B*|β+τ|)=B*|A| *(β+τ) := by
  rcases le_total 0 A with hA|hA
  · rw [abs_of_nonneg hA]
    by_cases h0 : A=0
    · simp [h0]
    have hp : 0≤β+τ := by
      by_contra hn
      have hn' : β+τ<0 := lt_of_not_ge hn
      have hA' : 0<A := lt_of_le_of_ne hA (Ne.symm h0)
      exact (not_lt_of_ge h) (mul_neg_of_pos_of_neg hA' hn')
    rw [abs_of_nonneg hp]
    ring
  · rw [abs_of_nonpos hA]
    by_cases h0 : A=0
    · simp [h0]
    have hp : β+τ≤0 := by
      by_contra hn
      have hn' : 0<β+τ := lt_of_not_ge hn
      have hA' : A<0 := lt_of_le_of_ne hA h0
      exact (not_lt_of_ge h) (mul_neg_of_neg_of_pos hA' hn')
    rw [abs_of_nonpos hp]
    ring
def quadratic {V : Type*} [DecidableEq V] (α : V→ℤ) (β : Finset V→ℤ) (S : Finset V) : ℤ :=
  (∑ v ∈ S, α v)+(∑ P ∈ S.powersetCard 2,β P)
def scaledBallots {V : Type*} [DecidableEq V] (C S : Finset V) (A B : ℤ)
    (L : V→ℤ) (e : Finset V→ℤ) : ℤ :=
    B*(∑ v ∈ S,L v) +
    (∑ P ∈ C.powersetCard 2, B*e P*((P∩S).card:ℤ)) +
    (∑ P ∈ C.powersetCard 2, if P⊆S then A*e P else 0)
theorem actual_ballot_shift {V : Type*} [DecidableEq V] (C S : Finset V) (hS : S⊆C)
    (A B K τ : ℤ) (α : V→ℤ) (β : Finset V→ℤ) (L : V→ℤ) (e : Finset V→ℤ)
    (hL : ∀ v∈C, L v+(∑ P ∈ C.powersetCard 2, if v∈P then e P else 0)=K+|A| *α v)
    (he : ∀ P∈C.powersetCard 2, A*e P=B*|A| *(β P+τ)) :
    scaledBallots C S A B L e =
      B*|A| *quadratic α β S+B*K*(S.card:ℤ)+B*|A| *τ*(S.card.choose 2:ℤ) := by
  unfold scaledBallots quadratic
  rw [pair_incidence_sum C S (fun P => B*e P)]
  have hh : (∑ v ∈ S, ∑ P ∈ C.powersetCard 2, if v∈P then B*e P else 0) =
      B*(∑ v ∈ S,∑ P ∈ C.powersetCard 2, if v∈P then e P else 0) := by
    simp only [Finset.mul_sum,mul_ite,mul_zero]
  rw [hh,← mul_add,← Finset.sum_add_distrib]
  have hsL : (∑ v ∈ S, (L v + ∑ P ∈ C.powersetCard 2, if v∈P then e P else 0)) =
      ∑ v ∈ S, (K+|A| *α v) := by
    apply Finset.sum_congr rfl
    intro v hv
    exact hL v (hS hv)
  rw [hsL,← Finset.sum_filter,pair_filter C S hS]
  have hsE : (∑ P ∈ S.powersetCard 2, A*e P) = ∑ P ∈ S.powersetCard 2, B*|A| *(β P+τ) := by
    apply Finset.sum_congr rfl
    intro P hP
    have hmem := Finset.mem_powersetCard.mp hP
    exact he P (Finset.mem_powersetCard.mpr ⟨hmem.1.trans hS,hmem.2⟩)
  rw [hsE]
  simp only [mul_add,Finset.sum_add_distrib,Finset.sum_const, nsmul_eq_mul,Finset.card_powersetCard,← Finset.mul_sum]
  ring
theorem realize_counts {V : Type*} [DecidableEq V] (C : Finset V)
    (A B : ℤ) (_hA : A≠0) (hB : 0<B) (α : V→ℤ) (β : Finset V→ℤ) :
    ∃ (K τ : ℤ) (L : V→ℤ) (e : Finset V→ℤ),
      (∀ v∈C, 0≤L v) ∧
      (∀ P∈C.powersetCard 2, 0≤e P) ∧
      (∀ S⊆C, scaledBallots C S A B L e =
        B*|A| *quadratic α β S+B*K*(S.card:ℤ)+B*|A| *τ*(S.card.choose 2:ℤ)) := by
  let M : ℤ := ∑ P ∈ C.powersetCard 2, |β P|
  let τ : ℤ := if 0<A then M else -M
  let e : Finset V→ℤ := fun P => B*|β P+τ|
  let w : V→ℤ := fun v => |A| *α v-(∑ P ∈ C.powersetCard 2, if v∈P then e P else 0)
  let K : ℤ := ∑ v ∈ C, |w v|
  let L : V→ℤ := fun v => K+w v
  refine ⟨K,τ,L,e,?_,?_,?_⟩
  · intro v hv
    have hK : |w v|≤K := Finset.single_le_sum (fun i _ => abs_nonneg (w i)) hv
    dsimp [L]
    linarith [neg_abs_le (w v)]
  · intro P _
    exact mul_nonneg (le_of_lt hB) (abs_nonneg _)
  · intro S hS
    apply actual_ballot_shift C S hS A B K τ α β L e
    · intro v _
      dsimp [L,w]
      ring
    · intro P hP
      apply pair_gain_scaled A B (β P) τ (le_of_lt hB)
      have hM : |β P|≤M := Finset.single_le_sum (fun i _ => abs_nonneg (β i)) hP
      by_cases hp:0<A
      · have hτ : τ=M := if_pos hp
        rw [hτ]
        exact mul_nonneg (le_of_lt hp) (by linarith [neg_abs_le (β P)])
      · have hτ : τ= -M := if_neg hp
        rw [hτ]
        exact mul_nonneg_of_nonpos_of_nonpos (by omega) (by linarith [le_abs_self (β P)])
theorem all_sizes_comparison {V : Type*} [DecidableEq V] (C : Finset V)
    (A B : ℤ) (hA : A≠0) (hB : 0<B) (α : V→ℤ) (β : Finset V→ℤ) :
    ∃ (L : V→ℤ) (e : Finset V→ℤ),
      (∀ v∈C, 0≤L v) ∧ (∀ P∈C.powersetCard 2, 0≤e P) ∧
      ∀ S T : Finset V, S⊆C → T⊆C → S.card=T.card →
        (scaledBallots C S A B L e < scaledBallots C T A B L e ↔ quadratic α β S < quadratic α β T) := by
  obtain ⟨K,τ,L,e,hL,he,h⟩ := realize_counts C A B hA hB α β
  refine ⟨L,e,hL,he,?_⟩
  intro S T hs ht hcard
  rw [h S hs,h T ht,hcard]
  have hp : 0<B*|A| := mul_pos hB (abs_pos.mpr hA)
  simp only [add_lt_add_iff_right]
  exact mul_lt_mul_iff_of_pos_left hp
#print axioms choose_two_int
#print axioms sentinel_identity
#print axioms sentinel_positive_iff
#print axioms sentinel_nonwitness
#print axioms actual_sentinel_graph
#print axioms product_min
#print axioms product_penalty
#print axioms rank_margin
#print axioms dummy_beats
#print axioms tie_break_strict
#print axioms tie_break_distinct
#print axioms pair_filter
#print axioms pair_linear_sum
#print axioms pair_incidence_sum
#print axioms pair_gain_scaled
#print axioms actual_ballot_shift
#print axioms realize_counts
#print axioms all_sizes_comparison
end UniformElectionFormal
