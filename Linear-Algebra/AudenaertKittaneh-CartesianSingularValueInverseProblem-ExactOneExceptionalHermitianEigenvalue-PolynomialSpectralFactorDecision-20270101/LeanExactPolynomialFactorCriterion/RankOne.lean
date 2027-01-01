import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic
open scoped BigOperators Matrix
namespace AKRankOne
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
abbrev C := ℂ
def diagA (a : ι → C) : Matrix ι ι C := Matrix.diagonal a
def outer (v w : ι → C) : Matrix ι ι C := fun i j => v i * w j
def X (a v : ι → C) : Matrix ι (Fin 2) C := fun i j => if j = 0 then v i else a i * v i
def Y (a w : ι → C) : Matrix (Fin 2) ι C := fun i j => if i = 0 then w j else a j * w j
def K (beta b : C) : Matrix (Fin 2) (Fin 2) C :=
  !![2*beta*b+b^2,-Complex.I*b;Complex.I*b,0]
def gram (a v w : ι → C) (beta b : C) : Matrix ι ι C :=
  (diagA a)^2 + beta^2 • (1 : Matrix ι ι C) +
  (2*beta*b+b^2) • outer v w + (Complex.I*b) • (diagA a * outer v w - outer v w * diagA a)
theorem exact_rank_two (a v w : ι → C) (beta b : C) :
  gram a v w beta b = (diagA a)^2 + beta^2 • (1 : Matrix ι ι C) + X a v * K beta b * Y a w := by
  ext i j
  simp only [gram,diagA,Matrix.add_apply,Matrix.sub_apply,Matrix.smul_apply,Matrix.diagonal_mul,Matrix.mul_diagonal]
  simp [X,Y,K,outer,Matrix.mul_apply,Fin.sum_univ_two]
  ring
def delta (a : ι → C) (x : C) : Matrix ι ι C :=
  Matrix.diagonal fun i => x^2 - a i ^ 2
def deltaInv (a : ι → C) (x : C) : Matrix ι ι C :=
  Matrix.diagonal fun i => (x^2 - a i ^ 2)⁻¹
theorem delta_mul_inv (a : ι → C) (x : C) (h : ∀ i, x^2 - a i^2 ≠ 0) :
  delta a x * deltaInv a x = 1 := by
  rw [delta,deltaInv,Matrix.diagonal_mul_diagonal]
  ext i j
  by_cases hij : i = j
  · subst j
    simp [h]
  · simp [Matrix.diagonal_apply_ne _ hij,Matrix.one_apply_ne hij]
theorem rank_two_determinant (a v w : ι → C) (beta b x : C) (h : ∀ i, x^2 - a i^2 ≠ 0) :
  Matrix.det (delta a x - X a v * K beta b * Y a w) =
    Matrix.det (delta a x) * Matrix.det (1 - K beta b * Y a w * deltaInv a x * X a v) := by
  have H : delta a x - X a v * K beta b * Y a w =
      delta a x * (1 - deltaInv a x * (X a v * K beta b * Y a w)) := by
    rw [Matrix.mul_sub,Matrix.mul_one,← Matrix.mul_assoc,delta_mul_inv a x h,Matrix.one_mul]
  rw [H,Matrix.det_mul]
  congr 1
  rw [show deltaInv a x * (X a v * K beta b * Y a w) =
    (deltaInv a x * X a v) * (K beta b * Y a w) by simp only [Matrix.mul_assoc],
    Matrix.det_one_sub_mul_comm]
  simp only [Matrix.mul_assoc]
def g (a v w : ι → C) (x : C) := ∑ i, v i*w i/(x^2-a i^2)
def h (a v w : ι → C) (x : C) := ∑ i, a i*v i*w i/(x^2-a i^2)
def j (a v w : ι → C) (x : C) := ∑ i, a i^2*v i*w i/(x^2-a i^2)
theorem reduced_rank_two (a v w : ι → C) (x : C) :
  Y a w * deltaInv a x * X a v = !![g a v w x,h a v w x;h a v w x,j a v w x] := by
  ext p q
  rw [Matrix.mul_apply]
  simp only [deltaInv,Matrix.mul_diagonal]
  fin_cases p <;> fin_cases q <;>
    simp [Y,X,g,h,j,div_eq_mul_inv] <;>
    apply Finset.sum_congr rfl <;> intro i hi <;> ring
