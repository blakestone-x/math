import Mathlib
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
open Matrix Finset BigOperators
namespace GuCycle
noncomputable def W : Matrix (Fin 3) (Fin 3) ℝ := fun i j => if i.val=j.val then -3 else if (i.val+1)%3=j.val then 1 else 2
noncomputable def x : Fin 3 → ℝ := fun i => if i.val=0 then 1 else if i.val=1 then -1 else 0
noncomputable def y : Fin 3 → ℝ := fun i => if i.val=2 then -2*Real.sqrt 3/3 else Real.sqrt 3/3
noncomputable def b : ℝ := Real.sqrt 3/2
noncomputable def c : ℝ := -9/2
theorem W_positive_rates (i j : Fin 3) (h : i≠j) : 0  <  W i j := by
  fin_cases i <;> fin_cases j <;> norm_num [show (2:ℕ)≠0 by decide,show (2:Fin 3)≠0 by decide,W] at *
theorem W_colsum (j : Fin 3) : (∑ i : Fin 3, W i j)=0 := by
  fin_cases j <;> norm_num [show (2:ℕ)≠0 by decide,show (2:Fin 3)≠0 by decide,W,Fin.sum_univ_three]
theorem W_rowsum (i : Fin 3) : (∑ j : Fin 3, W i j)=0 := by
  fin_cases i <;> norm_num [show (2:ℕ)≠0 by decide,show (2:Fin 3)≠0 by decide,W,Fin.sum_univ_three]
lemma W_one : W.mulVec (fun _ => (1:ℝ))=0 := by
  funext i; simp [Matrix.mulVec,dotProduct,W_rowsum]
lemma W_x : W.mulVec x=c • x+b • y := by
  have h : (Real.sqrt 3)^2=3 := Real.sq_sqrt (by norm_num)
  funext i
  fin_cases i <;> norm_num [show (2:ℕ)≠0 by decide,show (2:Fin 3)≠0 by decide,W,x,y,b,c,Matrix.mulVec,dotProduct,Fin.sum_univ_three] <;> nlinarith
lemma W_y : W.mulVec y=c • y-b • x := by
  funext i
  fin_cases i <;> norm_num [show (2:ℕ)≠0 by decide,show (2:Fin 3)≠0 by decide,W,x,y,b,c,Matrix.mulVec,dotProduct,Fin.sum_univ_three] <;> ring
noncomputable def density (ε t : ℝ) : Fin 3 → ℝ :=
  (fun _ => 1) + (ε*Real.exp (c*t)) • (Real.cos (b*t) • x + Real.sin (b*t) • y)
theorem density_initial (ε : ℝ) : density ε 0=(fun _=>1)+ε • x := by
  simp [density]
lemma density_sum (ε t : ℝ) : (∑ i : Fin 3, density ε t i)=3 := by
  norm_num [show (2:ℕ)≠0 by decide,show (2:Fin 3)≠0 by decide,density,x,y,Fin.sum_univ_three]; ring
theorem density_ode (ε t : ℝ) (i : Fin 3) :
    HasDerivAt (fun u => density ε u i) (W.mulVec (density ε t) i) t := by
  have hC : HasDerivAt (fun u : ℝ => c*u) c t := by simpa using (hasDerivAt_id t).const_mul c
  have hB : HasDerivAt (fun u : ℝ => b*u) b t := by simpa using (hasDerivAt_id t).const_mul b
  have hE := (hC.exp).const_mul ε
  have hCos := hB.cos
  have hSin := hB.sin
  have h := (hE.mul ((hCos.mul_const (x i)).add (hSin.mul_const (y i)))).const_add 1
  convert h using 1
  rw [density, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_add,
      Matrix.mulVec_smul,Matrix.mulVec_smul,W_one,W_x,W_y]
  simp [Pi.add_apply,Pi.sub_apply,Pi.smul_apply,Pi.zero_apply,smul_eq_mul]
  ring
lemma dissipative_square (v : Fin 3 → ℝ) :
    (∑ i : Fin 3, 2*v i*(W.mulVec v i)) =
      -3*((v 0-v 1)^2+(v 1-v 2)^2+(v 2-v 0)^2) := by
  norm_num [show (2:ℕ)≠0 by decide,show (2:Fin 3)≠0 by decide,W,Matrix.mulVec,dotProduct,Fin.sum_univ_three]
  ring
