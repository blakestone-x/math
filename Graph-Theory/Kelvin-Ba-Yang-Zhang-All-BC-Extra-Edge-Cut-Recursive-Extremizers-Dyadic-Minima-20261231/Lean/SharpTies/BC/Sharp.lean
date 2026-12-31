import BC.Saturation
namespace BC
noncomputable section
open Classical
open scoped BigOperators

theorem xi_terminal (n : ℕ) (hn : 0<n) : xi n (2^(n-1))=2^(n-1) := by
  have hN : 2^(n-1)≤2^n := Nat.pow_le_pow_right (by decide) (by omega)
  have h := xiZ_terminal n hn
  rw [xiZ_eq n _ hN] at h
  exact_mod_cast h

theorem tieSet_values (n h : ℕ) (hn : 2*(h+1)≤n) (r : ℕ)
    (hr : r∈tieSet n h) : xi n r=2^(n-1) := by
  simp only [tieSet,Finset.mem_insert,Finset.mem_image,Finset.mem_range] at hr
  rcases hr with rfl | ⟨t,ht,rfl⟩
  · exact xi_terminal n (by omega)
  · exact tieOrder_xi n t (by omega)

theorem optimal_at_threshold (h ε : ℕ) (hε : ε≤1) :
    let n := 2*h+2+ε
    optimalSet n (threshold n)=tieSet n h := by
  dsimp only
  let n := 2*h+2+ε
  let M := threshold n
  have hn : 0<n := by dsimp [n];omega
  have hN : M≤2^(n-1) := (M_lt h ε hε).le
  have hm : 0<M := M_pos h ε hε
  have hC : candidates n M=tieSet n h := candidates_M h ε hε
  ext r
  rw [optimal_mem,all_minimizing_candidates n M r hn hm hN,hC]
  exact ⟨And.left,fun hr => ⟨hr,fun s hs => by rw [tieSet_values n h (by dsimp [n];omega) r hr,
    tieSet_values n h (by dsimp [n];omega) s hs]⟩⟩

theorem threshold_pop_prev (h ε : ℕ) (hε : ε≤1) :
    pop (threshold (2*h+2+ε)-1)=h+ε := by
  rw [threshold_formula h ε hε]
  have he : ε=0 ∨ ε=1 := by omega
  rcases he with rfl | rfl
  · simp [U,pop_T]
  · rw [pow_one,U,show 2*(T h+1)-1=2*T h+1 by omega,pop_odd,pop_T]

theorem threshold_prev_lt (h ε : ℕ) (hε : ε≤1) :
    let n := 2*h+2+ε
    xi n (threshold n-1)<2^(n-1) := by
  dsimp only
  let n := 2*h+2+ε
  let M := threshold n
  have hm : 0<M := M_pos h ε hε
  have hM : M≤2^(n-1) := (M_lt h ε hε).le
  have hN : 2^(n-1)≤2^n := Nat.pow_le_pow_right (by decide) (by omega)
  have hpop : pop (M-1)=h+ε := threshold_pop_prev h ε hε
  have hTie : xi n M=2^(n-1) := by
    change xi (2*h+2+ε) (threshold (2*h+2+ε))=2^(2*h+2+ε-1)
    rw [threshold_eq_tie h ε hε]
    exact tieOrder_xi n h (by dsimp [n];omega)
  have hstep : xiZ n M-xiZ n (M-1)=(n:ℤ)-2*pop (M-1) := by
    have he : M-1+1=M := by omega
    nth_rewrite 1 [← he]
    unfold xiZ
    rw [E_succ]
    push_cast
    ring
  rw [xiZ_eq _ _ (hM.trans hN),xiZ_eq _ _ (by omega : M-1≤2^n),hTie,hpop] at hstep
  change xi n (M-1)<2^(n-1)
  dsimp [n,M] at *
  have hInt : (xi (2*h+2+ε) (threshold (2*h+2+ε)-1):ℤ) < (2:ℤ)^(2*h+2+ε-1) := by omega
  exact_mod_cast hInt

