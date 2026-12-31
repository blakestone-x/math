import WF.Law
open scoped BigOperators
open Matrix Real
namespace WF
noncomputable section
variable {ι Ω : Type*} [Fintype ι] [DecidableEq ι] [Fintype Ω]

omit [DecidableEq ι] in
theorem opBound_min {A : Matrix ι ι ℝ} {C D : ℝ} (hC : OpBound A C) (hD : OpBound A D) :
    OpBound A (min C D) := by
  by_cases h : C≤D
  · rwa [min_eq_left h]
  · rwa [min_eq_right (le_of_not_ge h)]

omit [DecidableEq ι] in
theorem tensor_mixedBound {A : Matrix ι ι ℝ} {C : ℝ} (hC : OpBound A C) (r : ℕ) (hr : 2≤r) :
    OpBound (tensor r A) (C^(r-2)*frobSq A) := by
  let b := min C (sqrt (frobSq A))
  have hb := opBound_min hC (opBound_from_frob A)
  change OpBound A b at hb
  apply opBound_mono _ (tensor_opBound hb r)
  calc
    b^r = b^(r-2)*b^2 := by rw [←pow_add,Nat.sub_add_cancel hr]
    _ ≤ C^(r-2)*(sqrt (frobSq A))^2 := by
      exact mul_le_mul (pow_le_pow_left₀ hb.1 (min_le_left _ _) _) (pow_le_pow_left₀ hb.1 (min_le_right _ _) _) (by positivity) (pow_nonneg hC.1 _)
    _ = _ := by rw [sq_sqrt (frobSq_nonnegative A)]

theorem higher_moment_bound (r m : ℕ) (hr : 2≤r) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ)
    (hw : ∀ o,0≤w o) {C : ℝ} (hC : 0≤C)
    (hp : ∀ p : Index Ω m,OpBound (wordProduct A m p) C) {K : ℝ}
    (hK : OpBound ((tensorMean 2 w A)^m) K) :
    OpBound ((tensorMean r w A)^m) (C^(r-2)*(Fintype.card ι:ℝ)*K) := by
  rw [←iid_tensor_power]
  have h := opBound_average Finset.univ (fun p : Index Ω m=>wordWeight w p)
    (fun p=>tensor r (wordProduct A m p)) (fun p=>C^(r-2)*frobSq (wordProduct A m p))
    (fun p _=>wordWeight_nonneg w hw p)
    (fun p _=>tensor_mixedBound (hp p) r hr)
  change OpBound (wordMean r m w A) _ at h
  apply opBound_mono _ h
  calc
    _ = C^(r-2)*frobExpectation m w A := by
      unfold frobExpectation
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro p _
      ring
    _ ≤ C^(r-2)*((Fintype.card ι:ℝ)*K) := mul_le_mul_of_nonneg_left (momentSq_bound m w A hK) (pow_nonneg hC _)
    _ = _ := by ring

theorem weighted_sqrt_bound {α : Type*} [Fintype α] (w f : α→ℝ)
    (hw : ∀ a,0≤w a) (hf : ∀ a,0≤f a) (hm : ∑ a,w a=1) :
    (∑ a,w a*sqrt (f a))≤sqrt (∑ a,w a*f a) := by
  let x (a : α) := sqrt (w a)
  let y (a : α) := sqrt (w a)*sqrt (f a)
  have hx : sqnorm x=1 := by
    unfold sqnorm dot x
    simp_rw [←pow_two,sq_sqrt (hw _)]
    exact hm
  have hy : sqnorm y=∑ a,w a*f a := by
    unfold sqnorm dot y
    simp_rw [←pow_two,mul_pow,sq_sqrt (hw _),sq_sqrt (hf _)]
  have hxy : dot x y=∑ a,w a*sqrt (f a) := by
    unfold dot x y
    apply Finset.sum_congr rfl
    intro a _
    rw [←mul_assoc,←pow_two,sq_sqrt (hw a)]
  have h := dot_le_norm x y
  rwa [vnorm,vnorm,hx,hy,sqrt_one,one_mul,hxy] at h

theorem one_copy_frob_bound (m : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ)
    (hw : ∀ o,0≤w o) (hm : ∑ o,w o=1) {K : ℝ} (hK : OpBound ((tensorMean 2 w A)^m) K) :
    OpBound ((tensorMean 1 w A)^m) (sqrt ((Fintype.card ι:ℝ)*K)) := by
  rw [←iid_tensor_power]
  have h := opBound_average Finset.univ (fun p : Index Ω m=>wordWeight w p)
    (fun p=>tensor 1 (wordProduct A m p)) (fun p=>sqrt (frobSq (wordProduct A m p)))
    (fun p _=>wordWeight_nonneg w hw p)
    (fun p _=>by simpa using tensor_opBound (opBound_from_frob (wordProduct A m p)) 1)
  change OpBound (wordMean 1 m w A) _ at h
  apply opBound_mono _ h
  have hs := weighted_sqrt_bound (fun p : Index Ω m=>wordWeight w p) (fun p=>frobSq (wordProduct A m p))
    (wordWeight_nonneg w hw) (fun _=>frobSq_nonnegative _) (wordWeight_total w hm m)
  exact hs.trans (Real.sqrt_le_sqrt (momentSq_bound m w A hK))

end
end WF

#print axioms WF.opBound_min
#print axioms WF.tensor_mixedBound
#print axioms WF.higher_moment_bound
#print axioms WF.weighted_sqrt_bound
#print axioms WF.one_copy_frob_bound
