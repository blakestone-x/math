import Mathlib
open Finset
open scoped BigOperators
set_option linter.unusedSectionVars false
namespace CM
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
abbrev Mat (ι : Type*) := ι→ι→ℝ
noncomputable def sizeR (ι : Type*) [Fintype ι] : ℝ := Fintype.card ι
def Symmetric (e : Mat ι) : Prop := ∀ i j,e i j=e j i
def ZeroDiag (e : Mat ι) : Prop := ∀ i,e i i=0
noncomputable def row (e : Mat ι) (i : ι) : ℝ := ∑ j,e i j
noncomputable def total (e : Mat ι) : ℝ := ∑ i,row e i
noncomputable def frob (e f : Mat ι) : ℝ := ∑ i,∑ j,e i j*f i j
noncomputable def corr (e : Mat ι) (i j : ι) : ℝ :=
    if i=j then 0 else (row e i+row e j)/(sizeR ι-2)-total e/((sizeR ι-1)*(sizeR ι-2))
noncomputable def centered (e : Mat ι) (i j : ι) : ℝ := e i j-corr e i j
theorem size_ge_four (hn : 4≤Fintype.card ι) : (4:ℝ)≤ sizeR ι := by
  unfold sizeR; exact_mod_cast hn
theorem sum_erase_add_univ (f : ι→ℝ) (i : ι) :
    (∑ j∈univ.erase i,f j)+f i=∑ j,f j :=
  Finset.sum_erase_add univ f (mem_univ i)
theorem row_corr (e : Mat ι) (hn : (2:ℝ)<sizeR ι) (i : ι) :
    row (corr e) i=row e i := by
  have h1 : sizeR ι-1≠0 := by linarith
  have h2 : sizeR ι-2≠0 := by linarith
  have he : (∑ j∈univ.erase i,row e j)=total e-row e i := by
    unfold total
    linarith [sum_erase_add_univ (row e) i]
  have hc : ((univ.erase i : Finset ι).card:ℝ)=sizeR ι-1 := by
    have hcard := card_erase_of_mem (mem_univ i)
    have hpos : 1≤Fintype.card ι := Fintype.card_pos_iff.mpr ⟨i⟩
    rw [hcard,card_univ,Nat.cast_sub hpos]
    simp [sizeR]
  unfold row at ⊢
  rw [←sum_erase_add_univ (corr e i) i]
  have hdiag : corr e i i=0 := by simp [corr]
  rw [hdiag,add_zero]
  have hsum : (∑ j∈univ.erase i,corr e i j)=∑ j∈univ.erase i,
      ((row e i+row e j)/(sizeR ι-2)-total e/((sizeR ι-1)*(sizeR ι-2))) := by
    apply Finset.sum_congr rfl
    intro j hj
    simp [corr,Ne.symm (mem_erase.mp hj).1]
  rw [hsum,Finset.sum_sub_distrib,←Finset.sum_div,Finset.sum_add_distrib,Finset.sum_const,Finset.sum_const, nsmul_eq_mul,nsmul_eq_mul,hc,he]
  change ((sizeR ι-1)*row e i+(total e-row e i))/(sizeR ι-2)-(sizeR ι-1)*(total e/((sizeR ι-1)*(sizeR ι-2)))=row e i
  field_simp [h1,h2]
  ring
theorem centered_zero_row (e : Mat ι) (hn : (2:ℝ)<sizeR ι) (i : ι) :
    row (centered e) i=0 := by
  unfold row centered
  rw [Finset.sum_sub_distrib]
  change row e i-row (corr e) i=0
  rw [row_corr e hn,sub_self]
theorem centered_zero_diag {e : Mat ι} (he : ZeroDiag e) : ZeroDiag (centered e) := by
  intro i
  simp [centered,corr,he i]
theorem centered_symmetric {e : Mat ι} (he : Symmetric e) : Symmetric (centered e) := by
  intro i j
  unfold centered corr
  by_cases h : i=j
  · simp [h]
  · rw [if_neg h,if_neg (Ne.symm h),he i j]
    ring
theorem frob_comm (e f : Mat ι) : frob e f=frob f e := by
  unfold frob
  apply Finset.sum_congr rfl; intro i _
  apply Finset.sum_congr rfl; intro j _
  ring
theorem frob_corr (e a : Mat ι) (ha : Symmetric a) (had : ZeroDiag a) :
    frob a (corr e)= 2*(∑ i,row a i*row e i)/(sizeR ι-2)-
      total a*total e/((sizeR ι-1)*(sizeR ι-2)) := by
  let n := sizeR ι
  have hex : ∀ i j,a i j*corr e i j=
      (a i j*row e i+a i j*row e j)/(n-2)-a i j*total e/((n-1)*(n-2)) := by
    intro i j
    by_cases h : i=j
    · subst j
      simp [had i,corr]
    · simp only [corr,if_neg h,n]
      ring
  unfold frob
  simp_rw [hex,Finset.sum_sub_distrib,←Finset.sum_div,Finset.sum_add_distrib]
  have hrow : (∑ i,∑ j,a i j*row e i)=∑ i,row a i*row e i := by
    apply Finset.sum_congr rfl; intro i _
    rw [←Finset.sum_mul]; rfl
  have hcol : (∑ i,∑ j,a i j*row e j)=∑ i,row a i*row e i := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro i _
    rw [←Finset.sum_mul]
    congr 1
    unfold row
    apply Finset.sum_congr rfl; intro j _
    exact ha j i
  have htotal : (∑ i,∑ j,a i j*total e)=total a*total e := by
    simp_rw [←Finset.sum_mul]
    rfl
  rw [hrow,hcol,htotal]
  ring