theorem density_unique (ε : ℝ) (g : ℝ → Fin 3 → ℝ)
    (hg : ∀ t i, HasDerivAt (fun u => g u i) (W.mulVec (g t) i) t)
    (h0 : g 0=density ε 0) :
    ∀ t ≥ 0, g t=density ε t := by
  let v : ℝ → Fin 3 → ℝ := fun t => g t-density ε t
  let E : ℝ → ℝ := fun t => ∑ i : Fin 3, (v t i)^2
  have hv : ∀ t i, HasDerivAt (fun u => v u i) (W.mulVec (v t) i) t := by
    intro t i
    have h := (hg t i).sub (density_ode ε t i)
    simpa [v,Matrix.mulVec_sub] using h
  have hE : ∀ t, HasDerivAt E (∑ i : Fin 3, 2*v t i*(W.mulVec (v t) i)) t := by
    intro t
    have hh := ((hv t 0).pow 2).add (((hv t 1).pow 2).add ((hv t 2).pow 2))
    convert hh using 1
    · funext u; simp [E,Fin.sum_univ_three]; ring
    · norm_num [E,Fin.sum_univ_three]; ring
  have hm : Antitone E := by
    apply antitone_of_deriv_nonpos
    · intro t; exact (hE t).differentiableAt
    · intro t
      rw [(hE t).deriv,dissipative_square]
      nlinarith [sq_nonneg (v t 0-v t 1),sq_nonneg (v t 1-v t 2),sq_nonneg (v t 2-v t 0)]
  have hE0 : E 0=0 := by simp [E,v,h0]
  intro t ht
  have hEt : E t ≤ 0 := (hm ht).trans_eq hE0
  funext i
  have hs : (v t i)^2 ≤ E t := by
    exact Finset.single_le_sum (fun j _ => sq_nonneg (v t j)) (Finset.mem_univ i)
  have hz : v t i=0 := by nlinarith
  exact sub_eq_zero.mp hz
noncomputable def star : ℝ := 2*Real.pi/Real.sqrt 3
noncomputable def a : ℝ := Real.exp (c*star)
lemma star_pos : 0  <  star := by unfold star; positivity
lemma a_bounds : 0  <  a ∧ a  <  1 := by
  refine ⟨Real.exp_pos _,?_⟩
  rw [a,← Real.exp_zero]
  apply Real.exp_lt_exp.mpr
  unfold c
  nlinarith [star_pos]
lemma b_star : b*star=Real.pi := by
  unfold b star
  have h : Real.sqrt 3≠0 := by positivity
  field_simp
theorem density_star (ε : ℝ) : density ε star=(fun _=>1)-(a*ε) • x := by
  unfold density
  rw [b_star,Real.cos_pi,Real.sin_pi]
  unfold a
  funext i
  simp
  ring
noncomputable def KL (f g : Fin 3 → ℝ) : ℝ := ∑ i : Fin 3, (f i/3)*Real.log (f i/g i)
noncomputable def gap (f g : Fin 3 → ℝ) : ℝ :=
    KL f (fun _=>1)-KL g (fun _=>1)-KL f g
