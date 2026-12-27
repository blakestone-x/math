import Mathlib.Probability.Distributions.Poisson.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic

noncomputable section
open MeasureTheory ProbabilityTheory Finset
open scoped BigOperators NNReal
namespace GoodTuringFinite

def b (x : ℝ≥0) (r : ℕ) : ℝ :=
  Real.exp (-(x:ℝ))*(x:ℝ)^r/(r.factorial:ℝ)

def f (r : ℕ) (x : ℝ≥0) (j : ℕ) : ℝ :=
  if j=r+1 then (r+1:ℕ) else if j=r then -(x:ℝ) else 0

def Ef (x : ℝ≥0) (g : ℕ→ℝ) : ℝ := ∫ j, g j ∂poissonMeasure x

theorem balance (x : ℝ≥0) (r : ℕ) :
    ((r+1:ℕ):ℝ)*b x (r+1)=(x:ℝ)*b x r := by
  unfold b
  rw [pow_succ,Nat.factorial_succ,Nat.cast_mul]
  field_simp

theorem ef_two_support (x : ℝ≥0) (g : ℕ→ℝ) (r : ℕ)
    (hg : ∀ j, j≠r → j≠r+1 → g j=0) :
    Ef x g=b x r*g r+b x (r+1)*g (r+1) := by
  unfold Ef
  rw [integral_poissonMeasure]
  change (∑' j, b x j*g j)=_
  rw [tsum_eq_sum (s:={r,r+1})]
  · rw [sum_insert (by simp),sum_singleton]
  · intro j hj
    simp only [mem_insert,mem_singleton,not_or] at hj
    rw [hg j hj.1 hj.2,mul_zero]

theorem f_mean (x : ℝ≥0) (r : ℕ) :
    Ef x (f r x)=0 := by
  rw [ef_two_support x _ r (by intro j h1 h2; simp [f,h1,h2])]
  simp [f]
  have h := balance x r
  push_cast at h
  linear_combination h
  
theorem f_square (x : ℝ≥0) (r : ℕ) :
    Ef x (fun j => (f r x j)^2)=(x:ℝ)*b x r*((r:ℝ)+1+(x:ℝ)) := by
  rw [ef_two_support x _ r (by intro j h1 h2; simp [f,h1,h2])]
  simp [f]
  have h := balance x r
  push_cast at h
  linear_combination (r+1:ℝ)*h

theorem f_count (x : ℝ≥0) (r : ℕ) :
    Ef x (fun j => f r x j*(j:ℝ))=(x:ℝ)*b x r := by
  rw [ef_two_support x _ r (by intro j h1 h2; simp [f,h1,h2])]
  simp [f]
  have h := balance x r
  push_cast at h
  linear_combination (r+1:ℝ)*h

theorem f_cross (x : ℝ≥0) (r s : ℕ) (hrs : r<s) :
    Ef x (fun j=>f r x j*f s x j) =
      if s=r+1 then -(x:ℝ)^2*b x r else 0 := by
  rw [ef_two_support x _ r (by intro j h1 h2; simp [f,h1,h2])]
  have h1 : r≠s := ne_of_lt hrs
  have h2 : r≠s+1 := by omega
  have h3 : r+1≠s+1 := by omega
  by_cases hh : s=r+1
  · subst s
    simp [f,h2]
    have h := balance x r
    push_cast at h
    linear_combination (x:ℝ)*h
  · have h4 : r+1≠s := Ne.symm hh
    simp [f,h1,h2,h4,hh]

#print axioms balance
#print axioms f_mean
#print axioms f_square
#print axioms f_count
#print axioms f_cross


theorem b_nonneg (x : ℝ≥0) (r : ℕ) : 0≤b x r := by unfold b; positivity

theorem mass_sum (x : ℝ≥0) : (∑' j,b x j)=1 := (hasSum_one_poissonMeasure x).tsum_eq

theorem mass_summable (x : ℝ≥0) : Summable (b x) := (hasSum_one_poissonMeasure x).summable

theorem count_weight (x : ℝ≥0) (j : ℕ) :
    b x (j+1)*((j+1:ℕ):ℝ) = (x:ℝ)*b x j := by
  rw [mul_comm, balance]

theorem count_summable (x : ℝ≥0) : Summable (fun j => b x j*(j:ℝ)) := by
  apply (summable_nat_add_iff 1).1
  simpa only [count_weight] using (mass_summable x).mul_left (x:ℝ)

theorem count_mean (x : ℝ≥0) : Ef x (fun j=>(j:ℝ))=(x:ℝ) := by
  unfold Ef
  rw [integral_poissonMeasure]
  change (∑' j,b x j*(j:ℝ))=_
  rw [(count_summable x).tsum_eq_zero_add]
  simp only [Nat.cast_zero,mul_zero,zero_add,count_weight,tsum_mul_left,mass_sum,mul_one]

theorem count_sq_weight (x : ℝ≥0) (j : ℕ) :
    b x (j+1)*(((j+1:ℕ):ℝ)^2) = (x:ℝ)*(b x j*(j:ℝ))+(x:ℝ)*b x j := by
  calc
    _ = (b x (j+1)*((j+1:ℕ):ℝ))*((j+1:ℕ):ℝ) := by ring
    _ = _ := by rw [count_weight]; push_cast; ring

theorem count_sq_summable (x : ℝ≥0) : Summable (fun j=>b x j*(j:ℝ)^2) := by
  apply (summable_nat_add_iff 1).1
  simpa only [count_sq_weight] using ((count_summable x).mul_left (x:ℝ)).add ((mass_summable x).mul_left (x:ℝ))

theorem count_square (x : ℝ≥0) : Ef x (fun j=>(j:ℝ)^2)=(x:ℝ)^2+(x:ℝ) := by
  unfold Ef
  rw [integral_poissonMeasure]
  change (∑' j,b x j*(j:ℝ)^2)=_
  rw [(count_sq_summable x).tsum_eq_zero_add]
  simp only [Nat.cast_zero,zero_pow (by decide : 2≠0),mul_zero,zero_add,count_sq_weight]
  rw [Summable.tsum_add ((count_summable x).mul_left _) ((mass_summable x).mul_left _),
    tsum_mul_left,tsum_mul_left,mass_sum,mul_one]
  have h := count_mean x
  unfold Ef at h
  rw [integral_poissonMeasure] at h
  change (∑' j,b x j*(j:ℝ))=(x:ℝ) at h
  rw [h,pow_two]

theorem finite_support_integrable (x : ℝ≥0) (g : ℕ→ℝ) (r : ℕ)
    (hg : ∀ j, j≠r → j≠r+1 → g j=0) : Integrable g (poissonMeasure x) := by
  rw [integrable_poissonMeasure_iff]
  apply summable_of_ne_finset_zero (s:={r,r+1})
  intro j hj
  simp only [mem_insert,mem_singleton,not_or] at hj
  rw [hg j hj.1 hj.2,norm_zero,mul_zero]

theorem f_integrable (x : ℝ≥0) (r : ℕ) : Integrable (f r x) (poissonMeasure x) :=
  finite_support_integrable x _ r (by intro j h1 h2; simp [f,h1,h2])

theorem f_sq_integrable (x : ℝ≥0) (r : ℕ) : Integrable (fun j => (f r x j)^2) (poissonMeasure x) :=
  finite_support_integrable x _ r (by intro j h1 h2; simp [f,h1,h2])

theorem f_cross_integrable (x : ℝ≥0) (r s : ℕ) : Integrable (fun j=>f r x j*f s x j) (poissonMeasure x) :=
  finite_support_integrable x _ r (by intro j h1 h2; simp [f,h1,h2])

theorem f_count_integrable (x : ℝ≥0) (r : ℕ) : Integrable (fun j=>f r x j*(j:ℝ)) (poissonMeasure x) :=
  finite_support_integrable x _ r (by intro j h1 h2; simp [f,h1,h2])

theorem count_integrable (x : ℝ≥0) : Integrable (fun j : ℕ => (j:ℝ)) (poissonMeasure x) := by
  rw [integrable_poissonMeasure_iff]
  simpa only [Real.norm_of_nonneg (Nat.cast_nonneg _)] using count_summable x

theorem count_sq_integrable (x : ℝ≥0) : Integrable (fun j : ℕ => (j:ℝ)^2) (poissonMeasure x) := by
  rw [integrable_poissonMeasure_iff]
  simpa only [Real.norm_of_nonneg (sq_nonneg _)] using count_sq_summable x

theorem count_centered_square (x : ℝ≥0) :
    Ef x (fun j=>((j:ℝ)-x)^2)=x := by
  unfold Ef
  have h : (fun j : ℕ=>((j:ℝ)-x)^2)=fun j : ℕ=>(j:ℝ)^2-2*(x:ℝ)*(j:ℝ)+(x:ℝ)^2 := by funext j; ring
  have hB : Integrable (fun j : ℕ=>2*(x:ℝ)*(j:ℝ)) (poissonMeasure x) := (count_integrable x).const_mul _
  have hA : Integrable (fun j : ℕ=>(j:ℝ)^2-2*(x:ℝ)*(j:ℝ)) (poissonMeasure x) := (count_sq_integrable x).sub hB
  rw [h,integral_add hA (integrable_const ((x:ℝ)^2)),integral_sub (count_sq_integrable x) hB,integral_const_mul,integral_const]
  change Ef x (fun j=>(j:ℝ)^2) - 2*(x:ℝ)*Ef x (fun j=>(j:ℝ)) + _ = _
  rw [count_square,count_mean]
  simp
  ring

theorem f_centered_count (x : ℝ≥0) (r : ℕ) :
    Ef x (fun j=>f r x j*((j:ℝ)-x))=(x:ℝ)*b x r := by
  unfold Ef
  have h : (fun j : ℕ=>f r x j*((j:ℝ)-x))=fun j=>f r x j*(j:ℝ)-(x:ℝ)*f r x j := by funext j; ring
  rw [h,integral_sub (f_count_integrable x r) ((f_integrable x r).const_mul _),integral_const_mul]
  change Ef x _ - (x:ℝ)*Ef x _ = _
  rw [f_count,f_mean,mul_zero,sub_zero]

#print axioms count_mean
#print axioms count_centered_square
#print axioms f_centered_count

def residual (r : ℕ) (x : ℝ≥0) (a : ℝ) (j : ℕ) := f r x j-a*((j:ℝ)-(x:ℝ))

theorem residual_product (x : ℝ≥0) (r s : ℕ) (a c : ℝ) :
    Ef x (fun j=>residual r x a j*residual s x c j) =
      Ef x (fun j=>f r x j*f s x j) -
        c*(x:ℝ)*b x r - a*(x:ℝ)*b x s + a*c*(x:ℝ) := by
  have h : (fun j=>residual r x a j*residual s x c j) =
      fun j : ℕ=>f r x j*f s x j - c*(f r x j*((j:ℝ)-x)) -
        a*(f s x j*((j:ℝ)-x)) + (a*c)*((j:ℝ)-x)^2 := by
    funext j; unfold residual; ring
  have hc (u : ℕ) : Integrable (fun j=>f u x j*((j:ℝ)-x)) (poissonMeasure x) :=
    finite_support_integrable x _ u (by intro j h1 h2; simp [f,h1,h2])
  have hsq : Integrable (fun j : ℕ=>((j:ℝ)-x)^2) (poissonMeasure x) := by
    have h0 : (fun j : ℕ=>((j:ℝ)-x)^2)=fun j : ℕ=>(j:ℝ)^2-2*(x:ℝ)*(j:ℝ)+(x:ℝ)^2 := by funext j; ring
    rw [h0]
    exact ((count_sq_integrable x).sub ((count_integrable x).const_mul _)).add (integrable_const _)
  have hA := f_cross_integrable x r s
  have hB := (hc r).const_mul c
  have hC := (hc s).const_mul a
  unfold Ef
  have hAB : Integrable (fun j=>f r x j*f s x j-c*(f r x j*((j:ℝ)-x))) (poissonMeasure x) := hA.sub hB
  have hABC : Integrable (fun j=>f r x j*f s x j-c*(f r x j*((j:ℝ)-x))-a*(f s x j*((j:ℝ)-x))) (poissonMeasure x) := hAB.sub hC
  rw [h,integral_add hABC (hsq.const_mul (a*c)),integral_sub hAB hC,integral_sub hA hB,integral_const_mul,integral_const_mul,integral_const_mul]
  change Ef x _ - c*Ef x _ - a*Ef x _ + (a*c)*Ef x _ = _
  rw [f_centered_count,f_centered_count,count_centered_square]
  unfold Ef
  ring

theorem residual_square_nonneg (x : ℝ≥0) (r : ℕ) (a : ℝ) :
    0≤(x:ℝ)*b x r*((r:ℝ)+1+(x:ℝ))-2*a*(x:ℝ)*b x r+a^2*(x:ℝ) := by
  have h := residual_product x r r a a
  have hg : Ef x (fun j=>residual r x a j*residual r x a j)≥0 :=
    integral_nonneg (fun _=>mul_self_nonneg _)
  have hsq : Ef x (fun j=>f r x j*f r x j)=(x:ℝ)*b x r*((r:ℝ)+1+(x:ℝ)) := by
    simp only [← pow_two]; exact f_square x r
  rw [h,hsq] at hg
  nlinarith

/-- Actual finite array of independent Poisson local contributions.
    Projection coefficient is computed from total expected count. -/
def total {I : Type*} [Fintype I] (x : I→ℝ≥0) : ℝ := ∑ i,(x i:ℝ)
def ar {I : Type*} [Fintype I] (x : I→ℝ≥0) (r : ℕ) : ℝ :=
  (∑ i,(x i:ℝ)*b (x i) r)/total x
def cr {I : Type*} [Fintype I] (x : I→ℝ≥0) (r : ℕ) : ℝ :=
  (∑ i,(x i:ℝ)^2*b (x i) r)/total x

def projected {I : Type*} [Fintype I] (x : I→ℝ≥0) (r s : ℕ) : ℝ :=
  (∑ i,Ef (x i) (fun j=>residual r (x i) (ar x r) j*residual s (x i) (ar x s) j))/total x

theorem projected_formula {I : Type*} [Fintype I] (x : I→ℝ≥0) (r s : ℕ)
    (hn : 0<total x) :
    projected x r s =
      (∑ i,Ef (x i) (fun j=>f r (x i) j*f s (x i) j))/total x-ar x r*ar x s := by
  unfold projected
  simp_rw [residual_product]
  rw [sum_add_distrib,sum_sub_distrib,sum_sub_distrib]
  -- split the factors with common projection coefficient
  have h1 : (∑ i, ar x s*(x i:ℝ)*b (x i) r)=ar x s*(∑ i,(x i:ℝ)*b (x i) r) := by
    rw [mul_sum]; apply sum_congr rfl; intro i hi; ring
  have h2 : (∑ i, ar x r*(x i:ℝ)*b (x i) s)=ar x r*(∑ i,(x i:ℝ)*b (x i) s) := by
    rw [mul_sum]; apply sum_congr rfl; intro i hi; ring
  rw [h1,h2,← mul_sum]
  have hn' : (∑ i,(x i:ℝ))≠0 := ne_of_gt hn
  unfold ar total
  field_simp [hn']
  ring

theorem projected_diagonal {I : Type*} [Fintype I] (x : I→ℝ≥0) (r : ℕ)
    (hn : 0<total x) :
    projected x r r=((r:ℝ)+1)*ar x r+cr x r-(ar x r)^2 := by
  rw [projected_formula x r r hn]
  simp_rw [← pow_two,f_square]
  unfold ar cr
  have h : (∑ i,(x i:ℝ)*b (x i) r*((r:ℝ)+1+(x i:ℝ))) =
      ((r:ℝ)+1)*(∑ i,(x i:ℝ)*b (x i) r)+∑ i,(x i:ℝ)^2*b (x i) r := by
    rw [mul_sum,← sum_add_distrib]
    apply sum_congr rfl; intro i hi; ring
  rw [h]
  field_simp

theorem projected_offdiag {I : Type*} [Fintype I] (x : I→ℝ≥0) (r s : ℕ)
    (hn : 0<total x) (hrs : r<s) :
    projected x r s = -ar x r*ar x s - (if s=r+1 then cr x r else 0) := by
  rw [projected_formula x r s hn]
  simp_rw [f_cross _ r s hrs]
  by_cases h : s=r+1
  · simp [h,cr]
    rw [neg_div]
    ring
  · simp [h]

theorem projected_nonneg {I : Type*} [Fintype I] (x : I→ℝ≥0) (r : ℕ)
    (hn : 0<total x) : 0≤projected x r r := by
  unfold projected
  apply div_nonneg _ hn.le
  apply sum_nonneg
  intro i hi
  exact integral_nonneg (fun _=>mul_self_nonneg _)

#print axioms residual_product
#print axioms projected_formula
#print axioms projected_diagonal
#print axioms projected_offdiag
#print axioms projected_nonneg

section Occupancy
variable {I : Type*} [Fintype I] [DecidableEq I]

def count {n : ℕ} (sample : Fin n→I) (i : I) : ℕ :=
  (univ.filter fun j=>sample j=i).card

def occupancy {n : ℕ} (sample : Fin n→I) (r : ℕ) : ℕ :=
  (univ.filter fun i=>count sample i=r).card

theorem count_total {n : ℕ} (sample : Fin n→I) : (∑ i,count sample i)=n := by
  have h := card_eq_sum_card_fiberwise (s:=(univ : Finset (Fin n))) (t:=univ)
    (f:=sample) (by intro x hx; simp)
  simpa [count] using h.symm

theorem occupancy_ball_bound {n : ℕ} (sample : Fin n→I) (r : ℕ) :
    r*occupancy sample r≤n := by
  let A := (univ : Finset I).filter fun i=>count sample i=r
  have hc : ∑ i∈A,count sample i = r*A.card := by
    calc
      _ = ∑ _i∈A,r := sum_congr rfl (fun i hi=>(mem_filter.mp hi).2)
      _ = _ := by simp [mul_comm]
  have hle : ∑ i∈A,count sample i ≤ ∑ i,count sample i :=
    sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun _ _ _=>Nat.zero_le _)
  rw [hc,count_total] at hle
  exact hle

def aHat {n : ℕ} (sample : Fin n→I) (r : ℕ) : ℝ :=
  ((r:ℝ)+1)*(occupancy sample (r+1):ℝ)/n

def cHat {n : ℕ} (sample : Fin n→I) (r : ℕ) : ℝ :=
  ((r:ℝ)+1)*((r:ℝ)+2)*(occupancy sample (r+2):ℝ)/n

def proxy {n : ℕ} (sample : Fin n→I) (r : ℕ) : ℝ :=
  ((r:ℝ)+1)^2*(occupancy sample (r+1):ℝ)+((r:ℝ)+1)*((r:ℝ)+2)*(occupancy sample (r+2):ℝ)

def corrected {n : ℕ} (sample : Fin n→I) (r : ℕ) : ℝ :=
  proxy sample r-(((r:ℝ)+1)*(occupancy sample (r+1):ℝ))^2/n

theorem aHat_bounds {n : ℕ} (hn : 0<n) (sample : Fin n→I) (r : ℕ) :
    0≤aHat sample r ∧ aHat sample r≤1 := by
  have h := occupancy_ball_bound sample (r+1)
  have h' : ((r:ℝ)+1)*(occupancy sample (r+1):ℝ)≤(n:ℝ) := by exact_mod_cast h
  unfold aHat
  exact ⟨by positivity,(div_le_iff₀ (by exact_mod_cast hn)).2 (by simpa using h')⟩

theorem corrected_exact {n : ℕ} (hn : 0<n) (sample : Fin n→I) (r : ℕ) :
    corrected sample r=(n:ℝ)*(((r:ℝ)+1)*aHat sample r+cHat sample r-(aHat sample r)^2) := by
  unfold corrected proxy aHat cHat
  field_simp [show (n:ℝ)≠0 by exact_mod_cast hn.ne']

theorem corrected_nonneg {n : ℕ} (hn : 0<n) (sample : Fin n→I) (r : ℕ) :
    0≤corrected sample r := by
  obtain ⟨ha,hb⟩ := aHat_bounds hn sample r
  have hc : 0≤cHat sample r := by unfold cHat; positivity
  have hd := mul_nonneg ha (sub_nonneg.mpr hb)
  have hr := mul_nonneg ha (Nat.cast_nonneg (α:=ℝ) r)
  have he : 0≤((r:ℝ)+1)*aHat sample r+cHat sample r-(aHat sample r)^2 := by nlinarith
  rw [corrected_exact hn]
  positivity

theorem choose_two_real (j : ℕ) : 2*(j.choose 2:ℝ)=(j:ℝ)*((j:ℝ)-1) := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Nat.choose_succ_succ,Nat.choose_one_right]
    push_cast
    linarith only [ih]

def cellResidual (x : ℝ) (j : ℕ) : ℝ :=
    (j:ℝ)*((j:ℝ)-1)-(if 2≤j then (j:ℝ)+x*((j:ℝ)-1) else 0)

theorem collision_cell_identity (x : ℝ) (j : ℕ) :
    (if j=1 then (1:ℝ) else 0)-(if j=0 then x else 0)=
      (j:ℝ)*x-2*(j.choose 2:ℝ)+cellResidual x j+(j:ℝ)-x := by
  rw [cellResidual,choose_two_real]
  rcases Nat.eq_zero_or_pos j with h|h
  · subst j; norm_num
  · by_cases h1 : j=1
    · subst j; norm_num
    · have h0 : j≠0 := ne_of_gt h
      have h2 : 2≤j := by omega
      simp [h0,h1,h2]
      ring

def collisionCount {n : ℕ} (sample : Fin n→I) : ℕ :=
  ∑ i,(count sample i).choose 2

def missingError {n : ℕ} (sample : Fin n→I) (p : I→ℝ) : ℝ :=
  (occupancy sample 1:ℝ)-∑ i, if count sample i=0 then (n:ℝ)*p i else 0

def sampledWeight {n : ℕ} (sample : Fin n→I) (p : I→ℝ) : ℝ :=
  ∑ i,(count sample i:ℝ)*((n:ℝ)*p i)

def collisionResidual {n : ℕ} (sample : Fin n→I) (p : I→ℝ) : ℝ :=
  ∑ i,cellResidual ((n:ℝ)*p i) (count sample i)

theorem collision_identity {n : ℕ} (sample : Fin n→I) (p : I→ℝ) (hp : ∑ i,p i=1) :
    missingError sample p=sampledWeight sample p-2*(collisionCount sample:ℝ)+collisionResidual sample p := by
  have h := sum_congr (s₁:=(univ : Finset I)) rfl (fun i _=>collision_cell_identity ((n:ℝ)*p i) (count sample i))
  simp_rw [sum_sub_distrib,sum_add_distrib,← mul_sum] at h
  have hN : (∑ i, if count sample i=1 then (1:ℝ) else 0) = (occupancy sample 1:ℝ) := by
    rw [← sum_filter]; simp [occupancy]
  have hcnt : (∑ i,(count sample i:ℝ))=(n:ℝ) := by exact_mod_cast count_total sample
  rw [hN,hcnt,hp,mul_one] at h
  simp_rw [sum_sub_distrib,← mul_sum] at h
  unfold missingError sampledWeight collisionCount collisionResidual
  push_cast
  linarith

#print axioms occupancy_ball_bound
#print axioms corrected_exact
#print axioms corrected_nonneg
#print axioms collision_cell_identity
#print axioms collision_identity
end Occupancy

theorem residual_product_integrable (x : ℝ≥0) (r s : ℕ) (a c : ℝ) :
    Integrable (fun j=>residual r x a j*residual s x c j) (poissonMeasure x) := by
  have h : (fun j=>residual r x a j*residual s x c j) =
      fun j : ℕ=>f r x j*f s x j - c*(f r x j*((j:ℝ)-x)) -
        a*(f s x j*((j:ℝ)-x)) + (a*c)*((j:ℝ)-x)^2 := by
    funext j; unfold residual; ring
  rw [h]
  have hc (u : ℕ) : Integrable (fun j=>f u x j*((j:ℝ)-x)) (poissonMeasure x) :=
    finite_support_integrable x _ u (by intro j h1 h2; simp [f,h1,h2])
  have hsq : Integrable (fun j : ℕ=>((j:ℝ)-x)^2) (poissonMeasure x) := by
    have h0 : (fun j : ℕ=>((j:ℝ)-x)^2)=fun j : ℕ=>(j:ℝ)^2-2*(x:ℝ)*(j:ℝ)+(x:ℝ)^2 := by funext j; ring
    rw [h0]
    exact ((count_sq_integrable x).sub ((count_integrable x).const_mul _)).add (integrable_const _)
  exact (((f_cross_integrable x r s).sub ((hc r).const_mul c)).sub ((hc s).const_mul a)).add (hsq.const_mul _)

theorem local_gram (x : ℝ≥0) (R : Finset ℕ) (a t : ℕ→ℝ) :
    (∑ r∈R,∑ s∈R,t r*t s*Ef x (fun j=>residual r x (a r) j*residual s x (a s) j)) =
      Ef x (fun j=>(∑ r∈R,t r*residual r x (a r) j)^2) := by
  have hi (r s : ℕ) : Integrable (fun j=>t r*t s*(residual r x (a r) j*residual s x (a s) j))
      (poissonMeasure x) := (residual_product_integrable x r s _ _).const_mul _
  unfold Ef
  simp_rw [← integral_const_mul]
  have hInner (r : ℕ) : (∑ s∈R, ∫ j,t r*t s*(residual r x (a r) j*residual s x (a s) j) ∂poissonMeasure x) =
      ∫ j,∑ s∈R,t r*t s*(residual r x (a r) j*residual s x (a s) j) ∂poissonMeasure x :=
    (integral_finset_sum R (fun s hs=>hi r s)).symm
  simp_rw [hInner]
  rw [← integral_finset_sum R (fun r hr=>integrable_finset_sum R (fun s hs=>hi r s))]
  apply integral_congr_ae
  filter_upwards [] with j
  rw [pow_two,sum_mul]
  apply sum_congr rfl
  intro r hr
  rw [mul_sum]
  apply sum_congr rfl
  intro s hs
  ring

theorem projected_gram_nonneg {I : Type*} [Fintype I] (x : I→ℝ≥0)
    (hn : 0<total x) (R : Finset ℕ) (t : ℕ→ℝ) :
    0≤∑ r∈R,∑ s∈R,t r*t s*projected x r s := by
  have h :
      (∑ r∈R,∑ s∈R,t r*t s*projected x r s) =
        (∑ i,Ef (x i) (fun j=>(∑ r∈R,t r*residual r (x i) (ar x r) j)^2))/total x := by
    unfold projected
    have hh (r s : ℕ) : t r*t s*((∑ i,Ef (x i) (fun j=>residual r (x i) (ar x r) j*residual s (x i) (ar x s) j))/total x) =
        (∑ i,t r*t s*Ef (x i) (fun j=>residual r (x i) (ar x r) j*residual s (x i) (ar x s) j))/total x := by
      rw [← mul_sum]; ring
    simp_rw [hh,← sum_div]
    congr 1
    have hSwap (r : ℕ) : (∑ s∈R, ∑ i,t r*t s*Ef (x i) (fun j=>residual r (x i) (ar x r) j*residual s (x i) (ar x s) j)) =
        ∑ i,∑ s∈R,t r*t s*Ef (x i) (fun j=>residual r (x i) (ar x r) j*residual s (x i) (ar x s) j) := sum_comm
    simp_rw [hSwap]
    rw [sum_comm]
    apply sum_congr rfl
    intro i hi
    exact local_gram (x i) R (ar x) t
  rw [h]
  apply div_nonneg _ hn.le
  apply sum_nonneg
  intro i hi
  exact integral_nonneg (fun _=>sq_nonneg _)

#print axioms local_gram
#print axioms projected_gram_nonneg

theorem poisson_positive_atom (x : ℝ≥0) (hx : 0<x) (j : ℕ)
    (g : ℕ→ℝ) (hg : ∀ j,0≤g j) (hi : Integrable g (poissonMeasure x))
    (hj : 0<g j) : 0<Ef x g := by
  unfold Ef
  apply (integral_pos_iff_support_of_nonneg hg hi).2
  have hmem : j∈Function.support g := ne_of_gt hj
  have hsub : ({j}:Set ℕ) ⊆ Function.support g := Set.singleton_subset_iff.2 hmem
  have hp : 0<poissonMeasure x {j} := by
    rw [poissonMeasure_singleton]
    exact ENNReal.ofReal_pos.mpr (by positivity)
  exact lt_of_lt_of_le hp (measure_mono hsub)

theorem local_residual_nonzero (x : ℝ≥0) (R : Finset ℕ) (a t : ℕ→ℝ)
    (ht : ∃ r∈R,t r≠0) :
    ∃ j : ℕ, (∑ r∈R,t r*residual r x (a r) j)≠0 := by
  classical
  let T := R.filter fun r=>t r≠0
  have hT : T.Nonempty := by
    obtain ⟨r,hr,htr⟩ := ht
    exact ⟨r,mem_filter.mpr ⟨hr,htr⟩⟩
  let m := T.max' hT
  have hm : m∈T := max'_mem _ _
  have hmR := (mem_filter.mp hm).1
  have hmt := (mem_filter.mp hm).2
  let A := ∑ r∈R,t r*a r
  let F := fun j : ℕ=>∑ r∈R,t r*f r x j
  have hres (j : ℕ) : (∑ r∈R,t r*residual r x (a r) j)=F j-A*((j:ℝ)-x) := by
    unfold residual F A
    simp_rw [mul_sub]
    rw [sum_sub_distrib,Finset.sum_mul]
    congr 1
    rw [sum_sub_distrib,Finset.sum_mul]
    congr 1 <;> apply sum_congr rfl <;> intro r hr <;> ring
  have hFhigh (j : ℕ) (hj : m+1<j) : F j=0 := by
    unfold F
    apply sum_eq_zero
    intro r hr
    by_cases htr : t r=0
    · simp [htr]
    · have hrm : r≤m := le_max' T r (mem_filter.mpr ⟨hr,htr⟩)
      have hr1 : j≠r := by omega
      have hr2 : j≠r+1 := by omega
      simp [f,hr1,hr2]
  by_cases hA : A=0
  · refine ⟨m+1,?_⟩
    rw [hres,hA,zero_mul,sub_zero]
    have hf : F (m+1)=t m*((m:ℝ)+1) := by
      unfold F
      rw [sum_eq_single m]
      · simp [f]
      · intro r hr hne
        by_cases htr : t r=0
        · simp [htr]
        · have hrm : r≤m := le_max' T r (mem_filter.mpr ⟨hr,htr⟩)
          have h2 : m+1≠r := by omega
          simp [f,hne.symm,h2]
      · exact fun h=>False.elim (h hmR)
    rw [hf]
    exact mul_ne_zero hmt (by positivity)
  · let j := m+2
    by_cases hj : (j:ℝ)=x
    · refine ⟨m+3,?_⟩
      rw [hres,hFhigh _ (by omega),zero_sub]
      apply neg_ne_zero.mpr
      exact mul_ne_zero hA (sub_ne_zero.mpr (by dsimp [j] at hj; push_cast at hj ⊢; linarith))
    · refine ⟨j,?_⟩
      rw [hres,hFhigh _ (by dsimp [j]; omega),zero_sub]
      exact neg_ne_zero.mpr (mul_ne_zero hA (sub_ne_zero.mpr hj))

theorem local_gram_strict (x : ℝ≥0) (hx : 0<x) (R : Finset ℕ) (a t : ℕ→ℝ)
    (ht : ∃ r∈R,t r≠0) :
    0<∑ r∈R,∑ s∈R,t r*t s*Ef x (fun j=>residual r x (a r) j*residual s x (a s) j) := by
  rw [local_gram]
  obtain ⟨j,hj⟩ := local_residual_nonzero x R a t ht
  have hi : Integrable (fun j=>(∑ r∈R,t r*residual r x (a r) j)^2) (poissonMeasure x) := by
    have he : (fun j=>(∑ r∈R,t r*residual r x (a r) j)^2) =
        fun j=>∑ r∈R,∑ s∈R,t r*t s*(residual r x (a r) j*residual s x (a s) j) := by
      funext j
      rw [pow_two,sum_mul]
      apply sum_congr rfl; intro r hr
      rw [mul_sum]
      apply sum_congr rfl; intro s hs; ring
    rw [he]
    exact integrable_finset_sum R (fun r hr=>integrable_finset_sum R (fun s hs=>
      (residual_product_integrable x r s _ _).const_mul _))
  exact poisson_positive_atom x hx j _ (fun _=>sq_nonneg _) hi (sq_pos_of_ne_zero hj)

theorem projected_gram_positive {I : Type*} [Fintype I] (x : I→ℝ≥0)
    (hn : 0<total x) (R : Finset ℕ) (t : ℕ→ℝ) (ht : ∃ r∈R,t r≠0) :
    0<∑ r∈R,∑ s∈R,t r*t s*projected x r s := by
  have h :
      (∑ r∈R,∑ s∈R,t r*t s*projected x r s) =
        (∑ i,Ef (x i) (fun j=>(∑ r∈R,t r*residual r (x i) (ar x r) j)^2))/total x := by
    unfold projected
    have hh (r s : ℕ) : t r*t s*((∑ i,Ef (x i) (fun j=>residual r (x i) (ar x r) j*residual s (x i) (ar x s) j))/total x) =
        (∑ i,t r*t s*Ef (x i) (fun j=>residual r (x i) (ar x r) j*residual s (x i) (ar x s) j))/total x := by
      rw [← mul_sum]; ring
    simp_rw [hh,← sum_div]
    congr 1
    have hSwap (r : ℕ) : (∑ s∈R, ∑ i,t r*t s*Ef (x i) (fun j=>residual r (x i) (ar x r) j*residual s (x i) (ar x s) j)) =
        ∑ i,∑ s∈R,t r*t s*Ef (x i) (fun j=>residual r (x i) (ar x r) j*residual s (x i) (ar x s) j) := sum_comm
    simp_rw [hSwap]
    rw [sum_comm]
    apply sum_congr rfl
    intro i hi
    exact local_gram (x i) R (ar x) t
  rw [h]
  apply div_pos _ hn
  have hsome : ∃ i,0<x i := by
    by_contra! hno
    have hx0 : ∀ i,x i=0 := fun i=>le_antisymm (hno i) (zero_le _)
    simp [total,hx0] at hn
  obtain ⟨i,hi⟩ := hsome
  apply sum_pos' (fun _ _=>integral_nonneg (fun _=>sq_nonneg _))
  refine ⟨i,mem_univ _,?_⟩
  rw [← local_gram]
  exact local_gram_strict (x i) hi R (ar x) t ht

#print axioms local_gram_strict
#print axioms projected_gram_positive
end GoodTuringFinite