theorem centered_corr_orthogonal {e : Mat ι} (he : Symmetric e) (hed : ZeroDiag e) (hn : (2:ℝ)<sizeR ι) :
    frob (centered e) (corr e)=0 := by
  rw [frob_corr e (centered e) (centered_symmetric he) (centered_zero_diag hed)]
  simp [centered_zero_row e hn,total]
theorem centered_frob_sq {e : Mat ι} (he : Symmetric e) (hed : ZeroDiag e) (hn : (2:ℝ)<sizeR ι) :
    frob (centered e) (centered e)=frob e e-
      (2*(∑ i,(row e i)^2)/(sizeR ι-2)-(total e)^2/((sizeR ι-1)*(sizeR ι-2))) := by
  have horth := centered_corr_orthogonal he hed hn
  have h := frob_corr e e he hed
  have hsq : (∑ i,row e i*row e i)=∑ i,(row e i)^2 := by apply Finset.sum_congr rfl; intro i _; ring
  rw [hsq,show total e*total e=(total e)^2 by ring] at h
  have h1 : frob (centered e) (centered e)=frob (centered e) e-frob (centered e) (corr e) := by
    unfold frob
    rw [←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl; intro i _
    rw [←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl; intro j _
    unfold centered
    ring
  have h2 : frob (centered e) e=frob e e-frob e (corr e) := by
    unfold frob
    rw [←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl; intro i _
    rw [←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl; intro j _
    unfold centered
    ring
  rw [h1,h2,horth,h,sub_zero]
noncomputable def rankOne (b : ι→ℝ) (i j : ι) : ℝ := if i=j then 0 else b i*b j
noncomputable def S2 (b : ι→ℝ) : ℝ := ∑ i,(b i)^2
noncomputable def S4 (b : ι→ℝ) : ℝ := ∑ i,(b i)^4
theorem rankOne_symm (b : ι→ℝ) : Symmetric (rankOne b) := by
  intro i j
  by_cases h:i=j
  · simp [rankOne,h]
  · simp [rankOne,h,Ne.symm h,mul_comm]
theorem rankOne_diag (b : ι→ℝ) : ZeroDiag (rankOne b) := fun i=>by simp [rankOne]
theorem rankOne_row (b : ι→ℝ) (hb : ∑ i,b i=0) (i : ι) : row (rankOne b) i=-(b i)^2 := by
  unfold row
  rw [←sum_erase_add_univ (rankOne b i) i,rankOne_diag b i,add_zero]
  have he : (∑ j∈univ.erase i,b j)= -b i := by linarith [sum_erase_add_univ b i]
  have hh : (∑ j∈univ.erase i,rankOne b i j)=∑ j∈univ.erase i,b i*b j := by
    apply Finset.sum_congr rfl; intro j hj
    simp [rankOne,Ne.symm (mem_erase.mp hj).1]
  rw [hh,←Finset.mul_sum,he]
  ring
theorem rankOne_total (b : ι→ℝ) (hb : ∑ i,b i=0) : total (rankOne b)= -S2 b := by
  unfold total S2
  simp_rw [rankOne_row b hb,Finset.sum_neg_distrib]
theorem rankOne_frob (b : ι→ℝ) : frob (rankOne b) (rankOne b)=(S2 b)^2-S4 b := by
  unfold frob S2 S4
  have he : ∀ i j,rankOne b i j*rankOne b i j=(b i)^2*(b j)^2-(if i=j then (b i)^4 else 0) := by
    intro i j
    by_cases h:i=j
    · subst j; simp [rankOne]; ring
    · simp [rankOne,h]; ring
  simp_rw [he,Finset.sum_sub_distrib,←Finset.mul_sum,Finset.sum_ite_eq,mem_univ,if_true]
  rw [←Finset.sum_mul]
  ring
theorem centered_rankOne_frob (b : ι→ℝ) (hb : ∑ i,b i=0) (hn : (2:ℝ)<sizeR ι) :
    frob (centered (rankOne b)) (centered (rankOne b))=
      (S2 b)^2-S4 b-2*S4 b/(sizeR ι-2)+(S2 b)^2/((sizeR ι-1)*(sizeR ι-2)) := by
  rw [centered_frob_sq (rankOne_symm b) (rankOne_diag b) hn,rankOne_frob,rankOne_total b hb]
  have h : (∑ i,(row (rankOne b) i)^2)=S4 b := by
    unfold S4
    apply Finset.sum_congr rfl; intro i _
    rw [rankOne_row b hb i]
    ring
  rw [h]
  ring
#print axioms row_corr
#print axioms frob_corr
#print axioms centered_corr_orthogonal
#print axioms centered_frob_sq
#print axioms rankOne_row
#print axioms rankOne_total
#print axioms rankOne_frob
#print axioms centered_rankOne_frob
#print axioms centered_zero_row
end CM
