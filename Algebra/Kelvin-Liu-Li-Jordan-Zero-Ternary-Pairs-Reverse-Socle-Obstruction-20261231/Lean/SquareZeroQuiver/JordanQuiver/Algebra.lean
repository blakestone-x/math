import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.TransferInstance
import Mathlib.Tactic

set_option linter.unusedSectionVars false
namespace JordanQuiver
noncomputable section
open scoped BigOperators

/-- The square-zero path algebra: vertex scalars and independent arrow coordinates.
The source and target maps are phantom type parameters distinguishing the multiplications. -/
structure Q (K : Type*) {V E : Type*} (src dst : E→V) where
  val : (V→K) × (E→K)

variable {K V E : Type*} [Field K] {src dst : E→V}

def equivQ : Q K src dst ≃ (V→K) × (E→K) :=
  ⟨Q.val,Q.mk,by intro x; cases x; rfl,by intro x; rfl⟩

instance : AddCommGroup (Q K src dst) := equivQ.addCommGroup
instance : Module K (Q K src dst) := equivQ.module K

def d (x : Q K src dst) (v : V) : K := x.val.1 v
def a (x : Q K src dst) (e : E) : K := x.val.2 e

def coordMul (x y : (V→K)×(E→K)) : (V→K)×(E→K) :=
  (fun v => x.1 v*y.1 v,fun e => x.1 (src e)*y.2 e+x.2 e*y.1 (dst e))

instance : Ring (Q K src dst) where
  __ := (inferInstance : AddCommGroup (Q K src dst))
  mul x y := ⟨coordMul (src:=src) (dst:=dst) x.val y.val⟩
  one := ⟨1,0⟩
  mul_assoc := by
    intro x y z; apply equivQ.injective
    change coordMul (src:=src) (dst:=dst) (coordMul (src:=src) (dst:=dst) x.val y.val) z.val =
      coordMul (src:=src) (dst:=dst) x.val (coordMul (src:=src) (dst:=dst) y.val z.val)
    apply Prod.ext <;> funext i <;> simp [coordMul] <;> ring
  one_mul := by
    intro x; apply equivQ.injective
    change coordMul (src:=src) (dst:=dst) (1,0) x.val=x.val
    apply Prod.ext <;> funext i <;> simp [coordMul]
  mul_one := by
    intro x; apply equivQ.injective
    change coordMul (src:=src) (dst:=dst) x.val (1,0)=x.val
    apply Prod.ext <;> funext i <;> simp [coordMul]
  zero_mul := by
    intro x; apply equivQ.injective
    change coordMul (src:=src) (dst:=dst) (0,0) x.val=(0,0)
    apply Prod.ext <;> funext i <;> simp [coordMul]
  mul_zero := by
    intro x; apply equivQ.injective
    change coordMul (src:=src) (dst:=dst) x.val (0,0)=(0,0)
    apply Prod.ext <;> funext i <;> simp [coordMul]
  left_distrib := by
    intro x y z; apply equivQ.injective
    change coordMul (src:=src) (dst:=dst) x.val (y.val+z.val)=
      coordMul (src:=src) (dst:=dst) x.val y.val+coordMul (src:=src) (dst:=dst) x.val z.val
    apply Prod.ext <;> funext i <;> simp [coordMul] <;> ring
  right_distrib := by
    intro x y z; apply equivQ.injective
    change coordMul (src:=src) (dst:=dst) (x.val+y.val) z.val=
      coordMul (src:=src) (dst:=dst) x.val z.val+coordMul (src:=src) (dst:=dst) y.val z.val
    apply Prod.ext <;> funext i <;> simp [coordMul] <;> ring

@[simp] theorem d_add (x y : Q K src dst) (v : V) : d (x+y) v=d x v+d y v := rfl
@[simp] theorem a_add (x y : Q K src dst) (e : E) : a (x+y) e=a x e+a y e := rfl
@[simp] theorem d_sub (x y : Q K src dst) (v : V) : d (x-y) v=d x v-d y v := rfl
@[simp] theorem a_sub (x y : Q K src dst) (e : E) : a (x-y) e=a x e-a y e := rfl
@[simp] theorem d_neg (x : Q K src dst) (v : V) : d (-x) v= -d x v := rfl
@[simp] theorem a_neg (x : Q K src dst) (e : E) : a (-x) e= -a x e := rfl
@[simp] theorem d_zero (v : V) : d (0:Q K src dst) v=0 := rfl
@[simp] theorem a_zero (e : E) : a (0:Q K src dst) e=0 := rfl
@[simp] theorem d_one (v : V) : d (1:Q K src dst) v=1 := rfl
@[simp] theorem a_one (e : E) : a (1:Q K src dst) e=0 := rfl
@[simp] theorem d_smul (r : K) (x : Q K src dst) (v : V) : d (r•x) v=r*d x v := rfl
@[simp] theorem a_smul (r : K) (x : Q K src dst) (e : E) : a (r•x) e=r*a x e := rfl
@[simp] theorem d_mul (x y : Q K src dst) (v : V) : d (x*y) v=d x v*d y v := rfl
@[simp] theorem a_mul (x y : Q K src dst) (e : E) :
    a (x*y) e=d x (src e)*a y e+a x e*d y (dst e) := rfl

