import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic

open Matrix MvPolynomial
open scoped MatrixGroups
namespace ConductanceMoebius
set_option linter.unnecessarySeqFocus false
noncomputable section

abbrev SL := Matrix.SpecialLinearGroup (Fin 2) ℝ
abbrev Coord := Fin 2 × Fin 2
abbrev Poly := MvPolynomial Coord ℝ

def U (x : ℝ) : SL := ⟨!![1,x;0,1], by simp [Matrix.det_fin_two]⟩
def L (x : ℝ) : SL := ⟨!![1,0;x,1], by simp [Matrix.det_fin_two]⟩
def B (r s : ℝ) (hr : r ≠ 0) : SL :=
  ⟨!![1/r,s/r;1/r,(r^2+s)/r], by
    simp [Matrix.det_fin_two]
    field_simp
    <;> ring⟩

theorem U_zero : U 0 = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [U]
theorem U_add (x y : ℝ) : U (x+y) = U x * U y := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [U, Matrix.mul_apply, Fin.sum_univ_two, add_comm]

theorem U_nat (x : ℝ) (n : ℕ) : U ((n:ℝ)*x) = U x ^ n := by
  induction n with
  | zero => simp [U_zero]
  | succ n ih =>
    rw [Nat.cast_succ, add_mul, one_mul, U_add, ih, pow_succ]

theorem relative_B (r s t : ℝ) (hr : r ≠ 0) :
    (B r s hr)⁻¹ * B r t hr = U (t-s) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [B, U, Matrix.adjugate_fin_two, Matrix.mul_apply, Fin.sum_univ_two] <;>
    field_simp <;> ring

theorem lower_conjugate (r s v : ℝ) (hr : r ≠ 0) :
    U (-1) * B r s hr * U v * (B r s hr)⁻¹ * U 1 = L (-v/r^2) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [B, U, L, Matrix.adjugate_fin_two, Matrix.mul_apply, Fin.sum_univ_two] <;>
    field_simp <;> ring

def peval (p : Poly) (A : SL) : ℝ := MvPolynomial.eval (fun ij => A ij.1 ij.2) p

/-- Polynomial vanishing closure, expressed in the actual four matrix entries. -/
def Zvan (H : Subgroup SL) (A : SL) : Prop :=
  ∀ p : Poly, (∀ X ∈ H, peval p X = 0) → peval p A = 0

theorem mem_zvan (H : Subgroup SL) {A : SL} (hA : A ∈ H) : Zvan H A :=
  fun _ hp => hp A hA

def leftPoly (A : SL) (p : Poly) : Poly :=
  MvPolynomial.eval₂ MvPolynomial.C
    (fun ij => ∑ k : Fin 2, MvPolynomial.C (A ij.1 k) * MvPolynomial.X (k,ij.2)) p

def rightPoly (A : SL) (p : Poly) : Poly :=
  MvPolynomial.eval₂ MvPolynomial.C
    (fun ij => ∑ k : Fin 2, MvPolynomial.X (ij.1,k) * MvPolynomial.C (A k ij.2)) p

theorem leftPoly_eval (A X : SL) (p : Poly) :
    peval (leftPoly A p) X = peval p (A * X) := by
  unfold leftPoly peval
  change MvPolynomial.eval₂ (RingHom.id ℝ) _ _ = MvPolynomial.eval₂ (RingHom.id ℝ) _ _
  rw [← MvPolynomial.eval₂_assoc]
  congr 1
  funext ij
  simp [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply]

theorem rightPoly_eval (A X : SL) (p : Poly) :
    peval (rightPoly A p) X = peval p (X * A) := by
  unfold rightPoly peval
  change MvPolynomial.eval₂ (RingHom.id ℝ) _ _ = MvPolynomial.eval₂ (RingHom.id ℝ) _ _
  rw [← MvPolynomial.eval₂_assoc]
  congr 1
  funext ij
  simp [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply]

