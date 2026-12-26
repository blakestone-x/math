import Std

/-! Deterministic separation of the leading measurement rows.
All lengths are integers in an arbitrary common unit.  Adjacent true
starts differ by the car length plus an unknown gap in [0,G).
The unobserved tail displacement of one car is in [0,H].
No upper constraint from the right wall is needed for uniqueness. -/
namespace Fractal

def shiftBit (s : Int) (b : Bool) : Int := if b then s else 0

def fitsRow (w G s H : Int) (left : Int) :
    List Int → List Bool → Prop
  | [], [] => True
  | y::ys, b::bs => ∃ x t : Int,
      left ≤ x ∧ x < left + G ∧ 0 ≤ t ∧ t ≤ H ∧
      y = x + shiftBit s b + t ∧ fitsRow w G s H (x+w) ys bs
  | _, _ => False

theorem readBit {s G H l l' x x' t t' : Int} {b b' : Bool}
    (sep : G + 2*H ≤ s) (close₁ : l ≤ l' + H) (close₂ : l' ≤ l + H)
    (lo : l ≤ x) (hi : x < l+G) (lo' : l' ≤ x') (hi' : x' < l'+G)
    (ht : 0 ≤ t) (Ht : t ≤ H) (ht' : 0 ≤ t') (Ht' : t' ≤ H)
    (eq : x + shiftBit s b + t = x' + shiftBit s b' + t') :
    b = b' ∧ x ≤ x' + H ∧ x' ≤ x + H := by
  cases b <;> cases b' <;> simp [shiftBit] at * <;> omega

theorem row_unique {w G s H : Int} (sep : G + 2*H ≤ s)
    {ys : List Int} {bs cs : List Bool} {l m : Int}
    (c₁ : l ≤ m + H) (c₂ : m ≤ l + H)
    (p : fitsRow w G s H l ys bs) (q : fitsRow w G s H m ys cs) :
    bs = cs := by
  induction ys generalizing bs cs l m with
  | nil => cases bs <;> cases cs <;> simp [fitsRow] at *
  | cons y ys ih =>
    cases bs with
    | nil => simp [fitsRow] at p
    | cons b bs =>
      cases cs with
      | nil => simp [fitsRow] at q
      | cons c cs =>
        obtain ⟨x,t,h₁,h₂,h₃,h₄,h₅,h₆⟩ := p
        obtain ⟨z,u,k₁,k₂,k₃,k₄,k₅,k₆⟩ := q
        obtain ⟨bits,L,R⟩ := readBit sep c₁ c₂ h₁ h₂ k₁ k₂ h₃ h₄ k₃ k₄
          (h₅.symm.trans k₅)
        have tails : bs = cs := ih (by omega) (by omega) h₆ k₆
        rw [tails, bits]

def subtractRow (s : Int) (ys : List Int) (bs : List Bool) : List Int :=
  List.zipWith (fun y b => y - shiftBit s b) ys bs

def fitsRows (w G : Int) :
    List (Int × Int) → List Int → List (List Bool) → Prop
  | [], _, [] => True
  | (s,H)::ss, ys, b::bs =>
      0 ≤ H ∧ G + 2*H ≤ s ∧ fitsRow w G s H 0 ys b ∧
      fitsRows w G ss (subtractRow s ys b) bs
  | _, _, _ => False

theorem rows_unique {w G : Int} {ss : List (Int × Int)} {ys : List Int}
    {bs cs : List (List Bool)}
    (p : fitsRows w G ss ys bs) (q : fitsRows w G ss ys cs) :
    bs = cs := by
  induction ss generalizing ys bs cs with
  | nil => cases bs <;> cases cs <;> simp [fitsRows] at *
  | cons pair ss ih =>
    obtain ⟨s,H⟩ := pair
    cases bs with
    | nil => simp [fitsRows] at p
    | cons b bs =>
      cases cs with
      | nil => simp [fitsRows] at q
      | cons c cs =>
        obtain ⟨h,sep,r,rs⟩ := p
        obtain ⟨_,_,t,ts⟩ := q
        have bits := row_unique sep (by omega) (by omega) r t
        subst c
        rw [ih rs ts]

-- A local ambiguous displacement chain gives two legal strict gap vectors.
-- A gap unit is halved to remove division.  The two free lengths are
-- (G - (b-a))/2 and (G + (b-a))/2 in the original unit.
theorem gap_pair {G a b : Int} (up : b-a < G) (down : a-b < G) :
    0 < G-(b-a) ∧ G-(b-a) < 2*G ∧ 0 < G+(b-a) ∧ G+(b-a) < 2*G ∧
      (G-(b-a)) + 2*b = 2*a + (G+(b-a)) := by
  omega

end Fractal
