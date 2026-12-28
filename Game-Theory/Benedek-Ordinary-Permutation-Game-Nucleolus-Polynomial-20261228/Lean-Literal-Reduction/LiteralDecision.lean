import LiteralParams

open scoped BigOperators
namespace X3CGraph
variable {m : ℕ} (elem : Occ m → Fin (3*m))

def yesOwners (T : Finset (Occ m)) : Finset (Owner m) :=
  (Finset.univ : Finset (Fin (3*m))).disjSum ((∅ : Finset (Fin (6*m))).disjSum T)

theorem yesOwners_parts (T : Finset (Occ m)) :
    aset (yesOwners T) = Finset.univ ∧ xset (yesOwners T) = ∅ ∧ tset (yesOwners T) = T := by
  simp only [yesOwners,aset,xset,tset,Finset.toLeft_disjSum,Finset.toRight_disjSum,and_self]

theorem source_YES_gap_actual (hm : 1≤m) (hE : ExactCover elem) :
    ∃ S : Finset (Owner m), S.Nonempty ∧ S≠Finset.univ ∧
    (∑ i ∈ S,sourcePay i)-(originalValue elem S:ℚ) ≤ -(1/(18*(m:ℚ))) := by
  obtain ⟨T,σ,hf,hTc,hneg⟩ := exists_yes_negative elem hm hE
  let S := yesOwners T
  obtain ⟨ha,hx,ht⟩ := yesOwners_parts T
  change aset S=Finset.univ at ha
  change xset S=∅ at hx
  change tset S=T at ht
  have hSc : S.card=6*m := by rw [owner_card_split,ha,hx,ht,hTc]; simp; omega
  have hn : S.Nonempty := Finset.card_pos.mp (by omega)
  have hp : S≠Finset.univ := by
    intro h
    rw [h] at hSc
    simp at hSc
    omega
  have hof : CloneChain.OwnerFeasible owner (Arc elem) S σ := by
    apply (original_feasible_equiv elem S σ).mpr
    rw [ha,hx,ht]
    exact hf
  have hv := originalValue_ge elem S σ hof
  have hvq : (movedCount σ:ℚ)≤originalValue elem S := by exact_mod_cast hv
  have hEq : CloneChain.sourceSlack m (aset S).card (xset S).card (tset S).card (movedCount σ) = -(1/(18*(m:ℚ))) := by
    rw [ha,hx,ht]
    exact hneg
  refine ⟨S,hn,hp,?_⟩
  rw [sourcePay_slack]
  unfold CloneChain.sourceSlack at hEq ⊢
  linarith

def allClones (S : Finset (Owner m)) : Finset (CloneChain.CloneOwner (@literalLen m)) :=
  S.sigma (fun i => (Finset.univ : Finset (Fin (literalLen i+1))))

theorem allClones_complete (S : Finset (Owner m)) :
    CloneChain.completeOwners literalLen (allClones S)=S := by
  ext i
  rw [CloneChain.mem_complete]
  constructor
  · intro h
    have hh := h (0 : Fin (literalLen i+1))
    exact (Finset.mem_sigma.mp hh).1
  · intro hi j
    exact Finset.mem_sigma.mpr ⟨hi,Finset.mem_univ _⟩

theorem allClones_nonempty (S : Finset (Owner m)) (hn : S.Nonempty) :
    (allClones S).Nonempty := by
  obtain ⟨i,hi⟩ := hn
  exact ⟨⟨i,0⟩,Finset.mem_sigma.mpr ⟨hi,Finset.mem_univ _⟩⟩

theorem allClones_proper (S : Finset (Owner m)) (hp : S≠Finset.univ) :
    allClones S≠Finset.univ := by
  intro h
  have he := allClones_complete S
  rw [h,complete_univ] at he
  exact hp he.symm

theorem allClones_partial_zero (S : Finset (Owner m)) :
    CloneChain.partialCount literalLen (allClones S)=0 := by
  unfold CloneChain.partialCount
  rw [allClones_complete]
  have h : (allClones S).filter (fun c => c.1∉S) = ∅ := by
    ext c
    simp only [Finset.mem_filter,Finset.notMem_empty,iff_false]
    rintro ⟨hc,hn⟩
    exact hn (Finset.mem_sigma.mp hc).1
  rw [h]
  rfl

theorem literal_players_card (hm : 1≤m) :
    (Fintype.card (CloneChain.CloneOwner (@literalLen m)):ℚ)=CloneChain.sourceDen m*(36*(m:ℚ)) := by
  rw [Fintype.card_sigma]
  simp only [Fintype.card_fin,Nat.cast_sum]
  simp_rw [literal_count_pay hm]
  rw [← Finset.mul_sum,sourcePay_grand hm]

theorem literal_players_ge_two (hm : 1≤m) :
    2≤Fintype.card (CloneChain.CloneOwner (@literalLen m)) := by
  have hc := literal_players_card hm
  have hm' : (1:ℚ)≤m := by exact_mod_cast hm
  have hD : (108:ℚ)≤CloneChain.sourceDen m := by
    rw [← den_cast]
    exact_mod_cast (show 108≤denNat m by have := den_lower hm; omega)
  have h : (2:ℚ)≤Fintype.card (CloneChain.CloneOwner (@literalLen m)) := by
    rw [hc]
    nlinarith
  exact_mod_cast h

