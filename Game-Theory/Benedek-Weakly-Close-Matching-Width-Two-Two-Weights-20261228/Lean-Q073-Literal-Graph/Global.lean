import Clause

namespace Kidney
open Finset
open scoped BigOperators
variable {X J : Type*} [Fintype X] [Fintype J]

structure Formula (X J : Type*) where
  r : X → ℕ
  lower : ∀ x, 0 < r x
  upper : ∀ x, r x ≤ 4
  occur : (Σ x : X, Fin (r x)) ≃ J × Fin 3
  sign : ∀ x, Fin (r x) → Bool

def Formula.sat (F : Formula X J) (a : X → Bool) :=
  ∀ j : J, ∃ i : Fin 3, let x := F.occur.symm (j,i)
    F.sign x.1 x.2 = a x.1

structure Matching (F : Formula X J) where
  cycle : ∀ x, CycMatch (F.r x)
  clause : J → ClauseMatch

def Matching.welfare (F : Formula X J) (M : Matching F) :=
  2*( (∑ x, (M.cycle x).weight (F.sign x)) + ∑ j, (M.clause j).weight )

def maxWelfare (F : Formula X J) :=
  2*( (∑ x, 102*F.r x) + ∑ _j : J, 150 )

def Matching.perfect (F : Formula X J) (M : Matching F) :=
  (∀ x, (M.cycle x).perfect) ∧ (∀ j, (M.clause j).perfect)

def Matching.maximal (F : Formula X J) (M : Matching F) :=
  ∀ M' : Matching F, M'.welfare F ≤ M.welfare F

def Matching.pairUtility (F : Formula X J) (M : Matching F) (j : J) (i : Fin 3) :=
  let x := F.occur.symm (j,i)
  (M.cycle x.1).port (F.sign x.1) x.2 + (M.clause j).port i

def Matching.fair (F : Formula X J) (M : Matching F) :=
  (∀ j i, 93 ≤ M.pairUtility F j i ∧ M.pairUtility F j i ≤ 105) ∧
  (∀ x b, let u1 := (M.cycle x).utility (F.sign x) b 1
         let u2 := (M.cycle x).utility (F.sign x) b 2
         let u3 := (M.cycle x).utility (F.sign x) b 3
         47 ≤ u1 ∧ u1 ≤ 59 ∧ 45 ≤ u2 ∧ u2 ≤ 57 ∧ 45 ≤ u3 ∧ u3 ≤ 57) ∧
  (∀ j i, let t := if i = 0 then 54 else 48
          let u := (M.clause j).right i
          u ≤ t+6 ∧ t ≤ u+6)

theorem global_welfare_le (F : Formula X J) (M : Matching F) : M.welfare F ≤ maxWelfare F := by
  unfold Matching.welfare maxWelfare
  have hc : ∑ x, (M.cycle x).weight (F.sign x) ≤ ∑ x, 102*F.r x :=
    sum_le_sum (fun x _ => weight_max (F.upper x) (F.sign x) (M.cycle x))
  have hj : ∑ j, (M.clause j).weight ≤ ∑ _j : J, 150 :=
    sum_le_sum (fun j _ => clause_weight_le (M.clause j))
  omega

theorem perfect_welfare (F : Formula X J) (M : Matching F) (h : M.perfect F) :
    M.welfare F = maxWelfare F := by
  simp only [Matching.welfare,maxWelfare]
  congr 2
  · apply sum_congr rfl
    intro x _
    exact perfect_weight _ _ (h.1 x)
  · apply sum_congr rfl
    intro j _
    exact clause_perfect_weight _ (h.2 j)

def allStates (F : Formula X J) (a : X → Bool) (c : J → Fin 3) : Matching F where
  cycle x := CycMatch.state (F.r x) (a x)
  clause j := ClauseMatch.state (c j)

omit [Fintype X] [Fintype J] in
theorem allStates_perfect (F : Formula X J) (a : X → Bool) (c : J → Fin 3) :
    (allStates F a c).perfect F :=
  ⟨fun x => state_perfect (F.r x) (a x), fun j => clause_state_perfect (c j)⟩

theorem maximal_welfare (F : Formula X J) (M : Matching F) (h : M.maximal F) :
    M.welfare F = maxWelfare F := by
  have hw := global_welfare_le F M
  have hl := h (allStates F (fun _ => false) (fun _ => 0))
  rw [perfect_welfare F _ (allStates_perfect F _ _)] at hl
  omega

