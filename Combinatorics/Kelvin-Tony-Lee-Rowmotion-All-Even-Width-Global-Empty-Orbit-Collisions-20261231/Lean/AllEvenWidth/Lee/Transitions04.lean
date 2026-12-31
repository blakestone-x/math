import Lee.Core
namespace Lee
set_option maxHeartbeats 0
set_option maxRecDepth 4096
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

theorem VIramp_step (r b h t : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1)
    (ht : t < r-1) :
    row (2*r) (cap r b h) (VIramp r b h t) = VIramp r b h (t+1) := by
  apply row_eq
  · intro i hi; simp [VIramp,block,clip,show ¬i<2*r by omega]
  · intro i hi
    simp only [Ishift,II,IIIramp,IIIshift,IV,V,VIramp,VIshift,VII,initRamp,
      shift,block,clip,D,Ramp,U,crowded,cand,cap,Nat.max_def]
    by_cases hi0 : i=0
    · subst i
      simp only [Nat.zero_sub, Nat.sub_zero, Nat.add_zero, Nat.zero_add, true_or, and_true]
      split_ifs <;> (try simp_all only [true_and,false_or,and_false,or_false]) <;> omega
    · have hip : i-1<2*r := by omega
      simp only [hi,hip,if_true,hi0,false_or,true_and]
      split_ifs <;> (try simp_all only [true_and,false_or,and_false,or_false]) <;> omega

theorem VIshift_begin (r b h : ℕ) :
    VIramp r b h (r-1) = VIshift r b h 0 := by
  funext i
  simp [VIshift,VIramp,shift,block,clip] <;> omega

theorem VIshift_step (r b h j : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1)
    (hj : j < b-r+1-h) :
    row (2*r) (cap r b h) (VIshift r b h j) = VIshift r b h (j+1) := by
  apply row_eq
  · intro i hi; simp [VIshift,shift,clip,show ¬i<2*r by omega]
  · intro i hi
    simp only [Ishift,II,IIIramp,IIIshift,IV,V,VIramp,VIshift,VII,initRamp,
      shift,block,clip,D,Ramp,U,crowded,cand,cap,Nat.max_def]
    by_cases hi0 : i=0
    · subst i
      simp only [Nat.zero_sub, Nat.sub_zero, Nat.add_zero, Nat.zero_add, true_or, and_true]
      split_ifs <;> (try simp_all only [true_and,false_or,and_false,or_false]) <;> omega
    · have hip : i-1<2*r := by omega
      simp only [hi,hip,if_true,hi0,false_or,true_and]
      split_ifs <;> (try simp_all only [true_and,false_or,and_false,or_false]) <;> omega


#print axioms Lee.VIramp_step
#print axioms Lee.VIshift_begin
#print axioms Lee.VIshift_step

end Lee
