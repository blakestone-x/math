import BISTBlockVCNumeric
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

open scoped BigOperators
set_option linter.unusedSectionVars false
namespace BISTMatrixVC
universe u v w
variable {F G A I : Type*} [Field F] [Fintype G] [Fintype A] [DecidableEq A]
abbrev Var (G A : Type*) := G × (A × A)
abbrev Pol (F G A : Type*) [CommSemiring F] := MvPolynomial (Var G A) F
def mat (z : Var G A → F) (g : G) : Matrix A A F := fun i j => z (g,i,j)
noncomputable def prodP (g h : G) (a : A × A) : Pol F G A :=
  ∑ j : A, MvPolynomial.X (g,a.1,j) * MvPolynomial.X (h,j,a.2)
noncomputable def glP (q : G × G × G) (a : A × A) : Pol F G A :=
  prodP q.1 q.2.1 a - MvPolynomial.X (q.2.2,a)
noncomputable def pglP (q : G × G × G) (ab : (A × A) × (A × A)) : Pol F G A :=
  prodP q.1 q.2.1 ab.1 * MvPolynomial.X (q.2.2,ab.2) -
    prodP q.1 q.2.1 ab.2 * MvPolynomial.X (q.2.2,ab.1)
theorem eval_prodP (z : Var G A → F) (g h : G) (a : A × A) :
    MvPolynomial.eval z (prodP g h a) = (mat z g * mat z h) a.1 a.2 := by
  simp [prodP, Matrix.mul_apply, mat, map_sum, map_mul]
theorem eval_glP (z : Var G A → F) (q : G × G × G) (a : A × A) :
    MvPolynomial.eval z (glP q a) =
      (mat z q.1 * mat z q.2.1) a.1 a.2 - mat z q.2.2 a.1 a.2 := by
  simp [glP, eval_prodP, mat]
theorem eval_pglP (z : Var G A → F) (q : G × G × G) (ab : (A × A) × (A × A)) :
    MvPolynomial.eval z (pglP q ab) =
      (mat z q.1 * mat z q.2.1) ab.1.1 ab.1.2 * mat z q.2.2 ab.2.1 ab.2.2 -
      (mat z q.1 * mat z q.2.1) ab.2.1 ab.2.2 * mat z q.2.2 ab.1.1 ab.1.2 := by
  simp [pglP, eval_prodP, mat]
theorem degree_prodP (g h : G) (a : A × A) : (prodP (F:=F) g h a).totalDegree ≤ 2 := by
  unfold prodP
  apply (MvPolynomial.totalDegree_finset_sum _ _).trans
  rw [Finset.sup_le_iff]
  intro j hj
  exact (MvPolynomial.totalDegree_mul _ _).trans (by simp [MvPolynomial.totalDegree_X])
theorem degree_glP (q : G × G × G) (a : A × A) : (glP (F:=F) q a).totalDegree ≤ 2 := by
  unfold glP
  apply (MvPolynomial.totalDegree_sub _ _).trans
  exact max_le (degree_prodP _ _ _) (by simp [MvPolynomial.totalDegree_X])
theorem degree_pglP (q : G × G × G) (ab : (A × A) × (A × A)) :
    (pglP (F:=F) q ab).totalDegree ≤ 3 := by
  unfold pglP
  apply (MvPolynomial.totalDegree_sub _ _).trans
  apply max_le
  all_goals
    apply (MvPolynomial.totalDegree_mul _ _).trans
    rw [MvPolynomial.totalDegree_X]
    exact Nat.add_le_add_right (degree_prodP _ _ _) _
theorem gl_iff (z : Var G A → F) (q : G × G × G) :
    (mat z q.1 * mat z q.2.1 ≠ mat z q.2.2) ↔
      ∃ a : A × A, MvPolynomial.eval z (glP q a) ≠ 0 := by
  classical
  constructor
  · intro h
    by_contra! hn
    apply h
    apply Matrix.ext
    intro i j
    exact sub_eq_zero.mp (by simpa only [eval_glP] using hn (i,j))
  · rintro ⟨a,ha⟩ he
    exact ha (by simp [eval_glP,he])
theorem proportional_iff (u v : Matrix A A F) (hu : u ≠ 0) (hv : v ≠ 0) :
    (∃ c : F, c ≠ 0 ∧ u = c • v) ↔
      ∀ a b : A × A, u a.1 a.2 * v b.1 b.2 - u b.1 b.2 * v a.1 a.2 = 0 := by
  classical
  constructor
  · rintro ⟨c,hc,rfl⟩ a b
    simp only [Matrix.smul_apply, smul_eq_mul]
    ring
  · intro h
    have hv' : ∃ a b, v a b ≠ 0 := by
      by_contra! hn
      exact hv (Matrix.ext fun a b => by simpa using hn a b)
    obtain ⟨a,b,hab⟩ := hv'
    let c := u a b / v a b
    have he : u = c • v := by
      apply Matrix.ext
      intro i j
      simp only [Matrix.smul_apply, smul_eq_mul]
      have hmul : u i j * v a b = u a b * v i j := sub_eq_zero.mp (h (i,j) (a,b))
      dsimp [c]
      rw [div_mul_eq_mul_div]
      exact (eq_div_iff hab).mpr hmul
    refine ⟨c, ?_, he⟩
    intro hc
    exact hu (by simpa [hc] using he)

