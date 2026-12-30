import BinaryLattice

namespace LatticeExclusion
open BinaryLattice
open scoped BigOperators
noncomputable section
open Finset

def centeredInt (m : ℕ) (z : ℤ) : ℤ :=
  let r := z%(m:ℤ)
  if 2*r≤(m:ℤ) then r else r-(m:ℤ)

def reduced {N : ℕ} (m : ℕ) (z : Fin N→ℤ) : Space N :=
  fun i=>(centeredInt m (z i):ℝ)/(m:ℝ)

theorem centered_congr (m : ℕ) (z : ℤ) :
    centeredInt m z = z%(m:ℤ) - (if 2*(z%(m:ℤ))≤(m:ℤ) then 0 else (m:ℤ)) := by
  unfold centeredInt
  by_cases h : 2*(z%(m:ℤ))≤(m:ℤ) <;> simp [h]

theorem reduced_translate {N : ℕ} (m : ℕ) (hm : 0<m) (x : Space N) (z : Fin N→ℤ)
    (h : m • x=intVec z) : x-reduced m z∈integerLattice N := by
  apply (mem_integer_iff _).mpr
  refine ⟨fun i=>z i/(m:ℤ)+(if 2*(z i%(m:ℤ))≤(m:ℤ) then 0 else 1),?_⟩
  funext i
  have hx := congrFun h i
  simp only [Pi.smul_apply,nsmul_eq_mul,intVec] at hx
  have hdiv := congrArg (fun a : ℤ=>(a:ℝ)) (Int.mul_ediv_add_emod (z i) (m:ℤ))
  push_cast at hdiv
  have hm' : (m:ℝ)≠0 := by exact_mod_cast hm.ne'
  change x i-(centeredInt m (z i):ℝ)/(m:ℝ)=_
  rw [centered_congr]
  by_cases hb : 2*(z i%(m:ℤ))≤(m:ℤ)
  · rw [if_pos hb]
    simp [hb,intVec]
    field_simp
    linarith
  · rw [if_neg hb]
    simp [hb,intVec]
    field_simp
    linarith

theorem reduced_member {N : ℕ} (G : AddSubgroup (Space N)) (hG : integerLattice N≤G)
    (m : ℕ) (hm : 0<m) (x : Space N) (hx : x∈G) (z : Fin N→ℤ)
    (h : m • x=intVec z) : reduced m z∈G := by
  have hi := hG (reduced_translate m hm x z h)
  have hh := G.sub_mem hx hi
  convert hh using 1
  abel

theorem reduced_noninteger {N : ℕ} (m : ℕ) (hm : 0<m) (x : Space N)
    (hn : x∉integerLattice N) (z : Fin N→ℤ) (h : m • x=intVec z) :
    reduced m z∉integerLattice N := by
  intro hz
  apply hn
  have hh := (integerLattice N).add_mem (reduced_translate m hm x z h) hz
  convert hh using 1
  abel

theorem admissible_noninteger_large {N : ℕ} (G : AddSubgroup (Space N)) (p : ℝ)
    (ha : admissible p G) {x : Space N} (hx : x∈G) (hn : x∉integerLattice N) :
    1<normPow p x := by
  by_contra! h
  exact hn (unitPoint_integer ((ha x).mp ⟨hx,h⟩))

theorem odd_mod4 (z : ℤ) : z%4=0 ∨ z%4=1 ∨ z%4=2 ∨ z%4=3 := by omega

def countHalf {N : ℕ} (z : Fin N→ℤ) : ℕ := (univ.filter fun i=>z i%4=2).card
def countQuarter {N : ℕ} (z : Fin N→ℤ) : ℕ :=
  (univ.filter fun i=>z i%4=1 ∨ z i%4=3).card

theorem quarter_counts_le {N : ℕ} (z : Fin N→ℤ) :
    countHalf z+countQuarter z≤N := by
  unfold countHalf countQuarter
  have hd : Disjoint (univ.filter fun i=>z i%4=2)
      (univ.filter fun i=>z i%4=1 ∨ z i%4=3) := by
    rw [Finset.disjoint_left]
    intro i h1 h2
    simp only [Finset.mem_filter,Finset.mem_univ,true_and] at h1 h2
    omega
  rw [←Finset.card_union_of_disjoint hd]
  simpa using Finset.card_le_univ ((univ.filter fun i=>z i%4=2) ∪ (univ.filter fun i=>z i%4=1 ∨ z i%4=3))

theorem quarter_abs (z : ℤ) :
    |(centeredInt 4 z:ℝ)/4| =
      (if z%4=2 then 1/2 else if z%4=1 ∨ z%4=3 then 1/4 else 0) := by
  rcases odd_mod4 z with h|h|h|h <;> simp [centeredInt,h] <;> norm_num

theorem quarter_double_abs (z : ℤ) :
    |(centeredInt 4 (2*z):ℝ)/4| =
      (if z%4=1 ∨ z%4=3 then 1/2 else 0) := by
  rcases odd_mod4 z with h|h|h|h
  · have hh : (2*z)%4=0 := by omega
    simp [centeredInt,h,hh]
  · have hh : (2*z)%4=2 := by omega
    norm_num [centeredInt,h,hh]
  · have hh : (2*z)%4=0 := by omega
    simp [centeredInt,h,hh]
  · have hh : (2*z)%4=2 := by omega
    norm_num [centeredInt,h,hh]

