import Mathlib.LinearAlgebra.Matrix.Hermitian
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Complex.BigOperators
import Mathlib.Tactic

open scoped BigOperators ComplexConjugate Matrix
noncomputable section
namespace GroundQFI

variable {R E : Type*} [Fintype R] [Fintype E]

def frobSq {A B : Type*} [Fintype A] [Fintype B] (M : Matrix A B ℂ) : ℝ :=
  ∑ i, ∑ j, Complex.normSq (M i j)

def q (d : R → ℝ) (i j : R) : ℝ := d i ^ 2 + d j ^ 2

def tangent (d : R → ℝ) (B : Matrix R R ℂ) : Matrix R R ℂ :=
  fun i j => B i j * (d j : ℂ) + (d i : ℂ) * star (B j i)

def residual (d : R → ℝ) (B : Matrix R R ℂ) : Matrix R R ℂ :=
  fun i j => (d i : ℂ) * B i j - (d j : ℂ) * star (B j i)

def qfi (d : R → ℝ) (η : Matrix R R ℂ) : ℝ :=
  2 * ∑ i, ∑ j, Complex.normSq (η i j) / q d i j

omit [Fintype R] in
theorem q_pos (d : R → ℝ) (hd : ∀ i, 0 < d i) (i j : R) :
    0 < q d i j := by unfold q; have := hd i; positivity

theorem pair_energy (a b : ℂ) (x y : ℝ) :
    Complex.normSq (a * (y : ℂ) + (x : ℂ) * star b) +
    Complex.normSq ((x : ℂ) * a - (y : ℂ) * star b) =
      (x^2+y^2)*(Complex.normSq a+Complex.normSq b) := by
  simp [Complex.normSq, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
    Complex.sub_re, Complex.sub_im]
  ring

omit [Fintype R] in
theorem tangent_hermitian (d : R → ℝ) (B : Matrix R R ℂ) : (tangent d B).IsHermitian := by
  apply Matrix.IsHermitian.ext
  intro i j
  simp [tangent, mul_comm, add_comm]

theorem frob_energy (d : R → ℝ) (hd : ∀ i, 0 < d i) (B : Matrix R R ℂ) :
    4 * frobSq B = qfi d (tangent d B) +
      2 * ∑ i, ∑ j, Complex.normSq (residual d B i j) / q d i j := by
  have h : ∀ i j, Complex.normSq (B i j) + Complex.normSq (B j i) =
      Complex.normSq (tangent d B i j) / q d i j +
      Complex.normSq (residual d B i j) / q d i j := by
    intro i j
    have hq := q_pos d hd i j
    rw [← add_div, eq_div_iff (ne_of_gt hq)]
    unfold tangent residual q
    rw [pair_energy]
    ring
  have hs := congrArg (fun f : R → R → ℝ => ∑ i, ∑ j, f i j) (funext fun i => funext (h i))
  simp only [Finset.sum_add_distrib] at hs
  have hswap : (∑ i:R, ∑ j:R, Complex.normSq (B j i)) = frobSq B := by
    rw [Finset.sum_comm]; rfl
  change frobSq B + _ = _ at hs
  rw [hswap] at hs
  unfold qfi
  linarith

theorem tangent_lower (d : R → ℝ) (hd : ∀ i, 0 < d i) (B : Matrix R R ℂ) :
    qfi d (tangent d B) ≤ 4 * frobSq B := by
  rw [frob_energy d hd B]
  apply le_add_of_nonneg_right
  apply mul_nonneg (by norm_num)
  exact Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
    div_nonneg (Complex.normSq_nonneg _) (q_pos d hd _ _).le

def best (d : R → ℝ) (η : Matrix R R ℂ) : Matrix R R ℂ :=
  fun i j => η i j * ((d j / q d i j : ℝ) : ℂ)

omit [Fintype R] in
theorem q_symm (d : R → ℝ) (i j : R) : q d i j = q d j i := by unfold q; ring

