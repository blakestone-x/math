import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

namespace BlockSearch
open scoped BigOperators
abbrev X (L n : ℕ) := Fin L × Fin n
abbrev Mat (L n : ℕ) := Matrix (X L n) (X L n) ℝ

noncomputable def W (L n : ℕ) : Mat L n := fun x y =>
  if x.1 = y.1 then 1 / (n : ℝ) else 0

noncomputable def G (L n : ℕ) : Mat L n := fun _ _ =>
  1 / ((L : ℝ) * n)

noncomputable def P (L n : ℕ) (δ : ℝ) : Mat L n :=
  (1 - δ) • W L n + δ • G L n

theorem W_row {L n : ℕ} (hn : 0 < n) (x : X L n) :
    ∑ y, W L n x y = 1 := by
  rw [Fintype.sum_prod_type]
  simp only [W]
  rw [Finset.sum_eq_single x.1]
  · simp; field_simp
  · intro y hy hne; simp [Ne.symm hne]
  · simp

theorem G_row {L n : ℕ} (hL : 0 < L) (hn : 0 < n) (x : X L n) :
    ∑ y, G L n x y = 1 := by
  simp [G]
  field_simp

theorem P_row {L n : ℕ} (hL : 0 < L) (hn : 0 < n) (δ : ℝ) (x : X L n) :
    ∑ y, P L n δ x y = 1 := by
  simp [P, Finset.sum_add_distrib, ← Finset.mul_sum, W_row hn, G_row hL hn]

theorem P_symm {L n : ℕ} (δ : ℝ) (x y : X L n) :
    P L n δ x y = P L n δ y x := by
  simp [P, W, G, eq_comm]

theorem P_positive {L n : ℕ} (hL : 0 < L) (hn : 0 < n) {δ : ℝ}
    (hδ : 0 < δ) (hδ1 : δ ≤ 1) (x y : X L n) :
    0 < P L n δ x y := by
  simp only [P, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, W, G]
  have hA : 0 ≤ 1 - δ := sub_nonneg.mpr hδ1
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hL' : (0 : ℝ) < L := by exact_mod_cast hL
  split <;> positivity

theorem W_mul_W {L n : ℕ} (hn : 0 < n) : W L n * W L n = W L n := by
  ext x y
  simp only [Matrix.mul_apply, W, Fintype.sum_prod_type]
  by_cases h : x.1 = y.1
  · rw [Finset.sum_eq_single x.1]
    · simp [h]; field_simp
    · intro k hk hne; simp [Ne.symm hne]
    · simp
  · simp [h]

theorem W_mul_G {L n : ℕ} (hn : 0 < n) : W L n * G L n = G L n := by
  ext x y
  simp [Matrix.mul_apply, G, ← Finset.sum_mul, W_row hn]

theorem G_mul_W {L n : ℕ} (hn : 0 < n) : G L n * W L n = G L n := by
  ext x y
  simp only [Matrix.mul_apply, G]
  rw [← Finset.mul_sum]
  have hsym : ∀ z, W L n z y = W L n y z := by
    intro z
    simp [W, eq_comm]
  simp [hsym, W_row hn]

theorem G_mul_G {L n : ℕ} (hL : 0 < L) (hn : 0 < n) : G L n * G L n = G L n := by
  ext x y
  change ∑ z, G L n x z * (1 / ((L:ℝ)*n)) = _
  rw [← Finset.sum_mul, G_row hL hn, one_mul]
  rfl

noncomputable def mixture (L n : ℕ) (a : ℝ) : Mat L n :=
  a • W L n + (1-a) • G L n

theorem mixture_mul {L n : ℕ} (hL : 0 < L) (hn : 0 < n) (a b : ℝ) :
    mixture L n a * mixture L n b = mixture L n (a*b) := by
  simp only [mixture, add_mul, mul_add, smul_mul_assoc, mul_smul_comm,
    W_mul_W hn, W_mul_G hn, G_mul_W hn, G_mul_G hL hn]
  ext x y
  simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  ring

