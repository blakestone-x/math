import AllLengths
namespace GelChain

theorem insertMask_mem (x y : Nat) (xs : List Nat) :
    y∈insertMask x xs ↔ y=x ∨ y∈xs := by
  induction xs with
  | nil=>simp [insertMask]
  | cons a xs ih=>
      simp only [insertMask]
      split
      · simp
      · split
        · rename_i h
          subst a
          simp
        · simp [ih,or_left_comm]

theorem canonical_mem (p : List Nat) (x : Nat) :
    x∈canonical p ↔ x∈p ∧ x≠0 := by
  induction p with
  | nil=>simp [canonical]
  | cons a p ih=>
      simp only [canonical,List.foldr_cons]
      change x∈(if a=0 then canonical p else insertMask a (canonical p)) ↔ _
      by_cases ha:a=0
      · subst a
        simp [ih]; tauto
      · simp [ha,insertMask_mem,ih]
        constructor
        · rintro (rfl|⟨h1,h2⟩)
          · exact ⟨Or.inl rfl,ha⟩
          · exact ⟨Or.inr h1,h2⟩
        · rintro ⟨rfl|h1,h2⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨h1,h2⟩

theorem singleton_mask (i j : Nat) : (1<<<i).testBit j = decide (i=j) := by
  apply Bool.eq_iff_iff.mpr
  simp only [Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq,Nat.testBit_one_eq_true_iff_self_eq_zero]
  omega

def occupied (s : State) (a b : Nat) : Prop :=
  ∃ p∈s.patterns,p.testBit a=true ∧ p.testBit b=true

theorem occupied_collision (s : State) (a b : Nat) :
    s.patterns.any (fun p=>p.testBit a && p.testBit b)=true ↔ occupied s a b := by
  simp [occupied,List.any_eq_true]

theorem edgeStep_none_iff (s : State) (a b : Nat) :
    edgeStep s (a,b)=none ↔ occupied (introduce (introduce s a) b) a b := by
  simp only [edgeStep]
  rw [← occupied_collision]
  split <;> simp_all

theorem shift_pattern (s : State) (p : Nat) :
    p∈(shift s).patterns ↔ p≠0 ∧ ∃ q∈s.patterns,p=q>>>5 := by
  simp [shift,canonical_mem,and_comm,eq_comm]

theorem forgetMask_bit (x j : Nat) :
    (forgetMask x).testBit j = (decide (10≤j) && x.testBit j) := by
  unfold forgetMask
  rw [Nat.testBit_shiftLeft]
  by_cases h:j<10
  · simp [show ¬10≤j by omega]
  · have he : 10+(j-10)=j := by omega
    simp [Nat.testBit_shiftRight,he,show 10≤j by omega]

theorem forget_pattern (s : State) (p : Nat) :
    p∈(forget s).patterns ↔ p≠0 ∧ ∃ q∈s.patterns,p=forgetMask q := by
  simp [forget,canonical_mem,and_comm,eq_comm]

theorem merged_mask_bits (p a b j : Nat) :
    (if p.testBit a || p.testBit b then p ||| (1<<<a) ||| (1<<<b) else p).testBit j =
    (p.testBit j || ((p.testBit a || p.testBit b) && (decide (a=j) || decide (b=j)))) := by
  by_cases h : (p.testBit a || p.testBit b)=true
  · simp only [h,if_true,Nat.testBit_lor,singleton_mask,Bool.true_and,Bool.or_assoc]
  · have hh : (p.testBit a || p.testBit b)=false := Bool.eq_false_of_not_eq_true h
    simp [hh]

end GelChain

#print axioms GelChain.insertMask_mem
#print axioms GelChain.canonical_mem
#print axioms GelChain.singleton_mask
#print axioms GelChain.occupied
#print axioms GelChain.occupied_collision
#print axioms GelChain.edgeStep_none_iff
#print axioms GelChain.shift_pattern
#print axioms GelChain.forgetMask_bit
#print axioms GelChain.forget_pattern
#print axioms GelChain.merged_mask_bits
