import Mathlib.Tactic
open scoped BigOperators
open MeasureTheory
namespace Bondesson
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def q : List ℚ := [6561,-30618,61965,-71928,53298,-26460,8946,-2040,301,-26,1]
def cross (n:Nat) (dickman:Bool) : ℚ :=
  ((List.range n).map fun c0 =>
    let c:=c0+1
    ((List.range (n-c+1)).map fun a =>
      let b:=n-a-c
      if dickman then (n.factorial:ℚ)/(a.factorial*b.factorial*c.factorial*(a+c)*(b+c))
      else ((a+c).factorial:ℚ)*(b+c).factorial/(a.factorial*b.factorial*c.factorial)).sum).sum
def dickmanTest (b:Nat→ℚ) : ℚ :=
  ((List.range 11).map fun j => q[j]!*(j+5)*b (j+5)).sum
theorem asymptotic_sd_exact : dickmanTest (fun n=>cross n true) = -46246/45045 := by decide +kernel
def moments (c:Nat→ℚ) : Nat→List ℚ
  | 0 => [1]
  | n+1 =>
    let m:=moments c n
    m ++ [((List.range (n+1)).map fun j => (n.choose j:ℚ)*c (j+1)*m[n-j]!).sum]
def rawCumulants (m:List ℚ) : Nat→List ℚ
  | 0 => [0]
  | n+1 =>
    let k:=rawCumulants m n
    k ++ [m[n+1]!^2 - ((List.range n).map fun j => (n.choose j:ℚ)*k[j+1]!*m[n-j]!^2).sum]
def inputCumulants (θ:ℚ) (dickman:Bool) (n:Nat) : ℚ :=
  (if n=1 then 1 else 0) + if dickman then θ/n else θ*n.factorial
def productCumulants (θ:ℚ) (dickman:Bool) : List ℚ :=
  rawCumulants (moments (inputCumulants θ dickman) 15) 15
def productW (θ:ℚ) (dickman:Bool) (n:Nat) : ℚ :=
  (productCumulants θ dickman)[n]! - if n=1 then 1 else 0
def θ : ℚ := 1/1000000
theorem explicit_sd_negative : dickmanTest (productW θ true)<0 := by decide +kernel
def H (b:Nat→ℚ) (i j:Nat) : ℚ := b (i+j+3)-2*b (i+j+2)+b (i+j+1)
def Qform (b:Nat→ℚ) (v:List ℚ) : ℚ :=
  ((List.range 7).map fun i => ((List.range 7).map fun j=>v[i]!*H b i j*v[j]!).sum).sum
def v0 : List ℚ := [36666958,-34275028,11811248,-1939057,161371,-6506,100]
def vθ : List ℚ := [36666848,-34274942,11811224,-1939054,161370,-6506,100]
theorem asymptotic_bo_negative : Qform (fun n=>cross n false) v0<0 := by decide +kernel
theorem explicit_bo_negative : Qform (fun n=>productW θ false n/n.factorial) vθ<0 := by decide +kernel
theorem moments_length (c:Nat→ℚ) (n:Nat) : (moments c n).length=n+1 := by
  induction n with
  | zero=>rfl
  | succ n ih=>simp [moments,ih]
theorem raw_length (m:List ℚ) (n:Nat) : (rawCumulants m n).length=n+1 := by
  induction n with
  | zero=>rfl
  | succ n ih=>simp [rawCumulants,ih]
theorem get_append_left {l r:List ℚ} {i:Nat} (hi:i<l.length) : (l++r)[i]! = l[i]! := by
  rw [getElem!_pos (l++r) i (by rw [List.length_append]; omega),getElem!_pos l i hi,List.getElem_append_left hi]
theorem get_append_single (l:List ℚ) (v:ℚ) : (l++[v])[l.length]! = v := by
  rw [getElem!_pos _ _ (by simp),List.getElem_append_right (by rfl)]
  simp
theorem moments_stable (c:Nat→ℚ) {i n:Nat} (hi:i≤n) : (moments c n)[i]! = (moments c i)[i]! := by
  induction n with
  | zero=>
    have h : i=0 := by omega
    subst i
    rfl
  | succ n ih=>
    by_cases h:i=n+1
    · subst i; rfl
    · rw [moments]
      have hh:i<(moments c n).length := by rw [moments_length]; omega
      rw [get_append_left hh,ih (by omega)]