omit [Fintype R] in
theorem best_tangent_residual (d : R → ℝ) (hd : ∀ i, 0 < d i)
    (η : Matrix R R ℂ) (hη : η.IsHermitian) :
    tangent d (best d η) = η ∧ residual d (best d η) = 0 := by
  have hh : ∀ i j, star (best d η j i) = η i j * ((d i / q d i j : ℝ):ℂ) := by
    intro i j
    unfold best
    rw [star_mul',hη.apply i j, q_symm d j i]
    simp
  constructor <;> ext i j
  · have hc : (q d i j : ℂ) ≠ 0 := by exact_mod_cast ne_of_gt (q_pos d hd i j)
    change best d η i j * (d j:ℂ) + (d i:ℂ) * star (best d η j i) = η i j
    rw [hh]
    unfold best
    push_cast
    field_simp [hc]
    simp [q]
    ring_nf
    simp
  · change (d i:ℂ) * best d η i j - (d j:ℂ) * star (best d η j i) = 0
    rw [hh]
    unfold best
    push_cast
    ring

theorem best_attains (d : R → ℝ) (hd : ∀ i, 0 < d i)
    (η : Matrix R R ℂ) (hη : η.IsHermitian) :
    4 * frobSq (best d η) = qfi d η := by
  have ⟨h1,h2⟩ := best_tangent_residual d hd η hη
  rw [frob_energy d hd, h1,h2]
  simp

theorem min_tangent_qfi (d : R → ℝ) (hd : ∀ i, 0 < d i)
    (η : Matrix R R ℂ) (hη : η.IsHermitian) :
    (∃ B : Matrix R R ℂ, tangent d B = η ∧ 4 * frobSq B = qfi d η) ∧
      ∀ B : Matrix R R ℂ, tangent d B = η → qfi d η ≤ 4 * frobSq B := by
  exact ⟨⟨best d η,(best_tangent_residual d hd η hη).1,best_attains d hd η hη⟩,
    fun B h => h ▸ tangent_lower d hd B⟩


def gauge (d : R → ℝ) (H : Matrix R R ℂ) : Matrix R R ℂ :=
  fun i j => Complex.I * (d i : ℂ) * H i j

omit [Fintype R] in
theorem tangent_add (d : R → ℝ) (B C : Matrix R R ℂ) :
    tangent d (B+C) = tangent d B + tangent d C := by
  ext i j
  simp [tangent,add_mul,mul_add]
  ring

omit [Fintype R] in
theorem tangent_sub (d : R → ℝ) (B C : Matrix R R ℂ) :
    tangent d (B-C) = tangent d B - tangent d C := by
  ext i j
  simp [tangent,sub_mul,mul_sub]
  ring

omit [Fintype R] in
theorem gauge_zero (d : R → ℝ) (H : Matrix R R ℂ) (hH : H.IsHermitian) :
    tangent d (gauge d H) = 0 := by
  ext i j
  simp [tangent,gauge,hH.apply i j,star_mul',Complex.conj_I]
  ring

def recoverGauge (d : R → ℝ) (X : Matrix R R ℂ) : Matrix R R ℂ :=
  fun i j => -Complex.I * X i j / (d i:ℂ)

omit [Fintype R] in
theorem recover_gauge (d : R → ℝ) (hd : ∀ i, 0 < d i) (X : Matrix R R ℂ) :
    gauge d (recoverGauge d X) = X := by
  ext i j
  have hn : (d i:ℂ) ≠ 0 := by exact_mod_cast ne_of_gt (hd i)
  simp [gauge,recoverGauge]
  field_simp
  ring_nf
  simp [Complex.I_sq]

omit [Fintype R] in
theorem recoverGauge_hermitian (d : R → ℝ) (hd : ∀ i, 0 < d i)
    (X : Matrix R R ℂ) (hX : tangent d X = 0) :
    (recoverGauge d X).IsHermitian := by
  apply Matrix.IsHermitian.ext
  intro i j
  have hi : (d i:ℂ) ≠ 0 := by exact_mod_cast ne_of_gt (hd i)
  have hj : (d j:ℂ) ≠ 0 := by exact_mod_cast ne_of_gt (hd j)
  have he := congrFun (congrFun hX i) j
  change X i j * (d j:ℂ) + (d i:ℂ) * star (X j i) = 0 at he
  have hstar : star (recoverGauge d X j i) = Complex.I * star (X j i) / (d j:ℂ) := by
    simp [recoverGauge,star_div₀,star_mul',Complex.conj_I, mul_comm]
  rw [hstar]
  unfold recoverGauge
  field_simp [hi,hj]
  linear_combination he

omit [Fintype R] in
theorem tangent_kernel (d : R → ℝ) (hd : ∀ i, 0 < d i) (X : Matrix R R ℂ) :
    tangent d X = 0 ↔ ∃ H : Matrix R R ℂ, H.IsHermitian ∧ gauge d H = X := by
  constructor
  · intro h
    exact ⟨recoverGauge d X,recoverGauge_hermitian d hd X h,recover_gauge d hd X⟩
  · rintro ⟨H,hH,rfl⟩
    exact gauge_zero d H hH

theorem optimal_square_gauge (d : R → ℝ) (hd : ∀ i, 0 < d i) (B : Matrix R R ℂ) :
    ∃ H : Matrix R R ℂ, H.IsHermitian ∧
      4 * frobSq (B+gauge d H) = qfi d (tangent d B) := by
  let X := best d (tangent d B) - B
  have hx : tangent d X = 0 := by
    simp only [X,tangent_sub,(best_tangent_residual d hd _ (tangent_hermitian d B)).1,sub_self]
  obtain ⟨H,hH,he⟩ := (tangent_kernel d hd X).mp hx
  refine ⟨H,hH,?_⟩
  rw [he]
  have hb : B+X = best d (tangent d B) := by dsimp [X]; abel
  rw [hb,best_attains d hd _ (tangent_hermitian d B)]


def join (B : Matrix R R ℂ) (C : Matrix R E ℂ) : Matrix R (R ⊕ E) ℂ :=
  fun i j => Sum.elim (B i) (C i) j

def leftBlock (X : Matrix R (R ⊕ E) ℂ) : Matrix R R ℂ :=
  fun i j => X i (Sum.inl j)

def rightBlock (X : Matrix R (R ⊕ E) ℂ) : Matrix R E ℂ :=
  fun i j => X i (Sum.inr j)

theorem frob_split (X : Matrix R (R ⊕ E) ℂ) :
    frobSq X = frobSq (leftBlock X) + frobSq (rightBlock X) := by
  unfold frobSq
  simp_rw [Fintype.sum_sum_type]
  rw [Finset.sum_add_distrib]
  rfl

def schmidt [DecidableEq R] (d : R → ℝ) : Matrix R (R ⊕ E) ℂ :=
  join (Matrix.diagonal (fun i => (d i : ℂ))) 0

def fullGauge (d : R → ℝ) (H : Matrix (R ⊕ E) (R ⊕ E) ℂ) :
    Matrix R (R ⊕ E) ℂ :=
  fun i j => Complex.I * (d i : ℂ) * H (Sum.inl i) j

theorem schmidt_gauge_product [DecidableEq R] (d : R → ℝ)
    (H : Matrix (R ⊕ E) (R ⊕ E) ℂ) :
    Complex.I • (schmidt d * H) = fullGauge d H := by
  ext i j
  simp [Matrix.mul_apply,schmidt,join,Matrix.diagonal_apply,fullGauge,Fintype.sum_sum_type,mul_assoc]

def fullHermitian (H : Matrix R R ℂ) (A : Matrix R E ℂ) :
    Matrix (R ⊕ E) (R ⊕ E) ℂ :=
  fun i j => match i,j with
    | Sum.inl i, Sum.inl j => H i j
    | Sum.inl i, Sum.inr j => A i j
    | Sum.inr i, Sum.inl j => star (A j i)
    | Sum.inr _, Sum.inr _ => 0

omit [Fintype R] [Fintype E] in
theorem fullHermitian_isHermitian (H : Matrix R R ℂ) (A : Matrix R E ℂ)
    (hH : H.IsHermitian) : (fullHermitian H A).IsHermitian := by
  apply Matrix.IsHermitian.ext
  intro i j
  cases i <;> cases j <;> simp [fullHermitian,hH.apply]

def cancelRight (d : R → ℝ) (C : Matrix R E ℂ) : Matrix R E ℂ :=
  fun i j => Complex.I * C i j / (d i:ℂ)

omit [Fintype R] [Fintype E] in
theorem cancelRight_eq (d : R → ℝ) (hd : ∀ i, 0 < d i) (C : Matrix R E ℂ) (i : R) (j : E) :
    C i j + Complex.I * (d i:ℂ) * cancelRight d C i j = 0 := by
  have hn : (d i:ℂ) ≠ 0 := by exact_mod_cast ne_of_gt (hd i)
  unfold cancelRight
  field_simp
  ring_nf
  simp [Complex.I_sq]

theorem full_gauge_min (d : R → ℝ) (hd : ∀ i, 0 < d i) (B : Matrix R R ℂ)
    (C : Matrix R E ℂ) :
    (∃ H : Matrix (R ⊕ E) (R ⊕ E) ℂ, H.IsHermitian ∧
      4 * frobSq (join B C + fullGauge d H) = qfi d (tangent d B)) ∧
    ∀ H : Matrix (R ⊕ E) (R ⊕ E) ℂ, H.IsHermitian →
      qfi d (tangent d B) ≤ 4 * frobSq (join B C + fullGauge d H) := by
  constructor
  · obtain ⟨H,hH,hmin⟩ := optimal_square_gauge d hd B
    let HH := fullHermitian H (cancelRight d C)
    refine ⟨HH,fullHermitian_isHermitian _ _ hH,?_⟩
    have hleft : leftBlock (join B C + fullGauge d HH) = B+gauge d H := by rfl
    have hright : rightBlock (join B C + fullGauge d HH) = 0 := by
      ext i j
      exact cancelRight_eq d hd C i j
    rw [frob_split,hleft,hright]
    simp [frobSq] at *
    exact hmin
  · intro H hH
    let HH : Matrix R R ℂ := fun i j => H (Sum.inl i) (Sum.inl j)
    have hh : HH.IsHermitian := Matrix.IsHermitian.ext fun i j => hH.apply _ _
    have hleft : leftBlock (join B C + fullGauge d H) = B+gauge d HH := by rfl
    have he : tangent d (B+gauge d HH) = tangent d B := by rw [tangent_add,gauge_zero d HH hh,add_zero]
    have hmin := tangent_lower d hd (B+gauge d HH)
    rw [he] at hmin
    rw [frob_split,hleft]
    have hn : 0 ≤ frobSq (rightBlock (join B C + fullGauge d H)) :=
      Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => Complex.normSq_nonneg _
    linarith


theorem schmidt_derivative [DecidableEq R] (d : R → ℝ) (B : Matrix R R ℂ) (C : Matrix R E ℂ) :
    join B C * (schmidt d : Matrix R (R ⊕ E) ℂ)ᴴ +
      schmidt d * (join B C)ᴴ = tangent d B := by
  ext i j
  simp [Matrix.mul_apply,Matrix.conjTranspose_apply,schmidt,join,Matrix.diagonal_apply,
    Fintype.sum_sum_type,tangent,apply_ite (starRingEnd ℂ),mul_ite]

theorem schmidt_gauge_min [DecidableEq R] (d : R → ℝ) (hd : ∀ i, 0 < d i)
    (B : Matrix R R ℂ) (C : Matrix R E ℂ) :
    (∃ H : Matrix (R ⊕ E) (R ⊕ E) ℂ, H.IsHermitian ∧
      4 * frobSq (join B C + Complex.I • (schmidt d * H)) =
        qfi d (join B C * (schmidt d : Matrix R (R ⊕ E) ℂ)ᴴ + schmidt d * (join B C)ᴴ)) ∧
    ∀ H : Matrix (R ⊕ E) (R ⊕ E) ℂ, H.IsHermitian →
      qfi d (join B C * (schmidt d : Matrix R (R ⊕ E) ℂ)ᴴ + schmidt d * (join B C)ᴴ) ≤
        4 * frobSq (join B C + Complex.I • (schmidt d * H)) := by
  simp_rw [schmidt_derivative,schmidt_gauge_product]
  exact full_gauge_min d hd B C


def sld (d : R → ℝ) (η : Matrix R R ℂ) : Matrix R R ℂ :=
  fun i j => η i j * ((2 / q d i j : ℝ):ℂ)

omit [Fintype R] in
theorem sld_hermitian (d : R → ℝ) (η : Matrix R R ℂ) (hη : η.IsHermitian) :
    (sld d η).IsHermitian := by
  apply Matrix.IsHermitian.ext
  intro i j
  unfold sld
  rw [star_mul',hη.apply i j,q_symm d j i]
  simp

theorem dual_pair (x : ℂ) (z : ℂ) (q : ℝ) (hq : 0 < q) :
    2*(x * star z).re - (q/2)*Complex.normSq z =
      2 * Complex.normSq x / q -
      (q/2)*Complex.normSq (z-x*((2/q:ℝ):ℂ)) := by
  simp [Complex.normSq,Complex.mul_re,Complex.mul_im,Complex.sub_re,Complex.sub_im]
  field_simp
  ring

def dualScore (d : R → ℝ) (η A : Matrix R R ℂ) : ℝ :=
  ∑ i, ∑ j, (2*(η i j * star (A i j)).re - (q d i j/2)*Complex.normSq (A i j))

theorem dual_complete_square (d : R → ℝ) (hd : ∀ i, 0 < d i)
    (η A : Matrix R R ℂ) :
    dualScore d η A = qfi d η -
      ∑ i, ∑ j, (q d i j/2)*Complex.normSq (A i j - sld d η i j) := by
  unfold dualScore qfi
  have hh : ∀ i j, 2*(η i j * star (A i j)).re - (q d i j/2)*Complex.normSq (A i j) =
      2 * Complex.normSq (η i j) / q d i j -
      (q d i j/2)*Complex.normSq (A i j - η i j*((2/q d i j:ℝ):ℂ)) :=
    fun i j => dual_pair _ _ _ (q_pos d hd i j)
  simp_rw [hh]
  simp only [Finset.sum_sub_distrib,Finset.mul_sum,sld]
  congr 1
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  ring

theorem dual_exact (d : R → ℝ) (hd : ∀ i, 0 < d i)
    (η : Matrix R R ℂ) (hη : η.IsHermitian) :
    (∃ A : Matrix R R ℂ, A.IsHermitian ∧ dualScore d η A = qfi d η) ∧
      ∀ A : Matrix R R ℂ, dualScore d η A ≤ qfi d η := by
  constructor
  · refine ⟨sld d η,sld_hermitian d η hη,?_⟩
    rw [dual_complete_square d hd]
    simp
  · intro A
    rw [dual_complete_square d hd]
    have hn : 0 ≤ ∑ i, ∑ j, (q d i j/2)*Complex.normSq (A i j - sld d η i j) :=
      Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
        mul_nonneg (by have := q_pos d hd i j; positivity) (Complex.normSq_nonneg _)
    linarith


def diagonalState [DecidableEq R] (d : R → ℝ) : Matrix R R ℂ :=
  Matrix.diagonal fun i => ((d i^2:ℝ):ℂ)

theorem schmidt_state [DecidableEq R] (d : R → ℝ) :
    (schmidt d : Matrix R (R ⊕ E) ℂ) * (schmidt d : Matrix R (R ⊕ E) ℂ)ᴴ = diagonalState d := by
  ext i j
  simp [schmidt,join,diagonalState,Matrix.mul_apply,Matrix.diagonal_apply,Fintype.sum_sum_type]
  by_cases hij : i=j
  · simp [hij,pow_two]
  · simp [hij,Ne.symm hij]

theorem sld_equation [DecidableEq R] (d : R → ℝ) (hd : ∀ i, 0 < d i) (η : Matrix R R ℂ) :
    (1/2:ℂ) • (diagonalState d * sld d η + sld d η * diagonalState d) = η := by
  ext i j
  have hc : (q d i j : ℂ) ≠ 0 := by exact_mod_cast ne_of_gt (q_pos d hd i j)
  simp [diagonalState,Matrix.mul_apply,Matrix.diagonal_apply,sld]
  field_simp [hc]
  simp [q]

theorem trace_pair (η A : Matrix R R ℂ) (hA : A.IsHermitian) :
    (Matrix.trace (η*A)).re = ∑ i, ∑ j, (η i j * star (A i j)).re := by
  unfold Matrix.trace
  simp only [Matrix.diag_apply,Matrix.mul_apply,Complex.re_sum]
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  rw [← hA.apply j i]

theorem trace_square [DecidableEq R] (d : R → ℝ) (A : Matrix R R ℂ) (hA : A.IsHermitian) :
    (Matrix.trace (diagonalState d * (A*A))).re =
      ∑ i, ∑ j, (d i)^2 * Complex.normSq (A i j) := by
  unfold Matrix.trace
  simp only [Matrix.diag_apply,diagonalState,Matrix.diagonal_mul]
  simp only [Matrix.mul_apply,Finset.mul_sum,Complex.re_sum]
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  rw [← hA.apply j i]
  rw [Complex.star_def,Complex.mul_conj]
  simp [pow_two,Complex.mul_re]

theorem trace_variance_weight [DecidableEq R] (d : R → ℝ) (A : Matrix R R ℂ) (hA : A.IsHermitian) :
    (Matrix.trace (diagonalState d * (A*A))).re =
      ∑ i, ∑ j, (q d i j/2) * Complex.normSq (A i j) := by
  rw [trace_square d A hA]
  have hs : (∑ i:R, ∑ j:R, (d j)^2 * Complex.normSq (A i j)) =
      ∑ i:R, ∑ j:R, (d i)^2 * Complex.normSq (A i j) := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i hi
    apply Finset.sum_congr rfl
    intro j hj
    rw [← hA.apply i j,Complex.star_def,Complex.normSq_conj]
  simp only [q,add_div,add_mul,Finset.sum_add_distrib,div_mul_eq_mul_div,← Finset.sum_div]
  rw [hs]
  ring

theorem dual_trace_formula [DecidableEq R] (d : R → ℝ) (η A : Matrix R R ℂ)
    (hA : A.IsHermitian) :
    dualScore d η A = 2 * (Matrix.trace (η*A)).re -
      (Matrix.trace (diagonalState d * (A*A))).re := by
  rw [trace_pair η A hA, trace_variance_weight d A hA]
  unfold dualScore
  simp [Finset.sum_sub_distrib,Finset.mul_sum]


theorem sld_dual_trace [DecidableEq R] (d : R → ℝ) (hd : ∀ i, 0 < d i)
    (η : Matrix R R ℂ) (hη : η.IsHermitian) :
    (∃ A : Matrix R R ℂ, A.IsHermitian ∧
      2 * (Matrix.trace (η*A)).re -
        (Matrix.trace (diagonalState d * (A*A))).re = qfi d η) ∧
    ∀ A : Matrix R R ℂ, A.IsHermitian →
      2 * (Matrix.trace (η*A)).re -
        (Matrix.trace (diagonalState d * (A*A))).re ≤ qfi d η := by
  obtain ⟨⟨A,hA,hEq⟩,hLe⟩ := dual_exact d hd η hη
  refine ⟨⟨A,hA,?_⟩,?_⟩
  · rwa [← dual_trace_formula d η A hA]
  · intro A hA
    rw [← dual_trace_formula d η A hA]
    exact hLe A

theorem qfi_nonneg (d : R → ℝ) (hd : ∀ i, 0 < d i) (η : Matrix R R ℂ) :
    0 ≤ qfi d η := by
  unfold qfi
  apply mul_nonneg (by norm_num)
  exact Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
    div_nonneg (Complex.normSq_nonneg _) (q_pos d hd _ _).le

theorem qfi_eq_zero_iff (d : R → ℝ) (hd : ∀ i, 0 < d i) (η : Matrix R R ℂ) :
    qfi d η = 0 ↔ η = 0 := by
  constructor
  · intro h
    have he : ∑ i, ∑ j, Complex.normSq (η i j) / q d i j = 0 := by
      unfold qfi at h
      linarith
    ext i j
    have hnon : ∀ (i j : R), 0 ≤ Complex.normSq (η i j) / q d i j :=
      fun i j => div_nonneg (Complex.normSq_nonneg _) (q_pos d hd i j).le
    have h1 := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => hnon i j))).1 he i (Finset.mem_univ i)
    have h2 := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => hnon i j)).1 h1 j (Finset.mem_univ j)
    have h3 : Complex.normSq (η i j) = 0 := (div_eq_zero_iff.mp h2).resolve_right (ne_of_gt (q_pos d hd i j))
    exact Complex.normSq_eq_zero.mp h3
  · rintro rfl
    simp [qfi]


