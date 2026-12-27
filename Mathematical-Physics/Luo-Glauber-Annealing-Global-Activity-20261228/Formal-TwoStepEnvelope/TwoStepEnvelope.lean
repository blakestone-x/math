import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Tactic

set_option linter.unusedSectionVars false
namespace TwoStepEnvelope
open scoped BigOperators

noncomputable def ratio (β Δ : ℝ) : ℝ := Real.exp (β*Δ)
noncomputable def tilt (β Δ : ℝ) : ℝ := (ratio β Δ-1)/(ratio β Δ+1)
noncomputable def phi (z x : ℝ) : ℝ := (x-z)/(1-z)

theorem ratio_pos (β Δ : ℝ) : 0 < ratio β Δ := Real.exp_pos _

theorem tilt_bounds (β Δ : ℝ) : -1 < tilt β Δ ∧ tilt β Δ < 1 := by
  have h := ratio_pos β Δ
  unfold tilt
  constructor
  · apply (lt_div_iff₀ (by positivity)).mpr
    linarith
  · apply (div_lt_iff₀ (by positivity)).mpr
    linarith

theorem tilt_monotone_ratio {r s : ℝ} (hr : 0 < r) (h : r ≤ s) :
    (r-1)/(r+1) ≤ (s-1)/(s+1) := by
  have hs : 0 < s := hr.trans_le h
  rw [div_le_div_iff₀ (by positivity : 0 < r+1) (by positivity : 0 < s+1)]
  nlinarith

theorem tilt_zero (Δ : ℝ) : tilt 0 Δ = 0 := by simp [tilt,ratio]

theorem tilt_order_pos {β₀ β₁ : ℝ} (hb : β₀ ≤ β₁) {Δ : ℝ} (hΔ : 0 ≤ Δ) :
    tilt β₀ Δ ≤ tilt β₁ Δ := by
  apply tilt_monotone_ratio (ratio_pos _ _)
  unfold ratio
  exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right hb hΔ)

theorem tilt_order_neg {β₀ β₁ : ℝ} (hb : β₀ ≤ β₁) {Δ : ℝ} (hΔ : Δ ≤ 0) :
    tilt β₁ Δ ≤ tilt β₀ Δ := by
  apply tilt_monotone_ratio (ratio_pos _ _)
  unfold ratio
  exact Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_right hb hΔ)

theorem phi_pos_order {z x y : ℝ} (hz : 0 ≤ z) (hzx : z ≤ x) (hxy : x ≤ y)
    (hy : y < 1) : 0 ≤ phi z x ∧ phi z x ≤ x := by
  have hd : 0 < 1-z := by linarith
  unfold phi
  constructor
  · exact div_nonneg (sub_nonneg.mpr hzx) hd.le
  · apply (div_le_iff₀ hd).mpr
    nlinarith [mul_nonneg hz (show 0 ≤ 1-x by linarith)]

theorem phi_neg_order {z x y : ℝ} (hz : z ≤ 0) (hzx : x ≤ z) (_hxy : y ≤ x)
    (_hy : -1 < y) : x ≤ phi z x ∧ phi z x ≤ 0 := by
  have hd : 0 < 1-z := by linarith
  unfold phi
  constructor
  · apply (le_div_iff₀ hd).mpr
    nlinarith [mul_nonneg (show 0 ≤ -z by linarith) (show 0 ≤ 1-x by linarith)]
  · exact div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hzx) hd.le

