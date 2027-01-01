import OSI.Law
open scoped BigOperators Matrix
namespace OSI
noncomputable def trueFit {d : ℕ} (j : Fin d) (bad : ℝ) (i : Fin d) : ℝ :=
  if i=j then Real.sqrt bad else 0
noncomputable def fitted {d : ℕ} (α δ p bad : ℝ) (j0 : Fin d) (a : Atom d) (i : Fin d) : ℝ :=
  match a with
  | none => 0
  | some none => trueFit j0 bad i
  | some (some (j,sign)) => trueFit j0 bad i+activeFit α (u α (beta α δ) d p) (beta α δ/p) j sign i

-- The actual squared excess in the orthonormal standard coordinate design,
-- true residual e_none, of norm one.
theorem fitted_excess {d : ℕ} (α δ p : ℝ) {bad : ℝ} (hb : 0  ≤  bad)
    (j0 : Fin d) (a : Atom d) :
    (∑ i,(fitted α δ p bad j0 a i-trueFit j0 bad i)^2)=lossLaw α δ p bad a := by
  classical
  cases a with
  | none =>
    change (∑ i,(0-trueFit j0 bad i)^2)=bad
    calc
      _ = ∑ i : Fin d, if i=j0 then bad else 0 := by
        apply Finset.sum_congr rfl
        intro i _
        by_cases h : i=j0 <;> simp [trueFit,h,Real.sq_sqrt hb]
      _ = _ := by simp
  | some a =>
    cases a with
    | none => simp [fitted,lossLaw]
    | some a => simp [fitted,lossLaw]

theorem fitted_normal_eq {d : ℕ} (hd : 0<d) {α δ p : ℝ} (ha : 0<α) (hb : 0<beta α δ)
    (hp : 0<p) (bad : ℝ) (j0 : Fin d) (a : Atom d) (i : Fin d) :
    (∑ k,gramLaw α δ p a (some i) (some k)*fitted α δ p bad j0 a k) =
      (∑ k,gramLaw α δ p a (some i) (some k)*trueFit j0 bad k)+gramLaw α δ p a (some i) none := by
  have hD : 0<(d:ℝ) := by exact_mod_cast hd
  cases a with
  | none => simp [gramLaw,fitted]
  | some a =>
    cases a with
    | none => simp [gramLaw,fitted,fillGram]
    | some a =>
      change (∑ k,activeGram α (u α (beta α δ) d p) (beta α δ/p) a.1 a.2 (some i) (some k)*
        (trueFit j0 bad k+activeFit α (u α (beta α δ) d p) (beta α δ/p) a.1 a.2 k)) = _
      simp only [mul_add,Finset.sum_add_distrib]
      rw [active_normal_eq ha (u_pos ha hb hD hp).le]
      rfl
theorem sharp_finite_uncapped {d : ℕ} (hd : 0<d) {α δ t : ℝ} (ha : 0<α)
    (hb : 0<beta α δ) (hδ : 0 ≤ δ) (ht : 0<t) (h : F α (beta α δ) d t<1-δ)
    (j0 : Fin d) :
    let p := F α (beta α δ) d t
    0<p ∧ p<1-δ ∧
    (∑ a : Atom d, weight δ p a)=1 ∧
    (∀ a : Atom d,0 ≤ weight δ p a) ∧
    (∀ (a : Atom d) i k, (∑ l,sketchLaw α δ p a i l*sketchLaw α δ p a k l)=
      gramLaw α δ p a i k) ∧
    (∀ i k : Idx d, (∑ a : Atom d,weight δ p a*gramLaw α δ p a i k)=if i=k then 1 else 0) ∧
    (∀ (a : Atom d), a ≠ none → ∀ v : Idx d→ℝ,
      α*(∑ i,v i^2) ≤ ∑ i,∑ k,v i*gramLaw α δ p a i k*v k) ∧
    ((∑ a : Atom d,if a ≠ none then weight δ p a else 0)=1-δ) ∧
    (∀ (a : Atom d) (i : Fin d),
      (∑ k,gramLaw α δ p a (some i) (some k)*fitted α δ p (t+1) j0 a k)=
        (∑ k,gramLaw α δ p a (some i) (some k)*trueFit j0 (t+1) k)+gramLaw α δ p a (some i) none) ∧
    tailWeight (weight (d:=d) δ p) (fun a => ∑ i,(fitted α δ p (t+1) j0 a i-trueFit j0 (t+1) i)^2) t=δ+p := by
  classical
  dsimp only
  let p := F α (beta α δ) d t
  have hD : 0<(d:ℝ) := by exact_mod_cast hd
  have hp : 0<p := F_positive ha hb hD ht
  refine ⟨hp,h,weights_total hd δ p,weights_nonnegative hδ hp h,
    law_gram hd ha hb hp h,law_isotropic hd ha hb hp h,law_good_lower hd ha hb hp h,
    law_good_probability hd δ p,fitted_normal_eq hd ha hb hp (t+1) j0,?_⟩
  change tailWeight (weight (d:=d) δ p) _ t=δ+p
  have E : (fun a : Atom d => ∑ i,(fitted α δ p (t+1) j0 a i-trueFit j0 (t+1) i)^2)=lossLaw α δ p (t+1) := by
    funext a
    exact fitted_excess α δ p (by linarith) j0 a
  rw [E]
  exact law_tail hd ha hb hp ht (by linarith) (by rw [show D α (beta α δ) d p=t from D_F ha hb hD ht])
end OSI

#print axioms OSI.fitted_excess
#print axioms OSI.fitted_normal_eq
#print axioms OSI.sharp_finite_uncapped
