import Walk.Truncation
open scoped BigOperators Topology
open Filter
namespace Walk
noncomputable section
variable {S : Type*}

theorem finite_absorbing_path [Fintype S] (W : Model S) {H : S→ℝ}
    (hD : Dirichlet W H) (hH : ∀ s,0≤H s) (s : S) :
    ∃ bs : List Bool,W.alive (run W s bs)=false := by
  by_contra! h
  have ha (bs : List Bool) : W.alive (run W s bs)=true := by
    cases hh : W.alive (run W s bs)
    · exact (h bs hh).elim
    · rfl
  have ht (t : ℕ) : survival W t s=1 := by
    have hc : countAlive W t s=(coinWords t).length := List.countP_eq_length.mpr (fun bs _=>ha bs)
    rw [survival_exact,hc,coinWords_length,Nat.cast_pow,Nat.cast_ofNat]
    exact div_self (by positivity)
  have hs := (finite_expectation_certificate W hD hH s).1.tendsto_atTop_zero
  simp_rw [ht] at hs
  have he : (1:ℝ)=0 := tendsto_nhds_unique tendsto_const_nhds hs
  norm_num at he

theorem odd_family_absorbing_paths (n : ℕ) (hn : 3≤n) (hnp : n%2=1) (s : State n) :
    ∃ bs : List Bool,(permuted n (oddPerm n hn)).alive (run (permuted n (oddPerm n hn)) s bs)=false :=
  finite_absorbing_path _ (oddTime_dirichlet n hn hnp) (oddTime_nonnegative n hn hnp) s

theorem abs_residual_bound (W : Model S) {G : S→ℝ} (hG : Dirichlet W G) {M : ℝ}
    (hM : ∀ s,|G s|≤M) (t : ℕ) (s : S) : |residual W G t s|≤M*survival W t s := by
  induction t generalizing s with
  | zero =>
    unfold residual survival aliveValue
    cases h : W.alive s
    · have he := hG s
      simp [aliveValue,averaging,h] at he
      simp [he]
    · simpa [h] using hM s
  | succ t ih =>
    unfold residual survival averaging
    split
    · rw [abs_div,abs_of_pos (show (0:ℝ)<2 by norm_num)]
      have ha := abs_add_le (residual W G t (W.step s false)) (residual W G t (W.step s true))
      have hb := ih (W.step s false)
      have hc := ih (W.step s true)
      linarith
    · simp

theorem expectation_unique_real [Fintype S] (W : Model S) {H G : S→ℝ}
    (hH : Dirichlet W H) (hp : ∀ s,0≤H s) (hG : Dirichlet W G) : H=G := by
  classical
  funext s
  let M : ℝ := ∑ x : S, |G x|
  have hM (x : S) : |G x|≤M :=
    Finset.single_le_sum (fun i _=>abs_nonneg (G i)) (Finset.mem_univ x)
  obtain ⟨hs,he⟩ := finite_expectation_certificate W hH hp s
  have ht0 : Tendsto (fun t=>M*survival W t s) atTop (𝓝 0) := by
    simpa using tendsto_const_nhds.mul hs.tendsto_atTop_zero
  have hr : Tendsto (fun t=>residual W G t s) atTop (𝓝 0) := by
    apply squeeze_zero_norm _ ht0
    intro t
    rw [Real.norm_eq_abs]
    exact abs_residual_bound W hG hM t s
  have hh := hs.hasSum.tendsto_sum_nat.add hr
  have hh' : Tendsto (fun t=>(∑ i∈Finset.range t,survival W i s)+residual W G t s) atTop (𝓝 (G s)) := by
    simp_rw [partial_sum_residual W hG]
    exact tendsto_const_nhds
  have he' : expectation W s=G s := by simpa [expectation] using tendsto_nhds_unique hh hh'
  exact he.symm.trans he'

end
end Walk

#print axioms Walk.finite_absorbing_path
#print axioms Walk.odd_family_absorbing_paths
#print axioms Walk.abs_residual_bound
#print axioms Walk.expectation_unique_real
