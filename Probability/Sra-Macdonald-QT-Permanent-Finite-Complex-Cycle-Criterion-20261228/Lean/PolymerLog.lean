-- Actual multivariate formal log positivity, squarefree recovery and real/complex multiaffine inversion,
-- and all-complex determinant squarefree coefficient criterion. Classical heap positivity credited.
-- Source trace-log/cycle and probability bridges remain prose.
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.MvPowerSeries.Order
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic
open scoped BigOperators
open Finset MvPowerSeries
noncomputable section
namespace PolymerLog

variable {σ : Type*}
abbrev PS (σ : Type*) := MvPowerSeries σ ℝ

def Pos (p : PS σ) : Prop := ∀ d : σ →₀ ℕ, 0 ≤ coeff d p

theorem pos_zero : Pos (0 : PS σ) := by intro d; simp
theorem pos_one : Pos (1 : PS σ) := by
  classical
  intro d
  rw [coeff_one]
  split_ifs <;> norm_num

theorem pos_add {p q : PS σ} (hp : Pos p) (hq : Pos q) : Pos (p+q) := by
  intro d
  rw [map_add]
  exact add_nonneg (hp d) (hq d)

theorem pos_mul {p q : PS σ} (hp : Pos p) (hq : Pos q) : Pos (p*q) := by
  classical
  intro d
  rw [coeff_mul]
  exact Finset.sum_nonneg fun a ha => mul_nonneg (hp a.1) (hq a.2)

theorem pos_sum {ι : Type*} (s : Finset ι) (p : ι → PS σ) (hp : ∀ i ∈ s, Pos (p i)) :
    Pos (∑ i ∈ s, p i) := by
  intro d
  rw [map_sum]
  exact Finset.sum_nonneg fun i hi => hp i hi d

theorem inv_one_sub_pos (b : PS σ) (hb : Pos b) (h0 : constantCoeff b = 0) :
    Pos (1-b)⁻¹ := by
  classical
  have hc : constantCoeff (1-b) = 1 := by simp [h0]
  intro d
  induction d using WellFoundedLT.induction with
  | ind d ih =>
    rw [coeff_inv, hc]
    split_ifs with hd
    · norm_num
    · simp only [inv_one, neg_one_mul, ← Finset.sum_neg_distrib]
      apply Finset.sum_nonneg
      intro a ha
      split_ifs with hlt
      · have hsum : a.1+a.2=d := Finset.mem_antidiagonal.mp ha
        have ha1 : a.1 ≠ 0 := by
          intro hz
          rw [hz, zero_add] at hsum
          exact hlt.ne hsum
        rw [map_sub, coeff_one, if_neg ha1, zero_sub, neg_mul, neg_neg]
        exact mul_nonneg (hb a.1) (ih a.2 hlt)
      · simp

def euler (p : PS σ) : PS σ := fun d => ((Finsupp.degree d : ℕ) : ℝ) * coeff d p

theorem coeff_euler (d : σ →₀ ℕ) (p : PS σ) :
    coeff d (euler p) = ((Finsupp.degree d : ℕ) : ℝ)*coeff d p := rfl

theorem euler_pos {p : PS σ} (hp : Pos p) : Pos (euler p) := by
  intro d
  rw [coeff_euler]
  exact mul_nonneg (Nat.cast_nonneg _) (hp d)

theorem euler_zero : euler (0 : PS σ) = 0 := by ext d; simp [coeff_euler]
theorem euler_one : euler (1 : PS σ) = 0 := by
  classical
  ext d
  rw [coeff_euler, coeff_one, map_zero]
  split_ifs with hd
  · subst d; simp
  · ring

theorem euler_add (p q : PS σ) : euler (p+q) = euler p + euler q := by
  ext d
  rw [coeff_euler, map_add, map_add, coeff_euler, coeff_euler]
  ring

theorem euler_sub (p q : PS σ) : euler (p-q) = euler p - euler q := by
  ext d
  rw [coeff_euler, map_sub, map_sub, coeff_euler, coeff_euler]
  ring

theorem euler_mul (p q : PS σ) : euler (p*q) = euler p*q + p*euler q := by
  classical
  ext d
  rw [coeff_euler, coeff_mul, map_add, coeff_mul, coeff_mul,
      Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro a ha
  rw [coeff_euler, coeff_euler, ← Finset.mem_antidiagonal.mp ha, map_add]
  push_cast
  ring

theorem euler_pow (p : PS σ) (n : ℕ) :
    euler (p^(n+1)) = C ((n+1:ℕ):ℝ) * (p^n * euler p) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ p (n+1), euler_mul, ih, pow_succ]
    simp only [Nat.cast_add, Nat.cast_one, map_add, map_one]
    ring

section Polymer

local instance propDecidable (p : Prop) : Decidable p := Classical.propDecidable p

variable {ι : Type*} [DecidableEq ι]

def Indep (C : ι → ι → Prop) (F : Finset ι) : Prop :=
  ∀ i ∈ F, ∀ j ∈ F, i ≠ j → C i j

def weight (C : ι → ι → Prop) (z : ι → PS σ) (F : Finset ι) : PS σ := by
  classical
  exact if Indep C F then ∏ v ∈ F, -z v else 0

def polymer (C : ι → ι → Prop) (z : ι → PS σ) (T : Finset ι) : PS σ :=
  ∑ F ∈ T.powerset, weight C z F

def compatibleSet (C : ι → ι → Prop) (v : ι) (T : Finset ι) : Finset ι := by
  classical
  exact T.filter (C v)

omit [DecidableEq ι] in theorem indep_empty (C : ι → ι → Prop) : Indep C ∅ := by simp [Indep]

theorem indep_insert (C : ι → ι → Prop) (hC : Symmetric C) (v : ι) (F : Finset ι)
    (hv : v ∉ F) :
    Indep C (insert v F) ↔ Indep C F ∧ ∀ u ∈ F, C v u := by
  constructor
  · intro h
    refine ⟨?_, ?_⟩
    · intro i hi j hj hn
      exact h i (Finset.mem_insert_of_mem hi) j (Finset.mem_insert_of_mem hj) hn
    · intro u hu
      exact h v (Finset.mem_insert_self _ _) u (Finset.mem_insert_of_mem hu)
        (by intro e; subst u; exact hv hu)
  · rintro ⟨hF,hvF⟩ i hi j hj hn
    rcases Finset.mem_insert.mp hi with hvi | hiF
    · subst i
      rcases Finset.mem_insert.mp hj with hvj | hjF
      · subst j; exact False.elim (hn rfl)
      · exact hvF _ hjF
    · rcases Finset.mem_insert.mp hj with hvj | hjF
      · subst j; exact hC (hvF _ hiF)
      · exact hF _ hiF _ hjF hn

