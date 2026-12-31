import Perm.Rank
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.LinearAlgebra.Dimension.Free
namespace Perm
open scoped BigOperators
open Polynomial
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
variable {F I : Type*} [Field F] [Fintype I] [DecidableEq I]

theorem row_left_smul (t : F) (u : I → F) (g : Coeff F I) : row (t • u) g = t • row u g := by
  funext S; simp [row,Pi.smul_apply,smul_eq_mul,Finset.mul_sum,mul_assoc]

theorem row_right_smul (t : F) (u : I → F) (g : Coeff F I) : row u (t • g) = t • row u g := by
  funext S
  simp only [row,Pi.smul_apply,smul_eq_mul,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  unfold mulX; split <;> simp [Pi.smul_apply,smul_eq_mul] <;> ring

theorem quadratic_line (g : Coeff F I) (T : Finset I) (u v : I → F) (t : F) :
    quadratic g T (u+t•v) = quadratic g T v*t^2 + (2*row u (row v g) T)*t + quadratic g T u := by
  simp only [quadratic,row_left_add,row_right_add,row_left_smul,row_right_smul,Pi.add_apply,Pi.smul_apply,smul_eq_mul]
  rw [row_comm v u]
  ring

theorem range_line (g : Coeff F I) (T : Finset I) (u v : (multiplication g).range) : ∃ b : F, ∀ t : F,
    rangeQuadratic g T (u+t•v) = rangeQuadratic g T v*t^2 + b*t + rangeQuadratic g T u := by
  obtain ⟨x,hx⟩ := u.property
  obtain ⟨y,hy⟩ := v.property
  have hx' : (multiplication g).rangeRestrict x = u := Subtype.ext hx
  have hy' : (multiplication g).rangeRestrict y = v := Subtype.ext hy
  rw [← hx',← hy']
  refine ⟨2*row x (row y g) T,fun t => ?_⟩
  rw [← map_smul,← map_add,rangeQuadratic_image,rangeQuadratic_image,rangeQuadratic_image,quadratic_line]

-- A nonzero quadratic polynomial on a line has at most two zeros.
theorem scalar_quadratic_zero_count [Fintype F] [DecidableEq F] (a b c : F) (ha : a ≠ 0) :
    (Finset.univ.filter (fun t : F => a*t^2+b*t+c=0)).card ≤ 2 := by
  let p : F[X] := C a * X^2 + C b * X + C c
  have hd : p.natDegree = 2 := Polynomial.natDegree_quadratic ha
  have hp : p ≠ 0 := by intro h; simp [h] at hd
  calc
    _ ≤ p.roots.toFinset.card := by
      apply Finset.card_le_card
      intro x hx
      rw [Multiset.mem_toFinset,Polynomial.mem_roots hp]
      simpa [p,Polynomial.IsRoot] using (Finset.mem_filter.mp hx).2
    _ ≤ p.roots.card := Multiset.toFinset_card_le _
    _ ≤ p.natDegree := Polynomial.card_roots' _
    _ = 2 := hd

theorem range_line_zero_count [Fintype F] [DecidableEq F] (g : Coeff F I) (T : Finset I)
    (u v : (multiplication g).range) (hv : rangeQuadratic g T v ≠ 0) :
    (Finset.univ.filter (fun t : F => rangeQuadratic g T (u + t • v) = 0)).card ≤ 2 := by
  obtain ⟨b,hb⟩ := range_line g T u v
  simp_rw [hb]
  exact scalar_quadratic_zero_count _ _ _ hv


theorem rangeQuadratic_density [Fintype F] [DecidableEq F] (g : Coeff F I) (T : Finset I)
    (v : (multiplication g).range) (hv : rangeQuadratic g T v ≠ 0) :
    (Finset.univ.filter (fun x : (multiplication g).range => rangeQuadratic g T x = 0)).card * Fintype.card F ≤
       2 * Fintype.card (multiplication g).range := by
  classical
  let V := (multiplication g).range
  have hv0 : v ≠ 0 := by
    intro h; apply hv
    have h' : (multiplication g).rangeRestrict 0 = 0 := map_zero _
    rw [h,← h',rangeQuadratic_image]
    simp [quadratic,row]
  let f : F →ₗ[F] V := LinearMap.toSpanSingleton F V v
  have hf : Function.Injective f := by
    intro a b h
    have hh : (a-b) • v = 0 := by
      change f (a-b) = 0
      rw [map_sub,h,sub_self]
    exact sub_eq_zero.mp ((smul_eq_zero.mp hh).resolve_right hv0)
  obtain ⟨W,hW⟩ := f.range.exists_isCompl
  let E : (W × F) ≃ₗ[F] V := (LinearEquiv.prodCongr (LinearEquiv.refl F W) (LinearEquiv.ofInjective f hf)).trans (Submodule.prodEquivOfIsCompl W f.range hW.symm)
  have hE (x : W × F) : E x = x.1.val + x.2 • v := by
    simp [E,Submodule.coe_prodEquivOfIsCompl',f]
  have hc : Fintype.card V = Fintype.card W * Fintype.card F := by
    rw [← Fintype.card_prod W F]
    exact Fintype.card_congr E.toEquiv.symm
  have hsum : (Finset.univ.filter (fun x : V => rangeQuadratic g T x = 0)).card ≤ 2 * Fintype.card W := by
    rw [Finset.card_filter,← Fintype.sum_equiv E.toEquiv _ _ (fun _ => rfl),Fintype.sum_prod_type]
    simp only [LinearEquiv.coe_toEquiv,hE]
    calc
      _ ≤ ∑ _ : W, 2 := by
        apply Finset.sum_le_sum
        intro x _
        rw [← Finset.card_filter]
        exact range_line_zero_count g T x v hv
      _ = _ := by simp [mul_comm]
  change (Finset.univ.filter (fun x : V => rangeQuadratic g T x = 0)).card * Fintype.card F ≤ 2 * Fintype.card V
  rw [hc,← mul_assoc]
  exact Nat.mul_le_mul_right _ hsum

end Perm

#print axioms Perm.row_left_smul
#print axioms Perm.row_right_smul
#print axioms Perm.quadratic_line
#print axioms Perm.range_line
#print axioms Perm.scalar_quadratic_zero_count
#print axioms Perm.range_line_zero_count
#print axioms Perm.rangeQuadratic_density
