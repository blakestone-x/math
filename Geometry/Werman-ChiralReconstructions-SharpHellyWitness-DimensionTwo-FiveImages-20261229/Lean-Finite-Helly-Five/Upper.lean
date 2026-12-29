import Witness
namespace Werman2
open Finset

def typeOrd (t : Type2) (j : Label) : Label :=
  match j.val with
  | 0 => if t.1 then 1 else 0
  | 1 => if t.2 then 3 else 2
  | 2 => if t.1 then 0 else 1
  | _ => if t.2 then 2 else 3

def typeChanges (t : Type2) (p : Part) : ℕ :=
  (if signPos p (typeOrd t 0) != signPos p (typeOrd t 1) then 1 else 0) +
  (if signPos p (typeOrd t 1) != signPos p (typeOrd t 2) then 1 else 0) +
  (if signPos p (typeOrd t 2) != signPos p (typeOrd t 3) then 1 else 0)

def typeParts (t : Type2) : Finset Part := univ.filter (fun p => 2≤typeChanges t p)

theorem distinct_type_partitions : ∀ t u : Type2,t≠u →
    ∃p : Part,p≠sigma ∧ ∀q : Part,
      (q∈typeParts t ∧ q∈typeParts u) ↔ q=sigma ∨ q=p := by decide

theorem same_type_compatible (t : Type2) (r s : ℝ)
    (hr : 0<r) (hr1 : r<1) (hs : 0<s) (hs1 : s<1) :
    ∃x y,inside x y ∧ typedExceptional t r x y ∧ typedExceptional t s x y := by
  rcases le_total r s with h|h
  · obtain ⟨x,y,hxy,he⟩ := typed_nonempty t s hs hs1
    exact ⟨x,y,hxy,typed_nested t r s x y h hxy he,he⟩
  · obtain ⟨x,y,hxy,he⟩ := typed_nonempty t r hr hr1
    exact ⟨x,y,hxy,he,typed_nested t s r x y h hxy he⟩

theorem bad_pair {ι : Type*} [DecidableEq ι] (S : Finset ι)
    (t : ι→Type2) (r : ι→ℝ) (hr : ∀i∈S,0<r i ∧ r i<1)
    (hf : ¬∃x y,inside x y ∧ ∀i∈S,typedExceptional (t i) (r i) x y) :
    ∃a∈S,∃b∈S,t a≠t b ∧ ¬∃x y,inside x y ∧
      typedExceptional (t a) (r a) x y ∧ typedExceptional (t b) (r b) x y := by
  classical
  by_contra h
  apply hf
  apply finite_helly_two S t r (fun i hi => (hr i hi).1)
  intro i hi j hj
  by_cases he : t i=t j
  · rw [←he]
    exact same_type_compatible (t i) (r i) (r j) (hr i hi).1 (hr i hi).2 (hr j hj).1 (hr j hj).2
  · by_contra hbad
    exact h ⟨i,hi,j,hj,he,hbad⟩

def handedClass {ι : Type*} [DecidableEq ι] (S : Finset ι) (tag : ι→Option Bool) (h : Bool) : Finset ι :=
    S.filter (fun i => tag i=some h)

def commonParts {ι : Type*} (S : Finset ι) (P : ι→Finset Part) (p : Part) : Prop :=
    ∀i∈S,p∈P i

/- The actual combinatorial upper-five step under the source exceptional
   geometry. Every one-handed image has its literal alternating-order
   partition set. For each handedness class the intersection is empty;
   the full family has unique common partition sigma. -/
