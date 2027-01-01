import TriangleCertificate

namespace BergeWing
inductive CliqueDecomp : List (Finset V) → Finset V → Prop
  | empty : CliqueDecomp [] ∅
  | cons {c : Finset V} {l : List (Finset V)} {s : Finset V}
      (hc : IsClique c) (hd : Disjoint c s) (hr : CliqueDecomp l s) :
      CliqueDecomp (c :: l) (c ∪ s)
def cost (l : List (Finset V)) : Nat := (l.map fun c => min 2 c.card).sum
def bipartiteCards (s : Finset V) : Set Nat :=
  {k | ∃ u ⊆ s, (∃ c : V → Bool, proper u c) ∧ u.card = k}
def cliqueCosts (s : Finset V) : Set Nat := {k | ∃ l, CliqueDecomp l s ∧ cost l = k}
theorem clique_sub (s t : Finset V) (ht : t ⊆ s) (h : IsClique s) : IsClique t :=
  fun a ha b hb hn => h a (ht ha) b (ht hb) hn
theorem two_color_clique_bound (s : Finset V) (c : V → Bool) (hc : proper s c) (hcl : IsClique s) : s.card ≤ 2 := by
  have hinj : Set.InjOn c ↑s := by
    intro a ha b hb he
    by_contra hn
    exact (hc a ha b hb (hcl a ha b hb hn)) he
  have h := Finset.card_le_card_of_injOn c (s := s) (t := Finset.univ) (fun _ _ => Finset.mem_univ _) hinj
  simpa using h
theorem weak_duality {s u : Finset V} {l : List (Finset V)} (h : CliqueDecomp l s) (hu : u ⊆ s)
    (c : V → Bool) (hc : proper u c) : u.card ≤ cost l := by
  induction h generalizing u with
  | empty => have : u = ∅ := Finset.subset_empty.mp hu; simp [this,cost]
  | @cons b l s hcl hd hr ih =>
    let x := u ∩ b
    let y := u ∩ s
    have hx : x ⊆ b := Finset.inter_subset_right
    have hy : y ⊆ s := Finset.inter_subset_right
    have hxc : proper x c := fun a ha d hd had => hc a (Finset.mem_inter.mp ha).1 d (Finset.mem_inter.mp hd).1 had
    have hyc : proper y c := fun a ha d hd had => hc a (Finset.mem_inter.mp ha).1 d (Finset.mem_inter.mp hd).1 had
    have hxb := two_color_clique_bound x c hxc (clique_sub b x hx hcl)
    have hxy : x ∪ y = u := by
      ext a
      simp only [x,y,Finset.mem_union,Finset.mem_inter]
      constructor
      · rintro (h|h) <;> exact h.1
      · intro ha; rcases Finset.mem_union.mp (hu ha) with h|h
        · exact Or.inl ⟨ha,h⟩
        · exact Or.inr ⟨ha,h⟩
    have hdis : Disjoint x y := Finset.disjoint_of_subset_left hx (Finset.disjoint_of_subset_right hy hd)
    have hcx := Finset.card_le_card hx
    have hcy := ih hy hyc
    have hcard : u.card = x.card + y.card := by rw [← hxy,Finset.card_union_of_disjoint hdis]
    change u.card ≤ min 2 b.card + cost l
    omega
theorem singletons (s : Finset V) : ∃ l, CliqueDecomp l s ∧ cost l = s.card := by
  induction s using Finset.induction_on with
  | empty => exact ⟨[],CliqueDecomp.empty,rfl⟩
  | @insert a s ha ih =>
    obtain ⟨l,hl,hcost⟩ := ih
    have hc : IsClique {a} := by
      intro x hx y hy hne
      simp only [Finset.mem_singleton] at hx hy
      exact (hne (hx.trans hy.symm)).elim
    have hd : Disjoint ({a} : Finset V) s := by simpa
    refine ⟨{a}::l,?_,?_⟩
    · simpa using CliqueDecomp.cons hc hd hl
    · simp [cost,ha,← hcost,Nat.add_comm]
theorem triSet_clique : ∀ i : Fin 7, IsClique (triSet i) := by
  unfold IsClique
  decide
theorem packing_partition (p : Finset (Fin 7)) (s : Finset V)
    (hp : pairDisj p) (hs : ∀ i∈p, triSet i ⊆ s) :
    ∃ l, CliqueDecomp l s ∧ cost l + p.card = s.card := by
  induction p using Finset.induction_on generalizing s with
  | empty => obtain ⟨l,hl,hcost⟩ := singletons s; exact ⟨l,hl,by simpa⟩
  | @insert i p hi ih =>
    have hiS := hs i (Finset.mem_insert_self _ _)
    let r := s \ triSet i
    have hr : ∀ j∈p, triSet j ⊆ r := by
      intro j hj a ha
      refine Finset.mem_sdiff.mpr ⟨hs j (Finset.mem_insert_of_mem hj) ha,?_⟩
      intro hai
      exact Finset.disjoint_left.mp (hp i (Finset.mem_insert_self _ _) j (Finset.mem_insert_of_mem hj)
        (fun he => hi (he ▸ hj))) hai ha
    have hp' : pairDisj p := fun a ha b hb hne => hp a (Finset.mem_insert_of_mem ha) b (Finset.mem_insert_of_mem hb) hne
    obtain ⟨l,hl,hcost⟩ := ih r hp' hr
    have hdis : Disjoint (triSet i) r := Finset.disjoint_sdiff
    have hUnion : triSet i ∪ r = s := by
      ext a
      simp only [r,Finset.mem_union,Finset.mem_sdiff]
      constructor
      · rintro (h|h); exact hiS h; exact h.1
      · intro ha; by_cases h : a ∈ triSet i; exact Or.inl h; exact Or.inr ⟨ha,h⟩
    refine ⟨triSet i::l,?_ ,?_⟩
    · rw [← hUnion]; exact CliqueDecomp.cons (triSet_clique i) hdis hl
    · have hcard : s.card = 3 + r.card := by rw [← hUnion,Finset.card_union_of_disjoint hdis,tri_card]
      simp only [cost,List.map_cons,List.sum_cons,tri_card,Finset.card_insert_of_notMem hi]
      change min 2 3 + cost l + (p.card+1) = s.card
      omega
end BergeWing

#print axioms BergeWing.CliqueDecomp
#print axioms BergeWing.cost
#print axioms BergeWing.bipartiteCards
#print axioms BergeWing.cliqueCosts
#print axioms BergeWing.clique_sub
#print axioms BergeWing.two_color_clique_bound
#print axioms BergeWing.weak_duality
#print axioms BergeWing.singletons
#print axioms BergeWing.triSet_clique
#print axioms BergeWing.packing_partition
