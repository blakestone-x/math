import GaussianSine
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Complex.Log


namespace GaussianCayley
noncomputable section
open Matrix
open scoped Matrix.Norms.L2Operator
section PhaseOrder
variable {n : ℕ}

def phaseSign (x y : ℝ) : ℝ := if 0<x ∨ (x=0 ∧ 0≤y) then 1 else -1

theorem phaseSign_sq (x y : ℝ) : phaseSign x y*phaseSign x y=1 := by
  unfold phaseSign
  split_ifs <;> norm_num

theorem phaseSign_abs (x y : ℝ) : |phaseSign x y|=1 := by
  unfold phaseSign
  split_ifs <;> norm_num

theorem phaseSign_pos (x y : ℝ) :
    0≤phaseSign x y*x ∧ (phaseSign x y*x=0 → 0≤phaseSign x y*y) := by
  unfold phaseSign
  split_ifs with h
  · simp only [one_mul]
    rcases h with h|⟨h,h'⟩
    · exact ⟨h.le,fun he=>by linarith⟩
    · exact ⟨by linarith,fun _=>h'⟩
  · push Not at h
    simp only [neg_mul,one_mul]
    obtain ⟨h,h'⟩ := h
    constructor
    · linarith
    · intro he
      have hx : x=0 := by linarith
      have hy := h' hx
      linarith

def slope (x y : ℝ) : WithTop ℝ := if x=0 then ⊤ else ↑(y/x)

theorem slope_order_det {a b c d : ℝ}
    (ha : 0≤a) (_hb : a=0 → 0≤b) (hc : 0≤c) (hd : c=0 → 0≤d)
    (h : slope a b≤slope c d) :
    0≤a*d-b*c := by
  by_cases h1 : a=0
  · by_cases h2 : c=0
    · simp [h1,h2]
    · simp [slope,h1,h2] at h
  · by_cases h2 : c=0
    · rw [h2,mul_zero,sub_zero]
      exact mul_nonneg ha (hd h2)
    · have ha' : 0<a := lt_of_le_of_ne ha (Ne.symm h1)
      have hc' : 0<c := lt_of_le_of_ne hc (Ne.symm h2)
      simp only [slope,if_neg h1,if_neg h2,WithTop.coe_le_coe] at h
      have hh := (div_le_div_iff₀ ha' hc').mp h
      nlinarith

def bilinear (K : Matrix (Fin n) (Fin n) ℝ) (x y : Fin n→ℝ) : ℝ :=
  ∑ i,∑ j,x i*K i j*y j

def detPair (x y : Fin n→ℝ) (i j : Fin n) : ℝ := x i*y j-y i*x j

theorem bilinear_dot (K : Matrix (Fin n) (Fin n) ℝ) (x y : Fin n→ℝ) :
    bilinear K x y=x ⬝ᵥ (K *ᵥ y) := by
  simp only [bilinear,dotProduct,Matrix.mulVec,Finset.mul_sum,mul_assoc]

theorem skew_entry {K : Matrix (Fin n) (Fin n) ℝ} (hK : Kᵀ= -K) (i j : Fin n) :
    K j i= -K i j := congrFun (congrFun hK i) j

theorem bilinear_alternating (K : Matrix (Fin n) (Fin n) ℝ) (hK : Kᵀ= -K)
    (x y : Fin n→ℝ) : ∑ i,∑ j,K i j*detPair x y i j=2*bilinear K x y := by
  have hs : (∑ i,∑ j,K i j*(y i*x j))= -(bilinear K x y) := by
    rw [Finset.sum_comm]
    simp only [bilinear,←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    rw [skew_entry hK i j]
    ring
  unfold detPair
  simp_rw [mul_sub,Finset.sum_sub_distrib]
  rw [hs]
  have he : (∑ i,∑ j,K i j*(x i*y j))=bilinear K x y := by
    unfold bilinear
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [he]
  ring

theorem transitive_skew_transpose (n : ℕ) : (transitiveSkew n)ᵀ= -transitiveSkew n := by
  ext i j
  simp [transitiveSkew]
  split_ifs <;> (try omega) <;> norm_num

theorem ordered_bilinear_bound (K : Matrix (Fin n) (Fin n) ℝ)
    (hK : Kᵀ= -K) (hbound : ∀ i j, |K i j|≤1) (x y : Fin n→ℝ)
    (horder : ∀ i j, i < j → 0≤detPair x y i j) :
    |bilinear K x y|≤bilinear (transitiveSkew n) x y := by
  have hpoint (i j : Fin n) :
      |K i j*detPair x y i j|≤transitiveSkew n i j*detPair x y i j := by
    by_cases hij : i < j
    · rw [transitiveSkew,if_pos (show i.val < j.val from hij),one_mul,abs_mul,abs_of_nonneg (horder i j hij)]
      exact mul_le_mul_of_nonneg_right (hbound i j) (horder i j hij) |>.trans_eq (one_mul _)
    · by_cases hji : j < i
      · have hneg : detPair x y i j≤0 := by
          have h := horder j i hji
          unfold detPair at *
          linarith
        rw [transitiveSkew,if_neg (show ¬i.val < j.val from hij),if_pos (show j.val < i.val from hji),abs_mul,abs_of_nonpos hneg,neg_one_mul]
        exact mul_le_mul_of_nonneg_right (hbound i j) (neg_nonneg.mpr hneg) |>.trans_eq (one_mul _)
      · have he : i=j := le_antisymm (le_of_not_gt hji) (le_of_not_gt hij)
        subst j
        unfold detPair
        rw [mul_comm (x i) (y i),sub_self]
        simp
  have h1 : |∑ i,∑ j,K i j*detPair x y i j|≤∑ i,∑ j,transitiveSkew n i j*detPair x y i j := by
    calc
      _ ≤ ∑ i, |∑ j,K i j*detPair x y i j| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ i,∑ j,transitiveSkew n i j*detPair x y i j := by
        apply Finset.sum_le_sum
        intro i _
        exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _=>hpoint i j)
  rw [bilinear_alternating K hK,bilinear_alternating _ (transitive_skew_transpose n),
    abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)] at h1
  linarith

