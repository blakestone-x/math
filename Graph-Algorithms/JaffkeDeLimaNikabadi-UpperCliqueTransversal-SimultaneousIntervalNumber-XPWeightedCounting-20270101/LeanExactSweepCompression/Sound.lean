import ActiveBridge
open scoped BigOperators
namespace SimultaneousUCT
variable {V : Type*} [DecidableEq V]
theorem expired_witness (v : V) (s s' : FullType V) (hs : witnessedTail s)
    (h : fullExpire v s=some s') :
    ∀ a∈s,a.1=v→a.2=true := by
  intro a ha hval
  cases s with
  | nil => simp at ha
  | cons b rest =>
    rcases List.mem_cons.mp ha with rfl|ht
    · simp [fullExpire,hval] at h
      exact h.1
    · exact hs a ht
end SimultaneousUCT
namespace SimultaneousUCT
variable {V D : Type*} [DecidableEq V] [DecidableEq D]
theorem clique_hit_test (R : Repr V D) (S C : Finset V) (t : ℤ) (F : Finset (Finset D))
    (s : FullState V (Finset D)) (hs : exactActive R S t s)
    (hF : assignedTypes R C t F) (hInv : stateInvariant R.r s) :
    (fullClique F s).isSome=true ↔ (S∩C).Nonempty := by
  unfold fullClique
  dsimp only
  rw [← exact_clique_intersection_count R S C t F s hs hF hInv,← Finset.card_pos]
  by_cases h0 : (S∩C).card=0
  · simp [h0]
  · have hn : min 2 (S∩C).card≠0 := by omega
    rw [if_neg hn]
    split_ifs <;> simp [Nat.pos_of_ne_zero h0]
theorem clique_private_mark (R : Repr V D) (S C : Finset V) (t : ℤ) (F : Finset (Finset D))
    (s : FullState V (Finset D)) (hs : exactActive R S t s)
    (hF : assignedTypes R C t F) (hInv : stateInvariant R.r s)
    (hcount : (S∩C).card=1) (v : V) (hv : v∈S∩C) :
    ∃ s',fullClique F s=some s' ∧ (v,true)∈s' (R.lab v) ∧ Private S C v := by
  have hsum : ∑ L∈F,(s L).length=1 := (exact_clique_intersection_count R S C t F s hs hF hInv).symm.trans hcount
  obtain ⟨hvS,hvC⟩ := Finset.mem_inter.mp hv
  obtain ⟨hva,hvF⟩ := (hF v).mp hvC
  have hvlist := (hs (R.lab v) v).mpr ⟨hvS,hva,rfl⟩
  have hlen : (s (R.lab v)).length≤1 := by
    have h := Finset.single_le_sum (f:=fun L=>(s L).length) (fun L _=>Nat.zero_le _) hvF
    change (s (R.lab v)).length≤∑ L∈F,(s L).length at h
    rwa [hsum] at h
  obtain ⟨a,ha,hav⟩ := List.mem_map.mp hvlist
  have he : s (R.lab v)=[a] := by
    cases h : s (R.lab v) with
    | nil => simp [h] at ha
    | cons b rest =>
      have hn : rest=[] := by
        have hh : rest.length+1≤1 := by simpa [h] using hlen
        have hh' : rest.length=0 := by omega
        exact List.length_eq_zero_iff.mp hh'
      subst rest
      have hab : a=b := by simpa [h] using ha
      simp [hab]
  let s' := fun L=>if L∈F then fullMark (s L) else s L
  refine ⟨s',?_,?_,?_⟩
  · simp [fullClique,hsum,s']
  · simp [s',hvF,he,fullMark,hav]
  · refine ⟨hvS,hvC,?_⟩
    intro u hu huC
    have hu' : u∈S∩C := Finset.mem_inter.mpr ⟨hu,huC⟩
    exact Finset.card_eq_one.mp hcount |>.elim (fun x hx=>by
      rw [hx,Finset.mem_singleton] at hv hu'
      exact hu'.trans hv.symm)
end SimultaneousUCT
#print axioms SimultaneousUCT.expired_witness
#print axioms SimultaneousUCT.clique_hit_test
#print axioms SimultaneousUCT.clique_private_mark