theorem raw_stable (m:List ℚ) {i n:Nat} (hi:i≤n) : (rawCumulants m n)[i]! = (rawCumulants m i)[i]! := by
  induction n with
  | zero=>
    have h : i=0 := by omega
    subst i
    rfl
  | succ n ih=>
    by_cases h:i=n+1
    · subst i; rfl
    · rw [rawCumulants]
      have hh:i<(rawCumulants m n).length := by rw [raw_length]; omega
      rw [get_append_left hh,ih (by omega)]
def M (c:Nat→ℚ) (n:Nat) : ℚ := (moments c n)[n]!
def K (m:List ℚ) (n:Nat) : ℚ := (rawCumulants m n)[n]!
theorem M_zero (c:Nat→ℚ) : M c 0=1 := rfl
theorem K_zero (m:List ℚ) : K m 0=0 := rfl
theorem M_recurrence (c:Nat→ℚ) (n:Nat) :
    M c (n+1)=((List.range (n+1)).map fun j=>(n.choose j:ℚ)*c (j+1)*M c (n-j)).sum := by
  unfold M
  rw [moments]
  have h:=get_append_single (moments c n)
    (((List.range (n+1)).map fun j => (n.choose j:ℚ)*c (j+1)*(moments c n)[n-j]!).sum)
  rw [moments_length] at h
  rw [h]
  congr 1
  apply List.map_congr_left
  intro j hj
  rw [moments_stable c (by omega : n-j≤n)]
theorem K_recurrence (m:List ℚ) (n:Nat) :
    K m (n+1)=m[n+1]!^2-((List.range n).map fun j=>(n.choose j:ℚ)*K m (j+1)*m[n-j]!^2).sum := by
  unfold K
  rw [rawCumulants]
  have h:=get_append_single (rawCumulants m n)
    (m[n+1]!^2-((List.range n).map fun j=>(n.choose j:ℚ)*(rawCumulants m n)[j+1]!*m[n-j]!^2).sum)
  rw [raw_length] at h
  rw [h]
  congr 1
  congr 1
  apply List.map_congr_left
  intro j hj
  have hj':j<n := List.mem_range.mp hj
  rw [raw_stable m (by omega : j+1≤n)]
theorem range_sum {R:Type*} [AddCommMonoid R] (n:Nat) (f:Nat→R) :
    ((List.range n).map f).sum = ∑i∈Finset.range n,f i := by
  rw [←List.sum_toFinset _ List.nodup_range,List.toFinset_range]
def realPoly (x:ℝ) : ℝ :=
  x^5*((List.range 11).map fun j=>((q[j]!:ℚ):ℝ)*x^j).sum
theorem realPoly_factor (x:ℝ) : realPoly x=x^5*(x-1)^2*(3-x)^8 := by
  unfold realPoly q
  norm_num [List.range,List.range.loop]
  ring
theorem realPoly_nonneg {x:ℝ} (hx:0≤x) : 0≤realPoly x := by
  rw [realPoly_factor]
  positivity
def PSD (b:Nat→ℝ) : Prop :=
  ∀ v:Nat→ℝ, 0≤∑i∈Finset.range 7,∑j∈Finset.range 7,
    v i*(b (i+j+3)-2*b (i+j+2)+b (i+j+1))*v j
theorem qform_cast (b:Nat→ℚ) (v:List ℚ) :
    (Qform b v:ℝ) = ∑i∈Finset.range 7,∑j∈Finset.range 7,
      ((v[i]!:ℚ):ℝ)*((b (i+j+3):ℝ)-2*(b (i+j+2):ℝ)+(b (i+j+1):ℝ))*((v[j]!:ℚ):ℝ) := by
  unfold Qform H
  rw [range_sum,Rat.cast_sum]
  apply Finset.sum_congr rfl
  intro i hi
  rw [range_sum,Rat.cast_sum]
  apply Finset.sum_congr rfl
  intro j hj
  push_cast
  rfl
theorem negative_qform_not_PSD (b:Nat→ℚ) (v:List ℚ) (h:Qform b v<0) :
    ¬PSD (fun n=>(b n:ℝ)) := by
  intro hp
  have h1:=hp (fun i=>((v[i]!:ℚ):ℝ))
  rw [←qform_cast] at h1
  exact (not_lt_of_ge h1) (by exact_mod_cast h)
theorem asymptotic_not_PSD : ¬PSD (fun n=>(cross n false:ℝ)) :=
  negative_qform_not_PSD _ v0 asymptotic_bo_negative
theorem explicit_not_PSD : ¬PSD (fun n=>((productW θ false n/n.factorial:ℚ):ℝ)) :=
  negative_qform_not_PSD _ vθ explicit_bo_negative
