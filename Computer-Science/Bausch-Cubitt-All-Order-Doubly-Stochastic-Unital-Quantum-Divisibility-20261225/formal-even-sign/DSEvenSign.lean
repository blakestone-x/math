module
public import Mathlib.Data.Real.Basic
public import Mathlib.Data.Finset.Max
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring

@[expose] public section
namespace DSEven
open scoped BigOperators
open Finset

variable {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]

/-- Actual entrywise flag-block conditions of the even-root argument imply
    the domination needed by the row estimate. -/
theorem block_domination (e d b : ℝ)
    (h11 : 0 ≤ (e+d)/3+b/6) (h12 : 0 ≤ (e-d)/3+b/6)
    (h13 : 0 ≤ (e-b)/3) :
    |d| ≤ (3/2 : ℝ)*e := by
  rw [abs_le]
  constructor <;> linarith

theorem exposed_nonnegative (e d b : ℝ) (s : ℝ)
    (hs : s = 1 ∨ s = -1) (hd : d = s*e)
    (h11 : 0 ≤ (e+d)/3+b/6) (h12 : 0 ≤ (e-d)/3+b/6) :
    0 ≤ b := by
  rcases hs with h|h
  · rw [h] at hd
    linarith
  · rw [h] at hd
    linarith

/-- The exact source constant: concentrated stochastic row and dominated signed
    row with signed sum ±1 imply an l1 distance at most 291/500. -/
theorem row_gap (e d : ι → ℝ) (s : ℝ)
    (hs : s = 1 ∨ s = -1)
    (he : ∀ j, 0 ≤ e j)
    (hesum : ∑ j, e j = 1)
    (hdsum : ∑ j, d j = s)
    (hsq : (2209/2500 : ℝ) ≤ ∑ j, e j ^ 2)
    (hdom : ∀ j, |d j| ≤ (3/2 : ℝ) * e j) :
    (∑ j, |d j - s*e j|) ≤ (291/500 : ℝ) := by
  classical
  obtain ⟨p, hp, hmax⟩ := Finset.exists_max_image (Finset.univ : Finset ι) e Finset.univ_nonempty
  have hsqmax : (∑ j, e j ^ 2) ≤ e p := by
    calc
      (∑ j, e j ^ 2) ≤ ∑ j, e p * e j := by
        apply Finset.sum_le_sum
        intro j hj
        have h := mul_le_mul_of_nonneg_right (hmax j hj) (he j)
        simpa [pow_two] using h
      _ = e p := by rw [← Finset.mul_sum, hesum, mul_one]
  have hpbound : (2209/2500 : ℝ) ≤ e p := le_trans hsq hsqmax
  let R : Finset ι := Finset.univ.erase p
  have he_split : (∑ j ∈ R, e j) + e p = 1 := by
    dsimp [R]
    rw [Finset.sum_erase_add _ _ hp, hesum]
  have hd_split : (∑ j ∈ R, d j) + d p = s := by
    dsimp [R]
    rw [Finset.sum_erase_add _ _ hp, hdsum]
  have htail_nonneg : 0 ≤ ∑ j ∈ R, e j := Finset.sum_nonneg (fun j _ => he j)
  have htail : (∑ j ∈ R, e j) ≤ (291/2500 : ℝ) := by linarith
  have hp_upper : e p ≤ 1 := by linarith
  have htail_d : (∑ j ∈ R, |d j|) ≤ (3/2 : ℝ)*(∑ j ∈ R, e j) := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun j _ => hdom j)
  have hsabs : |s| = 1 := by
    rcases hs with h|h <;> rw [h] <;> norm_num
  have hd_peak : |d p - s| ≤ ∑ j ∈ R, |d j| := by
    have h : d p - s = -(∑ j ∈ R, d j) := by linarith
    rw [h, abs_neg]
    exact Finset.abs_sum_le_sum_abs _ _
  have he_peak : |d p - s * e p| ≤ (∑ j ∈ R, |d j|) + (1-e p) := by
    calc
      |d p-s*e p| = |(d p-s)+s*(1-e p)| := by ring_nf
      _ ≤ |d p-s| + |s*(1-e p)| := abs_add_le _ _
      _ ≤ (∑ j ∈ R, |d j|) + (1-e p) := by
        rw [abs_mul, hsabs, one_mul, abs_of_nonneg (sub_nonneg.mpr hp_upper)]
        linarith
  have htail_gap : (∑ j ∈ R, |d j-s*e j|) ≤
      (∑ j ∈ R, |d j|) + (∑ j ∈ R, e j) := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro j hj
    calc
      |d j-s*e j| = |d j+(-(s*e j))| := by rw [sub_eq_add_neg]
      _ ≤ |d j| + |-(s*e j)| := abs_add_le _ _
      _ = |d j| + e j := by rw [abs_neg, abs_mul, hsabs, one_mul, abs_of_nonneg (he j)]
  calc
    (∑ j, |d j-s*e j|) = (∑ j ∈ R, |d j-s*e j|) + |d p-s*e p| := by
      dsimp [R]
      rw [Finset.sum_erase_add _ _ hp]
    _ ≤ (∑ j ∈ R, |d j|) + (∑ j ∈ R, e j) +
          ((∑ j ∈ R, |d j|) + (1-e p)) := add_le_add htail_gap he_peak
    _ ≤ (291/500 : ℝ) := by linarith