variable {Z : Type*} [Fintype Z]

def extendRows {A : Type*} (X : Matrix R A ℂ) : Matrix (R ⊕ Z) A ℂ :=
  fun i j => Sum.elim (fun i => X i j) (fun _ => 0) i

def extendBoth (η : Matrix R R ℂ) : Matrix (R ⊕ Z) (R ⊕ Z) ℂ :=
  fun i j => match i,j with
  | Sum.inl i, Sum.inl j => η i j
  | _,_ => 0

def extendD (d : R → ℝ) : R ⊕ Z → ℝ := Sum.elim d fun _ => 0

theorem extendRows_frob {A : Type*} [Fintype A] (X : Matrix R A ℂ) :
    frobSq (extendRows (Z := Z) X) = frobSq X := by
  simp [frobSq,extendRows,Fintype.sum_sum_type]

omit [Fintype R] [Fintype Z] in
theorem extendRows_mul {A B : Type*} [Fintype A] (X : Matrix R A ℂ) (H : Matrix A B ℂ) :
    extendRows (Z := Z) X * H = extendRows (X*H) := by
  ext i j
  cases i <;> simp [extendRows,Matrix.mul_apply]

omit [Fintype R] [Fintype Z] in
theorem extendRows_add_smul {A : Type*} (X Y : Matrix R A ℂ) (c : ℂ) :
    extendRows (Z := Z) (X+c • Y) = extendRows X+c • extendRows Y := by
  ext i j
  cases i <;> simp [extendRows]