theorem zvan_mul (H : Subgroup SL) {A B : SL} (hA : Zvan H A) (hB : Zvan H B) :
    Zvan H (A*B) := by
  intro p hp
  rw [← leftPoly_eval]
  apply hB
  intro X hX
  rw [leftPoly_eval, ← rightPoly_eval X A]
  apply hA
  intro Y hY
  rw [rightPoly_eval]
  exact hp (Y*X) (H.mul_mem hY hX)

def Uentry (ij : Coord) : Polynomial ℝ :=
  if ij = (0,1) then Polynomial.X
  else if ij.1 = ij.2 then 1 else 0

def Urestrict (p : Poly) : Polynomial ℝ :=
  MvPolynomial.eval₂ Polynomial.C Uentry p

theorem Urestrict_eval (p : Poly) (x : ℝ) :
    Polynomial.eval x (Urestrict p) = peval p (U x) := by
  unfold Urestrict peval
  change Polynomial.evalRingHom x (MvPolynomial.eval₂ Polynomial.C Uentry p) = _
  rw [MvPolynomial.eval₂_comp_left]
  have h : (Polynomial.evalRingHom x).comp Polynomial.C = RingHom.id ℝ := by
    ext r; simp
  rw [h]
  congr 1
  funext ij
  rcases ij with ⟨i,j⟩
  fin_cases i <;> fin_cases j <;> simp [Uentry, U]

theorem all_U_zvan (H : Subgroup SL) {d : ℝ} (hd : d ≠ 0) (hU : U d ∈ H) :
    ∀ x, Zvan H (U x) := by
  intro x p hp
  have hp0 : Urestrict p = 0 := by
    by_contra hn
    have hf := Polynomial.finite_setOf_isRoot hn
    have hinf : Set.Infinite (Set.range (fun n : ℕ => (n:ℝ)*d)) := by
      apply Set.infinite_range_of_injective
      intro n m hnm
      exact_mod_cast (mul_right_cancel₀ hd hnm)
    apply hinf
    apply hf.subset
    rintro y ⟨n,rfl⟩
    change Polynomial.eval ((n:ℝ)*d) (Urestrict p) = 0
    rw [Urestrict_eval, U_nat]
    exact hp _ (H.pow_mem hU n)
  rw [← Urestrict_eval, hp0, Polynomial.eval_zero]

theorem factor_nonzero_lower (A : SL) (hc : A 1 0 ≠ 0) :
    A = U ((A 0 0-1)/(A 1 0)) * L (A 1 0) * U ((A 1 1-1)/(A 1 0)) := by
  have hdet := A.prop
  rw [Matrix.det_fin_two] at hdet
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [U,L, Matrix.mul_apply, Fin.sum_univ_two] <;>
    field_simp <;> nlinarith

theorem all_zvan_of_unipotents (H : Subgroup SL)
    (hu : ∀ x, Zvan H (U x)) (hl : ∀ x, Zvan H (L x)) (A : SL) :
    Zvan H A := by
  have hnonzero (W : SL) (hc : W 1 0 ≠ 0) : Zvan H W := by
    rw [factor_nonzero_lower W hc]
    exact zvan_mul H (zvan_mul H (hu _) (hl _)) (hu _)
  by_cases hc : A 1 0 = 0
  · have hdet := A.prop
    rw [Matrix.det_fin_two] at hdet
    have ha : A 0 0 ≠ 0 := by
      intro hh
      simp [hh,hc] at hdet
    have hla : (L 1 * A) 1 0 ≠ 0 := by
      simpa [L, Matrix.mul_apply, Fin.sum_univ_two, hc] using ha
    have hcancel : L (-1) * (L 1 * A) = A := by
      have hLL : L (-1) * L 1 = 1 := by
        ext i j
        fin_cases i <;> fin_cases j <;> simp [L,Matrix.mul_apply,Fin.sum_univ_two]
      rw [← mul_assoc, hLL, one_mul]
    rw [← hcancel]
    exact zvan_mul H (hl _) (hnonzero _ hla)
  · exact hnonzero _ hc