/-- The induced row-l1 bound controls each actual real eigenvalue, proved by
    a maximum-coordinate eigenvector argument rather than a norm abstraction. -/
theorem real_eigenvalue_bound (A : ι → ι → ℝ) (v : ι → ℝ)
    (lam L : ℝ) (hv : ∃ i, v i ≠ 0)
    (hrow : ∀ i, (∑ j, |A i j|) ≤ L)
    (heig : ∀ i, ∑ j, A i j * v j = lam * v i) :
    |lam| ≤ L := by
  classical
  obtain ⟨p, hp, hmax⟩ :=
    Finset.exists_max_image (Finset.univ : Finset ι) (fun i => |v i|) Finset.univ_nonempty
  obtain ⟨q,hq⟩ := hv
  have hpos : 0 < |v p| := lt_of_lt_of_le (abs_pos.mpr hq) (hmax q (Finset.mem_univ q))
  have habs : |lam| * |v p| ≤ L * |v p| := by
    calc
      |lam| * |v p| = |lam * v p| := (abs_mul _ _).symm
      _ = |∑ j, A p j * v j| := by rw [heig p]
      _ ≤ ∑ j, |A p j * v j| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ j, |A p j| * |v p| := by
        apply Finset.sum_le_sum
        intro j hj
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (hmax j hj) (abs_nonneg _)
      _ = (∑ j, |A p j|) * |v p| := by rw [Finset.sum_mul]
      _ ≤ L * |v p| := mul_le_mul_of_nonneg_right (hrow p) (abs_nonneg _)
  by_contra! hh
  have hlt := mul_lt_mul_of_pos_right hh hpos
  linarith

/-- Matrix form of the sign-rigidity argument given the source spectral
    alternative: every nonzero difference exposes a genuine large real
    eigenvalue. The separate shared signed eigenbasis theorem below supplies
    that alternative. -/
theorem matrix_sign_rigidity
    (E D : ι → ι → ℝ) (s : ℝ)
    (hs : s = 1 ∨ s = -1)
    (he : ∀ i j, 0 ≤ E i j)
    (hesum : ∀ i, ∑ j, E i j = 1)
    (hdsum : ∀ i, ∑ j, D i j = s)
    (hsq : ∀ i, (2209/2500 : ℝ) ≤ ∑ j, E i j ^ 2)
    (hdom : ∀ i j, |D i j| ≤ (3/2 : ℝ) * E i j)
    (hlarge : (∃ i j, D i j ≠ s*E i j) →
      ∃ (lam : ℝ) (v : ι → ℝ), (93/50 : ℝ) ≤ |lam| ∧
        (∃ i, v i ≠ 0) ∧
        ∀ i, ∑ j, (D i j - s*E i j)*v j = lam*v i) :
    ∀ i j, D i j = s*E i j := by
  intro i j
  by_contra hn
  obtain ⟨lam,v,hlam,hv,heig⟩ := hlarge ⟨i,j,hn⟩
  have hr := real_eigenvalue_bound (fun i j => D i j-s*E i j) v lam (291/500) hv
    (fun i => row_gap (E i) (D i) s hs (he i) (hesum i) (hdsum i) (hsq i) (hdom i)) heig
  norm_num at hlam hr
  linarith
