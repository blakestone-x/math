import MomentInterpolation
noncomputable section
namespace MeyerSign
open scoped BigOperators Classical
variable {P I : Type*} [Fintype P] [Fintype I]

def linearSign (s : P→I→ℝ) (v : I→ℝ) (p : P) := ∑ i,v i*s p i

theorem second_moment (s : P→I→ℝ) (hs:∀p i,s p i^2=1)
    (ho:ProductOrthogonal s) (v : I→ℝ) :
    (∑ p,linearSign s v p^2)=(Fintype.card P:ℝ)*(∑ i,v i^2) := by
  classical
  have he (p:P) : linearSign s v p^2=
      ∑ i: I,∑ j:I,(v i*v j)*(s p i*s p j) := by
    unfold linearSign
    rw [pow_two,Finset.sum_mul]
    simp_rw [Finset.mul_sum]
    apply Finset.sum_congr rfl; intro i _; apply Finset.sum_congr rfl; intro j _; ring
  simp_rw [he]
  rw [Finset.sum_comm]
  calc
    _ = ∑ i:I,∑ j:I, (v i*v j)*(if i=j then (Fintype.card P:ℝ) else 0) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro j _
      rw [← Finset.mul_sum,sum_sign_pair s hs ho]
    _ = _ := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      simp [mul_ite,pow_two,mul_comm,mul_assoc]

theorem quadruple_sum_expansion (f : I→ℝ) :
    (∑ i,f i)^4=∑ i,∑ j,∑ k,∑ l,f i*f j*f k*f l := by
  rw [pow_succ,pow_succ,pow_succ,pow_one]
  simp_rw [Finset.sum_mul,Finset.mul_sum,Finset.sum_mul]
  apply Finset.sum_congr rfl; intro i _
  apply Finset.sum_congr rfl; intro j _
  apply Finset.sum_congr rfl; intro k _
  apply Finset.sum_congr rfl; intro l _
  ring

theorem fourth_pairing_sum (v : I→ℝ) :
    (∑ i:I,∑ j:I,∑ k:I,∑ l:I,v i*v j*v k*v l*pairingCoeff i j k l)=
      3*(∑ i,v i^2)^2-2*∑ i,v i^4 := by
  classical
  let S : ℝ:=∑ i,v i^2
  have h1 : (∑ i:I,∑ j:I,∑ k:I,∑ l:I,v i*v j*v k*v l*(if i=j ∧ k=l then 1 else 0))=S^2 := by
    have h (i j k : I) :
        (∑ l:I,v i*v j*v k*v l*(if i=j ∧ k=l then 1 else 0))=
        if i=j then v i*v j*v k^2 else 0 := by
      by_cases hij:i=j
      · simp [hij,mul_ite,pow_two,mul_assoc]
      · simp [hij]
    simp_rw [h]
    have hh (i j : I) : (∑ k:I,if i=j then v i*v j*v k^2 else 0)=
        if i=j then v i*v j*S else 0 := by
      by_cases hij:i=j
      · simp [hij,S,Finset.mul_sum]
      · simp [hij]
    simp_rw [hh]
    simp [S,pow_two,mul_assoc]
    simp_rw [← mul_assoc,← Finset.sum_mul]
  have h2 : (∑ i:I,∑ j:I,∑ k:I,∑ l:I,v i*v j*v k*v l*(if i=k ∧ j=l then 1 else 0))=S^2 := by
    rw [← h1]
    apply Finset.sum_congr rfl; intro i _
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro j _
    apply Finset.sum_congr rfl; intro k _
    apply Finset.sum_congr rfl; intro l _
    ring
  have h3 : (∑ i:I,∑ j:I,∑ k:I,∑ l:I,v i*v j*v k*v l*(if i=l ∧ j=k then 1 else 0))=S^2 := by
    have h (i j k : I) :
        (∑ l:I,v i*v j*v k*v l*(if i=l ∧ j=k then 1 else 0))=
        if j=k then v i*v j*v k*v i else 0 := by
      by_cases hjk:j=k
      · simp [hjk,mul_ite]
      · simp [hjk]
    simp_rw [h]
    have hh (i j : I) : (∑ k:I,if j=k then v i*v j*v k*v i else 0)=v i^2*v j^2 := by
      simp
      ring
    simp_rw [hh,← Finset.mul_sum,← Finset.sum_mul]
    rw [pow_two]
  have h4 : (∑ i:I,∑ j:I,∑ k:I,∑ l:I,v i*v j*v k*v l*(if i=j ∧ j=k ∧ k=l then 2 else 0))=
      2*∑ i,v i^4 := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    simp [ite_and,mul_ite,pow_succ,mul_assoc,mul_left_comm,mul_comm]
  unfold pairingCoeff
  simp only [mul_sub,mul_add,Finset.sum_sub_distrib,Finset.sum_add_distrib]
  rw [h1,h2,h3,h4]
  change S^2+S^2+S^2-2*∑ i,v i^4=3*S^2-2*∑ i,v i^4
  ring

theorem fourth_moment (s : P→I→ℝ) (hs:∀p i,s p i^2=1) (ho:ProductOrthogonal s) (v : I→ℝ) :
    (∑ p,linearSign s v p^4)=(Fintype.card P:ℝ)*(3*(∑ i,v i^2)^2-2*∑ i,v i^4) := by
  classical
  unfold linearSign
  simp_rw [quadruple_sum_expansion]
  calc
    _ = ∑ i:I,∑ j:I,∑ k:I,∑ l:I,∑ p:P,
        (v i*v j*v k*v l)*(s p i*s p j*s p k*s p l) := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl; intro i _
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl; intro j _
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl; intro k _
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl; intro l _
      apply Finset.sum_congr rfl; intro p _
      ring
    _ = _ := by
      simp_rw [← Finset.mul_sum,sum_sign_four s hs ho]
      rw [← fourth_pairing_sum v]
      simp_rw [Finset.mul_sum]
      apply Finset.sum_congr rfl; intro i _
      apply Finset.sum_congr rfl; intro j _
      apply Finset.sum_congr rfl; intro k _
      apply Finset.sum_congr rfl; intro l _
      ring

theorem linearSign_absolute_mean_lower [Nonempty P] (s : P→I→ℝ) (hs:∀p i,s p i^2=1)
    (ho:ProductOrthogonal s) (v : I→ℝ) (hv:(∑ i,v i^2)=1) :
    1/Real.sqrt 3≤(∑ p,|linearSign s v p|)/(Fintype.card P:ℝ) := by
  apply abs_l1_lower_from_second_fourth
  · rw [second_moment s hs ho v,hv,mul_one]
  · rw [fourth_moment s hs ho v,hv]
    have hsum : 0≤∑ i,v i^4 := Finset.sum_nonneg (fun i _=>by positivity)
    have hN : 0≤(Fintype.card P:ℝ):=by positivity
    nlinarith

end MeyerSign

#print axioms MeyerSign.linearSign
#print axioms MeyerSign.second_moment
#print axioms MeyerSign.quadruple_sum_expansion
#print axioms MeyerSign.fourth_pairing_sum
#print axioms MeyerSign.fourth_moment
#print axioms MeyerSign.linearSign_absolute_mean_lower