/-- Any subgroup containing two distinct source matrices is Zariski dense,
in the precise sense that every four-entry polynomial vanishing on it
vanishes on all of SL(2,R). -/
theorem source_Zariski_dense (H : Subgroup SL) {r s t : ℝ} (hr : r ≠ 0) (hst : s ≠ t)
    (hs : B r s hr ∈ H) (ht : B r t hr ∈ H) :
    ∀ A : SL, Zvan H A := by
  have hrel : U (t-s) ∈ H := by
    rw [← relative_B r s t hr]
    exact H.mul_mem (H.inv_mem hs) ht
  have hu := all_U_zvan H (sub_ne_zero.mpr hst.symm) hrel
  have hl (w : ℝ) : Zvan H (L w) := by
    have hz := zvan_mul H
      (zvan_mul H
        (zvan_mul H
          (zvan_mul H (hu (-1)) (mem_zvan H hs))
          (hu (-w*r^2)))
        (mem_zvan H (H.inv_mem hs)))
      (hu 1)
    rw [lower_conjugate r s (-w*r^2) hr] at hz
    have he : -(-w*r^2)/r^2 = w := by field_simp
    rwa [he] at hz
  exact all_zvan_of_unipotents H hu hl

theorem source_Zariski_dense_lambda (H : Subgroup SL) {lam s t : ℝ}
    (hlam : 0 < lam) (hst : s ≠ t)
    (hs : B (Real.sqrt lam) s (Real.sqrt_ne_zero'.mpr hlam) ∈ H)
    (ht : B (Real.sqrt lam) t (Real.sqrt_ne_zero'.mpr hlam) ∈ H) :
    ∀ A : SL, Zvan H A :=
  source_Zariski_dense H (Real.sqrt_ne_zero'.mpr hlam) hst hs ht

/-- Source affine projective action, in the actual conductance coordinate. -/
theorem source_action {lam s x : ℝ} (hlam : 0 < lam) (hs : 0 ≤ s) (hx : 0 ≤ x) :
    let A := B (Real.sqrt lam) s (Real.sqrt_ne_zero'.mpr hlam)
    (A 0 0*x + A 0 1)/(A 1 0*x + A 1 1) = (x+s)/(lam+x+s) := by
  dsimp [B]
  have hr := Real.sqrt_ne_zero'.mpr hlam
  have hsqr := Real.sq_sqrt hlam.le
  rw [hsqr]
  have hd : lam+x+s ≠ 0 := by positivity
  field_simp <;> ring

theorem source_map_bounds {lam x : ℝ} (hlam : 0 < lam) (hx : 0 < x) :
    0 < x/(lam+x) ∧ x/(lam+x) < 1 ∧ x/(lam+x) < x/lam := by
  have hd : 0 < lam+x := by positivity
  exact ⟨div_pos hx hd, (div_lt_one hd).2 (by linarith),
    (div_lt_div_iff₀ hd hlam).2 (by nlinarith)⟩

/-- The offspring distribution is supported on positive integers k=n+1. -/
theorem offspring_power_strict (p : ℕ → ℝ) (hp : ∀ n, 0 ≤ p n)
    (hs : Summable p) (ht : ∑' n, p n = 1)
    (hbranch : ∃ n, 0 < n ∧ 0 < p n) {b : ℝ} (hb : 0 < b) (hb1 : b < 1) :
    (∑' n : ℕ, p n * b^(n+1)) < b := by
  have hle (n : ℕ) : p n * b^(n+1) ≤ p n * b := by
    apply mul_le_mul_of_nonneg_left _ (hp n)
    simpa using pow_le_pow_of_le_one hb.le hb1.le (show 1 ≤ n+1 by omega)
  obtain ⟨n, hn, hpn⟩ := hbranch
  have hstrict : p n * b^(n+1) < p n * b := by
    apply mul_lt_mul_of_pos_left _ hpn
    have h' : b^(n+1) ≤ b^2 := pow_le_pow_of_le_one hb.le hb1.le (by omega)
    nlinarith
  have hsum : Summable (fun n => p n * b) := hs.mul_right b
  have h := Summable.tsum_lt_tsum_of_nonneg (fun n => mul_nonneg (hp n) (pow_nonneg hb.le _))
    hle hstrict hsum
  rw [tsum_mul_right, ht, one_mul] at h
  exact h

/-- Any strictly subunit singular mass satisfying the branching upper recursion vanishes. -/
theorem singular_mass_zero (p : ℕ → ℝ) (hp : ∀ n, 0 ≤ p n)
    (hs : Summable p) (ht : ∑' n, p n = 1)
    (hbranch : ∃ n, 0 < n ∧ 0 < p n)
    {b : ℝ} (hb : 0 ≤ b) (hb1 : b < 1)
    (hrec : b ≤ ∑' n : ℕ, p n * b^(n+1)) : b = 0 := by
  by_contra hn
  exact (not_lt_of_ge hrec) (offspring_power_strict p hp hs ht hbranch (lt_of_le_of_ne hb (Ne.symm hn)) hb1)

theorem two_source_generated_Zariski_dense {lam s t : ℝ}
    (hlam : 0 < lam) (hst : s ≠ t) (p : Poly)
    (hp : ∀ A ∈ Subgroup.closure
      ({B (Real.sqrt lam) s (Real.sqrt_ne_zero'.mpr hlam),
        B (Real.sqrt lam) t (Real.sqrt_ne_zero'.mpr hlam)} : Set SL), peval p A = 0) :
    ∀ A : SL, peval p A = 0 := by
  let H := Subgroup.closure
    ({B (Real.sqrt lam) s (Real.sqrt_ne_zero'.mpr hlam),
      B (Real.sqrt lam) t (Real.sqrt_ne_zero'.mpr hlam)} : Set SL)
  have hs : B (Real.sqrt lam) s (Real.sqrt_ne_zero'.mpr hlam) ∈ H :=
    Subgroup.subset_closure (by simp)
  have ht : B (Real.sqrt lam) t (Real.sqrt_ne_zero'.mpr hlam) ∈ H :=
    Subgroup.subset_closure (by simp)
  intro A
  exact source_Zariski_dense_lambda H hlam hst hs ht A p hp

/-- Conditional on having a positive AC component, the singular-mass bound
and the countable branching law force full AC mass.  This is the scalar
elimination after the measure-theoretic inequality. -/
theorem ac_mass_one (p : ℕ → ℝ) (hp : ∀ n, 0 ≤ p n)
    (hs : Summable p) (ht : ∑' n, p n = 1)
    (hbranch : ∃ n, 0 < n ∧ 0 < p n)
    {a b : ℝ} (ha : 0 < a) (hb : 0 ≤ b) (hab : a+b=1)
    (hrec : b ≤ ∑' n : ℕ, p n * b^(n+1)) : a = 1 := by
  have hb0 := singular_mass_zero p hp hs ht hbranch hb (by linarith) hrec
  linarith

end
end ConductanceMoebius

#print axioms ConductanceMoebius.U_zero
#print axioms ConductanceMoebius.U_add
#print axioms ConductanceMoebius.U_nat
#print axioms ConductanceMoebius.relative_B
#print axioms ConductanceMoebius.lower_conjugate
#print axioms ConductanceMoebius.mem_zvan
#print axioms ConductanceMoebius.leftPoly_eval
#print axioms ConductanceMoebius.rightPoly_eval
#print axioms ConductanceMoebius.zvan_mul
#print axioms ConductanceMoebius.Urestrict_eval
#print axioms ConductanceMoebius.all_U_zvan
#print axioms ConductanceMoebius.factor_nonzero_lower
#print axioms ConductanceMoebius.all_zvan_of_unipotents
#print axioms ConductanceMoebius.source_Zariski_dense
#print axioms ConductanceMoebius.source_Zariski_dense_lambda
#print axioms ConductanceMoebius.source_action
#print axioms ConductanceMoebius.source_map_bounds
#print axioms ConductanceMoebius.offspring_power_strict
#print axioms ConductanceMoebius.singular_mass_zero
#print axioms ConductanceMoebius.two_source_generated_Zariski_dense
#print axioms ConductanceMoebius.ac_mass_one
