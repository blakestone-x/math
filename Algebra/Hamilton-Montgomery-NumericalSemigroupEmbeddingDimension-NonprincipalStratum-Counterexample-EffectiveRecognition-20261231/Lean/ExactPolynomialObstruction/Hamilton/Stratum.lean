import Hamilton.Span
import Mathlib.LinearAlgebra.Dimension.Finrank
namespace Hamilton
variable {K : Type*} [Field K] [CharZero K]

def independentCoordinates : (K×K×K) ≃ₗ[K] (K×K×K) where
  toFun x := (L1 x.1 x.2.2,L2 x.2.1 x.2.2,x.2.2)
  invFun y := ((y.1+2*y.2.2)/11,(y.2.1+2*y.2.2)/9,y.2.2)
  left_inv x := by rcases x with ⟨a,b,z⟩; simp [L1,L2]
  right_inv x := by rcases x with ⟨a,b,z⟩; simp [L1,L2]; constructor <;> ring
  map_add' x y := by
    rcases x with ⟨a,b,z⟩
    rcases y with ⟨a',b',z'⟩
    simp [L1,L2]
    constructor <;> ring
  map_smul' k x := by
    rcases x with ⟨a,b,z⟩
    simp [L1,L2]
    constructor <;> ring

theorem linear_forms_independent_in_coordinates :
    Function.Surjective (fun x : K×K×K => (L1 x.1 x.2.2,L2 x.2.1 x.2.2)) := by
  rintro ⟨u,v⟩
  refine ⟨(u/11,v/9,0),?_⟩
  simp [L1,L2]
  constructor <;> ring

def Free249 (K : Type*) := (Fin 246→K)×K×K×K

def Stratum3 (K : Type*) [Field K] := {x : Free249 K // L1 x.2.1 x.2.2.2≠0 ∨ L2 x.2.2.1 x.2.2.2≠0}

def Forbidden (K : Type*) [Field K] := {x : Free249 K // L1 x.2.1 x.2.2.2=0 ∧ L2 x.2.2.1 x.2.2.2=0}

def stratum_product : Stratum3 K ≃ ((Fin 246→K)×K)×{y : K×K // y≠0} where
  toFun x := ((x.1.1,x.1.2.2.2),⟨(L1 x.1.2.1 x.1.2.2.2,L2 x.1.2.2.1 x.1.2.2.2),by
    intro h
    have H : L1 x.1.2.1 x.1.2.2.2=0 ∧ L2 x.1.2.2.1 x.1.2.2.2=0 := by simpa using h
    exact x.2.elim (fun h => h H.1) (fun h => h H.2)⟩)
  invFun y := ⟨(y.1.1,(y.2.1.1+2*y.1.2)/11,(y.2.1.2+2*y.1.2)/9,y.1.2),by
    rcases y with ⟨⟨f,z⟩,⟨⟨u,v⟩,h⟩⟩
    change L1 ((u+2*z)/11) z≠0 ∨ L2 ((v+2*z)/9) z≠0
    have h1 : L1 ((u+2*z)/11) z=u := by unfold L1; ring
    have h2 : L2 ((v+2*z)/9) z=v := by unfold L2; ring
    rw [h1,h2]
    by_contra H
    push Not at H
    exact h (by simp [H.1,H.2])⟩
  left_inv x := by
    apply Subtype.ext
    rcases x with ⟨⟨f,a,b,z⟩,h⟩
    simp [L1,L2]
  right_inv y := by
    rcases y with ⟨⟨f,z⟩,⟨⟨u,v⟩,h⟩⟩
    simp [L1,L2]
    constructor <;> ring

def forbidden_product : Forbidden K ≃ (Fin 246→K)×K where
  toFun x := (x.1.1,x.1.2.2.2)
  invFun y := ⟨(y.1,2*y.2/11,2*y.2/9,y.2), by
    change L1 (2*y.2/11) y.2=0 ∧ L2 (2*y.2/9) y.2=0
    constructor <;> simp only [L1,L2] <;> ring⟩
  left_inv x := by
    apply Subtype.ext
    rcases x with ⟨⟨f,a,b,z⟩,h⟩
    obtain ⟨h1,h2⟩:=h
    change L1 a z=0 at h1
    change L2 b z=0 at h2
    unfold L1 at h1
    unfold L2 at h2
    have ha : 2*z/11=a := by linear_combination -h1/11
    have hb : 2*z/9=b := by linear_combination -h2/9
    change (f,2*z/11,2*z/9,z)=(f,a,b,z)
    rw [ha,hb]
  right_inv y := rfl

end Hamilton

#print axioms Hamilton.linear_forms_independent_in_coordinates
#print axioms Hamilton.independentCoordinates
#print axioms Hamilton.stratum_product
#print axioms Hamilton.forbidden_product