/-- Rows of an orthogonal square coordinate matrix separate linear
    functionals. This is the basis-completeness step stated entrywise. -/
theorem orthogonal_rows_complete (V : ι → ι → ℝ)
    (horth : ∀ i j, ∑ k, V i k * V j k = if i=j then 1 else 0)
    (a : ι → ℝ) (hz : ∀ k, ∑ j, a j * V j k = 0) :
    ∀ i, a i = 0 := by
  classical
  intro i
  calc
    a i = ∑ j, a j * (if j=i then 1 else 0 : ℝ) := by simp
    _ = ∑ j, a j * (∑ k, V j k*V i k) := by
      apply Finset.sum_congr rfl
      intro j hj
      rw [horth j i]
    _ = ∑ j, ∑ k, (a j*V j k)*V i k := by
      apply Finset.sum_congr rfl
      intro j hj
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro k hk
      ring
    _ = ∑ k, ∑ j, (a j*V j k)*V i k := Finset.sum_comm
    _ = ∑ k, (∑ j, a j*V j k)*V i k := by
      apply Finset.sum_congr rfl
      intro k hk
      rw [Finset.sum_mul]
    _ = 0 := by simp [hz]

theorem signed_difference_abs (s a b : ℝ)
    (hs : s=1 ∨ s = -1) (ha : a=1 ∨ a = -1) (hb : b=1 ∨ b = -1)
    (hn : b-s*a ≠ 0) : |b-s*a|=2 := by
  rcases hs with h|h <;> rcases ha with h'|h' <;> rcases hb with h''|h'' <;>
    simp_all <;> norm_num at *

/-- Shared complete signed eigenbasis gives the source's spectral alternative
    whenever D-sE is nonzero. -/
theorem spectral_alternative_of_signed_basis
    (E D V : ι → ι → ℝ) (s : ℝ) (lam es ds : ι → ℝ)
    (hs : s=1 ∨ s = -1)
    (hes : ∀ k, es k=1 ∨ es k = -1)
    (hds : ∀ k, ds k=1 ∨ ds k = -1)
    (hlam : ∀ k, (93/100 : ℝ) ≤ lam k)
    (horth : ∀ i j, ∑ k, V i k * V j k = if i=j then 1 else 0)
    (hEeig : ∀ i k, ∑ j, E i j * V j k = (es k*lam k)*V i k)
    (hDeig : ∀ i k, ∑ j, D i j * V j k = (ds k*lam k)*V i k)
    (hn : ∃ i j, D i j ≠ s*E i j) :
    ∃ (l : ℝ) (v : ι → ℝ), (93/50 : ℝ) ≤ |l| ∧
      (∃ i, v i ≠ 0) ∧
      ∀ i, ∑ j, (D i j-s*E i j)*v j=l*v i := by
  classical
  have hcalc : ∀ i k, ∑ j, (D i j-s*E i j)*V j k =
      ((ds k-s*es k)*lam k)*V i k := by
    intro i k
    calc
      (∑ j, (D i j-s*E i j)*V j k) =
          ∑ j, (D i j*V j k-s*(E i j*V j k)) := by
        apply Finset.sum_congr rfl
        intro j hj
        ring
      _ = (∑ j,D i j*V j k)-s*(∑ j,E i j*V j k) := by
        rw [Finset.sum_sub_distrib, Finset.mul_sum]
      _ = ((ds k-s*es k)*lam k)*V i k := by
        rw [hDeig i k,hEeig i k]
        ring
  have hsome : ∃ i k, (∑ j,(D i j-s*E i j)*V j k) ≠ 0 := by
    by_contra! h
    obtain ⟨i,j,hij⟩ := hn
    have hz := orthogonal_rows_complete V horth (fun j => D i j-s*E i j) (h i) j
    exact hij (sub_eq_zero.mp hz)
  obtain ⟨i,k,hik⟩ := hsome
  have hdiff : ds k-s*es k ≠ 0 := by
    intro h
    apply hik
    rw [hcalc i k, h]
    ring
  have hv : V i k ≠ 0 := by
    intro h
    apply hik
    rw [hcalc i k,h]
    ring
  refine ⟨(ds k-s*es k)*lam k, (fun j => V j k), ?_, ⟨i,hv⟩, fun j => hcalc j k⟩
  rw [abs_mul, signed_difference_abs s (es k) (ds k) hs (hes k) (hds k) hdiff,
    abs_of_nonneg (by linarith [hlam k])]
  linarith [hlam k]

