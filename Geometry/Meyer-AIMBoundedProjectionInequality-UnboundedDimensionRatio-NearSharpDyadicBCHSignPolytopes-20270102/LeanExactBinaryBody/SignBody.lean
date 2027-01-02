import CodeImage
noncomputable section
namespace MeyerSign
open scoped BigOperators Classical
variable {P I : Type*} [Fintype P] [Fintype I] [Nonempty P] [Nonempty I]

def signBody (s : P→I→ℝ) : Set (I→ℝ) :=
    {z | ∀p,linearSign s z p≤Real.sqrt (Fintype.card I:ℝ)}

theorem abs_le_sqrt_of_sq_le (x n : ℝ) (hn:0≤n) (h:x^2≤n) : |x|≤Real.sqrt n := by
  apply (sq_le_sq₀ (abs_nonneg _) (Real.sqrt_nonneg _)).mp
  rw [sq_abs,Real.sq_sqrt hn]
  exact h

omit [Fintype P] [Nonempty P] in
theorem signBody_inner_ball (s : P→I→ℝ) (hs:∀p i,s p i^2=1)
    (z : I→ℝ) (hz:∑i,z i^2≤1) : z∈signBody s := by
  intro p
  have hh:=Finset.sum_mul_sq_le_sq_mul_sq Finset.univ z (s p)
  simp_rw [hs,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one] at hh
  have hN : 0≤(Fintype.card I:ℝ):=by positivity
  have hsq : linearSign s z p^2≤(Fintype.card I:ℝ):=
    hh.trans (by simpa using mul_le_mul_of_nonneg_right hz hN)
  exact (le_abs_self _).trans (abs_le_sqrt_of_sq_le _ _ hN hsq)

omit [Fintype P] [Nonempty P] [Nonempty I] in
theorem signBody_abs_bound (s : P→I→ℝ) (hneg:∀p,∃q,∀i,s q i= -s p i)
    (z : I→ℝ) (hz:z∈signBody s) (p : P) :
    |linearSign s z p|≤Real.sqrt (Fintype.card I:ℝ) := by
  obtain ⟨q,hq⟩:=hneg p
  have h:=hz q
  have he : linearSign s z q= -linearSign s z p := by
    unfold linearSign
    simp_rw [hq,mul_neg,Finset.sum_neg_distrib]
  rw [he] at h
  exact abs_le.mpr ⟨by linarith,hz p⟩

theorem signBody_outer_ball (s : P→I→ℝ) (hs:∀p i,s p i^2=1)
    (ho:ProductOrthogonal s) (hneg:∀p,∃q,∀i,s q i= -s p i)
    (z : I→ℝ) (hz:z∈signBody s) : (∑i,z i^2)≤(Fintype.card I:ℝ) := by
  have hb (p : P) : linearSign s z p^2≤(Fintype.card I:ℝ) := by
    have h:= (sq_le_sq₀ (abs_nonneg _) (Real.sqrt_nonneg _)).mpr (signBody_abs_bound s hneg z hz p)
    rw [sq_abs,Real.sq_sqrt (by positivity)] at h
    exact h
  have h: (∑p,linearSign s z p^2)≤ ∑p:P,(Fintype.card I:ℝ):=
    Finset.sum_le_sum (fun p _=>hb p)
  rw [second_moment s hs ho,Finset.sum_const,Finset.card_univ,nsmul_eq_mul] at h
  exact (mul_le_mul_iff_of_pos_left (by exact_mod_cast Fintype.card_pos : (0:ℝ)<Fintype.card P)).mp h

omit [Fintype P] [Nonempty P] [Nonempty I] in
theorem signBody_centrally_symmetric (s : P→I→ℝ) (hneg:∀p,∃q,∀i,s q i= -s p i)
    (z : I→ℝ) (hz:z∈signBody s) : -z∈signBody s := by
  intro p
  obtain ⟨q,hq⟩:=hneg p
  have h:=hz q
  change linearSign s (-z) p≤_
  have he : linearSign s (-z) p=linearSign s z q := by
    unfold linearSign
    simp [hq,neg_mul,mul_neg]
  rw [he]
  exact h

