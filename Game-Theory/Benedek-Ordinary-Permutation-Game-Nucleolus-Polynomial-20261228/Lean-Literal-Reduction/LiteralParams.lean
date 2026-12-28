import ExpandedGame

open scoped BigOperators
namespace X3CGraph
variable {m : ℕ}

def denNat (m : ℕ) : ℕ := 108*m*m

def cloneCount : Owner m → ℕ
  | .inl _ => 3*denNat m-(12*m+2)
  | .inr (.inl _) => 3*denNat m-(12*m-1)
  | .inr (.inr _) => denNat m+12*m

def literalLen (i : Owner m) : ℕ := cloneCount i-1

def sourcePay : Owner m → ℚ
  | .inl _ => 3-CloneChain.sourceP m
  | .inr (.inl _) => 3-CloneChain.sourceQ m
  | .inr (.inr _) => 1+CloneChain.sourceR m

theorem den_cast (m : ℕ) : (denNat m:ℚ)=CloneChain.sourceDen m := by
  simp [denNat,CloneChain.sourceDen]

theorem den_lower (hm : 1≤m) : 108*m ≤ denNat m := by
  have h := Nat.le_mul_of_pos_right m (show 0<m by omega)
  unfold denNat
  rw [Nat.mul_assoc]
  omega

theorem clone_count_bounds (hm : 1≤m) (i : Owner m) :
    2≤cloneCount i ∧ cloneCount i<3*denNat m := by
  have h := den_lower hm
  rcases i with i | i | i <;> simp [cloneCount] <;> omega

theorem literalLen_pos (hm : 1≤m) (i : Owner m) : 1≤literalLen i := by
  have h := (clone_count_bounds hm i).1
  unfold literalLen
  omega

theorem literalLen_succ (hm : 1≤m) (i : Owner m) : literalLen i+1=cloneCount i := by
  have h := (clone_count_bounds hm i).1
  unfold literalLen
  omega

theorem source_den_pos (hm : 1≤m) : 0<CloneChain.sourceDen m := by
  have h : (0:ℚ)<m := by exact_mod_cast (show 0<m by omega)
  unfold CloneChain.sourceDen
  positivity

