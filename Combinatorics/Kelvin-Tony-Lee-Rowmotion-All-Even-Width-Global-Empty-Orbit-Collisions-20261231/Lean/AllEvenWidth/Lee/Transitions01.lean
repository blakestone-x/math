import Lee.Core
namespace Lee
set_option maxHeartbeats 0
set_option maxRecDepth 4096
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

theorem II_end (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    row (2*r) (cap r b h) (II r b (r-1-h)) = IIIramp r b h 0 := by
  apply row_eq
  · intro i hi; simp [IIIramp,block,clip,show ¬i<2*r by omega]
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

theorem IIIramp_step (r b h t : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1)
    (ht : t < r-1) :
    row (2*r) (cap r b h) (IIIramp r b h t) = IIIramp r b h (t+1) := by
  apply row_eq
  · intro i hi; simp [IIIramp,block,clip,show ¬i<2*r by omega]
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

theorem IIIshift_begin (r b h : ℕ) :
    IIIramp r b h (r-1) = IIIshift r b h 0 := by
  funext i
  simp [IIIshift,IIIramp,shift,block,clip] <;> omega


#print axioms Lee.II_end
#print axioms Lee.IIIramp_step
#print axioms Lee.IIIshift_begin

end Lee
