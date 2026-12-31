import BC.Valuation
namespace BC
noncomputable section
open Classical
open scoped BigOperators

theorem optimal_equal {n m r s : ℕ} (hr : OptimalOrder n m r) (hs : OptimalOrder n m s) :
    xi n r=xi n s := le_antisymm (hr.2.2 _ hs.1 hs.2.1) (hs.2.2 _ hr.1 hr.2.1)

theorem optimal_gap {n m r s : ℕ} (hn : 0<n) (hm : 0<m)
    (hr : OptimalOrder n m r) (hs : OptimalOrder n m s)
    (hrs : r<s) (hsN : s<2^(n-1)) :
    v2 r+2≤v2 s := by
  have hcR := optimal_in_candidates n m r hn hm hr
  have hcS := optimal_in_candidates n m s hn hm hs
  have hval := candidate_valuation_increasing hm hcR hcS hrs
  by_contra! hgap
  have hvEq : v2 s=v2 r+1 := by omega
  have hposR : 0<r := hm.trans_le hr.1
  have hposS : 0<s := hm.trans_le hs.1
  have hcT := next_candidate hn hm hcR (hrs.trans hsN)
  have htLe := next_candidate_le hm hcR hcS hrs
  have hP : 0<2^(v2 r) := by positivity
  have htGt : r<r+2^(v2 r) := by omega
  have htEq : r+2^(v2 r)=s := by
    by_contra! htne
    have hlt : r+2^(v2 r)<s := lt_of_le_of_ne htLe htne
    have h1 := candidate_valuation_increasing hm hcR hcT htGt
    have h2 := candidate_valuation_increasing hm hcT hcS hlt
    omega
  have hpop := pop_same_of_gap_one r hposR (by rw [htEq,hvEq])
  rw [htEq] at hpop
  have hN : 2^(n-1)≤2^n := Nat.pow_le_pow_right (by decide) (by omega)
  have hrN : r≤2^n := hrs.le.trans (hsN.le.trans hN)
  have hsN' : s≤2^n := hsN.le.trans hN
  have hstepR := slope_step n r hposR
  rw [htEq,xiZ_eq _ _ hsN',xiZ_eq _ _ hrN,optimal_equal hr hs,sub_self] at hstepR
  have hzero : (n:ℤ)-2*pop r-v2 r=0 := by
    rcases mul_eq_zero.mp hstepR.symm with hp | hz
    · have hp' : 0<(2^(v2 r):ℕ) := by positivity
      exact (by exact_mod_cast hp' : (0:ℤ)<(2^(v2 r):ℕ)).ne' hp |>.elim
    · exact hz
  have hcU := next_candidate hn hm hcS hsN
  have hM' : m≤2^(n-1) := hs.1.trans hsN.le
  obtain ⟨huM,huN⟩ := candidates_in_range n m (s+2^(v2 s)) hn hM' hcU
  have hle := hs.2.2 _ huM (by rwa [half_pow n hn])
  rw [hvEq] at hle
  have hstepS := slope_step n s hposS
  rw [xiZ_eq _ _ (huN.trans hN),xiZ_eq _ _ hsN',hpop,hvEq] at hstepS
  have hnegative : (n:ℤ)-2*pop r-(v2 r+1:ℕ) = -1 := by push_cast; omega
  rw [hnegative,mul_neg_one] at hstepS
  have hpN : 0<2^(v2 r+1) := by positivity
  omega

def optimalSet (n m : ℕ) : Finset ℕ :=
  (profileOrders n m).filter (OptimalOrder n m)

@[simp] theorem optimal_mem (n m r : ℕ) : r∈optimalSet n m ↔ OptimalOrder n m r := by
  simp only [optimalSet,profileOrders,Finset.mem_filter,Finset.mem_Icc]
  exact ⟨And.right,fun h => ⟨⟨h.1,h.2.1⟩,h⟩⟩

def nonterminalOpt (n m : ℕ) := (optimalSet n m).erase (2^(n-1))

theorem nonterminal_card_bound (n m : ℕ) (hn : 0<n) (hm : 0<m) :
    (nonterminalOpt n m).card≤n/2 := by
  have hlt : ∀ r∈nonterminalOpt n m, r<2^(n-1) := by
    intro r hr
    obtain ⟨hne,hop⟩ := Finset.mem_erase.mp hr
    have h := (optimal_mem n m r).mp hop
    have hh := h.2.1
    rw [half_pow n hn] at hh
    exact lt_of_le_of_ne hh hne
  have hinj : Set.InjOn (fun r : ℕ => v2 r/2) (nonterminalOpt n m) := by
    intro a ha b hb he
    change v2 a/2=v2 b/2 at he
    have ha' := (optimal_mem _ _ _).mp (Finset.mem_erase.mp ha).2
    have hb' := (optimal_mem _ _ _).mp (Finset.mem_erase.mp hb).2
    by_contra hn'
    rcases lt_or_gt_of_ne hn' with hlt' | hgt'
    · have h := optimal_gap hn hm ha' hb' hlt' (hlt b hb)
      omega
    · have h := optimal_gap hn hm hb' ha' hgt' (hlt a ha)
      omega
  rw [← Finset.card_image_of_injOn hinj,← Finset.card_range (n/2)]
  apply Finset.card_le_card
  intro j hj
  obtain ⟨r,hr,rfl⟩ := Finset.mem_image.mp hj
  have hop := (optimal_mem _ _ _).mp (Finset.mem_erase.mp hr).2
  have h := v2_lt_of_lt_pow (hm.trans_le hop.1) (hlt r hr)
  exact Finset.mem_range.mpr (by omega)

theorem optimal_card_bound (n m : ℕ) (hn : 0<n) (hm : 0<m) :
    (optimalSet n m).card≤n/2+1 := by
  have h := nonterminal_card_bound n m hn hm
  unfold nonterminalOpt at h
  by_cases hmem : 2^(n-1)∈optimalSet n m
  · rw [Finset.card_erase_of_mem hmem] at h
    omega
  · rw [Finset.erase_eq_of_notMem hmem] at h
    omega

theorem optimal_card_no_terminal (n m : ℕ) (hn : 0<n) (hm : 0<m)
    (h : 2^(n-1)∉optimalSet n m) :
    (optimalSet n m).card≤n/2 := by
  have hh := nonterminal_card_bound n m hn hm
  rwa [nonterminalOpt,Finset.erase_eq_of_notMem h] at hh

end
#print axioms BC.optimal_equal
#print axioms BC.optimal_gap
#print axioms BC.optimal_mem
#print axioms BC.nonterminal_card_bound
#print axioms BC.optimal_card_bound
#print axioms BC.optimal_card_no_terminal

end BC