omit [DecidableEq ι] in
theorem relation_j (a v w : ι → C) (x : C) (hnorm : ∑ i, v i*w i = 1)
  (hp : ∀ i, x^2-a i^2 ≠ 0) :
  j a v w x = x^2*g a v w x - 1 := by
  rw [j,g,← hnorm,Finset.mul_sum,← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  field_simp [hp i]
  ring
theorem two_by_two_det (beta b g h j : C) :
  Matrix.det (1 - K beta b * !![g,h;h,j]) =
    1-(2*beta*b+b^2)*g-b^2*(g*j-h^2) := by
  simp [Matrix.det_fin_two, K]
  linear_combination b^2*g*j * Complex.I_sq - b^2*h^2 * Complex.I_sq
theorem normalized_determinant (a v w : ι → C) (beta b x : C)
  (hnorm : ∑ i, v i*w i = 1) (hp : ∀ i, x^2-a i^2 ≠ 0) :
  Matrix.det (delta a x - X a v * K beta b * Y a w) =
  Matrix.det (delta a x) * (1-2*beta*b*g a v w x - b^2*(x^2*(g a v w x)^2-(h a v w x)^2)) := by
  rw [rank_two_determinant a v w beta b x hp,show K beta b * Y a w * deltaInv a x * X a v =
     K beta b * (Y a w * deltaInv a x * X a v) by simp only [Matrix.mul_assoc],
     reduced_rank_two,two_by_two_det,relation_j a v w x hnorm hp]
  ring
def F (a v w : ι → C) (x : C) := ∑ i, v i*w i/(x-a i)
def P (a : ι → C) (x : C) := ∏ i, (x-a i)
def T (a v w : ι → C) (beta b x : C) := P a x * (beta+b*x*F a v w x)
omit [DecidableEq ι] in
theorem F_pos (a v w : ι → C) (x : C) (hp : ∀ i, x^2-a i^2 ≠ 0) :
  F a v w x = x*g a v w x + h a v w x := by
  rw [F,g,h,Finset.mul_sum,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  have h1 : x-a i ≠ 0 := by
    intro hh
    apply hp i
    linear_combination (x+a i)*hh
  field_simp [hp i,h1]
  ring
omit [DecidableEq ι] in
theorem F_neg (a v w : ι → C) (x : C) (hp : ∀ i, x^2-a i^2 ≠ 0) :
  F a v w (-x) = -x*g a v w x + h a v w x := by
  rw [F,g,h,Finset.mul_sum,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  have h1 : -x-a i ≠ 0 := by
    intro hh
    apply hp i
    linear_combination (a i-x)*hh
  field_simp [hp i,h1]
  ring
theorem delta_det (a : ι → C) (x : C) :
  Matrix.det (delta a x) = (-1)^Fintype.card ι * P a x * P a (-x) := by
  rw [delta,Matrix.det_diagonal,P,P,← Finset.card_univ,← Finset.prod_const,← Finset.prod_mul_distrib,← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro i hi
  ring
theorem shift_gram (a v w : ι → C) (beta b x : C) :
  (x^2+beta^2) • (1 : Matrix ι ι C) - gram a v w beta b =
    delta a x - X a v * K beta b * Y a w := by
  rw [exact_rank_two]
  have H : (x^2 : C) • (1 : Matrix ι ι C) - (diagA a)^2 = delta a x := by
    rw [diagA,show Matrix.diagonal a ^ 2 = Matrix.diagonal a * Matrix.diagonal a by rw [pow_two],Matrix.diagonal_mul_diagonal,delta]
    ext i j
    by_cases hij : i = j
    · subst j
      simp [pow_two]
    · simp [Matrix.one_apply_ne hij,Matrix.diagonal_apply_ne _ hij]
  rw [← H,add_smul]
  abel
theorem factor_identity (a v w : ι → C) (beta b x : C)
  (hnorm : ∑ i, v i*w i = 1) (hp : ∀ i, x^2-a i^2 ≠ 0) :
  (x^2+beta^2)*P a x*P a (-x) -
    (-1)^Fintype.card ι * x^2 * Matrix.det ((x^2+beta^2) • (1 : Matrix ι ι C) - gram a v w beta b) =
  T a v w beta b x * T a v w beta b (-x) := by
  rw [shift_gram,normalized_determinant a v w beta b x hnorm hp,delta_det,T,T,F_pos a v w x hp,F_neg a v w x hp]
  have hs : ((-1:C)^Fintype.card ι)^2 = 1 := by
    rw [← pow_mul]
    rw [mul_comm]
    simp [pow_mul]
  linear_combination -(x^2*P a x*P a (-x)*(1-2*beta*b*g a v w x-b^2*(x^2*(g a v w x)^2-(h a v w x)^2)))*hs
def B (v w : ι → C) (beta b : C) : Matrix ι ι C := beta • 1 + b • outer v w
def M (a v w : ι → C) (beta b : C) : Matrix ι ι C := diagA a + Complex.I • B v w beta b
omit [DecidableEq ι] in
theorem outer_idempotent (v w : ι → C) (hnorm : ∑ i, v i*w i = 1) :
  outer v w * outer v w = outer v w := by
  ext i j
  simp only [Matrix.mul_apply,outer]
  calc
    (∑ k, v i*w k*(v k*w j)) = v i * (∑ k, v k*w k) * w j := by
      rw [Finset.mul_sum,Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro k hk
      ring
    _ = _ := by rw [hnorm,mul_one]
theorem B_square (v w : ι → C) (beta b : C) (hnorm : ∑ i, v i*w i = 1) :
  (B v w beta b)^2 = beta^2 • (1 : Matrix ι ι C) + (2*beta*b+b^2) • outer v w := by
  rw [B,pow_two,Matrix.add_mul,Matrix.mul_add,Matrix.mul_add]
  simp only [Matrix.smul_mul,Matrix.mul_smul,Matrix.one_mul,Matrix.mul_one,smul_smul,outer_idempotent v w hnorm]
  ext i j
  simp
  ring
theorem gram_product (a v w : ι → C) (beta b : C) (hnorm : ∑ i, v i*w i = 1) :
  (diagA a - Complex.I • B v w beta b) * M a v w beta b = gram a v w beta b := by
  rw [M,Matrix.sub_mul,Matrix.mul_add,Matrix.mul_add]
  simp only [Matrix.smul_mul,Matrix.mul_smul,smul_smul,Complex.I_mul_I,neg_one_smul]
  rw [← pow_two, ← pow_two,B_square v w beta b hnorm,gram]
  rw [B,Matrix.mul_add,Matrix.add_mul]
  simp only [Matrix.mul_smul,Matrix.smul_mul,Matrix.mul_one,Matrix.one_mul,smul_add,smul_smul,smul_sub]
  abel
def Ppoly (a : ι → C) : Polynomial C := ∏ i, (Polynomial.X - Polynomial.C (a i))
def Qpoly (a v w : ι → C) : Polynomial C :=
  ∑ i, Polynomial.C (v i*w i) * ∏ k ∈ Finset.univ.erase i, (Polynomial.X-Polynomial.C (a k))
def Tpoly (a v w : ι → C) (beta b : C) :=
  Polynomial.C beta * Ppoly a + Polynomial.C b * Polynomial.X * Qpoly a v w
omit [DecidableEq ι] in
theorem eval_Ppoly (a : ι → C) (x : C) : (Ppoly a).eval x = P a x := by
  simp [Ppoly,P,Polynomial.eval_prod]
theorem eval_Qpoly (a v w : ι → C) (x : C) (hp : ∀ i, x-a i ≠ 0) :
  (Qpoly a v w).eval x = P a x * F a v w x := by
  simp only [Qpoly,F,P,Polynomial.eval_finset_sum,Polynomial.eval_mul,Polynomial.eval_C,Polynomial.eval_prod,Polynomial.eval_sub,Polynomial.eval_X]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  rw [← Finset.prod_erase_mul Finset.univ (fun k => x-a k) hi]
  field_simp [hp i]
theorem eval_Tpoly (a v w : ι → C) (beta b x : C) (hp : ∀ i, x-a i ≠ 0) :
  (Tpoly a v w beta b).eval x = T a v w beta b x := by
  simp [Tpoly,eval_Ppoly,eval_Qpoly a v w x hp,T]
  ring
theorem polynomial_factor_identity (a v w : ι → C) (beta b : C)
  (hnorm : ∑ i, v i*w i = 1) :
  (Polynomial.X^2+Polynomial.C (beta^2))* Ppoly a * (Ppoly a).comp (-Polynomial.X) -
    Polynomial.C ((-1)^Fintype.card ι) * Polynomial.X^2 *
      (gram a v w beta b).charpoly.comp (Polynomial.X^2+Polynomial.C (beta^2)) =
  Tpoly a v w beta b * (Tpoly a v w beta b).comp (-Polynomial.X) := by
  apply Polynomial.eq_of_infinite_eval_eq
  have Hinf : (Set.univ \ (Set.range a ∪ Set.range (fun i => -a i))).Infinite :=
    Set.infinite_univ.diff ((Set.finite_range a).union (Set.finite_range _))
  apply Hinf.mono
  intro x hx
  have hp1 : ∀ i, x-a i ≠ 0 := by
    intro i h
    apply hx.2
    left
    exact ⟨i,(sub_eq_zero.mp h).symm⟩
  have hp2 : ∀ i, -x-a i ≠ 0 := by
    intro i h
    apply hx.2
    right
    exact ⟨i,by linear_combination h⟩
  have hp : ∀ i, x^2-a i^2 ≠ 0 := by
    intro i h
    have hh : (x-a i)*(-x-a i)=0 := by linear_combination -h
    exact (mul_eq_zero.mp hh).elim (hp1 i) (hp2 i)
  simp only [Set.mem_setOf_eq,Polynomial.eval_add,Polynomial.eval_pow,Polynomial.eval_X,Polynomial.eval_C,Polynomial.eval_mul,
    Polynomial.eval_sub,Polynomial.eval_comp,Polynomial.eval_neg,eval_Ppoly,eval_Tpoly a v w beta b x hp1,eval_Tpoly a v w beta b (-x) hp2]
  rw [Matrix.eval_charpoly]
  have Hscalar : Matrix.scalar ι (x^2+beta^2) = (x^2+beta^2) • (1 : Matrix ι ι C) := by
    ext i j
    by_cases hij : i = j
    · subst j
      simp [Matrix.scalar]
    · simp [Matrix.scalar,Matrix.diagonal_apply_ne _ hij,Matrix.one_apply_ne hij]
  rw [Hscalar]
  exact factor_identity a v w beta b x hnorm hp
def actualM (a : ι → ℝ) (v : ι → C) (beta b : ℝ) :=
  M (fun i => (a i : C)) v (fun i => star (v i)) (beta:C) (b:C)
omit [Fintype ι] [DecidableEq ι] in
theorem outer_hermitian (v : ι → C) :
  (outer v (fun i => star (v i)))ᴴ = outer v (fun i => star (v i)) := by
  ext i j
  simp [outer,Matrix.conjTranspose_apply,mul_comm]
omit [Fintype ι] in
theorem diag_hermitian (a : ι → ℝ) : (diagA (fun i => (a i:C)))ᴴ = diagA (fun i => (a i:C)) := by
  ext i j
  by_cases hij : i = j
  · subst j
    simp [diagA,Matrix.conjTranspose_apply]
  · simp [diagA,Matrix.conjTranspose_apply,Matrix.diagonal_apply_ne _ hij,Matrix.diagonal_apply_ne _ (Ne.symm hij)]
omit [Fintype ι] in
theorem B_hermitian (v : ι → C) (beta b : ℝ) :
  (B v (fun i => star (v i)) (beta:C) (b:C))ᴴ = B v (fun i => star (v i)) (beta:C) (b:C) := by
  rw [B,Matrix.conjTranspose_add,Matrix.conjTranspose_smul,Matrix.conjTranspose_smul,Matrix.conjTranspose_one,outer_hermitian]
  simp
theorem actual_gram (a : ι → ℝ) (v : ι → C) (beta b : ℝ)
  (hnorm : ∑ i, v i*star (v i) = 1) :
  (actualM a v beta b)ᴴ * actualM a v beta b =
    gram (fun i => (a i:C)) v (fun i => star (v i)) (beta:C) (b:C) := by
  unfold actualM
  rw [show (M (fun i => (a i:C)) v (fun i => star (v i)) (beta:C) (b:C))ᴴ =
      diagA (fun i => (a i:C)) - Complex.I • B v (fun i => star (v i)) (beta:C) (b:C) by
    rw [M,Matrix.conjTranspose_add,Matrix.conjTranspose_smul,diag_hermitian,B_hermitian]
    simp [sub_eq_add_neg]]
  exact gram_product _ _ _ _ _ hnorm
theorem actual_polynomial_factor_identity (a : ι → ℝ) (v : ι → C) (beta b : ℝ)
  (hnorm : ∑ i, v i*star (v i) = 1) :
  (Polynomial.X^2+Polynomial.C ((beta:C)^2))* Ppoly (fun i => (a i:C)) *
      (Ppoly (fun i => (a i:C))).comp (-Polynomial.X) -
    Polynomial.C ((-1)^Fintype.card ι) * Polynomial.X^2 *
      ((actualM a v beta b)ᴴ * actualM a v beta b).charpoly.comp (Polynomial.X^2+Polynomial.C ((beta:C)^2)) =
  Tpoly (fun i => (a i:C)) v (fun i => star (v i)) (beta:C) (b:C) *
    (Tpoly (fun i => (a i:C)) v (fun i => star (v i)) (beta:C) (b:C)).comp (-Polynomial.X) := by
  rw [actual_gram a v beta b hnorm]
  exact polynomial_factor_identity _ _ _ _ _ hnorm
def spectralD (a : ι → ℝ) (beta : ℝ) (S : Polynomial C) : Polynomial C :=
  (Polynomial.X^2+Polynomial.C ((beta:C)^2))* Ppoly (fun i => (a i:C)) *
      (Ppoly (fun i => (a i:C))).comp (-Polynomial.X) -
    Polynomial.C ((-1)^Fintype.card ι) * Polynomial.X^2 *
      S.comp (Polynomial.X^2+Polynomial.C ((beta:C)^2))
omit [DecidableEq ι] in
theorem spectralD_injective (a : ι → ℝ) (beta : ℝ) : Function.Injective (spectralD a beta) := by
  intro S U H
  unfold spectralD at H
  have H' := sub_right_inj.mp H
  have hcoef : Polynomial.C ((-1:C)^Fintype.card ι) * Polynomial.X^2 ≠ 0 := by
    exact mul_ne_zero (by simp) (by simp)
  have hc := mul_left_cancel₀ hcoef H'
  apply sub_eq_zero.mp
  have hz : (S-U).comp (Polynomial.X^2+Polynomial.C ((beta:C)^2)) = 0 := by
    rw [Polynomial.sub_comp,hc,sub_self]
  rcases Polynomial.comp_eq_zero_iff.mp hz with hz|⟨h0,hh⟩
  · exact hz
  · have hh2 := congrArg (fun p : Polynomial C => p.coeff 2) hh
    simp only [Polynomial.coeff_add,Polynomial.coeff_X_pow,Polynomial.coeff_C,if_neg (by decide : (2:ℕ) ≠ 0),add_zero] at hh2
    exact (one_ne_zero hh2).elim
def weightT (a weights : ι → ℝ) (beta b : ℝ) : Polynomial C :=
  Tpoly (fun i => (a i:C)) (fun i => (weights i:C)) (fun _ => 1) (beta:C) (b:C)
theorem T_from_weights (a : ι → ℝ) (v : ι → C) (beta b : ℝ) :
  Tpoly (fun i => (a i:C)) v (fun i => star (v i)) (beta:C) (b:C) =
    weightT a (fun i => Complex.normSq (v i)) beta b := by
  simp only [Tpoly,weightT,Qpoly,mul_one,Complex.star_def,Complex.mul_conj]
omit [Fintype ι] [DecidableEq ι] in
theorem weight_realization (weights : ι → ℝ) (hpos : ∀ i, 0 ≤ weights i) :
  ∃ v : ι → C, (∀ i, v i * star (v i) = (weights i:C)) ∧ ∀ i, (v i).im = 0 := by
  refine ⟨fun i => (Real.sqrt (weights i):C),?_,?_⟩
  · intro i
    simp [← Complex.ofReal_mul,Real.mul_self_sqrt (hpos i)]
  · simp
theorem exact_weighted_factor_criterion (a : ι → ℝ) (beta b : ℝ) (S : Polynomial C) :
  (∃ v : ι → C, (∑ i, v i*star (v i) = 1) ∧ ((actualM a v beta b)ᴴ * actualM a v beta b).charpoly = S) ↔
  (∃ weights : ι → ℝ, (∀ i, 0 ≤ weights i) ∧ (∑ i, weights i = 1) ∧
    spectralD a beta S = weightT a weights beta b * (weightT a weights beta b).comp (-Polynomial.X)) := by
  constructor
  · rintro ⟨v,hnorm,hS⟩
    refine ⟨fun i => Complex.normSq (v i),fun i => Complex.normSq_nonneg _,?_,?_⟩
    · have H := congrArg Complex.re hnorm
      simp [Complex.mul_conj] at H
      exact H
    · have H := actual_polynomial_factor_identity a v beta b hnorm
      rw [hS,T_from_weights a v beta b] at H
      exact H
  · rintro ⟨weights,hpos,hsum,H⟩
    obtain ⟨v,hv,hreal⟩ := weight_realization weights hpos
    have hnorm : ∑ i, v i*star (v i) = 1 := by
      simp_rw [hv]
      exact_mod_cast hsum
    refine ⟨v,hnorm,?_⟩
    apply spectralD_injective a beta
    have Hact := actual_polynomial_factor_identity a v beta b hnorm
    have HT : Tpoly (fun i => (a i:C)) v (fun i => star (v i)) (beta:C) (b:C) =
        weightT a weights beta b := by
      simp only [Tpoly,weightT,Qpoly,hv,mul_one]
    rw [HT] at Hact
    exact Hact.trans H.symm
theorem real_witness (a : ι → ℝ) (beta b : ℝ) (S : Polynomial C) :
  (∃ v : ι → C, (∑ i, v i*star (v i) = 1) ∧ ((actualM a v beta b)ᴴ * actualM a v beta b).charpoly = S) →
  ∃ v : ι → C, (∀ i, (v i).im = 0) ∧ (∑ i, v i*star (v i) = 1) ∧
    ((actualM a v beta b)ᴴ * actualM a v beta b).charpoly = S := by
  intro H
  obtain ⟨weights,hpos,hsum,H⟩ := (exact_weighted_factor_criterion a beta b S).mp H
  obtain ⟨v,hv,hreal⟩ := weight_realization weights hpos
  have hnorm : ∑ i, v i*star (v i) = 1 := by
    simp_rw [hv]
    exact_mod_cast hsum
  refine ⟨v,hreal,hnorm,?_⟩
  apply spectralD_injective a beta
  have Hact := actual_polynomial_factor_identity a v beta b hnorm
  have HT : Tpoly (fun i => (a i:C)) v (fun i => star (v i)) (beta:C) (b:C) =
      weightT a weights beta b := by
    simp only [Tpoly,weightT,Qpoly,hv,mul_one]
  rw [HT] at Hact
  exact Hact.trans H.symm
theorem B_charpoly (v w : ι → C) (beta b : C)
  (hnorm : ∑ i, v i*w i = 1) :
  (B v w beta b).charpoly =
    (Polynomial.X-Polynomial.C beta)^(Fintype.card ι-1) *
      (Polynomial.X-Polynomial.C (beta+b)) := by
  have hnon : Nonempty ι := by
    by_contra! hE
    haveI : IsEmpty ι := hE
    simp at hnorm
  have hcard : 1 ≤ Fintype.card ι := Fintype.card_pos
  have HM : B v w beta b = Matrix.vecMulVec (fun i => b*v i) w - Matrix.scalar ι (-beta) := by
    ext i j
    by_cases hij : i = j
    · subst j
      simp [B,outer,Matrix.vecMulVec,Matrix.scalar]
      ring
    · simp [B,outer,Matrix.vecMulVec,Matrix.scalar,Matrix.one_apply_ne hij,Matrix.diagonal_apply_ne _ hij]
      ring
  rw [HM,Matrix.charpoly_sub_scalar,Matrix.charpoly_vecMulVec]
  have hdot : (fun i => b*v i) ⬝ᵥ w = b := by
    simp only [dotProduct,mul_assoc,← Finset.mul_sum,hnorm,mul_one]
  rw [hdot]
  simp only [Polynomial.sub_comp,Polynomial.pow_comp,Polynomial.X_comp,Polynomial.smul_comp]
  have hp : (Polynomial.X + Polynomial.C (-beta)) ^ Fintype.card ι =
      (Polynomial.X + Polynomial.C (-beta)) ^ (Fintype.card ι-1) * (Polynomial.X + Polynomial.C (-beta)) := by
    rw [← pow_succ,Nat.sub_add_cancel hcard]
  rw [hp]
  simp only [Polynomial.smul_eq_C_mul,Polynomial.C_add,Polynomial.C_neg,sub_eq_add_neg]
  ring
end
end AKRankOne






#print axioms AKRankOne.C
#print axioms AKRankOne.diagA
#print axioms AKRankOne.outer
#print axioms AKRankOne.X
#print axioms AKRankOne.Y
#print axioms AKRankOne.K
#print axioms AKRankOne.gram
#print axioms AKRankOne.exact_rank_two
#print axioms AKRankOne.delta
#print axioms AKRankOne.deltaInv
#print axioms AKRankOne.delta_mul_inv
#print axioms AKRankOne.rank_two_determinant
#print axioms AKRankOne.g
#print axioms AKRankOne.h
#print axioms AKRankOne.j
#print axioms AKRankOne.reduced_rank_two
#print axioms AKRankOne.relation_j
#print axioms AKRankOne.two_by_two_det
#print axioms AKRankOne.normalized_determinant
#print axioms AKRankOne.F
#print axioms AKRankOne.P
#print axioms AKRankOne.T
#print axioms AKRankOne.F_pos
#print axioms AKRankOne.F_neg
#print axioms AKRankOne.delta_det
#print axioms AKRankOne.shift_gram
#print axioms AKRankOne.factor_identity
#print axioms AKRankOne.B
#print axioms AKRankOne.M
#print axioms AKRankOne.outer_idempotent
#print axioms AKRankOne.B_square
#print axioms AKRankOne.gram_product
#print axioms AKRankOne.Ppoly
#print axioms AKRankOne.Qpoly
#print axioms AKRankOne.Tpoly
#print axioms AKRankOne.eval_Ppoly
#print axioms AKRankOne.eval_Qpoly
#print axioms AKRankOne.eval_Tpoly
#print axioms AKRankOne.polynomial_factor_identity
#print axioms AKRankOne.actualM
#print axioms AKRankOne.outer_hermitian
#print axioms AKRankOne.diag_hermitian
#print axioms AKRankOne.B_hermitian
#print axioms AKRankOne.actual_gram
#print axioms AKRankOne.actual_polynomial_factor_identity
#print axioms AKRankOne.spectralD
#print axioms AKRankOne.spectralD_injective
#print axioms AKRankOne.weightT
#print axioms AKRankOne.T_from_weights
#print axioms AKRankOne.weight_realization
#print axioms AKRankOne.exact_weighted_factor_criterion
#print axioms AKRankOne.real_witness
#print axioms AKRankOne.B_charpoly
