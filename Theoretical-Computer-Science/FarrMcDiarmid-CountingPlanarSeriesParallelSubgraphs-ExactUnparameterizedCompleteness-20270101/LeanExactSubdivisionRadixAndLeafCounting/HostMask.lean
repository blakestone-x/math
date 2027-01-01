import Host
import Coefficient
import Mathlib.Data.Finset.Sigma
namespace FarrHost
open scoped BigOperators
variable {V E:Type*} [Fintype E] [DecidableEq E]

def stateSigmaEquiv (t:E→ℕ) :
    (∀e:E,Finset (Fin (t e))) ≃ Finset (Σe:E,Fin (t e)) where
  toFun S:=Finset.univ.sigma S
  invFun T:=fun e=>Finset.univ.filter (fun i=>Sigma.mk e i∈T)
  left_inv S:=by
    funext e
    ext i
    simp
  right_inv T:=by
    ext p
    obtain ⟨e,i⟩:=p
    simp

noncomputable def physicalMaskEquiv (src dst:E→V) (t:E→ℕ) (heven:∀e,(t e:ZMod 2)=0)
    (hnd:∀e,src e≠dst e) (hlen:∀e,2≤t e) :
    (∀e:E,Finset (Fin (t e))) ≃ Finset (expandedGraph src dst t heven).edgeSet :=
  (stateSigmaEquiv t).trans (edgeLabelEquiv src dst t heven hnd hlen).finsetCongr

theorem exact_host_coefficient_decoding (src dst:E→V) (D:Finset E) (l L:ℕ)
    (P:Finset E→Prop) [DecidablePred P]
    (heven:∀e,(FarrCounting.classLength D l L e:ZMod 2)=0)
    (hnd:∀e,src e≠dst e) (hlen:∀e,2≤FarrCounting.classLength D l L e)
    (Q:Finset (expandedGraph src dst (FarrCounting.classLength D l L) heven).edgeSet→Prop)
    (hQ:∀S,Q (physicalMaskEquiv src dst (FarrCounting.classLength D l L) heven hnd hlen S)↔
      P (FarrCounting.fullSet S))
    (hl:Fintype.card E+2≤l) (hL:l*((Finset.univ\D).card)+Fintype.card E+2≤L)
    (j:ℕ) (hj:j≤(Finset.univ\D).card) :
    ((Nat.card {T:Finset (expandedGraph src dst (FarrCounting.classLength D l L) heven).edgeSet // Q T}
      % (2^L-1))/(2^l-1)^j)%(2^l-1)=FarrCounting.coefficient D P j := by
  let e:=physicalMaskEquiv src dst (FarrCounting.classLength D l L) heven hnd hlen
  have EQ:{S:∀e:E,Finset (Fin (FarrCounting.classLength D l L e)) // P (FarrCounting.fullSet S)} ≃
      {T:Finset (expandedGraph src dst (FarrCounting.classLength D l L) heven).edgeSet // Q T} :=
    e.subtypeEquiv (fun S=>(hQ S).symm)
  rw [←Nat.card_congr EQ,Nat.card_eq_fintype_card]
  exact FarrCounting.exact_coefficient_decoding D l L P hl hL j hj

end FarrHost

#print axioms FarrHost.exact_host_coefficient_decoding
