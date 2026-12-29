import Rigidity
namespace PrismNT
open Relation

variable {V : Type*} {G : SimpleGraph V} {R : V × Bool → V × Bool → Prop}

def Tail (R : V × Bool → V × Bool → Prop) (x : V) (i : Bool) :=
  R (x,i) (x,!i)

theorem vertical_edge (x : V) (i : Bool) : (prism G).Adj (x,i) (x,!i) := by
  apply Or.inl
  cases i <;> simp

theorem horizontal_edge {x y : V} (h : G.Adj x y) (i : Bool) :
    (prism G).Adj (x,i) (y,i) := Or.inr ⟨rfl,h⟩

theorem tail_either (ho : Orientation (prism G) R) (x : V) (i : Bool) :
    Tail R x i ∨ Tail R x (!i) := by
  have h := (ho.1 _ _).mp (vertical_edge (G:=G) x i)
  simpa [Tail] using h

theorem tail_exclusive (ho : Orientation (prism G) R) (x : V) (i : Bool) :
    Tail R x i → ¬ Tail R x (!i) := by
  intro h
  simpa [Tail] using ho.2 _ _ h

theorem arc_cases (ho : Orientation (prism G) R) {x y : V} {i j : Bool}
    (h : R (x,i) (y,j)) : (x=y ∧ i≠j) ∨ (i=j ∧ G.Adj x y) :=
  (ho.1 _ _).mpr (Or.inl h)

theorem square_at (ho : Orientation (prism G) R) (hg : Good R)
    {u v : V} (he : G.Adj u v) (i : Bool) :
    (R (u,i) (v,i) ∧ Tail R v i ∧ R (u,!i) (v,!i) ∧ Tail R u i) ∨
    (R (u,i) (v,i) ∧ ¬ Tail R v i ∧ R (v,!i) (u,!i) ∧ Tail R u i) ∨
    (R (u,i) (v,i) ∧ ¬ Tail R v i ∧ R (u,!i) (v,!i) ∧ ¬ Tail R u i) ∨
    (R (v,i) (u,i) ∧ Tail R v i ∧ R (v,!i) (u,!i) ∧ Tail R u i) ∨
    (R (v,i) (u,i) ∧ Tail R v i ∧ R (u,!i) (v,!i) ∧ ¬ Tail R u i) ∨
    (R (v,i) (u,i) ∧ ¬ Tail R v i ∧ R (v,!i) (u,!i) ∧ ¬ Tail R u i) := by
  have hab := (ho.1 _ _).mp (horizontal_edge he i)
  have hbc := (ho.1 _ _).mp (vertical_edge (G:=G) v i)
  have hcd := (ho.1 _ _).mp (horizontal_edge (G.symm he) (!i))
  have hda := (ho.1 _ _).mp (vertical_edge (G:=G) u (!i))
  simp only [Bool.not_not] at hda
  have h := square_balance hg hab hbc hcd hda
  have h3 := ho.2 (v,!i) (v,i)
  have h4 := ho.2 (u,!i) (u,i)
  simp only [Tail] at *
  rcases h with h|h|h|h|h|h
  · exact Or.inl h
  · exact Or.inr (Or.inl ⟨h.1,h3 h.2.1,h.2.2.1,h.2.2.2⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨h.1,h3 h.2.1,h.2.2.1,h4 h.2.2.2⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  · right; right; right; right; left; exact ⟨h.1,h.2.1,h.2.2.1,h4 h.2.2.2⟩
  · right; right; right; right; right; exact ⟨h.1,h3 h.2.1,h.2.2.1,h4 h.2.2.2⟩

theorem tail_incoming_same (ho : Orientation (prism G) R) (hg : Good R)
    {u v : V} {i : Bool} (ht : Tail R v i) (h : R (u,i) (v,i)) : Tail R u i := by
  rcases arc_cases ho h with h1|h1
  · exact (h1.2 rfl).elim
  · have hsq := square_at ho hg h1.2 i
    have hnot := ho.2 _ _ h
    rcases hsq with z|z|z|z|z|z
    · exact z.2.2.2
    · exact z.2.2.2
    · exact (z.2.1 ht).elim
    · exact (hnot z.1).elim
    · exact (hnot z.1).elim
    · exact (hnot z.1).elim

theorem horizontal_agree (ho : Orientation (prism G) R) (hg : Good R)
    {u v : V} {i : Bool} (hu : Tail R u i) (hv : Tail R v i) :
    R (u,i) (v,i) ↔ R (u,!i) (v,!i) := by
  by_cases he : G.Adj u v
  · have hsq := square_at ho hg he i
    rcases hsq with z|z|z|z|z|z
    · exact ⟨fun _ => z.2.2.1,fun _ => z.1⟩
    · exact (z.2.1 hv).elim
    · exact (z.2.1 hv).elim
    · exact ⟨fun h => (ho.2 _ _ h z.1).elim,fun h => (ho.2 _ _ h z.2.2.1).elim⟩
    · exact (z.2.2.2 hu).elim
    · exact (z.2.1 hv).elim
  · constructor <;> intro h
    · rcases arc_cases ho h with hh|hh
      · exact (hh.2 rfl).elim
      · exact (he hh.2).elim
    · rcases arc_cases ho h with hh|hh
      · exact (hh.2 rfl).elim
      · exact (he hh.2).elim

theorem incoming_tail (ho : Orientation (prism G) R) (hg : Good R)
    {u : V} {i : Bool} (ht : Tail R u i) {z : V × Bool} (h : R z (u,i)) :
    z.2 = i ∧ Tail R z.1 i := by
  rcases z with ⟨v,j⟩
  rcases arc_cases ho h with ha|ha
  · obtain ⟨rfl,hne⟩ := ha
    have hj : j = !i := by cases j <;> cases i <;> simp_all
    subst j
    exact (ho.2 _ _ ht h).elim
  · obtain ⟨rfl,_⟩ := ha
    exact ⟨rfl,tail_incoming_same ho hg ht h⟩

end PrismNT

#print axioms PrismNT.vertical_edge
#print axioms PrismNT.horizontal_edge
#print axioms PrismNT.tail_either
#print axioms PrismNT.tail_exclusive
#print axioms PrismNT.arc_cases
#print axioms PrismNT.square_at
#print axioms PrismNT.tail_incoming_same
#print axioms PrismNT.horizontal_agree
#print axioms PrismNT.incoming_tail
