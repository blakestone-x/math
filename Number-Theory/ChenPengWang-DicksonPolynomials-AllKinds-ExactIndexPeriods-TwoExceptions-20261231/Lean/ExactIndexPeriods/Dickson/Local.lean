import Mathlib.Tactic
import Mathlib.FieldTheory.Finite.Basic
namespace Dickson

def D {F : Type*} [Field F] (a k x : F) : ℕ → F
| 0 => 2-k
| 1 => x
| n+2 => x*D a k x (n+1)-a*D a k x n

def Period {F : Type*} [Field F] (a k x : F) (t : ℕ) := ∀ n,D a k x (n+t)=D a k x n

theorem period_positive_iff {F : Type*} [Field F] (a k x : F) (ha : a≠0) (t : ℕ) :
    Period a k x t ↔ ∀ n≥1,D a k x (n+t)=D a k x n := by
  constructor
  · intro h n _; exact h n
  · intro h n
    by_cases hn : n=0
    · subst n; simp only [zero_add]
      have h1 := h 1 le_rfl
      have h2 := h 2 (by omega)
      rw [show 1+t=t+1 by omega] at h1
      rw [show 2+t=t+2 by omega,D,h1,D] at h2
      change x*x-a*D a k x t=x*x-a*D a k x 0 at h2
      have h3 : a*(D a k x t-D a k x 0)=0 := by
        linear_combination -h2
      exact sub_eq_zero.mp ((mul_eq_zero.mp h3).resolve_left ha)
    · exact h n (by omega)

def cU {F : Type*} [Field F] (k u v : F) := (u-(1-k)*v)/(u-v)
def cV {F : Type*} [Field F] (k u v : F) := ((1-k)*u-v)/(u-v)

theorem distinct_coeff_sum {F : Type*} [Field F] (k u v : F) (huv : u≠v) :
    cU k u v+cV k u v=2-k := by
  unfold cU cV
  field_simp [sub_ne_zero.mpr huv]
  ring

theorem distinct_coeff_first {F : Type*} [Field F] (k u v : F) (huv : u≠v) :
    cU k u v*u+cV k u v*v=u+v := by
  unfold cU cV
  field_simp [sub_ne_zero.mpr huv]
  ring

theorem distinct_formula {F : Type*} [Field F] (k u v : F) (huv : u≠v) (n : ℕ) :
    D (u*v) k (u+v) n=cU k u v*u^n+cV k u v*v^n := by
  induction n using Nat.twoStepInduction with
  | zero => simpa [D] using (distinct_coeff_sum k u v huv).symm
  | one => simpa [D] using (distinct_coeff_first k u v huv).symm
  | more n ih₀ ih₁ =>
    rw [D,ih₁,ih₀]
    simp only [pow_succ]
    ring

theorem coeff_active_u {F : Type*} [Field F] (k u v : F) (huv : u≠v) (hu : u≠0) :
    cU k u v≠0 ↔ u^2≠(1-k)*(u*v) := by
  have h : cU k u v=0 ↔ u-(1-k)*v=0 := by simp [cU,sub_ne_zero.mpr huv]
  rw [ne_eq,h,←sub_ne_zero]
  have he : u^2-(1-k)*(u*v)=(u-(1-k)*v)*u := by ring
  rw [he,mul_ne_zero_iff]
  simp [hu]

theorem coeff_active_v {F : Type*} [Field F] (k u v : F) (huv : u≠v) (hv : v≠0) :
    cV k u v≠0 ↔ v^2≠(1-k)*(u*v) := by
  have hsym : cV k u v=cU k v u := by
    unfold cU cV
    field_simp [sub_ne_zero.mpr huv,sub_ne_zero.mpr huv.symm]
    ring
  rw [hsym,coeff_active_u k v u huv.symm hv,mul_comm v u]