theorem weight_insert (C : ι → ι → Prop) (hC : Symmetric C) (z : ι → PS σ)
    (v : ι) (F : Finset ι) (hv : v ∉ F) :
    weight C z (insert v F) =
      if ∀ u ∈ F, C v u then -z v * weight C z F else 0 := by
  classical
  unfold weight
  rw [Finset.prod_insert hv]
  by_cases h : Indep C F
  · by_cases h' : ∀ u ∈ F, C v u
    · have hh := (indep_insert C hC v F hv).2 ⟨h,h'⟩
      rw [if_pos hh, if_pos h', if_pos h]
    · have hh : ¬Indep C (insert v F) := by
        intro hh
        exact h' ((indep_insert C hC v F hv).1 hh).2
      simp [hh,h']
  · have hh : ¬Indep C (insert v F) := by
      intro hh
      exact h ((indep_insert C hC v F hv).1 hh).1
    simp [hh,h]

omit [DecidableEq ι] in theorem compatibleSet_mem (C : ι → ι → Prop) (v : ι) (T : Finset ι) (u : ι) :
    u ∈ compatibleSet C v T ↔ u ∈ T ∧ C v u := by
  classical
  simp [compatibleSet]

omit [DecidableEq ι] in theorem compatibleSet_subset (C : ι → ι → Prop) (v : ι) (T : Finset ι) :
    compatibleSet C v T ⊆ T := by
  intro u hu
  exact (compatibleSet_mem C v T u).1 hu |>.1

omit [DecidableEq ι] in theorem compatible_powerset (C : ι → ι → Prop) (v : ι) (T : Finset ι) :
    (T.powerset.filter (fun F => ∀ u ∈ F, C v u)) = (compatibleSet C v T).powerset := by
  classical
  ext F
  simp only [Finset.mem_filter, Finset.mem_powerset, Finset.subset_iff, compatibleSet_mem]
  constructor
  · rintro ⟨h,h'⟩ u hu
    exact ⟨h hu,h' u hu⟩
  · intro h
    exact ⟨fun u hu => (h hu).1, fun u hu => (h hu).2⟩

theorem polymer_insert (C : ι → ι → Prop) (hC : Symmetric C) (z : ι → PS σ)
    (v : ι) (T : Finset ι) (hv : v ∉ T) :
    polymer C z (insert v T) =
      polymer C z T - z v * polymer C z (compatibleSet C v T) := by
  classical
  unfold polymer
  rw [Finset.sum_powerset_insert hv]
  have hh : (∑ F ∈ T.powerset, weight C z (insert v F)) =
      ∑ F ∈ T.powerset, if ∀ u ∈ F, C v u then -z v*weight C z F else 0 := by
    apply Finset.sum_congr rfl
    intro F hF
    exact weight_insert C hC z v F (Finset.notMem_of_mem_powerset_of_notMem hF hv)
  rw [hh, ← Finset.sum_filter, compatible_powerset, ← Finset.mul_sum, neg_mul, sub_eq_add_neg]

omit [DecidableEq ι] in theorem polymer_empty (C : ι → ι → Prop) (z : ι → PS σ) : polymer C z ∅ = 1 := by
  classical
  simp [polymer, weight, indep_empty]

theorem polymer_const (C : ι → ι → Prop) (hC : Symmetric C) (z : ι → PS σ)
    (hz : ∀ v, constantCoeff (z v) = 0) (T : Finset ι) :
    constantCoeff (polymer C z T) = 1 := by
  classical
  induction T using Finset.induction_on with
  | empty => rw [polymer_empty, map_one]
  | insert v T hv ih => simp [polymer_insert C hC z v T hv, ih, hz]

theorem inv_mul_unit (p q : PS σ) (hp : constantCoeff p ≠ 0) (hq : constantCoeff q ≠ 0) :
    (p*q)⁻¹ = p⁻¹*q⁻¹ := by
  symm
  apply (MvPowerSeries.eq_inv_iff_mul_eq_one (show constantCoeff (p*q) ≠ 0 by rw [map_mul]; exact mul_ne_zero hp hq)).2
  calc
    _ = (p⁻¹*p)*(q⁻¹*q) := by ring
    _ = 1 := by rw [MvPowerSeries.inv_mul_cancel _ hp, MvPowerSeries.inv_mul_cancel _ hq, one_mul]

def deletionTerm (C : ι → ι → Prop) (z : ι → PS σ) (v : ι) (T : Finset ι) : PS σ :=
  z v * (polymer C z (compatibleSet C v T) * (polymer C z T)⁻¹)

omit [DecidableEq ι] in theorem deletionTerm_const (C : ι → ι → Prop) (z : ι → PS σ)
    (hz : ∀ v, constantCoeff (z v)=0) (v : ι) (T : Finset ι) :
    constantCoeff (deletionTerm C z v T)=0 := by simp [deletionTerm, hz]

theorem polymer_factor (C : ι → ι → Prop) (hC : Symmetric C) (z : ι → PS σ)
    (hz : ∀ v, constantCoeff (z v)=0) (v : ι) (T : Finset ι) (hv : v ∉ T) :
    polymer C z (insert v T) = polymer C z T * (1-deletionTerm C z v T) := by
  rw [polymer_insert C hC z v T hv, deletionTerm, mul_sub, mul_one]
  congr 1
  symm
  calc
    _ = z v * polymer C z (compatibleSet C v T) *
        ((polymer C z T)⁻¹ * polymer C z T) := by ring
    _ = _ := by rw [MvPowerSeries.inv_mul_cancel _ (by rw [polymer_const C hC z hz]; norm_num), mul_one]

theorem polymer_ratio_pos (C : ι → ι → Prop) (hC : Symmetric C) (z : ι → PS σ)
    (hz : ∀ v, constantCoeff (z v)=0) (hp : ∀ v, Pos (z v))
    (T A : Finset ι) (hAT : A ⊆ T) :
    Pos (polymer C z A * (polymer C z T)⁻¹) := by
  classical
  induction T using Finset.strongInductionOn generalizing A with
  | _ T ih =>
    by_cases h : A=T
    · subst A
      rw [MvPowerSeries.mul_inv_cancel _ (by rw [polymer_const C hC z hz]; norm_num)]
      exact pos_one
    · have hproper : A ⊂ T := Finset.ssubset_iff_subset_ne.mpr ⟨hAT,h⟩
      obtain ⟨v,hvT,hvA⟩ := Finset.exists_of_ssubset hproper
      have hU : T.erase v ⊂ T := Finset.erase_ssubset hvT
      have hAU : A ⊆ T.erase v := by intro i hi; exact Finset.mem_erase.mpr ⟨by intro e; subst i; exact hvA hi,hAT hi⟩
      have hdel : Pos (deletionTerm C z v (T.erase v)) :=
        pos_mul (hp v) (ih (T.erase v) hU _ (compatibleSet_subset C v _))
      have h0 := deletionTerm_const C z hz v (T.erase v)
      have hf := polymer_factor C hC z hz v (T.erase v) (Finset.notMem_erase _ _)
      rw [Finset.insert_erase hvT] at hf
      rw [hf, inv_mul_unit _ _ (by rw [polymer_const C hC z hz]; norm_num) (by simp [h0]), ← mul_assoc]
      exact pos_mul (ih (T.erase v) hU A hAU) (inv_one_sub_pos _ hdel h0)

def logSlope (p : PS σ) : PS σ := -(euler p)*p⁻¹

theorem logSlope_mul (p q : PS σ) (hp : constantCoeff p ≠ 0) (hq : constantCoeff q ≠ 0) :
    logSlope (p*q) = logSlope p + logSlope q := by
  unfold logSlope
  rw [euler_mul, inv_mul_unit _ _ hp hq]
  calc
    _ = (-euler p*p⁻¹)*(q*q⁻¹) + (-euler q*q⁻¹)*(p*p⁻¹) := by ring
    _ = _ := by rw [MvPowerSeries.mul_inv_cancel _ hq, MvPowerSeries.mul_inv_cancel _ hp, mul_one, mul_one]

theorem logSlope_one_sub (b : PS σ) : logSlope (1-b) = euler b*(1-b)⁻¹ := by
  unfold logSlope
  rw [euler_sub, euler_one, zero_sub, neg_neg]

theorem polymer_logSlope_pos (C : ι → ι → Prop) (hC : Symmetric C) (z : ι → PS σ)
    (hz : ∀ v, constantCoeff (z v)=0) (hp : ∀ v, Pos (z v)) (T : Finset ι) :
    Pos (logSlope (polymer C z T)) := by
  classical
  induction T using Finset.induction_on with
  | empty => rw [polymer_empty, logSlope, euler_one, neg_zero, zero_mul]; exact pos_zero
  | insert v T hv ih =>
    have hdel : Pos (deletionTerm C z v T) :=
      pos_mul (hp v) (polymer_ratio_pos C hC z hz hp T _ (compatibleSet_subset C v T))
    have h0 := deletionTerm_const C z hz v T
    rw [polymer_factor C hC z hz v T hv,
      logSlope_mul _ _ (by rw [polymer_const C hC z hz]; norm_num) (by simp [h0]),
      logSlope_one_sub]
    exact pos_add ih (pos_mul (euler_pos hdel) (inv_one_sub_pos _ hdel h0))

end Polymer

def negLog (p : PS σ) : PS σ := fun d =>
  ∑ k ∈ Finset.range ((Finsupp.degree d : ℕ)+1),
    coeff d ((1-p)^(k+1)) / ((k+1:ℕ):ℝ)

theorem coeff_negLog (p : PS σ) (d : σ →₀ ℕ) :
    coeff d (negLog p) =
      ∑ k ∈ Finset.range ((Finsupp.degree d : ℕ)+1),
        coeff d ((1-p)^(k+1)) / ((k+1:ℕ):ℝ) := rfl

theorem geom_approx (b p : PS σ) (hb : 1-b=p) (hp : constantCoeff p ≠ 0) (N : ℕ) :
    (∑ k ∈ Finset.range N, b^k) = (1-b^N)*p⁻¹ := by
  apply (MvPowerSeries.eq_mul_inv_iff_mul_eq hp).2
  rw [← hb, geom_sum_mul_neg]

theorem euler_negLog (p : PS σ) (hp : constantCoeff p = 1) :
    euler (negLog p) = logSlope p := by
  classical
  ext d
  let b : PS σ := 1-p
  let N : ℕ := (Finsupp.degree d : ℕ)+1
  have hb : 1-b=p := by dsimp [b]; ring
  have hb0 : constantCoeff b = 0 := by simp [b,hp]
  have hp0 : constantCoeff p ≠ 0 := by rw [hp]; norm_num
  have he : euler b = -euler p := by rw [show b=1-p by rfl,euler_sub,euler_one,zero_sub]
  have hpow : (N : ENat) ≤ (b^N).order := le_order_pow_of_constantCoeff_eq_zero _ hb0
  have horder : (N : ENat) ≤ (b^N*(p⁻¹*euler b)).order :=
    hpow.trans ((le_self_add : (b^N).order ≤ (b^N).order + (p⁻¹*euler b).order).trans
      (le_order_mul (f:=b^N) (g:=p⁻¹*euler b)))
  have hdN : ((Finsupp.degree d : ℕ) : ENat) < N := by exact_mod_cast Nat.lt_succ_self (Finsupp.degree d)
  have hz : coeff d (b^N*(p⁻¹*euler b)) = 0 := coeff_of_lt_order (hdN.trans_le horder)
  rw [coeff_euler, coeff_negLog, Finset.mul_sum]
  change (∑ k ∈ Finset.range N, ((Finsupp.degree d : ℕ):ℝ) *
    (coeff d (b^(k+1)) / ((k+1:ℕ):ℝ))) = _
  calc
    _ = ∑ k ∈ Finset.range N, coeff d (b^k * euler b) := by
      apply Finset.sum_congr rfl
      intro k hk
      have hh := congrArg (coeff d) (euler_pow b k)
      rw [coeff_euler, coeff_C_mul] at hh
      rw [← mul_div_assoc, hh]
      have hk0 : (((k+1:ℕ):ℝ)) ≠ 0 := by positivity
      field_simp [hk0]
    _ = coeff d ((∑ k ∈ Finset.range N, b^k) * euler b) := by
      rw [Finset.sum_mul, map_sum]
    _ = coeff d ((1-b^N)*p⁻¹*euler b) := by rw [geom_approx b p hb hp0]
    _ = coeff d (p⁻¹*euler b) := by
      rw [show (1-b^N)*p⁻¹*euler b = p⁻¹*euler b - b^N*(p⁻¹*euler b) by ring, map_sub, hz, sub_zero]
    _ = coeff d (logSlope p) := by rw [he, logSlope, mul_comm]

theorem negLog_const (p : PS σ) (hp : constantCoeff p=1) : coeff 0 (negLog p)=0 := by
  rw [coeff_negLog]
  simp [hp, coeff_zero_eq_constantCoeff_apply]

theorem negLog_pos_of_logSlope_pos (p : PS σ) (hp : constantCoeff p=1)
    (h : Pos (logSlope p)) : Pos (negLog p) := by
  intro d
  by_cases hd : d = 0
  · subst d; rw [negLog_const p hp]
  · have hh := h d
    rw [← euler_negLog p hp, coeff_euler] at hh
    have hd0 : 0 < (Finsupp.degree d : ℕ) :=
      Nat.pos_of_ne_zero (fun hz => hd ((Finsupp.degree_eq_zero_iff d).mp hz))
    exact nonneg_of_mul_nonneg_right hh (by exact_mod_cast hd0)

theorem polymer_negLog_pos {ι : Type*} [DecidableEq ι] (C : ι → ι → Prop) (hC : Symmetric C)
    (z : ι → PS σ) (hz : ∀ v, constantCoeff (z v)=0) (hp : ∀ v, Pos (z v)) (T : Finset ι) :
    Pos (negLog (polymer C z T)) :=
  negLog_pos_of_logSlope_pos _ (polymer_const C hC z hz T)
    (polymer_logSlope_pos C hC z hz hp T)

section SitePolymer

variable [DecidableEq σ]

def squarefreeDegree (S : Finset σ) : σ →₀ ℕ :=
  ∑ i ∈ S, Finsupp.single i 1

omit [DecidableEq σ] in theorem degree_squarefreeDegree (S : Finset σ) :
    Finsupp.degree (squarefreeDegree S) = S.card := by
  simp [squarefreeDegree, map_sum, Finsupp.degree_single]

omit [DecidableEq σ] in theorem squarefreeDegree_ne_zero (S : Finset σ) (hS : S ≠ ∅) : squarefreeDegree S ≠ 0 := by
  intro h
  have he := degree_squarefreeDegree S
  rw [h, map_zero] at he
  exact hS (Finset.card_eq_zero.mp he.symm)

def siteActivity (c : Finset σ → ℝ) (S : Finset σ) : PS σ :=
  if S=∅ then 0 else monomial (squarefreeDegree S) (c S)

theorem siteActivity_const (c : Finset σ → ℝ) (S : Finset σ) :
    constantCoeff (siteActivity c S) = 0 := by
  classical
  unfold siteActivity
  split_ifs with h
  · simp
  · rw [← coeff_zero_eq_constantCoeff_apply, coeff_monomial, if_neg (Ne.symm (squarefreeDegree_ne_zero S h))]

theorem siteActivity_pos (c : Finset σ → ℝ) (hc : ∀ S ≠ ∅, 0 ≤ c S) (S : Finset σ) :
    Pos (siteActivity c S) := by
  classical
  unfold siteActivity
  split_ifs with h
  · exact pos_zero
  · intro d
    rw [coeff_monomial]
    split_ifs
    · exact hc S h
    · exact le_rfl

def sitePolymer (c : Finset σ → ℝ) (S : Finset σ) : PS σ :=
  polymer (fun U V : Finset σ => Disjoint U V) (siteActivity c) (S.powerset.erase ∅)

theorem sitePolymer_negLog_pos (c : Finset σ → ℝ) (hc : ∀ S ≠ ∅, 0 ≤ c S) (S : Finset σ) :
    Pos (negLog (sitePolymer c S)) :=
  polymer_negLog_pos (fun U V : Finset σ => Disjoint U V) (by intro U V h; exact h.symm) _
    (siteActivity_const c) (siteActivity_pos c hc) _

end SitePolymer

section ComplexSpecialization

def complexPolymer {ι : Type*} (C : ι → ι → Prop) (z : ι → MvPowerSeries σ ℂ)
    (T : Finset ι) : MvPowerSeries σ ℂ := by
  classical
  exact ∑ F ∈ T.powerset, if Indep C F then ∏ v ∈ F, -z v else 0

theorem map_polymer_complex {ι : Type*} (C : ι → ι → Prop) (z : ι → PS σ) (T : Finset ι) :
    MvPowerSeries.map (algebraMap ℝ ℂ) (polymer C z T) =
      complexPolymer C (fun v => MvPowerSeries.map (algebraMap ℝ ℂ) (z v)) T := by
  classical
  unfold polymer complexPolymer
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro F hF
  unfold weight
  split_ifs <;> simp [map_prod]

def negLogComplex (p : MvPowerSeries σ ℂ) : MvPowerSeries σ ℂ := fun d =>
  ∑ k ∈ Finset.range ((Finsupp.degree d : ℕ)+1),
    coeff d ((1-p)^(k+1)) / ((k+1:ℕ):ℂ)

theorem coeff_negLogComplex (p : MvPowerSeries σ ℂ) (d : σ →₀ ℕ) :
    coeff d (negLogComplex p) =
      ∑ k ∈ Finset.range ((Finsupp.degree d : ℕ)+1),
        coeff d ((1-p)^(k+1)) / ((k+1:ℕ):ℂ) := rfl

theorem map_negLog_complex (p : PS σ) :
    MvPowerSeries.map (algebraMap ℝ ℂ) (negLog p) =
      negLogComplex (MvPowerSeries.map (algebraMap ℝ ℂ) p) := by
  ext d
  rw [coeff_map, coeff_negLog, coeff_negLogComplex, map_sum]
  apply Finset.sum_congr rfl
  intro k hk
  rw [map_div₀, map_natCast, ← coeff_map, map_pow, map_sub, map_one]

def complexPos (p : MvPowerSeries σ ℂ) : Prop :=
  ∀ d : σ →₀ ℕ, 0 ≤ (coeff d p).re ∧ (coeff d p).im = 0

theorem map_complex_pos (p : PS σ) (hp : Pos p) :
    complexPos (MvPowerSeries.map (algebraMap ℝ ℂ) p) := by
  intro d
  rw [coeff_map]
  exact ⟨hp d, Complex.ofReal_im _⟩

variable [DecidableEq σ]

def siteActivityComplex (c : Finset σ → ℂ) (S : Finset σ) : MvPowerSeries σ ℂ :=
  if S=∅ then 0 else monomial (squarefreeDegree S) (c S)

theorem map_siteActivity_complex (c : Finset σ → ℂ) (hc : ∀ S ≠ ∅, (c S).im=0) (S : Finset σ) :
    MvPowerSeries.map (algebraMap ℝ ℂ) (siteActivity (fun U => (c U).re) S) =
      siteActivityComplex c S := by
  unfold siteActivity siteActivityComplex
  split_ifs with hs
  · rw [map_zero]
  · rw [map_monomial]
    congr 1
    apply Complex.ext <;> simp [hc S hs]

def sitePolymerComplex (c : Finset σ → ℂ) (S : Finset σ) : MvPowerSeries σ ℂ :=
  complexPolymer (fun U V : Finset σ => Disjoint U V) (siteActivityComplex c) (S.powerset.erase ∅)

theorem map_sitePolymer_complex (c : Finset σ → ℂ) (hc : ∀ S ≠ ∅, (c S).im=0) (S : Finset σ) :
    MvPowerSeries.map (algebraMap ℝ ℂ) (sitePolymer (fun U => (c U).re) S) =
      sitePolymerComplex c S := by
  unfold sitePolymer sitePolymerComplex
  rw [map_polymer_complex]
  congr 1
  funext U
  exact map_siteActivity_complex c hc U

theorem sitePolymerComplex_negLog_pos (c : Finset σ → ℂ)
    (hc : ∀ S ≠ ∅, 0 ≤ (c S).re) (him : ∀ S ≠ ∅, (c S).im=0) (S : Finset σ) :
    complexPos (negLogComplex (sitePolymerComplex c S)) := by
  rw [← map_sitePolymer_complex c him S, ← map_negLog_complex]
  exact map_complex_pos _ (sitePolymer_negLog_pos _ hc S)

end ComplexSpecialization

section SquarefreeRecovery

theorem negLog_mul (p q : PS σ) (hp : constantCoeff p=1) (hq : constantCoeff q=1) :
    negLog (p*q) = negLog p + negLog q := by
  have hpq : constantCoeff (p*q)=1 := by simp [hp,hq]
  have he : euler (negLog (p*q)) = euler (negLog p+negLog q) := by
    rw [euler_negLog _ hpq, euler_add, euler_negLog _ hp, euler_negLog _ hq,
      logSlope_mul _ _ (by rw [hp]; norm_num) (by rw [hq]; norm_num)]
  ext d
  by_cases hd : d=0
  · subst d
    rw [negLog_const _ hpq, map_add, negLog_const _ hp, negLog_const _ hq, zero_add]
  · have h := congrArg (coeff d) he
    rw [coeff_euler, coeff_euler] at h
    have hdeg : ((Finsupp.degree d : ℕ):ℝ) ≠ 0 := by exact_mod_cast (fun hz => hd ((Finsupp.degree_eq_zero_iff d).mp hz))
    exact mul_left_cancel₀ hdeg h

theorem negLog_one : negLog (1 : PS σ) = 0 := by
  ext d
  simp [coeff_negLog]

theorem negLog_prod {ι : Type*} (s : Finset ι) (p : ι → PS σ)
    (hp : ∀ i ∈ s, constantCoeff (p i)=1) :
    negLog (∏ i ∈ s, p i) = ∑ i ∈ s, negLog (p i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [negLog_one]
  | insert i s hi ih =>
    have hpi := hp i (Finset.mem_insert_self _ _)
    have hps : ∀ j ∈ s, constantCoeff (p j)=1 := fun j hj => hp j (Finset.mem_insert_of_mem hj)
    have hc : constantCoeff (∏ j ∈ s, p j)=1 := by
      rw [map_prod]
      exact Finset.prod_eq_one hps
    rw [Finset.prod_insert hi, Finset.sum_insert hi, negLog_mul _ _ hpi hc, ih hps]

def AgreeBelow (d : σ →₀ ℕ) (p q : PS σ) : Prop :=
  ∀ e ≤ d, coeff e p = coeff e q

theorem agree_mul {d : σ →₀ ℕ} {p q p' q' : PS σ}
    (hp : AgreeBelow d p p') (hq : AgreeBelow d q q') :
    AgreeBelow d (p*q) (p'*q') := by
  classical
  intro e he
  rw [coeff_mul, coeff_mul]
  apply Finset.sum_congr rfl
  intro a ha
  have hh := Finset.mem_antidiagonal.mp ha
  have h1 : a.1 ≤ e := by rw [← hh]; exact le_self_add
  have h2 : a.2 ≤ e := by rw [← hh]; exact le_add_self
  rw [hp _ (h1.trans he), hq _ (h2.trans he)]

theorem agree_pow {d : σ →₀ ℕ} {p q : PS σ} (h : AgreeBelow d p q) (k : ℕ) :
    AgreeBelow d (p^k) (q^k) := by
  induction k with
  | zero => simp [AgreeBelow]
  | succ k ih =>
    rw [pow_succ, pow_succ]
    exact agree_mul ih h

theorem agree_negLog_coeff {d : σ →₀ ℕ} {p q : PS σ} (h : AgreeBelow d p q) :
    coeff d (negLog p) = coeff d (negLog q) := by
  have hb : AgreeBelow d (1-p) (1-q) := by
    intro e he; rw [map_sub, map_sub, h e he]
  rw [coeff_negLog, coeff_negLog]
  apply Finset.sum_congr rfl
  intro k hk
  rw [agree_pow hb (k+1) d le_rfl]

variable [DecidableEq σ]

theorem squarefreeDegree_apply (S : Finset σ) (i : σ) :
    squarefreeDegree S i = if i ∈ S then 1 else 0 := by
  classical
  unfold squarefreeDegree
  simp [Finsupp.finset_sum_apply, Finsupp.single_apply, Finset.sum_ite_eq']

theorem squarefreeDegree_injective : Function.Injective (squarefreeDegree (σ:=σ)) := by
  intro S T h
  ext i
  have he := congrArg (fun f : σ →₀ ℕ => f i) h
  change squarefreeDegree S i = squarefreeDegree T i at he
  rw [squarefreeDegree_apply, squarefreeDegree_apply] at he
  by_cases hs : i∈S <;> by_cases ht : i∈T <;> simp_all

def siteProduct (c : Finset σ → ℝ) (S : Finset σ) : PS σ :=
  ∏ U ∈ S.powerset.erase ∅, (1-siteActivity c U)

theorem neg_siteActivity (c : Finset σ → ℝ) (U : Finset σ) (hU : U≠∅) :
    -siteActivity c U = monomial (squarefreeDegree U) (-c U) := by
  simp [siteActivity,hU]

theorem overlapping_product_zero (c : Finset σ → ℝ) (F : Finset (Finset σ))
    (hF : ∀ U∈F, U≠∅) (hbad : ¬Indep (fun U V : Finset σ => Disjoint U V) F)
    (R : Finset σ) (d : σ →₀ ℕ) (hd : d≤squarefreeDegree R) :
    coeff d (∏ U∈F, -siteActivity c U)=0 := by
  classical
  have hm : (∏ U∈F, -siteActivity c U) =
      ∏ U∈F, monomial (squarefreeDegree U) (-c U) := by
    apply Finset.prod_congr rfl
    intro U hU
    exact neg_siteActivity c U (hF U hU)
  rw [hm, prod_monomial, coeff_monomial]
  apply if_neg
  intro he
  unfold Indep at hbad
  push Not at hbad
  obtain ⟨U,hU,V,hV,hne,hdis⟩ := hbad
  obtain ⟨i,hiU,hiV⟩ := Finset.not_disjoint_iff.mp hdis
  have hsub : ({U,V} : Finset (Finset σ)) ⊆ F := by simp [Finset.insert_subset,hU,hV]
  have hsum : 2 ≤ ∑ W∈F, squarefreeDegree W i := by
    calc
      2 = ∑ W ∈ ({U,V} : Finset (Finset σ)), squarefreeDegree W i := by
        rw [Finset.sum_insert (show U ∉ ({V}:Finset (Finset σ)) by simpa using hne), Finset.sum_singleton,
          squarefreeDegree_apply, squarefreeDegree_apply, if_pos hiU, if_pos hiV]
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => Nat.zero_le _)
  have hh := congrArg (fun e : σ →₀ ℕ => e i) he
  simp only [Finsupp.finset_sum_apply] at hh
  have hd' := hd i
  rw [squarefreeDegree_apply] at hd'
  split_ifs at hd' <;> omega

theorem sitePolymer_agree_product (c : Finset σ → ℝ) (S R : Finset σ) :
    AgreeBelow (squarefreeDegree R) (sitePolymer c S) (siteProduct c S) := by
  classical
  intro d hd
  unfold sitePolymer siteProduct polymer
  simp only [sub_eq_add_neg, Finset.prod_one_add, map_sum]
  apply Finset.sum_congr rfl
  intro F hF
  unfold weight
  split_ifs with hf
  · rfl
  · rw [map_zero]
    symm
    apply overlapping_product_zero c F _ hf R d hd
    intro U hU
    exact (Finset.mem_erase.mp (Finset.mem_powerset.mp hF hU)).1

theorem monomial_pow_squarefree_zero (c : ℝ) (U R : Finset σ) (hU : U≠∅) (d : σ →₀ ℕ)
    (hd : d≤squarefreeDegree R) (k : ℕ) (hk : 2≤k) :
    coeff d ((monomial (squarefreeDegree U) c)^k)=0 := by
  classical
  rw [monomial_pow, coeff_monomial]
  apply if_neg
  intro he
  obtain ⟨i,hi⟩ := Finset.nonempty_iff_ne_empty.mpr hU
  have he' := congrArg (fun e : σ →₀ ℕ => e i) he
  simp [Finsupp.nsmul_apply, squarefreeDegree_apply, hi] at he'
  have hh := hd i
  rw [squarefreeDegree_apply] at hh
  split_ifs at hh <;> omega

theorem negLog_one_sub_siteActivity_squarefree (c : Finset σ → ℝ) (U R : Finset σ)
    (hU : U≠∅) :
    coeff (squarefreeDegree R) (negLog (1-siteActivity c U)) =
      coeff (squarefreeDegree R) (siteActivity c U) := by
  classical
  rw [coeff_negLog]
  simp only [sub_sub_cancel]
  rw [Finset.sum_eq_single 0]
  · simp
  · intro k hk hne
    rw [siteActivity, if_neg hU, monomial_pow_squarefree_zero (c U) U R hU _ le_rfl (k+1) (by omega), zero_div]
  · intro h
    exact False.elim (h (Finset.mem_range.mpr (by omega)))

theorem squarefree_log_recovery (c : Finset σ → ℝ) (S R : Finset σ) (hR : R≠∅) (hRS : R⊆S) :
    coeff (squarefreeDegree R) (negLog (sitePolymer c S)) = c R := by
  classical
  rw [agree_negLog_coeff (sitePolymer_agree_product c S R), siteProduct, negLog_prod]
  · rw [map_sum]
    have hh : (∑ U ∈ S.powerset.erase ∅,
        coeff (squarefreeDegree R) (negLog (1-siteActivity c U))) =
        ∑ U ∈ S.powerset.erase ∅, if U=R then c U else 0 := by
      apply Finset.sum_congr rfl
      intro U hU
      have hne := (Finset.mem_erase.mp hU).1
      rw [negLog_one_sub_siteActivity_squarefree c U R hne, siteActivity, if_neg hne, coeff_monomial]
      by_cases h : U=R
      · subst U; simp
      · have h' : squarefreeDegree R ≠ squarefreeDegree U := by
          intro he; exact h (squarefreeDegree_injective he).symm
        rw [if_neg h', if_neg h]
    rw [hh, Finset.sum_ite_eq', if_pos (Finset.mem_erase.mpr ⟨hR, Finset.mem_powerset.mpr hRS⟩)]
  · intro U hU
    simp [siteActivity_const]

def MultiaffineOn (S : Finset σ) (p : PS σ) : Prop :=
  ∀ d, ¬ d ≤ squarefreeDegree S → coeff d p=0

theorem disjoint_sum_degree_le (F : Finset (Finset σ)) (S : Finset σ)
    (hF : ∀ U∈F, U⊆S) (h : Indep (fun U V : Finset σ => Disjoint U V) F) :
    (∑ U∈F, squarefreeDegree U) ≤ squarefreeDegree S := by
  classical
  intro i
  have hcard : ((F.filter fun U => i∈U).card) ≤ (if i∈S then 1 else 0) := by
    by_cases hi : i∈S
    · rw [if_pos hi, Finset.card_le_one_iff]
      intro U V hU hV
      have hu := Finset.mem_filter.mp hU
      have hv := Finset.mem_filter.mp hV
      by_contra hne
      exact Finset.disjoint_left.mp (h U hu.1 V hv.1 hne) hu.2 hv.2
    · rw [if_neg hi]
      apply Nat.le_of_eq
      apply Finset.card_eq_zero.mpr
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro U hu
      exact hi (hF U (Finset.mem_filter.mp hu).1 (Finset.mem_filter.mp hu).2)
  simpa [Finsupp.finset_sum_apply, squarefreeDegree_apply] using hcard

theorem sitePolymer_multiaffine (c : Finset σ → ℝ) (S : Finset σ) :
    MultiaffineOn S (sitePolymer c S) := by
  classical
  intro d hd
  unfold sitePolymer polymer
  rw [map_sum]
  apply Finset.sum_eq_zero
  intro F hF
  unfold weight
  split_ifs with hi
  · have hm : (∏ U∈F, -siteActivity c U) =
        ∏ U∈F, monomial (squarefreeDegree U) (-c U) := by
      apply Finset.prod_congr rfl
      intro U hU
      exact neg_siteActivity c U (Finset.mem_erase.mp (Finset.mem_powerset.mp hF hU)).1
    rw [hm, prod_monomial, coeff_monomial]
    apply if_neg
    intro he
    apply hd
    rw [he]
    exact disjoint_sum_degree_le F S
      (fun U hU => Finset.mem_powerset.mp (Finset.mem_erase.mp (Finset.mem_powerset.mp hF hU)).2) hi
  · simp

theorem squarefreeDegree_support (S : Finset σ) (d : σ →₀ ℕ) (hd : d≤squarefreeDegree S) :
    squarefreeDegree d.support = d := by
  ext i
  simp only [squarefreeDegree_apply, Finsupp.mem_support_iff]
  have hi := hd i
  rw [squarefreeDegree_apply] at hi
  split_ifs with hn <;> split_ifs at hi <;> omega

theorem support_subset_of_le_squarefree (S : Finset σ) (d : σ →₀ ℕ) (hd : d≤squarefreeDegree S) :
    d.support ⊆ S := by
  intro i hi
  have h := hd i
  rw [squarefreeDegree_apply] at h
  rw [Finsupp.mem_support_iff] at hi
  by_contra hni
  rw [if_neg hni] at h
  omega

omit [DecidableEq σ] in theorem logSlope_recurrence (p : PS σ) (hp : constantCoeff p=1) :
    euler (negLog p)*p = -euler p := by
  rw [euler_negLog p hp, logSlope, mul_assoc,
    MvPowerSeries.inv_mul_cancel _ (by rw [hp]; norm_num), mul_one]

theorem multiaffine_log_injective (S : Finset σ) (p q : PS σ)
    (hp0 : constantCoeff p=1) (hq0 : constantCoeff q=1)
    (hp : MultiaffineOn S p) (hq : MultiaffineOn S q)
    (hlog : AgreeBelow (squarefreeDegree S) (negLog p) (negLog q)) :
    p=q := by
  classical
  ext d
  induction d using WellFoundedLT.induction with
  | ind d ih =>
    by_cases hd0 : d=0
    · subst d; rw [coeff_zero_eq_constantCoeff_apply, coeff_zero_eq_constantCoeff_apply, hp0, hq0]
    · by_cases hd : d ≤ squarefreeDegree S
      · have he : coeff d (euler (negLog p)*p) = coeff d (euler (negLog q)*q) := by
          rw [coeff_mul, coeff_mul]
          apply Finset.sum_congr rfl
          intro a ha
          have hh := Finset.mem_antidiagonal.mp ha
          have h1 : a.1≤d := by rw [←hh]; exact le_self_add
          have h2 : a.2≤d := by rw [←hh]; exact le_add_self
          rw [coeff_euler, coeff_euler, hlog _ (h1.trans hd)]
          by_cases hzero : a.1=0
          · simp [hzero]
          · have hne : a.2 ≠ d := by
              intro he
              rw [←he] at hh
              apply hzero
              apply add_right_cancel (b:=a.2)
              simpa using hh
            rw [ih _ (lt_of_le_of_ne h2 hne)]
        rw [logSlope_recurrence p hp0, logSlope_recurrence q hq0,
          map_neg, map_neg, coeff_euler, coeff_euler] at he
        have hdeg : ((Finsupp.degree d : ℕ):ℝ) ≠ 0 := by
          exact_mod_cast (fun hz => hd0 ((Finsupp.degree_eq_zero_iff d).mp hz))
        exact mul_left_cancel₀ hdeg (neg_injective he)
      · rw [hp d hd, hq d hd]

theorem sitePolymer_const (c : Finset σ → ℝ) (S : Finset σ) :
    constantCoeff (sitePolymer c S)=1 :=
  polymer_const _ (by intro U V h; exact h.symm) _ (siteActivity_const c) _

theorem multiaffine_polymer_inversion (S : Finset σ) (p : PS σ)
    (hp0 : constantCoeff p=1) (hp : MultiaffineOn S p) :
    p=sitePolymer (fun R => coeff (squarefreeDegree R) (negLog p)) S := by
  let c : Finset σ → ℝ := fun R => coeff (squarefreeDegree R) (negLog p)
  apply multiaffine_log_injective S p (sitePolymer c S) hp0 (sitePolymer_const c S) hp (sitePolymer_multiaffine c S)
  intro d hd
  by_cases h : d=0
  · subst d; rw [negLog_const p hp0, negLog_const _ (sitePolymer_const c S)]
  · have hs : d.support ≠ ∅ := by
      intro hz
      apply h
      exact Finsupp.support_eq_empty.mp hz
    have hsub := support_subset_of_le_squarefree S d hd
    have he := squarefreeDegree_support S d hd
    rw [←he, squarefree_log_recovery c S d.support hs hsub]

theorem real_multiaffine_negLog_iff [Fintype σ] (p : PS σ) (hp0 : constantCoeff p=1)
    (hp : MultiaffineOn (Finset.univ : Finset σ) p) :
    Pos (negLog p) ↔ ∀ R : Finset σ, R≠∅ → 0 ≤ coeff (squarefreeDegree R) (negLog p) := by
  constructor
  · intro h R hR
    exact h _
  · intro h
    rw [multiaffine_polymer_inversion _ p hp0 hp]
    exact sitePolymer_negLog_pos _ h _

theorem complex_squarefree_log_recovery (c : Finset σ → ℂ) (him : ∀ R≠∅, (c R).im=0)
    (S R : Finset σ) (hR : R≠∅) (hRS : R⊆S) :
    coeff (squarefreeDegree R) (negLogComplex (sitePolymerComplex c S)) = c R := by
  rw [← map_sitePolymer_complex c him S, ← map_negLog_complex, coeff_map,
    squarefree_log_recovery _ S R hR hRS]
  apply Complex.ext <;> simp [him R hR]

theorem complex_sitePolymer_iff [Fintype σ] (c : Finset σ → ℂ) (him : ∀ R≠∅, (c R).im=0) :
    complexPos (negLogComplex (sitePolymerComplex c (Finset.univ : Finset σ))) ↔
      ∀ R : Finset σ, R≠∅ → 0 ≤ (c R).re := by
  constructor
  · intro h R hR
    have hh := (h (squarefreeDegree R)).1
    rwa [complex_squarefree_log_recovery c him _ R hR (Finset.subset_univ R)] at hh
  · intro h
    exact sitePolymerComplex_negLog_pos c h him _

end SquarefreeRecovery

section ComplexInversion

def eulerCpx (p : MvPowerSeries σ ℂ) : MvPowerSeries σ ℂ := fun d => ((Finsupp.degree d : ℕ) : ℂ) * coeff d p

theorem coeff_eulerCpx (d : σ →₀ ℕ) (p : MvPowerSeries σ ℂ) :
    coeff d (eulerCpx p) = ((Finsupp.degree d : ℕ) : ℂ)*coeff d p := rfl

theorem euler_zeroCpx : eulerCpx (0 : MvPowerSeries σ ℂ) = 0 := by ext d; simp [coeff_eulerCpx]
theorem euler_oneCpx : eulerCpx (1 : MvPowerSeries σ ℂ) = 0 := by
  classical
  ext d
  rw [coeff_eulerCpx, coeff_one, map_zero]
  split_ifs with hd
  · subst d; simp
  · ring

theorem euler_addCpx (p q : MvPowerSeries σ ℂ) : eulerCpx (p+q) = eulerCpx p + eulerCpx q := by
  ext d
  rw [coeff_eulerCpx, map_add, map_add, coeff_eulerCpx, coeff_eulerCpx]
  ring

theorem euler_subCpx (p q : MvPowerSeries σ ℂ) : eulerCpx (p-q) = eulerCpx p - eulerCpx q := by
  ext d
  rw [coeff_eulerCpx, map_sub, map_sub, coeff_eulerCpx, coeff_eulerCpx]
  ring

theorem euler_mulCpx (p q : MvPowerSeries σ ℂ) : eulerCpx (p*q) = eulerCpx p*q + p*eulerCpx q := by
  classical
  ext d
  rw [coeff_eulerCpx, coeff_mul, map_add, coeff_mul, coeff_mul,
      Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro a ha
  rw [coeff_eulerCpx, coeff_eulerCpx, ← Finset.mem_antidiagonal.mp ha, map_add]
  push_cast
  ring

theorem euler_powCpx (p : MvPowerSeries σ ℂ) (n : ℕ) :
    eulerCpx (p^(n+1)) = C ((n+1:ℕ):ℂ) * (p^n * eulerCpx p) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ p (n+1), euler_mulCpx, ih, pow_succ]
    simp only [Nat.cast_add, Nat.cast_one, map_add, map_one]
    ring

def logSlopeCpx (p : MvPowerSeries σ ℂ) : MvPowerSeries σ ℂ := -(eulerCpx p)*p⁻¹

theorem geom_approxCpx (b p : MvPowerSeries σ ℂ) (hb : 1-b=p) (hp : constantCoeff p ≠ 0) (N : ℕ) :
    (∑ k ∈ Finset.range N, b^k) = (1-b^N)*p⁻¹ := by
  apply (MvPowerSeries.eq_mul_inv_iff_mul_eq hp).2
  rw [← hb, geom_sum_mul_neg]

theorem euler_negLogCpx (p : MvPowerSeries σ ℂ) (hp : constantCoeff p = 1) :
    eulerCpx (negLogComplex p) = logSlopeCpx p := by
  classical
  ext d
  let b : MvPowerSeries σ ℂ := 1-p
  let N : ℕ := (Finsupp.degree d : ℕ)+1
  have hb : 1-b=p := by dsimp [b]; ring
  have hb0 : constantCoeff b = 0 := by simp [b,hp]
  have hp0 : constantCoeff p ≠ 0 := by rw [hp]; norm_num
  have he : eulerCpx b = -eulerCpx p := by rw [show b=1-p by rfl,euler_subCpx,euler_oneCpx,zero_sub]
  have hpow : (N : ENat) ≤ (b^N).order := le_order_pow_of_constantCoeff_eq_zero _ hb0
  have horder : (N : ENat) ≤ (b^N*(p⁻¹*eulerCpx b)).order :=
    hpow.trans ((le_self_add : (b^N).order ≤ (b^N).order + (p⁻¹*eulerCpx b).order).trans
      (le_order_mul (f:=b^N) (g:=p⁻¹*eulerCpx b)))
  have hdN : ((Finsupp.degree d : ℕ) : ENat) < N := by exact_mod_cast Nat.lt_succ_self (Finsupp.degree d)
  have hz : coeff d (b^N*(p⁻¹*eulerCpx b)) = 0 := coeff_of_lt_order (hdN.trans_le horder)
  rw [coeff_eulerCpx, coeff_negLogComplex, Finset.mul_sum]
  change (∑ k ∈ Finset.range N, ((Finsupp.degree d : ℕ):ℂ) *
    (coeff d (b^(k+1)) / ((k+1:ℕ):ℂ))) = _
  calc
    _ = ∑ k ∈ Finset.range N, coeff d (b^k * eulerCpx b) := by
      apply Finset.sum_congr rfl
      intro k hk
      have hh := congrArg (coeff d) (euler_powCpx b k)
      rw [coeff_eulerCpx, coeff_C_mul] at hh
      rw [← mul_div_assoc, hh]
      have hk0 : (((k+1:ℕ):ℂ)) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero k
      field_simp [hk0]
    _ = coeff d ((∑ k ∈ Finset.range N, b^k) * eulerCpx b) := by
      rw [Finset.sum_mul, map_sum]
    _ = coeff d ((1-b^N)*p⁻¹*eulerCpx b) := by rw [geom_approxCpx b p hb hp0]
    _ = coeff d (p⁻¹*eulerCpx b) := by
      rw [show (1-b^N)*p⁻¹*eulerCpx b = p⁻¹*eulerCpx b - b^N*(p⁻¹*eulerCpx b) by ring, map_sub, hz, sub_zero]
    _ = coeff d (logSlopeCpx p) := by rw [he, logSlopeCpx, mul_comm]

theorem negLog_constCpx (p : MvPowerSeries σ ℂ) (hp : constantCoeff p=1) : coeff 0 (negLogComplex p)=0 := by
  rw [coeff_negLogComplex]
  simp [hp, coeff_zero_eq_constantCoeff_apply]

variable [DecidableEq σ]

def AgreeBelowCpx (d : σ →₀ ℕ) (p q : MvPowerSeries σ ℂ) : Prop :=
  ∀ e ≤ d, coeff e p = coeff e q

def MultiaffineOnCpx (S : Finset σ) (p : MvPowerSeries σ ℂ) : Prop :=
  ∀ d, ¬ d ≤ squarefreeDegree S → coeff d p=0

omit [DecidableEq σ] in theorem logSlope_recurrenceCpx (p : MvPowerSeries σ ℂ) (hp : constantCoeff p=1) :
    eulerCpx (negLogComplex p)*p = -eulerCpx p := by
  rw [euler_negLogCpx p hp, logSlopeCpx, mul_assoc,
    MvPowerSeries.inv_mul_cancel _ (by rw [hp]; norm_num), mul_one]

theorem multiaffine_log_injectiveCpx (S : Finset σ) (p q : MvPowerSeries σ ℂ)
    (hp0 : constantCoeff p=1) (hq0 : constantCoeff q=1)
    (hp : MultiaffineOnCpx S p) (hq : MultiaffineOnCpx S q)
    (hlog : AgreeBelowCpx (squarefreeDegree S) (negLogComplex p) (negLogComplex q)) :
    p=q := by
  classical
  ext d
  induction d using WellFoundedLT.induction with
  | ind d ih =>
    by_cases hd0 : d=0
    · subst d; rw [coeff_zero_eq_constantCoeff_apply, coeff_zero_eq_constantCoeff_apply, hp0, hq0]
    · by_cases hd : d ≤ squarefreeDegree S
      · have he : coeff d (eulerCpx (negLogComplex p)*p) = coeff d (eulerCpx (negLogComplex q)*q) := by
          rw [coeff_mul, coeff_mul]
          apply Finset.sum_congr rfl
          intro a ha
          have hh := Finset.mem_antidiagonal.mp ha
          have h1 : a.1≤d := by rw [←hh]; exact le_self_add
          have h2 : a.2≤d := by rw [←hh]; exact le_add_self
          rw [coeff_eulerCpx, coeff_eulerCpx, hlog _ (h1.trans hd)]
          by_cases hzero : a.1=0
          · simp [hzero]
          · have hne : a.2 ≠ d := by
              intro he
              rw [←he] at hh
              apply hzero
              apply add_right_cancel (b:=a.2)
              simpa using hh
            rw [ih _ (lt_of_le_of_ne h2 hne)]
        rw [logSlope_recurrenceCpx p hp0, logSlope_recurrenceCpx q hq0,
          map_neg, map_neg, coeff_eulerCpx, coeff_eulerCpx] at he
        have hdeg : ((Finsupp.degree d : ℕ):ℂ) ≠ 0 := by
          exact_mod_cast (fun hz => hd0 ((Finsupp.degree_eq_zero_iff d).mp hz))
        exact mul_left_cancel₀ hdeg (neg_injective he)
      · rw [hp d hd, hq d hd]


theorem complex_sitePolymer_const (c : Finset σ → ℂ) (him : ∀ R≠∅, (c R).im=0) (S : Finset σ) :
    constantCoeff (sitePolymerComplex c S)=1 := by
  rw [← map_sitePolymer_complex c him S, constantCoeff_map, sitePolymer_const, map_one]

theorem complex_sitePolymer_multiaffine (c : Finset σ → ℂ) (him : ∀ R≠∅, (c R).im=0) (S : Finset σ) :
    MultiaffineOnCpx S (sitePolymerComplex c S) := by
  intro d hd
  rw [← map_sitePolymer_complex c him S, coeff_map,
    sitePolymer_multiaffine _ S d hd, map_zero]

theorem complex_multiaffine_polymer_inversion (S : Finset σ) (p : MvPowerSeries σ ℂ)
    (hp0 : constantCoeff p=1) (hp : MultiaffineOnCpx S p)
    (him : ∀ R : Finset σ, R≠∅ → (coeff (squarefreeDegree R) (negLogComplex p)).im=0) :
    p=sitePolymerComplex (fun R => coeff (squarefreeDegree R) (negLogComplex p)) S := by
  let c : Finset σ → ℂ := fun R => coeff (squarefreeDegree R) (negLogComplex p)
  apply multiaffine_log_injectiveCpx S p (sitePolymerComplex c S) hp0
    (complex_sitePolymer_const c him S) hp (complex_sitePolymer_multiaffine c him S)
  intro d hd
  by_cases h : d=0
  · subst d; rw [negLog_constCpx p hp0, negLog_constCpx _ (complex_sitePolymer_const c him S)]
  · have hs : d.support ≠ ∅ := by
      intro hz
      apply h
      exact Finsupp.support_eq_empty.mp hz
    have hsub := support_subset_of_le_squarefree S d hd
    have he := squarefreeDegree_support S d hd
    rw [←he, complex_squarefree_log_recovery c him S d.support hs hsub]

theorem complex_multiaffine_negLog_iff [Fintype σ] (p : MvPowerSeries σ ℂ)
    (hp0 : constantCoeff p=1) (hp : MultiaffineOnCpx (Finset.univ : Finset σ) p) :
    complexPos (negLogComplex p) ↔
      ∀ R : Finset σ, R≠∅ → 0 ≤ (coeff (squarefreeDegree R) (negLogComplex p)).re ∧
        (coeff (squarefreeDegree R) (negLogComplex p)).im=0 := by
  constructor
  · intro h R _
    exact h _
  · intro h
    have him : ∀ R : Finset σ, R≠∅ → (coeff (squarefreeDegree R) (negLogComplex p)).im=0 :=
      fun R hR => (h R hR).2
    rw [complex_multiaffine_polymer_inversion _ p hp0 hp him]
    exact sitePolymerComplex_negLog_pos _ (fun R hR => (h R hR).1) him _

end ComplexInversion

section Determinant

variable [Fintype σ] [DecidableEq σ]

def countMatrix (K : Matrix σ σ ℂ) : Matrix σ σ (MvPowerSeries σ ℂ) :=
  1 - Matrix.diagonal X * K.map C

def countDet (K : Matrix σ σ ℂ) : MvPowerSeries σ ℂ :=
  (countMatrix K).det

def rowDelta (π : Equiv.Perm σ) (i : σ) : ℂ :=
  if i=π i then 1 else 0

omit [Fintype σ] [DecidableEq σ] in theorem C_as_monomial (a : ℂ) : (C a : MvPowerSeries σ ℂ) = monomial 0 a := rfl

theorem countMatrix_row (K : Matrix σ σ ℂ) (π : Equiv.Perm σ) (i : σ) :
    countMatrix K i (π i) =
      monomial (Finsupp.single i 1) (-K i (π i)) + C (rowDelta π i) := by
  simp only [countMatrix, Matrix.sub_apply, Matrix.diagonal_mul, Matrix.map_apply, Matrix.one_apply,
    rowDelta, X_def, C_as_monomial, monomial_mul_monomial, add_zero, one_mul, map_neg]
  split_ifs <;> simp [sub_eq_add_neg, add_comm]

theorem countDet_expansion (K : Matrix σ σ ℂ) :
    countDet K =
      ∑ π : Equiv.Perm σ, Equiv.Perm.sign π •
        ∑ U ∈ (Finset.univ : Finset σ).powerset,
          monomial (squarefreeDegree U)
            ((∏ i∈U, -K i (π i))*(∏ i ∈ Finset.univ\U, rowDelta π i)) := by
  classical
  unfold countDet
  rw [← Matrix.det_transpose, Matrix.det_apply]
  apply Finset.sum_congr rfl
  intro π hπ
  congr 1
  simp only [Matrix.transpose_apply, countMatrix_row]
  rw [Finset.prod_add]
  apply Finset.sum_congr rfl
  intro U hU
  rw [prod_monomial, ← map_prod, C_as_monomial, monomial_mul_monomial, add_zero]
  rfl

theorem countDet_const (K : Matrix σ σ ℂ) : constantCoeff (countDet K)=1 := by
  unfold countDet
  rw [RingHom.map_det]
  have h : (countMatrix K).map constantCoeff = 1 := by
    ext i j
    simp [countMatrix, Matrix.diagonal_mul, Matrix.one_apply]
  change ((countMatrix K).map constantCoeff).det = 1
  rw [h, Matrix.det_one]

omit [Fintype σ] in theorem squarefreeDegree_mono (S T : Finset σ) (h : S⊆T) :
    squarefreeDegree S ≤ squarefreeDegree T := by
  intro i
  simp only [squarefreeDegree_apply]
  split_ifs with hS hT hT
  · rfl
  · exact False.elim (hT (h hS))
  · norm_num
  · rfl

theorem countDet_multiaffine (K : Matrix σ σ ℂ) :
    MultiaffineOnCpx (Finset.univ : Finset σ) (countDet K) := by
  classical
  intro d hd
  rw [countDet_expansion, map_sum]
  apply Finset.sum_eq_zero
  intro π hπ
  rw [Units.smul_def, map_zsmul, map_sum]
  have hz : (∑ U ∈ (Finset.univ : Finset σ).powerset,
      coeff d (monomial (squarefreeDegree U)
        ((∏ i∈U, -K i (π i))*(∏ i ∈ Finset.univ\U, rowDelta π i)))) = 0 := by
    apply Finset.sum_eq_zero
    intro U hU
    rw [coeff_monomial]
    apply if_neg
    intro he
    apply hd
    rw [he]
    exact squarefreeDegree_mono U Finset.univ (Finset.subset_univ U)
  rw [hz, smul_zero]

theorem countDet_squarefree_criterion (K : Matrix σ σ ℂ) :
    complexPos (negLogComplex (countDet K)) ↔
      ∀ R : Finset σ, R≠∅ →
        0 ≤ (coeff (squarefreeDegree R) (negLogComplex (countDet K))).re ∧
        (coeff (squarefreeDegree R) (negLogComplex (countDet K))).im=0 :=
  complex_multiaffine_negLog_iff _ (countDet_const K) (countDet_multiaffine K)

end Determinant

end PolymerLog

#print axioms PolymerLog.PS
#print axioms PolymerLog.Pos
#print axioms PolymerLog.pos_zero
#print axioms PolymerLog.pos_one
#print axioms PolymerLog.pos_add
#print axioms PolymerLog.pos_mul
#print axioms PolymerLog.pos_sum
#print axioms PolymerLog.inv_one_sub_pos
#print axioms PolymerLog.euler
#print axioms PolymerLog.coeff_euler
#print axioms PolymerLog.euler_pos
#print axioms PolymerLog.euler_zero
#print axioms PolymerLog.euler_one
#print axioms PolymerLog.euler_add
#print axioms PolymerLog.euler_sub
#print axioms PolymerLog.euler_mul
#print axioms PolymerLog.euler_pow
#print axioms PolymerLog.Indep
#print axioms PolymerLog.weight
#print axioms PolymerLog.polymer
#print axioms PolymerLog.compatibleSet
#print axioms PolymerLog.indep_empty
#print axioms PolymerLog.indep_insert
#print axioms PolymerLog.weight_insert
#print axioms PolymerLog.compatibleSet_mem
#print axioms PolymerLog.compatibleSet_subset
#print axioms PolymerLog.compatible_powerset
#print axioms PolymerLog.polymer_insert
#print axioms PolymerLog.polymer_empty
#print axioms PolymerLog.polymer_const
#print axioms PolymerLog.inv_mul_unit
#print axioms PolymerLog.deletionTerm
#print axioms PolymerLog.deletionTerm_const
#print axioms PolymerLog.polymer_factor
#print axioms PolymerLog.polymer_ratio_pos
#print axioms PolymerLog.logSlope
#print axioms PolymerLog.logSlope_mul
#print axioms PolymerLog.logSlope_one_sub
#print axioms PolymerLog.polymer_logSlope_pos
#print axioms PolymerLog.negLog
#print axioms PolymerLog.coeff_negLog
#print axioms PolymerLog.geom_approx
#print axioms PolymerLog.euler_negLog
#print axioms PolymerLog.negLog_const
#print axioms PolymerLog.negLog_pos_of_logSlope_pos
#print axioms PolymerLog.polymer_negLog_pos
#print axioms PolymerLog.squarefreeDegree
#print axioms PolymerLog.degree_squarefreeDegree
#print axioms PolymerLog.squarefreeDegree_ne_zero
#print axioms PolymerLog.siteActivity
#print axioms PolymerLog.siteActivity_const
#print axioms PolymerLog.siteActivity_pos
#print axioms PolymerLog.sitePolymer
#print axioms PolymerLog.sitePolymer_negLog_pos
#print axioms PolymerLog.complexPolymer
#print axioms PolymerLog.map_polymer_complex
#print axioms PolymerLog.negLogComplex
#print axioms PolymerLog.coeff_negLogComplex
#print axioms PolymerLog.map_negLog_complex
#print axioms PolymerLog.complexPos
#print axioms PolymerLog.map_complex_pos
#print axioms PolymerLog.siteActivityComplex
#print axioms PolymerLog.map_siteActivity_complex
#print axioms PolymerLog.sitePolymerComplex
#print axioms PolymerLog.map_sitePolymer_complex
#print axioms PolymerLog.sitePolymerComplex_negLog_pos
#print axioms PolymerLog.negLog_mul
#print axioms PolymerLog.negLog_one
#print axioms PolymerLog.negLog_prod
#print axioms PolymerLog.AgreeBelow
#print axioms PolymerLog.agree_mul
#print axioms PolymerLog.agree_pow
#print axioms PolymerLog.agree_negLog_coeff
#print axioms PolymerLog.squarefreeDegree_apply
#print axioms PolymerLog.squarefreeDegree_injective
#print axioms PolymerLog.siteProduct
#print axioms PolymerLog.neg_siteActivity
#print axioms PolymerLog.overlapping_product_zero
#print axioms PolymerLog.sitePolymer_agree_product
#print axioms PolymerLog.monomial_pow_squarefree_zero
#print axioms PolymerLog.negLog_one_sub_siteActivity_squarefree
#print axioms PolymerLog.squarefree_log_recovery
#print axioms PolymerLog.MultiaffineOn
#print axioms PolymerLog.disjoint_sum_degree_le
#print axioms PolymerLog.sitePolymer_multiaffine
#print axioms PolymerLog.squarefreeDegree_support
#print axioms PolymerLog.support_subset_of_le_squarefree
#print axioms PolymerLog.logSlope_recurrence
#print axioms PolymerLog.multiaffine_log_injective
#print axioms PolymerLog.sitePolymer_const
#print axioms PolymerLog.multiaffine_polymer_inversion
#print axioms PolymerLog.real_multiaffine_negLog_iff
#print axioms PolymerLog.complex_squarefree_log_recovery
#print axioms PolymerLog.complex_sitePolymer_iff
#print axioms PolymerLog.eulerCpx
#print axioms PolymerLog.coeff_eulerCpx
#print axioms PolymerLog.euler_zeroCpx
#print axioms PolymerLog.euler_oneCpx
#print axioms PolymerLog.euler_addCpx
#print axioms PolymerLog.euler_subCpx
#print axioms PolymerLog.euler_mulCpx
#print axioms PolymerLog.euler_powCpx
#print axioms PolymerLog.logSlopeCpx
#print axioms PolymerLog.geom_approxCpx
#print axioms PolymerLog.euler_negLogCpx
#print axioms PolymerLog.negLog_constCpx
#print axioms PolymerLog.AgreeBelowCpx
#print axioms PolymerLog.MultiaffineOnCpx
#print axioms PolymerLog.logSlope_recurrenceCpx
#print axioms PolymerLog.multiaffine_log_injectiveCpx
#print axioms PolymerLog.complex_sitePolymer_const
#print axioms PolymerLog.complex_sitePolymer_multiaffine
#print axioms PolymerLog.complex_multiaffine_polymer_inversion
#print axioms PolymerLog.complex_multiaffine_negLog_iff
#print axioms PolymerLog.countMatrix
#print axioms PolymerLog.countDet
#print axioms PolymerLog.rowDelta
#print axioms PolymerLog.C_as_monomial
#print axioms PolymerLog.countMatrix_row
#print axioms PolymerLog.countDet_expansion
#print axioms PolymerLog.countDet_const
#print axioms PolymerLog.squarefreeDegree_mono
#print axioms PolymerLog.countDet_multiaffine
#print axioms PolymerLog.countDet_squarefree_criterion