theorem literal_count_pay (hm : 1≤m) (i : Owner m) :
    ((literalLen i+1 : ℕ):ℚ)=CloneChain.sourceDen m*sourcePay i := by
  rw [literalLen_succ hm]
  have hD := den_lower hm
  have hmpos : (0:ℚ)<m := by exact_mod_cast (show 0<m by omega)
  have hDpos := source_den_pos hm
  rcases i with i | i | i
  · have hsub : 12*m+2≤3*denNat m := by omega
    simp only [cloneCount,sourcePay,Nat.cast_sub hsub,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,den_cast]
    unfold CloneChain.sourceP
    field_simp [ne_of_gt hDpos]
  · have hsub : 12*m-1≤3*denNat m := by omega
    have hsub' : 1≤12*m := by omega
    simp only [cloneCount,sourcePay,Nat.cast_sub hsub,Nat.cast_sub hsub',Nat.cast_mul,Nat.cast_ofNat,Nat.cast_one,den_cast]
    unfold CloneChain.sourceQ
    field_simp [ne_of_gt hDpos]
  · simp only [cloneCount,sourcePay,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,den_cast]
    unfold CloneChain.sourceR
    field_simp [ne_of_gt hDpos]

theorem sourcePay_sum (S : Finset (Owner m)) :
    (∑ i ∈ S,sourcePay i) =
      (aset S).card*(3-CloneChain.sourceP m)+(xset S).card*(3-CloneChain.sourceQ m)+
      (tset S).card*(1+CloneChain.sourceR m) := by
  have h1 := Finset.sum_disjSum S.toLeft S.toRight sourcePay
  rw [Finset.toLeft_disjSum_toRight] at h1
  have h2 := Finset.sum_disjSum S.toRight.toLeft S.toRight.toRight (fun i => sourcePay (Sum.inr i))
  rw [Finset.toLeft_disjSum_toRight] at h2
  rw [h1,h2]
  simp [sourcePay,aset,xset,tset]
  ring

theorem sourcePay_slack (elem : Occ m → Fin (3*m)) (S : Finset (Owner m)) :
    (∑ i ∈ S,sourcePay i) - (originalValue elem S:ℚ) =
      CloneChain.sourceSlack m (aset S).card (xset S).card (tset S).card (originalValue elem S) := by
  rw [sourcePay_sum]
  unfold CloneChain.sourceSlack
  ring

theorem sourcePay_grand (hm : 1≤m) :
    (∑ i : Owner m,sourcePay i)=36*(m:ℚ) := by
  rw [sourcePay_sum]
  simp [aset,xset,tset,CloneChain.sourceP,CloneChain.sourceQ,CloneChain.sourceR]
  have hD := source_den_pos hm
  field_simp [ne_of_gt hD]
  ring

theorem owner_full_of_counts (S : Finset (Owner m))
    (hA : (aset S).card=3*m) (hX : (xset S).card=6*m) (hT : (tset S).card=9*m) :
    S=Finset.univ := by
  apply (Finset.card_eq_iff_eq_univ S).mp
  rw [owner_card_split,hA,hX,hT]
  simp
  omega

theorem source_NO_gap_actual (elem : Occ m → Fin (3*m)) (hN : ¬ExactCover elem)
    (hm : 1≤m) (S : Finset (Owner m)) (hn : S.Nonempty) (hp : S≠Finset.univ) :
    1/CloneChain.sourceDen m ≤ (∑ i ∈ S,sourcePay i)-(originalValue elem S:ℚ) := by
  obtain ⟨σ,hσ,hv⟩ := originalValue_witness elem S
  have hfeas := (original_feasible_equiv elem S σ).mp hσ
  have hcounts : 0 < (aset S).card+(xset S).card+(tset S).card := by
    rw [← owner_card_split]
    exact Finset.card_pos.mpr hn
  have hproper : ¬((aset S).card=3*m ∧ (xset S).card=6*m ∧ (tset S).card=9*m) := by
    rintro ⟨hA,hX,hT⟩
    exact hp (owner_full_of_counts S hA hX hT)
  have hgap := literal_graph_NO_gap elem hN hm σ (aset S) (xset S) (tset S) hfeas hcounts hproper
  rw [sourcePay_slack,← hv]
  exact hgap

theorem source_arc_loopless (elem : Occ m → Fin (3*m)) (hm : 1≤m) :
    ∀ a, ¬Arc elem a a := by
  intro a
  cases a with
  | a i => simp [Arc]
  | b i =>
    change ¬i=finRotate (3*m) i
    exact fun h => rotate_no_fixed _ (by omega) i h.symm
  | x i =>
    change ¬i=finRotate (6*m) i
    exact fun h => rotate_no_fixed _ (by omega) i h.symm
  | y i => simp [Arc]
  | s i => simp [Arc]
  | t i =>
    change ¬i=(i.1,finRotate 3 i.2)
    intro h
    exact rotate_no_fixed 3 (by decide) i.2 (congrArg Prod.snd h).symm

theorem residual_weight_positive (hm : 1≤m) (i : Owner m) :
    CloneChain.sourceDen m < 4*CloneChain.sourceDen m-(literalLen i:ℚ) := by
  apply CloneChain.positive_residual_link _ (source_den_pos hm)
  rw [← den_cast]
  exact_mod_cast (show literalLen i < 3*denNat m by
    have h := (clone_count_bounds hm i).2
    unfold literalLen
    omega)

end X3CGraph

#print axioms X3CGraph.denNat
#print axioms X3CGraph.cloneCount
#print axioms X3CGraph.literalLen
#print axioms X3CGraph.sourcePay
#print axioms X3CGraph.den_cast
#print axioms X3CGraph.den_lower
#print axioms X3CGraph.clone_count_bounds
#print axioms X3CGraph.literalLen_pos
#print axioms X3CGraph.literalLen_succ
#print axioms X3CGraph.source_den_pos
#print axioms X3CGraph.literal_count_pay
#print axioms X3CGraph.sourcePay_sum
#print axioms X3CGraph.sourcePay_slack
#print axioms X3CGraph.sourcePay_grand
#print axioms X3CGraph.owner_full_of_counts
#print axioms X3CGraph.source_NO_gap_actual
#print axioms X3CGraph.source_arc_loopless
#print axioms X3CGraph.residual_weight_positive
