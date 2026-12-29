import Mathlib.Data.Real.Basic
import Mathlib.Tactic
namespace Werman2
open Finset

/- Canonical sign partitions of four labels: the final label is negative;
   the nonempty positive side has a mask in {1,...,7}. -/
abbrev Img := Fin 5
abbrev Label := Fin 4
abbrev Part := Fin 7

def signPos (p : Part) (i : Label) : Bool := (p.val+1).testBit i.val
def sigma : Part := 2
def tau : Part := 1

def coord (i : Img) (j : Label) : ℤ :=
  match i.val,j.val with
  | 0,1 => 4 | 0,2 => 3 | 0,3 => 7
  | 1,1 => -4 | 1,2 => -7 | 1,3 => -3
  | 2,1 => -4 | 2,2 => -3 | 2,3 => -7
  | 3,1 => 4 | 3,2 => 7 | 3,3 => 3
  | 4,1 => 7 | 4,2 => 3 | 4,3 => 4
  | _,_ => 0

def ord (i : Img) (j : Label) : Label :=
  match i.val,j.val with
  | 0,0 => 0 | 0,1 => 2 | 0,2 => 1 | 0,3 => 3
  | 1,0 => 2 | 1,1 => 1 | 1,2 => 3 | 1,3 => 0
  | 2,0 => 3 | 2,1 => 1 | 2,2 => 2 | 2,3 => 0
  | 3,0 => 0 | 3,1 => 3 | 3,2 => 1 | 3,3 => 2
  | 4,0 => 0 | 4,1 => 2 | 4,2 => 3 | 4,3 => 1
  | _,_ => 0

def endOrder (i : Img) (j : Label) : Label :=
  if i=1 ∨ i=2 then ord i (3-j) else ord i j

def changes (i : Img) (p : Part) : ℕ :=
  (if signPos p (ord i 0) != signPos p (ord i 1) then 1 else 0) +
  (if signPos p (ord i 1) != signPos p (ord i 2) then 1 else 0) +
  (if signPos p (ord i 2) != signPos p (ord i 3) then 1 else 0)

def radon (i : Img) (p : Part) : Prop := 2≤changes i p
instance (i : Img) (p : Part) : Decidable (radon i p) := inferInstanceAs (Decidable (2≤changes i p))

def oneHanded (i : Img) (p : Part) : Bool :=
  signPos p (ord i 0) != signPos p (ord i 3)

def pref (i : Img) : Bool := decide (coord i 2 < coord i 3)

def common (S : Finset Img) (p : Part) : Prop := ∀ i∈S,radon i p
instance (S : Finset Img) (p : Part) : Decidable (common S p) :=
  inferInstanceAs (Decidable (∀ i∈S, radon i p))

theorem generic_sort : ∀ i : Img,
    (∀ a b : Label, a<b → coord i (ord i a)<coord i (ord i b)) ∧
    (∀ a b : Label, ord i a=ord i b → a=b) ∧
    (∀ a b : Label, coord i a=coord i b → a=b) := by decide

theorem endOrder_correct : ∀ i : Img, i≠4 →
    endOrder i 0=0 ∧ signPos sigma (endOrder i 0)=true ∧
    signPos sigma (endOrder i 1)=false ∧ signPos sigma (endOrder i 2)=true ∧
    signPos sigma (endOrder i 3)=false := by decide

theorem all_common_sigma : common univ sigma := by decide

theorem all_common_unique : ∀ p : Part, common univ p ↔ p=sigma := by decide

theorem four_common_tau : common (univ.erase (4:Img)) tau := by decide

theorem four_common_exact : ∀ p : Part,
    common (univ.erase (4:Img)) p ↔ p=sigma ∨ p=tau := by decide

theorem sigma_handed : ∀ i : Img, oneHanded i sigma=true ↔ i≠4 := by decide

theorem tau_two_handed : ∀ i : Img, i≠4 → oneHanded i tau=false := by decide

theorem preferred_pair : ∀ i : Img, i≠4 →
    (pref i=true ↔ i=0 ∨ i=1) := by decide

theorem mirrors : ∀ j : Label, coord 2 j = -coord 0 j ∧ coord 3 j = -coord 1 j := by decide

/- Actual coordinate cross-ratio, by the source formula. Integer numerator
   and denominator evaluated kernel-exactly before real division. -/
def crossNum (i : Img) : ℤ :=
  (coord i (endOrder i 3)-coord i (endOrder i 2))*
  (coord i (endOrder i 1)-coord i (endOrder i 0))
def crossDen (i : Img) : ℤ :=
  (coord i (endOrder i 2)-coord i (endOrder i 0))*
  (coord i (endOrder i 3)-coord i (endOrder i 1))
noncomputable def ratio (i : Img) : ℝ := (crossNum i:ℝ)/(crossDen i:ℝ)

theorem exact_cross_products : ∀ i : Img, i≠4 → crossNum i=9 ∧ crossDen i=16 := by decide

theorem exact_ratios (i : Img) (hi : i≠4) : ratio i=9/16 := by
  obtain ⟨hn,hd⟩ := exact_cross_products i hi
  simp [ratio,hn,hd]

end Werman2

#print axioms Werman2.generic_sort
#print axioms Werman2.endOrder_correct
#print axioms Werman2.all_common_sigma
#print axioms Werman2.all_common_unique
#print axioms Werman2.four_common_tau
#print axioms Werman2.four_common_exact
#print axioms Werman2.sigma_handed
#print axioms Werman2.tau_two_handed
#print axioms Werman2.preferred_pair
#print axioms Werman2.mirrors
#print axioms Werman2.exact_cross_products
#print axioms Werman2.exact_ratios
