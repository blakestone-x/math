import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic
namespace SignSemicircle
open scoped BigOperators
open Finset

variable {ι : Type*} [Fintype ι]

def pick (b : Bool) (x : ℂ) : ℂ := if b then x else -x

theorem pick_not (b : Bool) (x : ℂ) : pick (!b) x = -pick b x := by
  cases b <;> simp [pick]

theorem pick_normSq (b : Bool) (x : ℂ) : Complex.normSq (pick b x) = Complex.normSq x := by
  cases b <;> simp [pick,Complex.normSq_neg]

theorem pick_ne_zero (b : Bool) {x : ℂ} (h : x ≠ 0) : pick b x ≠ 0 := by
  cases b <;> simpa [pick] using h

noncomputable def signedSum (x : ι → ℂ) (ε : ι → Bool) : ℂ := ∑ i, pick (ε i) (x i)

theorem signedSum_flip (x : ι → ℂ) (ε : ι → Bool) (j : ι) [DecidableEq ι] :
    signedSum x (Function.update ε j (!ε j)) =
      signedSum x ε - 2 * pick (ε j) (x j) := by
  have ha := Finset.sum_erase_add Finset.univ (fun i => pick (ε i) (x i))
    (Finset.mem_univ j)
  have hb := Finset.sum_erase_add Finset.univ
    (fun i => pick ((Function.update ε j (!ε j)) i) (x i)) (Finset.mem_univ j)
  have hc : ∑ i ∈ (Finset.univ : Finset ι).erase j, pick ((Function.update ε j (!ε j)) i) (x i)
      = ∑ i ∈ (Finset.univ : Finset ι).erase j, pick (ε i) (x i) := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [Function.update_of_ne (Finset.mem_erase.mp hi).1]
  simp only [Function.update_self,pick_not] at hb
  rw [hc] at hb
  unfold signedSum
  rw [←ha,←hb]
  ring

/-- A maximizer of the signed-sum square forces a quantitative separating
    half-plane inequality at every coordinate. -/
theorem max_sign_projection (x : ι → ℂ) (ε : ι → Bool)
    (hmax : ∀ δ : ι → Bool,
      Complex.normSq (signedSum x δ) ≤ Complex.normSq (signedSum x ε)) :
    ∀ i, Complex.normSq (x i) ≤
      (((starRingEnd ℂ) (signedSum x ε)) * pick (ε i) (x i)).re := by
  classical
  intro i
  have h := hmax (Function.update ε i (!ε i))
  rw [←pick_normSq (ε i) (x i)]
  -- compare a single sign flip against the maximum
  rw [signedSum_flip] at h
  let z := signedSum x ε
  let y := pick (ε i) (x i)
  change Complex.normSq (z - 2*y) ≤ Complex.normSq z at h
  change Complex.normSq y ≤ (((starRingEnd ℂ) z) * y).re
  simp only [Complex.normSq_apply,Complex.sub_re,Complex.sub_im,Complex.mul_re,
    Complex.mul_im,Complex.conj_re,Complex.conj_im] at h ⊢
  norm_num at h ⊢
  nlinarith only [h]

theorem exists_max_signs (x : ι → ℂ) :
    ∃ ε : ι → Bool, ∀ δ : ι → Bool,
      Complex.normSq (signedSum x δ) ≤ Complex.normSq (signedSum x ε) := by
  classical
  obtain ⟨ε,_,h⟩ := Finset.exists_max_image (Finset.univ : Finset (ι → Bool))
    (fun e => Complex.normSq (signedSum x e)) Finset.univ_nonempty
  exact ⟨ε,fun δ => h δ (Finset.mem_univ _)⟩

theorem exists_signed_open_semicircle (x : ι → ℂ) :
    ∃ (ε : ι → Bool) (z : ℂ), z ≠ 0 ∧
      ∀ i, x i ≠ 0 → 0 < (((starRingEnd ℂ) z) * pick (ε i) (x i)).re := by
  classical
  obtain ⟨ε,h⟩ := exists_max_signs x
  have hproj := max_sign_projection x ε h
  by_cases hzero : ∀ i, x i = 0
  · exact ⟨ε,1,one_ne_zero,fun i hi => (hi (hzero i)).elim⟩
  push Not at hzero
  obtain ⟨j,hj⟩ := hzero
  have hz : signedSum x ε ≠ 0 := by
    intro he
    have hh := hproj j
    rw [he] at hh
    simp at hh
    exact (not_le.mpr (Complex.normSq_pos.mpr hj)) hh
  exact ⟨ε,signedSum x ε,hz,
    fun i hi => (Complex.normSq_pos.mpr hi).trans_le (hproj i)⟩

end SignSemicircle

#print axioms SignSemicircle.pick
#print axioms SignSemicircle.pick_not
#print axioms SignSemicircle.pick_normSq
#print axioms SignSemicircle.pick_ne_zero
#print axioms SignSemicircle.signedSum
#print axioms SignSemicircle.signedSum_flip
#print axioms SignSemicircle.max_sign_projection
#print axioms SignSemicircle.exists_max_signs
#print axioms SignSemicircle.exists_signed_open_semicircle
