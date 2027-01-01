import Ordinary
namespace GeRank
open scoped BigOperators Matrix
open Matrix InterlaceGF2
variable {ι E:Type*} [Fintype ι] [DecidableEq ι] [Fintype E] [DecidableEq E]

theorem adj_stretch_half (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool) (leaf:ι→Bool) (s t i:ι) (b:Bool) (e:E):
    (stretchGraph u v l r leaf s t b).Adj (Sum.inl i) (Sum.inr (Sum.inl e))↔
      (l e=true ∧ i=u e)∨(r e=true ∧ i=v e):=by
  change col u v l r leaf (Sum.inl e) i=1↔_
  unfold col
  cases hl:l e <;> cases hr:r e <;> by_cases hi:i=u e <;> by_cases hj:i=v e <;>
    simp [hl,hr,hi,hj,huv e,(huv e).symm] at *

theorem adj_stretch_leaf (u v:E→ι) (l r:E→Bool) (leaf:ι→Bool) (s t i j:ι) (b:Bool):
    (stretchGraph u v l r leaf s t b).Adj (Sum.inl i) (Sum.inr (Sum.inr j))↔leaf j=true ∧ i=j:=by
  change col u v l r leaf (Sum.inr j) i=1↔_
  unfold col
  cases h:leaf j <;> by_cases hi:i=j <;> simp [h,hi,Pi.single_apply]

theorem adj_stretch_row (u v:E→ι) (l r:E→Bool) (leaf:ι→Bool) (s t i j:ι) (b:Bool) (hst:s≠t):
    (stretchGraph u v l r leaf s t b).Adj (Sum.inl i) (Sum.inl j)↔
    b=true ∧ ((i=s ∧ j=t)∨(i=t ∧ j=s)):=by
  change rowSwitch s t b i j=1↔_
  cases b with
  | false=>simp [rowSwitch]
  | true=>
    change terminal s t i j=1↔(true=true ∧ _)
    change (Pi.single s (1:F):ι→F) i*(Pi.single t (1:F):ι→F) j+(Pi.single t (1:F):ι→F) i*(Pi.single s (1:F):ι→F) j=1↔_
    by_cases hs:i=s <;> by_cases ht:i=t <;> by_cases js:j=s <;> by_cases jt:j=t <;>
      simp [hs,ht,js,jt,Pi.single_apply,hst,hst.symm] at *

theorem adj_stretch_columns (u v:E→ι) (l r:E→Bool) (leaf:ι→Bool) (s t:ι) (b:Bool)
    (i j:E⊕ι):¬(stretchGraph u v l r leaf s t b).Adj (Sum.inr i) (Sum.inr j):=by
  change ¬(0:F)=1
  decide

abbrev Data (ι E:Type*) := (E→Bool)×(E→Bool)×(ι→Bool)×Bool

def chosenGraph (u v:E→ι) (s t:ι) (p:Data ι E):SimpleGraph (ι⊕(E⊕ι)):=
  stretchGraph u v p.1 p.2.1 p.2.2.1 s t p.2.2.2

def saturatedGraph (u v:E→ι) (s t:ι):SimpleGraph (ι⊕(E⊕ι)):=
  stretchGraph u v (fun _=>true) (fun _=>true) (fun _=>true) s t true

theorem chosenGraph_le (u v:E→ι) (huv:∀e,u e≠v e) (s t:ι) (hst:s≠t) (p:Data ι E):
    chosenGraph u v s t p≤saturatedGraph u v s t:=by
  intro a b hab
  cases a with
  | inl i=>
    cases b with
    | inl j=>
      have h:=(adj_stretch_row u v p.1 p.2.1 p.2.2.1 s t i j p.2.2.2 hst).1 hab
      exact (adj_stretch_row u v _ _ _ s t i j true hst).2 ⟨rfl,h.2⟩
    | inr c=>
      cases c with
      | inl e=>
        rcases (adj_stretch_half u v huv p.1 p.2.1 p.2.2.1 s t i p.2.2.2 e).1 hab with h|h
        · exact (adj_stretch_half u v huv _ _ _ s t i true e).2 (Or.inl ⟨rfl,h.2⟩)
        · exact (adj_stretch_half u v huv _ _ _ s t i true e).2 (Or.inr ⟨rfl,h.2⟩)
      | inr j=>
        have h:=(adj_stretch_leaf u v p.1 p.2.1 p.2.2.1 s t i j p.2.2.2).1 hab
        exact (adj_stretch_leaf u v _ _ _ s t i j true).2 ⟨rfl,h.2⟩
  | inr c=>
    cases b with
    | inl j=>
      apply (saturatedGraph u v s t).symm
      have hh:=(chosenGraph u v s t p).symm hab
      cases c with
      | inl e=>
        rcases (adj_stretch_half u v huv p.1 p.2.1 p.2.2.1 s t j p.2.2.2 e).1 hh with h|h
        · exact (adj_stretch_half u v huv _ _ _ s t j true e).2 (Or.inl ⟨rfl,h.2⟩)
        · exact (adj_stretch_half u v huv _ _ _ s t j true e).2 (Or.inr ⟨rfl,h.2⟩)
      | inr i=>
        have h:=(adj_stretch_leaf u v p.1 p.2.1 p.2.2.1 s t j i p.2.2.2).1 hh
        exact (adj_stretch_leaf u v _ _ _ s t j i true).2 ⟨rfl,h.2⟩
    | inr d=>exact False.elim ((adj_stretch_columns u v p.1 p.2.1 p.2.2.1 s t p.2.2.2 c d) hab)