theorem finite_upper_five {ι : Type*} [DecidableEq ι] (S : Finset ι)
    (tag : ι→Option Bool) (t : ι→Type2) (r : ι→ℝ) (P : ι→Finset Part)
    (hr : ∀i∈S,0<r i ∧ r i<1)
    (hP : ∀i∈S,∀h : Bool,tag i=some h → P i=typeParts (t i))
    (hUnique : ∀p : Part,commonParts S P p ↔ p=sigma)
    (hFail : ∀h : Bool,¬∃x y,inside x y ∧
       ∀i∈handedClass S tag h,typedExceptional (t i) (r i) x y) :
    ∃T : Finset ι,T⊆S ∧ T.card≤5 ∧
      (∀p : Part,commonParts T P p ↔ p=sigma) ∧
      (∀h : Bool,¬∃x y,inside x y ∧
       ∀i∈handedClass T tag h,typedExceptional (t i) (r i) x y) := by
  classical
  obtain ⟨a,ha,b,hb,hdAB,hbadAB⟩ := bad_pair (handedClass S tag false) t r
    (fun i hi => hr i (mem_filter.mp hi).1) (hFail false)
  obtain ⟨c,hc,d,hd,_,hbadCD⟩ := bad_pair (handedClass S tag true) t r
    (fun i hi => hr i (mem_filter.mp hi).1) (hFail true)
  let U : Finset ι := {a,b,c,d}
  have haU : a∈U := by simp [U]
  have hbU : b∈U := by simp [U]
  have hcU : c∈U := by simp [U]
  have hdU : d∈U := by simp [U]
  have hUS : U⊆S := by
    intro i hi
    simp only [U,mem_insert,mem_singleton] at hi
    rcases hi with rfl|rfl|rfl|rfl
    · exact (mem_filter.mp ha).1
    · exact (mem_filter.mp hb).1
    · exact (mem_filter.mp hc).1
    · exact (mem_filter.mp hd).1
  have hcard : U.card≤4 := by
    dsimp [U]
    calc
      _ ≤ ({b,c,d}:Finset ι).card+1 := card_insert_le _ _
      _ ≤ ({c,d}:Finset ι).card+2 := by have h := card_insert_le b ({c,d}:Finset ι); omega
      _ ≤ ({d}:Finset ι).card+3 := by have h := card_insert_le c ({d}:Finset ι); omega
      _ = 4 := by simp
  obtain ⟨p,hp,hpair⟩ := distinct_type_partitions (t a) (t b) hdAB
  have hRestrict : ∀q : Part,commonParts U P q → q=sigma ∨ q=p := by
    intro q hq
    apply (hpair q).1
    rw [←hP a (mem_filter.mp ha).1 false (mem_filter.mp ha).2,
        ←hP b (mem_filter.mp hb).1 false (mem_filter.mp hb).2]
    exact ⟨hq a haU,hq b hbU⟩
  have hNo : ¬commonParts S P p := fun h => hp ((hUnique p).1 h)
  obtain ⟨e,he,hPe⟩ : ∃ e∈S,p∉P e := by
    by_contra! h
    exact hNo h
  let T := insert e U
  have hTS : T⊆S := by
    intro i hi
    rcases mem_insert.mp hi with rfl|hi
    · exact he
    · exact hUS hi
  have hUT : U⊆T := subset_insert _ _
  refine ⟨T,hTS,?_,?_,?_⟩
  · have h := card_insert_le e U
    dsimp [T]
    omega
  · intro q
    constructor
    · intro hq
      rcases hRestrict q (fun i hi => hq i (hUT hi)) with h|h
      · exact h
      · subst q
        exact False.elim (hPe (hq e (mem_insert_self e U)))
    · rintro rfl
      exact fun i hi => ((hUnique sigma).2 rfl) i (hTS hi)
  · intro h
    rintro ⟨x,y,hxy,hall⟩
    cases h
    · exact hbadAB ⟨x,y,hxy,
        hall a (mem_filter.mpr ⟨hUT haU,(mem_filter.mp ha).2⟩),
        hall b (mem_filter.mpr ⟨hUT hbU,(mem_filter.mp hb).2⟩)⟩
    · exact hbadCD ⟨x,y,hxy,
        hall c (mem_filter.mpr ⟨hUT hcU,(mem_filter.mp hc).2⟩),
        hall d (mem_filter.mpr ⟨hUT hdU,(mem_filter.mp hd).2⟩)⟩

end Werman2

#print axioms Werman2.distinct_type_partitions
#print axioms Werman2.same_type_compatible
#print axioms Werman2.bad_pair
#print axioms Werman2.finite_upper_five