/-- Symmetry, equal square diagonals and the source diagonal lower bound
    entail the row-square concentration used by the proof. -/
theorem row_square_lower (E F : ι → ι → ℝ)
    (hEsym : ∀ i j,E i j=E j i) (hFsym : ∀ i j,F i j=F j i)
    (hdiag : ∀ i,(47/50 : ℝ) ≤ F i i)
    (h2 : ∀ i, ∑ j,E i j*E j i=∑ j,F i j*F j i) :
    ∀ i,(2209/2500 : ℝ) ≤ ∑ j,E i j ^ 2 := by
  intro i
  have hE : (∑ j,E i j^2) = ∑ j,E i j*E j i := by
    apply Finset.sum_congr rfl
    intro j hj
    rw [← hEsym i j,pow_two]
  have hF : (∑ j,F i j^2) = ∑ j,F i j*F j i := by
    apply Finset.sum_congr rfl
    intro j hj
    rw [← hFsym i j,pow_two]
  have hsingle : F i i^2 ≤ ∑ j,F i j^2 :=
    Finset.single_le_sum (fun j _ => sq_nonneg (F i j)) (Finset.mem_univ i)
  have hsq : (2209/2500 : ℝ) ≤ F i i^2 := by nlinarith [hdiag i]
  rw [hE,h2 i,← hF]
  exact le_trans hsq hsingle

/-- Exact matrix/vector rigidity and nonnegative exposed block, with the
    three source flag inequalities, symmetric-square data, and complete
    signed eigenbasis explicitly quantified. C is the source's c*B. -/
theorem even_sign_flag_rigidity
    (E D F C V : ι → ι → ℝ) (s : ℝ) (lam es ds : ι → ℝ)
    (hs : s=1 ∨ s = -1)
    (hes : ∀ k, es k=1 ∨ es k = -1)
    (hds : ∀ k, ds k=1 ∨ ds k = -1)
    (hlam : ∀ k,(93/100 : ℝ) ≤ lam k)
    (horth : ∀ i j, ∑ k, V i k*V j k=if i=j then 1 else 0)
    (hEeig : ∀ i k, ∑ j, E i j*V j k=(es k*lam k)*V i k)
    (hDeig : ∀ i k, ∑ j, D i j*V j k=(ds k*lam k)*V i k)
    (hEsym : ∀ i j,E i j=E j i) (hFsym : ∀ i j,F i j=F j i)
    (hdiag : ∀ i,(47/50 : ℝ) ≤ F i i)
    (h2 : ∀ i,∑ j,E i j*E j i=∑ j,F i j*F j i)
    (he : ∀ i j,0 ≤ E i j)
    (hesum : ∀ i,∑ j,E i j=1)
    (hdsum : ∀ i,∑ j,D i j=s)
    (h11 : ∀ i j,0 ≤ (E i j+D i j)/3+C i j/6)
    (h12 : ∀ i j,0 ≤ (E i j-D i j)/3+C i j/6)
    (h13 : ∀ i j,0 ≤ (E i j-C i j)/3) :
    (∀ i j,D i j=s*E i j) ∧ (∀ i j,0 ≤ C i j) := by
  have hrig := matrix_sign_rigidity E D s hs he hesum hdsum
    (row_square_lower E F hEsym hFsym hdiag h2)
    (fun i j => block_domination (E i j) (D i j) (C i j) (h11 i j) (h12 i j) (h13 i j))
    (spectral_alternative_of_signed_basis E D V s lam es ds hs hes hds hlam horth hEeig hDeig)
  exact ⟨hrig, fun i j => exposed_nonnegative (E i j) (D i j) (C i j) s hs (hrig i j) (h11 i j) (h12 i j)⟩