omit [Fintype R] [Fintype Z] in
theorem extendRows_mul_conjTranspose {A : Type*} [Fintype A] (X Y : Matrix R A ℂ) :
    extendRows (Z := Z) X * (extendRows (Z := Z) Y)ᴴ = extendBoth (X*Yᴴ) := by
  ext i j
  cases i <;> cases j <;> simp [extendRows,extendBoth,Matrix.mul_apply,Matrix.conjTranspose_apply]

theorem extend_qfi (d : R → ℝ) (η : Matrix R R ℂ) :
    qfi (extendD (Z := Z) d) (extendBoth η) = qfi d η := by
  simp [qfi,q,extendD,extendBoth,Fintype.sum_sum_type]

theorem singular_schmidt_gauge_min [DecidableEq R] (d : R → ℝ) (hd : ∀ i, 0 < d i)
    (B : Matrix R R ℂ) (C : Matrix R E ℂ) :
    (∃ H : Matrix (R ⊕ E) (R ⊕ E) ℂ, H.IsHermitian ∧
      4 * frobSq (extendRows (Z := Z) (join B C) +
        Complex.I • (extendRows (Z := Z) (schmidt d) * H)) =
        qfi (extendD (Z := Z) d) (extendBoth (tangent d B))) ∧
    ∀ H : Matrix (R ⊕ E) (R ⊕ E) ℂ, H.IsHermitian →
      qfi (extendD (Z := Z) d) (extendBoth (tangent d B)) ≤
        4 * frobSq (extendRows (Z := Z) (join B C) +
          Complex.I • (extendRows (Z := Z) (schmidt d) * H)) := by
  simp_rw [extendRows_mul,← extendRows_add_smul,extendRows_frob,extend_qfi,schmidt_gauge_product]
  exact full_gauge_min d hd B C