def unitNormal (s : P→I→ℝ) (p : P) (i : I) : ℝ :=
    s p i/Real.sqrt (Fintype.card I:ℝ)

omit [Fintype P] [Nonempty P] in
theorem unitNormal_sq (s : P→I→ℝ) (hs:∀p i,s p i^2=1) (p : P) :
    (∑ i,unitNormal s p i^2)=1 := by
  have hN : 0<(Fintype.card I:ℝ):=by exact_mod_cast Fintype.card_pos
  simp [unitNormal,div_pow,hs,Real.sq_sqrt hN.le,hN.ne']

omit [Fintype P] [Nonempty P] in
theorem unitNormal_mem (s : P→I→ℝ) (hs:∀p i,s p i^2=1) (p : P) :
    unitNormal s p∈signBody s := signBody_inner_ball s hs _ (unitNormal_sq s hs p).le

omit [Fintype P] [Nonempty P] in
theorem unitNormal_own_support (s : P→I→ℝ) (hs:∀p i,s p i^2=1) (p : P) :
    linearSign s (unitNormal s p) p=Real.sqrt (Fintype.card I:ℝ) := by
  have hN : 0<(Fintype.card I:ℝ):=by exact_mod_cast Fintype.card_pos
  have he (i : I) : unitNormal s p i*s p i=1/Real.sqrt (Fintype.card I:ℝ) := by
    unfold unitNormal
    rw [div_mul_eq_mul_div,← pow_two,hs]
  unfold linearSign
  simp_rw [he]
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one_div]
  apply (div_eq_iff (Real.sqrt_pos.2 hN).ne').mpr
  rw [Real.mul_self_sqrt hN.le]

omit [Fintype P] [Nonempty P] in
theorem unitNormal_strict_other (s : P→I→ℝ) (hs:∀p i,s p i^2=1)
    (hinj:Function.Injective s) (p q : P) (hne:p≠q) :
    linearSign s (unitNormal s p) q<Real.sqrt (Fintype.card I:ℝ) := by
  classical
  have hN : 0<(Fintype.card I:ℝ):=by exact_mod_cast Fintype.card_pos
  have he : ∃i,s p i≠s q i := by
    by_contra! h
    exact hne (hinj (funext h))
  obtain ⟨i,hi⟩:=he
  have hpair (j:I) : s p j*s q j≤1 := by
    by_cases h:s p j=s q j
    · rw [h,← pow_two,hs]
    · rw [sign_same_or_neg (hs p j) (hs q j) h]
      norm_num
  have hp : (∑j,s p j*s q j)<∑ j:I,(1:ℝ) := by
    apply Finset.sum_lt_sum (fun j _=>hpair j)
    refine ⟨i,Finset.mem_univ _,?_⟩
    rw [sign_same_or_neg (hs p i) (hs q i) hi]
    norm_num
  simp at hp
  have hform : linearSign s (unitNormal s p) q=
      (∑j,s p j*s q j)/Real.sqrt (Fintype.card I:ℝ) := by
    unfold linearSign unitNormal
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    rw [div_mul_eq_mul_div]
  rw [hform,div_lt_iff₀ (Real.sqrt_pos.2 hN),Real.mul_self_sqrt hN.le]
  exact hp

end MeyerSign

#print axioms MeyerSign.signBody
#print axioms MeyerSign.abs_le_sqrt_of_sq_le
#print axioms MeyerSign.signBody_inner_ball
#print axioms MeyerSign.signBody_abs_bound
#print axioms MeyerSign.signBody_outer_ball
#print axioms MeyerSign.signBody_centrally_symmetric
#print axioms MeyerSign.unitNormal
#print axioms MeyerSign.unitNormal_sq
#print axioms MeyerSign.unitNormal_mem
#print axioms MeyerSign.unitNormal_own_support
#print axioms MeyerSign.unitNormal_strict_other