/-- Three-flag coefficient functions of the source identity
    W⊗E +(2/3)V⊗D + U⊗C. -/
def flagU (a : Fin 3) : ℝ := if a.val=2 then -2 else 1
def flagV (a : Fin 3) : ℝ := if a.val=0 then 1 else if a.val=1 then -1 else 0

noncomputable def flagBlock (E D C : ι → ι → ℝ) (a b : Fin 3) (i j : ι) : ℝ :=
    E i j/3 + flagV a*flagV b*D i j/3 + flagU a*flagU b*C i j/6

theorem flag_average (E D C : ι → ι → ℝ) (i j : ι) :
    (∑ a : Fin 3, ∑ b : Fin 3, flagBlock E D C a b i j) = 3*E i j := by
  have v0 : flagV (0 : Fin 3) = 1 := by rfl
  have v1 : flagV (1 : Fin 3) = -1 := by rfl
  have v2 : flagV (2 : Fin 3) = 0 := by rfl
  have u0 : flagU (0 : Fin 3) = 1 := by rfl
  have u1 : flagU (1 : Fin 3) = 1 := by rfl
  have u2 : flagU (2 : Fin 3) = -2 := by rfl
  simp only [Fin.sum_univ_three,flagBlock,v0,v1,v2,u0,u1,u2]
  ring

theorem flag_stochastic_average
    (E D C : ι → ι → ℝ)
    (hT : ∀ a b i j,0 ≤ flagBlock E D C a b i j)
    (hrows : ∀ a i, (∑ b : Fin 3, ∑ j,flagBlock E D C a b i j)=1) :
    (∀ i j,0 ≤ E i j) ∧ (∀ i,∑ j,E i j=1) := by
  constructor
  · intro i j
    have h : 0 ≤ ∑ a : Fin 3, ∑ b : Fin 3, flagBlock E D C a b i j :=
      Finset.sum_nonneg (fun a _=>Finset.sum_nonneg (fun b _=>hT a b i j))
    rw [flag_average] at h
    linarith
  · intro i
    have h : (∑ j,∑ a : Fin 3,∑ b : Fin 3,flagBlock E D C a b i j)=3 := by
      rw [Finset.sum_comm]
      calc
        (∑ a : Fin 3,∑ j,∑ b : Fin 3,flagBlock E D C a b i j) =
            ∑ a : Fin 3,∑ b : Fin 3,∑ j,flagBlock E D C a b i j := by
          apply Finset.sum_congr rfl
          intro a ha
          exact Finset.sum_comm
        _ = ∑ _a : Fin 3,(1:ℝ) := Finset.sum_congr rfl (fun a _=>hrows a i)
        _ = 3 := by norm_num
    simp_rw [flag_average] at h
    rw [← Finset.mul_sum] at h
    linarith

/-- The sign on the constant eigenline gives the signed row sum of D. -/
theorem constant_eigenline_rowsum (D V : ι → ι → ℝ) (s : ℝ)
    (lam ds : ι → ℝ) (k0 : ι) (v0 : ℝ)
    (hv0 : v0 ≠ 0) (hconst : ∀ i,V i k0=v0)
    (hlam0 : lam k0=1) (hs0 : ds k0=s)
    (hDeig : ∀ i k, ∑ j,D i j*V j k=(ds k*lam k)*V i k) :
    ∀ i,∑ j,D i j=s := by
  intro i
  have h:=hDeig i k0
  simp_rw [hconst,hlam0,hs0,mul_one] at h
  rw [← Finset.sum_mul] at h
  exact mul_right_cancel₀ hv0 h

/-- Near-stochastic-block even sign lemma with its *actual* three flags,
    constant eigenline, and signed spectral data. Nonnegativity of whole
    flag matrix and its row sums imply the needed E-row conditions by averaging. -/