def restrictBoth (A : Matrix (R ⊕ Z) (R ⊕ Z) ℂ) : Matrix R R ℂ :=
  fun i j => A (Sum.inl i) (Sum.inl j)

omit [Fintype R] [Fintype Z] in
theorem extendBoth_hermitian (A : Matrix R R ℂ) (hA : A.IsHermitian) :
    (extendBoth (Z := Z) A).IsHermitian := by
  apply Matrix.IsHermitian.ext
  intro i j
  cases i <;> cases j <;> simp [extendBoth,hA.apply]

theorem extendDual_eq (d : R → ℝ) (η A : Matrix R R ℂ) :
    dualScore (extendD (Z := Z) d) (extendBoth η) (extendBoth A) = dualScore d η A := by
  simp [dualScore,q,extendD,extendBoth,Fintype.sum_sum_type]

theorem extendDual_le (d : R → ℝ) (η : Matrix R R ℂ) (A : Matrix (R ⊕ Z) (R ⊕ Z) ℂ) :
    dualScore (extendD (Z := Z) d) (extendBoth η) A ≤ dualScore d η (restrictBoth A) := by
  simp [dualScore,q,extendD,extendBoth,restrictBoth,Fintype.sum_sum_type,
    Finset.sum_add_distrib]
  have h1 : (∑ i:R, ∑ j:Z, d i^2 / 2 * Complex.normSq (A (Sum.inl i) (Sum.inr j))) ≥ 0 :=
    Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
      mul_nonneg (by positivity) (Complex.normSq_nonneg _)
  have h2 : (∑ i:Z, ∑ j:R, d j^2 / 2 * Complex.normSq (A (Sum.inr i) (Sum.inl j))) ≥ 0 :=
    Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
      mul_nonneg (by positivity) (Complex.normSq_nonneg _)
  linarith