theorem phi_tilt_bounds (β₀ β₁ β₂ Δ : ℝ)
    (h0 : 0 ≤ β₀) (h01 : β₀ ≤ β₁) (h12 : β₁ ≤ β₂) :
    2*phi (tilt β₀ Δ) (tilt β₁ Δ)-1 < tilt β₂ Δ ∧
    tilt β₂ Δ < 2*phi (tilt β₀ Δ) (tilt β₁ Δ)+1 := by
  have hy := tilt_bounds β₂ Δ
  by_cases hΔ : 0 ≤ Δ
  · have hz := tilt_order_pos h0 hΔ
    rw [tilt_zero] at hz
    have hzx := tilt_order_pos h01 hΔ
    have hxy := tilt_order_pos h12 hΔ
    obtain ⟨h1,h2⟩ := phi_pos_order hz hzx hxy hy.2
    constructor <;> linarith
  · have hD : Δ ≤ 0 := by linarith
    have hz := tilt_order_neg h0 hD
    rw [tilt_zero] at hz
    have hzx := tilt_order_neg h01 hD
    have hxy := tilt_order_neg h12 hD
    obtain ⟨h1,h2⟩ := phi_neg_order hz hzx hxy hy.1
    constructor <;> linarith

theorem strict_product {f F : ℝ} (h₁ : 2*f-1 < F) (h₂ : F < 2*f+1) :
    -(1/8:ℝ) < f*F := by
  rcases lt_trichotomy f 0 with hf | hf | hf
  · have h := mul_lt_mul_of_neg_left h₂ hf
    nlinarith [sq_nonneg (f+1/4)]
  · simp [hf]
  · have h := mul_lt_mul_of_pos_left h₁ hf
    nlinarith [sq_nonneg (f-1/4)]

theorem ratio_reverse (β Δ : ℝ) : ratio β (-Δ) = (ratio β Δ)⁻¹ := by
  simp [ratio,mul_neg,Real.exp_neg]

theorem tilt_reverse (β Δ : ℝ) : tilt β (-Δ) = -tilt β Δ := by
  have h := ratio_pos β Δ
  unfold tilt
  rw [ratio_reverse]
  field_simp
  ring

theorem ratio_from_tilt (β Δ : ℝ) :
    ratio β Δ = (1+tilt β Δ)/(1-tilt β Δ) := by
  have h := ratio_pos β Δ
  unfold tilt
  field_simp
  ring

section Finite
variable {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V]
variable (N : V → Finset V) (d : ℕ) (E : V → ℝ)

noncomputable def gibbs (β : ℝ) (i : V) : ℝ :=
  Real.exp (-β*E i) / ∑ j, Real.exp (-β*E j)

theorem gibbs_pos (β : ℝ) (i : V) : 0 < gibbs E β i := by
  unfold gibbs
  apply div_pos (Real.exp_pos _)
  exact Finset.sum_pos (fun j _ => Real.exp_pos _) Finset.univ_nonempty

theorem gibbs_sum (β : ℝ) : ∑ i, gibbs E β i = 1 := by
  simp only [gibbs,← Finset.sum_div]
  exact div_self (ne_of_gt (Finset.sum_pos (fun _ _ => Real.exp_pos _) Finset.univ_nonempty))

theorem gibbs_ratio (β : ℝ) (i j : V) :
    gibbs E β j = gibbs E β i * ratio β (E i-E j) := by
  unfold gibbs ratio
  rw [div_mul_eq_mul_div,← Real.exp_add]
  congr 2
  ring

theorem gibbs_antitone {β : ℝ} (hb : 0 ≤ β) {i j : V} (h : E j ≤ E i) :
    gibbs E β i ≤ gibbs E β j := by
  unfold gibbs
  apply div_le_div_of_nonneg_right _ (Finset.sum_nonneg fun _ _ => (Real.exp_pos _).le)
  apply Real.exp_le_exp.mpr
  nlinarith

noncomputable def rate (β : ℝ) (i j : V) : ℝ :=
  if j ∈ N i then (1+tilt β (E i-E j))/(2*d) else 0

noncomputable def exitRate (β : ℝ) (i : V) := ∑ j, rate N d E β i j
noncomputable def transition (β : ℝ) (i j : V) : ℝ :=
  if i=j then 1-exitRate N d E β i else rate N d E β i j
noncomputable def update (β : ℝ) (p : V → ℝ) (i : V) : ℝ :=
  ∑ j, p j * transition N d E β j i