theorem actual_even_sign_flag_rigidity
    (E D F C V : ι → ι → ℝ) (s : ℝ) (lam es ds : ι → ℝ)
    (hs : s=1 ∨ s = -1)
    (hes : ∀ k,es k=1 ∨ es k = -1)
    (hds : ∀ k,ds k=1 ∨ ds k = -1)
    (hlam : ∀ k,(93/100 : ℝ) ≤ lam k)
    (horth : ∀ i j,∑ k,V i k*V j k=if i=j then 1 else 0)
    (hEeig : ∀ i k,∑ j,E i j*V j k=(es k*lam k)*V i k)
    (hDeig : ∀ i k,∑ j,D i j*V j k=(ds k*lam k)*V i k)
    (hEsym : ∀ i j,E i j=E j i) (hFsym : ∀ i j,F i j=F j i)
    (hdiag : ∀ i,(47/50 : ℝ) ≤ F i i)
    (h2 : ∀ i,∑ j,E i j*E j i=∑ j,F i j*F j i)
    (k0 : ι) (v0 : ℝ) (hv0 : v0 ≠ 0)
    (hconst : ∀ i,V i k0=v0)
    (hlam0 : lam k0=1) (hs0 : ds k0=s)
    (hT : ∀ a b i j,0 ≤ flagBlock E D C a b i j)
    (hrows : ∀ a i,(∑ b : Fin 3,∑ j,flagBlock E D C a b i j)=1) :
    (∀ i j,D i j=s*E i j) ∧ (∀ i j,0 ≤ C i j) := by
  obtain ⟨he,hesum⟩:=flag_stochastic_average E D C hT hrows
  have hdsum:=constant_eigenline_rowsum D V s lam ds k0 v0 hv0 hconst hlam0 hs0 hDeig
  apply even_sign_flag_rigidity E D F C V s lam es ds hs hes hds hlam horth
    hEeig hDeig hEsym hFsym hdiag h2 he hesum hdsum
  · intro i j
    have h:=hT 0 0 i j
    norm_num [flagBlock,flagU,flagV] at h
    linarith
  · intro i j
    have h:=hT 0 1 i j
    norm_num [flagBlock,flagU,flagV] at h
    linarith
  · intro i j
    have h:=hT 0 2 i j
    norm_num [flagBlock,flagU,flagV] at h
    linarith

/-- Direct finite-sum computation of an eigenvector under a squared matrix. -/
theorem square_eigenvector (A : ι → ι → ℝ) (v : ι → ℝ) (l : ℝ)
    (h : ∀ i,∑ j,A i j*v j=l*v i) (i : ι) :
    (∑ k,(∑ j,A i j*A j k)*v k) = l*l*v i := by
  calc
    (∑ k,(∑ j,A i j*A j k)*v k) =
        ∑ k,∑ j,A i j*A j k*v k := by
      apply Finset.sum_congr rfl
      intro k hk
      rw [Finset.sum_mul]
    _ = ∑ j,∑ k,A i j*A j k*v k := Finset.sum_comm
    _ = ∑ j,A i j*(∑ k,A j k*v k) := by
      apply Finset.sum_congr rfl
      intro j hj
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro k hk
      ring
    _ = ∑ j,A i j*(l*v j) := by
      apply Finset.sum_congr rfl
      intro j hj
      rw [h j]
    _ = l*(∑ j,A i j*v j) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j hj
      ring
    _ = l*l*v i := by rw [h i]; ring

/-- Squared matrices agree when corresponding eigenvalues differ only by
    signs in a complete common orthogonal basis. -/