theorem singular_dual_exact [DecidableEq R] [DecidableEq Z] (d : R → ℝ) (hd : ∀ i, 0 < d i)
    (η : Matrix R R ℂ) (hη : η.IsHermitian) :
    (∃ A : Matrix (R ⊕ Z) (R ⊕ Z) ℂ, A.IsHermitian ∧
      2 * (Matrix.trace (extendBoth η*A)).re -
        (Matrix.trace (diagonalState (extendD d) * (A*A))).re = qfi d η) ∧
    ∀ A : Matrix (R ⊕ Z) (R ⊕ Z) ℂ, A.IsHermitian →
      2 * (Matrix.trace (extendBoth η*A)).re -
        (Matrix.trace (diagonalState (extendD d) * (A*A))).re ≤ qfi d η := by
  obtain ⟨⟨A,hA,hE⟩,hLe⟩ := dual_exact d hd η hη
  refine ⟨⟨extendBoth A,extendBoth_hermitian A hA,?_⟩,?_⟩
  · rw [← dual_trace_formula _ _ _ (extendBoth_hermitian A hA),extendDual_eq,hE]
  · intro A hA
    rw [← dual_trace_formula _ _ _ hA]
    exact (extendDual_le d η A).trans (hLe _)


omit [Fintype R] [Fintype Z] in
theorem extendBoth_add (X Y : Matrix R R ℂ) :
    extendBoth (Z := Z) (X+Y) = extendBoth X + extendBoth Y := by
  ext i j
  cases i <;> cases j <;> simp [extendBoth]

