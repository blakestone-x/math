import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic.Ring
open scoped BigOperators
open Polynomial
namespace GindikinRemainder
noncomputable section
variable {K : Type*} [Field K]
def alphabetPoly (a : ℕ→K) (m : ℕ) : K[X] := ∏ i ∈ Finset.range m, (X-C (a i))
theorem alphabet_monic (a : ℕ→K) (m : ℕ) : (alphabetPoly a m).Monic := by
  exact monic_prod_of_monic _ _ (fun _ _=>monic_X_sub_C _)
theorem alphabet_degree (a : ℕ→K) (m : ℕ) : (alphabetPoly a m).natDegree=m := by
  unfold alphabetPoly
  rw [natDegree_prod_of_monic _ _ (fun _ _=>monic_X_sub_C _)]
  simp
theorem alphabet_root (a : ℕ→K) (m i : ℕ) (hi : i<m) : (alphabetPoly a m).eval (a i)=0 := by
  unfold alphabetPoly
  rw [eval_prod]
  exact Finset.prod_eq_zero (Finset.mem_range.mpr hi) (by simp)

theorem padded_power (a : ℕ→K) (m k : ℕ) :
    alphabetPoly (fun i=>if i<m then a i else 0) (m+k)=alphabetPoly a m*X^k := by
  induction k with
  | zero =>
    simp only [Nat.add_zero,pow_zero,mul_one,alphabetPoly]
    apply Finset.prod_congr rfl
    intro i hi
    rw [if_pos (Finset.mem_range.mp hi)]
  | succ k ih =>
    unfold alphabetPoly at *
    rw [Nat.add_succ,Finset.prod_range_succ,ih]
    have hh : ¬m+k<m := by omega
    simp only [if_neg hh,C_0,sub_zero,pow_succ,mul_assoc]

theorem reflect_pad (f : K[X]) (n k : ℕ) (h : f.natDegree≤n) :
    f.reflect (n+k)=f.reflect n*X^k := by
  have he := reflect_mul f (1:K[X]) h (show (1:K[X]).natDegree≤k by simp)
  have hone : (1:K[X]).reflect k=X^k := by
    simpa only [pow_zero,revAt_zero] using (reflect_monomial k 0 (R:=K))
  rw [mul_one,hone] at he
  exact he

theorem reflect_degree_le (f : K[X]) (n : ℕ) (hf : f.natDegree≤n) :
    (f.reflect n).natDegree≤n := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro i hi
  rw [coeff_reflect,revAt_eq_self_of_lt hi]
  exact coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt hf hi)

theorem alphabet_reverse (a : ℕ→K) (m : ℕ) :
    (alphabetPoly a m).reflect m=∏ i ∈ Finset.range m, (1-C (a i)*X) := by
  induction m with
  | zero => simp [alphabetPoly,show (1:K[X]).reflect 0=1 by simpa only [pow_zero,revAt_zero] using (reflect_monomial 0 0 (R:=K))]
  | succ m ih =>
    unfold alphabetPoly at *
    rw [Finset.prod_range_succ,Finset.prod_range_succ]
    rw [reflect_mul _ _ (by change (alphabetPoly a m).natDegree≤m; rw [alphabet_degree]) (by simp)]
    rw [ih]
    congr 1
    rw [show X-C (a m)=X+C (-a m) by simp [sub_eq_add_neg],reflect_add,reflect_one_X,reflect_C,pow_one,map_neg]
    ring

def ps (p : K[X]) : PowerSeries K := p

def hSeries (a b : ℕ→K) (M N : ℕ) : PowerSeries K :=
  ps ((alphabetPoly a M).reflect M)*(ps ((alphabetPoly b N).reflect N))⁻¹

def hInt (a b : ℕ→K) (M N : ℕ) (k : ℤ) : K :=
  if 0≤k then PowerSeries.coeff k.toNat (hSeries a b M N) else 0