theorem terminal_optimal_ge (h ε m : ℕ) (hε : ε≤1)
    (hm : threshold (2*h+2+ε)≤m) (hN : m≤2^(2*h+2+ε-1)) :
    OptimalOrder (2*h+2+ε) m (2^(2*h+2+ε-1)) := by
  let n := 2*h+2+ε
  let M := threshold n
  have hn : 0<n := by dsimp [n];omega
  have he : optimalSet n M=tieSet n h := optimal_at_threshold h ε hε
  have hopt : OptimalOrder n M (2^(n-1)) := by
    rw [← optimal_mem,he]
    exact Finset.mem_insert_self _ _
  refine ⟨hN,by rw [half_pow n hn],?_⟩
  intro s hs hsN
  exact hopt.2.2 s (hm.trans hs) hsN

theorem terminal_not_optimal_lt (h ε m : ℕ) (hε : ε≤1)
    (hm : m<threshold (2*h+2+ε)) :
    ¬OptimalOrder (2*h+2+ε) m (2^(2*h+2+ε-1)) := by
  intro hopt
  have hprev := threshold_prev_lt h ε hε
  have hM := M_lt h ε hε
  have he := hopt.2.2 (threshold (2*h+2+ε)-1) (by omega)
    (by rw [half_pow _ (by omega)]; omega)
  rw [xi_terminal _ (by omega)] at he
  exact (not_lt_of_ge he) hprev

theorem optimal_ge_threshold (h ε m : ℕ) (hε : ε≤1)
    (hm : threshold (2*h+2+ε)≤m) (hN : m≤2^(2*h+2+ε-1)) :
    let n := 2*h+2+ε
    optimalSet n m=(tieSet n h).filter (fun r => m≤r) := by
  dsimp only
  let n := 2*h+2+ε
  let M := threshold n
  have hn : 0<n := by dsimp [n];omega
  have hoptN := terminal_optimal_ge h ε m hε hm hN
  have hoptM : OptimalOrder n M (2^(n-1)) := terminal_optimal_ge h ε M hε le_rfl ((M_lt h ε hε).le)
  have he : optimalSet n M=tieSet n h := optimal_at_threshold h ε hε
  ext r
  change r∈optimalSet n m ↔ r∈(tieSet n h).filter (fun r => m≤r)
  rw [Finset.mem_filter,← he,optimal_mem,optimal_mem]
  constructor
  · intro hr
    refine ⟨⟨hm.trans hr.1,hr.2.1,?_⟩,hr.1⟩
    intro s hs hsN
    rw [optimal_equal hr hoptN]
    exact hoptM.2.2 s hs hsN
  · rintro ⟨hr,hmr⟩
    exact ⟨hmr,hr.2.1,fun s hs hsN => hr.2.2 s (hm.trans hs) hsN⟩

theorem optimal_card_M (h ε : ℕ) (hε : ε≤1) :
    let n := 2*h+2+ε
    (optimalSet n (threshold n)).card=n/2+1 := by
  dsimp only
  rw [optimal_at_threshold h ε hε,tieSet_card _ _ (by omega)]
  omega

theorem optimal_card_larger (h ε m : ℕ) (hε : ε≤1)
    (hm : threshold (2*h+2+ε)<m) (hN : m≤2^(2*h+2+ε-1)) :
    let n := 2*h+2+ε
    (optimalSet n m).card<n/2+1 := by
  dsimp only
  let n := 2*h+2+ε
  let M := threshold n
  have he : (optimalSet n m)=(tieSet n h).filter (fun r => m≤r) :=
    optimal_ge_threshold h ε m hε hm.le hN
  rw [he]
  change ((tieSet n h).filter (fun r => m≤r)).card<n/2+1
  -- floor arithmetic reduces n/2+1 to h+2; use direct proper subset.
  have hcard : (tieSet n h).card=n/2+1 := by
    rw [tieSet_card _ _ (by dsimp [n];omega)]
    dsimp [n];omega
  rw [← hcard]
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_subset_ne.mpr
  refine ⟨Finset.filter_subset _ _,?_⟩
  intro hEq
  have hmem : M∈tieSet n h := by
    change threshold (2*h+2+ε)∈tieSet (2*h+2+ε) h
    rw [threshold_eq_tie h ε hε]
    exact Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨h,Finset.mem_range.mpr (by omega),rfl⟩)
  rw [← hEq] at hmem
  exact (not_le_of_gt hm) (Finset.mem_filter.mp hmem).2

