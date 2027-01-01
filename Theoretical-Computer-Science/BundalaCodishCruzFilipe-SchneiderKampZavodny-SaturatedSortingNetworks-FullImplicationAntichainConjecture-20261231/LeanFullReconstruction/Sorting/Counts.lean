import Sorting.Projection
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]
namespace Layer
variable (L : Layer I)
noncomputable def edgeSet : Finset (I×I) := by
  classical
  exact Finset.univ.filter (fun a => L.edge a.1 a.2)
noncomputable def pairedLow : Finset I := by
  classical
  exact Finset.univ.filter (fun i => L.mate i≠i ∧ L.low i=true)
noncomputable def pairedHigh : Finset I := by
  classical
  exact Finset.univ.filter (fun i => L.mate i≠i ∧ L.low i=false)
noncomputable def free : Finset I := Finset.univ.filter (fun i => L.mate i=i)

omit [DecidableEq I] in
theorem mem_edgeSet (a b : I) : (a,b)∈L.edgeSet ↔ L.edge a b := by
  classical
  simp [edgeSet]
theorem mem_pairedLow (i : I) : i∈L.pairedLow ↔ L.mate i≠i ∧ L.low i=true := by
  classical
  simp [pairedLow]
theorem mem_pairedHigh (i : I) : i∈L.pairedHigh ↔ L.mate i≠i ∧ L.low i=false := by
  classical
  simp [pairedHigh]
theorem mem_free (i : I) : i∈L.free ↔ L.mate i=i := by simp [free]

theorem edgeSet_eq_image : L.edgeSet = L.pairedLow.image (fun i => (i,L.mate i)) := by
  classical
  ext a
  rcases a with ⟨i,j⟩
  rw [mem_edgeSet,Finset.mem_image]
  constructor
  · intro h
    exact ⟨i,(L.mem_pairedLow i).2 ⟨by rw [h.1]; exact h.2.1.symm,h.2.2⟩,by rw [h.1]⟩
  · rintro ⟨a,ha,he⟩
    have h₁ : a=i := congrArg Prod.fst he
    have h₂ : L.mate a=j := congrArg Prod.snd he
    subst a
    have hh := (L.mem_pairedLow i).1 ha
    exact ⟨h₂,by rw [←h₂];exact Ne.symm hh.1,hh.2⟩

theorem edge_card : L.edgeSet.card=L.pairedLow.card := by
  rw [edgeSet_eq_image]
  exact Finset.card_image_of_injective _ (fun _ _ h => congrArg Prod.fst h)

theorem high_eq_image : L.pairedHigh = L.pairedLow.image L.mate := by
  classical
  ext a
  rw [mem_pairedHigh,Finset.mem_image]
  constructor
  · rintro ⟨ha,hl⟩
    refine ⟨L.mate a,(L.mem_pairedLow _).2 ⟨?_,?_⟩,L.inv a⟩
    · rw [L.inv]; exact Ne.symm ha
    · rw [L.opposite a ha,hl];rfl
  · rintro ⟨i,hi,rfl⟩
    have hh := (L.mem_pairedLow i).1 hi
    refine ⟨?_,?_⟩
    · rw [L.inv];exact Ne.symm hh.1
    · rw [L.opposite i hh.1,hh.2];rfl

theorem high_card : L.pairedHigh.card=L.pairedLow.card := by
  rw [high_eq_image,Finset.card_image_of_injective _ L.inv.injective]

theorem paired_disjoint : Disjoint L.pairedLow L.pairedHigh := by
  apply Finset.disjoint_left.mpr
  intro i hl hh
  have h₁ := (L.mem_pairedLow i).1 hl
  have h₂ := (L.mem_pairedHigh i).1 hh
  rw [h₁.2] at h₂
  exact (by decide : (true:Bool)≠false) h₂.2

theorem free_disjoint : Disjoint (L.pairedLow∪L.pairedHigh) L.free := by
  apply Finset.disjoint_left.mpr
  intro i h hf
  have he := (L.mem_free i).1 hf
  rcases Finset.mem_union.mp h with hl|hh
  · exact ((L.mem_pairedLow i).1 hl).1 he
  · exact ((L.mem_pairedHigh i).1 hh).1 he

theorem blocks_cover : L.pairedLow∪L.pairedHigh∪L.free=Finset.univ := by
  ext i
  simp only [Finset.mem_union,mem_pairedLow,mem_pairedHigh,mem_free,Finset.mem_univ,iff_true]
  by_cases h : L.mate i=i
  · exact Or.inr h
  · cases hl : L.low i
    · exact Or.inl (Or.inr ⟨h,rfl⟩)
    · exact Or.inl (Or.inl ⟨h,rfl⟩)