omit [Fintype Z] in
theorem singular_schmidt_derivative [DecidableEq R] (d : R → ℝ)
    (B : Matrix R R ℂ) (C : Matrix R E ℂ) :
    extendRows (Z := Z) (join B C) * (extendRows (Z := Z) (schmidt d))ᴴ +
      extendRows (Z := Z) (schmidt d) * (extendRows (Z := Z) (join B C))ᴴ =
        extendBoth (tangent d B) := by
  rw [extendRows_mul_conjTranspose,extendRows_mul_conjTranspose,← extendBoth_add,schmidt_derivative]

theorem singular_variational_both [DecidableEq R] [DecidableEq Z] (d : R → ℝ)
    (hd : ∀ i, 0 < d i) (B : Matrix R R ℂ) (C : Matrix R E ℂ) :
    let Ψ := extendRows (Z := Z) (schmidt d)
    let Ξ := extendRows (Z := Z) (join B C)
    let η := Ξ * Ψᴴ + Ψ * Ξᴴ
    let ρ := diagonalState (extendD (Z := Z) d)
    let F := qfi (extendD (Z := Z) d) η
    ((∃ H : Matrix (R ⊕ E) (R ⊕ E) ℂ, H.IsHermitian ∧
      4 * frobSq (Ξ + Complex.I • (Ψ*H)) = F) ∧
      ∀ H : Matrix (R ⊕ E) (R ⊕ E) ℂ, H.IsHermitian → F ≤
        4 * frobSq (Ξ + Complex.I • (Ψ*H))) ∧
    ((∃ A : Matrix (R ⊕ Z) (R ⊕ Z) ℂ, A.IsHermitian ∧
      2 * (Matrix.trace (η*A)).re - (Matrix.trace (ρ*(A*A))).re = F) ∧
      ∀ A : Matrix (R ⊕ Z) (R ⊕ Z) ℂ, A.IsHermitian →
        2 * (Matrix.trace (η*A)).re - (Matrix.trace (ρ*(A*A))).re ≤ F) := by
  dsimp only
  rw [singular_schmidt_derivative]
  constructor
  · exact singular_schmidt_gauge_min d hd B C
  · rw [extend_qfi]
    exact singular_dual_exact d hd _ (tangent_hermitian d B)


