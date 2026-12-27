import Mathlib.NumberTheory.BernoulliPolynomials
import Mathlib.RingTheory.PowerSeries.Binomial
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.PowerSeries.Log
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Tactic

noncomputable section
open Finset
open scoped BigOperators
namespace FormalStirling

-- Algebraic Gaussian moments, with no measure or analytic definition.
def moment : ℕ→ℚ
  | 0 => 1
  | 1 => 0
  | n+2 => (n+1 : ℕ) * moment n

theorem moment_even (n : ℕ) : moment (2*n)=(Nat.factorial (2*n):ℚ)/(2^n*Nat.factorial n) := by
  induction n with
  | zero => norm_num [moment]
  | succ n ih =>
    rw [show 2*(n+1)=2*n+2 by omega,moment,ih,Nat.factorial_succ,Nat.factorial_succ,
      Nat.factorial_succ n,pow_succ]
    push_cast
    field_simp
    ring

theorem moment_odd (n : ℕ) : moment (2*n+1)=0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [show 2*(n+1)+1=(2*n+1)+2 by omega,moment,ih,mul_zero]

def gaussian : Polynomial ℚ →ₗ[ℚ] ℚ :=
  Polynomial.lsum (fun n=>moment n • (LinearMap.id : ℚ→ₗ[ℚ]ℚ))

theorem gaussian_monomial (n : ℕ) (a : ℚ) :
    gaussian (Polynomial.monomial n a)=moment n*a := by
  simp [gaussian,Polynomial.sum_monomial_index,smul_eq_mul]

theorem gaussian_ward (P : Polynomial ℚ) :
    gaussian (P.derivative-Polynomial.X*P)=0 := by
  induction P using Polynomial.induction_on' with
  | add p q hp hq =>
    have he : (p+q).derivative-Polynomial.X*(p+q)=
        (p.derivative-Polynomial.X*p)+(q.derivative-Polynomial.X*q) := by
      simp only [map_add,mul_add]; ring
    rw [he,map_add,hp,hq,add_zero]
  | monomial n a =>
    rw [Polynomial.derivative_monomial,Polynomial.X_mul_monomial,map_sub,gaussian_monomial,gaussian_monomial]
    cases n with
    | zero => simp [moment]
    | succ n =>
      rw [show n+1-1=n by omega,moment]
      push_cast
      ring

def gaussianSeries (P : PowerSeries (Polynomial ℚ)) : PowerSeries ℚ :=
  PowerSeries.mk (fun n=>gaussian (PowerSeries.coeff n P))

def wardSeries (P : PowerSeries (Polynomial ℚ)) : PowerSeries (Polynomial ℚ) :=
  PowerSeries.mk (fun n=>(PowerSeries.coeff n P).derivative-Polynomial.X*PowerSeries.coeff n P)

theorem gaussian_series_ward (P : PowerSeries (Polynomial ℚ)) :
    gaussianSeries (wardSeries P)=0 := by
  ext n
  simp [gaussianSeries,wardSeries,gaussian_ward]

open PowerSeries

abbrev PS := PowerSeries ℚ

/-- Actual formal series h/(1+h), using the genuine formal unit inverse. -/
def shift : PS := (PowerSeries.X:PS) * PowerSeries.rescale (-1)
    (PowerSeries.invOneSubPow ℚ 1).val

theorem shift_times_one_add : shift*(1+(PowerSeries.X:PS))=PowerSeries.X := by
  unfold shift
  have h := congrArg (PowerSeries.rescale (-1:ℚ)) (PowerSeries.invOneSubPow ℚ 1).val_inv
  rw [PowerSeries.invOneSubPow_inv_eq_one_sub_pow,pow_one,map_mul,map_sub,map_one,
    PowerSeries.rescale_X] at h
  have he : (1:PS)-PowerSeries.C (-1:ℚ)*PowerSeries.X=1+PowerSeries.X := by simp [sub_neg_eq_add]
  rw [he] at h
  rw [mul_assoc,h,mul_one]

