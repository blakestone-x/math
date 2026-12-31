import Walk.Odd
open scoped BigOperators Topology
open Filter
namespace Walk
noncomputable section
variable {S : Type*}

def truncatedHit (W : Model S) : S→List Bool→ℕ
| _,[] => 0
| s,b::bs => if W.alive s then 1+truncatedHit W (W.step s b) bs else 0

def averageHit (W : Model S) (t : ℕ) (s : S) : ℝ :=
  ((coinWords t).map (fun bs=>(truncatedHit W s bs:ℝ))).sum/2^t

theorem averageHit_zero (W : Model S) (s : S) : averageHit W 0 s=0 := by simp [averageHit,coinWords,truncatedHit]

theorem averageHit_succ (W : Model S) (t : ℕ) (s : S) :
    averageHit W (t+1) s=aliveValue W s+averaging W (averageHit W t) s := by
  unfold averageHit aliveValue averaging
  cases h : W.alive s
  · simp [coinWords,truncatedHit,h,List.map_map,Function.comp_def]
  · simp only [h,if_true,coinWords,List.map_append,List.sum_append,List.map_map,Function.comp_def,truncatedHit,Nat.cast_add,Nat.cast_one,List.sum_map_add,
      pow_succ]
    have hconst (l : List (List Bool)) : (l.map (fun _=>(1:ℝ))).sum=(l.length:ℝ) := by
      induction l with
      | nil => simp
      | cons a l ih => simp [Nat.cast_add];ring
    rw [hconst,coinWords_length]
    push_cast
    field_simp
    ring

theorem sum_survival_succ (W : Model S) (t : ℕ) (s : S) :
    (∑ i∈Finset.range (t+1),survival W i s)=aliveValue W s+averaging W (fun x=>∑ i∈Finset.range t,survival W i x) s := by
  rw [Finset.sum_range_succ']
  simp only [survival,averaging]
  by_cases h : W.alive s=true
  · simp [h,add_comm]
    rw [←Finset.sum_div,Finset.sum_add_distrib]
  · simp [h]

theorem averageHit_exact (W : Model S) (t : ℕ) (s : S) :
    averageHit W t s=∑ i∈Finset.range t,survival W i s := by
  induction t generalizing s with
  | zero => simp [averageHit_zero]
  | succ t ih =>
    rw [averageHit_succ,sum_survival_succ]
    unfold averaging
    simp only [ih]

theorem truncated_mean_limit (W : Model S) (H : S→ℝ) [Fintype S] (hD : Dirichlet W H)
    (hH : ∀ s,0≤H s) (s : S) :
    Tendsto (fun t=>averageHit W t s) atTop (𝓝 (H s)) := by
  obtain ⟨hs,he⟩ := finite_expectation_certificate W hD hH s
  simp_rw [averageHit_exact]
  rw [←he]
  exact hs.hasSum.tendsto_sum_nat

theorem odd_family_actual_truncated_mean (n : ℕ) (hn : 3≤n) (hnp : n%2=1) :
    Tendsto (fun t=>averageHit (permuted n (oddPerm n hn)) t (middle n)) atTop (𝓝 ((n:ℝ)^2+2*n-1)) := by
  have he := truncated_mean_limit (permuted n (oddPerm n hn)) (fun i=>oddTime n i.val)
    (oddTime_dirichlet n hn hnp) (oddTime_nonnegative n hn hnp) (middle n)
  have hv : oddTime n (middle n).val=(n:ℝ)^2+2*n-1 := by
    unfold middle
    rw [oddTime_odd_low hn (by omega) hnp (le_refl _)]
    ring
  rwa [hv] at he

end
end Walk

#print axioms Walk.truncatedHit
#print axioms Walk.averageHit
#print axioms Walk.averageHit_zero
#print axioms Walk.averageHit_succ
#print axioms Walk.sum_survival_succ
#print axioms Walk.averageHit_exact
#print axioms Walk.truncated_mean_limit
#print axioms Walk.odd_family_actual_truncated_mean
