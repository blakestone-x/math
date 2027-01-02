import TreeDistance
noncomputable section
open scoped BigOperators
namespace TreeHit
open scoped BigOperators

def oddWeight (j : Nat) : Nat := 2*j+1

def common (n : Nat) : Nat := ∏ j∈Finset.range n,oddWeight j

theorem common_pos (n : Nat) : 0<common n := by
  unfold common
  exact Finset.prod_pos (fun j _=>by simp [oddWeight])

theorem oddWeight_dvd_common (n j : Nat) (hj:j<n) : oddWeight j∣common n := by
  unfold common
  exact Finset.dvd_prod_of_mem _ (Finset.mem_range.mpr hj)

def sharpSize (n k j : Nat) : Nat := if j<n then k*common n/oddWeight j else 0

theorem sharpSize_cast (n k j : Nat) (hj:j<n) :
    (sharpSize n k j:ℝ)=(k*common n:Nat)/(oddWeight j:ℝ) := by
  unfold sharpSize
  rw [if_pos hj]
  have hd : oddWeight j∣k*common n := (oddWeight_dvd_common n j hj).mul_left k
  have hne : (oddWeight j:ℝ)≠0 := by unfold oddWeight; positivity
  rw [Nat.cast_div hd hne]

theorem sharpSize_positive (n k j : Nat) (hk:0<k) (hj:j<n) : 0<sharpSize n k j := by
  have h := sharpSize_cast n k j hj
  have hp : 0<k*common n := Nat.mul_pos hk (common_pos n)
  have hh : 0<(sharpSize n k j:ℝ) := by rw [h]; exact div_pos (by exact_mod_cast hp) (by simp [oddWeight]; positivity)
  exact_mod_cast hh

theorem sharpSize_decreasing (n k j : Nat) (hk:0<k) (hj:j+1<n) :
    sharpSize n k (j+1)<sharpSize n k j := by
  have h1:=sharpSize_cast n k j (by omega)
  have h2:=sharpSize_cast n k (j+1) hj
  have hh : (sharpSize n k (j+1):ℝ)<sharpSize n k j := by
    rw [h1,h2]
    have hp : 0<(k*common n:Nat) := Nat.mul_pos hk (common_pos n)
    have hd : (oddWeight j:ℝ)<oddWeight (j+1) := by norm_num [oddWeight]
    exact div_lt_div_of_pos_left (by exact_mod_cast hp) (by simp [oddWeight]; positivity) hd
  exact_mod_cast hh

def sharpLeaves (n k j : Nat) := sharpSize n k j-sharpSize n k (j+1)-1

theorem sharpLeaves_identity (n k j : Nat) (hk:0<k) (hj:j<n) :
    sharpLeaves n k j+sharpSize n k (j+1)+1=sharpSize n k j := by
  have hpos : sharpSize n k (j+1)<sharpSize n k j := by
    by_cases h:j+1<n
    · exact sharpSize_decreasing n k j hk h
    · have hz : sharpSize n k (j+1)=0 := by simp [sharpSize,h]
      rw [hz]
      exact sharpSize_positive n k j hk hj
  unfold sharpLeaves
  omega

theorem sharpSize_zero_end (n k : Nat) : sharpSize n k n=0 := by simp [sharpSize]

theorem sharpSize_start (n k : Nat) (hn:0<n) : sharpSize n k 0=k*common n := by simp [sharpSize,oddWeight,hn]

theorem sum_sharpLeaves (n k : Nat) (hn:0<n) (hk:0<k) :
    (∑ j∈Finset.range n,sharpLeaves n k j)+n=k*common n := by
  have ht (m : Nat) (hm:m≤n) :
      (∑ j∈Finset.range m,sharpLeaves n k j)+m+sharpSize n k m=sharpSize n k 0 := by
    induction m with
    | zero=>simp
    | succ m ih=>
        rw [Finset.sum_range_succ]
        have h := sharpLeaves_identity n k m hk (by omega)
        have hh:=ih (by omega)
        omega
  have h:=ht n le_rfl
  rw [sharpSize_zero_end,add_zero,sharpSize_start n k hn] at h
  exact h

def sharpA (n k : Nat) : ℝ := (k*common n:Nat)

def sharpMean (n k : Nat) : ℝ :=
  ∑ j∈Finset.range n,(2*(sharpSize n k j:ℝ)-1)

def sharpPathEnergy (n k : Nat) : ℝ :=
  ∑ j∈Finset.range n,(oddWeight j:ℝ)*(2*(sharpSize n k j:ℝ)-1)^2

