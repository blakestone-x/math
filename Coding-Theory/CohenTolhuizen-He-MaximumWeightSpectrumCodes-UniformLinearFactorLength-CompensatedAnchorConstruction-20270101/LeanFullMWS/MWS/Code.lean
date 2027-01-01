import MWS.Core
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
namespace MWS
noncomputable section
open Classical Finset
variable {F : Type*} [Field F] [Fintype F] {s : ℕ}
/-- Actual repeated-column code: every multiplicity contributes one coordinate per copy. -/
abbrev Col (c : Mult F s) := Σ v : Vec F s,Fin (c v)
def encode (c : Mult F s) (u : Vec F s) (p : Col c) : F := dot u p.1
omit [Field F] in theorem code_length (c : Mult F s) : Fintype.card (Col c)=len c := by rw [Fintype.card_sigma]; simp [len]
def support (c : Mult F s) (u : Vec F s) := {p : Col c // encode c u p≠0}
instance (c : Mult F s) (u : Vec F s) : Fintype (support c u) := by unfold support; infer_instance
def supportEquiv (c : Mult F s) (u : Vec F s) :
    support c u ≃ Σ v : Vec F s,{_a : Fin (c v) // dot u v≠0} where
  toFun p := ⟨p.val.1,⟨p.val.2,p.property⟩⟩
  invFun p := ⟨⟨p.1,p.2.val⟩,p.2.property⟩
  left_inv p := by rcases p with ⟨⟨v,a⟩,h⟩; rfl
  right_inv p := by rcases p with ⟨v,⟨a,h⟩⟩; rfl

theorem code_weight (c : Mult F s) (u : Vec F s) : Fintype.card (support c u)=wt c u := by
  rw [Fintype.card_congr (supportEquiv c u),Fintype.card_sigma]
  unfold wt
  apply Finset.sum_congr rfl
  intro v _
  by_cases h : dot u v=0
  · simp [h]
  · simp [h]

def encodeLinear (c : Mult F s) : Vec F s→ₗ[F](Col c→F) where
  toFun := encode c
  map_add' u v := by ext p; simp [encode,dot,add_mul,Finset.sum_add_distrib]
  map_smul' a u := by ext p; simp [encode,dot,Pi.smul_apply,smul_eq_mul,Finset.mul_sum,mul_assoc]

omit [Fintype F] in theorem encode_injective (c : Mult F s) (hr : ∀ j,0<c (basis j)) : Function.Injective (encodeLinear c) := by
  intro u v he
  funext j
  let p : Col c := ⟨basis j,⟨0,hr j⟩⟩
  have hh := congrFun he p
  change dot u (basis j)=dot v (basis j) at hh
  simpa [dot_basis] using hh

omit [Fintype F] in theorem code_dimension (c : Mult F s) (hr : ∀ j,0<c (basis j)) : Module.finrank F (LinearMap.range (encodeLinear c))=s := by
  rw [LinearMap.finrank_range_of_inj (encode_injective c hr)]
  simp
end
end MWS

#print axioms MWS.Col
#print axioms MWS.encode
#print axioms MWS.code_length
#print axioms MWS.support
#print axioms MWS.supportEquiv
#print axioms MWS.code_weight
#print axioms MWS.encodeLinear
#print axioms MWS.encode_injective
#print axioms MWS.code_dimension
#print axioms MWS.instFintypeSupport
