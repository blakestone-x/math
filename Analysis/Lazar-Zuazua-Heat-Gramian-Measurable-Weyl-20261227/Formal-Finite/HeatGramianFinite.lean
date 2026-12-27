import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Tactic

noncomputable section
open Finset Set MeasureTheory
open scoped BigOperators
namespace HeatGramianFinite

abbrev Vec (I : Type*) := I→ℝ
def dot {I : Type*} [Fintype I] (u v : Vec I) : ℝ := ∑ i,u i*v i
def sqnorm {I : Type*} [Fintype I] (u : Vec I) : ℝ := ∑ i,(u i)^2
def energy {I : Type*} [Fintype I] (rate u : Vec I) : ℝ := ∑ i,rate i*(u i)^2

def heat {I : Type*} (rate : Vec I) (t : ℝ) (u : Vec I) : Vec I :=
  fun i=>Real.exp (-t*rate i)*u i

def applyP {I : Type*} [Fintype I] (P : I→I→ℝ) (u : Vec I) : Vec I :=
  fun i=>∑ j,P i j*u j

def gram {I : Type*} [Fintype I] (P : I→I→ℝ) (rate : Vec I) (T : ℝ) (u : Vec I) : ℝ :=
  ∫ t in 0..T,sqnorm (applyP P (heat rate t u))

theorem dot_self {I : Type*} [Fintype I] (u : Vec I) : dot u u=sqnorm u := by
  simp [dot,sqnorm,pow_two]

theorem dot_cauchy {I : Type*} [Fintype I] (u v : Vec I) :
    (dot u v)^2≤sqnorm u*sqnorm v := by
  exact sum_mul_sq_le_sq_mul_sq univ u v

theorem sqnorm_nonneg {I : Type*} [Fintype I] (u : Vec I) : 0≤sqnorm u :=
  sum_nonneg (fun _ _=>sq_nonneg _)

theorem dot_P_sym {I : Type*} [Fintype I] (P : I→I→ℝ)
    (hP : ∀ i j,P i j=P j i) (u v : Vec I) :
    dot u (applyP P v)=dot (applyP P u) v := by
  unfold dot applyP
  simp_rw [mul_sum,sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  intro j hj
  rw [hP j i]
  ring

theorem spectral_jensen {I : Type*} [Fintype I] (rate u : Vec I) (t : ℝ)
    (hu : 0<sqnorm u) :
    sqnorm u*Real.exp (-t*energy rate u/sqnorm u)≤dot u (heat rate t u) := by
  let w := fun i=>(u i)^2/sqnorm u
  have hw0 : ∀ i∈(univ:Finset I),0≤w i := fun _ _=>div_nonneg (sq_nonneg _) hu.le
  have hw1 : ∑ i,w i=1 := by
    unfold w
    rw [← sum_div,← sqnorm,div_self (ne_of_gt hu)]
  have hJ := convexOn_exp.map_sum_le hw0 hw1 (fun i hi=>Set.mem_univ (-t*rate i))
  simp only [smul_eq_mul] at hJ
  have hMean : (∑ i,w i*(-t*rate i))=-t*energy rate u/sqnorm u := by
    unfold w energy
    rw [mul_sum,Finset.sum_div]
    apply sum_congr rfl
    intro i hi
    ring
  rw [hMean] at hJ
  have hRight : (∑ i,w i*Real.exp (-t*rate i))=dot u (heat rate t u)/sqnorm u := by
    unfold dot heat w
    rw [Finset.sum_div]
    apply sum_congr rfl
    intro i hi
    ring
  rw [hRight] at hJ
  have h := (le_div_iff₀ hu).mp hJ
  linarith

theorem observation_pointwise {I : Type*} [Fintype I] (P : I→I→ℝ)
    (hP : ∀ i j,P i j=P j i) (rate u : Vec I) (hu : 0<sqnorm u)
    (hsupp : applyP P u=u) (L t : ℝ) (ht : 0≤t)
    (henergy : energy rate u≤L*sqnorm u) :
    sqnorm u*Real.exp (-2*L*t)≤sqnorm (applyP P (heat rate t u)) := by
  have hr : energy rate u/sqnorm u≤L := (div_le_iff₀ hu).2 henergy
  have he : Real.exp (-t*L) ≤ Real.exp (-t*energy rate u/sqnorm u) := by
    apply Real.exp_le_exp.mpr
    rw [mul_div_assoc]
    nlinarith [mul_nonneg ht (sub_nonneg.mpr hr)]
  have hL := (mul_le_mul_of_nonneg_left he hu.le).trans (spectral_jensen rate u t hu)
  have hp := dot_cauchy u (applyP P (heat rate t u))
  rw [dot_P_sym P hP,hsupp] at hp
  have hnonneg : 0≤sqnorm u*Real.exp (-t*L) := by positivity
  have hsq := pow_le_pow_left₀ hnonneg hL 2
  have hc : (sqnorm u*Real.exp (-t*L))^2 ≤ sqnorm u*sqnorm (applyP P (heat rate t u)) := hsq.trans hp
  apply (le_of_mul_le_mul_left _ hu)
  -- cancel one factor via explicit exponential square
  have heq : (Real.exp (-t*L))^2=Real.exp (-2*L*t) := by
    rw [pow_two,← Real.exp_add]
    congr 1; ring
  rw [mul_pow,heq] at hc
  nlinarith

theorem heat_kernel_integral (L T : ℝ) (hL : 0<L) :
    (∫ t in 0..T,Real.exp (-2*L*t))=(1-Real.exp (-2*L*T))/(2*L) := by
  let F := fun t : ℝ => -(Real.exp (-2*L*t))/(2*L)
  have hF (t : ℝ) : HasDerivAt F (Real.exp (-2*L*t)) t := by
    have h : HasDerivAt (fun t : ℝ=>-2*L*t) (-2*L) t := by
      simpa using (hasDerivAt_id t).const_mul (-2*L)
    convert (((Real.hasDerivAt_exp _).comp t h).neg).div_const (2*L) using 1
    field_simp [ne_of_gt hL]
  have hC : Continuous (fun t : ℝ=>Real.exp (-2*L*t)) := by fun_prop
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x hx=>hF x) (hC.intervalIntegrable _ _)]
  unfold F
  rw [mul_zero,Real.exp_zero]
  ring

