import Lee.Core
namespace Lee
set_option maxHeartbeats 0
set_option maxRecDepth 4096
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

theorem VI_end (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    VIshift r b h (b-r+1-h) = VII r b h 0 := by
  funext i
  simp only [VIshift,VIramp,VII,shift,block,clip,D,Ramp]
  split_ifs <;> omega

theorem VII_step (r b h j : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1)
    (hj : j < r-1) :
    row (2*r) (cap r b h) (VII r b h j) = VII r b h (j+1) := by
  apply row_eq
  · intro i hi; simp [VII,block,clip,show ¬i<2*r by omega]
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

theorem VII_end (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    row (2*r) (cap r b h) (VII r b h (r-1)) = initRamp r 0 := by
  apply row_eq
  · intro i hi; simp [initRamp,clip,show ¬i<2*r by omega]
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

#print axioms Lee.VI_end
#print axioms Lee.VII_step
#print axioms Lee.VII_end

end Lee