theorem refl_const_one (R : K[X]) (hR : R.Monic) (N : ℕ) (hN : R.natDegree=N) :
    PowerSeries.constantCoeff (ps (R.reflect N))=1 := by
  rw [←PowerSeries.coeff_zero_eq_constantCoeff_apply]
  change PowerSeries.coeff 0 (↑(R.reflect N) : PowerSeries K)=1
  rw [Polynomial.coeff_coe,coeff_reflect,revAt_zero,←hN]
  exact hR

theorem hSeries_product (a b : ℕ→K) (M N : ℕ) :
    hSeries a b M N =
      ps (∏ i ∈ Finset.range M,(1-C (a i)*X)) *
        (ps (∏ i ∈ Finset.range N,(1-C (b i)*X)))⁻¹ := by
  unfold hSeries
  rw [alphabet_reverse,alphabet_reverse]

end
end GindikinRemainder
namespace GindikinRemainder
noncomputable section
variable {K : Type*} [Field K]
theorem remainder_series_identity (p R : K[X]) (hR : R.Monic) (N E : ℕ)
    (hN : R.natDegree=N) (hN0 : 0<N) (hEN : N≤E) (hp : p.natDegree≤E) :
    ps (p.reflect E)*(ps (R.reflect N))⁻¹ =
      ps ((p /ₘ R).reflect (E-N))+
        PowerSeries.X^(E-(N-1))*(ps ((p %ₘ R).reflect (N-1))*(ps (R.reflect N))⁻¹) := by
  have hR1 : R≠1 := by
    intro h
    rw [h,natDegree_one] at hN
    omega
  have hq : (p /ₘ R).natDegree≤E-N := by rw [natDegree_divByMonic p hR,hN]; omega
  have hr : (p %ₘ R).natDegree≤N-1 := by
    have hh := natDegree_modByMonic_lt p hR hR1
    rw [hN] at hh
    omega
  have hMul := reflect_mul R (p /ₘ R) (F:=N) (G:=E-N) hN.le hq
  rw [Nat.add_sub_of_le hEN] at hMul
  have hPad := reflect_pad (p %ₘ R) (N-1) (E-(N-1)) hr
  rw [Nat.add_sub_of_le (by omega : N-1≤E)] at hPad
  have he := congrArg (reflect E) (modByMonic_add_div p R)
  rw [reflect_add,hMul,hPad] at he
  have hps := congrArg ps he
  simp only [ps,Polynomial.coe_add,Polynomial.coe_mul,Polynomial.coe_pow,Polynomial.coe_X] at hps
  have hh : ps (R.reflect N)*(ps (R.reflect N))⁻¹=1 :=
    PowerSeries.mul_inv_cancel _ (by rw [refl_const_one R hR N hN]; exact one_ne_zero)
  unfold ps at hh ⊢
  rw [←hps,add_mul]
  have ht : (↑(R.reflect N) : PowerSeries K)*↑((p /ₘ R).reflect (E-N))*(↑(R.reflect N) : PowerSeries K)⁻¹=
      ↑((p /ₘ R).reflect (E-N))*(↑(R.reflect N)*(↑(R.reflect N) : PowerSeries K)⁻¹) := by ring
  rw [ht,hh,mul_one]
  ring

theorem reflected_column (a : ℕ→K) (M e E : ℕ) (hMe : M≤e) (heE : e≤E) :
    (alphabetPoly a M*X^(e-M)).reflect E =
      (alphabetPoly a M).reflect M*X^(E-e) := by
  have hh := reflect_mul (alphabetPoly a M) ((X:K[X])^(e-M)) (F:=M) (G:=E-M)
    (alphabet_degree a M).le (by rw [natDegree_X_pow]; omega)
  rw [Nat.add_sub_of_le (hMe.trans heE),reflect_monomial,revAt_le (by omega : e-M≤E-M)] at hh
  have hk : E-M-(e-M)=E-e := by omega
  simpa only [hk] using hh