theorem P_power_succ {L n : ℕ} (hL : 0 < L) (hn : 0 < n) (δ : ℝ) (k : ℕ) :
    P L n δ ^ (k+1) = mixture L n ((1-δ)^(k+1)) := by
  have he : P L n δ = mixture L n (1-δ) := by
    simp [P, mixture]
  induction k with
  | zero => simp [he]
  | succ k ih =>
    rw [pow_succ, ih, he, mixture_mul hL hn, ← pow_succ]

def marked {L n : ℕ} (A : Fin L) (I : Fin L → Fin n) (x : X L n) : Prop :=
  x.1 = A ∨ x.2 = I x.1

instance {L n : ℕ} (A : Fin L) (I : Fin L → Fin n) (x : X L n) :
    Decidable (marked A I x) := inferInstanceAs (Decidable (_ ∨ _))

noncomputable def hit {L n : ℕ} (A : Fin L) (I : Fin L → Fin n)
    (M : Mat L n) (x : X L n) : ℝ :=
  ∑ y, if marked A I y then M x y else 0

noncomputable def mass (L n : ℕ) : ℝ :=
  ((n : ℝ) + L - 1) / ((L : ℝ) * n)

theorem W_hit_unmarked {L n : ℕ} (A : Fin L) (I : Fin L → Fin n)
    (x : X L n) (hx : ¬ marked A I x) :
    hit A I (W L n) x = 1 / (n : ℝ) := by
  have hA : x.1 ≠ A := fun h => hx (Or.inl h)
  rw [hit, Fintype.sum_prod_type, Finset.sum_eq_single x.1]
  · simp [marked, W, hA]
  · intro k hk hne
    simp [W, Ne.symm hne]
  · simp

theorem G_hit {L n : ℕ} (A : Fin L) (I : Fin L → Fin n)
    (x : X L n) :
    hit A I (G L n) x = mass L n := by
  rw [hit, Fintype.sum_prod_type]
  have hf (k : Fin L) :
      (∑ j : Fin n, if marked A I (k,j) then G L n x (k,j) else 0) =
      (if k = A then (n : ℝ) else 1) * (1 / ((L : ℝ)*n)) := by
    by_cases h : k = A
    · simp [marked, G, h, nsmul_eq_mul]
    · simp [marked, G, h]
  simp_rw [hf]
  rw [← Finset.sum_mul]
  have he : ∑ k : Fin L, (if k = A then (n : ℝ) else 1) =
      (n : ℝ) + L - 1 := by
    rw [← Finset.sum_erase_add _ _ (Finset.mem_univ A)]
    have hsum : (∑ k ∈ (Finset.univ : Finset (Fin L)).erase A,
        if k = A then (n:ℝ) else 1) = ((L-1 : ℕ) : ℝ) := by
      rw [Finset.sum_congr rfl (fun k hk => if_neg (Finset.ne_of_mem_erase hk))]
      simp [Finset.card_erase_of_mem]
    rw [hsum, Nat.cast_sub (by have := A.isLt; omega)]
    norm_num
    ring
  rw [he]
  unfold mass
  ring

theorem hit_mixture {L n : ℕ} (A : Fin L) (I : Fin L → Fin n)
    (x : X L n) (hx : ¬ marked A I x) (a : ℝ) :
    hit A I (mixture L n a) x = a / n + (1-a)*mass L n := by
  have he (y : X L n) :
      (if marked A I y then mixture L n a x y else 0) =
      a*(if marked A I y then W L n x y else 0) +
      (1-a)*(if marked A I y then G L n x y else 0) := by
    split <;> simp_all [mixture]
  rw [hit]
  simp_rw [he]
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, ← hit, ← hit,
    W_hit_unmarked A I x hx, G_hit A I x]
  ring

theorem one_hit {L n : ℕ} (A : Fin L) (I : Fin L → Fin n)
    (x : X L n) (hx : ¬ marked A I x) (δ : ℝ) :
    hit A I (P L n δ) x = (1-δ)/n + δ*mass L n := by
  have he : P L n δ = mixture L n (1-δ) := by simp [P, mixture]
  rw [he, hit_mixture A I x hx]
  ring

theorem power_hit {L n : ℕ} (hL : 0 < L) (hn : 0 < n)
    (A : Fin L) (I : Fin L → Fin n) (x : X L n) (hx : ¬ marked A I x)
    (δ : ℝ) (k : ℕ) :
    hit A I (P L n δ ^ (k+1)) x =
      (1-δ)^(k+1)/n + (1-(1-δ)^(k+1))*mass L n := by
  rw [P_power_succ hL hn δ k, hit_mixture A I x hx]

