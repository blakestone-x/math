import Lee.Core
namespace Lee
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false

def descents (n : ℕ) (x : State) : Finset ℕ :=
  (Finset.range n).filter (fun i => x (i+1) < x i)

def weight (n : ℕ) (x : State) : ℕ := (descents n x).card

theorem weight_two_ranges (n a b : ℕ) (ha : a≤b) (hb : b≤n)
    (x : State) (h : ∀ i < n, x (i+1) < x i ↔ i < a ∨ b ≤ i) :
    weight n x = a+(n-b) := by
  have he : descents n x = Finset.range a ∪ Finset.Ico b n := by
    ext i
    simp only [descents,Finset.mem_filter,Finset.mem_range,Finset.mem_union,Finset.mem_Ico]
    by_cases hi : i<n
    · rw [h _ hi]; omega
    · omega
  unfold weight
  rw [he,Finset.card_union_of_disjoint]
  · simp
  · rw [Finset.disjoint_left]
    simp only [Finset.mem_range,Finset.mem_Ico]
    omega

theorem init_weight (r t : ℕ) (hr : 2≤r) (ht : t≤2*r-1) :
    weight (2*r) (initRamp r t) = t := by
  have he := weight_two_ranges (2*r) t (2*r) (by omega) le_rfl (initRamp r t)
  simp only [Nat.sub_self,Nat.add_zero] at he
  apply he
  intro i hi
  simp only [initRamp,clip,Ramp,hi,if_true]
  split_ifs <;> (try simp only [true_or,or_true,iff_true,true_and]) <;> omega

theorem Ishift_weight (r j : ℕ) (hr : 2≤r) :
    weight (2*r) (Ishift r j) = 2*r-1 + (if j=0 then 0 else 1) := by
  by_cases hj : j=0
  · subst j
    have he := weight_two_ranges (2*r) (2*r-1) (2*r) (by omega) le_rfl (Ishift r 0)
    simp only [Nat.sub_self,Nat.add_zero] at he ⊢
    apply he
    intro i hi
    simp only [Ishift,shift,initRamp,clip,Ramp,hi,if_true,Nat.add_zero]
    split_ifs <;> (try simp only [true_or,or_true,iff_true,true_and]) <;> omega
  · have he := weight_two_ranges (2*r) (2*r) (2*r) le_rfl le_rfl (Ishift r j)
    simp only [Nat.sub_self,Nat.add_zero] at he
    rw [if_neg hj,show 2*r-1+1=2*r by omega]
    apply he
    intro i hi
    simp only [Ishift,shift,initRamp,clip,Ramp,hi,if_true]
    split_ifs <;> (try simp only [true_or,or_true,iff_true,true_and]) <;> omega

theorem II_weight (r b j : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hj : j<r) :
    weight (2*r) (II r b j) = 2*r-j := by
  rw [show 2*r-j = r+(2*r-(r+j)) by omega]
  apply weight_two_ranges _ _ _ (by omega) (by omega)
  intro i hi
  simp only [II,block,clip,D,U,hi,if_true]
  split_ifs <;> (try simp only [true_or,or_true,iff_true,true_and]) <;> omega

theorem IIIramp_weight (r b h t : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1)
    (ht : t<r) :
    weight (2*r) (IIIramp r b h t) = r+t := by
  rw [show r+t = (r+t)+(2*r-2*r) by omega]
  apply weight_two_ranges _ _ _ (by omega) le_rfl
  intro i hi
  simp only [IIIramp,block,clip,D,Ramp,hi,if_true]
  split_ifs <;> (try simp only [true_or,or_true,iff_true,true_and]) <;> omega

