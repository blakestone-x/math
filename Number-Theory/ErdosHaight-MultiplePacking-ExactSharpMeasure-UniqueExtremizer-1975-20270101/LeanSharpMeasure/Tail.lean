import Mathlib.MeasureTheory.Integral.Lebesgue.Add
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Complex.ExponentialBounds
noncomputable section
namespace Haight
open Set MeasureTheory ENNReal
open scoped BigOperators
def harmonicIndices (A B:ℝ) : Finset ℕ := Finset.Ico ⌊A⌋₊ (⌈B⌉₊-1)
theorem harmonic_mem_bounds {A B:ℝ} (hA:0≤A) {n:ℕ}
    (hn:n∈harmonicIndices A B) : A<(n+1:ℕ) ∧ ((n+1:ℕ):ℝ)<B := by
  obtain ⟨hl,hu⟩:=Finset.mem_Ico.mp hn
  constructor
  · have H : ⌊A⌋₊<n+1 := by omega
    exact (Nat.floor_lt hA).mp H
  · have H : n+1<⌈B⌉₊ := by omega
    exact Nat.lt_ceil.mp H
theorem harmonic_open_bound {A B:ℝ} (hA:0<A) (hAB:A+1<B) :
    Real.log (B/(A+1))≤ ∑ n∈harmonicIndices A B, (1:ℝ)/(n+1:ℕ) := by
  let l:=⌊A⌋₊
  let u:=⌈B⌉₊-1
  have hfloor : (l:ℝ)≤A := Nat.floor_le hA.le
  have hceil : B≤(⌈B⌉₊:ℝ) := Nat.le_ceil B
  have hceil0 : ⌈B⌉₊≠0 := by intro he; rw [he,Nat.cast_zero] at hceil; linarith
  have hu : u+1=⌈B⌉₊ := by dsimp [u]; omega
  have hlu : l≤u := by
    have H : (l:ℝ)+1 < (⌈B⌉₊:ℝ) := by linarith
    have H' : l+1<⌈B⌉₊ := by exact_mod_cast H
    omega
  have h₁ : ∀ n:ℕ, Real.log ((n+1:ℝ)+1)-Real.log (n+1:ℝ)≤1/(n+1:ℝ) := by
    intro n
    have hpos : (0:ℝ)<(n:ℝ)+1 := by positivity
    rw [← Real.log_div (by positivity) hpos.ne']
    have H := Real.log_le_sub_one_of_pos (div_pos (show (0:ℝ)<(n:ℝ)+1+1 by positivity) hpos)
    have he : ((n:ℝ)+1+1)/((n:ℝ)+1)-1=1/((n:ℝ)+1) := by field_simp; ring
    exact H.trans_eq he
  have htel : (∑ n∈Finset.Ico l u, (Real.log ((n+1:ℝ)+1)-Real.log (n+1:ℝ))) =
      Real.log (u+1:ℝ)-Real.log (l+1:ℝ) := by
    rw [Finset.sum_Ico_eq_sub _ hlu]
    have H : ∀ N:ℕ, (∑ n∈Finset.range N, (Real.log ((n+1:ℝ)+1)-Real.log (n+1:ℝ)))=Real.log (N+1:ℝ)-Real.log (0+1:ℝ) := by
      intro N
      convert Finset.sum_range_sub (fun n:ℕ=>Real.log (n+1:ℝ)) N using 1 <;> simp [Nat.cast_add]
    rw [H,H]
    ring
  have hsum : Real.log (u+1:ℝ)-Real.log (l+1:ℝ)≤∑ n∈Finset.Ico l u, 1/(n+1:ℝ) := by
    rw [← htel]
    exact Finset.sum_le_sum (fun n _=>h₁ n)
  have H₁ : Real.log B≤Real.log ((u+1:ℕ):ℝ) := by
    apply Real.log_le_log (by linarith)
    rw [hu]
    exact hceil
  have H₂ : Real.log (l+1:ℝ)≤Real.log (A+1) := Real.log_le_log (by positivity) (by linarith)
  rw [Real.log_div (by linarith : B≠0) (by linarith : A+1≠0)]
  have H' : Real.log B-Real.log (A+1)≤Real.log (u+1:ℝ)-Real.log (l+1:ℝ) := by
    push_cast at H₁
    linarith
  exact H'.trans (by simpa [harmonicIndices,l,u,Nat.cast_add] using hsum)
theorem log_three_gt : (13:ℝ)/12 < Real.log 3 := by
  have H:=Real.sum_range_le_log_div (x:=1/2) (by norm_num) (by norm_num) 3
  norm_num [Finset.sum_range_succ] at H
  linarith
theorem harmonic_tail_real {s:ℝ} (hs:60≤s) :
    1<2*(∑ n∈harmonicIndices (2*s/3) s, (1:ℝ)/(n+1:ℕ))+
        ∑ n∈harmonicIndices (s/2) (2*s/3), (1:ℝ)/(n+1:ℕ) := by
  have hpos:0<s:=by linarith
  have H1:=harmonic_open_bound (A:=2*s/3) (B:=s) (by linarith) (by linarith)
  have H2:=harmonic_open_bound (A:=s/2) (B:=2*s/3) (by linarith) (by linarith)
  have h1 : Real.log (s/(2*s/3+1)) ≥ Real.log (3/2)-3/(2*s) := by
    have he : s/(2*s/3+1)=(3/2)/(1+3/(2*s)) := by field_simp
    rw [he,Real.log_div (by norm_num : (3/2:ℝ)≠0) (by positivity)]
    have H:=Real.log_le_sub_one_of_pos (show 0<1+3/(2*s) by positivity)
    linarith
  have h2 : Real.log ((2*s/3)/(s/2+1)) ≥ Real.log (4/3)-2/s := by
    have he : (2*s/3)/(s/2+1)=(4/3)/(1+2/s) := by field_simp; ring
    rw [he,Real.log_div (by norm_num : (4/3:ℝ)≠0) (by positivity)]
    have H:=Real.log_le_sub_one_of_pos (show 0<1+2/s by positivity)
    linarith
  have hlogs : 2*Real.log (3/2)+Real.log (4/3)=Real.log 3 := by
    have Hlog:=Real.log_pow (3/2:ℝ) 2
    norm_num at Hlog
    rw [← Hlog,← Real.log_mul (by norm_num : (9/4:ℝ)≠0) (by norm_num : (4/3:ℝ)≠0)]
    norm_num
  have H : (5:ℝ)/s≤1/12 := by
    apply (div_le_div_iff₀ hpos (by norm_num : (0:ℝ)<12)).mpr
    linarith
  have he : 2*(3/(2*s))+2/s=5/s := by field_simp; ring
  linarith [log_three_gt]
end Haight

#print axioms Haight.harmonicIndices
#print axioms Haight.harmonic_mem_bounds
#print axioms Haight.harmonic_open_bound
#print axioms Haight.log_three_gt
#print axioms Haight.harmonic_tail_real