/-- Finite killed recursion for avoiding the marked set for k subsequent updates. -/
noncomputable def survival {L n : ℕ} (A : Fin L) (I : Fin L → Fin n)
    (M : Mat L n) : ℕ → X L n → ℝ
  | 0, _ => 1
  | k+1, x => ∑ y, if marked A I y then 0 else M x y * survival A I M k y

theorem complement_hit {L n : ℕ} (A : Fin L) (I : Fin L → Fin n)
    (M : Mat L n) (hrow : ∀ x, ∑ y, M x y = 1) (x : X L n) :
    (∑ y, if marked A I y then 0 else M x y) = 1 - hit A I M x := by
  have he (y : X L n) :
      (if marked A I y then M x y else 0) + (if marked A I y then 0 else M x y) = M x y := by
    split <;> simp_all
  have h := Finset.sum_congr (s₁ := Finset.univ) rfl (fun y _ => he y)
  rw [Finset.sum_add_distrib, ← hit, hrow] at h
  linarith

theorem survival_constant {L n : ℕ} (A : Fin L) (I : Fin L → Fin n)
    (M : Mat L n) (h : ℝ) (hrow : ∀ x, ∑ y, M x y = 1)
    (hh : ∀ x, ¬ marked A I x → hit A I M x = h)
    (k : ℕ) (x : X L n) (hx : ¬ marked A I x) :
    survival A I M k x = (1-h)^k := by
  induction k generalizing x with
  | zero => simp [survival]
  | succ k ih =>
    rw [survival]
    have he (y : X L n) :
        (if marked A I y then 0 else M x y * survival A I M k y) =
        (if marked A I y then 0 else M x y) * (1-h)^k := by
      by_cases hy : marked A I y
      · simp [hy]
      · simp [hy, ih y hy]
    simp_rw [he]
    rw [← Finset.sum_mul, complement_hit A I M hrow, hh x hx, pow_succ]
    ring

theorem P_survival {L n : ℕ} (hL : 0 < L) (hn : 0 < n)
    (A : Fin L) (I : Fin L → Fin n) (δ : ℝ)
    (k : ℕ) (x : X L n) (hx : ¬ marked A I x) :
    survival A I (P L n δ) k x =
      (1 - ((1-δ)/n + δ*mass L n))^k :=
  survival_constant A I _ _ (P_row hL hn δ) (fun y hy => one_hit A I y hy δ) k x hx

noncomputable def averageP (L n : ℕ) (δ : ℝ) (τ : ℕ) : Mat L n :=
  (1/(τ:ℝ)) • ∑ k ∈ Finset.range τ, P L n δ ^ (k+1)

noncomputable def avgLocal (δ : ℝ) (τ : ℕ) :=
  (1/(τ:ℝ)) * ∑ k ∈ Finset.range τ, (1-δ)^(k+1)

theorem averageP_eq {L n : ℕ} (hL : 0 < L) (hn : 0 < n)
    (δ : ℝ) (τ : ℕ) (hτ : 0 < τ) :
    averageP L n δ τ = mixture L n (avgLocal δ τ) := by
  ext x y
  simp only [averageP, avgLocal, mixture, P_power_succ hL hn, Matrix.smul_apply,
    smul_eq_mul, Matrix.sum_apply, Matrix.add_apply, Finset.sum_add_distrib,
    ← Finset.sum_mul]
  rw [Finset.sum_sub_distrib]
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
  have hτ' : (τ : ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hτ)
  field_simp

theorem averaged_hit {L n : ℕ} (hL : 0 < L) (hn : 0 < n)
    (A : Fin L) (I : Fin L → Fin n) (x : X L n) (hx : ¬ marked A I x)
    (δ : ℝ) (τ : ℕ) (hτ : 0 < τ) :
    hit A I (averageP L n δ τ) x =
      avgLocal δ τ / n + (1-avgLocal δ τ)*mass L n := by
  rw [averageP_eq hL hn δ τ hτ, hit_mixture A I x hx]