@[ext] theorem extQ {x y : Q K src dst} (hd : ∀ v, d x v=d y v)
    (ha : ∀ e, a x e=a y e) : x=y := by
  apply equivQ.injective
  exact Prod.ext (funext hd) (funext ha)

instance : Algebra K (Q K src dst) := Algebra.ofModule'
  (fun r x => by apply extQ <;> intro i <;> simp)
  (fun r x => by apply extQ <;> intro i <;> simp <;> ring)

variable [DecidableEq V] [DecidableEq E]
def idemp (v : V) : Q K src dst := ⟨fun w => if w=v then 1 else 0,0⟩
def arrow (e : E) : Q K src dst := ⟨0,fun f => if f=e then 1 else 0⟩

@[simp] theorem d_idemp (v w : V) : d (idemp v : Q K src dst) w=(if w=v then 1 else 0) := rfl
@[simp] theorem a_idemp (v : V) (e : E) : a (idemp v : Q K src dst) e=0 := rfl
@[simp] theorem d_arrow (e : E) (v : V) : d (arrow e : Q K src dst) v=0 := rfl
@[simp] theorem a_arrow (e f : E) : a (arrow e : Q K src dst) f=(if f=e then 1 else 0) := rfl

theorem idemp_mul (v w : V) : (idemp v : Q K src dst)*idemp w=if v=w then idemp v else 0 := by
  apply extQ
  · intro i; by_cases h : v=w <;> by_cases h1 : i=v <;> by_cases h2 : i=w <;> simp_all
  · intro i; by_cases h : v=w <;> simp [h]

theorem idemp_arrow (v : V) (e : E) :
    (idemp v : Q K src dst)*arrow e=if src e=v then arrow e else 0 := by
  apply extQ
  · intro i; by_cases h : src e=v <;> simp [h]
  · intro f; by_cases h : f=e <;> by_cases hv : src e=v <;> simp_all

theorem arrow_idemp (e : E) (v : V) :
    (arrow e : Q K src dst)*idemp v=if dst e=v then arrow e else 0 := by
  apply extQ
  · intro i; by_cases h : dst e=v <;> simp [h]
  · intro f; by_cases h : f=e <;> by_cases hv : dst e=v <;> simp_all

theorem arrow_mul (e f : E) : (arrow e : Q K src dst)*arrow f=0 := by
  apply extQ <;> intro i <;> simp

variable [Fintype V] [Fintype E]
theorem d_sum {ι : Type*} (s : Finset ι) (f : ι→Q K src dst) (v : V) :
    d (∑ i∈s,f i) v=∑ i∈s,d (f i) v := by
  classical
  induction s using Finset.induction_on <;> simp_all

theorem a_sum {ι : Type*} (s : Finset ι) (f : ι→Q K src dst) (e : E) :
    a (∑ i∈s,f i) e=∑ i∈s,a (f i) e := by
  classical
  induction s using Finset.induction_on <;> simp_all

theorem basis_expansion (x : Q K src dst) :
    x=(∑ v:V,d x v • idemp v)+(∑ e:E,a x e • arrow e) := by
  apply extQ
  · intro i; simp [d_sum,mul_ite]
  · intro i; simp [a_sum,mul_ite]

theorem one_expansion : (1:Q K src dst)=∑ v:V,idemp v := by
  rw [basis_expansion (1:Q K src dst)]
  simp

end
end JordanQuiver

#print axioms JordanQuiver.d_add
#print axioms JordanQuiver.a_add
#print axioms JordanQuiver.d_sub
#print axioms JordanQuiver.a_sub
#print axioms JordanQuiver.d_neg
#print axioms JordanQuiver.a_neg
#print axioms JordanQuiver.d_zero
#print axioms JordanQuiver.a_zero
#print axioms JordanQuiver.d_one
#print axioms JordanQuiver.a_one
#print axioms JordanQuiver.d_smul
#print axioms JordanQuiver.a_smul
#print axioms JordanQuiver.d_mul
#print axioms JordanQuiver.a_mul
#print axioms JordanQuiver.extQ
#print axioms JordanQuiver.d_idemp
#print axioms JordanQuiver.a_idemp
#print axioms JordanQuiver.d_arrow
#print axioms JordanQuiver.a_arrow
#print axioms JordanQuiver.idemp_mul
#print axioms JordanQuiver.idemp_arrow
#print axioms JordanQuiver.arrow_idemp
#print axioms JordanQuiver.arrow_mul
#print axioms JordanQuiver.d_sum
#print axioms JordanQuiver.a_sum
#print axioms JordanQuiver.basis_expansion
#print axioms JordanQuiver.one_expansion
