import Mathlib.Tactic
import Mathlib.Algebra.MvPolynomial.Basic

namespace PakPerm
open MvPolynomial
abbrev Vertex (I : Type*) := (I ⊕ I) ⊕ (I × I)
abbrev Poly (I : Type*) := MvPolynomial (Vertex I) ℤ
abbrev Exp (I : Type*) := Vertex I →₀ ℕ
def x {I : Type*} (i : I) : Vertex I := .inl (.inl i)
def y {I : Type*} (i : I) : Vertex I := .inl (.inr i)
def z {I : Type*} (a : I × I) : Vertex I := .inr a

noncomputable def sx {I : Type*} (i : I) : Exp I := Finsupp.single (x i) 1
noncomputable def sy {I : Type*} (i : I) : Exp I := Finsupp.single (y i) 1
noncomputable def sz {I : Type*} (a : I × I) : Exp I := Finsupp.single (z a) 1

noncomputable def localExp {I : Type*} (D : I → I → ℤ) (a : I × I) (k : Fin 4) : Exp I :=
  if D a.1 a.2 = 1 then
    if k=0 then sx a.1+sz a else if k=1 then sy a.2+sz a else
    if k=2 then sx a.1+sy a.2 else sz a+sz a
  else if D a.1 a.2 = -1 then
    if k=0 then sx a.1 else sy a.2
  else 0

def localWeight {I : Type*} (D : I → I → ℤ) (a : I × I) (k : Fin 4) : ℤ :=
  if D a.1 a.2 = 1 then
    if k=0 ∨ k=1 then 1 else -1
  else if D a.1 a.2 = -1 then
    if k=0 then 1 else if k=1 then -1 else 0
  else if k=0 then 1 else 0

noncomputable def gadget {I : Type*} (D : I → I → ℤ) (a : I × I) : Poly I :=
  if D a.1 a.2 = 1 then (X (x a.1)-X (z a))*(X (z a)-X (y a.2))
  else if D a.1 a.2 = -1 then X (x a.1)-X (y a.2) else 1

theorem gadget_expand {I : Type*} (D : I → I → ℤ) (a : I × I) :
    gadget D a = ∑ k : Fin 4, monomial (localExp D a k) (localWeight D a k) := by
  classical
  rw [Fin.sum_univ_four]
  unfold gadget localExp localWeight sx sy sz
  split
  · simp only [Fin.isValue, ↓reduceIte, true_or, one_ne_zero, false_or, Int.reduceNeg,
      Fin.reduceEq, or_self]
    rw [show (monomial (Finsupp.single (x a.1) 1 + Finsupp.single (z a) 1) (1:ℤ) : Poly I)=
      X (x a.1)*X (z a) by simp [X,monomial_mul]]
    rw [show (monomial (Finsupp.single (y a.2) 1 + Finsupp.single (z a) 1) (1:ℤ) : Poly I)=
      X (y a.2)*X (z a) by simp [X,monomial_mul]]
    rw [show (monomial (Finsupp.single (x a.1) 1 + Finsupp.single (y a.2) 1) (-1:ℤ) : Poly I)=
      -(X (x a.1)*X (y a.2)) by simp [X,monomial_mul,← map_neg]]
    rw [show (monomial (Finsupp.single (z a) 1 + Finsupp.single (z a) 1) (-1:ℤ) : Poly I)=
      -(X (z a)*X (z a)) by simp [X,monomial_mul,← map_neg]]
    ring
  · split
    · simp [X,monomial_zero,sub_eq_add_neg,← map_neg]
    · simp

noncomputable def graphPoly {I : Type*} [Fintype I] (D : I → I → ℤ) : Poly I :=
  ∏ a : I × I, gadget D a
noncomputable def totalExp {I : Type*} [Fintype I] (D : I → I → ℤ) (f : I×I→Fin 4) : Exp I :=
  ∑ a, localExp D a (f a)
noncomputable def weight {I : Type*} [Fintype I] (D : I → I → ℤ) (f : I×I→Fin 4) : ℤ :=
  ∏ a, localWeight D a (f a)

theorem prod_monomials {I V : Type*} [DecidableEq I] (s : Finset I) (a : I → V →₀ ℕ)
    (r : I → ℤ) :
    (∏ i ∈ s, (monomial (a i) (r i) : MvPolynomial V ℤ)) =
      monomial (∑ i ∈ s, a i) (∏ i ∈ s,r i) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih => rw [Finset.prod_insert hi, Finset.sum_insert hi, ih, Finset.prod_insert hi, monomial_mul]

theorem graph_expansion {I : Type*} [Fintype I] [DecidableEq I] (D : I → I → ℤ) (a : Exp I) :
    coeff a (graphPoly D) =
    ∑ f : I×I→Fin 4, if totalExp D f = a then weight D f else 0 := by
  classical
  unfold graphPoly
  simp_rw [gadget_expand]
  rw [Fintype.prod_sum]
  simp_rw [prod_monomials, coeff_sum, coeff_monomial]
  rfl
end PakPerm

#print axioms PakPerm.Vertex
#print axioms PakPerm.Poly
#print axioms PakPerm.Exp
#print axioms PakPerm.x
#print axioms PakPerm.y
#print axioms PakPerm.z
#print axioms PakPerm.sx
#print axioms PakPerm.sy
#print axioms PakPerm.sz
#print axioms PakPerm.localExp
#print axioms PakPerm.localWeight
#print axioms PakPerm.gadget
#print axioms PakPerm.gadget_expand
#print axioms PakPerm.graphPoly
#print axioms PakPerm.totalExp
#print axioms PakPerm.weight
#print axioms PakPerm.prod_monomials
#print axioms PakPerm.graph_expansion
