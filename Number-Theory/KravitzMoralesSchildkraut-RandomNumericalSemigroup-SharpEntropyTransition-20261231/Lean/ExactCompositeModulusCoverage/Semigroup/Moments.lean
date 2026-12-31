import Semigroup.GoodPairs
open scoped BigOperators
namespace SemigroupCover
set_option linter.unusedSectionVars false
variable {q : ℕ} [NeZero q] {I : Type*} [Fintype I] [DecidableEq I]

noncomputable def indicator (P : Prop) : ℝ := by classical exact if P then 1 else 0

theorem indicator_nonneg (P : Prop) : 0 ≤ indicator P := by classical unfold indicator; split <;> norm_num

theorem indicator_mul (P Q : Prop) : indicator P*indicator Q=indicator (P∧Q) := by
  classical
  by_cases hP:P <;> by_cases hQ:Q <;> simp [indicator,hP,hQ]

theorem sum_indicator {A : Type*} [Fintype A] (P : A→Prop) :
    ∑ a,indicator (P a) = (Nat.card {a // P a}:ℝ) := by
  classical
  rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
  rw [Finset.card_filter]
  push_cast
  apply Finset.sum_congr rfl
  intro a ha
  by_cases h : P a <;> simp [indicator,h]

noncomputable def avg (f : (I→ZMod q)→ℝ) : ℝ :=
  (∑ X,f X)/(q:ℝ)^(Fintype.card I)

theorem modulus_pos : 0<(q:ℝ) := by exact_mod_cast (Nat.pos_of_ne_zero (NeZero.ne q))

theorem avg_mono (f g : (I→ZMod q)→ℝ) (h : ∀ X,f X≤g X) : avg f≤avg g :=
  div_le_div_of_nonneg_right (Finset.sum_le_sum (fun X _=>h X))
    (pow_nonneg modulus_pos.le _)

theorem avg_add (f g : (I→ZMod q)→ℝ) : avg (fun X=>f X+g X)=avg f+avg g := by
  unfold avg; rw [Finset.sum_add_distrib,add_div]

theorem avg_smul (a : ℝ) (f : (I→ZMod q)→ℝ) : avg (fun X=>a*f X)=a*avg f := by
  unfold avg; rw [←Finset.mul_sum]; ring

theorem avg_const (a : ℝ) : avg (q:=q) (I:=I) (fun _=>a)=a := by
  unfold avg
  rw [Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  have hcard : Fintype.card (I→ZMod q)=q^Fintype.card I := by
    rw [Fintype.card_pi]
    simp [←Nat.card_eq_fintype_card,Nat.card_zmod]
  rw [hcard,Nat.cast_pow]
  field_simp [ne_of_gt (modulus_pos (q:=q))]

theorem avg_sum {A : Type*} (S : Finset A) (f : A→(I→ZMod q)→ℝ) :
    avg (fun X=>∑ a∈S,f a X)=∑ a∈S,avg (f a) := by
  unfold avg
  rw [Finset.sum_comm,Finset.sum_div]

theorem avg_indicator (P : (I→ZMod q)→Prop) :
    avg (fun X=>indicator (P X))=(Nat.card {X //P X}:ℝ)/(q:ℝ)^(Fintype.card I) := by
  unfold avg; rw [sum_indicator]

def Good (w v : I→ℤ) : Prop :=
  ∃ i j,i≠j ∧ w i=1 ∧ w j=0 ∧ v i=0 ∧ v j=1

theorem marginal_prob (w : I→ℤ) (hunit : ∃ i,w i=1) (r : ZMod q)
    (hn : 1≤Fintype.card I) :
    avg (fun X=>indicator (residueSum w X=r))=1/(q:ℝ) := by
  obtain ⟨i,hi⟩:=hunit
  rw [avg_indicator,marginal_uniform_count w i hi r,Nat.cast_pow]
  have he : Fintype.card I=Fintype.card I-1+1 := by omega
  rw [he]
  simp only [Nat.add_sub_cancel,pow_add,pow_one]
  field_simp [ne_of_gt (modulus_pos (q:=q))]

theorem good_joint_prob (w v : I→ℤ) (hg : Good w v) (r s : ZMod q)
    (hn : 2≤Fintype.card I) :
    avg (fun X=>indicator (residueSum w X=r)*indicator (residueSum v X=s))=1/(q:ℝ)^2 := by
  obtain ⟨i,j,hij,hwi,hwj,hvi,hvj⟩:=hg
  simp_rw [indicator_mul]
  rw [avg_indicator,good_pair_uniform w v i j hij hwi hwj hvi hvj r s,Nat.cast_pow]
  have he : Fintype.card I=Fintype.card I-2+2 := by omega
  rw [he]
  simp only [Nat.add_sub_cancel,pow_add]
  field_simp [ne_of_gt (modulus_pos (q:=q))]

theorem bounded_joint_prob (w v : I→ℤ) (M : ℕ) (hneq : w≠v)
    (hsum : ∑ i,w i=∑ i,v i) (hpos : 0<∑ i,w i) (hunit : ∃ i,w i=1)
    (hw : ∀ i,0≤w i ∧ w i≤M) (hv : ∀ i,0≤v i ∧ v i≤M) (r s : ZMod q)
    (hn : 2≤Fintype.card I) :
    avg (fun X=>indicator (residueSum w X=r)*indicator (residueSum v X=s))≤(M:ℝ)^2/(q:ℝ)^2 := by
  simp_rw [indicator_mul]
  rw [avg_indicator]
  have h := distinct_profile_joint_bound w v M hneq hsum hpos hunit hw hv r s
  have h' : (Nat.card (JointFiber w v r s):ℝ)≤(q:ℝ)^(Fintype.card I-2)*(M:ℝ)^2 := by
    exact_mod_cast (by simpa [pow_two] using h)
  apply le_trans (div_le_div_of_nonneg_right h' (pow_nonneg (modulus_pos (q:=q)).le _))
  have he : Fintype.card I=Fintype.card I-2+2 := by omega
  rw [he]
  simp only [Nat.add_sub_cancel,pow_add]
  field_simp [ne_of_gt (modulus_pos (q:=q))]
  exact le_rfl

end SemigroupCover

#print axioms SemigroupCover.indicator
#print axioms SemigroupCover.indicator_nonneg
#print axioms SemigroupCover.indicator_mul
#print axioms SemigroupCover.sum_indicator
#print axioms SemigroupCover.avg
#print axioms SemigroupCover.modulus_pos
#print axioms SemigroupCover.avg_mono
#print axioms SemigroupCover.avg_add
#print axioms SemigroupCover.avg_smul
#print axioms SemigroupCover.avg_const
#print axioms SemigroupCover.avg_sum
#print axioms SemigroupCover.avg_indicator
#print axioms SemigroupCover.Good
#print axioms SemigroupCover.marginal_prob
#print axioms SemigroupCover.good_joint_prob
#print axioms SemigroupCover.bounded_joint_prob
