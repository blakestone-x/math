import ParityCode
namespace QRAC
open Matrix
open scoped BigOperators
theorem highP_gap (p T : ℝ) (hp:3/4<p) (hp1:p<1)
    (hT:0<T) (hsmall:1/T<(1-p)^2/4)
    (hsqrt:1/(4*Real.sqrt T)<(1-p)^2/4) :
    p<1-1/T ∧
    ((1-1/T-p)/(1-1/T-3/4))*(1/2-1/(4*Real.sqrt T))>2*p*(1-p) := by
  let e:=1-p
  let a:=1/T
  let b:=1/(4*Real.sqrt T)
  have he : 0<e := by dsimp [e]; linarith
  have he1 : e<1/4 := by dsimp [e]; linarith
  have ha : 0<a := by dsimp [a]; positivity
  have hb : 0<b := by dsimp [b]; positivity
  have ha' : a<e^2/4 := hsmall
  have hb' : b<e^2/4 := hsqrt
  have he2 : e^2<e := by nlinarith [mul_pos he (show 0<1-e by linarith)]
  have hae : a<e := by linarith
  have had : a<1/4 := by linarith
  have hbq : 0<1/2-b := by linarith
  constructor
  · change p<1-a; dsimp [e] at hae; linarith
  · have hn : 1-1/T-p=e-a := by dsimp [e,a]; ring
    rw [hn]
    change ((e-a)/(1-a-3/4))*(1/2-b)>2*p*e
    have hden:0<1-a-3/4 := by linarith
    have hw : 4*(e-a)≤(e-a)/(1-a-3/4) := by
      apply (le_div_iff₀ hden).2
      nlinarith [mul_nonneg ha.le (sub_nonneg.mpr hae.le)]
    have hprod := mul_le_mul_of_nonneg_right hw hbq.le
    have hbe : e*b≤b := by nlinarith [mul_nonneg hb.le (show 0≤1-e by linarith)]
    have hab : 0≤a*b := mul_nonneg ha.le hb.le
    have hpe : p*e=e-e^2 := by dsimp [e]; ring
    nlinarith

theorem exists_large_dimension (p : ℝ) (hp:3/4<p) (hp1:p<1) :
    ∃ t:ℕ,4≤t ∧ p<1-1/(t+1:ℝ) ∧
       ((1-1/(t+1:ℝ)-p)/(1-1/(t+1:ℝ)-3/4))*
          (1/2-1/(4*Real.sqrt (t+1:ℝ)))>2*p*(1-p) := by
  let e:=1-p
  have he : 0<e := by dsimp [e]; linarith
  let z:=4/e^2
  have hz:0<z := by dsimp [z]; positivity
  obtain ⟨t,ht⟩:=exists_nat_gt (max 4 (max z (z^2)))
  have ht4 : (4:ℝ)<t := (le_max_left _ _).trans_lt ht
  have htz : z<t := ((le_max_left _ _).trans (le_max_right _ _)).trans_lt ht
  have htz2 : z^2<t := ((le_max_right _ _).trans (le_max_right _ _)).trans_lt ht
  have hT : 0<(t:ℝ)+1 := by positivity
  have hsmall : 1/((t:ℝ)+1)<e^2/4 := by
    apply (div_lt_iff₀ hT).2
    have hmul := mul_lt_mul_of_pos_right (show z<(t:ℝ)+1 by linarith) (show 0<e^2/4 by positivity)
    have hzmul:z*(e^2/4)=1 := by dsimp [z]; field_simp
    rw [hzmul] at hmul
    simpa [mul_comm] using hmul
  have hsq: z<Real.sqrt ((t:ℝ)+1) := by
    have h := Real.sq_sqrt hT.le
    by_contra! hn
    have hh := mul_self_le_mul_self (Real.sqrt_nonneg _) hn
    nlinarith
  have hsqrt:1/(4*Real.sqrt ((t:ℝ)+1))<e^2/4 := by
    apply (div_lt_iff₀ (by positivity : 0<4*Real.sqrt ((t:ℝ)+1))).2
    have hmul:=mul_lt_mul_of_pos_right hsq (show 0<e^2/4 by positivity)
    have hzmul:z*(e^2/4)=1 := by dsimp [z]; field_simp
    rw [hzmul] at hmul
    nlinarith
  refine ⟨t,by exact_mod_cast ht4.le,?_⟩
  exact highP_gap p (t+1) hp hp1 hT hsmall hsqrt

theorem compressed_highP_from_prior
    (p:ℝ) (hp:3/4<p) (hp1:p<1)
    (prior:∀ t:ℕ,4≤t→∃ (D:Type) (_:Fintype D) (_:DecidableEq D),
      ∃ A:Code D (Fin (t+1)),Fintype.card D≤2^t ∧ SeparateSuccess A (3/4) ∧
        Obstruction A (1/2-1/(4*Real.sqrt (t+1:ℝ)))) :
    ∃ (t:ℕ) (D:Type) (_:Fintype D) (_:DecidableEq D),
      ∃ C:Code D (Fin (t+1)⊕Fin (t+1)),
        Fintype.card D≤2^(2*t+1) ∧ SeparateSuccess C p ∧
          ∀ Q:POVM D (Word (Fin (t+1)⊕Fin (t+1))),∃ x i, wordError C Q x i>2*p*(1-p) := by
  obtain ⟨t,ht,hp₁,hgap⟩:=exists_large_dimension p hp hp1
  obtain ⟨D,instD,decD,A,hD,hA,hO⟩:=prior t ht
  let B : Code (EvenWords (Fin (t+1))) (Fin (t+1)):=parityCode
  have hB : SeparateSuccess B (1-1/(t+1:ℝ)) := by
    simpa using (parity_separate (I:=Fin (t+1)))
  have hAA := tensor_code_separate A A (3/4) hA hA
  have hBB := tensor_code_separate B B (1-1/(t+1:ℝ)) hB hB
  have hOO := tensor_code_obstruction A A _ hO
  obtain ⟨C,hC,hQ⟩:=strict_refutation_of_mixture (tensorCode A A) (tensorCode B B) p _ _ hp hp₁ hAA hBB hOO hgap
  refine ⟨t,_,inferInstance,inferInstance,C,?_,hC,hQ⟩
  rw [Fintype.card_sum,Fintype.card_prod,Fintype.card_prod,parity_dimension]
  have hm := Nat.mul_le_mul hD hD
  rw [pow_add,pow_one,show 2*t=t+t by omega,pow_add]
  omega
end QRAC

#print axioms QRAC.highP_gap
#print axioms QRAC.exists_large_dimension
#print axioms QRAC.compressed_highP_from_prior
