import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Lean.Elab.Tactic.Omega

open Finset Set
namespace CycleCompound

noncomputable section

def profile (a b x : ℝ) : ℝ := (1+x) * Real.exp (-(a+b*x))

theorem profile_deriv (a b x : ℝ) :
    HasDerivAt (profile a b) (Real.exp (-(a+b*x))*(1-b*(1+x))) x := by
  have h₁ := (hasDerivAt_id (𝕜 := ℝ) x).const_add 1
  have h₂ := (((hasDerivAt_id (𝕜 := ℝ) x).const_mul b).const_add a).neg.exp
  convert h₁.mul h₂ using 1
  simp [id]
  ring

theorem profile_mono (a b l r : ℝ)
    (h : ∀ x ∈ Icc l r, 0 ≤ 1-b*(1+x)) : MonotoneOn (profile a b) (Icc l r) := by
  apply monotoneOn_of_deriv_nonneg (convex_Icc l r)
  · intro x hx
    exact (profile_deriv a b x).continuousAt.continuousWithinAt
  · intro x hx
    exact (profile_deriv a b x).differentiableAt.differentiableWithinAt
  · intro x hx
    rw [(profile_deriv a b x).deriv]
    exact mul_nonneg (Real.exp_nonneg _) (h x (interior_subset hx))

theorem profile_anti (a b l r : ℝ)
    (h : ∀ x ∈ Icc l r, 1-b*(1+x) ≤ 0) : AntitoneOn (profile a b) (Icc l r) := by
  apply antitoneOn_of_deriv_nonpos (convex_Icc l r)
  · intro x hx
    exact (profile_deriv a b x).continuousAt.continuousWithinAt
  · intro x hx
    exact (profile_deriv a b x).differentiableAt.differentiableWithinAt
  · intro x hx
    rw [(profile_deriv a b x).deriv]
    exact mul_nonpos_of_nonneg_of_nonpos (Real.exp_nonneg _) (h x (interior_subset hx))

def lowerProfile (c : ℝ) : ℝ := min (Real.exp (-c/2)) ((1+c)*Real.exp (-c))

def upperProfile (k : ℕ) (c : ℝ) : ℝ :=
  if c ≤ 1/(k:ℝ) then (1+c)*Real.exp (-c)
  else (1+1/(k:ℝ))*Real.exp (-(c+1)/((k:ℝ)+1))

theorem lower_scalar (c x : ℝ) (hx : 0≤x) (hxc : x≤c) :
    lowerProfile c ≤ profile (c/2) (1/2) x := by
  have hm := profile_mono (c/2) (1/2) 0 1 (by
    intro y hy; linarith [hy.2])
  have ha := profile_anti (c/2) (1/2) 1 c (by
    intro y hy; linarith [hy.1])
  by_cases h : x≤1
  · have hh := hm (show 0 ∈ Icc (0:ℝ) 1 by simp) (show x ∈ Icc (0:ℝ) 1 from ⟨hx,h⟩) hx
    calc
      lowerProfile c ≤ Real.exp (-c/2) := min_le_left _ _
      _ = profile (c/2) (1/2) 0 := by simp [profile]; rw [neg_div]
      _ ≤ _ := hh
  · have h1 : 1≤x := le_of_lt (lt_of_not_ge h)
    have hh := ha (show x ∈ Icc (1:ℝ) c from ⟨h1,hxc⟩)
      (show c ∈ Icc (1:ℝ) c from ⟨le_trans h1 hxc,le_rfl⟩) hxc
    calc
      lowerProfile c ≤ (1+c)*Real.exp (-c) := min_le_right _ _
      _ = profile (c/2) (1/2) c := by unfold profile; rw [show -(c / 2 + 1 / 2 * c) = -c by ring]
      _ ≤ _ := hh