def orderedPerm (x y : Fin n→ℝ) : Equiv.Perm (Fin n) :=
  Tuple.sort (fun i => slope (phaseSign (x i) (y i)*x i) (phaseSign (x i) (y i)*y i))

def signedX (x y : Fin n→ℝ) (i : Fin n) : ℝ :=
  let j := orderedPerm x y i
  phaseSign (x j) (y j)*x j

def signedY (x y : Fin n→ℝ) (i : Fin n) : ℝ :=
  let j := orderedPerm x y i
  phaseSign (x j) (y j)*y j

def signedMatrix (K : Matrix (Fin n) (Fin n) ℝ) (x y : Fin n→ℝ) :
    Matrix (Fin n) (Fin n) ℝ := fun i j=>
  let a := orderedPerm x y i
  let b := orderedPerm x y j
  phaseSign (x a) (y a)*phaseSign (x b) (y b)*K a b

theorem signed_order (x y : Fin n→ℝ) (i j : Fin n) (hij : i < j) :
    0≤detPair (signedX x y) (signedY x y) i j := by
  have h1 := phaseSign_pos (x (orderedPerm x y i)) (y (orderedPerm x y i))
  have h2 := phaseSign_pos (x (orderedPerm x y j)) (y (orderedPerm x y j))
  have hh := Tuple.monotone_sort (fun i=>slope (phaseSign (x i) (y i)*x i) (phaseSign (x i) (y i)*y i)) (le_of_lt hij)
  exact slope_order_det h1.1 h1.2 h2.1 h2.2 hh

theorem signed_skew (K : Matrix (Fin n) (Fin n) ℝ) (hK : Kᵀ= -K) (x y : Fin n→ℝ) :
    (signedMatrix K x y)ᵀ= -(signedMatrix K x y) := by
  ext i j
  change signedMatrix K x y j i= -signedMatrix K x y i j
  unfold signedMatrix
  dsimp only
  rw [skew_entry hK]
  ring

theorem signed_entry_bound (K : Matrix (Fin n) (Fin n) ℝ) (hK : ∀ i j, |K i j|≤1)
    (x y : Fin n→ℝ) (i j : Fin n) : |signedMatrix K x y i j|≤1 := by
  unfold signedMatrix
  simp only [abs_mul,phaseSign_abs,one_mul]
  exact hK _ _

theorem signed_bilinear (K : Matrix (Fin n) (Fin n) ℝ) (x y : Fin n→ℝ) :
    bilinear (signedMatrix K x y) (signedX x y) (signedY x y)=bilinear K x y := by
  have hpoint (i j : Fin n) :
      signedX x y i*signedMatrix K x y i j*signedY x y j =
        x (orderedPerm x y i)*K (orderedPerm x y i) (orderedPerm x y j)*y (orderedPerm x y j) := by
    unfold signedX signedY signedMatrix
    dsimp only
    have hi := phaseSign_sq (x (orderedPerm x y i)) (y (orderedPerm x y i))
    have hj := phaseSign_sq (x (orderedPerm x y j)) (y (orderedPerm x y j))
    calc
      _ = (phaseSign (x (orderedPerm x y i)) (y (orderedPerm x y i))*
        phaseSign (x (orderedPerm x y i)) (y (orderedPerm x y i)))*
        (phaseSign (x (orderedPerm x y j)) (y (orderedPerm x y j))*
        phaseSign (x (orderedPerm x y j)) (y (orderedPerm x y j)))*
        (x (orderedPerm x y i)*K (orderedPerm x y i) (orderedPerm x y j)*y (orderedPerm x y j)) := by ring
      _ = _ := by rw [hi,hj,one_mul,one_mul]
  simp only [bilinear,hpoint]
  have hinner (i : Fin n) :
      (∑ j, x (orderedPerm x y i)*K (orderedPerm x y i) (orderedPerm x y j)*y (orderedPerm x y j)) =
      ∑ j,x (orderedPerm x y i)*K (orderedPerm x y i) j*y j :=
    Equiv.sum_comp (orderedPerm x y) (fun j=>x (orderedPerm x y i)*K (orderedPerm x y i) j*y j)
  simp_rw [hinner]
  exact Equiv.sum_comp (orderedPerm x y) (fun i=>∑ j,x i*K i j*y j)