noncomputable def activity (β : ℝ) (p : V → ℝ) : ℝ := ∑ i, p i * exitRate N d E β i

noncomputable def F (β : ℝ) (i : V) : ℝ := (∑ j ∈ N i, tilt β (E i-E j))/d
noncomputable def f (β₀ β₁ : ℝ) (i : V) : ℝ :=
  (∑ j ∈ N i, phi (tilt β₀ (E i-E j)) (tilt β₁ (E i-E j)))/d

theorem rate_sum (β : ℝ) (i : V) :
    exitRate N d E β i = ∑ j ∈ N i, (1+tilt β (E i-E j))/(2*d) := by
  unfold exitRate rate
  rw [← Finset.sum_filter]
  simp

theorem exit_formula (hd : 0 < d) (hdeg : ∀ i, (N i).card=d) (β : ℝ) (i : V) :
    exitRate N d E β i = (1+F N d E β i)/2 := by
  rw [rate_sum, F, ← Finset.sum_div, Finset.sum_add_distrib]
  simp [hdeg]
  have hd' : (d:ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hd)
  field_simp

theorem local_product (hd : 0 < d) (hdeg : ∀ i, (N i).card=d)
    (β₀ β₁ β₂ : ℝ) (h0 : 0 ≤ β₀) (h01 : β₀ ≤ β₁) (h12 : β₁ ≤ β₂) (i : V) :
    -(1/8:ℝ) < f N d E β₀ β₁ i * F N d E β₂ i := by
  have hne : (N i).Nonempty := Finset.card_pos.mp (by rw [hdeg]; exact hd)
  have hdR : (0:ℝ)<d := by exact_mod_cast hd
  have hlow := Finset.sum_lt_sum_of_nonempty hne
    (fun j hj => (phi_tilt_bounds β₀ β₁ β₂ (E i-E j) h0 h01 h12).1)
  have hhigh := Finset.sum_lt_sum_of_nonempty hne
    (fun j hj => (phi_tilt_bounds β₀ β₁ β₂ (E i-E j) h0 h01 h12).2)
  rw [Finset.sum_sub_distrib,← Finset.mul_sum] at hlow
  rw [Finset.sum_add_distrib,← Finset.mul_sum] at hhigh
  simp [hdeg] at hlow hhigh
  apply strict_product
  · unfold f F
    apply (lt_div_iff₀ hdR).mpr
    field_simp
    nlinarith
  · unfold f F
    apply (div_lt_iff₀ hdR).mpr
    field_simp
    nlinarith