theorem square_equal_of_signed_basis
    (E F V : ι → ι → ℝ) (lam es : ι → ℝ)
    (hes : ∀ k,es k=1 ∨ es k = -1)
    (horth : ∀ i j,∑ k,V i k*V j k=if i=j then 1 else 0)
    (hEeig : ∀ i k,∑ j,E i j*V j k=(es k*lam k)*V i k)
    (hFeig : ∀ i k,∑ j,F i j*V j k=lam k*V i k) :
    ∀ i j,∑ k,E i k*E k j=∑ k,F i k*F k j := by
  intro i
  have hz : ∀ l, (∑ j,((∑ k,E i k*E k j)-(∑ k,F i k*F k j))*V j l)=0 := by
    intro l
    calc
      (∑ j,((∑ k,E i k*E k j)-(∑ k,F i k*F k j))*V j l) =
          (∑ j,(∑ k,E i k*E k j)*V j l)-(∑ j,(∑ k,F i k*F k j)*V j l) := by
        rw [← Finset.sum_sub_distrib]
        apply Finset.sum_congr rfl
        intro j hj
        ring
      _ = 0 := by
        rw [square_eigenvector E (fun j=>V j l) (es l*lam l) (fun j=>hEeig j l) i,
          square_eigenvector F (fun j=>V j l) (lam l) (fun j=>hFeig j l) i]
        rcases hes l with hl|hl <;> rw [hl] <;> ring
  intro j
  exact sub_eq_zero.mp (orthogonal_rows_complete V horth
    (fun j=>(∑ k,E i k*E k j)-(∑ k,F i k*F k j)) hz j)

/-- Source's even sign rigidity assuming the genuine shared signed spectral
    data of Lemma 1, not an added spectral alternative or square-concentration
    premise. This is the actual discrete matrix argument of Lemma 2, not
    the full root-existence reduction. -/
theorem even_sign_rigidity_from_spectators
    (E D F B V : ι → ι → ℝ) (c s : ℝ) (lam es ds : ι → ℝ)
    (hc : 0 < c) (hs : s=1 ∨ s = -1)
    (hes : ∀ k,es k=1 ∨ es k = -1)
    (hds : ∀ k,ds k=1 ∨ ds k = -1)
    (hlam : ∀ k,(93/100 : ℝ) ≤ lam k)
    (horth : ∀ i j,∑ k,V i k*V j k=if i=j then 1 else 0)
    (hEeig : ∀ i k,∑ j,E i j*V j k=(es k*lam k)*V i k)
    (hDeig : ∀ i k,∑ j,D i j*V j k=(ds k*lam k)*V i k)
    (hFeig : ∀ i k,∑ j,F i j*V j k=lam k*V i k)
    (hEsym : ∀ i j,E i j=E j i) (hFsym : ∀ i j,F i j=F j i)
    (hdiag : ∀ i,(47/50 : ℝ) ≤ F i i)
    (k0 : ι) (v0 : ℝ) (hv0 : v0 ≠ 0)
    (hconst : ∀ i,V i k0=v0)
    (hlam0 : lam k0=1) (hs0 : ds k0=s)
    (hT : ∀ a b i j,0 ≤ flagBlock E D (fun i j=>c*B i j) a b i j)
    (hrows : ∀ a i,(∑ b : Fin 3,∑ j,flagBlock E D (fun i j=>c*B i j) a b i j)=1) :
    (∀ i j,D i j=s*E i j) ∧ (∀ i j,0 ≤ B i j) := by
  have h2:=square_equal_of_signed_basis E F V lam es hes horth hEeig hFeig
  obtain ⟨hr,hB⟩:=actual_even_sign_flag_rigidity E D F (fun i j=>c*B i j) V s lam es ds
    hs hes hds hlam horth hEeig hDeig hEsym hFsym hdiag (fun i=>h2 i i)
    k0 v0 hv0 hconst hlam0 hs0 hT hrows
  exact ⟨hr,fun i j=>nonneg_of_mul_nonneg_left (by simpa only [mul_comm c] using hB i j) hc⟩

#print axioms block_domination
#print axioms exposed_nonnegative
#print axioms row_gap
#print axioms real_eigenvalue_bound
#print axioms matrix_sign_rigidity
#print axioms orthogonal_rows_complete
#print axioms signed_difference_abs
#print axioms spectral_alternative_of_signed_basis
#print axioms row_square_lower
#print axioms even_sign_flag_rigidity
#print axioms flag_average
#print axioms flag_stochastic_average
#print axioms constant_eigenline_rowsum
#print axioms actual_even_sign_flag_rigidity
#print axioms square_eigenvector
#print axioms square_equal_of_signed_basis
#print axioms even_sign_rigidity_from_spectators
end DSEven
