import Clone
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Rat.Cast.Order

open scoped BigOperators
namespace CloneChain

variable {A : Type*} [Fintype A] [DecidableEq A] {L : A → ℕ}

local instance : DecidableEq (Node L) := inferInstanceAs (DecidableEq {p : A × ℕ // p.2 ≤ L p.1})

def indexed (a : A) (i : Fin (L a+1)) : Node L :=
  nodeAt L a i.val (by omega)

def baseUtility (W : A → A → ℚ) (π : Equiv.Perm A) : ℚ :=
  ∑ a, if π a = a then 0 else W a (π a)

-- Internal edges have unit weight; the last link receives the exact residual.
def arcUtility (W : A → A → ℚ) (x y : Node L) : ℚ :=
  if y = x then 0
  else if x.val.2 < L x.val.1 then 1
  else W x.val.1 y.val.1 - (L x.val.1 : ℚ)

def chainUtility (W : A → A → ℚ) (σ : Equiv.Perm (Node L)) (a : A) : ℚ :=
  ∑ i : Fin (L a+1), arcUtility W (indexed a i) (σ (indexed a i))

def expandedUtility (W : A → A → ℚ) (σ : Equiv.Perm (Node L)) : ℚ :=
  ∑ a, chainUtility W σ a

variable (W : A → A → ℚ) (π : Equiv.Perm A)

omit [Fintype A] in
theorem chain_weight_lift (a : A) :
    chainUtility W (liftPerm (L := L) π) a = if π a = a then 0 else W a (π a) := by
  by_cases ha : π a = a
  · have hfix : ∀ i : Fin (L a+1), liftPerm π (indexed a i) = indexed a i := by
      intro i
      change up π (indexed a i) = indexed a i
      simp [up,indexed,nodeAt,ha]
    simp [chainUtility,arcUtility,hfix,ha]
  · rw [if_neg ha,chainUtility,Fin.sum_univ_castSucc]
    have hin : ∀ j : Fin (L a),
        arcUtility W (indexed a j.castSucc) (liftPerm π (indexed a j.castSucc)) = 1 := by
      intro j
      have hlt := j.isLt
      have hmove : liftPerm π (indexed a j.castSucc) ≠ indexed a j.castSucc := by
        intro he
        have hval := congrArg (fun z : Node L => z.val.2) he
        change (up π (indexed a j.castSucc)).val.2 = _ at hval
        simp [up,indexed,nodeAt,ha,hlt] at hval
      rw [arcUtility,if_neg hmove]; simp [indexed,nodeAt,hlt]
    have hout :
        arcUtility W (indexed a (Fin.last (L a)))
          (liftPerm π (indexed a (Fin.last (L a)))) =
          W a (π a) - (L a : ℚ) := by
      have hmove : liftPerm π (indexed a (Fin.last (L a))) ≠ indexed a (Fin.last (L a)) := by
        intro he
        have hval := congrArg (fun z : Node L => z.val.1) he
        change (up π (indexed a (Fin.last (L a)))).val.1 = _ at hval
        simp [up,indexed,nodeAt,ha,first] at hval
      have hout' : liftPerm π (indexed a (Fin.last (L a))) = first L (π a) := by
        change up π (indexed a (Fin.last (L a))) = _
        simp [up,indexed,nodeAt,ha]
      rw [arcUtility,if_neg hmove,hout']
      simp [indexed,nodeAt,first]
    simp_rw [hin,hout]
    simp

theorem weighted_value_lift : expandedUtility W (liftPerm (L := L) π) = baseUtility W π := by
  simp only [expandedUtility,baseUtility,chain_weight_lift]

variable (σ : Equiv.Perm (Node L)) (E : A → A → Prop)
variable (H : ∀ x, allowed E x (σ x)) (hE : ∀ a, ¬ E a a)

include H hE in
theorem weighted_value_projection :
    expandedUtility W σ = baseUtility W (projectPerm σ E H) := by
  calc
    expandedUtility W σ = expandedUtility W (liftPerm (projectPerm σ E H)) := congrArg (expandedUtility W) (lift_project σ E H hE).symm
    _ = _ := weighted_value_lift W (projectPerm σ E H)

def BaseFeasible (E : A → A → Prop) (Present : Node L → Prop) (π : Equiv.Perm A) : Prop :=
  (∀ a, π a = a ∨ E a (π a)) ∧
  ∀ a, π a ≠ a → ∀ i (hi : i ≤ L a), Present (nodeAt L a i hi)

def ExpandedFeasible (E : A → A → Prop) (Present : Node L → Prop)
    (σ : Equiv.Perm (Node L)) : Prop :=
  (∀ x, allowed E x (σ x)) ∧ ∀ x, σ x ≠ x → Present x

def baseValues (W : A → A → ℚ) (E : A → A → Prop) (Present : Node L → Prop) : Set ℚ :=
  {v | ∃ π, BaseFeasible E Present π ∧ baseUtility W π = v}

def expandedValues (W : A → A → ℚ) (E : A → A → Prop) (Present : Node L → Prop) : Set ℚ :=
  {v | ∃ σ, ExpandedFeasible E Present σ ∧ expandedUtility W σ = v}

include hE in
theorem exact_attainable_values (Present : Node L → Prop) :
    expandedValues W E Present = baseValues W E Present := by
  ext v
  constructor
  · rintro ⟨τ,⟨hτ,hp⟩,hv⟩
    refine ⟨projectPerm τ E hτ,⟨projection_respects_arcs τ E hτ, ?_⟩,?_⟩
    · exact (exact_coalition_gate τ E hτ hE Present).mp hp
    · exact (weighted_value_projection W τ E hτ hE).symm.trans hv
  · rintro ⟨ρ,⟨hρ,hp⟩,hv⟩
    refine ⟨liftPerm ρ,⟨lift_allowed E ρ hρ,lift_gate ρ Present hp⟩,?_⟩
    exact (weighted_value_lift W ρ).trans hv

include hE in
theorem exact_optimal_value (Present : Node L → Prop) (v : ℚ) :
    IsGreatest (expandedValues W E Present) v ↔ IsGreatest (baseValues W E Present) v := by
  rw [exact_attainable_values W E hE Present]

end CloneChain

#print axioms CloneChain.indexed
#print axioms CloneChain.baseUtility
#print axioms CloneChain.arcUtility
#print axioms CloneChain.chainUtility
#print axioms CloneChain.expandedUtility
#print axioms CloneChain.chain_weight_lift
#print axioms CloneChain.weighted_value_lift
#print axioms CloneChain.weighted_value_projection
#print axioms CloneChain.BaseFeasible
#print axioms CloneChain.ExpandedFeasible
#print axioms CloneChain.baseValues
#print axioms CloneChain.expandedValues
#print axioms CloneChain.exact_attainable_values
#print axioms CloneChain.exact_optimal_value