theorem mixture_row {L n : ℕ} (hL : 0 < L) (hn : 0 < n) (a : ℝ) (x : X L n) :
    ∑ y, mixture L n a x y = 1 := by
  simp [mixture, Finset.sum_add_distrib, ← Finset.mul_sum, W_row hn, G_row hL hn]

theorem averageP_row {L n : ℕ} (hL : 0 < L) (hn : 0 < n)
    (δ : ℝ) (τ : ℕ) (hτ : 0 < τ) (x : X L n) :
    ∑ y, averageP L n δ τ x y = 1 := by
  rw [averageP_eq hL hn δ τ hτ, mixture_row hL hn]

theorem avg_survival {L n : ℕ} (hL : 0 < L) (hn : 0 < n)
    (A : Fin L) (I : Fin L → Fin n) (δ : ℝ)
    (τ : ℕ) (hτ : 0 < τ) (k : ℕ) (x : X L n) (hx : ¬ marked A I x) :
    survival A I (averageP L n δ τ) k x =
      (1 - (avgLocal δ τ/n + (1-avgLocal δ τ)*mass L n))^k :=
  survival_constant A I _ _ (averageP_row hL hn δ τ hτ)
    (fun y hy => averaged_hit hL hn A I y hy δ τ hτ) k x hx

/-- Exact stationary-start survival, including the time-zero test.
G is constant in its first coordinate, so x₀ is immaterial. -/
noncomputable def stationarySurvival {L n : ℕ} (A : Fin L) (I : Fin L → Fin n)
    (M : Mat L n) (k : ℕ) (x₀ : X L n) : ℝ :=
  ∑ y, if marked A I y then 0 else G L n x₀ y * survival A I M k y

theorem stationary_survival_constant {L n : ℕ} (hL : 0 < L) (hn : 0 < n)
    (A : Fin L) (I : Fin L → Fin n) (M : Mat L n) (h : ℝ)
    (hrow : ∀ x, ∑ y, M x y = 1)
    (hh : ∀ x, ¬ marked A I x → hit A I M x = h)
    (k : ℕ) (x₀ : X L n) :
    stationarySurvival A I M k x₀ = (1-mass L n)*(1-h)^k := by
  rw [stationarySurvival]
  have he (y : X L n) :
      (if marked A I y then 0 else G L n x₀ y * survival A I M k y) =
      (if marked A I y then 0 else G L n x₀ y) * (1-h)^k := by
    by_cases hy : marked A I y
    · simp [hy]
    · simp [hy, survival_constant A I M h hrow hh k y hy]
  simp_rw [he]
  rw [← Finset.sum_mul, complement_hit A I (G L n) (G_row hL hn), G_hit]