theorem shift_pow (m : ℕ) : shift^m=(PowerSeries.X:PS)^m *
    PowerSeries.rescale (-1) (PowerSeries.invOneSubPow ℚ m).val := by
  unfold shift
  rw [mul_pow,←map_pow,←Units.val_pow_eq_pow_val]
  congr 2
  simp [PowerSeries.invOneSubPow_eq_inv_one_sub_pow]

theorem shift_pow_coeff (m n : ℕ) (hm : 0<m) :
    PowerSeries.coeff n (shift^m)=
      if m≤n then (-1:ℚ)^(n-m) * ((n-1).choose (m-1):ℚ) else 0 := by
  rw [shift_pow,PowerSeries.coeff_X_pow_mul']
  split_ifs with h
  · rw [PowerSeries.coeff_rescale,PowerSeries.invOneSubPow_val_eq_mk_sub_one_add_choose_of_pos ℚ m hm,PowerSeries.coeff_mk]
    rw [show m-1+(n-m)=n-1 by omega]
  · rfl

theorem shift_constant : constantCoeff shift=0 := by simp [shift]

theorem shift_hasSubst : HasSubst shift := HasSubst.of_constantCoeff_zero' shift_constant

theorem substitution_coeff (f : PS) (n : ℕ) :
    PowerSeries.coeff n (f.subst shift)=
      ∑ m∈range (n+1),PowerSeries.coeff m f*PowerSeries.coeff n (shift^m) := by
  rw [PowerSeries.coeff_subst' shift_hasSubst]
  simp only [smul_eq_mul]
  apply finsum_eq_sum_of_support_subset
  intro m hm
  apply mem_range.mpr
  by_contra! h
  have hmpos : 0<m := by omega
  have hn : ¬m≤n := by omega
  rw [Function.mem_support,shift_pow_coeff m n hmpos,if_neg hn,mul_zero] at hm
  exact hm rfl

def delta (f : PS) : PS := f.subst shift-f

theorem delta_coeff (f : PS) (n : ℕ) :
    PowerSeries.coeff (n+1) (delta f)=
      ∑ j∈range n,PowerSeries.coeff (j+1) f *
        ((-1:ℚ)^(n-j) * (n.choose j:ℚ)) := by
  unfold delta
  rw [map_sub,substitution_coeff,sum_range_succ,shift_pow_coeff (n+1) (n+1) (by omega)]
  simp only [le_refl,if_true,tsub_self,pow_zero,Nat.add_sub_cancel,Nat.choose_self,Nat.cast_one,mul_one]
  rw [add_sub_cancel_right,sum_range_succ']
  simp only [pow_zero,PowerSeries.coeff_one,show n+1≠0 by omega,if_false,mul_zero,add_zero]
  apply sum_congr rfl
  intro j hj
  rw [shift_pow_coeff (j+1) (n+1) (by omega)]
  have hj' := mem_range.mp hj
  rw [if_pos (by omega : j+1≤n+1)]
  simp

theorem delta_constant (f : PS) : PowerSeries.coeff 0 (delta f)=0 := by
  unfold delta
  rw [map_sub,substitution_coeff,sum_range_one,pow_zero,PowerSeries.coeff_one]
  simp

-- Exact triangular uniqueness on the genuine substituted formal series.
theorem delta_injective_zero_constant (f g : PS)
    (hf : PowerSeries.coeff 0 f=0) (hg : PowerSeries.coeff 0 g=0)
    (h : delta f=delta g) : f=g := by
  ext k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    by_cases hk : k=0
    · subst k; rw [hf,hg]
    · obtain ⟨n,hn⟩ := Nat.exists_eq_succ_of_ne_zero hk
      subst k
      have he := congrArg (PowerSeries.coeff (n+2)) h
      rw [delta_coeff,delta_coeff,sum_range_succ,sum_range_succ] at he
      have hh : (∑ j∈range n,PowerSeries.coeff (j+1) f *
            ((-1:ℚ)^(n+1-j) * ((n+1).choose j:ℚ))) =
          ∑ j∈range n,PowerSeries.coeff (j+1) g *
            ((-1:ℚ)^(n+1-j) * ((n+1).choose j:ℚ)) := by
        apply sum_congr rfl
        intro j hj
        have hj' := mem_range.mp hj
        rw [ih (j+1) (by omega)]
      rw [hh,add_right_inj] at he
      simp only [Nat.add_sub_cancel_left,pow_one,Nat.choose_succ_self_right] at he
      have hn0 : (n+1:ℚ)≠0 := by positivity
      exact mul_right_cancel₀ (by positivity : (-1:ℚ)*((n+1:ℕ):ℚ)≠0) he

-- Mathlib's actual Bernoulli polynomial, with source B_1(c)=c−1/2.
def BP (c : ℚ) (k : ℕ) : ℚ := (Polynomial.bernoulli k).eval c

theorem BP_zero (c : ℚ) : BP c 0=1 := by simp [BP]

theorem BP_one (c : ℚ) : BP c 1=c-1/2 := by simp [BP]

theorem BP_tail_sum (c : ℚ) (n : ℕ) :
    (∑ j∈range n,((n+2).choose (j+2):ℚ)*BP c (j+2)) =
      (n+2:ℕ)*c^(n+1)-1-(n+2:ℕ)*(c-1/2) := by
  have h := congrArg (Polynomial.eval c) (Polynomial.sum_bernoulli (n+1))
  simp only [Polynomial.eval_finset_sum,Polynomial.eval_smul,smul_eq_mul,Polynomial.eval_monomial] at h
  change (∑ k∈range (n+2),((n+2).choose k:ℚ)*BP c k)=
    (((n+1:ℕ):ℚ)+1)*c^(n+1) at h
  rw [sum_range_succ',sum_range_succ'] at h
  simp only [Nat.zero_add, BP_zero,BP_one,Nat.choose_zero_right,Nat.choose_one_right,Nat.cast_one,mul_one,show ∀ j : ℕ, j+1+1=j+2 by omega] at h
  push_cast at h ⊢
  linarith

theorem choose_up (n j : ℕ) :
    ((n.choose j:ℚ) * ((n+1:ℕ):ℚ)) =
      (((n+1).choose (j+1):ℚ) * ((j+1:ℕ):ℚ)) := by
  exact_mod_cast ((Nat.choose_mul_succ_eq n j).trans (Nat.choose_succ_right_eq (n+1) j).symm)

theorem choose_ratio (n j : ℕ) :
    (n.choose j:ℚ)/(((j+1:ℕ):ℚ)*((j+2:ℕ):ℚ))=
      ((n+2).choose (j+2):ℚ)/(((n+1:ℕ):ℚ)*((n+2:ℕ):ℚ)) := by
  have h1 := choose_up n j
  have h2 := choose_up (n+1) (j+1)
  push_cast at h1 h2 ⊢
  field_simp
  linear_combination (n+2:ℚ)*h1+(j+1:ℚ)*h2

/-- Exact Bernoulli exponent series in the requested shift family. -/
def bernoulliSeries (c : ℚ) : PS := PowerSeries.mk (fun n=>
  if n=0 then 0 else (-1:ℚ)^(n+1)*BP c (n+1)/((n:ℚ)*((n+1:ℕ):ℚ)))

def dividedLog : PS := PowerSeries.mk (fun n=>PowerSeries.coeff (n+1) (PowerSeries.log ℚ))

theorem dividedLog_exact : (PowerSeries.X:PS)*dividedLog=PowerSeries.log ℚ := by
  ext n
  cases n with
  | zero => simp
  | succ n =>
    rw [←pow_one (PowerSeries.X:PS),PowerSeries.coeff_X_pow_mul']
    simp [dividedLog]

/-- Actual formal right side R_c = 1 − (1/h+c+1/2)log(1+h)+log(1+ch). -/
def rhsSeries (c : ℚ) : PS :=
  1-dividedLog-PowerSeries.C (c+1/2)*PowerSeries.log ℚ+
    PowerSeries.rescale c (PowerSeries.log ℚ)

theorem rhs_zero (c : ℚ) : PowerSeries.coeff 0 (rhsSeries c)=0 := by
  unfold rhsSeries
  rw [map_add,map_sub,map_sub,PowerSeries.coeff_one,dividedLog,PowerSeries.coeff_mk,
    PowerSeries.coeff_C_mul,PowerSeries.coeff_rescale]
  norm_num [PowerSeries.coeff_log]

theorem rhs_succ_coeff (c : ℚ) (n : ℕ) :
    PowerSeries.coeff (n+1) (rhsSeries c)=
      (-1:ℚ)^(n+2)*(1/((n+2:ℕ):ℚ)-(c+1/2)/((n+1:ℕ):ℚ)+
          c^(n+1)/((n+1:ℕ):ℚ)) := by
  unfold rhsSeries
  rw [map_add,map_sub,map_sub,PowerSeries.coeff_one,if_neg (by omega),
    dividedLog,PowerSeries.coeff_mk,PowerSeries.coeff_C_mul,PowerSeries.coeff_rescale]
  simp only [PowerSeries.coeff_log,show n+1≠0 by omega,show n+1+1≠0 by omega,if_false,
    Algebra.algebraMap_self,RingHom.id_apply]
  rw [show n+1+1+1=n+2+1 by omega,pow_succ]
  push_cast
  ring

theorem bern_delta_succ_coeff (c : ℚ) (n : ℕ) :
    PowerSeries.coeff (n+1) (delta (bernoulliSeries c))=
      ((-1:ℚ)^(n+2)/(((n+1:ℕ):ℚ)*((n+2:ℕ):ℚ)))*
        ∑ j∈range n,((n+2).choose (j+2):ℚ)*BP c (j+2) := by
  rw [delta_coeff,mul_sum]
  apply sum_congr rfl
  intro j hj
  have hj' := mem_range.mp hj
  simp only [bernoulliSeries,PowerSeries.coeff_mk,show j+1≠0 by omega,if_false]
  have hpow : (-1:ℚ)^(j+1+1)*(-1)^(n-j)=(-1)^(n+2) := by
    rw [←pow_add]
    congr 1
    omega
  calc
    (-1:ℚ)^(j+1+1)*BP c (j+1+1)/(((j+1:ℕ):ℚ)*((j+1+1:ℕ):ℚ))*
        ((-1:ℚ)^(n-j)*(n.choose j:ℚ)) =
        ((-1:ℚ)^(j+1+1)*(-1)^(n-j))*BP c (j+2)*
          ((n.choose j:ℚ)/(((j+1:ℕ):ℚ)*((j+2:ℕ):ℚ))) := by ring
    _ = _ := by rw [hpow,choose_ratio]; ring

-- Actual formal power series functional equation and unique solution.
theorem bernoulli_solves (c : ℚ) : delta (bernoulliSeries c)=rhsSeries c := by
  ext k
  cases k with
  | zero => rw [delta_constant,rhs_zero]
  | succ n =>
    rw [bern_delta_succ_coeff,BP_tail_sum,rhs_succ_coeff]
    push_cast
    field_simp
    ring

theorem bernoulli_unique (c : ℚ) (f : PS) (hf : PowerSeries.coeff 0 f=0)
    (h : delta f=rhsSeries c) : f=bernoulliSeries c := by
  apply delta_injective_zero_constant f (bernoulliSeries c) hf
  · simp [bernoulliSeries]
  · rw [h,bernoulli_solves]

#print axioms moment_even
#print axioms moment_odd
#print axioms gaussian_monomial
#print axioms gaussian_ward
#print axioms gaussian_series_ward
#print axioms shift_times_one_add
#print axioms shift_pow
#print axioms shift_pow_coeff
#print axioms shift_constant
#print axioms shift_hasSubst
#print axioms substitution_coeff
#print axioms delta_coeff
#print axioms delta_constant
#print axioms delta_injective_zero_constant
#print axioms BP_zero
#print axioms BP_one
#print axioms BP_tail_sum
#print axioms choose_up
#print axioms choose_ratio
#print axioms dividedLog_exact
#print axioms rhs_zero
#print axioms rhs_succ_coeff
#print axioms bern_delta_succ_coeff
#print axioms bernoulli_solves
#print axioms bernoulli_unique

end FormalStirling
