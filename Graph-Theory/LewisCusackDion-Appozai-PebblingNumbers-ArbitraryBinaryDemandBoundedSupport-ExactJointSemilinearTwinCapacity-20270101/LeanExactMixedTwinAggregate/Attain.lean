import Capacity
open scoped BigOperators
namespace PebbleTwin
open PebbleBound
variable {V : Type*} [Fintype V] [DecidableEq V]
omit [Fintype V] in theorem point_pair_arrival (C : Stock V) (u w : V) :
  (C+unit u) w/2=C w/2+unit u w*(C u%2) := by
  by_cases h : w=u
  · subst w; simp [Pi.add_apply,unit]; omega
  · simp [Pi.add_apply,unit,h]
omit [Fintype V] in theorem point_odd_arrival (C : Stock V) (u w : V) :
  (C+unit u) w%2+unit u w*(C u%2)=C w%2+unit u w*(1-C u%2) := by
  by_cases h : w=u
  · subst w; simp [Pi.add_apply,unit]; omega
  · simp [Pi.add_apply,unit,h]
omit [Fintype V] in theorem pairs_arrival (S : Finset V) (C : Stock V) (u : V) (hu : u∈S) :
  pairs S (C+unit u)=pairs S C+C u%2 := by
  have H := Finset.sum_congr (rfl : S=S) (fun w hw => point_pair_arrival C u w)
  simpa only [Finset.sum_add_distrib,← Finset.sum_mul,pairs,mark_sum,mark,if_pos hu,one_mul] using H
omit [Fintype V] in theorem odds_arrival (S : Finset V) (C : Stock V) (u : V) (hu : u∈S) :
  odds S (C+unit u)+C u%2=odds S C+(1-C u%2) := by
  have H := Finset.sum_congr (rfl : S=S) (fun w hw => point_odd_arrival C u w)
  simpa only [Finset.sum_add_distrib,← Finset.sum_mul,odds,mark_sum,mark,if_pos hu,one_mul] using H
omit [Fintype V] in theorem exists_greedy_arrival (S : Finset V) (hs : S.Nonempty) (C : Stock V) (I : ℕ) :
  ∃ A : Stock V, (∀ v∉S,A v=0) ∧ (∑ v∈S,A v)=I ∧ pairs S (C+A)=capacity (pairs S C) (odds S C) I := by
  classical
  induction I generalizing C with
  | zero =>
    exact ⟨0,by simp,by simp,by simp [capacity,credit]⟩
  | succ I ih =>
    obtain ⟨u,hu,Hpar⟩ : ∃ u∈S, 0<odds S C→C u%2=1 := by
      by_cases h : 0<odds S C
      · obtain ⟨u,hu,hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero (ne_of_gt h)
        exact ⟨u,hu,fun _ => by omega⟩
      · exact ⟨hs.choose,hs.choose_spec,fun h' => (h h').elim⟩
    obtain ⟨A,hA,hcount,hpairs⟩ := ih (C+unit u)
    refine ⟨unit u+A,?_,?_,?_⟩
    · intro v hv
      have hne : v≠u := fun h => hv (h ▸ hu)
      simp [unit,hne,hA v hv]
    · simp [Pi.add_apply,Finset.sum_add_distrib,mark_sum,mark,hu,hcount,Nat.add_comm]
    · rw [← add_assoc,hpairs]
      have hp := pairs_arrival S C u hu
      have ho := odds_arrival S C u hu
      have hmod : C u%2≤odds S C := by
        unfold odds
        exact Finset.single_le_sum (fun x _ => Nat.zero_le (C x%2)) hu
      unfold capacity credit
      by_cases h : 0<odds S C
      · have h' := Hpar h
        omega
      · omega
omit [Fintype V] in theorem allocate (S : Finset V) (cap : Stock V) (F : ℕ) (h : F≤∑ v∈S,cap v) :
  ∃ B : Stock V, (∀ v∉S,B v=0) ∧ (∀ v∈S,B v≤cap v) ∧ (∑ v∈S,B v)=F := by
  classical
  induction S using Finset.induction_on generalizing F with
  | empty =>
    have hf : F=0 := by simpa using h
    exact ⟨0,by simp,by simp,by simp [hf]⟩
  | @insert a S ha ih =>
    let k := min F (cap a)
    have hk : F-k≤∑ v∈S,cap v := by
      rw [Finset.sum_insert ha] at h
      dsimp [k]
      omega
    obtain ⟨B,hSupp,hCap,hB⟩ := ih (F-k) hk
    let B' := Function.update B a k
    refine ⟨B',?_,?_,?_⟩
    · intro v hv
      have hna : v≠a := fun he => hv (by simp [he])
      have hns : v∉S := fun he => hv (Finset.mem_insert_of_mem he)
      simp [B',hna,hSupp v hns]
    · intro v hv
      rcases Finset.mem_insert.mp hv with rfl|hv
      · simp [B',k]
      · have hna : v≠a := fun he => ha (he ▸ hv)
        simpa [B',hna] using hCap v hv
    · rw [Finset.sum_insert ha]
      have H : ∑ v∈S,B' v = ∑ v∈S,B v := by
        apply Finset.sum_congr rfl
        intro v hv
        have hna : v≠a := fun he => ha (he ▸ hv)
        simp [B',hna]
      rw [H,hB,show B' a=k by simp [B']]
      dsimp [k]
      omega
omit [Fintype V] in theorem capacity_attained (S : Finset V) (hs : S.Nonempty) (C : Stock V) (I F : ℕ)
  (H : F≤capacity (pairs S C) (odds S C) I) :
  ∃ A B : Stock V, (∀ v∉S,A v=0 ∧ B v=0) ∧ (∑ v∈S,A v)=I ∧ (∑ v∈S,B v)=F ∧
    ∀ v∈S, 2*B v≤C v+A v := by
  obtain ⟨A,hA,hcount,hpairs⟩ := exists_greedy_arrival S hs C I
  have hF : F≤∑ v∈S,(C v+A v)/2 := by
    rw [← hpairs] at H
    exact H
  obtain ⟨B,hB,hcap,hF⟩ := allocate S (fun v => (C v+A v)/2) F hF
  refine ⟨A,B,fun v hv => ⟨hA v hv,hB v hv⟩,hcount,hF,?_⟩
  intro v hv
  have H := hcap v hv
  omega
end PebbleTwin
#print axioms PebbleTwin.point_pair_arrival
#print axioms PebbleTwin.point_odd_arrival
#print axioms PebbleTwin.pairs_arrival
#print axioms PebbleTwin.odds_arrival
#print axioms PebbleTwin.exists_greedy_arrival
#print axioms PebbleTwin.allocate
#print axioms PebbleTwin.capacity_attained
