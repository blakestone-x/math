import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic
namespace SPR
open Complex
open scoped BigOperators ComplexConjugate
abbrev V := ℂ × ℂ
noncomputable def herm (z w : V) : ℂ := z.1 * conj w.1 - z.2 * conj w.2
noncomputable def quad (z : V) : ℝ := normSq z.1 - normSq z.2
noncomputable def bil (z w : V) : ℝ := (herm z w).re

theorem quad_herm (z : V) : (herm z z).re=quad z := by
  simp [herm,quad,Complex.mul_re,Complex.normSq_apply]

theorem quad_smul (z : V) (x : ℂ) : quad (x • z)=normSq x * quad z := by
  simp [quad,Prod.smul_fst,Prod.smul_snd,smul_eq_mul,Complex.normSq_mul]
  ring

theorem herm_smul (z w : V) (x y : ℂ) :
    herm (x • z) (y • w)=x*conj y*herm z w := by
  simp [herm,Prod.smul_fst,Prod.smul_snd,smul_eq_mul,map_mul]
  ring

theorem herm_symm (z w : V) : herm w z=conj (herm z w) := by
  simp [herm,map_sub,map_mul]
  ring

theorem quad_add (z w : V) : quad (z+w)=quad z+quad w+2*bil z w := by
  simp [quad,bil,herm,Complex.normSq_apply,Complex.mul_re]
  ring

theorem bil_add_left (z w v : V) : bil (z+w) v=bil z v+bil w v := by
  simp [bil,herm,add_mul]; ring

theorem bil_add_right (z w v : V) : bil z (w+v)=bil z w+bil z v := by
  simp [bil,herm,mul_add]; ring

theorem bil_sub_left (z w v : V) : bil (z-w) v=bil z v-bil w v := by
  simp [bil,herm,sub_mul]; ring

theorem bil_sub_right (z w v : V) : bil z (w-v)=bil z w-bil z v := by
  simp [bil,herm,mul_sub]; ring

theorem bil_smul_left (r : ℝ) (z w : V) : bil (r • z) w=r*bil z w := by
  simp [bil,herm,Complex.mul_re,Complex.mul_im,Complex.real_smul]; ring

theorem bil_smul_right (r : ℝ) (z w : V) : bil z (r • w)=r*bil z w := by
  simp [bil,herm,Complex.mul_re,Complex.mul_im,Complex.real_smul]; ring

theorem bil_zero_left (z : V) : bil 0 z=0 := by simp [bil,herm]
theorem bil_zero_right (z : V) : bil z 0=0 := by simp [bil,herm]

theorem source_mixed_difference (u u' v v' r : V)
    (h₁ : quad (u+v+r)=0) (h₂ : quad (u'+v+r)=0)
    (h₃ : quad (u+v'+r)=0) (h₄ : quad (u'+v'+r)=0) :
    bil (u-u') (v-v')=0 := by
  simp only [quad_add,bil_add_left] at h₁ h₂ h₃ h₄
  rw [bil_sub_left,bil_sub_right,bil_sub_right]
  linarith

def diffs (S : Set V) : Set V := {d | ∃ x∈S,∃ y∈S,d=x-y}
def centered (S : Set V) : Prop := S⊆(Submodule.span ℝ (diffs S) : Set V)

theorem source_span_orthogonal (S T : Set V)
    (h : ∀ x∈S,∀ x'∈S,∀ y∈T,∀ y'∈T,bil (x-x') (y-y')=0) :
    ∀ x∈Submodule.span ℝ (diffs S),∀ y∈Submodule.span ℝ (diffs T),bil x y=0 := by
  intro x hx y hy
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨u,hu,u',hu',rfl⟩ := hx
    induction hy using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨v,hv,v',hv',rfl⟩ := hy
      exact h u hu u' hu' v hv v' hv'
    | zero => exact bil_zero_right _
    | add y z hy hz ihy ihz => rw [bil_add_right,ihy,ihz,add_zero]
    | smul a y hy ih => exact (bil_smul_right a _ y).trans (by rw [ih,mul_zero])
  | zero => exact bil_zero_left _
  | add x z hx hz ihx ihz => rw [bil_add_left,ihx,ihz,add_zero]
  | smul a x hx ih => exact (bil_smul_left a x _).trans (by rw [ih,mul_zero])

theorem source_cone_orthogonality (S T : Set V) (r : V)
    (h : ∀ x∈S,∀ y∈T,quad (x+y+r)=0) :
    ∀ x∈Submodule.span ℝ (diffs S),∀ y∈Submodule.span ℝ (diffs T),bil x y=0 := by
  apply source_span_orthogonal
  intro x hx x' hx' y hy y' hy'
  exact source_mixed_difference x x' y y' r (h x hx y hy) (h x' hx' y hy) (h x hx y' hy') (h x' hx' y' hy')

end SPR

#print axioms SPR.quad_herm
#print axioms SPR.quad_smul
#print axioms SPR.herm_smul
#print axioms SPR.herm_symm
#print axioms SPR.quad_add
#print axioms SPR.bil_add_left
#print axioms SPR.bil_add_right
#print axioms SPR.bil_sub_left
#print axioms SPR.bil_sub_right
#print axioms SPR.bil_smul_left
#print axioms SPR.bil_smul_right
#print axioms SPR.bil_zero_left
#print axioms SPR.bil_zero_right
#print axioms SPR.source_mixed_difference
#print axioms SPR.source_span_orthogonal
#print axioms SPR.source_cone_orthogonality