theorem literal_equal_eff (hm : 1≤m) (hsurj : Function.Surjective elem) :
    FiniteGame.efficient (expandedValue elem (CloneChain.sourceDen m) literalLen)
      (equalPay (@literalLen m)) := by
  unfold FiniteGame.efficient
  rw [expanded_grand elem _ _ hm hsurj]
  simp only [equalPay,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  rw [literal_players_card hm]
  ring

theorem literal_equal_slack (hm : 1≤m)
    (T : Finset (CloneChain.CloneOwner (@literalLen m))) :
    FiniteGame.slack (expandedValue elem (CloneChain.sourceDen m) literalLen)
      (equalPay (@literalLen m)) T =
      4*CloneChain.sourceDen m*((∑ i ∈ CloneChain.completeOwners literalLen T,sourcePay i)-
        (originalValue elem (CloneChain.completeOwners literalLen T):ℚ))+
        4*(CloneChain.partialCount literalLen T:ℚ) := by
  unfold FiniteGame.slack equalPay expandedValue
  simp only [Finset.sum_const,nsmul_eq_mul]
  rw [mul_comm (T.card:ℚ) 4]
  exact CloneChain.exact_scaled_slack literalLen (CloneChain.sourceDen m) sourcePay
    (literal_count_pay hm) T _

theorem literal_NO_equal (hm : 1≤m) (hsurj : Function.Surjective elem)
    (hN : ¬ExactCover elem) :
    FiniteGame.IsNucleolus (expandedValue elem (CloneChain.sourceDen m) literalLen)
      (equalPay (@literalLen m)) ∧
    ∀ z, FiniteGame.IsNucleolus (expandedValue elem (CloneChain.sourceDen m) literalLen) z →
      z=equalPay (@literalLen m) := by
  apply equal_nucleolus_of_proper_gap elem _ _ (literal_players_ge_two hm)
    (literalLen_pos hm) (literal_equal_eff elem hm hsurj)
  intro T hT
  obtain ⟨hn,hp⟩ := (FiniteGame.mem_proper T).mp hT
  unfold FiniteGame.slack equalPay
  simp only [Finset.sum_const,nsmul_eq_mul]
  rw [mul_comm (T.card:ℚ) 4]
  exact CloneChain.positive_clone_slack literalLen (CloneChain.sourceDen m) (source_den_pos hm)
    sourcePay (literal_count_pay hm) T (Finset.nonempty_iff_ne_empty.mpr hn) hp
    (fun S => (originalValue elem S:ℚ)) (by simp [originalValue_empty])
    (source_NO_gap_actual elem hN hm)

theorem literal_YES_not_equal (hm : 1≤m) (hsurj : Function.Surjective elem)
    (hE : ExactCover elem) :
    ¬FiniteGame.IsNucleolus (expandedValue elem (CloneChain.sourceDen m) literalLen)
      (equalPay (@literalLen m)) := by
  obtain ⟨S,hn,hp,hgap⟩ := source_YES_gap_actual elem hm hE
  let T := allClones S
  have hT : T∈FiniteGame.proper := (FiniteGame.mem_proper T).mpr
    ⟨Finset.nonempty_iff_ne_empty.mp (allClones_nonempty S hn),allClones_proper S hp⟩
  apply negative_slack_not_nucleolus elem _ _ hm hsurj (source_den_pos hm).le
    (literal_players_ge_two hm) _ T hT
  rw [literal_equal_slack elem hm]
  dsimp [T]
  rw [allClones_complete,allClones_partial_zero]
  have hD := source_den_pos hm
  have hmpos : (0:ℚ)<m := by exact_mod_cast (show 0<m by omega)
  have he : 0<1/(18*(m:ℚ)) := by exact div_pos (by norm_num) (mul_pos (by norm_num) hmpos)
  have hprod := mul_le_mul_of_nonneg_left hgap (show (0:ℚ)≤4*CloneChain.sourceDen m by positivity)
  have hneg : 4*CloneChain.sourceDen m*(-(1/(18*(m:ℚ)))) < 0 :=
    mul_neg_of_pos_of_neg (by positivity) (by linarith)
  push_cast
  linarith

theorem literal_decision_iff_NO (hm : 1≤m) (hsurj : Function.Surjective elem) :
    FiniteGame.IsNucleolus (expandedValue elem (CloneChain.sourceDen m) literalLen)
      (equalPay (@literalLen m)) ↔ ¬ExactCover elem := by
  constructor
  · intro h hE
    exact literal_YES_not_equal elem hm hsurj hE h
  · intro hN
    exact (literal_NO_equal elem hm hsurj hN).1

theorem literal_actual_weighted_optimum (hm : 1≤m)
    (T : Finset (CloneChain.CloneOwner (@literalLen m))) :
    IsGreatest (CloneChain.expandedValues (fun _ _ => 4*CloneChain.sourceDen m) (Arc elem)
      (CloneChain.coalitionPresent literalLen owner T))
      (expandedValue elem (CloneChain.sourceDen m) literalLen T) :=
  expandedValue_true_max elem _ _ (source_den_pos hm).le (source_arc_loopless elem hm) T

end X3CGraph

#print axioms X3CGraph.yesOwners
#print axioms X3CGraph.yesOwners_parts
#print axioms X3CGraph.source_YES_gap_actual
#print axioms X3CGraph.allClones
#print axioms X3CGraph.allClones_complete
#print axioms X3CGraph.allClones_nonempty
#print axioms X3CGraph.allClones_proper
#print axioms X3CGraph.allClones_partial_zero
#print axioms X3CGraph.literal_players_card
#print axioms X3CGraph.literal_players_ge_two
#print axioms X3CGraph.literal_equal_eff
#print axioms X3CGraph.literal_equal_slack
#print axioms X3CGraph.literal_NO_equal
#print axioms X3CGraph.literal_YES_not_equal
#print axioms X3CGraph.literal_decision_iff_NO
#print axioms X3CGraph.literal_actual_weighted_optimum