theorem remainder_coeff_identity (a b : ℕ→K) (M N e j : ℕ) (hN : 0<N) (he : M≤e) :
    PowerSeries.coeff j
        (ps (((alphabetPoly a M*X^(e-M)) %ₘ alphabetPoly b N).reflect (N-1)) *
          (ps ((alphabetPoly b N).reflect N))⁻¹) =
      hInt a b M N ((e:ℤ)+j+1-N) := by
  let R := alphabetPoly b N
  let p := alphabetPoly a M*X^(e-M)
  let E := max N e
  have hEN : N≤E := le_max_left _ _
  have hEe : e≤E := le_max_right _ _
  have hR : R.Monic := alphabet_monic b N
  have hRN : R.natDegree=N := alphabet_degree b N
  have hp : p.natDegree≤E := by
    dsimp [p]
    rw [natDegree_mul (alphabet_monic a M).ne_zero (pow_ne_zero _ X_ne_zero),
      alphabet_degree,natDegree_X_pow]
    omega
  have hdiv := remainder_series_identity p R hR N E hRN hN hEN hp
  have hcol : p.reflect E=(alphabetPoly a M).reflect M*X^(E-e) := reflected_column a M e E he hEe
  rw [hcol] at hdiv
  have hL : ps ((alphabetPoly a M).reflect M*X^(E-e))*(ps (R.reflect N))⁻¹ =
      PowerSeries.X^(E-e)*hSeries a b M N := by
    unfold hSeries ps R
    rw [Polynomial.coe_mul,Polynomial.coe_pow,Polynomial.coe_X]
    ring
  rw [hL] at hdiv
  let n := E-N+1+j
  have hcoef := congrArg (PowerSeries.coeff n) hdiv
  simp only [map_add,PowerSeries.coeff_X_pow_mul'] at hcoef
  have hqdeg : ((p /ₘ R).reflect (E-N)).natDegree≤E-N := by
    apply reflect_degree_le
    rw [natDegree_divByMonic p hR,hRN]
    omega
  have hqzero : PowerSeries.coeff n (ps ((p /ₘ R).reflect (E-N)))=0 := by
    unfold ps
    rw [Polynomial.coeff_coe]
    exact coeff_eq_zero_of_natDegree_lt (by dsimp [n]; omega)
  rw [hqzero,zero_add] at hcoef
  have hn : E-(N-1)≤n := by dsimp [n]; omega
  rw [if_pos hn,show n-(E-(N-1))=j by dsimp [n]; omega] at hcoef
  change PowerSeries.coeff j (ps ((p %ₘ R).reflect (N-1)) * (ps (R.reflect N))⁻¹)=_
  rw [←hcoef]
  unfold hInt
  have hh : (E-e≤n) ↔ 0≤(e:ℤ)+j+1-N := by dsimp [n]; omega
  by_cases h : E-e≤n
  · rw [if_pos h,if_pos (hh.mp h)]
    have heq : n-(E-e)=((e:ℤ)+j+1-N).toNat := by dsimp [n] at *; omega
    rw [heq]
  · rw [if_neg h,if_neg (mt hh.mpr h)]
end
end GindikinRemainder
namespace GindikinDeterminant
noncomputable section
open Polynomial Matrix
open scoped BigOperators
variable {K : Type*} [Field K]
def convMatrix (l : ℕ) (B : PowerSeries K) : Matrix (Fin l) (Fin l) K :=
  fun i j=>if j ≤ i then PowerSeries.coeff (i.val-j.val) B else 0
theorem conv_lower (l : ℕ) (B : PowerSeries K) (hB : B.constantCoeff=1) :
    (convMatrix l B).det=1 := by
  rw [Matrix.det_of_lowerTriangular]
  · simp [convMatrix,PowerSeries.coeff_zero_eq_constantCoeff_apply,hB]
  · intro i j hij
    change i<j at hij
    simp [convMatrix,not_le.mpr hij]

theorem coeff_conv_matrix (l : ℕ) (B : PowerSeries K) (F : Fin l→PowerSeries K) :
    Matrix.of (fun i j : Fin l=>PowerSeries.coeff i.val (F j*B)) =
      convMatrix l B*Matrix.of (fun i j : Fin l=>PowerSeries.coeff i.val (F j)) := by
  ext i j
  simp only [Matrix.of_apply]
  rw [PowerSeries.coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun k t=>PowerSeries.coeff k (F j)*PowerSeries.coeff t B)]
  simp only [convMatrix,Matrix.mul_apply,Matrix.of_apply]
  simp only [Fin.le_def]
  rw [Fin.sum_univ_eq_sum_range (fun k : ℕ => (if k ≤ i.val then PowerSeries.coeff (i.val-k) B else 0)*PowerSeries.coeff k (F j))]
  have hs : Finset.range (i.val+1) ⊆ Finset.range l := Finset.range_subset_range.mpr (by omega)
  rw [← Finset.sum_subset hs (fun k hk hki=>by
    have hgt : i.val<k := by simp only [Finset.mem_range,not_lt] at hki; omega
    simp [Nat.not_le.mpr hgt])]
  apply Finset.sum_congr rfl
  intro k hk
  have hle : k ≤ i.val := by simpa using (Nat.le_of_lt_succ (Finset.mem_range.mp hk))
  simp [hle,mul_comm]