theorem signed_norms (x y : Fin n→ℝ) :
    ‖euclid n (signedX x y)‖=‖euclid n x‖ ∧
    ‖euclid n (signedY x y)‖=‖euclid n y‖ := by
  have hx : ‖euclid n (signedX x y)‖^2=‖euclid n x‖^2 := by
    rw [EuclideanSpace.norm_sq_eq,EuclideanSpace.norm_sq_eq]
    change (∑ i,‖signedX x y i‖^2)=∑ i,‖x i‖^2
    simp only [signedX,Real.norm_eq_abs,abs_mul,phaseSign_abs,one_mul]
    exact Equiv.sum_comp (orderedPerm x y) (fun i=>|x i|^2)
  have hy : ‖euclid n (signedY x y)‖^2=‖euclid n y‖^2 := by
    rw [EuclideanSpace.norm_sq_eq,EuclideanSpace.norm_sq_eq]
    change (∑ i,‖signedY x y i‖^2)=∑ i,‖y i‖^2
    simp only [signedY,Real.norm_eq_abs,abs_mul,phaseSign_abs,one_mul]
    exact Equiv.sum_comp (orderedPerm x y) (fun i=>|y i|^2)
  exact ⟨by nlinarith [norm_nonneg (euclid n (signedX x y)),norm_nonneg (euclid n x)],
    by nlinarith [norm_nonneg (euclid n (signedY x y)),norm_nonneg (euclid n y)]⟩

theorem phase_order_bilinear (K : Matrix (Fin n) (Fin n) ℝ)
    (hK : Kᵀ= -K) (hbound : ∀ i j, |K i j|≤1) (x y : Fin n→ℝ) :
    |bilinear K x y|≤bilinear (transitiveSkew n) (signedX x y) (signedY x y) := by
  rw [←signed_bilinear K x y]
  exact ordered_bilinear_bound _ (signed_skew K hK x y)
    (signed_entry_bound K hbound x y) _ _ (signed_order x y)

theorem bilinear_inner (K : Matrix (Fin n) (Fin n) ℝ) (x y : Fin n→ℝ) :
    bilinear K x y = inner ℝ (euclid n x) (euclid n (K*ᵥy)) := by
  rw [bilinear_dot,PiLp.inner_apply]
  simp only [dotProduct]
  apply Finset.sum_congr rfl
  intro i _
  change x i*(K*ᵥy) i=(K*ᵥy) i*x i
  ring

theorem arbitrary_bilinear_bound (K : Matrix (Fin n) (Fin n) ℝ) (hK : Kᵀ= -K)
    (hbound : ∀ i j, |K i j|≤1) (x y : Fin n→ℝ) :
    |bilinear K x y|≤‖euclid n x‖*‖transitiveSkew n‖*‖euclid n y‖ := by
  have h := phase_order_bilinear K hK hbound x y
  have hn := signed_norms x y
  have hy : ‖euclid n (transitiveSkew n *ᵥ signedY x y)‖≤
      ‖transitiveSkew n‖*‖euclid n (signedY x y)‖ :=
    Matrix.l2_opNorm_mulVec (transitiveSkew n) (euclid n (signedY x y))
  calc
    _ ≤ _ := h
    _ ≤ ‖euclid n (signedX x y)‖*‖euclid n (transitiveSkew n *ᵥ signedY x y)‖ := by
      rw [bilinear_inner]
      exact real_inner_le_norm _ _
    _ ≤ ‖euclid n (signedX x y)‖*(‖transitiveSkew n‖*‖euclid n (signedY x y)‖) :=
      mul_le_mul_of_nonneg_left hy (norm_nonneg _)
    _ = _ := by rw [hn.1,hn.2,mul_assoc]

theorem skew_operator_norm_le_transitive (K : Matrix (Fin n) (Fin n) ℝ) (hK : Kᵀ= -K)
    (hbound : ∀ i j, |K i j|≤1) : ‖K‖≤‖transitiveSkew n‖ := by
  rw [←Matrix.l2_opNorm_toEuclideanCLM]
  apply ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _)
  intro y
  change ‖euclid n (K *ᵥ y)‖≤‖transitiveSkew n‖*‖y‖
  have h := arbitrary_bilinear_bound K hK hbound (K *ᵥ y) y
  rw [bilinear_inner,real_inner_self_eq_norm_sq,abs_of_nonneg (by positivity)] at h
  change ‖euclid n (K *ᵥ y)‖^2≤‖euclid n (K *ᵥ y)‖*‖transitiveSkew n‖*‖y‖ at h
  nlinarith [norm_nonneg (euclid n (K *ᵥ y)),mul_nonneg (norm_nonneg (transitiveSkew n)) (norm_nonneg y)]

end PhaseOrder
end
end GaussianCayley
namespace GaussianCayley
noncomputable section
open Matrix
open scoped Matrix.Norms.L2Operator
section TransitiveSpectrum
variable (n : ℕ)

def complexSkew : Matrix (Fin n) (Fin n) ℂ :=
  fun i j => (transitiveSkew n i j : ℂ)

