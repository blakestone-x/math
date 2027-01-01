import OSI.Fitted
open scoped BigOperators Matrix
namespace OSI
noncomputable def gramError {d : ℕ} (G : Matrix (Idx d) (Idx d) ℝ) (v f : Fin d→ℝ) : ℝ :=
  (∑ i,∑ k,(f i-v i)*G (some i) (some k)*(f k-v k)) -
    2*(∑ i,(f i-v i)*G (some i) none)+G none none

-- For any symmetric Gram matrix, normal equations cancel the mixed term exactly.
theorem gram_error_difference {d : ℕ} (G : Matrix (Idx d) (Idx d) ℝ) (v f f' : Fin d→ℝ)
    (hs : ∀ i k, G i k=G k i)
    (hn : ∀ i,(∑ k,G (some i) (some k)*f k)=(∑ k,G (some i) (some k)*v k)+G (some i) none) :
    gramError G v f'=gramError G v f+
      (∑ i,∑ k,(f' i-f i)*G (some i) (some k)*(f' k-f k)) := by
  let r := fun i => f i-v i
  let z := fun i => f' i-f i
  have HR : ∀ i,(∑ k,G (some i) (some k)*r k)=G (some i) none := by
    intro i
    unfold r
    simp only [mul_sub,Finset.sum_sub_distrib]
    rw [hn]; ring
  have hcross : (∑ i,∑ k,z i*G (some i) (some k)*r k) =
      ∑ i,z i*G (some i) none := by
    apply Finset.sum_congr rfl
    intro i _
    calc
      _ = z i*(∑ k,G (some i) (some k)*r k) := by rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro k _; ring
      _ = _ := by rw [HR]
  have hcross' : (∑ i,∑ k,r i*G (some i) (some k)*z k)=∑ i,z i*G (some i) none := by
    rw [Finset.sum_comm]
    calc
      _ = ∑ i,∑ k,z i*G (some i) (some k)*r k := by
        apply Finset.sum_congr rfl; intro i _
        apply Finset.sum_congr rfl; intro k _
        rw [hs (some k) (some i)]
        ring
      _ = _ := hcross
  have hR' : ∀ i,f' i-v i=r i+z i := by intro i; dsimp [r,z]; ring
  unfold gramError
  simp only [hR']
  change (∑ i,∑ k,(r i+z i)*G (some i) (some k)*(r k+z k)) -
      2*(∑ i,(r i+z i)*G (some i) none)+G none none =
      (∑ i,∑ k,r i*G (some i) (some k)*r k) -
      2*(∑ i,r i*G (some i) none)+G none none+
      (∑ i,∑ k,z i*G (some i) (some k)*z k)
  simp only [add_mul,mul_add,Finset.sum_add_distrib]
  rw [hcross,hcross']
  ring

theorem gramLaw_symm {d : ℕ} (α δ p : ℝ) (a : Atom d) (i k : Idx d) :
    gramLaw α δ p a i k=gramLaw α δ p a k i := by
  cases a with
  | none => simp [gramLaw]
  | some a =>
    cases a with
    | none =>
      by_cases h : i=k
      · subst k; rfl
      · simp [gramLaw,fillGram,h,Ne.symm h]
    | some a =>
      by_cases h : i=k
      · subst k; rfl
      · simp [gramLaw,activeGram,h,Ne.symm h,mul_comm]

theorem fitted_minimizes_good {d : ℕ} (hd : 0<d) {α δ p : ℝ}
    (ha : 0<α) (hb : 0<beta α δ) (hp : 0<p) (h : p<1-δ)
    (bad : ℝ) (j0 : Fin d) (a : Atom d) (hne : a ≠ none) (f' : Fin d→ℝ) :
    gramError (gramLaw α δ p a) (trueFit j0 bad) (fitted α δ p bad j0 a) ≤ 
      gramError (gramLaw α δ p a) (trueFit j0 bad) f' := by
  rw [gram_error_difference (gramLaw α δ p a) (trueFit j0 bad) (fitted α δ p bad j0 a) f' (gramLaw_symm α δ p a) (fitted_normal_eq hd ha hb hp bad j0 a)]
  let z : Idx d→ℝ := fun i => match i with
    | none => 0
    | some j => f' j-fitted α δ p bad j0 a j
  have hquad := law_good_lower hd ha hb hp h a hne z
  have hnonneg : 0 ≤ α*(∑ i,z i^2) := by positivity
  have H := hnonneg.trans hquad
  have H' : (∑ i,∑ k,z i*gramLaw α δ p a i k*z k) =
      ∑ i : Fin d,∑ k : Fin d,(f' i-fitted α δ p bad j0 a i)*
        gramLaw α δ p a (some i) (some k)*(f' k-fitted α δ p bad j0 a k) := by
    rw [Fintype.sum_option]
    simp [z,Fintype.sum_option]
  rw [H'] at H
  exact le_add_of_nonneg_right H
end OSI

#print axioms OSI.gram_error_difference
#print axioms OSI.gramLaw_symm
#print axioms OSI.fitted_minimizes_good