theorem coeff_conv_det (l : ℕ) (B : PowerSeries K) (F : Fin l→PowerSeries K)
    (hB : B.constantCoeff=1) :
    Matrix.det (Matrix.of (fun i j : Fin l=>PowerSeries.coeff i.val (F j*B))) =
      Matrix.det (Matrix.of (fun i j : Fin l=>PowerSeries.coeff i.val (F j))) := by
  rw [coeff_conv_matrix,Matrix.det_mul,conv_lower l B hB,one_mul]
end
end GindikinDeterminant
namespace GindikinDeterminant
open GindikinRemainder Polynomial Matrix
open scoped BigOperators
noncomputable section
variable {K : Type*} [Field K]

def descIndex (l m : ℕ) : Fin l⊕Fin m ≃ Fin (l+m) :=
  finSumFinEquiv.trans Fin.revPerm

def VandDesc (l m : ℕ) (b : ℕ→K) : Matrix (Fin l⊕Fin m) (Fin l⊕Fin m) K :=
  fun i j=> b (finSumFinEquiv i).val ^ (descIndex l m j).val
def EvalCols (l m : ℕ) (b : ℕ→K) (p : Fin l⊕Fin m→K[X]) : Matrix (Fin l⊕Fin m) (Fin l⊕Fin m) K :=
  fun i j=> (p j).eval (b (finSumFinEquiv i).val)
def DescCoeffs (l m : ℕ) (p : Fin l⊕Fin m→K[X]) : Matrix (Fin l⊕Fin m) (Fin l⊕Fin m) K :=
  fun i j=> (p j).coeff (descIndex l m i).val

theorem desc_left (l m : ℕ) (i : Fin l) : (descIndex l m (.inl i)).val=l+m-1-i.val := by
  simp [descIndex,finSumFinEquiv_apply_left,Fin.val_rev]
  omega
theorem desc_right (l m : ℕ) (i : Fin m) : (descIndex l m (.inr i)).val=m-1-i.val := by
  simp [descIndex,finSumFinEquiv_apply_right,Fin.val_rev]
  omega