theorem complexSkew_entry (i j : Fin n) :
    complexSkew n i j=if i.val < j.val then 1 else if j.val < i.val then -1 else 0 := by
  unfold complexSkew transitiveSkew
  split_ifs <;> push_cast <;> rfl

theorem adjacent_row_difference (z : Fin n→ℂ) (i : Fin n) (hi : i.val+1<n) :
    (complexSkew n*ᵥ z) i-(complexSkew n*ᵥ z) ⟨i.val+1,hi⟩ =
      z i+z ⟨i.val+1,hi⟩ := by
  let j : Fin n := ⟨i.val+1,hi⟩
  have he (k : Fin n) : complexSkew n i k-complexSkew n j k =
      (if k=i then 1 else 0)+(if k=j then 1 else 0) := by
    rw [complexSkew_entry,complexSkew_entry]
    split_ifs <;> simp only [Fin.ext_iff] at * <;> (try omega) <;> norm_num [j] at * <;> omega
  change (complexSkew n*ᵥ z) i-(complexSkew n*ᵥ z) j=z i+z j
  simp only [Matrix.mulVec,dotProduct,←Finset.sum_sub_distrib,←sub_mul,he,add_mul,Finset.sum_add_distrib]
  simp

theorem end_row_sum (hn : 2≤n) (z : Fin n→ℂ) :
    (complexSkew n*ᵥ z) ⟨n-1,by omega⟩+(complexSkew n*ᵥ z) ⟨0,by omega⟩ =
      z ⟨n-1,by omega⟩-z ⟨0,by omega⟩ := by
  let i : Fin n := ⟨n-1,by omega⟩
  let j : Fin n := ⟨0,by omega⟩
  have he (k : Fin n) : complexSkew n i k+complexSkew n j k =
      (if k=i then 1 else 0)-(if k=j then 1 else 0) := by
    rw [complexSkew_entry,complexSkew_entry]
    have hk := k.isLt
    split_ifs <;> simp only [Fin.ext_iff] at * <;> (try omega) <;> norm_num [i,j] at * <;> (have := k.isLt; omega)
  change (complexSkew n*ᵥ z) i+(complexSkew n*ᵥ z) j=z i-z j
  simp only [Matrix.mulVec,dotProduct,←Finset.sum_add_distrib,←add_mul,he,sub_mul,Finset.sum_sub_distrib]
  simp

