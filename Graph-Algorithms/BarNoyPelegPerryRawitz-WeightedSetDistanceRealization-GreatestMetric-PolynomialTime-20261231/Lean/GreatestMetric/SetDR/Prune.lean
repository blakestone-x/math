import SetDR.Source

namespace SetDR
variable {C : Type*} {n : ℕ}

def strictPrune (A : C → Finset Dist) (off : C → Bool) (c : C) : Finset Dist :=
  if off c then (A c).filter fun x => 0<x else A c

def OffDiagonal (key : Fin n → Fin n → C) (off : C → Bool) : Prop :=
  ∀ i j, off (key i j)=true ↔ i≠j

theorem prune_valid (A : C → Finset Dist) (key : Fin n → Fin n → C)
    (off : C → Bool) (ho : OffDiagonal key off) (hA : ValidLists A key false) :
    ValidLists (strictPrune A off) key true := by
  refine ⟨?_,?_,?_⟩
  · intro i
    have h : ¬off (key i i)=true := fun h => (ho i i).1 h rfl
    simpa [strictPrune,h] using hA.1 i
  · intro i j x hx
    by_cases h : off (key i j)=true
    · have hm : x∈A (key i j) := (Finset.mem_filter.mp (by simpa [strictPrune,h] using hx)).1
      exact hA.2.1 i j x hm
    · exact hA.2.1 i j x (by simpa [strictPrune,h] using hx)
  · intro _ i j hne x hx
    have h := (ho i j).2 hne
    exact (Finset.mem_filter.mp (by simpa [strictPrune,h] using hx : x∈(A (key i j)).filter fun x => 0<x)).2

theorem strictPrune_equiv (A : C → Finset Dist) (key : Fin n → Fin n → C)
    (off : C → Bool) (ho : OffDiagonal key off) (sym : Bool) (d : Matrix n) :
    Realizable (strictPrune A off) key sym true d ↔ Realizable A key sym true d := by
  constructor
  · rintro ⟨h,G,hr,hs,hp⟩
    refine ⟨?_,G,hr,hs,hp⟩
    intro i j
    have he := h i j
    by_cases hh : off (key i j)=true
    · exact (Finset.mem_filter.mp (by simpa [strictPrune,hh] using he : d i j∈(A (key i j)).filter fun x => 0<x)).1
    · simpa [strictPrune,hh] using he
  · rintro ⟨h,G,hr,hs,hp⟩
    refine ⟨?_,G,hr,hs,hp⟩
    intro i j
    by_cases hh : off (key i j)=true
    · simp only [strictPrune,hh,if_pos]
      exact Finset.mem_filter.mpr ⟨h i j,realizes_strict hr (hp rfl) i j ((ho i j).1 hh)⟩
    · simpa [strictPrune,hh] using h i j

theorem positive_pruned_correct [Fintype C] [DecidableEq C] (A : C → Finset Dist)
    (key : Fin n → Fin n → C) (surj : ∀ c : C, ∃ i j, key i j=c)
    (off : C → Bool) (ho : OffDiagonal key off) (sym : Bool)
    (hl : ValidLists A key false) (hk : KeySemantics key sym) :
    GraphCorrect A key sym true (solveMatrix (strictPrune A off) key) := by
  have hc := source_graph_correct (strictPrune A off) key surj sym true (prune_valid A key off ho hl) hk
  cases h : solveMatrix (strictPrune A off) key with
  | yes d =>
    rw [h] at hc
    exact ⟨(strictPrune_equiv A key off ho sym d).1 hc.1,
      fun e he => hc.2 e ((strictPrune_equiv A key off ho sym e).2 he)⟩
  | no =>
    rw [h] at hc
    rintro ⟨d,hd⟩
    exact hc ⟨d,(strictPrune_equiv A key off ho sym d).2 hd⟩
  | exhausted => rwa [h] at hc

def directedOff {n : ℕ} (p : Fin n×Fin n) : Bool := decide (p.1≠p.2)

theorem directed_off (n : ℕ) : OffDiagonal (directedKey (n:=n)) directedOff := by
  intro i j
  simp [directedOff,directedKey]

def symmetricOff {n : ℕ} (p : OrderedPair n) : Bool := decide (p.val.1≠p.val.2)

theorem symmetric_off (n : ℕ) : OffDiagonal (symmetricKey (n:=n)) symmetricOff := by
  intro i j
  by_cases h : i ≤ j
  · simp [symmetricOff,symmetricKey_le h]
  · simp [symmetricOff,symmetricKey_gt h,ne_comm]

theorem directed_positive_pruned {n : ℕ} (A : Fin n×Fin n→Finset Dist)
    (h : ValidLists A directedKey false) :
    GraphCorrect A directedKey false true (solveMatrix (strictPrune A directedOff) directedKey) :=
  positive_pruned_correct A directedKey directed_surj directedOff (directed_off n) false h
    (directed_key_semantics n)

theorem undirected_positive_pruned {n : ℕ} (A : OrderedPair n→Finset Dist)
    (h : ValidLists A symmetricKey false) :
    GraphCorrect A symmetricKey true true (solveMatrix (strictPrune A symmetricOff) symmetricKey) :=
  positive_pruned_correct A symmetricKey symmetric_surj symmetricOff (symmetric_off n) true h
    (symmetric_key_semantics n)

end SetDR

#print axioms SetDR.prune_valid
#print axioms SetDR.strictPrune_equiv
#print axioms SetDR.positive_pruned_correct
#print axioms SetDR.directed_off
#print axioms SetDR.symmetric_off
#print axioms SetDR.directed_positive_pruned
#print axioms SetDR.undirected_positive_pruned
