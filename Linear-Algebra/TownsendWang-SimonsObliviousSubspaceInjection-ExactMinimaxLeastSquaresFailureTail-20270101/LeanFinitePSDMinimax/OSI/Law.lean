import OSI.SquareSketch
import OSI.FiniteTail
import Mathlib.Data.Fintype.Prod
open scoped BigOperators Matrix
namespace OSI

abbrev Atom (d : ℕ) := Option (Option (Fin d × Bool))
noncomputable def weight {d : ℕ} (δ p : ℝ) (a : Atom d) : ℝ :=
  match a with
  | none => δ
  | some none => 1-δ-p
  | some (some _) => p/(2*(d:ℝ))

noncomputable def gramLaw {d : ℕ} (α δ p : ℝ) (a : Atom d) : Matrix (Idx d) (Idx d) ℝ :=
  match a with
  | none => 0
  | some none => fillGram α (cA α δ d p) (cR α δ p)
  | some (some (j,sign)) => activeGram α (u α (beta α δ) d p) (beta α δ/p) j sign

noncomputable def sketchLaw {d : ℕ} (α δ p : ℝ) (a : Atom d) : Matrix (Idx d) (Idx d) ℝ :=
  match a with
  | none => 0
  | some none => fillerSketch α (cA α δ d p) (cR α δ p)
  | some (some (j,sign)) => activeSketch α (u α (beta α δ) d p) (beta α δ/p) j sign

noncomputable def lossLaw {d : ℕ} (α δ p bad : ℝ) (a : Atom d) : ℝ :=
  match a with
  | none => bad
  | some none => 0
  | some (some (j,sign)) => ∑ i,activeFit α (u α (beta α δ) d p) (beta α δ/p) j sign i^2

theorem weights_total {d : ℕ} (hd : 0<d) (δ p : ℝ) :
    (∑ a : Atom d,weight δ p a)=1 := by
  have hD : (d:ℝ) ≠ 0 := by exact_mod_cast hd.ne'
  rw [Fintype.sum_option,Fintype.sum_option]
  simp [weight]
  field_simp
  ring
theorem weights_nonnegative {d : ℕ} {δ p : ℝ} (hδ : 0 ≤ δ) (hp : 0<p) (h : p<1-δ) (a : Atom d) :
    0 ≤ weight δ p a := by
  cases a with
  | none => exact hδ
  | some a =>
    cases a with
    | none => change 0 ≤ 1-δ-p; linarith
    | some a => change 0 ≤ p/(2*(d:ℝ)); positivity
theorem law_gram {d : ℕ} (hd : 0<d) {α δ p : ℝ} (ha : 0<α) (hb : 0<beta α δ)
    (hp : 0<p) (h : p<1-δ) (a : Atom d) (i k : Idx d) :
    (∑ l,sketchLaw α δ p a i l*sketchLaw α δ p a k l)=gramLaw α δ p a i k := by
  have hD : 0<(d:ℝ) := by exact_mod_cast hd
  cases a with
  | none => simp [sketchLaw,gramLaw]
  | some a =>
    cases a with
    | none =>
      exact filler_square_gram ha.le (cA_nonneg hb hD hp h)
        (by rw [cR_zero hp.ne']) i k
    | some a =>
      exact active_square_gram ha (u_pos ha hb hD hp).le (by positivity) a.1 a.2 i k

theorem law_isotropic {d : ℕ} (hd : 0<d) {α δ p : ℝ} (ha : 0<α) (hb : 0<beta α δ)
    (hp : 0<p) (h : p<1-δ) (i k : Idx d) :
    (∑ a : Atom d,weight δ p a*gramLaw α δ p a i k) = if i=k then 1 else 0 := by
  have hD : 0<(d:ℝ) := by exact_mod_cast hd
  rw [Fintype.sum_option,Fintype.sum_option]
  simp only [weight,gramLaw,Matrix.zero_apply,mul_zero,zero_add]
  have H : (∑ a : Fin d × Bool,p/(2*(d:ℝ))*
        activeGram α (u α (beta α δ) d p) (beta α δ/p) a.1 a.2 i k) =
      p*avgActive α (u α (beta α δ) d p) (beta α δ/p) i k := by
    rw [Fintype.sum_prod_type]
    unfold avgActive
    rw [←mul_div_assoc,Finset.mul_sum,Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    rw [Fintype.sum_bool]
    ring
  rw [H]
  rw [add_comm]
  exact exact_isotropy hd ha hb hp h i k

theorem law_good_lower {d : ℕ} (hd : 0<d) {α δ p : ℝ} (_ha : 0<α) (hb : 0<beta α δ)
    (hp : 0<p) (h : p<1-δ) (a : Atom d) (hne : a ≠ none) (v : Idx d→ℝ) :
    α*(∑ i,v i^2) ≤ ∑ i,∑ k,v i*gramLaw α δ p a i k*v k := by
  have hD : 0<(d:ℝ) := by exact_mod_cast hd
  cases a with
  | none => contradiction
  | some a =>
    cases a with
    | none => exact fill_lower α (cA_nonneg hb hD hp h) (by rw [cR_zero hp.ne']) v
    | some a => exact active_lower α _ _ a.1 a.2 v

theorem law_good_probability {d : ℕ} (hd : 0<d) (δ p : ℝ) :
    (∑ a : Atom d, if a ≠ none then weight δ p a else 0)=1-δ := by
  have hD : (d:ℝ) ≠ 0 := by exact_mod_cast hd.ne'
  rw [Fintype.sum_option,Fintype.sum_option]
  simp [weight]
  field_simp
  ring

theorem law_tail {d : ℕ} (hd : 0<d) {α δ p t bad : ℝ} (ha : 0<α) (hb : 0<beta α δ)
    (hp : 0<p) (ht : 0<t) (hbad : t ≤ bad) (h : t ≤ D α (beta α δ) d p) :
    tailWeight (weight (d:=d) δ p) (lossLaw α δ p bad) t=δ+p := by
  classical
  have hD : 0<(d:ℝ) := by exact_mod_cast hd
  have hLoss (a : Fin d × Bool) : lossLaw α δ p bad (some (some a)) = D α (beta α δ) d p := by
    exact active_exact_loss ha (u_pos ha hb hD hp).le (div_nonneg hb.le hp.le) a.1 a.2
  unfold tailWeight
  rw [Finset.sum_filter,Fintype.sum_option,Fintype.sum_option]
  simp only [lossLaw,if_pos hbad,if_neg (not_le.mpr ht),weight]
  have H : (∑ a : Fin d × Bool, if t ≤  ∑ i,activeFit α (u α (beta α δ) d p) (beta α δ/p) a.1 a.2 i^2 then p/(2*(d:ℝ)) else 0) = p := by
    calc
      _ = ∑ a : Fin d × Bool, p/(2*(d:ℝ)) := by
        apply Finset.sum_congr rfl
        intro a _
        have hh : t ≤ ∑ i,activeFit α (u α (beta α δ) d p) (beta α δ/p) a.1 a.2 i^2 := by
          change t≤lossLaw α δ p bad (some (some a))
          rw [hLoss a]; exact h
        rw [if_pos hh]
      _ = p := by simp; field_simp
  rw [H,zero_add]
end OSI

#print axioms OSI.weights_total
#print axioms OSI.weights_nonnegative
#print axioms OSI.law_gram
#print axioms OSI.law_isotropic
#print axioms OSI.law_good_lower
#print axioms OSI.law_good_probability
#print axioms OSI.law_tail