def sharpSideEnergy (n k : Nat) : ℝ :=
  ∑ j∈Finset.range n,2*(j+1:ℝ)*sharpLeaves n k j

theorem sharpMean_formula (n k : Nat) :
    sharpMean n k=2*sharpA n k*oddSum n-n := by
  unfold sharpMean
  calc
    _ = ∑ j∈Finset.range n,(2*sharpA n k*(1/(2*(j:ℝ)+1))-1) := by
      apply Finset.sum_congr rfl
      intro j hj
      rw [sharpSize_cast n k j (Finset.mem_range.mp hj)]
      unfold sharpA oddWeight
      push_cast
      ring
    _ = _ := by rw [Finset.sum_sub_distrib,← Finset.mul_sum,← oddSum_range]; simp

theorem sum_oddWeight (n : Nat) : (∑ j∈Finset.range n,(oddWeight j:ℝ))=(n:ℝ)^2 := by
  induction n with
  | zero=>simp
  | succ n ih=>rw [Finset.sum_range_succ,ih]; simp [oddWeight]; ring

theorem sharpPathEnergy_formula (n k : Nat) :
    sharpPathEnergy n k=4*(sharpA n k)^2*oddSum n-4*sharpA n k*n+(n:ℝ)^2 := by
  unfold sharpPathEnergy
  have hh (j : Nat) (hj:j∈Finset.range n) :
      (oddWeight j:ℝ)*(2*(sharpSize n k j:ℝ)-1)^2=
        4*(sharpA n k)^2/(oddWeight j:ℝ)-4*sharpA n k+oddWeight j := by
    rw [sharpSize_cast n k j (Finset.mem_range.mp hj)]
    unfold sharpA
    have hne : (oddWeight j:ℝ)≠0 := by simp [oddWeight]; positivity
    field_simp
    ring
  rw [Finset.sum_congr rfl hh,Finset.sum_add_distrib,Finset.sum_sub_distrib,sum_oddWeight,oddSum_range,Finset.mul_sum]
  simp only [Finset.sum_const,Finset.card_range,nsmul_eq_mul]
  congr 1
  congr 1
  · apply Finset.sum_congr rfl
    intro j _
    unfold oddWeight
    push_cast
    ring
  · ring

theorem sharpSideEnergy_bound (n k : Nat) (hn:0<n) (hk:0<k) :
    sharpSideEnergy n k≤2*(n:ℝ)*sharpA n k := by
  unfold sharpSideEnergy
  calc
    _ ≤ ∑ j∈Finset.range n,2*(n:ℝ)*sharpLeaves n k j :=
      Finset.sum_le_sum (fun j hj=>mul_le_mul_of_nonneg_right (by
        have hh : (j:ℝ)+1≤n := by exact_mod_cast Nat.succ_le_of_lt (Finset.mem_range.mp hj)
        linarith) (by positivity))
    _ = 2*(n:ℝ)*(∑ j∈Finset.range n,(sharpLeaves n k j:ℝ)) := by rw [Finset.mul_sum]
    _ ≤ _ := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      unfold sharpA
      exact_mod_cast (show (∑ j∈Finset.range n,sharpLeaves n k j)≤k*common n by rw [← sum_sharpLeaves n k hn hk]; omega)

theorem sharpEnergy_bound (n k : Nat) (hn:0<n) (hk:0<k) :
    sharpPathEnergy n k+sharpSideEnergy n k≤4*(sharpA n k)^2*oddSum n+(n:ℝ)^2 := by
  rw [sharpPathEnergy_formula]
  have h := sharpSideEnergy_bound n k hn hk
  have hp : 0≤sharpA n k*(n:ℝ) := by unfold sharpA; positivity
  nlinarith

end TreeHit
namespace TreeHit

theorem sharpEnergy_positive (n k : Nat) (hn:0<n) (hk:0<k) :
    0<sharpPathEnergy n k+sharpSideEnergy n k := by
  unfold sharpPathEnergy sharpSideEnergy
  have h0 : 0∈Finset.range n := Finset.mem_range.mpr hn
  have hp : 0< (oddWeight 0:ℝ)*(2*(sharpSize n k 0:ℝ)-1)^2 := by
    have h : (1:ℝ)≤sharpSize n k 0 := by exact_mod_cast sharpSize_positive n k 0 hk hn
    have h1 : 0<2*(sharpSize n k 0:ℝ)-1 := by linarith
    have h2 : 0<(oddWeight 0:ℝ) := by norm_num [oddWeight]
    positivity
  have hh := Finset.single_le_sum (f:=fun j=>(oddWeight j:ℝ)*(2*(sharpSize n k j:ℝ)-1)^2)
    (fun j _=>by positivity) h0
  have hside : 0≤∑ j∈Finset.range n,2*(j+1:ℝ)*sharpLeaves n k j :=
    Finset.sum_nonneg (fun j _=>by positivity)
  linarith

