import Potential
namespace PerfectOrder
open Finset
variable {V:Type*} [Fintype V] [DecidableEq V]
def integerWeight (C:ℕ→Finset V) (b:ℕ) : ℕ→V→ℕ
  | 0,_=>1
  | t+1,v=>(if v∈C t then b-1 else b)*integerWeight C b t v
omit [Fintype V] in theorem integerWeight_pos (C:ℕ→Finset V) (b:ℕ) (hb:2≤b) (t:ℕ) (v:V) :
    0 < integerWeight C b t v := by
  induction t with
  | zero=>simp [integerWeight]
  | succ t ih=>
    simp only [integerWeight]
    apply Nat.mul_pos _ ih
    split <;> omega
omit [Fintype V] in theorem integerWeight_normalization (C:ℕ→Finset V) (b:ℕ) (hb:2≤b) (t:ℕ) (v:V) :
    (integerWeight C b t v:ℝ)=(b:ℝ)^t*normalized C (1/(b:ℝ)) t v := by
  have hb' : (b:ℝ)≠0:=by positivity
  induction t with
  | zero=>simp [integerWeight,normalized,hits_zero]
  | succ t ih=>
    rw [integerWeight,normalized_succ,pow_succ]
    split
    · rw [Nat.cast_mul,Nat.cast_sub (by omega),Nat.cast_one,ih]
      field_simp
    · rw [Nat.cast_mul,ih]
      ring
omit [Fintype V] in theorem integer_max_normalized (G:SimpleGraph V) (C:ℕ→Finset V) (b:ℕ) (hb:2≤b)
    (hmax:∀ t S,clique G S→∑ v∈S,integerWeight C b t v≤∑ v∈C t,integerWeight C b t v) :
    ∀ t S,clique G S→mass (normalized C (1/(b:ℝ)) t) S≤mass (normalized C (1/(b:ℝ)) t) (C t) := by
  intro t S hS
  have h : (∑ v∈S,(integerWeight C b t v:ℝ))≤∑ v∈C t,(integerWeight C b t v:ℝ) := by
    exact_mod_cast hmax t S hS
  simp_rw [integerWeight_normalization C b hb,←mul_sum] at h
  exact le_of_mul_le_mul_left h (by positivity : 0<(b:ℝ)^t)
end PerfectOrder

#print axioms PerfectOrder.integerWeight
#print axioms PerfectOrder.integerWeight_pos
#print axioms PerfectOrder.integerWeight_normalization
#print axioms PerfectOrder.integer_max_normalized