def matrixData (b:Nat→ℚ) : List (List ℚ) :=
  (List.range 7).map fun i=>(List.range 7).map fun j=>H b i j
def schur (a:List (List ℚ)) (j:Nat) : List (List ℚ) :=
  (List.range 7).map fun i=>(List.range 7).map fun k=>
    if j < i ∧ j < k then (a[i]!)[k]! - (a[i]!)[j]! * (a[j]!)[k]! / (a[j]!)[j]! else (a[i]!)[k]!
def pivotTrace (a:List (List ℚ)) : Nat→Nat→List ℚ
  | 0,_=>[]
  | n+1,j=>(a[j]!)[j]! :: pivotTrace (schur a j) n (j+1)
def pivots (b:Nat→ℚ) : List ℚ := pivotTrace (matrixData b) 7 0
theorem asymptotic_pivots :
    pivots (fun n=>cross n false) =
      [17,1155/17,154598/231,4469975078/386495,657020992263780/2234987539,
       491389129586053814388/54751749355315,-34805423552045480659940112/40949094132171151199] := by decide +kernel
theorem explicit_pivot_signs :
    ((pivots (fun n=>productW θ false n/n.factorial)).take 6).all (fun x=>decide (0<x)) = true ∧
    (pivots (fun n=>productW θ false n/n.factorial))[6]! < 0 := by decide +kernel