theorem quarter_norm {N : ℕ} (z : Fin N→ℤ) (p : ℝ) (hp : 0<p) :
    normPow p (reduced 4 z) = (countHalf z:ℝ)*(1/2:ℝ)^p +
      (countQuarter z:ℝ)*(1/4:ℝ)^p := by
  unfold normPow countHalf countQuarter
  simp_rw [Finset.card_filter]
  push_cast
  rw [Finset.sum_mul,Finset.sum_mul,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  change |(centeredInt 4 (z i):ℝ)/4|^p=_
  rw [quarter_abs]
  rcases odd_mod4 (z i) with h|h|h|h <;> simp [h,Real.zero_rpow hp.ne']

theorem quarter_double_norm {N : ℕ} (z : Fin N→ℤ) (p : ℝ) (hp : 0<p) :
    normPow p (reduced 4 (fun i=>2*z i))=(countQuarter z:ℝ)*(1/2:ℝ)^p := by
  unfold normPow countQuarter
  simp_rw [Finset.card_filter]
  push_cast
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i hi
  change |(centeredInt 4 (2*z i):ℝ)/4|^p=_
  rw [quarter_double_abs]
  split <;> simp [Real.zero_rpow hp.ne']

theorem order4_excluded {N : ℕ} (G : AddSubgroup (Space N)) (hG : integerLattice N≤G)
    (p : ℝ) (hp : 0<p) (ha : admissible p G)
    (hn : (N:ℝ)≤2*(2:ℝ)^p-1)
    (x : Space N) (hx : x∈G) (h4 : (4:ℕ) • x∈integerLattice N) :
    (2:ℕ) • x∈integerLattice N := by
  by_contra h2
  have hnot : x∉integerLattice N := fun h=>h2 ((integerLattice N).nsmul_mem h 2)
  obtain ⟨z,hz⟩ := (mem_integer_iff _).mp h4
  have hz2 : (4:ℕ) • ((2:ℕ) • x)=intVec (fun i=>2*z i) := by
    funext i
    have h := congrFun hz i
    simp only [Pi.smul_apply,nsmul_eq_mul,intVec] at h ⊢
    change (4:ℝ)*(2*x i) = _
    norm_num at h
    push_cast
    linarith
  have hred := reduced_member G hG 4 (by decide) x hx z hz
  have hred2 := reduced_member G hG 4 (by decide) ((2:ℕ) • x) (G.nsmul_mem hx 2) _ hz2
  have hnon := reduced_noninteger 4 (by decide) x hnot z hz
  have hnon2 := reduced_noninteger 4 (by decide) ((2:ℕ) • x) h2 _ hz2
  have h1 := admissible_noninteger_large G p ha hred hnon
  have h2' := admissible_noninteger_large G p ha hred2 hnon2
  rw [quarter_norm z p hp] at h1
  rw [quarter_double_norm z p hp] at h2'
  have hc : (countHalf z:ℝ)+(countQuarter z:ℝ)≤N := by exact_mod_cast quarter_counts_le z
  let U := (2:ℝ)^p
  have hU : 1<U := by simpa [U] using Real.rpow_lt_rpow (by norm_num : 0≤(1:ℝ)) (by norm_num : (1:ℝ)<2) hp
  have hUp : 0<U := by linarith
  have hhalf : (1/2:ℝ)^p=1/U := by rw [Real.div_rpow (by norm_num) (by norm_num),Real.one_rpow]
  have hquarter : (1/4:ℝ)^p=1/U^2 := by
    rw [Real.div_rpow (by norm_num) (by norm_num),Real.one_rpow]
    have he : (4:ℝ)=2*2 := by norm_num
    rw [he,Real.mul_rpow (by norm_num) (by norm_num)]
    ring
  rw [hhalf,hquarter,mul_one_div,mul_one_div] at h1
  rw [hhalf,mul_one_div,lt_div_iff₀ hUp,one_mul] at h2'
  have h1' : U < (countHalf z:ℝ)+(countQuarter z:ℝ)/U := by
    have hh : 1 < ((countHalf z:ℝ)*U+countQuarter z)/U^2 := by
      convert h1 using 1
      field_simp
    have hh' := (lt_div_iff₀ (pow_pos hUp 2)).mp hh
    have hg : U < ((countHalf z:ℝ)*U+countQuarter z)/U := (lt_div_iff₀ hUp).mpr (by nlinarith)
    have he : ((countHalf z:ℝ)*U+countQuarter z)/U=(countHalf z:ℝ)+(countQuarter z:ℝ)/U := by field_simp
    rwa [he] at hg
  have hless : U-1 < (countQuarter z:ℝ)*(1-1/U) := by
    have hcoef : 0<1-1/U := by
      rw [sub_pos,div_lt_iff₀ hUp,one_mul]
      exact hU
    have hmul := mul_lt_mul_of_pos_right h2' hcoef
    have he : U*(1-1/U)=U-1 := by field_simp
    rwa [he] at hmul
  have hN : (N:ℝ)≤2*U-1 := hn
  have he : (countQuarter z:ℝ)*(1-1/U)=(countQuarter z:ℝ)-(countQuarter z:ℝ)/U := by ring
  rw [he] at hless
  linarith

end
end LatticeExclusion
#print axioms LatticeExclusion.centered_congr
#print axioms LatticeExclusion.reduced_translate
#print axioms LatticeExclusion.reduced_member
#print axioms LatticeExclusion.reduced_noninteger
#print axioms LatticeExclusion.admissible_noninteger_large
#print axioms LatticeExclusion.odd_mod4
#print axioms LatticeExclusion.quarter_counts_le
#print axioms LatticeExclusion.quarter_abs
#print axioms LatticeExclusion.quarter_double_abs
#print axioms LatticeExclusion.quarter_norm
#print axioms LatticeExclusion.quarter_double_norm
#print axioms LatticeExclusion.order4_excluded