theorem maximal_perfect (F : Formula X J) (M : Matching F) (h : M.maximal F) : M.perfect F := by
  classical
  have hw := maximal_welfare F M h
  unfold Matching.welfare maxWelfare at hw
  have hc : ∑ x, (M.cycle x).weight (F.sign x) ≤ ∑ x, 102*F.r x :=
    sum_le_sum (fun x _ => weight_max (F.upper x) (F.sign x) (M.cycle x))
  have hj : ∑ j, (M.clause j).weight ≤ ∑ _j : J, 150 :=
    sum_le_sum (fun j _ => clause_weight_le (M.clause j))
  constructor
  · intro x
    apply max_weight_perfect (F.upper x) (F.sign x)
    by_contra hn
    have ht : ∑ y, (M.cycle y).weight (F.sign y) < ∑ y, 102*F.r y :=
      sum_lt_sum (fun y _ => weight_max (F.upper y) (F.sign y) (M.cycle y))
        ⟨x,mem_univ _,by omega⟩
    omega
  · intro j
    apply clause_max_perfect
    by_contra hn
    have ht : ∑ l, (M.clause l).weight < ∑ _l : J, 150 :=
      sum_lt_sum (fun l _ => clause_weight_le (M.clause l))
        ⟨j,mem_univ _,by omega⟩
    omega

theorem perfect_maximal (F : Formula X J) (M : Matching F) (h : M.perfect F) : M.maximal F := by
  intro M'
  rw [perfect_welfare F M h]
  exact global_welfare_le F M'

theorem sound_sat (F : Formula X J) (M : Matching F) (hm : M.maximal F) (hf : M.fair F) :
    ∃ a, F.sat a := by
  classical
  have hp := maximal_perfect F M hm
  choose a ha using fun x => perfect_port (F.lower x) (F.sign x) (M.cycle x) (hp.1 x)
  refine ⟨a,?_⟩
  intro j
  obtain ⟨i,hi⟩ := clause_perfect_ports (M.clause j) (hp.2 j)
  refine ⟨i,?_⟩
  have hfair := hf.1 j i
  dsimp [Matching.pairUtility] at hfair
  rw [ha,hi,if_pos rfl] at hfair
  split at hfair
  · assumption
  · omega

theorem complete_sat (F : Formula X J) (a : X → Bool) (ha : F.sat a) :
    ∃ M : Matching F, M.maximal F ∧ M.fair F := by
  classical
  choose c hc using ha
  let M := allStates F a c
  have hp : M.perfect F := allStates_perfect F a c
  refine ⟨M,perfect_maximal F M hp,?_,?_,?_⟩
  · intro j i
    unfold Matching.pairUtility
    dsimp [M,allStates]
    rw [state_port,clause_state_ports]
    by_cases h : c j = i
    · subst i
      have hh := hc j
      dsimp at hh
      simp [hh]
    · simp [h]
      split <;> decide
  · intro x b
    have h1 := fair_singleton _ (perfect_utilities (M.cycle x) (F.sign x) (hp.1 x) b 1)
    have h2 := fair_singleton _ (perfect_utilities (M.cycle x) (F.sign x) (hp.1 x) b 2)
    have h3 := fair_singleton _ (perfect_utilities (M.cycle x) (F.sign x) (hp.1 x) b 3)
    dsimp
    omega
  · intro j i
    rw [clause_right _ (hp.2 j)]
    split <;> omega

theorem exact_reduction (F : Formula X J) :
    (∃ a, F.sat a) ↔ ∃ M : Matching F, M.maximal F ∧ M.fair F := by
  constructor
  · rintro ⟨a,ha⟩
    exact complete_sat F a ha
  · rintro ⟨M,hm,hf⟩
    exact sound_sat F M hm hf

theorem occurrence_count (F : Formula X J) :
    (∑ x, F.r x) = 3*Fintype.card J := by
  have h := Fintype.card_congr F.occur
  simpa [Fintype.card_sigma,Fintype.card_prod,Nat.mul_comm] using h

theorem efficient_targets (F : Formula X J) :
    254*(∑ x, F.r x) + 150*Fintype.card J = maxWelfare F := by
  have h := occurrence_count F
  unfold maxWelfare
  rw [←mul_sum]
  simp [Nat.mul_comm] at *
  omega

#print axioms Formula
#print axioms Formula.sat
#print axioms Matching
#print axioms Matching.welfare
#print axioms maxWelfare
#print axioms Matching.perfect
#print axioms Matching.maximal
#print axioms Matching.pairUtility
#print axioms Matching.fair
#print axioms global_welfare_le
#print axioms perfect_welfare
#print axioms allStates
#print axioms allStates_perfect
#print axioms maximal_welfare
#print axioms maximal_perfect
#print axioms perfect_maximal
#print axioms sound_sat
#print axioms complete_sat
#print axioms exact_reduction
#print axioms occurrence_count
#print axioms efficient_targets
#print axioms Formula.mk
#print axioms Formula.r
#print axioms Formula.lower
#print axioms Formula.upper
#print axioms Formula.occur
#print axioms Formula.sign
#print axioms Matching.mk
#print axioms Matching.cycle
#print axioms Matching.clause

end Kidney