theorem eigen_ratio_root (hn : 2≤n) {z : Fin n→ℂ} {lam : ℂ} (hz : z≠0)
    (he : complexSkew n*ᵥ z=lam • z) (hlam : lam+1≠0) :
    ((lam-1)/(lam+1))^n = -1 := by
  let r := (lam-1)/(lam+1)
  let i0 : Fin n := ⟨0,by omega⟩
  have hstep (i : Fin n) (hi : i.val+1<n) : z ⟨i.val+1,hi⟩=r*z i := by
    have h := adjacent_row_difference n z i hi
    rw [he] at h
    change lam*z i-lam*z ⟨i.val+1,hi⟩=z i+z ⟨i.val+1,hi⟩ at h
    have h' : (lam+1)*z ⟨i.val+1,hi⟩=(lam-1)*z i := by linear_combination -h
    apply (mul_left_cancel₀ hlam)
    rw [h']
    dsimp [r]
    field_simp
  have hseq (i : ℕ) (hi : i<n) : z ⟨i,hi⟩=r^i*z i0 := by
    induction i with
    | zero => simp [i0]
    | succ i ih =>
      rw [hstep ⟨i,by omega⟩ hi,ih (by omega),pow_succ']
      ring
  have h0 : z i0≠0 := by
    intro h
    apply hz
    ext i
    have hh := hseq i.val i.isLt
    rw [h,mul_zero] at hh
    exact hh
  have h := end_row_sum n hn z
  rw [he] at h
  change lam*z ⟨n-1,by omega⟩+lam*z i0=z ⟨n-1,by omega⟩-z i0 at h
  have hh : (lam+1)*z i0= -(lam-1)*z ⟨n-1,by omega⟩ := by linear_combination h
  have hend : r*z ⟨n-1,by omega⟩= -z i0 := by
    apply (mul_left_cancel₀ hlam)
    dsimp [r]
    field_simp
    linear_combination hh
  rw [hseq (n-1) (by omega),←mul_assoc,←pow_succ',show n-1+1=n by omega] at hend
  exact mul_right_cancel₀ h0 (by simpa [r] using hend)

theorem negative_root_re_bound (hn : 2≤n) (r : ℂ) (hr : r^n= -1) :
    r.re≤Real.cos (theta n) := by
  have hnorm : ‖r‖=1 := by
    apply (pow_eq_one_iff_of_nonneg (norm_nonneg r) (by omega : n≠0)).mp
    rw [←norm_pow,hr,norm_neg,norm_one]
  have harg : Complex.exp ((r.arg:ℂ)*Complex.I)=r := by
    have h := Complex.norm_mul_exp_arg_mul_I r
    rw [hnorm,Complex.ofReal_one,one_mul] at h
    exact h
  have he : Complex.exp ((n:ℂ)*((r.arg:ℂ)*Complex.I)) =
      Complex.exp ((Real.pi:ℂ)*Complex.I) := by
    rw [Complex.exp_nat_mul,harg,hr,Complex.exp_pi_mul_I]
  obtain ⟨k,hk⟩ := Complex.exp_eq_exp_iff_exists_int.mp he
  have him := congrArg Complex.im hk
  have hh : (n:ℝ)*r.arg = Real.pi+(k:ℝ)*(2*Real.pi) := by
    simpa [Complex.mul_im,Complex.mul_re] using him
  have hp := Real.pi_pos
  have ha : Real.pi≤ |(n:ℝ)*r.arg| := by
    by_cases hk0 : 0≤k
    · have hk' : 0≤(k:ℝ) := by exact_mod_cast hk0
      rw [hh,abs_of_nonneg (by positivity)]
      nlinarith
    · have hk' : (k:ℝ)≤ -1 := by exact_mod_cast (show k≤ -1 by omega)
      have hneg : Real.pi+(k:ℝ)*(2*Real.pi)≤ -Real.pi := by nlinarith
      rw [hh,abs_of_nonpos (by linarith)]
      linarith
  rw [abs_mul,abs_of_nonneg (by positivity : (0:ℝ)≤n)] at ha
  have ht : theta n≤ |r.arg| := by
    unfold theta
    apply (div_le_iff₀ (by positivity : (0:ℝ)<n)).mpr
    linarith
  have hargbound : |r.arg|≤Real.pi := by
    have h := Complex.arg_mem_Ioc r
    exact abs_le.mpr ⟨h.1.le,h.2⟩
  have hcos := Real.cos_le_cos_of_nonneg_of_le_pi (theta_pos n hn).le hargbound ht
  rw [Real.cos_abs] at hcos
  have hre := Complex.norm_mul_cos_arg r
  rw [hnorm,one_mul] at hre
  rwa [hre] at hcos

theorem imaginary_ratio_bound (hn : 2≤n) (t : ℝ)
    (hr : (((Complex.I*(t:ℂ))-1)/(Complex.I*(t:ℂ)+1))^n= -1) :
    |t|≤Real.cot (theta n/2) := by
  let r : ℂ := (Complex.I*(t:ℂ)-1)/(Complex.I*(t:ℂ)+1)
  have h := negative_root_re_bound n hn r hr
  have hre : r.re=(t^2-1)/(t^2+1) := by
    dsimp [r]
    rw [Complex.div_re,Complex.normSq_apply]
    simp [Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,Complex.sub_re,Complex.sub_im]
    ring
  rw [hre] at h
  have hmul := (div_le_iff₀ (by positivity : 0<t^2+1)).mp h
  let a := theta n/2
  have hcos : Real.cos (theta n)=2*Real.cos a^2-1 := by
    rw [show theta n=2*a by dsimp [a]; ring,Real.cos_two_mul]
  have hs : 0<Real.sin a :=
    Real.sin_pos_of_pos_of_lt_pi (by dsimp [a]; linarith [theta_pos n hn])
      (by dsimp [a]; linarith [theta_lt_pi n hn,Real.pi_pos])
  have hc : 0<Real.cos a :=
    Real.cos_pos_of_mem_Ioo ⟨by dsimp [a]; linarith [theta_pos n hn,Real.pi_pos],
      by dsimp [a]; linarith [theta_lt_pi n hn]⟩
  have ht := Real.cos_sq_add_sin_sq a
  have hc' : Real.cos (theta n)=1-2*Real.sin a^2 := by linarith
  rw [hc'] at hmul
  have hb : (|t| *Real.sin a)^2≤Real.cos a^2 := by
    rw [mul_pow,sq_abs]
    nlinarith [hmul,ht]
  have hb' : |t| *Real.sin a≤Real.cos a := by
    nlinarith [mul_nonneg (abs_nonneg t) hs.le]
  change |t|≤Real.cot a
  rw [Real.cot_eq_cos_div_sin]
  exact (le_div_iff₀ hs).mpr hb'

def hermitianSkew : Matrix (Fin n) (Fin n) ℂ := (-Complex.I) • complexSkew n

theorem hermitianSkew_isHermitian : (hermitianSkew n).IsHermitian := by
  apply Matrix.IsHermitian.ext
  intro i j
  change star (hermitianSkew n j i)=hermitianSkew n i j
  have h := skew_entry (transitive_skew_transpose n) i j
  simp [hermitianSkew,complexSkew,h]

theorem hermitian_eigen_bound (hn : 2≤n) (i : Fin n) :
    |(hermitianSkew_isHermitian n).eigenvalues i|≤Real.cot (theta n/2) := by
  let hH := hermitianSkew_isHermitian n
  let t := hH.eigenvalues i
  let z : Fin n→ℂ := hH.eigenvectorBasis i
  have hz : z≠0 := by
    intro hz
    have hv : (hH.eigenvectorBasis i : EuclideanSpace ℂ (Fin n))=0 := by
      apply PiLp.ext
      intro j
      exact congrFun hz j
    have h := hH.eigenvectorBasis.orthonormal.1 i
    rw [hv,norm_zero] at h
    norm_num at h
  have he := hH.mulVec_eigenvectorBasis i
  change ((-Complex.I) • complexSkew n)*ᵥ z=t • z at he
  rw [Matrix.smul_mulVec] at he
  have hj : complexSkew n*ᵥ z=(Complex.I*(t:ℂ)) • z := by
    have hh := congrArg (fun w : Fin n→ℂ=>Complex.I • w) he
    change Complex.I • ((-Complex.I) • (complexSkew n*ᵥ z))=Complex.I • (t • z) at hh
    ext j
    have h := congrFun hh j
    change Complex.I*(-Complex.I*((complexSkew n*ᵥ z) j))=Complex.I*((t:ℂ)*z j) at h
    have h' : Complex.I*(-Complex.I)=1 := by rw [mul_neg,Complex.I_mul_I]; simp
    rw [←mul_assoc,h',one_mul] at h
    change (complexSkew n*ᵥ z) j=(Complex.I*(t:ℂ))*z j
    rw [mul_assoc]
    exact h
  have hl : Complex.I*(t:ℂ)+1≠0 := by
    intro h
    have h' := congrArg Complex.re h
    simp [Complex.mul_re] at h'
  exact imaginary_ratio_bound n hn t (eigen_ratio_root n hn hz hj hl)

theorem cot_nonneg (hn : 2≤n) : 0≤Real.cot (theta n/2) := by
  rw [Real.cot_eq_cos_div_sin]
  exact div_nonneg
    (Real.cos_pos_of_mem_Ioo ⟨by linarith [theta_pos n hn,Real.pi_pos],by linarith [theta_lt_pi n hn]⟩).le
    (Real.sin_pos_of_pos_of_lt_pi (by linarith [theta_pos n hn])
      (by linarith [theta_lt_pi n hn,Real.pi_pos])).le

theorem hermitian_norm_upper (hn : 2≤n) : ‖hermitianSkew n‖≤Real.cot (theta n/2) := by
  let hH := hermitianSkew_isHermitian n
  let U := hH.eigenvectorUnitary
  have hd := hH.conjStarAlgAut_star_eigenvectorUnitary
  have hnorm : ‖hermitianSkew n‖=
      ‖Matrix.diagonal (RCLike.ofReal ∘ hH.eigenvalues : Fin n→ℂ)‖ := by
    rw [←hd]
    change ‖hermitianSkew n‖=‖Unitary.conjStarAlgAut ℂ _ (star U) (hermitianSkew n)‖
    rw [Unitary.conjStarAlgAut_star_apply]
    rw [CStarRing.norm_mul_coe_unitary]
    exact (CStarRing.norm_coe_unitary_mul (star U) (hermitianSkew n)).symm
  rw [hnorm,Matrix.l2_opNorm_diagonal]
  apply (pi_norm_le_iff_of_nonneg (cot_nonneg n hn)).mpr
  intro i
  change ‖(hH.eigenvalues i:ℂ)‖≤_
  rw [Complex.norm_real,Real.norm_eq_abs]
  exact hermitian_eigen_bound n hn i

theorem complexSkew_norm_upper (hn : 2≤n) : ‖complexSkew n‖≤Real.cot (theta n/2) := by
  have h := hermitian_norm_upper n hn
  rw [hermitianSkew,norm_smul,norm_neg,Complex.norm_I,one_mul] at h
  exact h

def complexify (v : Fin n→ℝ) : EuclideanSpace ℂ (Fin n) :=
  (EuclideanSpace.equiv (Fin n) ℂ).symm (fun i=>(v i:ℂ))

theorem complexify_norm (v : Fin n→ℝ) : ‖complexify n v‖=‖euclid n v‖ := by
  have h : ‖complexify n v‖^2=‖euclid n v‖^2 := by
    rw [EuclideanSpace.norm_sq_eq,EuclideanSpace.norm_sq_eq]
    change (∑ i,‖(v i:ℂ)‖^2)=∑ i,‖v i‖^2
    simp
  nlinarith [norm_nonneg (complexify n v),norm_nonneg (euclid n v)]

theorem complexSkew_mulVec (v : Fin n→ℝ) :
    complexSkew n*ᵥ complexify n v=fun i=>((transitiveSkew n*ᵥ v) i:ℂ) := by
  ext i
  simp [Matrix.mulVec,dotProduct,complexSkew,complexify,Complex.ofReal_sum,Complex.ofReal_mul]

theorem realSkew_norm_le_complex : ‖transitiveSkew n‖≤‖complexSkew n‖ := by
  rw [←Matrix.l2_opNorm_toEuclideanCLM]
  apply ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _)
  intro v
  change ‖euclid n (transitiveSkew n*ᵥ v)‖≤‖complexSkew n‖*‖v‖
  have h := Matrix.l2_opNorm_mulVec (complexSkew n) (complexify n v)
  rw [complexSkew_mulVec] at h
  change ‖complexify n (transitiveSkew n*ᵥ v)‖≤‖complexSkew n‖*‖complexify n v‖ at h
  rw [complexify_norm,complexify_norm] at h
  exact h

theorem transitive_norm_upper (hn : 2≤n) : ‖transitiveSkew n‖≤Real.cot (theta n/2) :=
  (realSkew_norm_le_complex n).trans (complexSkew_norm_upper n hn)

theorem transitive_norm_exact (hn : 2≤n) : ‖transitiveSkew n‖=Real.cot (theta n/2) := by
  apply le_antisymm (transitive_norm_upper n hn)
  have h := constrained_norm (cayleyDrift n) (triangularInverse n) (cayley_inverse_right n)
    (cayley_inverse_left n) (euclid n (normalizedProjection n)) (normalized_projection_kernel n hn)
  rw [inverse_skew_transitive] at h
  change ‖euclid n (normalizedProjection n)‖≤‖transitiveSkew n‖*‖euclid n (cayleyDrift n*ᵥ normalizedProjection n)‖ at h
  rw [normalized_projection_norm n hn,normalized_projection_drift n hn] at h
  have ht : 0<Real.tan (theta n/2) := by
    rw [Real.tan_eq_sin_div_cos]
    exact div_pos
      (Real.sin_pos_of_pos_of_lt_pi (by linarith [theta_pos n hn])
        (by linarith [theta_lt_pi n hn,Real.pi_pos]))
      (Real.cos_pos_of_mem_Ioo ⟨by linarith [theta_pos n hn,Real.pi_pos],by linarith [theta_lt_pi n hn]⟩)
  exact (le_of_mul_le_mul_right (by rw [cot_tan n hn]; exact h) ht)

theorem skew_cotangent_bound (hn : 2≤n)
    (K : Matrix (Fin n) (Fin n) ℝ) (hK : Kᵀ= -K) (hentries : ∀ i j, |K i j|≤1) :
    ‖K‖≤Real.cot (theta n/2) :=
  (skew_operator_norm_le_transitive K hK hentries).trans (transitive_norm_upper n hn)

theorem inverse_skew_sharp_realSchur (hn : 2≤n)
    (B T Q : Matrix (Fin n) (Fin n) ℝ) {g : ℝ} (hg : 0<g)
    (hBT : B*T=1) (hTB : T*B=1)
    (hB : (B+Bᵀ).PosSemidef)
    (h1 : Qᵀ*Q=1) (h2 : Q*Qᵀ=1)
    (hT : RealSchurBounds (Qᵀ*T*Q) g)
    (w : EuclideanSpace ℝ (Fin n)) (hw : (B+Bᵀ)*ᵥw=0) :
    (g/Real.cot (theta n/2))*‖w‖ ≤ ‖euclid n (B*ᵥw)‖ := by
  have hc : 0<Real.cot (theta n/2) := by
    rw [Real.cot_eq_cos_div_sin]
    exact div_pos
      (Real.cos_pos_of_mem_Ioo ⟨by linarith [theta_pos n hn,Real.pi_pos],by linarith [theta_lt_pi n hn]⟩)
      (Real.sin_pos_of_pos_of_lt_pi (by linarith [theta_pos n hn])
        (by linarith [theta_lt_pi n hn,Real.pi_pos]))
  exact inverse_skew_orthogonal_bound B T Q hg hc hBT hTB hB h1 h2 hT
    (fun K hK hentries=>skew_cotangent_bound n hn K hK hentries) w hw

theorem root_ratio_eigenvector (hn : 2≤n) (r : ℂ) (hr : r^n= -1) :
    ∃ z : Fin n→ℂ, z≠0 ∧ complexSkew n*ᵥ z=((1+r)/(1-r)) • z := by
  have hr1 : r≠1 := by
    intro h
    rw [h,one_pow] at hr
    norm_num at hr
  have hden : 1-r≠0 := sub_ne_zero.mpr hr1.symm
  let lam := (1+r)/(1-r)
  let z : Fin n→ℂ := fun i=>r^i.val
  let e : Fin n→ℂ := fun i=>(complexSkew n*ᵥ z) i-lam*z i
  have hstep (i : Fin n) (hi : i.val+1<n) : e i=e ⟨i.val+1,hi⟩ := by
    have h := adjacent_row_difference n z i hi
    have hz : z ⟨i.val+1,hi⟩=r*z i := by simp [z,pow_succ']
    have hl : lam*(z i-z ⟨i.val+1,hi⟩)=z i+z ⟨i.val+1,hi⟩ := by
      rw [hz]
      dsimp [lam]
      field_simp
    dsimp [e]
    linear_combination h-hl
  let i0 : Fin n := ⟨0,by omega⟩
  have hconst (k : ℕ) (hk : k<n) : e ⟨k,hk⟩=e i0 := by
    induction k with
    | zero => rfl
    | succ k ih => exact (hstep ⟨k,by omega⟩ hk).symm.trans (ih (by omega))
  have hend : e ⟨n-1,by omega⟩+e i0=0 := by
    have h := end_row_sum n hn z
    have hz : r*z ⟨n-1,by omega⟩= -z i0 := by
      change r*r^(n-1)= -(r^0)
      rw [←pow_succ',show n-1+1=n by omega,hr,pow_zero]
    have hl : lam*(z ⟨n-1,by omega⟩+z i0)=z ⟨n-1,by omega⟩-z i0 := by
      dsimp [lam]
      field_simp
      linear_combination 2*hz
    dsimp [e]
    linear_combination h-hl
  rw [hconst (n-1) (by omega)] at hend
  have h0 : e i0=0 := by linear_combination (1/2:ℂ)*hend
  refine ⟨z,?_,?_⟩
  · intro h
    have hh := congrFun h i0
    change r^0=0 at hh
    norm_num at hh
  · ext i
    have h := hconst i.val i.isLt
    rw [h0] at h
    change (complexSkew n*ᵥ z) i-lam*z i=0 at h
    exact sub_eq_zero.mp h

theorem eigen_lambda_ne_neg_one (hn : 2≤n) {z : Fin n→ℂ} {lam : ℂ} (hz : z≠0)
    (he : complexSkew n*ᵥ z=lam • z) : lam+1≠0 := by
  intro h
  have hl : lam= -1 := by linear_combination h
  have hz0 (i : Fin n) (hi : i.val+1<n) : z i=0 := by
    have h := adjacent_row_difference n z i hi
    rw [he] at h
    change lam*z i-lam*z ⟨i.val+1,hi⟩=z i+z ⟨i.val+1,hi⟩ at h
    rw [hl] at h
    linear_combination (-1/2:ℂ)*h
  have hzlast : z ⟨n-1,by omega⟩=0 := by
    have h := end_row_sum n hn z
    rw [he] at h
    change lam*z ⟨n-1,by omega⟩+lam*z ⟨0,by omega⟩=z ⟨n-1,by omega⟩-z ⟨0,by omega⟩ at h
    rw [hl] at h
    linear_combination (-1/2:ℂ)*h
  apply hz
  ext i
  by_cases hi : i.val+1<n
  · exact hz0 i hi
  · have he : i=⟨n-1,by omega⟩ := by apply Fin.ext; change i.val=n-1; have := i.isLt; omega
    rw [he]
    exact hzlast

theorem transitive_eigenvalue_iff_root (hn : 2≤n) (lam : ℂ) :
    (∃ z : Fin n→ℂ, z≠0 ∧ complexSkew n*ᵥ z=lam • z) ↔
      ∃ r : ℂ, r^n= -1 ∧ lam=(1+r)/(1-r) := by
  constructor
  · rintro ⟨z,hz,he⟩
    have hl := eigen_lambda_ne_neg_one n hn hz he
    let r := (lam-1)/(lam+1)
    have hr : r^n= -1 := eigen_ratio_root n hn hz he hl
    refine ⟨r,hr,?_⟩
    have hden : 1-r≠0 := by
      intro h
      have hh : r=1 := by linear_combination -h
      rw [hh,one_pow] at hr
      norm_num at hr
    apply (eq_div_iff hden).mpr
    dsimp [r]
    field_simp
    ring
  · rintro ⟨r,hr,rfl⟩
    exact root_ratio_eigenvector n hn r hr

end TransitiveSpectrum
end
end GaussianCayley

#print axioms GaussianCayley.phaseSign_sq
#print axioms GaussianCayley.phaseSign_abs
#print axioms GaussianCayley.phaseSign_pos
#print axioms GaussianCayley.slope_order_det
#print axioms GaussianCayley.bilinear_dot
#print axioms GaussianCayley.skew_entry
#print axioms GaussianCayley.bilinear_alternating
#print axioms GaussianCayley.transitive_skew_transpose
#print axioms GaussianCayley.ordered_bilinear_bound
#print axioms GaussianCayley.signed_order
#print axioms GaussianCayley.signed_skew
#print axioms GaussianCayley.signed_entry_bound
#print axioms GaussianCayley.signed_bilinear
#print axioms GaussianCayley.signed_norms
#print axioms GaussianCayley.phase_order_bilinear
#print axioms GaussianCayley.bilinear_inner
#print axioms GaussianCayley.arbitrary_bilinear_bound
#print axioms GaussianCayley.skew_operator_norm_le_transitive
#print axioms GaussianCayley.complexSkew_entry
#print axioms GaussianCayley.adjacent_row_difference
#print axioms GaussianCayley.end_row_sum
#print axioms GaussianCayley.eigen_ratio_root
#print axioms GaussianCayley.negative_root_re_bound
#print axioms GaussianCayley.imaginary_ratio_bound
#print axioms GaussianCayley.hermitianSkew_isHermitian
#print axioms GaussianCayley.hermitian_eigen_bound
#print axioms GaussianCayley.cot_nonneg
#print axioms GaussianCayley.hermitian_norm_upper
#print axioms GaussianCayley.complexSkew_norm_upper
#print axioms GaussianCayley.complexify_norm
#print axioms GaussianCayley.complexSkew_mulVec
#print axioms GaussianCayley.realSkew_norm_le_complex
#print axioms GaussianCayley.transitive_norm_upper
#print axioms GaussianCayley.transitive_norm_exact
#print axioms GaussianCayley.skew_cotangent_bound
#print axioms GaussianCayley.inverse_skew_sharp_realSchur
#print axioms GaussianCayley.root_ratio_eigenvector
#print axioms GaussianCayley.eigen_lambda_ne_neg_one
#print axioms GaussianCayley.transitive_eigenvalue_iff_root
