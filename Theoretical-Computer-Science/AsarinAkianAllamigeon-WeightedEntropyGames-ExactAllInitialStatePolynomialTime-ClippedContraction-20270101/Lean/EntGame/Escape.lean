import EntGame.Bellman
open scoped BigOperators Topology
open Filter
namespace EntGame
noncomputable section
open Classical
variable {D : Type*}
def Homogeneous (f : (D→ℝ)→D→ℝ) : Prop :=
  ∀ x : D→ℝ,∀ a : ℝ,∀ i, f (fun j=>x j+a) i=f x i+a
def OrderPreserving (f : (D→ℝ)→D→ℝ) : Prop :=
  ∀ x y : D→ℝ, (∀ i,x i≤y i) → ∀ i,f x i≤f y i
def iterShift (f : (D→ℝ)→D→ℝ) (mu : ℝ) (j : ℕ) (i : D) : ℝ :=
  (f^[j] (fun _=>0)) i-j*mu
theorem iterShift_zero (f : (D→ℝ)→D→ℝ) (mu : ℝ) (i : D) :
    iterShift f mu 0 i=0 := by simp [iterShift]
theorem iterShift_step {f : (D→ℝ)→D→ℝ} (hh : Homogeneous f)
    (mu : ℝ) (j : ℕ) (i : D) : f (iterShift f mu j) i-mu=iterShift f mu (j+1) i := by
  unfold iterShift
  simp_rw [sub_eq_add_neg]
  rw [hh,Function.iterate_succ_apply',Nat.cast_add,Nat.cast_one]
  ring
theorem finite_subsolution {f : (D→ℝ)→D→ℝ} (hf : OrderPreserving f) (hh : Homogeneous f)
    (mu : ℝ) {N : ℕ} (hN : 0<N) (h : ∀ i,0≤ iterShift f mu N i) :
    ∃ x : D→ℝ,∀ i,x i+mu≤f x i := by
  let S := Finset.range N
  have hne : S.Nonempty := ⟨0,Finset.mem_range.mpr hN⟩
  let x := fun i => S.sup' hne (fun j => iterShift f mu j i)
  have hbound : ∀ j<N,∀ i,iterShift f mu j i≤x i := fun j hj i =>
    Finset.le_sup' (fun j => iterShift f mu j i) (Finset.mem_range.mpr hj)
  have hstep : ∀ j<N, ∀ i, iterShift f mu (j+1) i≤f x i-mu := by
    intro j hj i
    rw [← iterShift_step hh]
    exact sub_le_sub_right (hf _ _ (hbound j hj) i) _
  refine ⟨x,?_⟩
  intro i
  have hmax : x i≤f x i-mu := by
    apply Finset.sup'_le
    intro j hj
    have hjN := Finset.mem_range.mp hj
    rcases j with _|j
    · rw [iterShift_zero]
      have := hstep (N-1) (by omega) i
      have hN' : N-1+1=N := by omega
      rw [hN'] at this
      exact (h i).trans this
    · exact hstep j (by omega) i
  linarith
theorem finite_supersolution {f : (D→ℝ)→D→ℝ} (hf : OrderPreserving f) (hh : Homogeneous f)
    (mu : ℝ) {N : ℕ} (hN : 0<N) (h : ∀ i,iterShift f mu N i≤0) :
    ∃ x : D→ℝ,∀ i,f x i≤x i+mu := by
  let S := Finset.range N
  have hne : S.Nonempty := ⟨0,Finset.mem_range.mpr hN⟩
  let x := fun i => S.inf' hne (fun j => iterShift f mu j i)
  have hbound : ∀ j<N,∀ i,x i≤ iterShift f mu j i := fun j hj i =>
    Finset.inf'_le (fun j => iterShift f mu j i) (Finset.mem_range.mpr hj)
  have hstep : ∀ j<N, ∀ i, f x i-mu≤ iterShift f mu (j+1) i := by
    intro j hj i
    rw [← iterShift_step hh]
    exact sub_le_sub_right (hf _ _ (hbound j hj) i) _
  refine ⟨x,?_⟩
  intro i
  have hmin : f x i-mu≤x i := by
    apply Finset.le_inf'
    intro j hj
    have hjN := Finset.mem_range.mp hj
    rcases j with _|j
    · rw [iterShift_zero]
      have := hstep (N-1) (by omega) i
      have hN' : N-1+1=N := by omega
      rw [hN'] at this
      exact this.trans (h i)
    · exact hstep j (by omega) i
  linarith
variable [Fintype D]
theorem escape_subsolution {f : (D→ℝ)→D→ℝ} (hf : OrderPreserving f) (hh : Homogeneous f)
    (mu : ℝ) (chi : D→ℝ) (hchi : ∀ i,mu<chi i)
    (hlim : ∀ i,Tendsto (fun n : ℕ => (f^[n] (fun _=>0)) i/(n:ℝ)) atTop (𝓝 (chi i))) :
    ∃ x : D→ℝ,∀ i,x i+mu≤f x i := by
  have hev : ∀ᶠ n : ℕ in atTop, ∀ i,mu<(f^[n] (fun _=>0)) i/(n:ℝ) :=
    Filter.eventually_all.mpr (fun i => (hlim i).eventually (eventually_gt_nhds (hchi i)))
  have hev' := hev.and (eventually_gt_atTop (0:ℕ))
  obtain ⟨N,hN,hpos⟩ := hev'.exists
  apply finite_subsolution hf hh mu hpos
  intro i
  have h' := (lt_div_iff₀ (by exact_mod_cast hpos : (0:ℝ)<N)).mp (hN i)
  unfold iterShift
  nlinarith
theorem escape_supersolution {f : (D→ℝ)→D→ℝ} (hf : OrderPreserving f) (hh : Homogeneous f)
    (mu : ℝ) (chi : D→ℝ) (hchi : ∀ i,chi i<mu)
    (hlim : ∀ i,Tendsto (fun n : ℕ => (f^[n] (fun _=>0)) i/(n:ℝ)) atTop (𝓝 (chi i))) :
    ∃ x : D→ℝ,∀ i,f x i≤x i+mu := by
  have hev : ∀ᶠ n : ℕ in atTop, ∀ i,(f^[n] (fun _=>0)) i/(n:ℝ)<mu :=
    Filter.eventually_all.mpr (fun i => (hlim i).eventually (eventually_lt_nhds (hchi i)))
  have hev' := hev.and (eventually_gt_atTop (0:ℕ))
  obtain ⟨N,hN,hpos⟩ := hev'.exists
  apply finite_supersolution hf hh mu hpos
  intro i
  have h' := (div_lt_iff₀ (by exact_mod_cast hpos : (0:ℝ)<N)).mp (hN i)
  unfold iterShift
  nlinarith
end
end EntGame

#print axioms EntGame.Homogeneous
#print axioms EntGame.OrderPreserving
#print axioms EntGame.iterShift
#print axioms EntGame.iterShift_zero
#print axioms EntGame.iterShift_step
#print axioms EntGame.finite_subsolution
#print axioms EntGame.finite_supersolution
#print axioms EntGame.escape_subsolution
#print axioms EntGame.escape_supersolution