theorem edge_net (hd : 0 < d) (hsym : ∀ i j, j ∈ N i ↔ i ∈ N j)
    (β₀ β₁ : ℝ) (i j : V) :
    gibbs E β₀ i * rate N d E β₁ i j - gibbs E β₀ j * rate N d E β₁ j i =
      if j ∈ N i then gibbs E β₀ i *
        phi (tilt β₀ (E i-E j)) (tilt β₁ (E i-E j))/d else 0 := by
  by_cases h : j ∈ N i
  · have h' := (hsym i j).mp h
    have he : E j-E i = -(E i-E j) := by ring
    have hδ : (d:ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hd)
    have hz : 1-tilt β₀ (E i-E j) ≠ 0 := by
      have := (tilt_bounds β₀ (E i-E j)).2
      linarith
    simp only [rate,if_pos h,if_pos h',he,tilt_reverse]
    rw [gibbs_ratio E β₀ i j,ratio_from_tilt]
    unfold phi
    field_simp [hδ,hz]
    ring
  · have h' : i ∉ N j := fun hh => h ((hsym i j).mpr hh)
    simp [rate,h,h']

theorem diagonal_rate (hloop : ∀ i, i ∉ N i) (β : ℝ) (i : V) :
    rate N d E β i i = 0 := by simp [rate,hloop]

theorem update_flux (hd : 0 < d)
    (hsym : ∀ i j, j ∈ N i ↔ i ∈ N j) (hloop : ∀ i, i ∉ N i)
    (β₀ β₁ : ℝ) (i : V) :
    update N d E β₁ (gibbs E β₀) i = gibbs E β₀ i * (1-f N d E β₀ β₁ i) := by
  have he (j : V) : transition N d E β₁ j i =
      (if j=i then 1-exitRate N d E β₁ j else 0)+rate N d E β₁ j i := by
    by_cases h : j=i
    · subst j; simp [transition,diagonal_rate N d E hloop]
    · simp [transition,h]
  have hupdate : update N d E β₁ (gibbs E β₀) i =
      gibbs E β₀ i * (1-exitRate N d E β₁ i) + ∑ j, gibbs E β₀ j * rate N d E β₁ j i := by
    unfold update
    simp_rw [he,mul_add]
    rw [Finset.sum_add_distrib]
    congr 1
    rw [Finset.sum_eq_single i]
    · simp
    · intro j hj hne; simp [hne]
    · simp
  have hnet := Finset.sum_congr (s₁ := Finset.univ) rfl (fun j _ => edge_net N d E hd hsym β₀ β₁ i j)
  rw [Finset.sum_sub_distrib,← Finset.mul_sum,← exitRate,← Finset.sum_filter] at hnet
  have hfilter : (Finset.univ.filter fun j => j ∈ N i) = N i := by ext j; simp
  rw [hfilter,← Finset.sum_div,← Finset.mul_sum] at hnet
  rw [hupdate]
  unfold f
  ring_nf at *
  linarith

noncomputable def edgeTerm (β₀ β : ℝ) (i j : V) : ℝ :=
  if j ∈ N i then gibbs E β₀ i * tilt β (E i-E j)/d else 0

theorem edge_pair_nonpos (hd : 0 < d) (hsym : ∀ i j, j ∈ N i ↔ i ∈ N j)
    (β₀ β : ℝ) (h0 : 0 ≤ β₀) (hb : 0 ≤ β) (i j : V) :
    edgeTerm N d E β₀ β i j + edgeTerm N d E β₀ β j i ≤ 0 := by
  by_cases h : j ∈ N i
  · have h' := (hsym i j).mp h
    have he : E j-E i = -(E i-E j) := by ring
    have hdR : (0:ℝ) < d := by exact_mod_cast hd
    simp only [edgeTerm,if_pos h,if_pos h',he,tilt_reverse]
    rw [← add_div]
    apply div_nonpos_of_nonpos_of_nonneg _ hdR.le
    have hcalc : gibbs E β₀ i * tilt β (E i-E j) + gibbs E β₀ j * -tilt β (E i-E j) =
        (gibbs E β₀ i-gibbs E β₀ j)*tilt β (E i-E j) := by ring
    rw [hcalc]
    by_cases hE : E j ≤ E i
    · have hp := gibbs_antitone E h0 hE
      have ht := tilt_order_pos hb (show 0 ≤ E i-E j by linarith)
      rw [tilt_zero] at ht
      exact mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hp) ht
    · have hp := gibbs_antitone E h0 (show E i ≤ E j by linarith)
      have ht := tilt_order_neg hb (show E i-E j ≤ 0 by linarith)
      rw [tilt_zero] at ht
      exact mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hp) ht
  · have h' : i ∉ N j := fun hh => h ((hsym i j).mpr hh)
    simp [edgeTerm,h,h']

theorem weighted_F_nonpos (hd : 0 < d) (hsym : ∀ i j, j ∈ N i ↔ i ∈ N j)
    (β₀ β : ℝ) (h0 : 0 ≤ β₀) (hb : 0 ≤ β) :
    ∑ i, gibbs E β₀ i * F N d E β i ≤ 0 := by
  have he (i : V) : gibbs E β₀ i * F N d E β i = ∑ j, edgeTerm N d E β₀ β i j := by
    unfold F edgeTerm
    rw [← Finset.sum_filter]
    have hfilter : (Finset.univ.filter fun j => j ∈ N i) = N i := by ext j; simp
    rw [hfilter,← Finset.sum_div,← Finset.mul_sum]
    ring
  simp_rw [he]
  have hsum : ∑ i, ∑ j, (edgeTerm N d E β₀ β i j + edgeTerm N d E β₀ β j i) ≤ 0 :=
    Finset.sum_nonpos (fun i _ => Finset.sum_nonpos (fun j _ =>
      edge_pair_nonpos N d E hd hsym β₀ β h0 hb i j))
  simp only [Finset.sum_add_distrib] at hsum
  rw [Finset.sum_comm (f := fun i j => edgeTerm N d E β₀ β j i)] at hsum
  linarith

/-- Exact Glauber acceptance in the source's exponential form. -/
theorem source_rate (hd : 0 < d) (β : ℝ) (i j : V) :
    rate N d E β i j = if j ∈ N i then
      1/((d:ℝ)*(1+Real.exp (β*(E j-E i)))) else 0 := by
  by_cases h : j ∈ N i
  · have hdR : (0:ℝ)<d := by exact_mod_cast hd
    have hR := ratio_pos β (E i-E j)
    have he : E j-E i = -(E i-E j) := by ring
    simp only [rate,if_pos h,he]
    change (1+tilt β (E i-E j))/(2*d) =
      1/((d:ℝ)*(1+ratio β (-(E i-E j))))
    rw [ratio_reverse]
    unfold tilt
    field_simp
    ring
  · simp [rate,h]

theorem P_row (hloop : ∀ i, i ∉ N i) (β : ℝ) (i : V) :
    ∑ j, transition N d E β i j = 1 := by
  have he (j : V) : transition N d E β i j =
      (if i=j then 1-exitRate N d E β i else 0)+rate N d E β i j := by
    by_cases h : i=j
    · subst j; simp [transition,diagonal_rate N d E hloop]
    · simp [transition,h]
  simp_rw [he]
  rw [Finset.sum_add_distrib]
  simp [exitRate]

theorem rate_nonneg (hd : 0 < d) (β : ℝ) (i j : V) : 0 ≤ rate N d E β i j := by
  have hdR : (0:ℝ)<d := by exact_mod_cast hd
  rw [source_rate N d E hd]
  split <;> positivity

theorem exit_le_one (hd : 0 < d) (hdeg : ∀ i, (N i).card = d)
    (β : ℝ) (i : V) : exitRate N d E β i ≤ 1 := by
  have hdR : (0:ℝ)<d := by exact_mod_cast hd
  have hf : F N d E β i ≤ 1 := by
    unfold F
    apply (div_le_iff₀ hdR).mpr
    have h := Finset.sum_le_sum (s := N i)
      (fun j _ => (tilt_bounds β (E i-E j)).2.le)
    simpa [hdeg] using h
  rw [exit_formula N d E hd hdeg]
  linarith

theorem P_nonneg (hd : 0 < d) (hdeg : ∀ i, (N i).card=d) (β : ℝ) (i j : V) :
    0 ≤ transition N d E β i j := by
  unfold transition
  split
  · linarith [exit_le_one N d E hd hdeg β i]
  · exact rate_nonneg N d E hd β i j

theorem update_sum (hloop : ∀ i, i ∉ N i) (β : ℝ) (p : V→ℝ) :
    ∑ i, update N d E β p i = ∑ i,p i := by
  unfold update
  rw [Finset.sum_comm]
  simp only [← Finset.mul_sum,P_row N d E hloop,mul_one]

theorem activity_formula (hd : 0 < d) (hdeg : ∀ i, (N i).card=d)
    (β : ℝ) (p : V→ℝ) (hp : ∑ i,p i=1) :
    activity N d E β p = (1+∑ i,p i * F N d E β i)/2 := by
  unfold activity
  simp_rw [exit_formula N d E hd hdeg,mul_div,mul_add,mul_one]
  rw [← Finset.sum_div,Finset.sum_add_distrib,hp]

theorem actual_two_step_envelope (hd : 0 < d) (hdeg : ∀ i, (N i).card=d)
    (hsym : ∀ i j, j ∈ N i ↔ i ∈ N j) (hloop : ∀ i, i ∉ N i)
    (β₀ β₁ β₂ : ℝ) (h0 : 0 ≤ β₀) (h01 : β₀ ≤ β₁) (h12 : β₁ ≤ β₂) :
    let p₀ := gibbs E β₀
    let p₁ := update N d E β₁ p₀
    let A₁ := activity N d E β₁ p₀
    let A₂ := activity N d E β₂ p₁
    A₁ ≤ 1/2 ∧ A₂ < 9/16 ∧ (A₁+A₂)/2 < 17/32 := by
  dsimp
  have hβ1 : 0 ≤ β₁ := h0.trans h01
  have hβ2 : 0 ≤ β₂ := hβ1.trans h12
  have h1 := weighted_F_nonpos N d E hd hsym β₀ β₁ h0 hβ1
  have h2 := weighted_F_nonpos N d E hd hsym β₀ β₂ h0 hβ2
  have hp0 := gibbs_sum E β₀
  have hp1 := update_sum N d E hloop β₁ (gibbs E β₀)
  rw [hp0] at hp1
  have hprod : -(1/8:ℝ) <
      ∑ i, gibbs E β₀ i*(f N d E β₀ β₁ i*F N d E β₂ i) := by
    have hh := Finset.sum_lt_sum_of_nonempty (s := Finset.univ) Finset.univ_nonempty
      (fun i _ => mul_lt_mul_of_pos_left (local_product N d E hd hdeg β₀ β₁ β₂ h0 h01 h12 i)
        (gibbs_pos E β₀ i))
    rw [← Finset.sum_mul,hp0,one_mul] at hh
    exact hh
  have hh : (∑ i, update N d E β₁ (gibbs E β₀) i * F N d E β₂ i) =
      (∑ i, gibbs E β₀ i*F N d E β₂ i) -
      ∑ i, gibbs E β₀ i*(f N d E β₀ β₁ i*F N d E β₂ i) := by
    simp_rw [update_flux N d E hd hsym hloop β₀ β₁]
    rw [← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  rw [activity_formula N d E hd hdeg β₁ _ hp0,
    activity_formula N d E hd hdeg β₂ _ hp1,hh]
  constructor
  · linarith
  · constructor <;> linarith

theorem actual_activity (hloop : ∀ i, i ∉ N i) (β : ℝ) (p : V→ℝ) :
    activity N d E β p =
      ∑ i, ∑ j, if i=j then 0 else p i * transition N d E β i j := by
  unfold activity exitRate
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  by_cases h : i=j
  · subst j
    simp [diagonal_rate N d E hloop]
  · simp [transition,h]

theorem update_nonneg (hd : 0 < d) (hdeg : ∀ i, (N i).card=d)
    (β : ℝ) (p : V→ℝ) (hp : ∀ i, 0 ≤ p i) (j : V) :
    0 ≤ update N d E β p j := by
  apply Finset.sum_nonneg
  intro i hi
  exact mul_nonneg (hp i) (P_nonneg N d E hd hdeg β i j)

theorem detailed_balance (hd : 0 < d) (hsym : ∀ i j, j ∈ N i ↔ i ∈ N j)
    (β : ℝ) (i j : V) :
    gibbs E β i * transition N d E β i j =
    gibbs E β j * transition N d E β j i := by
  by_cases h : i=j
  · subst j; rfl
  · have hn := edge_net N d E hd hsym β β i j
    simp [phi] at hn
    simp [transition,h,Ne.symm h]
    linarith

/-- Same theorem written literally with Eq33 offdiagonal jump mass. -/
theorem eq33_two_step_envelope (hd : 0 < d) (hdeg : ∀ i, (N i).card=d)
    (hsym : ∀ i j, j ∈ N i ↔ i ∈ N j) (hloop : ∀ i, i ∉ N i)
    (β₀ β₁ β₂ : ℝ) (h0 : 0 ≤ β₀) (h01 : β₀ ≤ β₁) (h12 : β₁ ≤ β₂) :
    let p₀ := gibbs E β₀
    let p₁ := update N d E β₁ p₀
    let A₁ := ∑ i, ∑ j, if i=j then 0 else p₀ i * transition N d E β₁ i j
    let A₂ := ∑ i, ∑ j, if i=j then 0 else p₁ i * transition N d E β₂ i j
    A₁ ≤ 1/2 ∧ A₂ < 9/16 ∧ (A₁+A₂)/2 < 17/32 := by
  dsimp
  rw [← actual_activity N d E hloop,← actual_activity N d E hloop]
  exact actual_two_step_envelope N d E hd hdeg hsym hloop β₀ β₁ β₂ h0 h01 h12

end Finite
end TwoStepEnvelope
#print axioms TwoStepEnvelope.ratio
#print axioms TwoStepEnvelope.tilt
#print axioms TwoStepEnvelope.phi
#print axioms TwoStepEnvelope.ratio_pos
#print axioms TwoStepEnvelope.tilt_bounds
#print axioms TwoStepEnvelope.tilt_monotone_ratio
#print axioms TwoStepEnvelope.tilt_zero
#print axioms TwoStepEnvelope.tilt_order_pos
#print axioms TwoStepEnvelope.tilt_order_neg
#print axioms TwoStepEnvelope.phi_pos_order
#print axioms TwoStepEnvelope.phi_neg_order
#print axioms TwoStepEnvelope.phi_tilt_bounds
#print axioms TwoStepEnvelope.strict_product
#print axioms TwoStepEnvelope.ratio_reverse
#print axioms TwoStepEnvelope.tilt_reverse
#print axioms TwoStepEnvelope.ratio_from_tilt
#print axioms TwoStepEnvelope.gibbs
#print axioms TwoStepEnvelope.gibbs_pos
#print axioms TwoStepEnvelope.gibbs_sum
#print axioms TwoStepEnvelope.gibbs_ratio
#print axioms TwoStepEnvelope.gibbs_antitone
#print axioms TwoStepEnvelope.rate
#print axioms TwoStepEnvelope.exitRate
#print axioms TwoStepEnvelope.transition
#print axioms TwoStepEnvelope.update
#print axioms TwoStepEnvelope.activity
#print axioms TwoStepEnvelope.F
#print axioms TwoStepEnvelope.f
#print axioms TwoStepEnvelope.rate_sum
#print axioms TwoStepEnvelope.exit_formula
#print axioms TwoStepEnvelope.local_product
#print axioms TwoStepEnvelope.edge_net
#print axioms TwoStepEnvelope.diagonal_rate
#print axioms TwoStepEnvelope.update_flux
#print axioms TwoStepEnvelope.edgeTerm
#print axioms TwoStepEnvelope.edge_pair_nonpos
#print axioms TwoStepEnvelope.weighted_F_nonpos
#print axioms TwoStepEnvelope.source_rate
#print axioms TwoStepEnvelope.P_row
#print axioms TwoStepEnvelope.rate_nonneg
#print axioms TwoStepEnvelope.exit_le_one
#print axioms TwoStepEnvelope.P_nonneg
#print axioms TwoStepEnvelope.update_sum
#print axioms TwoStepEnvelope.activity_formula
#print axioms TwoStepEnvelope.actual_two_step_envelope
#print axioms TwoStepEnvelope.actual_activity
#print axioms TwoStepEnvelope.update_nonneg
#print axioms TwoStepEnvelope.detailed_balance
#print axioms TwoStepEnvelope.eq33_two_step_envelope