theorem IIIshift_weight (r b h j : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    weight (2*r) (IIIshift r b h j) = 2*r-1 + (if j=0 then 0 else 1) := by
  by_cases hj : j=0
  · subst j
    have he := weight_two_ranges (2*r) (2*r-1) (2*r) (by omega) le_rfl (IIIshift r b h 0)
    simp only [Nat.sub_self,Nat.add_zero] at he ⊢
    apply he
    intro i hi
    simp only [IIIshift,IIIramp,shift,block,clip,D,Ramp,hi,if_true,Nat.add_zero]
    split_ifs <;> (try simp only [true_or,or_true,iff_true,true_and]) <;> omega
  · have he := weight_two_ranges (2*r) (2*r) (2*r) le_rfl le_rfl (IIIshift r b h j)
    simp only [Nat.sub_self,Nat.add_zero] at he
    rw [if_neg hj,show 2*r-1+1=2*r by omega]
    apply he
    intro i hi
    simp only [IIIshift,IIIramp,shift,block,clip,D,Ramp,hi,if_true]
    split_ifs <;> (try simp only [true_or,or_true,iff_true,true_and]) <;> omega

theorem IV_weight (r b h j : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) (hj : j<r) :
    weight (2*r) (IV r b h j) = 2*r-j := by
  rw [show 2*r-j = 0+(2*r-j) by omega]
  apply weight_two_ranges _ _ _ (by omega) (by omega)
  intro i hi
  simp only [IV,block,clip,D,U,hi,if_true]
  split_ifs <;> (try simp only [true_or,or_true,iff_true,true_and]) <;> omega

theorem V_weight (r b h s : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) (hs : s<r) :
    weight (2*r) (V r b h s) = r := by
  calc
    weight (2*r) (V r b h s) = s+(2*r-(r+s)) := by
      apply weight_two_ranges _ _ _ (by omega) (by omega)
      intro i hi
      simp only [V,block,clip,crowded,U,hi,if_true]
      split_ifs <;> omega
    _ = r := by omega



theorem VIramp_weight (r b h t : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1)
    (ht : t<r) :
    weight (2*r) (VIramp r b h t) = r+t := by
  rw [show r+t = (r+t)+(2*r-2*r) by omega]
  apply weight_two_ranges _ _ _ (by omega) le_rfl
  intro i hi
  simp only [VIramp,block,clip,D,Ramp,hi,if_true]
  split_ifs <;> (try simp only [true_or,or_true,iff_true,true_and]) <;> omega

theorem VIshift_weight (r b h j : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    weight (2*r) (VIshift r b h j) = 2*r-1 + (if j=0 then 0 else 1) := by
  by_cases hj : j=0
  · subst j
    have he := weight_two_ranges (2*r) (2*r-1) (2*r) (by omega) le_rfl (VIshift r b h 0)
    simp only [Nat.sub_self,Nat.add_zero] at he ⊢
    apply he
    intro i hi
    simp only [VIshift,VIramp,shift,block,clip,D,Ramp,hi,if_true,Nat.add_zero]
    split_ifs <;> (try simp only [true_or,or_true,iff_true,true_and]) <;> omega
  · have he := weight_two_ranges (2*r) (2*r) (2*r) le_rfl le_rfl (VIshift r b h j)
    simp only [Nat.sub_self,Nat.add_zero] at he
    rw [if_neg hj,show 2*r-1+1=2*r by omega]
    apply he
    intro i hi
    simp only [VIshift,VIramp,shift,block,clip,D,Ramp,hi,if_true]
    split_ifs <;> (try simp only [true_or,or_true,iff_true,true_and]) <;> omega

theorem VII_weight (r b h j : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) (hj : j<r) :
    weight (2*r) (VII r b h j) = if j=0 then 2*r else 2*r-2*j+1 := by
  have he : descents (2*r) (VII r b h j) =
    Finset.Ico (j+h-1) r ∪ Finset.Ico (r+(j-h)) (2*r) := by
    ext i
    simp only [descents,Finset.mem_filter,Finset.mem_range,Finset.mem_union,Finset.mem_Ico]
    by_cases hi : i<2*r
    · simp only [hi,true_and,VII,block,clip,if_true]
      split_ifs <;> (try simp_all only [true_or,or_true,iff_true,true_and,and_true,false_or,or_false,and_false]) <;> omega
    · omega
  unfold weight
  rw [he,Finset.card_union_of_disjoint]
  · simp only [Nat.card_Ico]
    split_ifs <;> (try simp only [true_or,or_true,iff_true,true_and]) <;> omega
  · rw [Finset.disjoint_left]
    simp only [Finset.mem_Ico]
    omega
#print axioms Lee.weight_two_ranges
#print axioms Lee.init_weight
#print axioms Lee.Ishift_weight
#print axioms Lee.II_weight
#print axioms Lee.IIIramp_weight
#print axioms Lee.IIIshift_weight
#print axioms Lee.IV_weight
#print axioms Lee.V_weight
#print axioms Lee.VIramp_weight
#print axioms Lee.VIshift_weight
#print axioms Lee.VII_weight

end Lee
