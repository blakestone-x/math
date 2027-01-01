import Layer
namespace ChanPakGap
open scoped BigOperators
variable {ι:Type*} [Fintype ι] [LinearOrder ι]

omit [LinearOrder ι] in
theorem covariance_double (w p f:ι→ℚ):
    (∑i:ι,∑j:ι,w i*w j*(f i-f j)*(p i-p j)) =
      2*((∑i,w i)*(∑i,w i*f i*p i)-(∑i,w i*f i)*(∑i,w i*p i)) := by
  have h (i j:ι):
      w i*w j*(f i-f j)*(p i-p j)=
        (w i*f i*p i)*w j+(w i)*(w j*f j*p j)-
        (w i*f i)*(w j*p j)-(w i*p i)*(w j*f j):=by ring
  simp_rw [h,Finset.sum_sub_distrib,Finset.sum_add_distrib,←Finset.mul_sum,←Finset.sum_mul]
  ring

theorem weighted_antitone_reweight (w p f:ι→ℚ)
    (hw:∀i,0≤w i) (hp:Antitone p) (hf:Monotone f):
    (∑i,w i)*(∑i,w i*f i*p i)≤(∑i,w i*f i)*(∑i,w i*p i) := by
  have H:(∑i:ι,∑j:ι,w i*w j*(f i-f j)*(p i-p j))≤0 := by
    apply Finset.sum_nonpos
    intro i _
    apply Finset.sum_nonpos
    intro j _
    have H₁:0≤w i*w j:=mul_nonneg (hw i) (hw j)
    rcases le_total i j with hij|hji
    · have Hf:=sub_nonpos.mpr (hf hij)
      have Hp:=sub_nonneg.mpr (hp hij)
      exact mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos H₁ Hf) Hp
    · have Hf:=sub_nonneg.mpr (hf hji)
      have Hp:=sub_nonpos.mpr (hp hji)
      exact mul_nonpos_of_nonneg_of_nonpos (mul_nonneg H₁ Hf) Hp
  rw [covariance_double] at H
  linarith

theorem strict_reweight (w p f:ι→ℚ)
    (hw:∀i,0≤w i) (hp:Antitone p) (hf:Monotone f)
    (i j:ι) (hi:0<w i) (hj:0<w j) (hfij:f i<f j) (hpij:p j<p i):
    (∑i,w i)*(∑i,w i*f i*p i)<(∑i,w i*f i)*(∑i,w i*p i) := by
  have Hle (x y:ι):w x*w y*(f x-f y)*(p x-p y)≤0 := by
    have H₁:0≤w x*w y:=mul_nonneg (hw x) (hw y)
    rcases le_total x y with hxy|hyx
    · exact mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos H₁ (sub_nonpos.mpr (hf hxy))) (sub_nonneg.mpr (hp hxy))
    · exact mul_nonpos_of_nonneg_of_nonpos (mul_nonneg H₁ (sub_nonneg.mpr (hf hyx))) (sub_nonpos.mpr (hp hyx))
  have Hstrict:w i*w j*(f i-f j)*(p i-p j)<0 :=
    mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (mul_pos hi hj) (sub_neg.mpr hfij)) (sub_pos.mpr hpij)
  have Hj:(∑y:ι,w i*w y*(f i-f y)*(p i-p y))<0:=by
    exact Finset.sum_neg' (fun x _=>Hle i x) ⟨j,Finset.mem_univ _,Hstrict⟩
  have H:(∑x:ι,∑y:ι,w x*w y*(f x-f y)*(p x-p y))<0:=by
    exact Finset.sum_neg' (fun x _=>Finset.sum_nonpos (fun y _=>Hle x y)) ⟨i,Finset.mem_univ _,Hj⟩
  rw [covariance_double] at H
  linarith
end ChanPakGap
#print axioms ChanPakGap.covariance_double
#print axioms ChanPakGap.weighted_antitone_reweight
#print axioms ChanPakGap.strict_reweight