theorem gram_kernel_identity (x:ℝ) (v:Nat→ℝ) :
  (∑i∈Finset.range 7, ∑j∈Finset.range 7,
    v i*(x^(i+j+4)-2*x^(i+j+3)+x^(i+j+2))*v j) =
  x^2*(x-1)^2*(∑i∈Finset.range 7,v i*x^i)^2 := by
  rw [pow_two (∑i∈Finset.range 7,v i*x^i),Finset.sum_mul,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.mul_sum,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  rw [show i+j+4=(i+j)+4 by rfl,pow_add x (i+j) 4,pow_add x i j,pow_add x (i+j) 3,pow_add x i j,pow_add x (i+j) 2,pow_add x i j]
  ring
theorem gram_kernel_nonneg (x:ℝ) (v:Nat→ℝ) :
  0≤∑i∈Finset.range 7,∑j∈Finset.range 7,
    v i*(x^(i+j+4)-2*x^(i+j+3)+x^(i+j+2))*v j := by
  rw [gram_kernel_identity]
  positivity
theorem moment_PSD {α:Type*} [MeasurableSpace α] (μ:Measure α) (X:α→ℝ)
    (h:∀ n:Nat,2≤n→n≤16→Integrable (fun x=>X x^n) μ) (v:Nat→ℝ) :
    0≤∑i∈Finset.range 7,∑j∈Finset.range 7,
      v i*((∫ x,X x^(i+j+4) ∂μ)-2*(∫ x,X x^(i+j+3) ∂μ)+(∫ x,X x^(i+j+2) ∂μ))*v j := by
  have hI (i j:Nat) (hi:i<7) (hj:j<7) :
      Integrable (fun x=>v i*(X x^(i+j+4)-2*X x^(i+j+3)+X x^(i+j+2))*v j) μ :=
    ((((h (i+j+4) (by omega) (by omega)).sub ((h (i+j+3) (by omega) (by omega)).const_mul 2)).add
        (h (i+j+2) (by omega) (by omega))).const_mul (v i)).mul_const (v j)
  have hnon : 0≤∫ x,∑i∈Finset.range 7,∑j∈Finset.range 7,
      v i*(X x^(i+j+4)-2*X x^(i+j+3)+X x^(i+j+2))*v j ∂μ :=
    integral_nonneg (fun x=>gram_kernel_nonneg (X x) v)
  rw [integral_finset_sum] at hnon
  · convert hnon using 1
    apply Finset.sum_congr rfl
    intro i hi
    rw [integral_finset_sum _ (fun j hj=>hI i j (Finset.mem_range.mp hi) (Finset.mem_range.mp hj))]
    apply Finset.sum_congr rfl
    intro j hj
    have hi':i<7:=Finset.mem_range.mp hi
    have hj':j<7:=Finset.mem_range.mp hj
    rw [integral_mul_const,integral_const_mul,integral_add,integral_sub,integral_const_mul]
    · exact h (i+j+4) (by omega) (by omega)
    · exact (h (i+j+3) (by omega) (by omega)).const_mul 2
    · exact (h (i+j+4) (by omega) (by omega)).sub ((h (i+j+3) (by omega) (by omega)).const_mul 2)
    · exact h (i+j+2) (by omega) (by omega)
  · intro i hi
    exact integrable_finset_sum _ (fun j hj=>hI i j (Finset.mem_range.mp hi) (Finset.mem_range.mp hj))
theorem explicit_no_positive_moments_BO {α:Type*} [MeasurableSpace α] (μ:Measure α) (X:α→ℝ)
    (h:∀ n:Nat,2≤n→n≤16→Integrable (fun x=>X x^n) μ) :
    ¬ (∀ n:Nat,1≤n→n≤15→((productW θ false n/n.factorial:ℚ):ℝ) = ∫ x,X x^(n+1) ∂μ) := by
  intro hm
  apply explicit_not_PSD
  intro v
  convert moment_PSD μ X h v using 1
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  have hi':i<7:=Finset.mem_range.mp hi
  have hj':j<7:=Finset.mem_range.mp hj
  dsimp only
  rw [hm (i+j+3) (by omega) (by omega),hm (i+j+2) (by omega) (by omega),hm (i+j+1) (by omega) (by omega)]
theorem polynomial_as_sum (x:ℝ) : realPoly x = ∑j∈Finset.range 11,((q[j]!:ℚ):ℝ)*x^(j+5) := by
  unfold realPoly
  rw [range_sum,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  rw [pow_add]
  ring
theorem sd_test_cast (b:Nat→ℚ) :
    (dickmanTest b:ℝ) = ∑j∈Finset.range 11,((q[j]!:ℚ):ℝ)*(j+5)*(b (j+5):ℝ) := by
  unfold dickmanTest
  rw [range_sum,Rat.cast_sum]
  apply Finset.sum_congr rfl
  intro j hj
  push_cast
  rfl
theorem explicit_no_positive_moments_SD {α:Type*} [MeasurableSpace α] (μ:Measure α) (X:α→ℝ)
    (hX:0≤ᵐ[μ] X) (h:∀ n:Nat,5≤n→n≤15→Integrable (fun x=>X x^n) μ) :
    ¬ (∀ n:Nat,5≤n→n≤15→(n:ℝ)*(productW θ true n:ℝ) = ∫ x,X x^n ∂μ) := by
  intro hm
  have hp:0≤∫ x,realPoly (X x) ∂μ := integral_nonneg_of_ae (hX.mono (fun x hx=>realPoly_nonneg hx))
  simp only [polynomial_as_sum] at hp
  rw [integral_finset_sum] at hp
  · have hn:((dickmanTest (productW θ true):ℚ):ℝ)<0 := by exact_mod_cast explicit_sd_negative
    rw [sd_test_cast] at hn
    apply not_lt_of_ge _ hn
    convert hp using 1
    apply Finset.sum_congr rfl
    intro j hj
    rw [integral_const_mul,←hm (j+5) (by omega) (by have h':j<11:=Finset.mem_range.mp hj; omega)]
    push_cast
    ring
  · intro j hj
    have h':j<11:=Finset.mem_range.mp hj
    exact (h (j+5) (by omega) (by omega)).const_mul _
end Bondesson




#print axioms Bondesson.asymptotic_sd_exact
#print axioms Bondesson.explicit_sd_negative
#print axioms Bondesson.asymptotic_bo_negative
#print axioms Bondesson.explicit_bo_negative
#print axioms Bondesson.moments_length
#print axioms Bondesson.raw_length
#print axioms Bondesson.get_append_left
#print axioms Bondesson.get_append_single
#print axioms Bondesson.moments_stable
#print axioms Bondesson.raw_stable
#print axioms Bondesson.M_zero
#print axioms Bondesson.K_zero
#print axioms Bondesson.M_recurrence
#print axioms Bondesson.K_recurrence
#print axioms Bondesson.range_sum
#print axioms Bondesson.realPoly_factor
#print axioms Bondesson.realPoly_nonneg
#print axioms Bondesson.qform_cast
#print axioms Bondesson.negative_qform_not_PSD
#print axioms Bondesson.asymptotic_not_PSD
#print axioms Bondesson.explicit_not_PSD
#print axioms Bondesson.asymptotic_pivots
#print axioms Bondesson.explicit_pivot_signs
#print axioms Bondesson.gram_kernel_identity
#print axioms Bondesson.gram_kernel_nonneg
#print axioms Bondesson.moment_PSD
#print axioms Bondesson.explicit_no_positive_moments_BO
#print axioms Bondesson.polynomial_as_sum
#print axioms Bondesson.sd_test_cast
#print axioms Bondesson.explicit_no_positive_moments_SD
