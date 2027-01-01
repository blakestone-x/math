import OSI.Witness
import OSI.Inverse
open scoped BigOperators Matrix
namespace OSI
noncomputable def beta (α δ : ℝ) := 1-α*(1-δ)
noncomputable def cA (α δ d p : ℝ) := (beta α δ-p*u α (beta α δ) d p/d)/(1-δ-p)
noncomputable def cR (α δ p : ℝ) := (beta α δ-p*(beta α δ/p))/(1-δ-p)

theorem cA_nonneg {α δ d p : ℝ} (_hb : 0<beta α δ) (hd : 0<d) (hp : 0<p) (h : p<1-δ) :
    0 ≤ cA α δ d p := by
  have hu : u α (beta α δ) d p  ≤  d*beta α δ/p := min_le_right ..
  have h1 := (le_div_iff₀ hp).1 hu
  have h2 : p*u α (beta α δ) d p/d ≤ beta α δ := (div_le_iff₀ hd).2 (by linarith)
  unfold cA; exact div_nonneg (sub_nonneg.mpr h2) (by linarith)
theorem cR_zero {α δ p : ℝ} (hp : p ≠ 0) : cR α δ p=0 := by
  unfold cR
  have h : p*(beta α δ/p)=beta α δ := by field_simp
  rw [h,sub_self,zero_div]

theorem exact_isotropy {d : ℕ} (hd : 0<d) {α δ p : ℝ}
    (ha : 0<α) (hb : 0<beta α δ) (hp : 0<p) (h : p<1-δ) (i k : Idx d) :
    p*avgActive α (u α (beta α δ) d p) (beta α δ/p) i k+
      (1-δ-p)*fillGram α (cA α δ d p) (cR α δ p) i k =
      (if i=k then 1 else 0) := by
  have hD : 0<(d:ℝ) := by exact_mod_cast hd
  have hu := u_pos ha hb hD hp
  rw [avgActive_formula hd hu.le (div_nonneg hb.le hp.le)]
  unfold fillGram
  by_cases hik : i=k
  · subst k
    simp only [if_true]
    cases i with
    | none =>
      simp [cR_zero hp.ne',beta]
      field_simp
      ring
    | some i =>
      simp only [Option.isSome_some,if_true]
      unfold cA
      have hden : 1-δ-p ≠ 0 := by linarith
      field_simp
      unfold beta
      ring
  · simp [hik]

noncomputable def activeFit {d : ℕ} (α x y : ℝ) (j : Fin d) (sign : Bool) (i : Fin d) : ℝ :=
  if i=j then Real.sqrt x*(if sign then Real.sqrt y else -Real.sqrt y)/(α+x) else 0

theorem active_design {d : ℕ} {α x y : ℝ} (hx : 0 ≤ x) (j : Fin d) (sign : Bool) (i k : Fin d) :
    activeGram α x y j sign (some i) (some k) =
      if i=k then α+(if i=j then x else 0) else 0 := by
  have hs := Real.sq_sqrt hx
  by_cases h : i=k
  · subst k
    by_cases hj : i=j <;> simp [activeGram,amp,hj,←sq,hs]
  · by_cases hi : i=j
    · have hk : k ≠ j := by aesop
      simp [activeGram,amp,hi,hk,Ne.symm hk]
    · simp [activeGram,amp,h,hi]
theorem active_normal_eq {d : ℕ} {α x y : ℝ} (ha : 0<α) (hx : 0 ≤ x)
    (j : Fin d) (sign : Bool) (i : Fin d) :
    (∑ k, activeGram α x y j sign (some i) (some k)*activeFit α x y j sign k) =
      activeGram α x y j sign (some i) none := by
  have hS : (∑ k, activeGram α x y j sign (some i) (some k)*activeFit α x y j sign k) =
      (α+(if i=j then x else 0))*activeFit α x y j sign i := by
    calc
      _ = ∑ k, (if i=k then (α+(if i=j then x else 0))*activeFit α x y j sign k else 0) := by
        apply Finset.sum_congr rfl
        intro k _
        rw [active_design hx]
        split <;> simp
      _ = _ := by simp
  rw [hS]
  by_cases h : i=j
  · simp [activeGram,amp,activeFit,h]
    field_simp
  · simp [activeGram,amp,activeFit,h]

theorem active_normal_unique {d : ℕ} {α x y : ℝ} (ha : 0<α) (hx : 0 ≤ x)
    (j : Fin d) (sign : Bool) (f : Fin d→ℝ)
    (hf : ∀ i, (∑ k,activeGram α x y j sign (some i) (some k)*f k) =
        activeGram α x y j sign (some i) none) : f=activeFit α x y j sign := by
  funext i
  have hS (r : Fin d→ℝ) :
      (∑ k,activeGram α x y j sign (some i) (some k)*r k) =
      (α+(if i=j then x else 0))*r i := by
    calc
      _ = ∑ k, (if i=k then (α+(if i=j then x else 0))*r k else 0) := by
        apply Finset.sum_congr rfl
        intro k _
        rw [active_design hx]
        split <;> simp
      _ = _ := by simp
  have h := (hf i).trans (active_normal_eq ha hx j sign i).symm
  rw [hS,hS] at h
  apply (mul_left_cancel₀ _ h)
  have H : 0<(α+(if i=j then x else 0)) := by split <;> linarith
  exact H.ne'

theorem active_exact_loss {d : ℕ} {α x y : ℝ} (_ha : 0<α) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (j : Fin d) (sign : Bool) :
    (∑ i, activeFit α x y j sign i^2)=loss α x y := by
  have hsx := Real.sq_sqrt hx
  have hsy := Real.sq_sqrt hy
  unfold activeFit
  have E : (∑ i : Fin d, (if i=j then Real.sqrt x*(if sign then Real.sqrt y else -Real.sqrt y)/(α+x) else 0)^2) =
      (Real.sqrt x*(if sign then Real.sqrt y else -Real.sqrt y)/(α+x))^2 := by
    calc
      _ = ∑ i : Fin d, if i=j then (Real.sqrt x*(if sign then Real.sqrt y else -Real.sqrt y)/(α+x))^2 else 0 := by
        apply Finset.sum_congr rfl
        intro i _
        split <;> simp
      _ = _ := by simp
  rw [E]
  cases sign <;> simp [loss,div_pow,mul_pow,hsx,hsy] <;> ring
end OSI

#print axioms OSI.cA_nonneg
#print axioms OSI.cR_zero
#print axioms OSI.exact_isotropy
#print axioms OSI.active_design
#print axioms OSI.active_normal_eq
#print axioms OSI.active_normal_unique
#print axioms OSI.active_exact_loss