theorem pgl_iff (z : Var G A → F) (q : G × G × G)
    (hu : mat z q.1 * mat z q.2.1 ≠ 0) (hv : mat z q.2.2 ≠ 0) :
    (¬ ∃ c : F, c ≠ 0 ∧ mat z q.1 * mat z q.2.1 = c • mat z q.2.2) ↔
      ∃ ab : (A × A) × (A × A), MvPolynomial.eval z (pglP q ab) ≠ 0 := by
  classical
  rw [proportional_iff _ _ hu hv]
  push Not
  constructor
  · rintro ⟨a,b,hab⟩
    exact ⟨(a,b), by simpa only [eval_pglP] using hab⟩
  · rintro ⟨⟨a,b⟩,hab⟩
    exact ⟨a,b, by simpa only [eval_pglP] using hab⟩

variable [Fintype I] [DecidableEq I]
theorem gl_vc (q : I → G × G × G) (X : Set (Var G A → F))
    (hG : 0 < Fintype.card G) (hA : 0 < Fintype.card A)
    (hs : ∀ S : Finset I, ∃ z ∈ X, ∀ i : I, i ∈ S ↔
      mat z (q i).1 * mat z (q i).2.1 ≠ mat z (q i).2.2) :
    Fintype.card I < 6 * (Fintype.card G * Fintype.card A ^ 2) := by
  classical
  have hv : 0 < Fintype.card (Var G A) := by simp [Var, Fintype.card_prod, hG, hA]
  have hsh : ∀ S : Finset I, ∃ z ∈ X, ∀ i : I,
      i ∈ S ↔ ∃ a : A × A, MvPolynomial.eval z (glP (q i) a) ≠ 0 := by
    intro S
    obtain ⟨z,hz,h⟩ := hs S
    exact ⟨z,hz,fun i => (h i).trans (gl_iff z (q i))⟩
  have hb := BISTBlockVC.shattering_vc_degree_three_six
    (fun i a => glP (q i) a) X hv (fun i a => (degree_glP _ _).trans (by omega)) hsh
  simpa [Var,Fintype.card_prod,pow_two] using hb

theorem pgl_vc (q : I → G × G × G) (X : Set (Var G A → F))
    (hG : 0 < Fintype.card G) (hA : 0 < Fintype.card A)
    (hX : ∀ z ∈ X, ∀ i : I, mat z (q i).1 * mat z (q i).2.1 ≠ 0 ∧ mat z (q i).2.2 ≠ 0)
    (hs : ∀ S : Finset I, ∃ z ∈ X, ∀ i : I, i ∈ S ↔
      ¬ ∃ c : F, c ≠ 0 ∧ mat z (q i).1 * mat z (q i).2.1 = c • mat z (q i).2.2) :
    Fintype.card I < 6 * (Fintype.card G * Fintype.card A ^ 2) := by
  classical
  have hv : 0 < Fintype.card (Var G A) := by simp [Var, Fintype.card_prod, hG, hA]
  have hsh : ∀ S : Finset I, ∃ z ∈ X, ∀ i : I,
      i ∈ S ↔ ∃ ab : (A × A) × (A × A), MvPolynomial.eval z (pglP (q i) ab) ≠ 0 := by
    intro S
    obtain ⟨z,hz,h⟩ := hs S
    exact ⟨z,hz,fun i => (h i).trans (pgl_iff z (q i) (hX z hz i).1 (hX z hz i).2)⟩
  have hb := BISTBlockVC.shattering_vc_degree_three_six
    (fun i ab => pglP (q i) ab) X hv (fun i ab => degree_pglP _ _) hsh
  simpa [Var,Fintype.card_prod,pow_two] using hb

theorem pgl_vc_units (q : I → G × G × G) (X : Set (Var G A → F))
    (hG : 0 < Fintype.card G) (hA : 0 < Fintype.card A)
    (hX : ∀ z ∈ X, ∀ g : G, IsUnit (mat z g))
    (hs : ∀ S : Finset I, ∃ z ∈ X, ∀ i : I, i ∈ S ↔
      ¬ ∃ c : F, c ≠ 0 ∧ mat z (q i).1 * mat z (q i).2.1 = c • mat z (q i).2.2) :
    Fintype.card I < 6 * (Fintype.card G * Fintype.card A ^ 2) := by
  haveI : Nonempty A := Fintype.card_pos_iff.mp hA
  apply pgl_vc q X hG hA _ hs
  intro z hz i
  exact ⟨((hX z hz (q i).1).mul (hX z hz (q i).2.1)).ne_zero, (hX z hz (q i).2.2).ne_zero⟩
#print axioms eval_prodP
#print axioms eval_glP
#print axioms eval_pglP
#print axioms degree_prodP
#print axioms degree_glP
#print axioms degree_pglP
#print axioms gl_iff
#print axioms proportional_iff
#print axioms pgl_iff
#print axioms gl_vc
#print axioms pgl_vc
#print axioms pgl_vc_units
end BISTMatrixVC
