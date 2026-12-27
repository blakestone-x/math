import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
The numerical feasibility and exclusion implications in Proposition 3.
The transverse moduli a and w are in units multiplied by sqrt(d).
The complex scalar directions and the use of unitary covers are external.
-/

noncomputable section
namespace ParabolicCap
set_option maxHeartbeats 1000000
open Finset

def cut (c a : ℝ) : ℝ := if a ≤ 2*c then 0 else a

theorem basic {c a : ℝ} (hc : 0 < c) (ha : 0 ≤ a) :
    0 ≤ cut c a ∧ cut c a ≤ a ∧ a - cut c a ≤ 2*c ∧
    (a-cut c a)^2 / 2 + c * cut c a ≤ a^2/2 := by
  unfold cut
  split
  · simp only [sub_zero, mul_zero, add_zero]
    exact ⟨le_rfl, ha, by assumption, le_rfl⟩
  · rename_i h
    have hca : 0 ≤ (a-2*c)*a := mul_nonneg (by linarith) ha
    exact ⟨ha, le_rfl, by linarith, by linarith⟩

theorem cut_cost {c a : ℝ} (hc : 0 < c) (ha : 0 ≤ a) :
    c * cut c a ≤ a^2/2 :=
  (le_add_of_nonneg_left (by positivity : 0 ≤ (a-cut c a)^2 / 2)).trans
    (basic hc ha).2.2.2

