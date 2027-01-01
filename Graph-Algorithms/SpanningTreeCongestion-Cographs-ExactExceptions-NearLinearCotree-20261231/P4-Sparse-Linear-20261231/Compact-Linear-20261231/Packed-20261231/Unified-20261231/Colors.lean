import Std
/- Tail functions are counts at levels at least t. This file verifies the
pointwise compression and update identities of Sections 3 and 4.
The graph model, histogram implementation and RAM costs are separate. -/
namespace Compact
abbrev Tail := Int → Int

def Fits (X R : Tail) := ∀ t, X t ≤ R t

def Part (X D : Tail) :=
  (∀ t, X t ≤ D t) ∧ ∀ a b, a ≤ b → D b - X b ≤ D a - X a

def Red (D R U : Tail) :=
  ∀ t, (∀ z, t ≤ z → D z - R z ≤ U t) ∧ ∃ z, t ≤ z ∧ U t = D z - R z

def White (D U : Tail) : Tail := fun t => D t - U t

variable {D R U X A B C Q : Tail}

theorem normalize (red : Red D R U) (part : Part X D) :
    Fits X R ↔ Fits X (White D U) := by
  constructor
  · intro h t
    obtain ⟨z,tz,eq⟩ := (red t).2
    have := h z
    have := part.2 t z tz
    unfold White
    omega
  · intro h t
    have a := (red t).1 t (by omega)
    have b := h t
    unfold White at b
    omega

theorem bucket (red : Red D R U) (d : ∀ a b, a ≤ b → D b ≤ D a)
    (r : ∀ a b, a ≤ b → R b ≤ R a) (a b : Int) (ab : a ≤ b) :
    0 ≤ U a - U b ∧ U a - U b ≤ D a - D b := by
  obtain ⟨i,ai,ei⟩ := (red a).2
  obtain ⟨j,bj,ej⟩ := (red b).2
  have := (red a).1 j (by omega)
  have := d a b ab
  by_cases e : i ≤ b
  · have := d a i ai
    have := r i b e
    have := (red b).1 b (by omega)
    omega
  · have := (red b).1 i (by omega)
    omega

theorem join_identity (h : ∀ t, D t = A t + B t) :
    Red A (fun t => White D U t + C t) Q ↔ Red U (fun t => B t + C t) Q := by
  have e : ∀ t, A t - (White D U t + C t) = U t - (B t + C t) := by
    intro t
    have := h t
    unfold White
    omega
  unfold Red
  simp only [e]

theorem union_test (h : ∀ t, D t = A t + B t) :
    Fits B (White D U) ↔ Fits U A := by
  unfold Fits White
  constructor <;> intro f t <;> have := h t <;> have := f t <;> omega

def Remainder (W B Q : Tail) :=
  ∀ t, (∀ z, z ≤ t → Q t ≤ W z - B z) ∧ ∃ z, z ≤ t ∧ Q t = W z - B z

theorem union_identity (h : ∀ t, D t = A t + B t) :
    Remainder (White D U) B Q ↔ Remainder A U Q := by
  have e : ∀ t, White D U t - B t = A t - U t := by
    intro t
    have := h t
    unfold White
    omega
  unfold Remainder
  simp only [e]
end Compact
#print axioms Compact.normalize
#print axioms Compact.bucket
#print axioms Compact.join_identity
#print axioms Compact.union_test
#print axioms Compact.union_identity