omit [Fintype Z] in
theorem singular_schmidt_state [DecidableEq R] [DecidableEq Z] (d : R → ℝ) :
    (extendRows (Z := Z) (schmidt d : Matrix R (R ⊕ E) ℂ)) *
      (extendRows (Z := Z) (schmidt d : Matrix R (R ⊕ E) ℂ))ᴴ =
        diagonalState (extendD (Z := Z) d) := by
  rw [extendRows_mul_conjTranspose,schmidt_state]
  ext i j
  cases i <;> cases j <;> simp [diagonalState,extendBoth,extendD,Matrix.diagonal_apply]

end GroundQFI

#print axioms GroundQFI.q_pos
#print axioms GroundQFI.pair_energy
#print axioms GroundQFI.tangent_hermitian
#print axioms GroundQFI.frob_energy
#print axioms GroundQFI.tangent_lower
#print axioms GroundQFI.q_symm
#print axioms GroundQFI.best_tangent_residual
#print axioms GroundQFI.best_attains
#print axioms GroundQFI.min_tangent_qfi
#print axioms GroundQFI.tangent_add
#print axioms GroundQFI.tangent_sub
#print axioms GroundQFI.gauge_zero
#print axioms GroundQFI.recover_gauge
#print axioms GroundQFI.recoverGauge_hermitian
#print axioms GroundQFI.tangent_kernel
#print axioms GroundQFI.optimal_square_gauge
#print axioms GroundQFI.frob_split
#print axioms GroundQFI.schmidt_gauge_product
#print axioms GroundQFI.fullHermitian_isHermitian
#print axioms GroundQFI.cancelRight_eq
#print axioms GroundQFI.full_gauge_min
#print axioms GroundQFI.schmidt_derivative
#print axioms GroundQFI.schmidt_gauge_min
#print axioms GroundQFI.sld_hermitian
#print axioms GroundQFI.dual_pair
#print axioms GroundQFI.dual_complete_square
#print axioms GroundQFI.dual_exact
#print axioms GroundQFI.schmidt_state
#print axioms GroundQFI.sld_equation
#print axioms GroundQFI.trace_pair
#print axioms GroundQFI.trace_square
#print axioms GroundQFI.trace_variance_weight
#print axioms GroundQFI.dual_trace_formula
#print axioms GroundQFI.sld_dual_trace
#print axioms GroundQFI.qfi_nonneg
#print axioms GroundQFI.qfi_eq_zero_iff
#print axioms GroundQFI.extendRows_frob
#print axioms GroundQFI.extendRows_mul
#print axioms GroundQFI.extendRows_add_smul
#print axioms GroundQFI.extendRows_mul_conjTranspose
#print axioms GroundQFI.extend_qfi
#print axioms GroundQFI.singular_schmidt_gauge_min
#print axioms GroundQFI.extendBoth_hermitian
#print axioms GroundQFI.extendDual_eq
#print axioms GroundQFI.extendDual_le
#print axioms GroundQFI.singular_dual_exact
#print axioms GroundQFI.extendBoth_add
#print axioms GroundQFI.singular_schmidt_derivative
#print axioms GroundQFI.singular_variational_both
#print axioms GroundQFI.singular_schmidt_state
