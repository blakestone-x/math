import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Option
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic
namespace FarrLeaf
open scoped BigOperators
variable {V E:Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]

abbrev localState (U:Finset V) (v:V) := {s:Option Bool // s=some true→v∈U}

abbrev leafStates (P:Finset V→Finset E→Prop) (t:ℕ) :=
  Σ X:{X:Finset V×Finset E // P X.1 X.2}, (∀v:V, Fin t→localState X.val.1 v)

omit [Fintype V] in
theorem local_card (U:Finset V) (v:V) :
    Fintype.card (localState U v)=if v∈U then 3 else 2 := by
  classical
  unfold localState
  by_cases hv:v∈U
  · have H:{s:Option Bool // s=some true→v∈U} ≃ Option Bool :=
      Equiv.subtypeUnivEquiv (fun s _=>hv)
    rw [Fintype.card_congr H,if_pos hv]
    decide
  · have H:{s:Option Bool // s=some true→v∈U} ≃ {s:Option Bool // s≠some true} :=
      Equiv.subtypeEquivRight (fun s=>by simp [hv])
    rw [Fintype.card_congr H,if_neg hv,Fintype.card_subtype_compl,Fintype.card_subtype_eq]
    decide

theorem leaf_fiber_count (U:Finset V) (t:ℕ) :
    Fintype.card (∀v:V,Fin t→localState U v)=3^(t*U.card)*2^(t*(Fintype.card V-U.card)) := by
  classical
  rw [Fintype.card_pi]
  simp_rw [Fintype.card_fun,Fintype.card_fin,local_card,apply_ite (fun n:ℕ=>n^t)]
  rw [Finset.prod_ite,Finset.prod_const,Finset.prod_const,←pow_mul,←pow_mul]
  have H1:Finset.univ.filter (fun v=>v∈U)=U:=by ext v; simp
  have H2:Finset.univ.filter (fun v=>v∉U)=Finset.univ\U:=by ext v; simp
  rw [H1,H2,Finset.card_sdiff_of_subset (Finset.subset_univ _),Finset.card_univ]

omit [DecidableEq E] in
theorem exact_leaf_count (P:Finset V→Finset E→Prop) (t:ℕ)
    [DecidablePred (fun X:Finset V×Finset E=>P X.1 X.2)] :
    Fintype.card (leafStates P t)=
      ∑X:{X:Finset V×Finset E // P X.1 X.2},
        3^(t*X.val.1.card)*2^(t*(Fintype.card V-X.val.1.card)) := by
  unfold leafStates
  rw [Fintype.card_sigma]
  exact Finset.sum_congr rfl (fun X _=>leaf_fiber_count X.val.1 t)

end FarrLeaf

#print axioms FarrLeaf.local_card
#print axioms FarrLeaf.leaf_fiber_count
#print axioms FarrLeaf.exact_leaf_count