theorem upper_scalar (k : ℕ) (hk : 0<k) (c x : ℝ)
    (hx : 0≤x) (hxc : x≤c) :
    profile (c/((k:ℝ)+1)) ((k:ℝ)/((k:ℝ)+1)) x ≤ upperProfile k c := by
  let kr : ℝ := k
  have hp : 0<kr := by dsimp [kr]; exact_mod_cast hk
  have hkp : 0<kr+1 := by linarith
  let t := 1/kr
  have ht : 0<t := div_pos zero_lt_one hp
  have hkt : kr*t=1 := by dsimp [t]; field_simp
  let a := c/(kr+1)
  let b := kr/(kr+1)
  have hm := profile_mono a b 0 t (by
    intro y hy
    dsimp [b]
    rw [show 1-kr/(kr+1)*(1+y) = (1-kr*y)/(kr+1) by field_simp; ring]
    apply div_nonneg _ hkp.le
    have h := mul_le_mul_of_nonneg_left hy.2 hp.le
    linarith)
  have ha := profile_anti a b t c (by
    intro y hy
    dsimp [b]
    rw [show 1-kr/(kr+1)*(1+y) = (1-kr*y)/(kr+1) by field_simp; ring]
    apply div_nonpos_of_nonpos_of_nonneg _ hkp.le
    have h := mul_le_mul_of_nonneg_left hy.1 hp.le
    linarith)
  change profile a b x ≤ upperProfile k c
  by_cases h : c≤t
  · have hh := hm (show x ∈ Icc (0:ℝ) t from ⟨hx,le_trans hxc h⟩)
      (show c ∈ Icc (0:ℝ) t from ⟨le_trans hx hxc,h⟩) hxc
    have hc : c≤1/(k:ℝ) := h
    calc
      _ ≤ profile a b c := hh
      _ = upperProfile k c := by
        rw [upperProfile,if_pos hc]
        unfold profile
        congr 1
        dsimp [a,b,kr]
        congr 1
        field_simp
        ring
  · have hc : ¬c≤1/(k:ℝ) := h
    have htc : t≤c := le_of_lt (lt_of_not_ge h)
    have hh : profile a b x ≤ profile a b t := by
      by_cases hx' : x≤t
      · exact hm ⟨hx,hx'⟩ ⟨ht.le,le_rfl⟩ hx'
      · exact ha ⟨le_rfl,htc⟩ ⟨le_of_lt (lt_of_not_ge hx'),hxc⟩ (le_of_lt (lt_of_not_ge hx'))
    calc
      _ ≤ profile a b t := hh
      _ = upperProfile k c := by
        rw [upperProfile,if_neg hc]
        unfold profile
        have he : a+b*t=(c+1)/(kr+1) := by
          dsimp [a,b]
          field_simp
          nlinarith
        change (1+t)*Real.exp (-(a+b*t)) = (1+t)*Real.exp (-(c+1)/(kr+1))
        rw [he,neg_div]

def restMass {k : ℕ} (v : Fin k → ℝ) : ℝ := ∑ i, v i
def restBudget {k : ℕ} (v : Fin k → ℝ) : ℝ := ∑ i, ((i.val:ℝ)+2)*v i
def connectivity {k : ℕ} (x : ℝ) (v : Fin k → ℝ) : ℝ :=
  (1+x)*Real.exp (-(x+restMass v))
def feasible {k : ℕ} (c x : ℝ) (v : Fin k → ℝ) : Prop :=
  0≤x ∧ (∀ i, 0≤v i) ∧ x+restBudget v=c