theorem one_optimalSet : optimalSet 1 1={1} := by
  ext r
  rw [optimal_mem,Finset.mem_singleton]
  constructor
  · intro h
    have h1 := h.1
    have h2 := h.2.1
    norm_num at h2
    omega
  · rintro rfl
    refine ⟨by norm_num,by norm_num,?_⟩
    intro s hs hN
    have he : s=1 := by norm_num at hN; omega
    subst s; exact le_rfl

theorem one_threshold : threshold 1=1 := by norm_num [threshold]

/-- Exact sharp count and uniqueness of the attaining threshold. -/
theorem sharp_multiplicity (n m : ℕ) (hn : 0<n) (hm : 0<m) (hN : m≤2^(n-1)) :
    (optimalSet n m).card≤n/2+1 ∧
    ((optimalSet n m).card=n/2+1 ↔ m=threshold n) := by
  refine ⟨optimal_card_bound n m hn hm,?_⟩
  by_cases h1 : n=1
  · subst n
    have he : m=1 := by norm_num at hN; omega
    subst m
    simp [one_optimalSet,one_threshold]
  · obtain ⟨h,ε,hε,rfl⟩ := radix_repr n (by omega)
    constructor
    · intro he
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have hnopt : 2^(2*h+2+ε-1)∉optimalSet (2*h+2+ε) m := by
          rw [optimal_mem]
          exact terminal_not_optimal_lt h ε m hε hlt
        have hcard := optimal_card_no_terminal (2*h+2+ε) m (by omega) hm hnopt
        omega
      · have hcard := optimal_card_larger h ε m hε hgt hN
        omega
    · intro he; subst m
      exact optimal_card_M h ε hε

theorem terminal_optimal_iff (n m : ℕ) (hn : 0<n) (hm : 0<m)
    (hN : m≤2^(n-1)) :
    OptimalOrder n m (2^(n-1)) ↔ threshold n≤m := by
  by_cases h1 : n=1
  · subst n
    have he : m=1 := by norm_num at hN; omega
    subst m
    rw [← optimal_mem,one_optimalSet,one_threshold]
    simp
  · obtain ⟨h,ε,hε,rfl⟩ := radix_repr n (by omega)
    exact ⟨fun hopt => by
      by_contra! hlt
      exact terminal_not_optimal_lt h ε m hε hlt hopt,
      fun hM => terminal_optimal_ge h ε m hε hM hN⟩

/-- In the saturation range every tying order is exactly one of the threshold's
dyadic ceilings that remains in the interval [m,N]. -/
theorem saturation_all_ties (n m : ℕ) (hn : 0<n) (hm : 0<m)
    (hM : threshold n≤m) (hN : m≤2^(n-1)) :
    optimalSet n m=candidates n (threshold n) ∩ profileOrders n m := by
  by_cases h1 : n=1
  · subst n
    have he : m=1 := by norm_num at hN; omega
    subst m
    simp [one_optimalSet,one_threshold,candidates,round,profileOrders]
  · obtain ⟨h,ε,hε,rfl⟩ := radix_repr n (by omega)
    rw [optimal_ge_threshold h ε m hε hM hN,candidates_M h ε hε]
    ext r
    simp only [Finset.mem_filter,Finset.mem_inter,profileOrders,Finset.mem_Icc]
    constructor
    · rintro ⟨hr,hmr⟩
      have hc : r∈candidates (2*h+2+ε) (threshold (2*h+2+ε)) := by
        rw [candidates_M h ε hε]; exact hr
      have hN' := (candidates_in_range _ _ _ (by omega) ((M_lt h ε hε).le) hc).2
      exact ⟨hr,hmr,by rwa [half_pow _ (by omega)]⟩
    · rintro ⟨hr,hmr,_⟩; exact ⟨hr,hmr⟩

end
#print axioms BC.xi_terminal
#print axioms BC.tieSet_values
#print axioms BC.optimal_at_threshold
#print axioms BC.threshold_pop_prev
#print axioms BC.threshold_prev_lt
#print axioms BC.terminal_optimal_ge
#print axioms BC.terminal_not_optimal_lt
#print axioms BC.optimal_ge_threshold
#print axioms BC.optimal_card_M
#print axioms BC.optimal_card_larger
#print axioms BC.one_optimalSet
#print axioms BC.one_threshold
#print axioms BC.sharp_multiplicity
#print axioms BC.terminal_optimal_iff
#print axioms BC.saturation_all_ties

end BC