/-- Every fixed coordinate fiber of the hidden singleton-label vector
is exactly the set of arbitrary assignments at the remaining positions. -/
def singletonFiber {L n : ℕ} (b : Fin L) (i : Fin n) :
    {I : Fin L → Fin n // I b = i} ≃ ({a : Fin L // a ≠ b} → Fin n) where
  toFun I a := I.1 a
  invFun f := ⟨fun a => if h : a = b then i else f ⟨a,h⟩, by simp⟩
  left_inv I := by
    apply Subtype.ext
    funext a
    by_cases h : a = b
    · subst a; simpa using I.2.symm
    · simp [h]
  right_inv f := by
    funext a
    simp [a.2]

theorem singleton_fiber_card {L n : ℕ} (b : Fin L) (i : Fin n) :
    Fintype.card {I : Fin L → Fin n // I b = i} = n^(L-1) := by
  rw [Fintype.card_congr (singletonFiber b i), Fintype.card_fun, Fintype.card_fin]
  congr 1
  rw [Fintype.card_subtype_compl]
  simp

abbrev Hidden (L n : ℕ) := Fin L × (Fin L → Fin n)

def blockCandidates {L n : ℕ} (D : Finset (Fin L)) : Finset (Hidden L n) :=
  D.product Finset.univ

def singletonCandidates {L n : ℕ} (y : X L n) : Finset (Hidden L n) :=
  Finset.univ.product (Finset.univ.filter fun I : Fin L → Fin n => I y.1 = y.2)

theorem block_candidates_card {L n : ℕ} (D : Finset (Fin L)) :
    (blockCandidates (n := n) D).card = D.card * n^L := by
  simp [blockCandidates]

theorem singleton_candidates_card {L n : ℕ} (y : X L n) :
    (singletonCandidates y).card = L * n^(L-1) := by
  simp [singletonCandidates, ← Fintype.card_subtype, singleton_fiber_card]

/-- All hidden configurations compatible with a success among fixed candidate
labels Q (the null-transcript checks and final output). -/
def transcriptCandidates {L n : ℕ} (Q : Finset (X L n)) : Finset (Hidden L n) :=
  Finset.univ.filter fun H => ∃ y ∈ Q, marked H.1 H.2 y

theorem fixed_transcript_count {L n : ℕ} (Q : Finset (X L n))
    (D : Finset (Fin L)) (hD : ∀ y ∈ Q, y.1 ∈ D) :
    (transcriptCandidates Q).card ≤ D.card * n^L + Q.card * (L * n^(L-1)) := by
  have hs : transcriptCandidates Q ⊆
      blockCandidates D ∪ Q.biUnion singletonCandidates := by
    intro H hH
    obtain ⟨y,hy,hm⟩ := (Finset.mem_filter.mp hH).2
    rcases hm with hm | hm
    · apply Finset.mem_union_left
      simp [blockCandidates, ← hm, hD y hy]
    · apply Finset.mem_union_right
      apply Finset.mem_biUnion.mpr
      exact ⟨y,hy,by simp [singletonCandidates, hm.symm]⟩
  calc
    _ ≤ (blockCandidates D ∪ Q.biUnion singletonCandidates).card := Finset.card_le_card hs
    _ ≤ (blockCandidates D).card + (Q.biUnion singletonCandidates).card :=
      Finset.card_union_le _ _
    _ ≤ (blockCandidates D).card + ∑ y ∈ Q, (singletonCandidates y).card :=
      Nat.add_le_add_left Finset.card_biUnion_le _
    _ = _ := by simp [block_candidates_card, singleton_candidates_card]

/-- Uniform random hidden full block and independent singleton labels:
a fixed null transcript succeeds with probability at most |D|/L+|Q|/n.
The numerator counts the genuine hidden configurations; repeats in Q only help. -/
theorem fixed_transcript_probability {L n : ℕ} (hL : 0 < L) (hn : 0 < n)
    (Q : Finset (X L n)) (D : Finset (Fin L)) (hD : ∀ y ∈ Q, y.1 ∈ D) :
    ((transcriptCandidates Q).card : ℝ) /
      (Fintype.card (Hidden L n) : ℝ) ≤ (D.card : ℝ)/L + (Q.card : ℝ)/n := by
  have hc := fixed_transcript_count Q D hD
  have hcr : ((transcriptCandidates Q).card : ℝ) ≤
      (D.card : ℝ) * (n : ℝ)^L + (Q.card : ℝ) * ((L : ℝ)*(n : ℝ)^(L-1)) := by
    exact_mod_cast hc
  have hLp : (0:ℝ) < L := by exact_mod_cast hL
  have hnp : (0:ℝ) < n := by exact_mod_cast hn
  simp only [Hidden, Fintype.card_prod, Fintype.card_fin, Fintype.card_fun,
    Nat.cast_mul, Nat.cast_pow]
  apply (div_le_iff₀ (by positivity)).mpr
  calc
    _ ≤ _ := hcr
    _ = ((D.card : ℝ)/L + (Q.card : ℝ)/n) * ((L : ℝ)*n^L) := by
      have he : L = (L-1)+1 := by omega
      have hp : (n : ℝ)^L = (n : ℝ)^(L-1) * n := by rw [← pow_succ, ← he]
      rw [hp]
      rw [add_mul]
      have ha : (D.card : ℝ) / L * ((L : ℝ) * ((n:ℝ)^(L-1)*n)) =
          (D.card:ℝ)*((n:ℝ)^(L-1)*n) := by
        rw [← mul_assoc, div_mul_cancel₀ _ (ne_of_gt hLp)]
      have hb : (Q.card : ℝ)/n * ((L:ℝ)*((n:ℝ)^(L-1)*n)) =
          (Q.card:ℝ)*((L:ℝ)*n^(L-1)) := by
        calc
          _ = ((Q.card:ℝ)/n*n)*((L:ℝ)*n^(L-1)) := by ring
          _ = _ := by rw [div_mul_cancel₀ _ (ne_of_gt hnp)]
      rw [ha,hb]

/-- Include one arbitrary final guess in addition to all checked labels.
The generated-block cap g is supplied by the actual trajectory; no assumption
requires the final guess to have been generated. -/
theorem capped_null_transcript {L n : ℕ} (hL : 0 < L) (hn : 0 < n)
    (checks : Finset (X L n)) (generated : Finset (Fin L)) (out : X L n)
    (s u c : ℕ)
    (hD : ∀ y ∈ checks, y.1 ∈ generated)
    (hgen : generated.card ≤ s+u) (hc : checks.card ≤ c) :
    ((transcriptCandidates (insert out checks)).card : ℝ) /
      (Fintype.card (Hidden L n) : ℝ) ≤
      ((s:ℝ)+u+1)/L + ((c:ℝ)+1)/n := by
  have hsub : ∀ y ∈ insert out checks, y.1 ∈ insert out.1 generated := by
    intro y hy
    rcases Finset.mem_insert.mp hy with rfl | hy
    · simp
    · exact Finset.mem_insert_of_mem (hD y hy)
  have hb := fixed_transcript_probability hL hn _ _ hsub
  have hgb : (insert out.1 generated).card ≤ s+u+1 :=
    (Finset.card_insert_le _ _).trans (by omega)
  have hcb : (insert out checks).card ≤ c+1 :=
    (Finset.card_insert_le _ _).trans (by omega)
  have hLp : (0:ℝ)<L := by exact_mod_cast hL
  have hnp : (0:ℝ)<n := by exact_mod_cast hn
  apply hb.trans
  apply add_le_add
  · apply div_le_div_of_nonneg_right _ hLp.le
    exact_mod_cast hgb
  · apply div_le_div_of_nonneg_right _ hnp.le
    exact_mod_cast hcb

end BlockSearch

#print axioms BlockSearch.X
#print axioms BlockSearch.Mat
#print axioms BlockSearch.W
#print axioms BlockSearch.G
#print axioms BlockSearch.P
#print axioms BlockSearch.W_row
#print axioms BlockSearch.G_row
#print axioms BlockSearch.P_row
#print axioms BlockSearch.P_symm
#print axioms BlockSearch.P_positive
#print axioms BlockSearch.W_mul_W
#print axioms BlockSearch.W_mul_G
#print axioms BlockSearch.G_mul_W
#print axioms BlockSearch.G_mul_G
#print axioms BlockSearch.mixture
#print axioms BlockSearch.mixture_mul
#print axioms BlockSearch.P_power_succ
#print axioms BlockSearch.marked
#print axioms BlockSearch.hit
#print axioms BlockSearch.mass
#print axioms BlockSearch.W_hit_unmarked
#print axioms BlockSearch.G_hit
#print axioms BlockSearch.hit_mixture
#print axioms BlockSearch.one_hit
#print axioms BlockSearch.power_hit
#print axioms BlockSearch.survival
#print axioms BlockSearch.complement_hit
#print axioms BlockSearch.survival_constant
#print axioms BlockSearch.P_survival
#print axioms BlockSearch.averageP
#print axioms BlockSearch.avgLocal
#print axioms BlockSearch.averageP_eq
#print axioms BlockSearch.averaged_hit
#print axioms BlockSearch.mixture_row
#print axioms BlockSearch.averageP_row
#print axioms BlockSearch.avg_survival
#print axioms BlockSearch.stationarySurvival
#print axioms BlockSearch.stationary_survival_constant
#print axioms BlockSearch.singletonFiber
#print axioms BlockSearch.singleton_fiber_card
#print axioms BlockSearch.Hidden
#print axioms BlockSearch.blockCandidates
#print axioms BlockSearch.singletonCandidates
#print axioms BlockSearch.block_candidates_card
#print axioms BlockSearch.singleton_candidates_card
#print axioms BlockSearch.transcriptCandidates
#print axioms BlockSearch.fixed_transcript_count
#print axioms BlockSearch.fixed_transcript_probability
#print axioms BlockSearch.capped_null_transcript
