import ProjectI
namespace Compact.Inside
open List Engine Jump Machine

def keepDiff (c : Cuts) (t : Code) (b : Nat) (i j : Int) :=
  cost c.t (rest c t b) i - cost c.t (rest c t b) j = cost c.t t i-cost c.t t j

theorem localDiff (c : Cuts) (t : Code) (b : Nat) (i j : Int)
    (lo : i≤c.l ↔ j≤c.l) (hi : i≤c.h ↔ j≤c.h) : keepDiff c t b i j := by
  induction t generalizing b with
  | slot | terminal => rfl
  | fork d l r _ ih =>
    cases l with
    | slot a =>
      unfold keepDiff
      rw [rest];split
      · split
        · next e =>
          have v := ih (b-a.n)
          unfold keepDiff at v
          rw [v]
          have y : i≤a.cost ↔ j≤a.cost := by
            rw [e];cases d
            · exact lo
            · exact hi
          simp only [cost,view,labels,Jump.mass,qplus,constant_qty,y]
          omega
        · rfl
      · rfl
    | fork | terminal => rfl

def capAt (D : Tail) (a : Int) : Tail := fun i => D (max i (a+1))

def roof (c : Cuts) (D : Tail) : Tail :=
  fun i => max (max (D i) (capAt D c.l i)) (max (capAt D c.h i) (capAt D (credit c) i))

theorem roof_upper (c : Cuts) (D : Tail)
    (h : ∀ i j, i≤j → (i≤c.l ↔ j≤c.l) → (i≤c.h ↔ j≤c.h) →
      (i≤credit c ↔ j≤credit c) → D j ≤ D i)
    (t z : Int) (u : t≤z) : D z ≤ roof c D t := by
  have extend (i a : Int) (p : t≤i) (q : i≤z) :
      ∃ j, i≤j ∧ j≤z ∧ (j≤a ↔ z≤a) ∧ (j=i ∨ j=max t (a+1)) := by
    by_cases w : a<z ∧ i≤a
    · exact ⟨max t (a+1),by omega,by omega,by omega,.inr rfl⟩
    · exact ⟨i,by omega,q,by omega,.inl rfl⟩
  obtain ⟨i,ti,iz,li,ei⟩ := extend t c.l (by omega) u
  obtain ⟨j,ij,jz,hj,ej⟩ := extend i c.h ti iz
  obtain ⟨k,jk,kz,ck,ek⟩ := extend j (credit c) (by omega) jz
  have q := h k z kz (by omega) (by omega) ck
  refine Int.le_trans q ?_
  unfold roof capAt
  rcases ek with rfl|e
  · rcases ej with rfl|e
    · rcases ei with rfl|e
      · omega
      · rw [e];omega
    · rw [e];omega
  · rw [e];omega

theorem roof_attain (c : Cuts) (D : Tail) (t : Int) :
    ∃ z, t ≤ z ∧ roof c D t = D z := by
  have k (x y : Int) : max x y = x ∨ max x y=y := by omega
  unfold roof capAt
  rcases k (max (D t) (D (max t (c.l+1)))) (max (D (max t (c.h+1))) (D (max t (credit c+1)))) with e|e
  · rw [e];rcases k (D t) (D (max t (c.l+1))) with v|v
    · exact ⟨_,Int.le_refl _,v⟩
    · exact ⟨_,by omega,v⟩
  · rw [e];rcases k (D (max t (c.h+1))) (D (max t (credit c+1))) with v|v
    all_goals exact ⟨_,by omega,v⟩

def redOut (c : Cuts) (z : Tag) (D U A : Tail) : Tail :=
  roof c (fun i => A i-lift c z (White D U) i)

theorem redOut_ok (c : Cuts) (z : Tag) (t : Code) (b : Nat) (U : Tail)
    (s : Engine.State (cost c.t t) U) :
    Red (cost c.t (rest c t b)) (lift c z (White (cost c.t t) U))
      (redOut c z (cost c.t t) U (cost c.t (rest c t b))) := by
  obtain ⟨R,rfl⟩ := s.1
  let A := cost c.t (rest c t b)
  let D := cost c.t t
  let f := fun i => A i-lift c z (White D (qty R)) i
  intro u
  refine ⟨fun i y => roof_upper c f ?_ _ _ y,roof_attain c f u⟩
  intro i j e l h r
  have w : A i-A j = D i-D j := localDiff c t b i j l h
  have v : A j≤A i := anti _ _ _ e
  have := anti R _ _ e
  simp only [f,lift,White,l,r]
  split <;> omega

end Compact.Inside
#print axioms Compact.Inside.redOut_ok
