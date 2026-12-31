import Lee.Core
namespace Lee
set_option maxHeartbeats 0
set_option maxRecDepth 4096
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

theorem Ishift_step (r b h j : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1)
    (hj : j < b-r+1) :
    row (2*r) (cap r b h) (Ishift r j) = Ishift r (j+1) := by
  apply row_eq
  · intro i hi; simp [Ishift,shift,clip,show ¬i<2*r by omega]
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

theorem I_end (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) :
    Ishift r (b-r+1) = II r b 0 := by
  funext i
  simp only [Ishift,II,shift,initRamp,block,clip,D,Ramp,U]
  split_ifs <;> omega

theorem I_begin (r : ℕ) : initRamp r (2*r-1) = Ishift r 0 := by
  funext i
  simp [Ishift,shift,initRamp,clip] <;> omega

theorem II_step (r b h j : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1)
    (hj : j < r-1-h) :
    row (2*r) (cap r b h) (II r b j) = II r b (j+1) := by
  apply row_eq
  · intro i hi; simp [II,block,clip,show ¬i<2*r by omega]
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


#print axioms Lee.Ishift_step
#print axioms Lee.I_end
#print axioms Lee.I_begin
#print axioms Lee.II_step

end Lee
