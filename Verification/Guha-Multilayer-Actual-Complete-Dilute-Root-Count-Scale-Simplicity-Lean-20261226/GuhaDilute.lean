import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Data.Nat.Choose.Vandermonde
import Mathlib.Data.Nat.Factorial.SuperFactorial
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Instances.Matrix
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Order.Filter.Finite
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.FieldSimp
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.ContDiff.Operations
open scoped BigOperators
namespace GuhaDilute
noncomputable section
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false

def Nested (M n : ℕ) : Matrix (Fin n) (Fin n) ℤ :=
  fun i j => (Nat.choose M (j.val+1):ℤ)-Nat.choose (M-(i.val+1)) (j.val+1)
def Bmat (M n : ℕ) : Matrix (Fin n) (Fin n) ℤ :=
  fun i j => Nat.choose (M-1-i.val) j.val
def Lower (n : ℕ) : Matrix (Fin n) (Fin n) ℤ := fun i j => if j ≤ i then 1 else 0

theorem prefix_choose_sum (M i j : ℕ) (hi : i≤M) :
    (∑ r∈Finset.range i,(Nat.choose (M-1-r) j:ℤ)) =
      (Nat.choose M (j+1):ℤ)-Nat.choose (M-i) (j+1) := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [Finset.sum_range_succ,ih (by omega)]
    have he : M-i=(M-1-i)+1 := by omega
    have hdiff : M-(i+1)=M-1-i := by omega
    rw [he,hdiff,Nat.choose_succ_succ]
    push_cast
    ring