lemma gap_identity (f g : Fin 3 → ℝ) (hf : ∀ i, 0 < f i) (hg : ∀ i, 0 < g i) :
    gap f g=∑ i : Fin 3, ((f i-g i)/3)*Real.log (g i) := by
  unfold gap KL
  rw [← Finset.sum_sub_distrib,← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [Real.log_div (hf i).ne' (hg i).ne']
  simp
  ring
theorem exact_gap_at_star (ε : ℝ) (he : 0 < ε) (he1 : ε < 1) :
    gap (density ε 0) (density ε star)=
      ((1+a)*ε/3)*Real.log ((1-a*ε)/(1+a*ε)) := by
  have hA := a_bounds
  have hp : 0 < 1-a*ε := by nlinarith [mul_pos (sub_pos.mpr hA.2) he]
  have hq : 0 < 1+a*ε := add_pos zero_lt_one (mul_pos hA.1 he)
  rw [gap_identity]
  · rw [density_initial,density_star]
    simp [x,Fin.sum_univ_three,Real.log_div hp.ne' hq.ne']
    ring
  · intro i
    rw [density_initial]
    fin_cases i <;> norm_num [x] <;> linarith
  · intro i
    rw [density_star]
    fin_cases i <;> norm_num [x] <;> linarith
theorem explicit_counterexample (ε : ℝ) (he : 0 < ε) (he1 : ε < 1) :
    gap (density ε 0) (density ε star) < 0 := by
  rw [exact_gap_at_star ε he he1]
  have hA := a_bounds
  have hp : 0 < 1-a*ε := by nlinarith [mul_pos (sub_pos.mpr hA.2) he]
  have hq : 0 < 1+a*ε := add_pos zero_lt_one (mul_pos hA.1 he)
  have hlt : (1-a*ε)/(1+a*ε) < 1 := by
    apply (div_lt_iff₀ hq).mpr
    nlinarith [mul_pos hA.1 he]
  exact mul_neg_of_pos_of_neg (div_pos (mul_pos (add_pos zero_lt_one hA.1) he) (by norm_num)) (Real.log_neg (div_pos hp hq) hlt)
#print axioms W_positive_rates
#print axioms W_colsum
#print axioms W_rowsum
#print axioms density_sum
#print axioms density_ode
#print axioms density_unique
#print axioms star_pos
#print axioms a_bounds
#print axioms density_star
#print axioms gap_identity
#print axioms exact_gap_at_star
#print axioms explicit_counterexample
end GuCycle

namespace GuCycle
open Matrix Finset BigOperators
noncomputable def stationary : Fin 3 → ℝ := fun _ => 1/3
noncomputable def probability (ε t : ℝ) : Fin 3 → ℝ := (1/3:ℝ) • density ε t
theorem stationary_exact :
    (∀ i, 0 < stationary i) ∧ (∑ i, stationary i)=1 ∧ W.mulVec stationary=0 := by
  refine ⟨fun _ => by norm_num [stationary],by norm_num [stationary,Fin.sum_univ_three],?_⟩
  have h : stationary=(1/3:ℝ) • (fun _ : Fin 3 => (1:ℝ)) := by funext i; simp [stationary]
  rw [h,Matrix.mulVec_smul,W_one,smul_zero]
theorem probability_sum (ε t : ℝ) : (∑ i, probability ε t i)=1 := by
  unfold probability
  simp only [Pi.smul_apply,smul_eq_mul,← Finset.mul_sum,density_sum]
  norm_num
theorem probability_ode (ε t : ℝ) (i : Fin 3) :
    HasDerivAt (fun u => probability ε u i) (W.mulVec (probability ε t) i) t := by
  simpa [probability,Matrix.mulVec_smul] using (density_ode ε t i).const_mul (1/3:ℝ)
theorem probability_unique (ε : ℝ) (g : ℝ → Fin 3 → ℝ)
    (hg : ∀ t i, HasDerivAt (fun u => g u i) (W.mulVec (g t) i) t)
    (h0 : g 0=probability ε 0) :
    ∀ t ≥ 0, g t=probability ε t := by
  let h : ℝ → Fin 3 → ℝ := fun t => (3:ℝ) • g t
  have hh : ∀ t i, HasDerivAt (fun u => h u i) (W.mulVec (h t) i) t := by
    intro t i
    simpa [h,Matrix.mulVec_smul] using (hg t i).const_mul 3
  have hh0 : h 0=density ε 0 := by
    unfold h
    rw [h0,probability,smul_smul]
    norm_num
  intro t ht
  have he := density_unique ε h hh hh0 t ht
  funext i
  have he' := congrFun he i
  simp only [h,Pi.smul_apply,smul_eq_mul] at he'
  simp [probability]
  linarith
theorem probability_endpoint_positive (ε : ℝ) (he : 0 < ε) (he1 : ε < 1) :
    (∀ i, 0 < probability ε 0 i) ∧ (∀ i, 0 < probability ε star i) := by
  have hA := a_bounds
  have hp : 0 < 1-a*ε := by nlinarith [mul_pos (sub_pos.mpr hA.2) he]
  have hq : 0 < 1+a*ε := add_pos zero_lt_one (mul_pos hA.1 he)
  constructor
  · intro i
    rw [probability,density_initial]
    fin_cases i <;> norm_num [x] <;> linarith
  · intro i
    rw [probability,density_star]
    fin_cases i <;> norm_num [x] <;> linarith
noncomputable def relEntropy (p q : Fin 3 → ℝ) : ℝ := ∑ i : Fin 3, p i*Real.log (p i/q i)
lemma KL_probability (f g : Fin 3 → ℝ) :
    relEntropy ((1/3:ℝ) • f) ((1/3:ℝ) • g)=KL f g := by
  unfold relEntropy KL
  apply Finset.sum_congr rfl
  intro i _
  simp only [Pi.smul_apply,smul_eq_mul]
  rw [mul_div_mul_left _ _ (by norm_num : (1/3:ℝ)≠0)]
  ring
theorem gu_conjecture11_false (ε : ℝ) (he : 0 < ε) (he1 : ε < 1) :
    relEntropy (probability ε 0) stationary - relEntropy (probability ε star) stationary <
      relEntropy (probability ε 0) (probability ε star) := by
  have h : stationary=(1/3:ℝ) • (fun _ : Fin 3 => (1:ℝ)) := by funext i; simp [stationary]
  rw [h,probability,probability,KL_probability,KL_probability,KL_probability]
  have hh := explicit_counterexample ε he he1
  unfold gap at hh
  linarith
#print axioms stationary_exact
#print axioms probability_sum
#print axioms probability_ode
#print axioms probability_unique
#print axioms probability_endpoint_positive
#print axioms gu_conjecture11_false
end GuCycle
