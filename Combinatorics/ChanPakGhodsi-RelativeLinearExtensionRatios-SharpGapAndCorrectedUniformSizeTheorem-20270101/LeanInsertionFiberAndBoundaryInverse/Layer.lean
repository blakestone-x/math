import Growth
namespace ChanPakGap
open scoped BigOperators
variable {α:Type*} [Fintype α] [DecidableEq α] [Nonempty α]

def acceptedCount (D:Multiset α→Prop) [DecidablePred D] (m:ℕ):ℕ :=
  ∑v:Sym α m,if D (v:Multiset α) then 1 else 0

def layerCard (m:ℕ):ℕ := Fintype.card (Sym α m)

theorem layerCard_pos (m:ℕ):0<layerCard (α:=α) m := by
  letI : Nonempty (Sym α m) := ⟨⟨Multiset.replicate m (Classical.choice ‹Nonempty α›),by simp⟩⟩
  exact Fintype.card_pos

def layerProb (D:Multiset α→Prop) [DecidablePred D] (m:ℕ):ℚ :=
  (acceptedCount D m:ℚ)/(layerCard (α:=α) m:ℚ)

theorem layerProb_antitone (D:Multiset α→Prop) [DecidablePred D]
    (hD:∀u v:Multiset α,u≤v→D v→D u):Antitone (layerProb D) := by
  apply antitone_nat_of_succ_le
  intro m
  have H:=layer_count_monotone m D hD
  change (m+1)*acceptedCount D (m+1)≤(m+Fintype.card α)*acceptedCount D m at H
  have HC:=all_layers_weight (α:=α) m
  change (m+1)*layerCard (α:=α) (m+1)=(m+Fintype.card α)*layerCard (α:=α) m at HC
  have hcross:acceptedCount D (m+1)*layerCard (α:=α) m≤acceptedCount D m*layerCard (α:=α) (m+1) := by
    apply Nat.le_of_mul_le_mul_left (c:=m+1)
    swap
    · omega
    calc
      (m+1)*(acceptedCount D (m+1)*layerCard (α:=α) m)
        =((m+1)*acceptedCount D (m+1))*layerCard (α:=α) m:=by ring
      _ ≤ ((m+Fintype.card α)*acceptedCount D m)*layerCard (α:=α) m:=Nat.mul_le_mul_right _ H
      _ = acceptedCount D m*((m+Fintype.card α)*layerCard (α:=α) m):=by ring
      _ = _ :=by rw [←HC]; ring
  unfold layerProb
  apply (div_le_div_iff₀ (by exact_mod_cast layerCard_pos (α:=α) (m+1))
    (by exact_mod_cast layerCard_pos (α:=α) m)).2
  exact_mod_cast hcross

omit [Nonempty α] in
theorem acceptedCount_le (D:Multiset α→Prop) [DecidablePred D] (m:ℕ):
    acceptedCount D m≤layerCard (α:=α) m := by
  unfold acceptedCount layerCard
  rw [←Finset.card_univ,Finset.card_eq_sum_ones]
  apply Finset.sum_le_sum
  intro v _
  split_ifs <;> omega

theorem layerProb_bounds (D:Multiset α→Prop) [DecidablePred D] (m:ℕ):
    0≤layerProb D m ∧ layerProb D m≤1 := by
  unfold layerProb
  refine ⟨by positivity,?_⟩
  apply (div_le_one (by exact_mod_cast layerCard_pos (α:=α) m)).2
  exact_mod_cast acceptedCount_le D m

omit [Nonempty α] in
theorem layerProb_zero (D:Multiset α→Prop) [DecidablePred D] (h:D 0):
    layerProb D 0=1 := by
  unfold layerProb acceptedCount layerCard
  have H (v:Sym α 0):D (v:Multiset α):=by rw [show (v:Multiset α)=0 from Multiset.card_eq_zero.mp v.property]; exact h
  simp [H]

end ChanPakGap
#print axioms ChanPakGap.layerCard_pos
#print axioms ChanPakGap.layerProb_antitone
#print axioms ChanPakGap.acceptedCount_le
#print axioms ChanPakGap.layerProb_bounds
#print axioms ChanPakGap.layerProb_zero