theorem distinct_period {F : Type*} [Field F] (k u v : F) (huv : u≠v) (t : ℕ) :
    Period (u*v) k (u+v) t ↔
      (cU k u v≠0 → u^t=1) ∧ (cV k u v≠0 → v^t=1) := by
  constructor
  · intro hp
    have h0 := hp 0
    have h1 := hp 1
    simp only [distinct_formula k u v huv,pow_add,pow_zero,pow_one,one_mul,mul_one] at h0 h1
    have e0 : cU k u v*(u^t-1)+cV k u v*(v^t-1)=0 := by linear_combination h0
    have e1 : u*(cU k u v*(u^t-1))+v*(cV k u v*(v^t-1))=0 := by linear_combination h1
    have eu : (u-v)*(cU k u v*(u^t-1))=0 := by linear_combination e1-v*e0
    have ev : (v-u)*(cV k u v*(v^t-1))=0 := by linear_combination e1-u*e0
    exact ⟨fun h => sub_eq_zero.mp ((mul_eq_zero.mp ((mul_eq_zero.mp eu).resolve_left (sub_ne_zero.mpr huv))).resolve_left h),
      fun h => sub_eq_zero.mp ((mul_eq_zero.mp ((mul_eq_zero.mp ev).resolve_left (sub_ne_zero.mpr huv.symm))).resolve_left h)⟩
  · rintro ⟨hu,hv⟩ n
    simp only [distinct_formula k u v huv,pow_add]
    have h1 : cU k u v*(u^n*u^t)=cU k u v*u^n := by
      by_cases h : cU k u v=0
      · simp [h]
      · simp [hu h]
    have h2 : cV k u v*(v^n*v^t)=cV k u v*v^n := by
      by_cases h : cV k u v=0
      · simp [h]
      · simp [hv h]
    rw [h1,h2]

theorem source_distinct_period {F : Type*} [Field F] (k u v : F) (huv : u≠v) (hu : u≠0) (hv : v≠0) (t : ℕ) :
    Period (u*v) k (u+v) t ↔
      (u^2≠(1-k)*(u*v) → u^t=1) ∧ (v^2≠(1-k)*(u*v) → v^t=1) := by
  rw [distinct_period k u v huv,coeff_active_u k u v huv hu,coeff_active_v k u v huv hv]

theorem repeated_formula {F : Type*} [Field F] (k r : F) (n : ℕ) :
    D (r*r) k (2*r) n=(2-k+k*(n:F))*r^n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [D]
  | one => simp [D]
  | more n ih₀ ih₁ =>
    rw [D,ih₁,ih₀]
    push_cast
    simp only [pow_succ]
    ring

theorem source_repeated_nonzero {F : Type*} [Field F] (k r : F) (hk : k≠0) (hr : r≠0) (t : ℕ) :
    Period (r*r) k (2*r) t ↔ r^t=1 ∧ (t:F)=0 := by
  constructor
  · intro hp
    have h0 := hp 0
    have h1 := hp 1
    simp only [repeated_formula,Nat.cast_add,Nat.cast_zero,Nat.cast_one,pow_add,pow_zero,pow_one,
      zero_add,mul_zero,add_zero,mul_one] at h0 h1
    have h1' : (2-k+k*(1+(t:F)))*r^t=(2-k+k*1) := by
      apply mul_right_cancel₀ hr
      linear_combination h1
    have he : k*(r^t-1)=0 := by linear_combination h1'-h0
    have hpow := sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left hk)
    rw [hpow] at h0
    have ht : k*(t:F)=0 := by linear_combination h0
    exact ⟨hpow,(mul_eq_zero.mp ht).resolve_left hk⟩
  · rintro ⟨hp,ht⟩ n
    simp [repeated_formula,pow_add,hp,ht,Nat.cast_add]

theorem source_repeated_zero {F : Type*} [Field F] (r : F) (t : ℕ) :
    Period (r*r) 0 (2*r) t ↔ (2:F)=0 ∨ r^t=1 := by
  constructor
  · intro hp
    have h0 := hp 0
    simp [repeated_formula] at h0
    have he : (2:F)*(r^t-1)=0 := by linear_combination h0
    exact (mul_eq_zero.mp he).imp id sub_eq_zero.mp
  · rintro (h|h) n
    · rw [repeated_formula,repeated_formula]
      simp [h]
    · simp [repeated_formula,pow_add,h]

theorem source_zero_parameter {F : Type*} [Field F] (k x : F) (n : ℕ) (hn : 0<n) :
    D 0 k x n=x^n := by
  induction n using Nat.twoStepInduction with
  | zero => omega
  | one => simp [D]
  | more n ih₀ ih₁ => rw [D,ih₁ (by omega),zero_mul,sub_zero,pow_succ]; ring


#print axioms Dickson.period_positive_iff
#print axioms Dickson.distinct_coeff_sum
#print axioms Dickson.distinct_coeff_first
#print axioms Dickson.distinct_formula
#print axioms Dickson.coeff_active_u
#print axioms Dickson.coeff_active_v
#print axioms Dickson.distinct_period
#print axioms Dickson.source_distinct_period
#print axioms Dickson.repeated_formula
#print axioms Dickson.source_repeated_nonzero
#print axioms Dickson.source_repeated_zero
#print axioms Dickson.source_zero_parameter

end Dickson