theorem edge_card_formula : 2*L.edgeSet.card + L.free.card = Fintype.card I := by
  have h := congrArg Finset.card L.blocks_cover
  rw [Finset.card_union_of_disjoint L.free_disjoint,Finset.card_union_of_disjoint L.paired_disjoint,
    L.high_card,←L.edge_card,Finset.card_univ] at h
  omega

theorem maximal_edge_count (h : L.free.card≤1) : L.edgeSet.card = Fintype.card I/2 := by
  have := L.edge_card_formula
  omega
end Layer

noncomputable def strictSet (F S : Layer I) : Finset (I×I) := by
  classical
  exact Finset.univ.filter (fun a => strict F S a.1 a.2)
noncomputable def projectedSet (F S : Layer I) : Finset (I×I) :=
  F.edgeSet.image (fun a => (S.lowOut a.1,S.highOut a.2))

theorem strictSet_eq_union (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S) :
    strictSet F S=S.edgeSet∪projectedSet F S := by
  classical
  ext a
  rcases a with ⟨i,j⟩
  simp only [strictSet,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_union,Layer.mem_edgeSet,
    projectedSet,Finset.mem_image]
  rw [strict_ordinary_iff F S hn ha]
  constructor
  · rintro (he|⟨a,b,he,ha,hb⟩)
    · exact Or.inl he
    · exact Or.inr ⟨(a,b),(F.mem_edgeSet a b).2 he,Prod.ext ha hb⟩
  · rintro (he|⟨⟨a,b⟩,he,h⟩)
    · exact Or.inl he
    · exact Or.inr ⟨a,b,(F.mem_edgeSet a b).1 he,congrArg Prod.fst h,congrArg Prod.snd h⟩

theorem projected_disjoint (F S : Layer I) (hn : noRepeat F S) :
    Disjoint S.edgeSet (projectedSet F S) := by
  apply Finset.disjoint_left.mpr
  intro a ha hb
  rcases a with ⟨i,j⟩
  have hs := (S.mem_edgeSet i j).1 ha
  obtain ⟨⟨a,b⟩,he,h⟩ := Finset.mem_image.mp hb
  have hh := first_projection_distinct F S hn ((F.mem_edgeSet a b).1 he)
  have hi : S.lowOut a=i := congrArg Prod.fst h
  have hj : S.highOut b=j := congrArg Prod.snd h
  rw [hi,hj] at hh
  exact hh ((S.mem_block i j).2 (Or.inr hs.1.symm))

theorem projected_card (F S : Layer I) (ha : noAligned F S) :
    (projectedSet F S).card=F.edgeSet.card := by
  classical
  unfold projectedSet
  apply Finset.card_image_of_injOn
  rintro ⟨a,b⟩ hab ⟨c,d⟩ hcd he
  obtain ⟨h₁,h₂⟩ := first_projection_injective F S ha ((F.mem_edgeSet a b).1 hab)
    ((F.mem_edgeSet c d).1 hcd) (congrArg Prod.fst he) (congrArg Prod.snd he)
  exact Prod.ext h₁ h₂

theorem strictSet_card (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S) :
    (strictSet F S).card=S.edgeSet.card+F.edgeSet.card := by
  rw [strictSet_eq_union F S hn ha,Finset.card_union_of_disjoint (projected_disjoint F S hn),projected_card F S ha]
end Sorting

#print axioms Sorting.Layer.edgeSet
#print axioms Sorting.Layer.pairedLow
#print axioms Sorting.Layer.pairedHigh
#print axioms Sorting.Layer.free
#print axioms Sorting.Layer.mem_edgeSet
#print axioms Sorting.Layer.mem_pairedLow
#print axioms Sorting.Layer.mem_pairedHigh
#print axioms Sorting.Layer.mem_free
#print axioms Sorting.Layer.edgeSet_eq_image
#print axioms Sorting.Layer.edge_card
#print axioms Sorting.Layer.high_eq_image
#print axioms Sorting.Layer.high_card
#print axioms Sorting.Layer.paired_disjoint
#print axioms Sorting.Layer.free_disjoint
#print axioms Sorting.Layer.blocks_cover
#print axioms Sorting.Layer.edge_card_formula
#print axioms Sorting.Layer.maximal_edge_count
#print axioms Sorting.strictSet
#print axioms Sorting.projectedSet
#print axioms Sorting.strictSet_eq_union
#print axioms Sorting.projected_disjoint
#print axioms Sorting.projected_card
#print axioms Sorting.strictSet_card
