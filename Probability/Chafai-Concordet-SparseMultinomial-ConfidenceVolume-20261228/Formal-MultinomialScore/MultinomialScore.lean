import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.Tactic
open Finset Real MeasureTheory Set
open scoped BigOperators
namespace MultinomialScore
set_option maxHeartbeats 1000000
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
noncomputable def logFact (k : ℕ) : ℝ := Real.log (k.factorial : ℝ)
noncomputable def term (k : ℕ) (u : ℝ) : ℝ := (k:ℝ)*Real.log u-logFact k
theorem fact_pos (k : ℕ) : 0 < (k.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos k
theorem logFact_succ (k : ℕ) : logFact (k+1)=Real.log ((k:ℝ)+1)+logFact k := by
  unfold logFact
  rw [Nat.factorial_succ,Nat.cast_mul,Nat.cast_succ,Real.log_mul (by positivity) (fact_pos k).ne']
theorem logFact_upper_quadratic (k : ℕ) : logFact k ≤ (k:ℝ)*((k:ℝ)-1)/2 := by
  induction k with
  | zero => simp [logFact]
  | succ k ih =>
    rw [logFact_succ,Nat.cast_succ]
    have h := Real.log_le_sub_one_of_pos (show 0 < (k:ℝ)+1 by positivity)
    nlinarith
theorem logFact_upper_log (k : ℕ) : logFact k ≤ (k:ℝ)*Real.log (k:ℝ) := by
  induction k with
  | zero => simp [logFact]
  | succ k ih =>
    rw [logFact_succ,Nat.cast_succ]
    by_cases h : k=0
    · subst k; simp [logFact]
    · have h0 : 0 < (k:ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero h)
      have hlog := Real.log_le_log h0 (show (k:ℝ)≤(k:ℝ)+1 by linarith)
      nlinarith [mul_le_mul_of_nonneg_left hlog h0.le]
theorem logFact_lower_log (k : ℕ) : (k:ℝ)*Real.log (k:ℝ)-(k:ℝ) ≤ logFact k := by
  induction k with
  | zero => simp [logFact]
  | succ k ih =>
    rw [logFact_succ,Nat.cast_succ]
    by_cases h : k=0
    · subst k; simp [logFact]
    · have h0 : 0 < (k:ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero h)
      have hlog := Real.log_le_sub_one_of_pos (show 0 < ((k:ℝ)+1)/(k:ℝ) by positivity)
      rw [Real.log_div (by positivity) h0.ne'] at hlog
      have hh := mul_le_mul_of_nonneg_left hlog h0.le
      have he : (k:ℝ)*(((k:ℝ)+1)/(k:ℝ)-1)=1 := by field_simp; ring
      rw [he] at hh
      nlinarith

variable {I : Type*} [Fintype I] [DecidableEq I]
noncomputable def score (x : I→ℕ) (u : I→ℝ) : ℝ := ∑ i, term (x i) (u i)
noncomputable def total (x : I→ℕ) : ℝ := ∑ i, (x i : ℝ)
noncomputable def mass (u : I→ℝ) : ℝ := ∑ i, u i

theorem term_upper (k : ℕ) (u L : ℝ) (hu : 0 < u) (hL : 0 < L) :
    term k u ≤ (k:ℝ)*Real.log L+u/L := by
  by_cases hk : k=0
  · subst k
    simp [term,logFact,div_nonneg hu.le hL.le]
  · have h0 : 0 < (k:ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hk)
    have hh := Real.log_le_sub_one_of_pos (show 0<u/((k:ℝ)*L) by positivity)
    rw [Real.log_div hu.ne' (mul_ne_zero h0.ne' hL.ne'), Real.log_mul h0.ne' hL.ne'] at hh
    have hmult := mul_le_mul_of_nonneg_left hh h0.le
    have he : (k:ℝ)*(u/((k:ℝ)*L)-1)=u/L-(k:ℝ) := by field_simp <;> ring
    rw [he] at hmult
    unfold term
    nlinarith [logFact_lower_log k]

/-- Source selected-label score cancellation, for every finite histogram. -/
theorem selected_score_upper (x : I→ℕ) (u : I→ℝ) (hu : ∀ i, 0<u i) (hN : 0<total x)
    (hH : 0<mass u) :
    score x u ≤ total x*(1+Real.log (mass u/total x)) := by
  let L := mass u/total x
  have hL : 0<L := div_pos hH hN
  have hh : score x u ≤ ∑ i, ((x i:ℝ)*Real.log L+u i/L) :=
    sum_le_sum (fun i _ => term_upper (x i) (u i) L (hu i) hL)
  rw [sum_add_distrib,← sum_mul,← sum_div] at hh
  change score x u ≤ total x*Real.log L+mass u/L at hh
  have h : mass u/L=total x := by dsimp [L]; field_simp
  rw [h] at hh
  dsimp [L] at hh
  nlinarith

theorem term_high_lower (k : ℕ) (u : ℝ) (hu : 0<u) :
    -(k:ℝ)^2/u ≤ term k u := by
  by_cases hk : k=0
  · subst k; simp [term,logFact]
  · have h0 : 0<(k:ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hk)
    have hh := Real.log_le_sub_one_of_pos (show 0<(k:ℝ)/u by positivity)
    rw [Real.log_div h0.ne' hu.ne'] at hh
    have hmult := mul_le_mul_of_nonneg_left hh h0.le
    have hh2 : (k:ℝ)*((k:ℝ)/u-1)=(k:ℝ)^2/u-(k:ℝ) := by ring
    rw [hh2] at hmult
    unfold term
    rw [mul_sub] at hmult
    rw [neg_div]
    linarith [logFact_upper_log k,h0.le]

/-- Exact deterministic lower score bound used before applying binomial
    second moments to low and high label classes. -/
theorem split_score_lower (x : I→ℕ) (u : I→ℝ) (hu : ∀ i, 0<u i) (A : Finset I) :
    (∑ i, if i∈A then (x i:ℝ)*Real.log (u i)-(x i:ℝ)*((x i:ℝ)-1)/2
          else -(x i:ℝ)^2/u i) ≤ score x u := by
  classical
  apply sum_le_sum
  intro i _
  by_cases h : i ∈ A
  · simp only [h,if_true]
    unfold term
    linarith [logFact_upper_quadratic (x i)]
  · simp only [h,if_false]
    exact term_high_lower (x i) (u i) (hu i)

theorem one_moment_integral (k : ℕ) (t : ℝ) (ht : 0≤t) :
    (∫ u in Ioi (0:ℝ), Real.exp (t*term k u)*Real.exp (-u)) =
      Real.Gamma (1+t*(k:ℝ))/(k.factorial:ℝ)^t := by
  have hf := fact_pos k
  have hγ : 0 < 1+t*(k:ℝ) := by positivity
  rw [Real.Gamma_eq_integral hγ]
  rw [show 1+t*(k:ℝ)-1=t*(k:ℝ) by ring]
  rw [← integral_div]
  apply setIntegral_congr_fun measurableSet_Ioi
  intro u hu
  have hu0 : 0<u := hu
  unfold term logFact
  dsimp
  rw [show t*((k:ℝ)*Real.log u-Real.log (k.factorial:ℝ)) =
      Real.log u*(t*(k:ℝ))-Real.log (k.factorial:ℝ)*t by ring,
      Real.exp_sub,← Real.rpow_def_of_pos hu0,← Real.rpow_def_of_pos hf]
  ring

/-- Actual joint independent exponential score tilt normalizer, using the
positive Lebesgue product and the independent Exp(1) product density. -/
theorem joint_moment_integral (x : I→ℕ) (t : ℝ) (ht : 0≤t) :
    (∫ u : I→ℝ, Real.exp (t*score x u)*∏ i,Real.exp (-u i)
      ∂(Measure.pi (fun _ : I => volume.restrict (Ioi (0:ℝ))))) =
      ∏ i, Real.Gamma (1+t*(x i:ℝ))/((x i).factorial:ℝ)^t := by
  have hh : ∀ u : I→ℝ, Real.exp (t*score x u)*∏ i,Real.exp (-u i) =
      ∏ i, (Real.exp (t*term (x i) (u i))*Real.exp (-u i)) := by
    intro u
    rw [score,mul_sum,Real.exp_sum,Finset.prod_mul_distrib]
  simp_rw [hh]
  rw [integral_fintype_prod_eq_prod (μ:=fun _ : I => volume.restrict (Set.Ioi (0:ℝ))) (fun i (u:ℝ) => Real.exp (t*term (x i) u)*Real.exp (-u))]
  exact prod_congr rfl (fun i _ => one_moment_integral (x i) t ht)


noncomputable def likelihood (n : ℕ) (x : I→ℕ) (p : I→ℝ) : ℝ :=
  (n.factorial:ℝ)*∏ i, p i^(x i)/( (x i).factorial : ℝ)
theorem log_likelihood (n : ℕ) (x : I→ℕ) (u : I→ℝ) (hu : ∀ i,0<u i)
    (hH : 0<mass u) (hx : total x=n) :
    Real.log (likelihood n x (fun i => u i/mass u)) =
       Real.log (n.factorial:ℝ)-(n:ℝ)*Real.log (mass u)+score x u := by
  unfold likelihood score term logFact
  have hp : ∀ i, 0 < u i/mass u := fun i => div_pos (hu i) hH
  rw [Real.log_mul (fact_pos n).ne' (Finset.prod_ne_zero_iff.mpr (fun i _ =>
    div_ne_zero (pow_ne_zero _ (hp i).ne') (fact_pos (x i)).ne'))]
  rw [Real.log_prod (fun i _ => div_ne_zero (pow_ne_zero _ (hp i).ne') (fact_pos (x i)).ne')]
  simp_rw [Real.log_div (pow_ne_zero _ (hp _).ne') (fact_pos _).ne',Real.log_pow,
    Real.log_div (hu _).ne' hH.ne',mul_sub]
  simp only [sum_sub_distrib,← sum_mul,show ∑ i,(x i:ℝ)=n from hx]
  ring

theorem likelihood_order (n : ℕ) (x y : I→ℕ) (u : I→ℝ) (hu : ∀ i,0<u i)
    (hH : 0<mass u) (hx : total x=n) (hy : total y=n) :
    likelihood n x (fun i => u i/mass u) ≤ likelihood n y (fun i => u i/mass u) ↔
      score x u ≤ score y u := by
  have hp : ∀ i, 0 < u i/mass u := fun i => div_pos (hu i) hH
  have hpos (v : I→ℕ) : 0<likelihood n v (fun i => u i/mass u) := by
    unfold likelihood
    exact mul_pos (fact_pos n) (Finset.prod_pos (fun i _ => div_pos (pow_pos (hp i) _) (fact_pos (v i))))
  rw [← Real.log_le_log_iff (hpos x) (hpos y),log_likelihood n x u hu hH hx,log_likelihood n y u hu hH hy]
  constructor <;> intro h <;> linarith


noncomputable def multiplicity (x : I→ℕ) (k : ℕ) : ℝ :=
  (k:ℝ)*((univ.filter (fun i => x i=k)).card:ℝ)/total x
noncomputable def ell (k : ℕ) (t : ℝ) : ℝ :=
  (Real.log (Real.Gamma (1+t*(k:ℝ)))-t*logFact k)/(k:ℝ)
noncomputable def profileMoments (x : I→ℕ) (t : ℝ) : ℝ :=
  ∑ k ∈ univ.image x, multiplicity x k*ell k t

theorem fiber_sum (x : I→ℕ) (f : ℕ→ℝ) :
    ∑ k ∈ univ.image x, ((univ.filter (fun i => x i=k)).card:ℝ)*f k =
      ∑ i, f (x i) := by
  rw [← sum_fiberwise_of_maps_to (s:=univ) (t:=univ.image x) (g:=x)
      (fun i hi => mem_image_of_mem x hi) (fun i => f (x i))]
  apply sum_congr rfl
  intro k _
  rw [← nsmul_eq_mul,← sum_const]
  apply sum_congr rfl
  intro i hi
  rw [(mem_filter.mp hi).2]

theorem multiplicity_total (x : I→ℕ) (hn : 0<total x) :
    ∑ k ∈ univ.image x, multiplicity x k=1 := by
  unfold multiplicity
  rw [← sum_div]
  have h := fiber_sum x (fun k => (k:ℝ))
  simp_rw [mul_comm] at h
  rw [h]
  exact div_self hn.ne'

theorem log_profile_exact (x : I→ℕ) (t : ℝ) (hn : 0<total x) :
    total x*profileMoments x t =
      ∑ i, (Real.log (Real.Gamma (1+t*(x i:ℝ)))-t*logFact (x i)) := by
  unfold profileMoments
  rw [mul_sum,← fiber_sum x (fun k => Real.log (Real.Gamma (1+t*(k:ℝ)))-t*logFact k)]
  apply sum_congr rfl
  intro k _
  by_cases hk : k=0
  · simp [hk,multiplicity,ell,logFact,Real.Gamma_one]
  · unfold multiplicity ell
    have h0 : (k:ℝ)≠0 := Nat.cast_ne_zero.mpr hk
    field_simp [hn.ne',h0]

theorem joint_log_mgf_profile (x : I→ℕ) (t : ℝ) (ht : 0≤t) (hn : 0<total x) :
    (∫ u : I→ℝ, Real.exp (t*score x u)*∏ i,Real.exp (-u i)
      ∂(Measure.pi (fun _ : I => volume.restrict (Set.Ioi (0:ℝ))))) =
      Real.exp (total x*profileMoments x t) := by
  rw [joint_moment_integral x t ht,log_profile_exact x t hn,Real.exp_sum]
  apply prod_congr rfl
  intro i _
  unfold logFact
  rw [Real.exp_sub,Real.exp_log (Real.Gamma_pos_of_pos (by positivity))]
  congr 1
  rw [Real.rpow_def_of_pos (fact_pos (x i))]
  congr 1
  ring

theorem profile_at_one (x : I→ℕ) : profileMoments x 1=0 := by
  unfold profileMoments
  apply sum_eq_zero
  intro k _
  simp [ell,logFact,add_comm (1:ℝ),Real.Gamma_nat_eq_factorial]

theorem exponential_product_density_mass (x : I→ℕ) :
    (∫ u : I→ℝ, ∏ i,Real.exp (-u i)
      ∂(Measure.pi (fun _ : I => volume.restrict (Set.Ioi (0:ℝ)))))=1 := by
  have h := joint_moment_integral x 0 (le_refl 0)
  simpa [Real.Gamma_one] using h


theorem exact_unit_exponential_score (x : I→ℕ) (hn : 0<total x) :
    (∫ u : I→ℝ, Real.exp (score x u)*∏ i,Real.exp (-u i)
      ∂(Measure.pi (fun _ : I => volume.restrict (Set.Ioi (0:ℝ)))))=1 := by
  simpa [profile_at_one] using joint_log_mgf_profile x 1 zero_le_one hn

section Cutoff
variable {J : Type*} [DecidableEq J]
noncomputable def upperMass (s : Finset J) (w score : J→ℝ) (b : ℝ) : ℝ :=
  ∑ j ∈ s.filter (fun j => b≤score j),w j
noncomputable def strictMass (s : Finset J) (w score : J→ℝ) (b : ℝ) : ℝ :=
  ∑ j ∈ s.filter (fun j => b<score j),w j
noncomputable def admissibleScores (s : Finset J) (w score : J→ℝ) (c : ℝ) : Finset ℝ :=
  (s.image score).filter (fun b => c≤upperMass s w score b)

theorem upperMass_antitone (s : Finset J) (w score : J→ℝ) (hw : ∀ j ∈ s,0≤w j)
    (a b : ℝ) (hab : a≤b) : upperMass s w score b≤upperMass s w score a := by
  unfold upperMass
  apply sum_le_sum_of_subset_of_nonneg
  · intro j hj
    exact mem_filter.mpr ⟨(mem_filter.mp hj).1,hab.trans (mem_filter.mp hj).2⟩
  · intro j hj _
    exact hw j (mem_filter.mp hj).1

theorem admissible_nonempty (s : Finset J) (w score : J→ℝ) (c : ℝ) (hs : s.Nonempty)
    (hc : c≤∑ j ∈ s,w j) : (admissibleScores s w score c).Nonempty := by
  obtain ⟨j,hj,hmin⟩ := exists_min_image s score hs
  refine ⟨score j,mem_filter.mpr ⟨mem_image_of_mem _ hj,?_⟩⟩
  have hh : s.filter (fun i => score j≤score i)=s := filter_true_of_mem (fun i hi => hmin i hi)
  simpa [upperMass,hh] using hc

/-- For finite support, the actual nonrandomized maximum admissible score
cutoff is passed exactly when strictly better scores carry less than the
required mass. This explicitly includes ties. -/
theorem cutoff_accepts_iff_strict_mass (s : Finset J) (w score : J→ℝ) (c : ℝ)
    (hw : ∀ j ∈ s,0≤w j) (hs : s.Nonempty) (hc : c≤∑ j ∈ s,w j) (hc0 : 0<c)
    (x : J) (hx : x∈s) :
    (admissibleScores s w score c).max' (admissible_nonempty s w score c hs hc) ≤ score x ↔
      strictMass s w score (score x)<c := by
  let A := admissibleScores s w score c
  let hA := admissible_nonempty s w score c hs hc
  let Q := A.max' hA
  have hQ : Q∈A := max'_mem A hA
  constructor
  · intro h
    by_contra! hh
    let s' := s.filter (fun j => score x<score j)
    have hne : s'.Nonempty := by
      by_contra! hempty
      have he : s'=∅ := hempty
      change c≤∑ j ∈ s',w j at hh
      rw [he,sum_empty] at hh
      linarith
    obtain ⟨j,hj,hmin⟩ := exists_min_image s' score hne
    have hj' : j∈s ∧ score x<score j := mem_filter.mp hj
    have he : s.filter (fun i => score j≤score i)=s' := by
      ext i
      simp only [s',mem_filter]
      constructor
      · rintro ⟨hi,hij⟩
        exact ⟨hi,hj'.2.trans_le hij⟩
      · rintro ⟨hi,hix⟩
        exact ⟨hi,hmin i (mem_filter.mpr ⟨hi,hix⟩)⟩
    have ha : score j∈A := by
      apply mem_filter.mpr
      refine ⟨mem_image_of_mem _ hj'.1,?_⟩
      change c≤∑ i ∈ s.filter (fun i => score j≤score i),w i
      rw [he]
      exact hh
    have hle : score j≤Q := le_max' A _ ha
    change Q≤score x at h
    linarith [hj'.2]
  · intro h
    by_contra! hbad
    have hmass : c≤upperMass s w score Q := (mem_filter.mp hQ).2
    have hsub : s.filter (fun j => Q≤score j) ⊆ s.filter (fun j => score x<score j) := by
      intro j hj
      exact mem_filter.mpr ⟨(mem_filter.mp hj).1,hbad.trans_le (mem_filter.mp hj).2⟩
    have hle : upperMass s w score Q≤strictMass s w score (score x) := by
      unfold upperMass strictMass
      exact sum_le_sum_of_subset_of_nonneg hsub (fun j hj _ => hw j (mem_filter.mp hj).1)
    linarith

end Cutoff

theorem strict_mass_likelihood_score (n : ℕ) (s : Finset (I→ℕ)) (u : I→ℝ)
    (hu : ∀ i,0<u i) (hH : 0<mass u) (hn : ∀ x∈s,total x=n) (x : I→ℕ) (hx : x∈s) :
    strictMass s (fun y => likelihood n y (fun i => u i/mass u))
      (fun y => likelihood n y (fun i => u i/mass u)) (likelihood n x (fun i => u i/mass u)) =
    strictMass s (fun y => likelihood n y (fun i => u i/mass u))
      (fun y => score y u) (score x u) := by
  unfold strictMass
  congr 1
  ext y
  simp only [mem_filter]
  constructor
  · rintro ⟨hy,hlt⟩
    refine ⟨hy,lt_of_not_ge (fun hh => ?_)⟩
    exact hlt.not_ge ((likelihood_order n y x u hu hH (hn y hy) (hn x hx)).mpr hh)
  · rintro ⟨hy,hlt⟩
    refine ⟨hy,lt_of_not_ge (fun hh => ?_)⟩
    exact hlt.not_ge ((likelihood_order n y x u hu hH (hn y hy) (hn x hx)).mp hh)

/-- Actual source likelihood-level and score-level nonrandomized cutoff
membership agree, on a finite set of size-n histograms carrying sufficient
total likelihood mass. -/
theorem exact_level_membership (n : ℕ) (s : Finset (I→ℕ)) (u : I→ℝ)
    (hu : ∀ i,0<u i) (hH : 0<mass u) (hn : ∀ x∈s,total x=n) (hs : s.Nonempty)
    (x : I→ℕ) (hx : x∈s) (c : ℝ) (hc0 : 0<c)
    (hc : c≤∑ y∈s,likelihood n y (fun i => u i/mass u)) :
    (admissibleScores s (fun y => likelihood n y (fun i => u i/mass u))
      (fun y => likelihood n y (fun i => u i/mass u)) c).max'
      (admissible_nonempty s _ _ c hs hc) ≤ likelihood n x (fun i => u i/mass u)
    ↔
    (admissibleScores s (fun y => likelihood n y (fun i => u i/mass u)) (fun y => score y u) c).max'
      (admissible_nonempty s _ _ c hs hc) ≤ score x u := by
  have hw : ∀ y∈s,0≤likelihood n y (fun i => u i/mass u) := by
    intro y _
    unfold likelihood
    exact (mul_pos (fact_pos n) (Finset.prod_pos (fun i _ => div_pos (pow_pos (div_pos (hu i) hH) _) (fact_pos (y i))))).le
  rw [cutoff_accepts_iff_strict_mass s _ _ c hw hs hc hc0 x hx,
    cutoff_accepts_iff_strict_mass s _ _ c hw hs hc hc0 x hx,
    strict_mass_likelihood_score n s u hu hH hn x hx]

end MultinomialScore

#print axioms MultinomialScore.logFact
#print axioms MultinomialScore.term
#print axioms MultinomialScore.fact_pos
#print axioms MultinomialScore.logFact_succ
#print axioms MultinomialScore.logFact_upper_quadratic
#print axioms MultinomialScore.logFact_upper_log
#print axioms MultinomialScore.logFact_lower_log
#print axioms MultinomialScore.score
#print axioms MultinomialScore.total
#print axioms MultinomialScore.mass
#print axioms MultinomialScore.term_upper
#print axioms MultinomialScore.selected_score_upper
#print axioms MultinomialScore.term_high_lower
#print axioms MultinomialScore.split_score_lower
#print axioms MultinomialScore.one_moment_integral
#print axioms MultinomialScore.joint_moment_integral
#print axioms MultinomialScore.likelihood
#print axioms MultinomialScore.log_likelihood
#print axioms MultinomialScore.likelihood_order
#print axioms MultinomialScore.multiplicity
#print axioms MultinomialScore.ell
#print axioms MultinomialScore.profileMoments
#print axioms MultinomialScore.fiber_sum
#print axioms MultinomialScore.multiplicity_total
#print axioms MultinomialScore.log_profile_exact
#print axioms MultinomialScore.joint_log_mgf_profile
#print axioms MultinomialScore.profile_at_one
#print axioms MultinomialScore.exponential_product_density_mass
#print axioms MultinomialScore.exact_unit_exponential_score
#print axioms MultinomialScore.upperMass
#print axioms MultinomialScore.strictMass
#print axioms MultinomialScore.admissibleScores
#print axioms MultinomialScore.upperMass_antitone
#print axioms MultinomialScore.admissible_nonempty
#print axioms MultinomialScore.cutoff_accepts_iff_strict_mass
#print axioms MultinomialScore.strict_mass_likelihood_score
#print axioms MultinomialScore.exact_level_membership
