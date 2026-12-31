import Mathlib.GroupTheory.Index
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
namespace Zeiner
abbrev Z4 := Fin 4→ℤ
abbrev Sign := Fin 4→Bool

def L : AddSubgroup Z4 where
  carrier := {x | (x 0:ZMod 3)=x 1 ∧ (x 0:ZMod 3)=x 2 ∧
    (x 0:ZMod 5)=x 1 ∧ (x 0:ZMod 5)=x 3}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    obtain ⟨hx1,hx2,hx3,hx4⟩:=hx
    obtain ⟨hy1,hy2,hy3,hy4⟩:=hy
    change (((x+y) 0:ℤ):ZMod 3)=((x+y) 1:ℤ) ∧ (((x+y) 0:ℤ):ZMod 3)=((x+y) 2:ℤ) ∧
      (((x+y) 0:ℤ):ZMod 5)=((x+y) 1:ℤ) ∧ (((x+y) 0:ℤ):ZMod 5)=((x+y) 3:ℤ)
    simp only [Pi.add_apply,Int.cast_add]
    exact ⟨congrArg₂ (·+·) hx1 hy1,congrArg₂ (·+·) hx2 hy2,
      congrArg₂ (·+·) hx3 hy3,congrArg₂ (·+·) hx4 hy4⟩
  neg_mem' := by
    intro x hx
    obtain ⟨h1,h2,h3,h4⟩:=hx
    change (((-x) 0:ℤ):ZMod 3)=((-x) 1:ℤ) ∧ (((-x) 0:ℤ):ZMod 3)=((-x) 2:ℤ) ∧
      (((-x) 0:ℤ):ZMod 5)=((-x) 1:ℤ) ∧ (((-x) 0:ℤ):ZMod 5)=((-x) 3:ℤ)
    simp only [Pi.neg_apply,Int.cast_neg]
    exact ⟨congrArg Neg.neg h1,congrArg Neg.neg h2,congrArg Neg.neg h3,congrArg Neg.neg h4⟩

theorem mem_L (x : Z4) : x∈L ↔ (x 0:ZMod 3)=x 1 ∧ (x 0:ZMod 3)=x 2 ∧
    (x 0:ZMod 5)=x 1 ∧ (x 0:ZMod 5)=x 3 := Iff.rfl

def signed (e : Sign) : Z4→+Z4 where
  toFun x i := if e i then -x i else x i
  map_zero' := by funext i; cases e i <;> simp
  map_add' x y := by funext i; cases h : e i <;> simp [h,add_comm]

theorem signed_involutive (e : Sign) (x : Z4) : signed e (signed e x)=x := by
  funext i
  change (if e i then -(if e i then -x i else x i) else (if e i then -x i else x i))=x i
  cases e i <;> simp

def CSL (e : Sign) : AddSubgroup Z4 := L ⊓ L.comap (signed e)

theorem CSL_actual_intersection (e : Sign) :
    CSL e=L ⊓ L.map (signed e) := by
  ext x
  change (x∈L ∧ signed e x∈L) ↔ x∈L ∧ ∃ y∈L,signed e y=x
  constructor
  · rintro ⟨h1,h2⟩
    exact ⟨h1,signed e x,h2,signed_involutive e x⟩
  · rintro ⟨h1,y,hy,rfl⟩
    exact ⟨h1,by rwa [signed_involutive]⟩

def active3 (e : Sign) : Bool := (e 0 != e 1)||(e 0 != e 2)
def active5 (e : Sign) : Bool := (e 0 != e 1)||(e 0 != e 3)

def sgn {K : Type*} [Neg K] [One K] (e : Bool) : K := if e then -1 else 1

theorem cast_signed (p : ℕ) (e : Sign) (x : Z4) (i : Fin 4) :
    ((signed e x i:ℤ):ZMod p)=sgn (e i)*(x i:ZMod p) := by
  change ((if e i then -x i else x i : ℤ):ZMod p)=_
  cases e i <;> simp [sgn]

theorem local3 (a b c : Bool) (x : ZMod 3) :
    (sgn a*x=sgn b*x ∧ sgn a*x=sgn c*x) ↔
    ((a != b)||(a != c))=false ∨ x=0 := by decide +revert

theorem local5 (a b c : Bool) (x : ZMod 5) :
    (sgn a*x=sgn b*x ∧ sgn a*x=sgn c*x) ↔
    ((a != b)||(a != c))=false ∨ x=0 := by decide +revert

theorem CSL_membership (e : Sign) (x : Z4) :
    x∈CSL e ↔ x∈L ∧ (active3 e=false ∨ (x 0:ZMod 3)=0) ∧
      (active5 e=false ∨ (x 0:ZMod 5)=0) := by
  change (x∈L ∧ signed e x∈L) ↔ _
  constructor
  · rintro ⟨hx,hs⟩
    refine ⟨hx,?_⟩
    obtain ⟨h1,h2,h3,h4⟩ := (mem_L x).mp hx
    obtain ⟨s1,s2,s3,s4⟩ := (mem_L (signed e x)).mp hs
    rw [cast_signed,cast_signed,← h1] at s1
    rw [cast_signed,cast_signed,← h2] at s2
    rw [cast_signed,cast_signed,← h3] at s3
    rw [cast_signed,cast_signed,← h4] at s4
    exact ⟨(local3 _ _ _ _).mp ⟨s1,s2⟩,(local5 _ _ _ _).mp ⟨s3,s4⟩⟩
  · rintro ⟨hx,h3a,h5a⟩
    refine ⟨hx,(mem_L _).mpr ?_⟩
    obtain ⟨h1,h2,h3,h4⟩ := (mem_L x).mp hx
    obtain ⟨s1,s2⟩ := (local3 (e 0) (e 1) (e 2) (x 0:ZMod 3)).mpr h3a
    obtain ⟨s3,s4⟩ := (local5 (e 0) (e 1) (e 3) (x 0:ZMod 5)).mpr h5a
    simp only [cast_signed]
    exact ⟨by rwa [← h1],by rwa [← h2],by rwa [← h3],by rwa [← h4]⟩

end Zeiner

#print axioms Zeiner.mem_L
#print axioms Zeiner.signed_involutive
#print axioms Zeiner.CSL_actual_intersection
#print axioms Zeiner.cast_signed
#print axioms Zeiner.local3
#print axioms Zeiner.local5
#print axioms Zeiner.CSL_membership