theorem budget_bounds {k : ℕ} {x c : ℝ} {v : Fin k → ℝ} (h : feasible c x v) :
    0≤x ∧ x≤c ∧ 2*restMass v≤c-x ∧ c-x≤((k:ℝ)+1)*restMass v := by
  obtain ⟨hx,hv,hbudget⟩ := h
  have hm : 0 ≤ restMass v := sum_nonneg (by intro i hi; exact hv i)
  have hlo : 2*restMass v≤restBudget v := by
    unfold restMass restBudget
    rw [mul_sum]
    apply sum_le_sum
    intro i hi
    apply mul_le_mul_of_nonneg_right _ (hv i)
    have hh : 0≤(i.val:ℝ) := by positivity
    linarith
  have hhi : restBudget v≤((k:ℝ)+1)*restMass v := by
    unfold restMass restBudget
    rw [mul_sum]
    apply sum_le_sum
    intro i hi
    apply mul_le_mul_of_nonneg_right _ (hv i)
    have hhN : i.val+1 ≤ k := i.isLt
    have hh : (i.val:ℝ)+1 ≤ (k:ℝ) := by exact_mod_cast hhN
    linarith
  exact ⟨hx,by linarith,by linarith,by linarith⟩

theorem universal_lower {k : ℕ} {x c : ℝ} {v : Fin k → ℝ} (h : feasible c x v) :
    lowerProfile c ≤ connectivity x v := by
  obtain ⟨hx,hxc,hlo,_⟩ := budget_bounds h
  calc
    _ ≤ profile (c/2) (1/2) x := lower_scalar c x hx hxc
    _ ≤ _ := by
      unfold profile connectivity
      apply mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr _) (by linarith)
      linarith

theorem universal_upper {k : ℕ} (hk : 0<k) {x c : ℝ} {v : Fin k → ℝ}
    (h : feasible c x v) : connectivity x v ≤ upperProfile k c := by
  obtain ⟨hx,hxc,_,hhi⟩ := budget_bounds h
  have hkp : 0<(k:ℝ)+1 := by positivity
  calc
    _ ≤ profile (c/((k:ℝ)+1)) ((k:ℝ)/((k:ℝ)+1)) x := by
      unfold profile connectivity
      apply mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr _) (by linarith)
      have hh : (c+(k:ℝ)*x)/((k:ℝ)+1) ≤ x+restMass v :=
        (div_le_iff₀ hkp).mpr (by nlinarith)
      have he : c/((k:ℝ)+1) + ((k:ℝ)/((k:ℝ)+1))*x = (c+(k:ℝ)*x)/((k:ℝ)+1) := by ring
      rw [he]
      linarith
    _ ≤ _ := upper_scalar k hk c x hx hxc

def atom {k : ℕ} (j : Fin k) (a : ℝ) (i : Fin k) : ℝ := if i=j then a else 0

theorem atom_nonneg {k : ℕ} (j : Fin k) {a : ℝ} (ha : 0≤a) : ∀ i, 0≤atom j a i := by
  intro i
  by_cases h : i=j <;> simp [atom,h,ha]

theorem mass_atom {k : ℕ} (j : Fin k) (a : ℝ) :
    restMass (atom j a) = a := by simp [restMass,atom]

theorem budget_atom {k : ℕ} (j : Fin k) (a : ℝ) :
    restBudget (atom j a) = ((j.val:ℝ)+2)*a := by
  simp [restBudget,atom,mul_ite]

theorem singleton_attains (k : ℕ) (c : ℝ) (hc : 0≤c) :
    feasible c c (fun _ : Fin k => 0) ∧
      connectivity c (fun _ : Fin k => 0) = (1+c)*Real.exp (-c) := by
  simp [feasible,connectivity,restBudget,restMass,hc]

theorem singleton_and_mark_attains {k : ℕ} (j : Fin k) (c x : ℝ)
    (hx : 0≤x) (hxc : x≤c) :
    let a := (c-x)/((j.val:ℝ)+2)
    feasible c x (atom j a) ∧ connectivity x (atom j a) =
      (1+x)*Real.exp (-(x+(c-x)/((j.val:ℝ)+2))) := by
  intro a
  have hj : 0<(j.val:ℝ)+2 := by positivity
  have ha : 0≤a := div_nonneg (sub_nonneg.mpr hxc) hj.le
  refine ⟨⟨hx,atom_nonneg j ha,?_⟩,?_⟩
  · rw [budget_atom]
    dsimp [a]
    field_simp
    ring
  · simp [connectivity,mass_atom,a]