theorem cap_nonneg {c a : ℝ} (hc : 0 < c) (hc' : c ≤ 1/16)
    (ha : 0 ≤ a) : 0 ≤ 1 - 2*(a-cut c a)^2 := by
  obtain ⟨_, h₁, h₂, _⟩ := basic hc ha
  nlinarith [mul_nonneg (show 0 ≤ 1/8-(a-cut c a) by linarith)
                         (show 0 ≤ 1/8+(a-cut c a) by linarith)]

theorem local_cost {c a b u : ℝ} (ha : 0 ≤ a) (hac : a ≤ c)
    (hb : 0 ≤ b) (hu : u ≤ 1-2*(max (a-b) 0)^2) :
    a^2/2 ≤ (1-u)/4+c*b := by
  have h := mul_le_mul_of_nonneg_right hac hb
  rcases le_total a b with h' | h'
  · rw [max_eq_right (sub_nonpos.mpr h')] at hu
    nlinarith [mul_le_mul_of_nonneg_left h' ha]
  · rw [max_eq_left (sub_nonneg.mpr h')] at hu
    nlinarith [sq_nonneg b]

variable {ι : Type} [Fintype ι]
theorem sum_const_real (z : ℝ) :
    (∑ _ : ι, z) = (Fintype.card ι : ℝ)*z := by simp

theorem sum_loss (u : ι → ℝ) :
    (∑ j, (1-u j)/4) = ((Fintype.card ι : ℝ) - ∑ j, u j)/4 := by
  simp only [div_eq_mul_inv]
  rw [← sum_mul, sum_sub_distrib]
  simp


/-- Upper exclusion on the whole patch. The price for W uses just half
the coefficient in the sufficient bound. T denotes d times μ times |t|. -/
theorem exclude {a w u : ι → ℝ} {r c D q u₀ T : ℝ}
    (hd : D = Fintype.card ι) (hD : 0 ≤ D)
    (hr : 1-c ≤ r) (hr' : r ≤ 1)
    (ha : ∀ i, 0 ≤ a i) (ha' : ∀ i, a i ≤ c/2)
    (hq : q ≤ 1) (hw : ∀ i, 0 ≤ w i)
    (h₀ : u₀ ≤ 1-2*(max (1-r-(1-q)) 0)^2)
    (hu : ∀ i, u i ≤ 1-2*(max (a i - w i) 0)^2)
    (hT : T+c/2*(∑ i, w i) ≤ D*(1/2-c))
    (ho : D*r ≤ D*u₀/4 + (∑ i, u i)/4 + D*c*q + T) :
    D*r^2 + (∑ i, (a i)^2) ≤ D := by
  have h := mul_le_mul_of_nonneg_left
    (local_cost (by linarith : 0 ≤ 1-r) (by linarith : 1-r ≤ c)
      (by linarith : 0 ≤ 1-q) h₀) hD
  have hi := sum_le_sum (s := univ) fun i _ =>
    local_cost (ha i) (ha' i) (hw i) (hu i)
  rw [sum_add_distrib, sum_loss, ← mul_sum, ← hd] at hi
  have hh : (∑ i, (a i)^2 / 2) = (∑ i, (a i)^2)/2 := by
    simp only [div_eq_mul_inv, sum_mul]
  rw [hh] at hi
  linarith only [h, hi, hT, ho]

/-- A solution with enough total output in the common phase. -/
structure Room (a : ι → ℝ) (r c D q u₀ T : ℝ) (u w : ι → ℝ) : Prop where
  qpos : 0 ≤ q
  qunit : q ≤ 1
  qfloor : D*c*q ≤ D*r
  qlen : |r-q| ≤ 2*c
  baseLo : 0 ≤ u₀
  baseHi : u₀ ≤ 1-2*(r-q)^2
  lengths : ∀ i, 0 ≤ a i - w i ∧ a i - w i ≤ 2*c
  wpos : ∀ i, 0 ≤ w i
  slots : ∀ i, 0 ≤ u i ∧ u i ≤ 1-2*(a i - w i)^2
  tpos : 0 ≤ T
  price : T+c*(∑ i, w i) ≤ D*(1/2-c)
  reach : D*r ≤ D*u₀/4 + (∑ i, u i)/4 + D*c*q + T

theorem room {a : ι → ℝ} {r c D : ℝ}
    (hd : D = Fintype.card ι) (hD : 0 < D)
    (hc : 0 < c) (hc' : c ≤ 1/16)
    (hr : 0 ≤ r) (hr' : r ≤ 1) (ha : ∀ i, 0 ≤ a i)
    (hball : D*r^2 + (∑ i, (a i)^2) ≤ D) :
    ∃ q u₀ T u w, Room a r c D q u₀ T u w := by
  let q := 1 - cut c (1-r)
  let w := fun i => cut c (a i)
  let u := fun i => 1-2*(a i-w i)^2
  let u₀ := 1-2*(r-q)^2
  let T := D*(1/2-c) - c*(∑ i, w i)
  have hr0 : 0 ≤ 1-r := by linarith
  obtain ⟨hb, hb', hb'', he⟩ := basic hc hr0
  have hw i : 0 ≤ w i ∧ w i ≤ a i ∧ a i - w i ≤ 2*c ∧
      (a i-w i)^2/2 + c*w i ≤ (a i)^2/2 := basic hc (ha i)
  have hwD : ∑ i, w i ≤ D := by
    have h : ∑ i, 2*w i ≤ ∑ i, (1+(a i)^2) :=
      sum_le_sum fun i _ => by nlinarith [(hw i).2.1, sq_nonneg (a i-1)]
    rw [← mul_sum, sum_add_distrib, sum_const_real, ← hd] at h
    linarith [mul_nonneg hD.le (sq_nonneg r)]
  refine ⟨q, u₀, T, u, w, ?_, ?_, ?_, ?_, ?_, le_rfl, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold q
    linarith
  · unfold q
    linarith
  · apply le_trans (b := D*(c*q))
    · exact le_of_eq (mul_assoc _ _ _)
    apply mul_le_mul_of_nonneg_left _ hD.le
    unfold q cut
    split
    · linarith
    · nlinarith [mul_nonneg (show 0 ≤ 1-c by linarith) hr]
  · unfold q
    rw [abs_le]
    constructor <;> linarith
  · have hu := cap_nonneg hc hc' hr0
    unfold u₀ q
    linarith
  · intro i
    exact ⟨sub_nonneg.mpr (hw i).2.1, (hw i).2.2.1⟩
  · exact fun i => (hw i).1
  · exact fun i => ⟨cap_nonneg hc hc' (ha i), le_rfl⟩
  · unfold T
    linarith [mul_le_mul_of_nonneg_left hwD hc.le,
      mul_le_mul_of_nonneg_left hc' hD.le]
  · unfold T
    linarith
  · have he₀ : D*((1-u₀)/4+c*(1-q)) ≤ D*((1-r)^2/2) := by
      apply mul_le_mul_of_nonneg_left _ hD.le
      unfold u₀ q
      linarith
    have he₁ : ∑ i, ((1-u i)/4+c*w i) ≤ ∑ i, (a i)^2/2 :=
      sum_le_sum fun i _ => by
        have h := (hw i).2.2.2
        dsimp [u]
        linarith
    rw [sum_add_distrib, sum_loss, ← mul_sum, ← hd] at he₁
    have hh : (∑ i, (a i)^2/2) = (∑ i, (a i)^2)/2 := by
      simp only [div_eq_mul_inv, sum_mul]
    rw [hh] at he₁
    unfold T
    linarith only [he₀, he₁, hball]

theorem interpolate {a b t : ℝ} (h : a ≤ t) (h' : t ≤ a + b) :
    ∃ k : ℝ, 0 ≤ k ∧ k ≤ 1 ∧ a+k*b = t := by
  by_cases hb : b = 0
  · exact ⟨0, le_rfl, zero_le_one, by linarith⟩
  have hb' : 0 < b := lt_of_le_of_ne (by linarith) (Ne.symm hb)
  refine ⟨(t-a)/b, div_nonneg (by linarith) hb'.le,
    (div_le_one hb').mpr (by linarith), ?_⟩
  rw [div_mul_cancel₀ _ hb]
  ring

/-- Exact scalar feasibility, with the same phase on the output summands. -/
theorem feasible {a : ι → ℝ} {r c D : ℝ}
    (hd : D = Fintype.card ι) (hD : 0 < D)
    (hc : 0 < c) (hc' : c ≤ 1/16)
    (hr : 0 ≤ r) (hr' : r ≤ 1) (ha : ∀ i, 0 ≤ a i)
    (hball : D*r^2 + (∑ i, (a i)^2) ≤ D) :
    ∃ q u₀ T u w, Room a r c D q u₀ T u w ∧
      D*r = D*u₀/4 + (∑ i, u i)/4 + D*c*q + T := by
  obtain ⟨q, u₀, T, u, w, H⟩ := room hd hD hc hc' hr hr' ha hball
  obtain ⟨k,hk,hk',he⟩ := interpolate H.qfloor
    (b := D*u₀/4 + (∑ i, u i)/4 + T) (by linarith [H.reach])
  have he' : D*r = D*(k*u₀)/4 + (∑ i, k*u i)/4 + D*c*q + k*T := by
    rw [← mul_sum]
    linarith only [he]
  refine ⟨q,k*u₀,k*T,(fun i => k*u i),w,?_,he'⟩
  refine ⟨H.qpos,H.qunit,H.qfloor,H.qlen,
    mul_nonneg hk H.baseLo, ?_, H.lengths,H.wpos,?_,
    mul_nonneg hk H.tpos,?_,he'.le⟩
  · exact (mul_le_of_le_one_left H.baseLo hk').trans H.baseHi
  · intro i
    have h := H.slots i
    exact ⟨mul_nonneg hk h.1, (mul_le_of_le_one_left h.1 hk').trans h.2⟩
  · exact (add_le_add_left (mul_le_of_le_one_left H.tpos hk') _).trans H.price

#print axioms basic
#print axioms cut_cost
#print axioms cap_nonneg
#print axioms local_cost
#print axioms sum_const_real
#print axioms sum_loss
#print axioms exclude
#print axioms room
#print axioms interpolate
#print axioms feasible
end ParabolicCap