noncomputable def dataOfGraph (u v:E→ι) (s t:ι) (H:SimpleGraph (ι⊕(E⊕ι))):Data ι E:=by
  classical
  exact (fun e=>decide (H.Adj (Sum.inl (u e)) (Sum.inr (Sum.inl e))),
    fun e=>decide (H.Adj (Sum.inl (v e)) (Sum.inr (Sum.inl e))),
    fun i=>decide (H.Adj (Sum.inl i) (Sum.inr (Sum.inr i))),
    decide (H.Adj (Sum.inl s) (Sum.inl t)))

theorem data_chosen (u v:E→ι) (huv:∀e,u e≠v e) (s t:ι) (hst:s≠t) (p:Data ι E):
    dataOfGraph u v s t (chosenGraph u v s t p)=p:=by
  apply Prod.ext
  · funext e
    apply Bool.eq_iff_iff.mpr
    simp only [dataOfGraph,chosenGraph,decide_eq_true_eq]
    rw [adj_stretch_half u v huv]
    simp [huv e]
  · apply Prod.ext
    · funext e
      apply Bool.eq_iff_iff.mpr
      simp only [dataOfGraph,chosenGraph,decide_eq_true_eq]
      rw [adj_stretch_half u v huv]
      simp [(huv e).symm]
    · apply Prod.ext
      · funext i
        apply Bool.eq_iff_iff.mpr
        simp [dataOfGraph,chosenGraph,adj_stretch_leaf]
      · apply Bool.eq_iff_iff.mpr
        simp [dataOfGraph,chosenGraph,adj_stretch_row,hst,hst.symm]

theorem chosen_data (u v:E→ι) (huv:∀e,u e≠v e) (s t:ι) (hst:s≠t)
    (H:SimpleGraph (ι⊕(E⊕ι))) (hH:H≤saturatedGraph u v s t):
    chosenGraph u v s t (dataOfGraph u v s t H)=H:=by
  classical
  ext a b
  have row (i j:ι):(chosenGraph u v s t (dataOfGraph u v s t H)).Adj (Sum.inl i) (Sum.inl j)↔H.Adj (Sum.inl i) (Sum.inl j):=by
    rw [chosenGraph,adj_stretch_row u v _ _ _ s t i j _ hst]
    change (decide (H.Adj (Sum.inl s) (Sum.inl t))=true ∧ _ )↔_
    simp only [decide_eq_true_eq]
    constructor
    · rintro ⟨hh,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩
      · exact hh
      · exact H.symm hh
    · intro hh
      have he:=(adj_stretch_row u v _ _ _ s t i j true hst).1 (hH hh)
      rcases he.2 with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
      · exact ⟨hh,Or.inl ⟨rfl,rfl⟩⟩
      · exact ⟨H.symm hh,Or.inr ⟨rfl,rfl⟩⟩
  have cross(i:ι)(c:E⊕ι):(chosenGraph u v s t (dataOfGraph u v s t H)).Adj (Sum.inl i) (Sum.inr c)↔H.Adj (Sum.inl i) (Sum.inr c):=by
    cases c with
    | inl e=>
      rw [chosenGraph,adj_stretch_half _ _ huv]
      change ((decide (H.Adj (Sum.inl (u e)) (Sum.inr (Sum.inl e)))=true ∧ i=u e)∨
        (decide (H.Adj (Sum.inl (v e)) (Sum.inr (Sum.inl e)))=true ∧ i=v e))↔_
      simp only [decide_eq_true_eq]
      constructor
      · rintro (⟨hh,rfl⟩|⟨hh,rfl⟩) <;> exact hh
      · intro hh
        rcases (adj_stretch_half u v huv _ _ _ s t i true e).1 (hH hh) with ⟨_,rfl⟩|⟨_,rfl⟩
        · exact Or.inl ⟨hh,rfl⟩
        · exact Or.inr ⟨hh,rfl⟩
    | inr j=>
      rw [chosenGraph,adj_stretch_leaf]
      change (decide (H.Adj (Sum.inl j) (Sum.inr (Sum.inr j)))=true ∧ i=j)↔_
      simp only [decide_eq_true_eq]
      constructor
      · rintro ⟨hh,rfl⟩; exact hh
      · intro hh
        obtain ⟨_,rfl⟩:=(adj_stretch_leaf u v _ _ _ s t i j true).1 (hH hh)
        exact ⟨hh,rfl⟩
  cases a with
  | inl i=>cases b with
    | inl j=>exact row i j
    | inr c=>exact cross i c
  | inr c=>cases b with
    | inl j=>rw [(chosenGraph u v s t (dataOfGraph u v s t H)).adj_comm,H.adj_comm]; exact cross j c
    | inr d=>
      constructor
      · intro hh
        exact False.elim ((adj_stretch_columns u v _ _ _ s t _ c d) hh)
      · intro hh
        exact False.elim ((adj_stretch_columns u v _ _ _ s t true c d) (hH hh))

noncomputable def spanningSelectionEquiv (u v:E→ι) (huv:∀e,u e≠v e) (s t:ι) (hst:s≠t):
    Data ι E≃{H:SimpleGraph (ι⊕(E⊕ι)) // H≤saturatedGraph u v s t} where
  toFun p:=⟨chosenGraph u v s t p,chosenGraph_le u v huv s t hst p⟩
  invFun H:=dataOfGraph u v s t H.val
  left_inv p:=data_chosen u v huv s t hst p
  right_inv H:=Subtype.ext (chosen_data u v huv s t hst H.val H.property)

end GeRank
#print axioms GeRank.adj_stretch_half
#print axioms GeRank.adj_stretch_leaf
#print axioms GeRank.adj_stretch_row
#print axioms GeRank.adj_stretch_columns
#print axioms GeRank.chosenGraph_le
#print axioms GeRank.data_chosen
#print axioms GeRank.chosen_data