theorem eval_desc_mul (l m : ℕ) (b : ℕ→K) (p : Fin l⊕Fin m→K[X])
    (hp : ∀j, (p j).natDegree<l+m) :
    EvalCols l m b p=VandDesc l m b*DescCoeffs l m p := by
  ext i j
  simp only [EvalCols,VandDesc,DescCoeffs,Matrix.mul_apply]
  rw [eval_eq_sum_range' (hp j),←Fin.sum_univ_eq_sum_range]
  rw [←(descIndex l m).sum_comp]
  apply Finset.sum_congr rfl
  intro k hk
  ring

theorem desc_vand_nonzero (l m : ℕ) (b : ℕ→ℝ) (hb : Function.Injective (fun i : Fin (l+m)=>b i.val)) :
    (VandDesc l m b).det≠0 := by
  have he : VandDesc l m b =
      (Matrix.vandermonde (fun i : Fin (l+m)=>b i.val)).submatrix finSumFinEquiv (descIndex l m) := by rfl
  intro hz
  rw [he] at hz
  have hh := Matrix.abs_det_submatrix_equiv_equiv finSumFinEquiv (descIndex l m) (Matrix.vandermonde (fun i : Fin (l+m)=>b i.val))
  rw [hz,abs_zero] at hh
  exact (Matrix.det_vandermonde_ne_zero_iff.mpr hb) (abs_eq_zero.mp hh.symm)

def topPoly (a : ℕ→K) (M e : ℕ) := alphabetPoly a M*X^(e-M)
def paddedAlphabet (a : ℕ→K) (M : ℕ) (i : ℕ) := if i<M then a i else 0
def altCols (a : ℕ→K) (M l m : ℕ) (e : Fin l→ℕ) : Fin l⊕Fin m→K[X] :=
  Sum.elim (fun j => alphabetPoly (paddedAlphabet a M) (e j)) (fun j => alphabetPoly (paddedAlphabet a M) (m-1-j.val))
def reducedCols (a b : ℕ→K) (M l m : ℕ) (e : Fin l→ℕ) : Fin l⊕Fin m→K[X] :=
  Sum.elim (fun j => topPoly a M (e j) %ₘ alphabetPoly b (l+m)) (fun j => alphabetPoly (paddedAlphabet a M) (m-1-j.val))

theorem alt_top_poly (a : ℕ→K) (M l m : ℕ) (e : Fin l→ℕ) (he : ∀j,M≤e j) (j : Fin l) :
    altCols a M l m e (.inl j)=topPoly a M (e j) := by
  unfold altCols paddedAlphabet topPoly
  change alphabetPoly (fun i=>if i<M then a i else 0) (e j)=_
  conv_lhs => rw [← Nat.add_sub_of_le (he j)]
  exact padded_power a M (e j-M)

theorem reduced_eval_eq (a b : ℕ→K) (M l m : ℕ) (e : Fin l→ℕ) (he : ∀j,M≤e j) :
    EvalCols l m b (altCols a M l m e)=EvalCols l m b (reducedCols a b M l m e) := by
  ext i j
  rcases j with j|j
  · simp only [EvalCols,alt_top_poly a M l m e he,reducedCols,Sum.elim_inl]
    rw [modByMonic_eq_sub_mul_div,eval_sub,eval_mul,alphabet_root b (l+m) _ (finSumFinEquiv i).isLt,zero_mul,sub_zero]
  · rfl

theorem reduced_degree (a b : ℕ→K) (M l m : ℕ) (hl : 0<l) (e : Fin l→ℕ) :
    ∀j, (reducedCols a b M l m e j).natDegree<l+m := by
  intro j
  rcases j with j|j
  · simp only [reducedCols,Sum.elim_inl]
    have hR : alphabetPoly b (l+m)≠1 := by
      intro h
      have hh := alphabet_degree b (l+m)
      rw [h,natDegree_one] at hh
      omega
    simpa only [alphabet_degree] using
      (natDegree_modByMonic_lt (topPoly a M (e j)) (alphabet_monic b (l+m)) hR)
  · simp only [reducedCols,Sum.elim_inr,alphabet_degree]
    have h := j.isLt
    omega
end
end GindikinDeterminant
namespace GindikinDeterminant
open Polynomial Matrix GindikinRemainder
open scoped BigOperators
noncomputable section
variable {K : Type*} [Field K]
def JTExponent (a b : ℕ→K) (M l m : ℕ) (e : Fin l→ℕ) : Matrix (Fin l) (Fin l) K :=
  fun i j => hInt a b M (l+m) ((e j:ℤ)+i.val+1-(l+m:ℕ))

theorem reduced_coeff_det (a b : ℕ→K) (M l m : ℕ) (hl : 0<l) (e : Fin l→ℕ) (he : ∀j,M≤e j) :
    (DescCoeffs l m (reducedCols a b M l m e)).det=(JTExponent a b M l m e).det := by
  let C := DescCoeffs l m (reducedCols a b M l m e)
  have h12 : C.toBlocks₁₂=0 := by
    ext i j
    change (alphabetPoly (paddedAlphabet a M) (m-1-j.val)).coeff (descIndex l m (.inl i)).val=0
    apply coeff_eq_zero_of_natDegree_lt
    rw [alphabet_degree,desc_left]
    have hi := i.isLt
    have hj := j.isLt
    omega
  have h22 : C.toBlocks₂₂.det=1 := by
    rw [det_of_lowerTriangular]
    · apply Finset.prod_eq_one
      intro i hi
      change (alphabetPoly (paddedAlphabet a M) (m-1-i.val)).coeff (descIndex l m (.inr i)).val=1
      rw [desc_right]
      simpa only [alphabet_degree] using (alphabet_monic (paddedAlphabet a M) (m-1-i.val)).coeff_natDegree
    · intro i j hij
      change i<j at hij
      change (alphabetPoly (paddedAlphabet a M) (m-1-j.val)).coeff (descIndex l m (.inr i)).val=0
      apply coeff_eq_zero_of_natDegree_lt
      rw [alphabet_degree,desc_right]
      have hi := i.isLt
      have hj := j.isLt
      change i.val<j.val at hij
      omega
  let R := alphabetPoly b (l+m)
  let F : Fin l→PowerSeries K := fun j=>ps ((topPoly a M (e j) %ₘ R).reflect (l+m-1))
  let B : PowerSeries K := (ps (R.reflect (l+m)))⁻¹
  have hB : B.constantCoeff=1 := by
    dsimp [B]
    rw [PowerSeries.constantCoeff_inv,refl_const_one R (alphabet_monic b (l+m)) (l+m) (alphabet_degree b (l+m)),inv_one]
  have htop : Matrix.of (fun i j : Fin l=>PowerSeries.coeff i.val (F j))=C.toBlocks₁₁ := by
    ext i j
    change PowerSeries.coeff i.val (ps ((topPoly a M (e j) %ₘ R).reflect (l+m-1)))=
      (topPoly a M (e j) %ₘ R).coeff (descIndex l m (.inl i)).val
    unfold ps
    rw [Polynomial.coeff_coe,coeff_reflect,revAt_le (by have hi:=i.isLt; omega),desc_left]
  have hjt : Matrix.of (fun i j : Fin l=>PowerSeries.coeff i.val (F j*B))=JTExponent a b M l m e := by
    ext i j
    change PowerSeries.coeff i.val (ps ((topPoly a M (e j) %ₘ R).reflect (l+m-1))*B)=
       hInt a b M (l+m) ((e j:ℤ)+i.val+1-(l+m:ℕ))
    exact remainder_coeff_identity a b M (l+m) (e j) i.val (by omega) (he j)
  have hdet := coeff_conv_det l B F hB
  rw [htop,hjt] at hdet
  change C.det=_
  rw [←fromBlocks_toBlocks C,h12,det_fromBlocks_zero₁₂,h22,mul_one,←hdet]

theorem stable_exponent_identity (a b : ℕ→K) (M l m : ℕ) (hl : 0<l)
    (e : Fin l→ℕ) (he : ∀ j,M≤e j) :
    (EvalCols l m b (altCols a M l m e)).det=
      (VandDesc l m b).det*(JTExponent a b M l m e).det := by
  rw [reduced_eval_eq a b M l m e he,eval_desc_mul l m b _ (reduced_degree a b M l m hl e),
    det_mul,reduced_coeff_det a b M l m hl e he]

def partitionExponents (l m : ℕ) (lam : Fin l→ℕ) (j : Fin l) := lam j+(l+m-1-j.val)
def JacobiTrudi (a b : ℕ→K) (M l m : ℕ) (lam : Fin l→ℕ) : Matrix (Fin l) (Fin l) K :=
  fun i j=>hInt a b M (l+m) ((lam i:ℤ)-i.val+j.val)

theorem stable_partition_identity (a b : ℕ→K) (M l m : ℕ) (hl : 0<l) (hM : M≤m+1)
    (lam : Fin l→ℕ) (hlam : ∀i,0<lam i) :
    (EvalCols l m b (altCols a M l m (partitionExponents l m lam))).det=
      (VandDesc l m b).det*(JacobiTrudi a b M l m lam).det := by
  rw [stable_exponent_identity a b M l m hl _ (fun j=>by
    unfold partitionExponents
    have hj := j.isLt
    have hp := hlam j
    omega)]
  have hh : JTExponent a b M l m (partitionExponents l m lam)=(JacobiTrudi a b M l m lam)ᵀ := by
    ext i j
    unfold JTExponent JacobiTrudi partitionExponents
    simp only [Matrix.transpose_apply]
    congr 1
    have hj := j.isLt
    omega
  rw [hh,Matrix.det_transpose]

theorem stable_partition_quotient (a b : ℕ→ℝ) (M l m : ℕ) (hl : 0<l) (hM : M≤m+1)
    (lam : Fin l→ℕ) (hlam : ∀i,0<lam i)
    (hb : Function.Injective (fun i : Fin (l+m)=>b i.val)) :
    (EvalCols l m b (altCols a M l m (partitionExponents l m lam))).det/(VandDesc l m b).det =
      (JacobiTrudi a b M l m lam).det := by
  rw [stable_partition_identity a b M l m hl hM lam hlam,mul_comm,mul_div_cancel_right₀ _ (desc_vand_nonzero l m b hb)]
end
end GindikinDeterminant

#print axioms GindikinRemainder.alphabet_monic
#print axioms GindikinRemainder.alphabet_degree
#print axioms GindikinRemainder.alphabet_root
#print axioms GindikinRemainder.padded_power
#print axioms GindikinRemainder.reflect_pad
#print axioms GindikinRemainder.reflect_degree_le
#print axioms GindikinRemainder.alphabet_reverse
#print axioms GindikinRemainder.refl_const_one
#print axioms GindikinRemainder.hSeries_product
#print axioms GindikinRemainder.remainder_series_identity
#print axioms GindikinRemainder.reflected_column
#print axioms GindikinRemainder.remainder_coeff_identity
#print axioms GindikinDeterminant.conv_lower
#print axioms GindikinDeterminant.coeff_conv_matrix
#print axioms GindikinDeterminant.coeff_conv_det
#print axioms GindikinDeterminant.desc_left
#print axioms GindikinDeterminant.desc_right
#print axioms GindikinDeterminant.eval_desc_mul
#print axioms GindikinDeterminant.desc_vand_nonzero
#print axioms GindikinDeterminant.alt_top_poly
#print axioms GindikinDeterminant.reduced_eval_eq
#print axioms GindikinDeterminant.reduced_degree
#print axioms GindikinDeterminant.reduced_coeff_det
#print axioms GindikinDeterminant.stable_exponent_identity
#print axioms GindikinDeterminant.stable_partition_identity
#print axioms GindikinDeterminant.stable_partition_quotient
