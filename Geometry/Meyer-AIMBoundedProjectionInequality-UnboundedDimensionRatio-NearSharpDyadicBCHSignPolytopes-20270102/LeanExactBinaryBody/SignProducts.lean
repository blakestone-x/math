import JointAssignments
noncomputable section
namespace MeyerSign
open scoped BigOperators Classical
variable {P I : Type*} [Fintype P] [Fintype I]

omit [Fintype I] in
theorem sum_sign_pair (s : P→I→ℝ) (hs:∀p i,s p i^2=1)
    (ho:ProductOrthogonal s) (i j : I) :
    (∑ p,s p i*s p j)=if i=j then (Fintype.card P:ℝ) else 0 := by
  classical
  by_cases hij:i=j
  · subst j
    simp_rw [← pow_two,hs]
    simp
  · rw [if_neg hij]
    have hh:=ho {i,j} (by simp) (Finset.card_le_two.trans (by decide))
    simpa [Finset.prod_insert,Finset.prod_singleton,hij] using hh

omit [Fintype I] in
theorem sum_sign_four_distinct (s : P→I→ℝ) (ho:ProductOrthogonal s)
    (i j k l : I) (hij:i≠j) (hik:i≠k) (hil:i≠l) (hjk:j≠k) (hjl:j≠l) (hkl:k≠l) :
    (∑ p,s p i*s p j*s p k*s p l)=0 := by
  classical
  have hh:=ho {i,j,k,l} (by simp) Finset.card_le_four
  simp [Finset.prod_insert,Finset.prod_singleton,hij,hik,hil,hjk,hjl,hkl] at hh
  simpa [mul_assoc] using hh

def pairingCoeff (i j k l : I) : ℝ :=
    (if i=j ∧ k=l then 1 else 0)+(if i=k ∧ j=l then 1 else 0)+
    (if i=l ∧ j=k then 1 else 0)-(if i=j ∧ j=k ∧ k=l then 2 else 0)

omit [Fintype I] in
theorem sum_sign_pair_left (s : P→I→ℝ) (hs:∀p i,s p i^2=1)
    (i j k : I) : (∑ p,s p i*s p i*s p j*s p k)=∑ p,s p j*s p k := by
  apply Finset.sum_congr rfl
  intro p _
  rw [← pow_two,hs,one_mul]

omit [Fintype I] in
theorem sum_sign_four (s : P→I→ℝ) (hs:∀p i,s p i^2=1)
    (ho:ProductOrthogonal s) (i j k l : I) :
    (∑ p,s p i*s p j*s p k*s p l)=(Fintype.card P:ℝ)*pairingCoeff i j k l := by
  classical
  by_cases hij:i=j
  · subst j
    rw [sum_sign_pair_left s hs,sum_sign_pair s hs ho]
    by_cases hkl:k=l
    · subst l
      by_cases hik:i=k
      · subst k; norm_num [pairingCoeff]
      · simp [pairingCoeff,hik]
    · by_cases hik:i=k
      · subst k; simp [pairingCoeff,hkl]
      · by_cases hil:i=l
        · subst l; simp [pairingCoeff,hik,hkl]
        · simp [pairingCoeff,hik,hil,hkl]
  · by_cases hik:i=k
    · subst k
      have hh : (∑ p,s p i*s p j*s p i*s p l)=∑ p,s p i*s p i*s p j*s p l := by
        apply Finset.sum_congr rfl; intro p _; ring
      rw [hh,sum_sign_pair_left s hs,sum_sign_pair s hs ho]
      by_cases hjl:j=l
      · subst l; simp [pairingCoeff,hij]
      · simp [pairingCoeff,hij,hjl,Ne.symm hij]
    · by_cases hil:i=l
      · subst l
        have hh : (∑ p,s p i*s p j*s p k*s p i)=∑ p,s p i*s p i*s p j*s p k := by
          apply Finset.sum_congr rfl; intro p _; ring
        rw [hh,sum_sign_pair_left s hs,sum_sign_pair s hs ho]
        by_cases hjk:j=k
        · subst k; simp [pairingCoeff,hij,Ne.symm hij]
        · simp [pairingCoeff,hij,hik,hjk]
      · by_cases hjk:j=k
        · subst k
          have hh : (∑ p,s p i*s p j*s p j*s p l)=∑ p,s p j*s p j*s p i*s p l := by
            apply Finset.sum_congr rfl; intro p _; ring
          rw [hh,sum_sign_pair_left s hs,sum_sign_pair s hs ho]
          simp [pairingCoeff,hij,hil]
        · by_cases hjl:j=l
          · subst l
            have hh : (∑ p,s p i*s p j*s p k*s p j)=∑ p,s p j*s p j*s p i*s p k := by
              apply Finset.sum_congr rfl; intro p _; ring
            rw [hh,sum_sign_pair_left s hs,sum_sign_pair s hs ho]
            simp [pairingCoeff,hij,hik]
          · by_cases hkl:k=l
            · subst l
              have hh : (∑ p,s p i*s p j*s p k*s p k)=∑ p,s p k*s p k*s p i*s p j := by
                apply Finset.sum_congr rfl; intro p _; ring
              rw [hh,sum_sign_pair_left s hs,sum_sign_pair s hs ho]
              simp [pairingCoeff,hij,hik]
            · rw [sum_sign_four_distinct s ho i j k l hij hik hil hjk hjl hkl]
              simp [pairingCoeff,hij,hik,hil]

end MeyerSign

#print axioms MeyerSign.sum_sign_pair
#print axioms MeyerSign.sum_sign_four_distinct
#print axioms MeyerSign.pairingCoeff
#print axioms MeyerSign.sum_sign_pair_left
#print axioms MeyerSign.sum_sign_four