theorem sharp_ratio_lower (n k : Nat) (hn:0<n) (hk:0<k) (ε : ℝ) (he:0<ε)
    (hA : (n:ℝ)≤sharpA n k) (hAe : 2*(n:ℝ)≤sharpA n k*ε) :
    oddSum n-ε≤(sharpMean n k)^2/(sharpPathEnergy n k+sharpSideEnergy n k) := by
  have hp := sharpEnergy_positive n k hn hk
  have hbound := sharpEnergy_bound n k hn hk
  have hS := oddSum_nonneg n
  by_cases h : oddSum n≤ε
  · exact (sub_nonpos.mpr h).trans (by positivity)
  · have hpos : 0≤oddSum n-ε := by linarith
    apply (le_div_iff₀ hp).mpr
    apply le_trans (mul_le_mul_of_nonneg_left hbound hpos)
    rw [sharpMean_formula]
    have ha0 : 0≤sharpA n k := by unfold sharpA; positivity
    have hh1 := mul_le_mul_of_nonneg_left hAe (show 0≤4*sharpA n k*oddSum n by positivity)
    have hh2 := mul_le_mul_of_nonneg_right hA (show 0≤oddSum n*(n:ℝ) by positivity)
    nlinarith [mul_nonneg he.le (sq_nonneg (n:ℝ)),mul_nonneg hS (mul_nonneg ha0 (show 0≤(n:ℝ) by positivity))]

theorem sharp_profiles_approach (n : Nat) (hn:0<n) (ε : ℝ) (he:0<ε) :
    ∃ k : Nat, 0<k ∧
      (∀ j<n,0<sharpSize n k j) ∧
      (∀ j,j+1<n→sharpSize n k (j+1)<sharpSize n k j) ∧
      (∑ j∈Finset.range n,sharpLeaves n k j)+n=k*common n ∧
      oddSum n-ε≤(sharpMean n k)^2/(sharpPathEnergy n k+sharpSideEnergy n k) := by
  obtain ⟨k,hk⟩:=exists_nat_gt (max (n:ℝ) (2*n/ε))
  have hk1 : 0<k := by have hh: (n:ℝ)<k := (le_max_left _ _).trans_lt hk; exact_mod_cast (show 0<(k:ℝ) by linarith [show 0≤(n:ℝ) by positivity])
  have hAk : (k:ℝ)≤sharpA n k := by
    unfold sharpA
    exact_mod_cast (show k≤k*common n from Nat.le_mul_of_pos_right k (common_pos n))
  have hA : (n:ℝ)≤sharpA n k := (le_max_left _ _).trans (le_of_lt hk) |>.trans hAk
  have hAe : 2*(n:ℝ)≤sharpA n k*ε := by
    apply (div_le_iff₀ he).mp
    exact (le_max_right _ _).trans (le_of_lt hk) |>.trans hAk
  exact ⟨k,hk1,fun j hj=>sharpSize_positive n k j hk1 hj,fun j hj=>sharpSize_decreasing n k j hk1 hj,
    sum_sharpLeaves n k hn hk1,sharp_ratio_lower n k hn hk1 ε he hA hAe⟩

end TreeHit

#print axioms TreeHit.oddWeight
#print axioms TreeHit.common
#print axioms TreeHit.common_pos
#print axioms TreeHit.oddWeight_dvd_common
#print axioms TreeHit.sharpSize
#print axioms TreeHit.sharpSize_cast
#print axioms TreeHit.sharpSize_positive
#print axioms TreeHit.sharpSize_decreasing
#print axioms TreeHit.sharpLeaves
#print axioms TreeHit.sharpLeaves_identity
#print axioms TreeHit.sharpSize_zero_end
#print axioms TreeHit.sharpSize_start
#print axioms TreeHit.sum_sharpLeaves
#print axioms TreeHit.sharpA
#print axioms TreeHit.sharpMean
#print axioms TreeHit.sharpPathEnergy
#print axioms TreeHit.sharpSideEnergy
#print axioms TreeHit.sharpMean_formula
#print axioms TreeHit.sum_oddWeight
#print axioms TreeHit.sharpPathEnergy_formula
#print axioms TreeHit.sharpSideEnergy_bound
#print axioms TreeHit.sharpEnergy_bound
#print axioms TreeHit.sharpEnergy_positive
#print axioms TreeHit.sharp_ratio_lower
#print axioms TreeHit.sharp_profiles_approach