theorem nested_factor (M n : ℕ) (hn : n≤M) : Nested M n=Lower n*Bmat M n := by
  ext i j
  unfold Nested Lower Bmat
  rw [Matrix.mul_apply]
  simp_rw [ite_mul,one_mul,zero_mul]
  have he : (∑ r : Fin n,if r ≤ i then (Nat.choose (M-1-r.val) j.val:ℤ) else 0)=
    ∑ r∈Finset.range (i.val+1),(Nat.choose (M-1-r) j.val:ℤ) := by
    rw [show (∑ r : Fin n,if r ≤ i then (Nat.choose (M-1-r.val) j.val:ℤ) else 0)=
      ∑ r∈Finset.range n,if r ≤ i.val then (Nat.choose (M-1-r) j.val:ℤ) else 0 by
        exact Fin.sum_univ_eq_sum_range (fun r => if r ≤ i.val then (Nat.choose (M-1-r) j.val:ℤ) else 0) n]
    rw [← Finset.sum_subset (Finset.range_mono (show i.val+1≤n by omega))]
    · apply Finset.sum_congr rfl
      intro r hr
      simp [show r ≤ i.val by have := Finset.mem_range.mp hr; omega]
    · intro r hr hn'
      simp [show ¬r ≤ i.val by
        intro he
        exact hn' (Finset.mem_range.mpr (by omega))]
  rw [he,prefix_choose_sum M (i.val+1) j.val (by omega)]

theorem det_lower (n : ℕ) : (Lower n).det=1 := by
  rw [Matrix.det_of_lowerTriangular]
  · simp [Lower]
  · intro i j h
    unfold Lower
    exact if_neg (not_le_of_gt h)

theorem factorial_prod (n : ℕ) :
    (∏ i : Fin (n+1),(Nat.factorial i.val:ℤ))=(Nat.superFactorial n:ℤ) := by
  induction n with
  | zero => simp [Nat.superFactorial]
  | succ n ih =>
    rw [Fin.prod_univ_castSucc]
    simp only [Fin.val_castSucc]
    rw [ih]
    simp [Nat.superFactorial,mul_comm]

theorem signed_vandermonde (M n : ℕ) (hn : n≤M) :
    (Matrix.vandermonde (fun i : Fin n => ((M-1-i.val:ℕ):ℤ))).det =
      (-1:ℤ)^(n*(n-1)/2)*(Matrix.vandermonde (fun i : Fin n => (i.val:ℤ))).det := by
  have he : (fun i : Fin n => ((M-1-i.val:ℕ):ℤ))=
      (fun i : Fin n => (-1:ℤ)*(i.val:ℤ)+((M:ℤ)-1)) := by
    funext i
    have hit := i.isLt
    have h1 : 1≤M := by omega
    have h2 : i.val≤M-1 := by omega
    rw [Int.natCast_sub h2,Int.natCast_sub h1]
    ring
  rw [he,Matrix.det_vandermonde_add]
  have hc : Matrix.vandermonde (fun i : Fin n => (-1:ℤ)*(i.val:ℤ)) =
    Matrix.of (fun i j : Fin n => (-1:ℤ)^j.val*(Matrix.vandermonde (fun i : Fin n => (i.val:ℤ))) i j) := by
    ext i j
    change ((-1:ℤ)*(i.val:ℤ))^j.val = (-1:ℤ)^j.val*(i.val:ℤ)^j.val
    exact mul_pow _ _ _
  rw [hc,Matrix.det_mul_row,Finset.prod_pow_eq_pow_sum,Fin.sum_univ_eq_sum_range (fun i : ℕ => i),Finset.sum_range_id]

theorem det_binomial (M n : ℕ) (hn : n≤M) :
    (Bmat M n).det=(-1:ℤ)^(n*(n-1)/2) := by
  cases n with
  | zero => simp
  | succ n =>
    let v : Fin (n+1)→ℕ := fun i => M-1-i.val
    have hv := Matrix.det_eval_matrixOfPolynomials_eq_det_vandermonde (fun i => (v i:ℤ))
      (fun j => descPochhammer ℤ j.val)
      (fun j => descPochhammer_natDegree ℤ j.val) (fun j => monic_descPochhammer ℤ j.val)
    have he : (Matrix.of (fun i j : Fin (n+1) => (descPochhammer ℤ j.val).eval (v i:ℤ)))=
        Matrix.of (fun i j : Fin (n+1) => (Nat.factorial j.val:ℤ)*Bmat M (n+1) i j) := by
      ext i j
      simp only [Matrix.of_apply,descPochhammer_eval_eq_descFactorial ℤ _ _,Bmat,v]
      exact_mod_cast Nat.descFactorial_eq_factorial_mul_choose (M-1-i.val) j.val
    rw [he,Matrix.det_mul_row,factorial_prod] at hv
    have hv' := signed_vandermonde M (n+1) hn
    change (Matrix.vandermonde (fun i => (v i:ℤ))).det=_
      at hv'
    rw [Matrix.det_vandermonde_id_eq_superFactorial] at hv'
    rw [hv'] at hv
    have hsf : (Nat.superFactorial n:ℤ)≠0 := by
      rw [← factorial_prod]
      exact Finset.prod_ne_zero_iff.mpr (fun i _ => by positivity)
    exact (mul_left_cancel₀ hsf (by rw [mul_comm] at hv; exact hv)).symm

theorem det_nested (M n : ℕ) (hn : n≤M) :
    (Nested M n).det=(-1:ℤ)^(n*(n-1)/2) := by
  rw [nested_factor M n hn,Matrix.det_mul,det_lower,one_mul,det_binomial M n hn]

def Nreal (M : ℕ) : Matrix (Fin M) (Fin M) ℝ := fun i j => Nested M M i j

def prefixEquiv {M n : ℕ} (hn : n≤M) : Fin n ≃ {i : Fin M // i.val<n} where
  toFun i := ⟨⟨i.val,by omega⟩,i.isLt⟩
  invFun i := ⟨i.val.val,i.property⟩
  left_inv i := rfl
  right_inv i := by cases i; rfl

def Prefix (M n : ℕ) (x : ℝ) : Matrix (Fin M) (Fin M) ℝ :=
  fun i j => if j.val<n then -(Nreal M i j)*x^(j.val+1) else if i=j then 1 else 0

def coeffProd (n : ℕ) (x : ℝ) := ∏ i : Fin n,(-x^(i.val+1))

theorem prefix_det (M n : ℕ) (hn : n≤M) (x : ℝ) :
    (Prefix M n x).det=coeffProd n x*(-1:ℝ)^(n*(n-1)/2) := by
  classical
  rw [Matrix.twoBlockTriangular_det' (Prefix M n x) (fun i => i.val<n)]
  · have he : Matrix.toSquareBlockProp (Prefix M n x) (fun i => ¬i.val<n)=1 := by
      ext i j
      have hn' := j.property
      change Prefix M n x i.val j.val = if i=j then 1 else 0
      rw [Prefix,if_neg hn']
      simp [Subtype.ext_iff]
    rw [he,Matrix.det_one,mul_one]
    let e := prefixEquiv hn
    rw [← Matrix.det_submatrix_equiv_self e]
    have hm : (Matrix.toSquareBlockProp (Prefix M n x) (fun i => i.val<n)).submatrix e e =
        Matrix.of (fun i j : Fin n => (-x^(j.val+1))*((Nested M n i j:ℤ):ℝ)) := by
      ext i j
      have hj := j.isLt
      change Prefix M n x (e i).val (e j).val = (-x^(j.val+1))*((Nested M n i j:ℤ):ℝ)
      unfold Prefix
      have hej : (e j).val.val=j.val := rfl
      rw [hej,if_pos hj]
      change -(↑(Nested M n i j):ℝ)*x^(j.val+1) = _
      ring
    rw [hm,Matrix.det_mul_row]
    have hcast : (Matrix.det (fun i j : Fin n => ((Nested M n i j:ℤ):ℝ))) =
        ((Nested M n).det:ℝ) := (Int.cast_det _).symm
    rw [hcast,det_nested M n hn]
    push_cast
    rfl
  · intro i hi j hj
    have hne : i≠j := fun h => hj (h ▸ hi)
    simp [Prefix,hj,hne]

theorem coeffProd_succ (n : ℕ) (x : ℝ) :
    coeffProd (n+1) x=coeffProd n x*(-x^(n+1)) := by
  unfold coeffProd
  rw [Fin.prod_univ_castSucc]
  rfl

def LimitMatrix (M : ℕ) (j : Fin M) (x : ℝ) : Matrix (Fin M) (Fin M) ℝ :=
  fun i s => if s<j then -(Nreal M i s)*x^(s.val+1) else
      if s=j then (if i=s then 1 else 0)-(Nreal M i s)*x^(s.val+1)
      else if i=s then 1 else 0

theorem limit_det_sum (M : ℕ) (j : Fin M) (x : ℝ) :
    (LimitMatrix M j x).det=(Prefix M j.val x).det+(Prefix M (j.val+1) x).det := by
  classical
  let A := Prefix M j.val x
  let u : Fin M→ℝ := fun i => if i=j then 1 else 0
  let v : Fin M→ℝ := fun i => -(Nreal M i j)*x^(j.val+1)
  have h1 : LimitMatrix M j x=Matrix.updateCol A j (u+v) := by
    ext i s
    by_cases h : s=j
    · subst s
      simp [LimitMatrix,Matrix.updateCol_self,u,v,Pi.add_apply,sub_eq_add_neg]
    · rw [Matrix.updateCol_ne h]
      by_cases hs : s<j <;> simp [LimitMatrix,Prefix,A,h,hs]
  have h2 : Matrix.updateCol A j u=A := by
    ext i s
    by_cases h : s=j
    · subst s
      simp [u,A,Prefix]
    · rw [Matrix.updateCol_ne h]
  have h3 : Matrix.updateCol A j v=Prefix M (j.val+1) x := by
    ext i s
    by_cases h : s=j
    · subst s
      simp [v,Prefix]
    · rw [Matrix.updateCol_ne h]
      have hiff : s.val< j.val+1 ↔ s.val< j.val := by
        have hne : s.val≠j.val := fun he => h (Fin.ext he)
        omega
      simp [A,Prefix,hiff]
  rw [h1,Matrix.det_updateCol_add,h2,h3]

def jChoose (j : ℕ) := j*(j-1)/2
theorem jChoose_succ (j : ℕ) : jChoose (j+1)=jChoose j+j := by
  unfold jChoose
  cases j with
  | zero => decide
  | succ j =>
    have h : (j+1+1)*(j+1+1-1)=(j+1)*(j+1-1)+2*(j+1) := by simp; ring
    rw [h]
    omega

theorem limit_det (M : ℕ) (j : Fin M) (x : ℝ) :
    (LimitMatrix M j x).det=
      coeffProd j.val x*(-1:ℝ)^(jChoose j.val)*(1-(-1:ℝ)^j.val*x^(j.val+1)) := by
  rw [limit_det_sum,prefix_det M _ (by omega),prefix_det M _ (by omega),coeffProd_succ]
  change coeffProd j.val x*(-1:ℝ)^jChoose j.val+
    (coeffProd j.val x*(-x^(j.val+1)))*(-1:ℝ)^jChoose (j.val+1)=_
  rw [jChoose_succ,pow_add]
  ring

def Actual (M : ℕ) (C q : ℝ) : ℝ :=
  (Matrix.of (fun i s : Fin M => (if i=s then 1 else 0) -
      C*Nreal M i s*q^(s.val+1)*(1-q)^(M-s.val-1))).det

def ScaledMatrix (M : ℕ) (j : Fin M) (t x : ℝ) : Matrix (Fin M) (Fin M) ℝ :=
  fun i s => (if i=s then 1 else 0)*t^(j.val-s.val) -
    Nreal M i s*x^(s.val+1)*(1-x*t)^(M-s.val-1)*t^(s.val-j.val)

def Scaled (M : ℕ) (j : Fin M) (t x : ℝ) : ℝ := (ScaledMatrix M j t x).det

theorem scaled_identity (M : ℕ) (j : Fin M) (t x : ℝ) (ht : t≠0) :
    Scaled M j t x =
      (∏ s : Fin M,t^(j.val-s.val))*Actual M (1/t^(j.val+1)) (x*t) := by
  unfold Scaled Actual
  rw [← Matrix.det_mul_row]
  congr 1
  ext i s
  have he : (j.val-s.val)+(s.val+1)=(j.val+1)+(s.val-j.val) := by omega
  have hp : t^(j.val-s.val)*t^(s.val+1)=t^(j.val+1)*t^(s.val-j.val) := by rw [← pow_add,← pow_add,he]
  change (if i=s then 1 else 0)*t^(j.val-s.val) -
    Nreal M i s*x^(s.val+1)*(1-x*t)^(M-s.val-1)*t^(s.val-j.val) =
    t^(j.val-s.val)*((if i=s then 1 else 0)-
      (1/t^(j.val+1))*Nreal M i s*(x*t)^(s.val+1)*(1-x*t)^(M-s.val-1))
  rw [mul_pow,mul_sub,mul_comm (t^(j.val-s.val)) (if i=s then 1 else 0)]
  congr 1
  have hdiv : t^(j.val-s.val)*t^(s.val+1)*(1/t^(j.val+1))=t^(s.val-j.val) := by
    rw [hp]
    field_simp
  calc
    Nreal M i s*x^(s.val+1)*(1-x*t)^(M-s.val-1)*t^(s.val-j.val) =
      Nreal M i s*x^(s.val+1)*(1-x*t)^(M-s.val-1)*
        (t^(j.val-s.val)*t^(s.val+1)*(1/t^(j.val+1))) := by rw [hdiv]
    _ = _ := by ring

theorem scaled_zero (M : ℕ) (j : Fin M) (x : ℝ) :
    Scaled M j 0 x=(LimitMatrix M j x).det := by
  unfold Scaled
  congr 1
  ext i s
  by_cases hs : s<j
  · have h1 : 0< j.val-s.val := by exact Nat.sub_pos_of_lt hs
    have h2 : s.val-j.val=0 := Nat.sub_eq_zero_of_le hs.le
    simp [ScaledMatrix,LimitMatrix,hs,zero_pow h1.ne',h2]
  · by_cases he : s=j
    · subst s
      simp [ScaledMatrix,LimitMatrix,sub_eq_add_neg]
    · have h1 : j.val-s.val=0 := Nat.sub_eq_zero_of_le (le_of_not_gt hs)
      have hne : j.val≠s.val := fun h => he (Fin.ext h.symm)
      have h2 : 0<s.val-j.val := Nat.sub_pos_of_lt (lt_of_le_of_ne (le_of_not_gt hs) hne)
      simp [ScaledMatrix,LimitMatrix,hs,he,h1,zero_pow h2.ne']

theorem scaled_continuous_t (M : ℕ) (j : Fin M) (x : ℝ) :
    Continuous (fun t : ℝ => Scaled M j t x) := by
  unfold Scaled
  apply Continuous.matrix_det
  apply continuous_matrix
  intro i s
  unfold ScaledMatrix
  fun_prop

theorem scaled_continuous_x (M : ℕ) (j : Fin M) (t : ℝ) :
    Continuous (fun x : ℝ => Scaled M j t x) := by
  unfold Scaled
  apply Continuous.matrix_det
  apply continuous_matrix
  intro i s
  unfold ScaledMatrix
  fun_prop

theorem coeffProd_pair_pos (n : ℕ) {a b : ℝ} (ha : 0<a) (hb : 0<b) :
    0<coeffProd n a*coeffProd n b := by
  unfold coeffProd
  rw [← Finset.prod_mul_distrib]
  apply Finset.prod_pos
  intro i _
  exact mul_pos_of_neg_of_neg (neg_neg_of_pos (pow_pos ha _)) (neg_neg_of_pos (pow_pos hb _))

theorem odd_limit_sign_change (M : ℕ) (j : Fin M) (hj : Even j.val)
    {a b : ℝ} (ha : 0<a) (ha' : a<1) (hb : 1<b) :
    Scaled M j 0 a*Scaled M j 0 b<0 := by
  rw [scaled_zero,scaled_zero,limit_det,limit_det,hj.neg_one_pow]
  simp only [one_mul]
  have hp : 0<coeffProd j.val a*coeffProd j.val b := coeffProd_pair_pos _ ha (by linarith)
  have hpa : a^(j.val+1)<1 := pow_lt_one₀ ha.le ha' (by omega)
  have hpb : 1<b^(j.val+1) := one_lt_pow₀ hb (by omega)
  have hneg : (1-a^(j.val+1))*(1-b^(j.val+1))<0 :=
    mul_neg_of_pos_of_neg (sub_pos.mpr hpa) (sub_neg.mpr hpb)
  have hh : (-1:ℝ)^jChoose j.val * (-1)^jChoose j.val=1 := by rw [← pow_add]; exact (Even.add_self _).neg_one_pow
  calc
    _ = (coeffProd j.val a*coeffProd j.val b)*
        ((-1:ℝ)^jChoose j.val*(-1)^jChoose j.val)*
        ((1-a^(j.val+1))*(1-b^(j.val+1))) := by ring
    _ < 0 := by rw [hh,mul_one]; exact mul_neg_of_pos_of_neg hp hneg

theorem ivt_product {a b : ℝ} (hab : a≤b) {f : ℝ→ℝ} (hf : Continuous f)
    (h : f a*f b<0) : ∃ x∈Set.Icc a b,f x=0 := by
  rcases mul_neg_iff.mp h with h|h
  · exact intermediate_value_Icc' hab hf.continuousOn ⟨h.2.le,h.1.le⟩
  · exact intermediate_value_Icc hab hf.continuousOn ⟨h.1.le,h.2.le⟩

/-- For each odd layer index, every prescribed positive interval around the
normalized root 1 contains an actual determinant zero at all small t>0.
This is the full scale-existence part of the asymptotic theorem. -/
theorem odd_layer_scale_exists (M : ℕ) (j : Fin M) (hj : Even j.val)
    (a b : ℝ) (ha : 0<a) (ha' : a<1) (hb : 1<b) :
    ∃ ε>0,∀ t : ℝ,0<t→t<ε→
      ∃ x∈Set.Icc a b,0<x*t ∧ x*t<1 ∧ Actual M (1/t^(j.val+1)) (x*t)=0 := by
  have hcont : Continuous (fun t : ℝ => Scaled M j t a*Scaled M j t b) :=
    (scaled_continuous_t M j a).mul (scaled_continuous_t M j b)
  have he := hcont.continuousAt.eventually_lt continuous_const.continuousAt
    (odd_limit_sign_change M j hj ha ha' hb)
  obtain ⟨δ,hδ,hd⟩ := Metric.eventually_nhds_iff.mp he
  let ε := min δ (1/b)
  have hb0 : 0<b := by linarith
  refine ⟨ε,lt_min hδ (div_pos one_pos hb0),?_⟩
  intro t ht htε
  have htδ : t<δ := htε.trans_le (min_le_left _ _)
  have hneg : Scaled M j t a*Scaled M j t b<0 := by
    apply hd
    simpa [Real.dist_eq,abs_of_pos ht] using htδ
  obtain ⟨x,hx,hzero⟩ := ivt_product (show a≤b by linarith) (scaled_continuous_x M j t) hneg
  have hpos : 0<x := ha.trans_le hx.1
  have hxt : x*t<1 := by
    have ht' : t<1/b := htε.trans_le (min_le_right _ _)
    have hh : t*b<1 := (lt_div_iff₀ hb0).mp ht'
    exact (mul_le_mul_of_nonneg_right hx.2 ht.le).trans_lt (by simpa [mul_comm] using hh)
  refine ⟨x,hx,mul_pos hpos ht,hxt,?_⟩
  rw [scaled_identity M j t x ht.ne'] at hzero
  exact (mul_eq_zero.mp hzero).resolve_left (Finset.prod_ne_zero_iff.mpr (fun i _ => pow_ne_zero _ ht.ne'))

open Filter Topology
def scale {M : ℕ} (j : Fin M) (C : ℝ) : ℝ := C^(-(1/(j.val+1:ℝ)))

theorem scale_pos {M : ℕ} (j : Fin M) {C : ℝ} (hC : 0<C) : 0<scale j C :=
    Real.rpow_pos_of_pos hC _

theorem scale_inverse {M : ℕ} (j : Fin M) {C : ℝ} (hC : 0<C) :
    1/(scale j C)^(j.val+1)=C := by
  have hj : (j.val+1:ℝ)≠0 := by positivity
  unfold scale
  rw [← Real.rpow_natCast,← Real.rpow_mul hC.le]
  simp only [Nat.cast_add,Nat.cast_one]
  have he : -(1/(j.val+1:ℝ))*(j.val+1) = -1 := by field_simp
  rw [he,Real.rpow_neg_one,one_div,inv_inv]

theorem scale_tendsto {M : ℕ} (j : Fin M) :
    Tendsto (scale j) atTop (𝓝 0) :=
  tendsto_rpow_neg_atTop (by positivity : (0:ℝ)<1/(j.val+1:ℝ))

theorem eventually_layer_root (M : ℕ) (j : Fin M) (hj : Even j.val)
    (a b : ℝ) (ha : 0<a) (ha' : a<1) (hb : 1<b) :
    ∀ᶠ C : ℝ in atTop,∃ q : ℝ,a*scale j C≤q ∧ q≤b*scale j C ∧
      0<q ∧ q<1 ∧ Actual M C q=0 := by
  obtain ⟨ε,hε,he⟩ := odd_layer_scale_exists M j hj a b ha ha' hb
  have hs : ∀ᶠ C : ℝ in atTop,scale j C<ε :=
    (scale_tendsto j).eventually (Iio_mem_nhds hε)
  filter_upwards [hs,eventually_gt_atTop (0:ℝ)] with C hCε hC
  obtain ⟨x,hx,hpos,hlt,hz⟩ := he (scale j C) (scale_pos j hC) hCε
  rw [scale_inverse j hC] at hz
  exact ⟨x*scale j C,mul_le_mul_of_nonneg_right hx.1 (scale_pos j hC).le,
    mul_le_mul_of_nonneg_right hx.2 (scale_pos j hC).le,hpos,hlt,hz⟩

theorem eventually_separated {M : ℕ} (i j : Fin M) (hij : i<j) :
    ∀ᶠ C : ℝ in atTop,(3/2:ℝ)*scale i C<(1/2:ℝ)*scale j C := by
  let d : ℝ := 1/(i.val+1:ℝ)-1/(j.val+1:ℝ)
  have hi : (0:ℝ)< i.val+1 := by positivity
  have hj : (0:ℝ)< j.val+1 := by positivity
  have hlt : (i.val+1:ℝ)< j.val+1 := by exact_mod_cast Nat.succ_lt_succ hij
  have hd : 0<d := sub_pos.mpr ((one_div_lt_one_div hj hi).mpr hlt)
  have hs : ∀ᶠ C : ℝ in atTop,C^(-d)<(1/3:ℝ) :=
    (tendsto_rpow_neg_atTop hd).eventually (Iio_mem_nhds (by norm_num))
  filter_upwards [hs,eventually_gt_atTop (0:ℝ)] with C hC hpos
  have he : scale i C=C^(-d)*scale j C := by
    unfold scale
    rw [← Real.rpow_add hpos]
    congr 1
    unfold d
    ring
  rw [he]
  have h := mul_lt_mul_of_pos_right hC (scale_pos j hpos)
  linarith

def oddIndex (M : ℕ) (i : Fin ((M+1)/2)) : Fin M :=
  ⟨2*i.val,by omega⟩

theorem oddIndex_even (M : ℕ) (i : Fin ((M+1)/2)) : Even (oddIndex M i).val :=
  ⟨i.val,by simp [oddIndex,two_mul]⟩
theorem oddIndex_strict (M : ℕ) {i j : Fin ((M+1)/2)} (h : i<j) : oddIndex M i<oddIndex M j := by
  change 2*i.val<2*j.val
  exact Nat.mul_lt_mul_of_pos_left h (by decide)

/-- The unbounded-root-count consequence in its full common-parameter form:
for every layer count M, all sufficiently large C have at least ceil(M/2)
distinct physical-interval determinant zeros, one on every odd scale. -/
theorem eventually_many_dilute_roots (M : ℕ) :
    ∀ᶠ C : ℝ in atTop,∃ q : Fin ((M+1)/2)→ℝ, Function.Injective q ∧
      ∀ i,(1/2:ℝ)*scale (oddIndex M i) C≤q i ∧ q i≤(3/2:ℝ)*scale (oddIndex M i) C ∧
        0<q i ∧ q i<1 ∧ Actual M C (q i)=0 := by
  classical
  have hroots : ∀ᶠ C : ℝ in atTop,∀ i : Fin ((M+1)/2),
      ∃ q : ℝ,(1/2:ℝ)*scale (oddIndex M i) C≤q ∧ q≤(3/2:ℝ)*scale (oddIndex M i) C ∧
        0<q ∧ q<1 ∧ Actual M C q=0 :=
    Filter.eventually_all.mpr (fun i => eventually_layer_root M (oddIndex M i) (oddIndex_even M i)
      (1/2) (3/2) (by norm_num) (by norm_num) (by norm_num))
  have hsep : ∀ᶠ C : ℝ in atTop,∀ i j : Fin ((M+1)/2),i<j→
      (3/2:ℝ)*scale (oddIndex M i) C<(1/2:ℝ)*scale (oddIndex M j) C := by
    apply Filter.eventually_all.mpr
    intro i
    apply Filter.eventually_all.mpr
    intro j
    by_cases h : i<j
    · exact (eventually_separated _ _ (oddIndex_strict M h)).mono (fun _ hh _ => hh)
    · simp [h]
  filter_upwards [hroots,hsep] with C hr hs
  choose q hq using hr
  refine ⟨q,?_,hq⟩
  have hstrict : StrictMono q := fun i j hij =>
    ((hq i).2.1.trans_lt (hs i j hij)).trans_le (hq j).1
  exact hstrict.injective

def jointScaled (M : ℕ) (j : Fin M) (z : ℝ×ℝ) : ℝ := Scaled M j z.1 z.2

theorem joint_scaled_cd (M : ℕ) (j : Fin M) : ContDiff ℝ 1 (jointScaled M j) := by
  unfold jointScaled Scaled
  simp only [Matrix.det_apply,ScaledMatrix,Units.smul_def]
  fun_prop

theorem scaled_deriv_joint (M : ℕ) (j : Fin M) (t x : ℝ) :
    deriv (Scaled M j t) x = fderiv ℝ (jointScaled M j) (t,x) (0,1) := by
  have h := (joint_scaled_cd M j).differentiable (by decide : (1:WithTop ℕ∞)≠0)
  have hd := (h (t,x)).hasFDerivAt
  have hp : HasDerivAt (fun y : ℝ => (t,y)) ((0:ℝ),(1:ℝ)) x :=
    (hasDerivAt_const x t).prodMk (hasDerivAt_id x)
  exact (hd.comp_hasDerivAt x hp).deriv

theorem scaled_differentiable (M : ℕ) (j : Fin M) (t : ℝ) :
    Differentiable ℝ (Scaled M j t) := by
  intro x
  have h := (joint_scaled_cd M j).differentiable (by decide : (1:WithTop ℕ∞)≠0)
  have hd := (h (t,x)).hasFDerivAt
  have hp : HasDerivAt (fun y : ℝ => (t,y)) ((0:ℝ),(1:ℝ)) x :=
    (hasDerivAt_const x t).prodMk (hasDerivAt_id x)
  exact (hd.comp_hasDerivAt x hp).differentiableAt

theorem scaled_deriv_continuous (M : ℕ) (j : Fin M) :
    Continuous (fun z : ℝ×ℝ => deriv (Scaled M j z.1) z.2) := by
  simp_rw [scaled_deriv_joint]
  exact ((joint_scaled_cd M j).continuous_fderiv_apply (by decide :
    (1:WithTop ℕ∞)≠0)).comp (continuous_id.prodMk continuous_const)

theorem coeffProd_differentiable (n : ℕ) : Differentiable ℝ (coeffProd n) := by
  unfold coeffProd
  fun_prop

theorem odd_center_derivative (M : ℕ) (j : Fin M) (hj : Even j.val) :
    deriv (Scaled M j 0) 1 = coeffProd j.val 1*(-1:ℝ)^jChoose j.val*(-(j.val+1:ℝ)) := by
  have he : Scaled M j 0 = fun x => coeffProd j.val x*(-1:ℝ)^jChoose j.val*(1-x^(j.val+1)) := by
    funext x
    rw [scaled_zero,limit_det,hj.neg_one_pow,one_mul]
  rw [he]
  have h1 := ((coeffProd_differentiable j.val).differentiableAt (x:=1)).hasDerivAt.mul_const ((-1:ℝ)^jChoose j.val)
  have h2 : HasDerivAt (fun x : ℝ => 1-x^(j.val+1)) (-(j.val+1:ℝ)) 1 := by
    convert (hasDerivAt_const (1:ℝ) (1:ℝ)).sub ((hasDerivAt_id (1:ℝ)).pow (j.val+1)) using 1 <;> simp
  have h := h1.mul h2
  simp only [one_pow,sub_self,mul_zero,zero_add] at h
  exact h.deriv

theorem odd_center_derivative_ne_zero (M : ℕ) (j : Fin M) (hj : Even j.val) :
    deriv (Scaled M j 0) 1≠0 := by
  rw [odd_center_derivative M j hj]
  unfold coeffProd
  exact mul_ne_zero (mul_ne_zero (Finset.prod_ne_zero_iff.mpr (fun i _ => by norm_num))
    (pow_ne_zero _ (by norm_num))) (neg_ne_zero.mpr (by positivity))

theorem actual_differentiable (M : ℕ) (C : ℝ) : Differentiable ℝ (Actual M C) := by
  unfold Actual
  simp only [Matrix.det_apply,Matrix.of_apply,Units.smul_def]
  fun_prop

theorem scaled_deriv_actual (M : ℕ) (j : Fin M) (t x : ℝ) (ht : t≠0) :
    deriv (Scaled M j t) x =
      (∏ s : Fin M,t^(j.val-s.val))*(deriv (Actual M (1/t^(j.val+1))) (x*t)*t) := by
  have he : Scaled M j t =
      fun x => (∏ s : Fin M,t^(j.val-s.val))*Actual M (1/t^(j.val+1)) (x*t) :=
    funext (fun x => scaled_identity M j t x ht)
  rw [he]
  have hd := ((actual_differentiable M (1/t^(j.val+1))).differentiableAt (x:=x*t)).hasDerivAt
  have hx := (hasDerivAt_id x).mul_const t
  have h := (hd.comp x hx).const_mul (∏ s : Fin M,t^(j.val-s.val))
  simpa [Function.comp_def] using h.deriv

theorem odd_local_unique_simple (M : ℕ) (j : Fin M) (hj : Even j.val) :
    ∃ η>0,η<1 ∧ ∃ ε>0,∀ t : ℝ,0<t→t<ε→
      ∃ x∈Set.Icc (1-η) (1+η), Actual M (1/t^(j.val+1)) (x*t)=0 ∧
        0<x*t ∧ x*t<1 ∧ deriv (Actual M (1/t^(j.val+1))) (x*t)≠0 ∧
        ∀ y∈Set.Icc (1-η) (1+η),Actual M (1/t^(j.val+1)) (y*t)=0→y=x := by
  let d := deriv (Scaled M j 0) 1
  have hd : d≠0 := odd_center_derivative_ne_zero M j hj
  let G : ℝ×ℝ→ℝ := fun z => d*deriv (Scaled M j z.1) z.2
  have hGc : Continuous G := continuous_const.mul (scaled_deriv_continuous M j)
  have hG0 : 0<G (0,1) := by change 0<d*d; exact mul_self_pos.mpr hd
  have he := continuous_const.continuousAt.eventually_lt hGc.continuousAt hG0
  obtain ⟨δ,hδ,hnear⟩ := Metric.eventually_nhds_iff.mp he
  let η := min (δ/2) (1/2)
  have hη : 0<η := lt_min (by linarith) (by norm_num)
  have hη1 : η<1 := (min_le_right _ _).trans_lt (by norm_num)
  have hηδ : η<δ := (min_le_left _ _).trans_lt (by linarith)
  obtain ⟨ε₀,hε₀,hex⟩ := odd_layer_scale_exists M j hj (1-η) (1+η)
    (by linarith) (by linarith) (by linarith)
  let ε := min δ ε₀
  refine ⟨η,hη,hη1,ε,lt_min hδ hε₀,?_⟩
  intro t ht htε
  have htδ : t<δ := htε.trans_le (min_le_left _ _)
  have htε₀ : t<ε₀ := htε.trans_le (min_le_right _ _)
  have hlocal : ∀ z∈Set.Icc (1-η) (1+η),0<d*deriv (Scaled M j t) z := by
    intro z hz
    change 0<G (t,z)
    apply hnear
    rw [Prod.dist_eq,max_lt_iff]
    simp only [Real.dist_eq,sub_zero,abs_of_pos ht]
    exact ⟨htδ,abs_lt.mpr ⟨by linarith [hz.1],by linarith [hz.2]⟩⟩
  have hm : StrictMonoOn (fun z => d*Scaled M j t z) (Set.Icc (1-η) (1+η)) :=
    strictMonoOn_of_deriv_pos (convex_Icc _ _) (continuous_const.mul (scaled_continuous_x M j t)).continuousOn
      (fun z hz => by rw [deriv_const_mul_field]; exact hlocal z (interior_subset hz))
  obtain ⟨x,hx,hpos,hlt,hzero⟩ := hex t ht htε₀
  have hdx : deriv (Scaled M j t) x≠0 := by
    intro h
    have hh := hlocal x hx
    rw [h,mul_zero] at hh
    exact (lt_irrefl 0) hh
  have ha : deriv (Actual M (1/t^(j.val+1))) (x*t)≠0 := by
    intro he
    apply hdx
    rw [scaled_deriv_actual M j t x ht.ne',he,zero_mul,mul_zero]
  refine ⟨x,hx,hzero,hpos,hlt,ha,?_⟩
  intro y hy hyz
  have hz : (fun z => d*Scaled M j t z) y = (fun z => d*Scaled M j t z) x := by
    change d*Scaled M j t y=d*Scaled M j t x
    rw [scaled_identity M j t y ht.ne',scaled_identity M j t x ht.ne',hyz,hzero]
  exact hm.injOn hy hx hz

end
end GuhaDilute






#print axioms GuhaDilute.prefix_choose_sum
#print axioms GuhaDilute.nested_factor
#print axioms GuhaDilute.det_lower
#print axioms GuhaDilute.factorial_prod
#print axioms GuhaDilute.signed_vandermonde
#print axioms GuhaDilute.det_binomial
#print axioms GuhaDilute.det_nested
#print axioms GuhaDilute.prefix_det
#print axioms GuhaDilute.coeffProd_succ
#print axioms GuhaDilute.limit_det_sum
#print axioms GuhaDilute.jChoose_succ
#print axioms GuhaDilute.limit_det
#print axioms GuhaDilute.scaled_identity
#print axioms GuhaDilute.scaled_zero
#print axioms GuhaDilute.scaled_continuous_t
#print axioms GuhaDilute.scaled_continuous_x
#print axioms GuhaDilute.coeffProd_pair_pos
#print axioms GuhaDilute.odd_limit_sign_change
#print axioms GuhaDilute.ivt_product
#print axioms GuhaDilute.odd_layer_scale_exists
#print axioms GuhaDilute.scale_pos
#print axioms GuhaDilute.scale_inverse
#print axioms GuhaDilute.scale_tendsto
#print axioms GuhaDilute.eventually_layer_root
#print axioms GuhaDilute.eventually_separated
#print axioms GuhaDilute.oddIndex_even
#print axioms GuhaDilute.oddIndex_strict
#print axioms GuhaDilute.eventually_many_dilute_roots
#print axioms GuhaDilute.joint_scaled_cd
#print axioms GuhaDilute.scaled_deriv_joint
#print axioms GuhaDilute.scaled_differentiable
#print axioms GuhaDilute.scaled_deriv_continuous
#print axioms GuhaDilute.coeffProd_differentiable
#print axioms GuhaDilute.odd_center_derivative
#print axioms GuhaDilute.odd_center_derivative_ne_zero
#print axioms GuhaDilute.actual_differentiable
#print axioms GuhaDilute.scaled_deriv_actual
#print axioms GuhaDilute.odd_local_unique_simple