theorem lower_attained {k : ℕ} (hk : 0<k) (c : ℝ) (hc : 0≤c) :
    ∃ x v, feasible (k:=k) c x v ∧ connectivity x v=lowerProfile c := by
  by_cases h : Real.exp (-c/2) ≤ (1+c)*Real.exp (-c)
  · let j : Fin k := ⟨0,hk⟩
    obtain ⟨hf,he⟩ := singleton_and_mark_attains j c 0 le_rfl hc
    refine ⟨0,atom j ((c-0)/((j.val:ℝ)+2)),hf,?_⟩
    rw [he,lowerProfile,min_eq_left h]
    simp [j,neg_div]
  · obtain ⟨hf,he⟩ := singleton_attains k c hc
    exact ⟨c,fun _ => 0,hf,he.trans (min_eq_right (le_of_lt (lt_of_not_ge h))).symm⟩

theorem upper_attained {k : ℕ} (hk : 0<k) (c : ℝ) (hc : 0≤c) :
    ∃ x v, feasible (k:=k) c x v ∧ connectivity x v=upperProfile k c := by
  by_cases h : c≤1/(k:ℝ)
  · obtain ⟨hf,he⟩ := singleton_attains k c hc
    refine ⟨c,fun _ => 0,hf,?_⟩
    rw [upperProfile,if_pos h]
    exact he
  · let j : Fin k := ⟨k-1,by omega⟩
    let x := 1/(k:ℝ)
    have hp : 0<(k:ℝ) := by exact_mod_cast hk
    have hx : 0≤x := by dsimp [x]; positivity
    have hxc : x≤c := le_of_lt (lt_of_not_ge h)
    obtain ⟨hf,he⟩ := singleton_and_mark_attains j c x hx hxc
    refine ⟨x,atom j ((c-x)/((j.val:ℝ)+2)),hf,?_⟩
    rw [he,upperProfile,if_neg h]
    have hj : (j.val:ℝ)+2=(k:ℝ)+1 := by
      have hN : (j.val+1)=k := by dsimp [j]; omega
      have hR : (j.val:ℝ)+1 = (k:ℝ) := by exact_mod_cast hN
      linarith
    rw [hj]
    have hform : x+(c-x)/((k:ℝ)+1)=(c+1)/((k:ℝ)+1) := by
      dsimp [x]
      field_simp
      ring
    rw [hform,neg_div]

theorem complete_simplex_extrema {k : ℕ} (hk : 0<k) (c : ℝ) (hc : 0≤c) :
    (∀ (x : ℝ) (v : Fin k → ℝ), feasible c x v →
      lowerProfile c ≤ connectivity x v ∧ connectivity x v ≤ upperProfile k c) ∧
    (∃ (x : ℝ) (v : Fin k → ℝ), feasible c x v ∧ connectivity x v=lowerProfile c) ∧
    (∃ (x : ℝ) (v : Fin k → ℝ), feasible c x v ∧ connectivity x v=upperProfile k c) := by
  exact ⟨fun x v h => ⟨universal_lower h,universal_upper hk h⟩,lower_attained hk c hc,upper_attained hk c hc⟩

#print axioms profile_deriv
#print axioms profile_mono
#print axioms profile_anti
#print axioms lower_scalar
#print axioms upper_scalar
#print axioms budget_bounds
#print axioms universal_lower
#print axioms universal_upper
#print axioms atom_nonneg
#print axioms mass_atom
#print axioms budget_atom
#print axioms singleton_attains
#print axioms singleton_and_mark_attains
#print axioms lower_attained
#print axioms upper_attained
#print axioms complete_simplex_extrema

end
end CycleCompound