theorem finite_time_lower {I : Type*} [Fintype I] (P : I→I→ℝ)
    (hP : ∀ i j,P i j=P j i) (rate u : Vec I) (hu : 0<sqnorm u)
    (hsupp : applyP P u=u) (L T : ℝ) (hL : 0<L) (hT : 0≤T)
    (henergy : energy rate u≤L*sqnorm u) :
    sqnorm u*(1-Real.exp (-2*L*T))/(2*L)≤gram P rate T u := by
  have hcont : Continuous (fun t => sqnorm (applyP P (heat rate t u))) := by
    unfold sqnorm applyP heat
    fun_prop
  have hcont' : Continuous (fun t : ℝ => sqnorm u*Real.exp (-2*L*t)) := by fun_prop
  have h := intervalIntegral.integral_mono_on (μ:=volume) hT (hcont'.intervalIntegrable _ _) (hcont.intervalIntegrable _ _)
    (fun t ht=>observation_pointwise P hP rate u hu hsupp L t ht.1 henergy)
  rw [intervalIntegral.integral_const_mul,heat_kernel_integral _ _ hL] at h
  unfold gram
  simpa [mul_div_assoc] using h

#print axioms dot_P_sym
#print axioms spectral_jensen
#print axioms observation_pointwise
#print axioms heat_kernel_integral
#print axioms finite_time_lower

def observationGram {I : Type*} [Fintype I] (P : I→I→ℝ) (i j : I) : ℝ :=
  ∑ k,P k i*P k j

def gramMatrix {I : Type*} [Fintype I] (P : I→I→ℝ) (rate : Vec I) (T : ℝ) (i j : I) : ℝ :=
  observationGram P i j*(1-Real.exp (-(rate i+rate j)*T))/(rate i+rate j)

theorem observation_expand {I : Type*} [Fintype I] (P : I→I→ℝ)
    (rate u : Vec I) (t : ℝ) :
    sqnorm (applyP P (heat rate t u)) =
      ∑ i,∑ j,observationGram P i j*u i*u j*Real.exp (-(rate i+rate j)*t) := by
  unfold sqnorm applyP heat observationGram
  simp_rw [pow_two,sum_mul,mul_sum]
  -- factor the two summations and reorder the triple index
  have hSwap (k : I) :
      (∑ i,∑ j,P k i*(Real.exp (-t*rate i)*u i)*(P k j*(Real.exp (-t*rate j)*u j))) =
      ∑ i,∑ j,P k i*P k j*u i*u j*Real.exp (-(rate i+rate j)*t) := by
    apply sum_congr rfl
    intro i hi
    apply sum_congr rfl
    intro j hj
    rw [show -(rate i+rate j)*t=(-t*rate i)+(-t*rate j) by ring,Real.exp_add]
    ring
  simp_rw [hSwap]
  rw [sum_comm]
  apply sum_congr rfl
  intro i hi
  rw [sum_comm]

theorem gram_matrix_exact {I : Type*} [Fintype I] (P : I→I→ℝ) (rate u : Vec I)
    (hrate : ∀ i,0<rate i) (T : ℝ) :
    gram P rate T u=dot u (applyP (gramMatrix P rate T) u) := by
  unfold gram
  simp_rw [observation_expand]
  have hcont (i j : I) : Continuous (fun t : ℝ=>observationGram P i j*u i*u j*Real.exp (-(rate i+rate j)*t)) := by fun_prop
  have hcont2 (i : I) : Continuous (fun t : ℝ=>∑ j,observationGram P i j*u i*u j*Real.exp (-(rate i+rate j)*t)) := by fun_prop
  rw [intervalIntegral.integral_finset_sum (s:=univ) (fun i hi=>(hcont2 i).intervalIntegrable _ _)]
  simp_rw [intervalIntegral.integral_finset_sum (s:=univ) (fun j hj=>(hcont _ j).intervalIntegrable _ _),
    intervalIntegral.integral_const_mul]
  unfold dot applyP gramMatrix
  simp_rw [mul_sum]
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  intro j hj
  have hL : 0<(rate i+rate j)/2 := by linarith [hrate i,hrate j]
  have h := heat_kernel_integral ((rate i+rate j)/2) T hL
  rw [show -2*((rate i+rate j)/2)=-(rate i+rate j) by ring,
      show 2*((rate i+rate j)/2)=rate i+rate j by ring] at h
  rw [h]
  ring

theorem projection_contraction {I : Type*} [Fintype I] (P : I→I→ℝ)
    (hP : ∀ i j,P i j=P j i)
    (hIdem : ∀ u : Vec I, applyP P (applyP P u)=applyP P u)
    (u : Vec I) : sqnorm (applyP P u)≤sqnorm u := by
  have h := dot_cauchy (applyP P u) u
  have hd : dot (applyP P u) u = sqnorm (applyP P u) := by
    rw [← dot_self]
    have hh := dot_P_sym P hP (applyP P u) u
    rw [hIdem] at hh
    exact hh.symm
  rw [hd] at h
  by_cases hz : sqnorm (applyP P u)=0
  · rw [hz]; exact sqnorm_nonneg u
  · have hp : 0<sqnorm (applyP P u) := lt_of_le_of_ne (sqnorm_nonneg _) (Ne.symm hz)
    nlinarith [mul_nonneg (sqnorm_nonneg u) hp.le]

theorem heat_sqnorm_upper {I : Type*} [Fintype I] (rate u : Vec I)
    (L t : ℝ) (hr : ∀ i,L≤rate i) (ht : 0≤t) :
    sqnorm (heat rate t u)≤sqnorm u*Real.exp (-2*L*t) := by
  unfold sqnorm heat
  rw [sum_mul]
  apply sum_le_sum
  intro i hi
  have he : Real.exp (-2*rate i*t)≤Real.exp (-2*L*t) := by
    exact Real.exp_le_exp.mpr (by nlinarith [mul_nonneg ht (sub_nonneg.mpr (hr i))])
  rw [mul_pow,pow_two (Real.exp (-t*rate i)),← Real.exp_add,
    show (-t*rate i)+(-t*rate i)=-2*rate i*t by ring,mul_comm]
  exact mul_le_mul_of_nonneg_left he (sq_nonneg _)

theorem finite_time_upper {I : Type*} [Fintype I] (P : I→I→ℝ)
    (hP : ∀ i j,P i j=P j i)
    (hIdem : ∀ u : Vec I, applyP P (applyP P u)=applyP P u)
    (rate u : Vec I) (L T : ℝ) (hL : 0<L) (hr : ∀ i,L≤rate i) (hT : 0≤T) :
    gram P rate T u≤sqnorm u*(1-Real.exp (-2*L*T))/(2*L) := by
  have hcont : Continuous (fun t => sqnorm (applyP P (heat rate t u))) := by
    unfold sqnorm applyP heat; fun_prop
  have hcont' : Continuous (fun t : ℝ => sqnorm u*Real.exp (-2*L*t)) := by fun_prop
  have h := intervalIntegral.integral_mono_on (μ:=volume) hT (hcont.intervalIntegrable _ _) (hcont'.intervalIntegrable _ _)
    (fun t ht=>(projection_contraction P hP hIdem (heat rate t u)).trans (heat_sqnorm_upper rate u L t hr ht.1))
  rw [intervalIntegral.integral_const_mul,heat_kernel_integral _ _ hL] at h
  unfold gram
  simpa [mul_div_assoc] using h

#print axioms observation_expand
#print axioms gram_matrix_exact
#print axioms projection_contraction
#print axioms finite_time_upper

theorem sqnorm_pos {I : Type*} [Fintype I] (u : Vec I) (hu : u≠0) : 0<sqnorm u := by
  classical
  obtain ⟨i,hi⟩ : ∃ i,u i≠0 := by
    by_contra! h
    apply hu
    ext i; exact h i
  have hle : (u i)^2≤sqnorm u := single_le_sum (f:=fun i =>(u i)^2) (fun _ _=>sq_nonneg _) (mem_univ i)
  exact (sq_pos_of_ne_zero hi).trans_le hle

def dotLin {I : Type*} [Fintype I] (v : Vec I) : Vec I →ₗ[ℝ] ℝ where
  toFun u := dot v u
  map_add' u w := by
    unfold dot
    simp_rw [Pi.add_apply,mul_add,sum_add_distrib]
  map_smul' c u := by
    simp only [RingHom.id_apply,smul_eq_mul]
    unfold dot
    rw [mul_sum]
    apply sum_congr rfl
    intro i hi
    simp [Pi.smul_apply,smul_eq_mul]
    ring

def coordLin {I : Type*} [Fintype I] {N : ℕ}
    (E : Submodule ℝ (Vec I)) (e : Fin N→Vec I) (k : Fin N) :
    E →ₗ[ℝ] (Fin k.val→ℝ) where
  toFun u j := dotLin (e ⟨j.val,lt_trans j.isLt k.isLt⟩) u.1
  map_add' u v := by ext j; exact map_add _ _ _
  map_smul' c u := by ext j; exact map_smul _ _ _

theorem dim_orthogonal_vector {I : Type*} [Fintype I] {N : ℕ}
    (E : Submodule ℝ (Vec I)) (e : Fin N→Vec I) (k : Fin N)
    (hdim : k.val<Module.finrank ℝ E) :
    ∃ u : Vec I,u∈E ∧ u≠0 ∧ ∀ j : Fin N,j<k→dot (e j) u=0 := by
  classical
  let F := coordLin E e k
  have hnot : ¬Function.Injective F := by
    intro hinj
    have hdim' := LinearMap.finrank_le_finrank_of_injective hinj
    simp at hdim'
    omega
  obtain ⟨a,b,hab,hne⟩ := Function.not_injective_iff.mp hnot
  have hz : F (a-b)=0 := by rw [map_sub,hab,sub_self]
  let u := a-b
  have hune : u≠0 := sub_ne_zero.mpr hne
  refine ⟨u.1,u.2,?_ ,?_⟩
  · intro h
    exact hune (Subtype.ext h)
  · intro j hj
    have hzero := congrFun hz (⟨j.val,hj⟩ : Fin k.val)
    exact hzero

theorem sqnorm_add {I : Type*} [Fintype I] (u v : Vec I) :
    sqnorm (u+v)=sqnorm u+sqnorm v+2*dot u v := by
  unfold sqnorm dot
  rw [← sum_add_distrib,mul_sum,← sum_add_distrib]
  apply sum_congr rfl
  intro i hi
  simp [Pi.add_apply]
  ring

theorem parseval_cross {I : Type*} [Fintype I] {N : ℕ} (e : Fin N→Vec I)
    (hparse : ∀ u : Vec I,sqnorm u=∑ j,(dot (e j) u)^2) (u v : Vec I) :
    dot u v=∑ j,dot (e j) u*dot (e j) v := by
  have h := hparse (u+v)
  rw [sqnorm_add,hparse u,hparse v] at h
  have hd (j : Fin N) : dot (e j) (u+v)=dot (e j) u+dot (e j) v := map_add (dotLin (e j)) u v
  simp_rw [hd] at h
  have he : (∑ j,(dot (e j) u+dot (e j) v)^2) =
      (∑ j,(dot (e j) u)^2)+(∑ j,(dot (e j) v)^2)+2*(∑ j,dot (e j) u*dot (e j) v) := by
    rw [← sum_add_distrib,mul_sum,← sum_add_distrib]
    apply sum_congr rfl; intro j hj; ring
  rw [he] at h
  linarith

theorem gramMatrix_sym {I : Type*} [Fintype I] (P : I→I→ℝ) (rate : Vec I) (T : ℝ) :
    ∀ i j,gramMatrix P rate T i j=gramMatrix P rate T j i := by
  intro i j
  unfold gramMatrix observationGram
  rw [add_comm (rate i) (rate j)]
  congr 2
  apply sum_congr rfl
  intro k hk
  ring

theorem gram_spectral_expansion {I : Type*} [Fintype I] {N : ℕ}
    (P : I→I→ℝ) (rate : Vec I) (T : ℝ) (hrate : ∀ i,0<rate i)
    (e : Fin N→Vec I) (mu : Fin N→ℝ)
    (hparse : ∀ u : Vec I,sqnorm u=∑ j,(dot (e j) u)^2)
    (heigen : ∀ j,applyP (gramMatrix P rate T) (e j)=mu j • e j)
    (u : Vec I) : gram P rate T u=∑ j,mu j*(dot (e j) u)^2 := by
  rw [gram_matrix_exact P rate u hrate,parseval_cross e hparse]
  apply sum_congr rfl
  intro j hj
  rw [dot_P_sym _ (gramMatrix_sym P rate T),heigen j]
  have hd : dot (mu j • e j) u=mu j*dot (e j) u := by
    unfold dot
    rw [mul_sum]
    apply sum_congr rfl
    intro i hi
    simp [Pi.smul_apply,smul_eq_mul]
    ring
  rw [hd]
  ring

/-- Genuine finite min–max bridge for an eigensystem of the actual
    heat Gramian matrix, not a statement about an arbitrary sequence. -/
theorem finite_index_lower {I : Type*} [Fintype I] {N : ℕ}
    (P : I→I→ℝ) (hP : ∀ i j,P i j=P j i)
    (rate : Vec I) (hrate : ∀ i,0<rate i) (L T : ℝ)
    (hL : 0<L) (hT : 0≤T) (E : Submodule ℝ (Vec I))
    (hsupp : ∀ u∈E,applyP P u=u)
    (henergy : ∀ u∈E,energy rate u≤L*sqnorm u)
    (e : Fin N→Vec I) (mu : Fin N→ℝ) (k : Fin N)
    (hdim : k.val<Module.finrank ℝ E)
    (hparse : ∀ u : Vec I,sqnorm u=∑ j,(dot (e j) u)^2)
    (heigen : ∀ j,applyP (gramMatrix P rate T) (e j)=mu j • e j)
    (hsorted : Antitone mu) :
    (1-Real.exp (-2*L*T))/(2*L)≤mu k := by
  obtain ⟨u,hu,hune,horth⟩ := dim_orthogonal_vector E e k hdim
  have hn : 0<sqnorm u := sqnorm_pos u hune
  have hl := finite_time_lower P hP rate u hn (hsupp u hu) L T hL hT (henergy u hu)
  have hup : gram P rate T u≤mu k*sqnorm u := by
    rw [gram_spectral_expansion P rate T hrate e mu hparse heigen,hparse u,mul_sum]
    apply sum_le_sum
    intro j hj
    by_cases h : j<k
    · rw [horth j h]
      simp
    · exact mul_le_mul_of_nonneg_right (hsorted (le_of_not_gt h)) (sq_nonneg _)
  have h' : sqnorm u*((1-Real.exp (-2*L*T))/(2*L))≤sqnorm u*mu k := by
    rw [← mul_div_assoc]
    simpa [mul_comm (mu k)] using hl.trans hup
  exact le_of_mul_le_mul_left h' hn

#print axioms sqnorm_pos
#print axioms dim_orthogonal_vector
#print axioms parseval_cross
#print axioms gram_spectral_expansion
#print axioms finite_index_lower

theorem gram_hermitian {I : Type*} [Fintype I] (P : I→I→ℝ) (rate : Vec I) (T : ℝ) :
    Matrix.IsHermitian (gramMatrix P rate T : Matrix I I ℝ) := by
  apply Matrix.IsHermitian.ext
  intro i j
  simpa using gramMatrix_sym P rate T j i

theorem basis_parseval {I : Type*} [Fintype I] (b : OrthonormalBasis I ℝ (EuclideanSpace ℝ I))
    (u : Vec I) : sqnorm u=∑ j,(dot (fun i=>b j i) u)^2 := by
  have h := b.sum_sq_norm_inner_right (WithLp.toLp 2 u : EuclideanSpace ℝ I)
  rw [EuclideanSpace.real_norm_sq_eq] at h
  have he (j : I) : ‖inner ℝ (b j) (WithLp.toLp 2 u : EuclideanSpace ℝ I)‖^2 =
      (dot (fun i=>b j i) u)^2 := by
    change ‖dotProduct u (star (fun i=>b j i))‖^2=(dot (fun i=>b j i) u)^2
    simp [dot,dotProduct,mul_comm,Real.norm_eq_abs,sq_abs]
  simp_rw [he] at h
  exact h.symm

theorem true_finite_index_lower {I : Type*} [Fintype I] [DecidableEq I]
    (P : I→I→ℝ) (hP : ∀ i j,P i j=P j i)
    (rate : Vec I) (hrate : ∀ i,0<rate i) (L T : ℝ)
    (hL : 0<L) (hT : 0≤T) (E : Submodule ℝ (Vec I))
    (hsupp : ∀ u∈E,applyP P u=u)
    (henergy : ∀ u∈E,energy rate u≤L*sqnorm u)
    (k : Fin (Fintype.card I)) (hdim : k.val<Module.finrank ℝ E) :
    (1-Real.exp (-2*L*T))/(2*L)≤(gram_hermitian P rate T).eigenvalues₀ k := by
  let A : Matrix I I ℝ := gramMatrix P rate T
  let hA : A.IsHermitian := gram_hermitian P rate T
  let s : Fin (Fintype.card I) ≃ I := Fintype.equivOfCardEq (Fintype.card_fin _)
  let e : Fin (Fintype.card I)→Vec I := fun j i=>hA.eigenvectorBasis (s j) i
  let mu := hA.eigenvalues₀
  have hparse (u : Vec I) : sqnorm u=∑ j,(dot (e j) u)^2 := by
    rw [basis_parseval hA.eigenvectorBasis u]
    exact (Equiv.sum_comp s (fun i=>(dot (fun j=>hA.eigenvectorBasis i j) u)^2)).symm
  have heigen (j : Fin (Fintype.card I)) : applyP (gramMatrix P rate T) (e j)=mu j • e j := by
    have h := hA.mulVec_eigenvectorBasis (s j)
    change applyP (gramMatrix P rate T) (e j) = hA.eigenvalues (s j) • e j at h
    exact h.trans (by unfold Matrix.IsHermitian.eigenvalues mu s; simp)
  exact finite_index_lower P hP rate hrate L T hL hT E hsupp henergy e mu k hdim hparse heigen
    hA.eigenvalues₀_antitone

#print axioms gram_hermitian
#print axioms basis_parseval
#print axioms true_finite_index_lower
end HeatGramianFinite
