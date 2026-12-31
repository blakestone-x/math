import BC.Sharp
namespace BC
noncomputable section
open Classical

theorem threshold_feasible (n : ℕ) (hn : 0<n) :
    0<threshold n ∧ threshold n≤2^(n-1) := by
  by_cases hone : n=1
  · subst n; simp [one_threshold]
  · obtain ⟨h,ε,hε,rfl⟩ := radix_repr n (by omega)
    exact ⟨M_pos h ε hε,(M_lt h ε hε).le⟩

theorem lambda_terminal_iff {n : ℕ} (G : Graph n) (m : ℕ) (hn : 0<n) (hm : 0<m)
    (hN : m≤2^(n-1)) :
    lambda G m hm (by rwa [half_pow n hn])=2^(n-1) ↔ threshold n≤m := by
  have hN' : m≤2^n/2 := by rwa [half_pow n hn]
  rw [← terminal_optimal_iff n m hn hm hN,lambda_profile G m hm hN']
  constructor
  · intro hval
    refine ⟨hN,by rw [half_pow n hn],?_⟩
    intro s hs hsN
    rw [xi_terminal n hn,← hval]
    exact Finset.min'_le _ _ (Finset.mem_image.mpr ⟨s,Finset.mem_Icc.mpr ⟨hs,hsN⟩,rfl⟩)
  · intro hop
    apply le_antisymm
    · rw [← xi_terminal n hn]
      exact Finset.min'_le _ _ (Finset.mem_image.mpr ⟨2^(n-1),Finset.mem_Icc.mpr
        ⟨hN,by rw [half_pow n hn]⟩,rfl⟩)
    · obtain ⟨s,hs,he⟩ := Finset.mem_image.mp (Finset.min'_mem _ (profile_nonempty n m hN'))
      rw [← he,← xi_terminal n hn]
      exact hop.2.2 s (Finset.mem_Icc.mp hs).1 (Finset.mem_Icc.mp hs).2

/-- Entire parent Theorem 4: actual sharp saturation threshold, all tying
orders in the saturation interval, and sharp multiplicity uniquely attained
at that threshold. The threshold n=(2^(n−1)+2)/3 is literal ceil(N/3). -/
theorem source_sharp_ties {n : ℕ} (G : Graph n) (hn : 0<n) :
    0<threshold n ∧ threshold n≤2^(n-1) ∧
    (∀ m, ∀ hm : 0<m, ∀ hN : m≤2^(n-1),
      (lambda G m hm (by rwa [half_pow n hn])=2^(n-1) ↔ threshold n≤m) ∧
      (threshold n≤m → optimalSet n m=candidates n (threshold n)∩profileOrders n m) ∧
      (optimalSet n m).card≤n/2+1 ∧
      ((optimalSet n m).card=n/2+1 ↔ m=threshold n)) := by
  refine ⟨(threshold_feasible n hn).1,(threshold_feasible n hn).2,?_⟩
  intro m hm hN
  exact ⟨lambda_terminal_iff G m hn hm hN,
    fun hM => saturation_all_ties n m hn hm hM hN,
    (sharp_multiplicity n m hn hm hN).1,(sharp_multiplicity n m hn hm hN).2⟩

end
#print axioms BC.threshold_feasible
#print axioms BC.lambda_terminal_iff
#print axioms BC.source_sharp_ties

end BC
