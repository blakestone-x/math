import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.OfFn
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

noncomputable section
open Polynomial
namespace BinomialCollatz
abbrev P := Polynomial (ZMod 2)
abbrev Xp : P := X

theorem binary (a : ZMod 2) : a=0 ∨ a=1 := by
  fin_cases a
  · exact Or.inl rfl
  · exact Or.inr rfl

theorem twice_zero (a : P) : a+a=0 := by
  rw [←two_mul]
  have h : (2:P)=0 := by exact CharP.cast_eq_zero P 2
  rw [h,zero_mul]

theorem add_cancel_twice (a b : P) : a+b+b=a := by rw [add_assoc,twice_zero,add_zero]

def m (d : ℕ) : P := 1+X^d
def D (d : ℕ) : P := m d+X
def L (d : ℕ) : P := D d*X+1
def N (d : ℕ) (f : P) : P := D d*f+1

def T (d : ℕ) (f : P) : P :=
  if f.coeff 0=0 then f.divX else (m d*f+1).divX

def A (d : ℕ) (p : P) : P :=
  if p.coeff 0=0 then (m d*p).divX else (p+1+X).divX

def block (d : ℕ) (r : P) : P :=
  if r.coeff 0=0 then ((1+X)^d*r).divX else ((1+X)*r+1).divX

def substPow (d : ℕ) : P →+* P := compRingHom (X^d)
def Q (d : ℕ) : P := (1+X)^d+X

theorem eval_m (d : ℕ) (hd : 0<d) : (m d).coeff 0=1 := by
  rw [coeff_zero_eq_eval_zero]
  simp [m,zero_pow (Nat.ne_of_gt hd)]

theorem eval_D (d : ℕ) (hd : 0<d) : (D d).coeff 0=1 := by
  simp [D,eval_m d hd]

theorem eval_N (d : ℕ) (hd : 0<d) (f : P) : (N d f).coeff 0=f.coeff 0+1 := by
  simp [N,eval_D d hd]

theorem x_mul_div_of_zero (p : P) (hp : p.coeff 0=0) : X* p.divX=p := by
  simpa [hp] using X_mul_divX_add p

theorem divX_mul_X_right (p : P) : (p*X).divX=p := by
  apply mul_left_cancel₀ (X_ne_zero : (X:P)≠0)
  rw [x_mul_div_of_zero _ (by simp [coeff_zero_eq_eval_zero]),mul_comm p]

theorem divX_shift (k : ℕ) (p : P) : (X^(k+1)*p).divX=X^k*p := by
  have h : (X:P)^(k+1)*p=(X^k*p)*X := by rw [pow_succ]; ring
  rw [h,divX_mul_X_right]

theorem original_step (d : ℕ) (hd : 0<d) (f : P) :
    X*T d f=if f.coeff 0=0 then f else m d*f+1 := by
  unfold T
  split_ifs with h
  · exact x_mul_div_of_zero f h
  · have h1 := (binary (f.coeff 0)).resolve_left h
    apply x_mul_div_of_zero
    rw [coeff_zero_eq_eval_zero,eval_add,eval_mul,eval_one,←coeff_zero_eq_eval_zero,←coeff_zero_eq_eval_zero,eval_m d hd,h1]
    decide

theorem numerator_step (d : ℕ) (hd : 0<d) (f : P) : N d (T d f)=A d (N d f) := by
  have h := original_step d hd f
  by_cases hf : f.coeff 0=0
  · have hN : (N d f).coeff 0≠0 := by rw [eval_N d hd,hf,zero_add]; decide
    rw [if_pos hf] at h
    unfold A
    rw [if_neg hN]
    apply mul_left_cancel₀ (X_ne_zero : (X:P)≠0)
    have h0 : (N d f+1+X).coeff 0=0 := by simp [eval_N d hd,hf,coeff_add]; decide
    rw [x_mul_div_of_zero _ h0]
    unfold N
    calc
      _ = D d*(X*T d f)+X := by ring
      _ = D d*f+X := by rw [h]
      _ = _ := by rw [add_cancel_twice]
  · have h1 := (binary (f.coeff 0)).resolve_left hf
    have hN : (N d f).coeff 0=0 := by rw [eval_N d hd,h1]; decide
    rw [if_neg hf] at h
    unfold A
    rw [if_pos hN]
    apply mul_left_cancel₀ (X_ne_zero : (X:P)≠0)
    rw [x_mul_div_of_zero _ (by rw [coeff_zero_eq_eval_zero,eval_mul,←coeff_zero_eq_eval_zero,←coeff_zero_eq_eval_zero,hN,mul_zero])]
    unfold N
    calc
      _ = D d*(X*T d f)+X := by ring
      _ = D d*(m d*f+1)+X := by rw [h]
      _ = _ := by
        have ht : (2:P)=0 := CharP.cast_eq_zero P 2
        unfold D
        ring_nf
        rw [ht,mul_zero,add_zero]
theorem T_pow (d k : ℕ) (hk : 0<k) : T d (X^k)=X^(k-1) := by
  unfold T
  rw [if_pos (by rw [coeff_X_pow,if_neg (by omega)]),divX_X_pow,if_neg (by omega)]

theorem T_one_pos (d : ℕ) (hd : 0<d) : T d 1=X^(d-1) := by
  unfold T m
  rw [if_neg (by simp only [coeff_one]; decide),mul_one]
  have h : (1+(X:P)^d)+1=X^d := by rw [add_comm 1 (X^d),add_assoc,twice_zero,add_zero]
  rw [h,divX_X_pow,if_neg (by omega)]

theorem iterate_numerator (d : ℕ) (hd : 0<d) (k : ℕ) (f : P) :
    N d ((T d)^[k] f)=(A d)^[k] (N d f) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Function.iterate_succ_apply',Function.iterate_succ_apply',numerator_step d hd,ih]

theorem A_zero (d : ℕ) : A d 0=0 := by simp [A]

theorem perturb (d k : ℕ) (a h : P) :
    A d (a+X^(k+1)*h)= A d a+X^k*(if a.coeff 0=0 then m d*h else h) := by
  have hcoeff : (a+X^(k+1)*h).coeff 0=a.coeff 0 := by
    simp [coeff_zero_eq_eval_zero]
  unfold A
  rw [hcoeff]
  split_ifs with ha
  · rw [mul_add]
    have he : m d*(X^(k+1)*h)=X^(k+1)*(m d*h) := by ring
    rw [he,divX_add,divX_shift]
  · have he : (a+X^(k+1)*h+1+X)=(a+1+X)+X^(k+1)*h := by ring
    rw [he,divX_add,divX_shift]

theorem iterate_zero_perturb (d k : ℕ) (h : P) :
    (A d)^[k] (X^k*h)=m d^k*h := by
  induction k generalizing h with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply]
    have he : A d (X^(k+1)*h)=X^k*(m d*h) := by
      have hh := perturb d k 0 h
      simpa [A_zero] using hh
    rw [he,ih,pow_succ,mul_assoc]

theorem even_pow_numerator_perturb (d : ℕ) (hd : 0<d) (j k : ℕ) (hj : j<k)
    (h : P) :
    (A d)^[j] (N d (X^k)+X^j*h)=N d (X^(k-j))+h := by
  induction j generalizing k h with
  | zero => simp
  | succ j ih =>
    rw [Function.iterate_succ_apply]
    have hcoeff : (N d (X^k)).coeff 0≠0 := by
      rw [eval_N d hd,coeff_X_pow,if_neg (by omega),zero_add]
      decide
    rw [perturb,if_neg hcoeff,←numerator_step d hd,T_pow d k (by omega),
      ih (k-1) (by omega)]
    have hk : k-1-j=k-(j+1) := by omega
    rw [hk]

theorem odd_cycle_perturb (d : ℕ) (hd : 2≤d) (h : P) :
    (A d)^[d] (L d+X^d*h)=L d+m d*h := by
  have hd0 : 0<d := by omega
  have hL : L d=N d X := rfl
  have h1 : (L d).coeff 0≠0 := by
    rw [hL,eval_N d hd0,coeff_X_zero,zero_add]
    decide
  have h2 : (N d 1).coeff 0=0 := by rw [eval_N d hd0]; simp; decide
  have hd' : d=d-1+1 := by omega
  have hd'' : d-1=d-2+1 := by omega
  have hs1 := perturb d (d-1) (L d) h
  rw [←hd',if_neg h1,hL,←numerator_step d hd0] at hs1
  have ht : T d X=1 := by simpa using T_pow d 1 (by omega)
  rw [ht,←hL] at hs1
  have hs2 := perturb d (d-2) (N d 1) h
  rw [←hd'',if_pos h2,←numerator_step d hd0,T_one_pos d hd0] at hs2
  calc
    _ = (A d)^[d-1] (A d (L d+X^d*h)) := by
      rw [←Function.iterate_succ_apply,Nat.succ_eq_add_one,←hd']
    _ = (A d)^[d-1] (N d 1+X^(d-1)*h) := by rw [hs1]
    _ = (A d)^[d-2] (A d (N d 1+X^(d-1)*h)) := by
      rw [←Function.iterate_succ_apply,Nat.succ_eq_add_one,←hd'']
    _ = (A d)^[d-2] (N d (X^(d-1))+X^(d-2)*(m d*h)) := by rw [hs2]
    _ = L d+m d*h := by
      rw [even_pow_numerator_perturb d hd0 (d-2) (d-1) (by omega)]
      have he : d-1-(d-2)=1 := by omega
      rw [he,pow_one,←hL]

theorem substPow_zero_coeff (d : ℕ) (hd : 0<d) (r : P) :
    (substPow d r).coeff 0=r.coeff 0 := by
  change (r.comp (X^d)).coeff 0=_
  rw [coeff_zero_eq_eval_zero,eval_comp]
  simp [zero_pow (Nat.ne_of_gt hd),coeff_zero_eq_eval_zero]

@[simp] theorem substPow_X (d : ℕ) : substPow d X=X^d := by
  change (X:P).comp (X^d)=_
  simp

@[simp] theorem substPow_one_add_X (d : ℕ) : substPow d (1+X)=m d := by
  simp [m]

theorem substPow_divX (d : ℕ) (r : P) (hr : r.coeff 0=0) :
    X^d * substPow d r.divX = substPow d r := by
  rw [←substPow_X,←map_mul,x_mul_div_of_zero r hr]

theorem block_even (d : ℕ) (r : P) (hr : r.coeff 0=0) :
    block d r=(1+X)^d*r.divX := by
  unfold block
  rw [if_pos hr]
  apply mul_left_cancel₀ (X_ne_zero : (X:P)≠0)
  have h0 : (((1+X)^d*r):P).coeff 0=0 := by simp [hr]
  rw [x_mul_div_of_zero _ h0]
  calc
    _ = (1+X)^d*(X*r.divX) := by rw [x_mul_div_of_zero r hr]
    _ = _ := by ring

theorem block_odd (d : ℕ) (r : P) (hr : r.coeff 0=1) :
    block d r=1+(1+X)*(r+1).divX := by
  unfold block
  have hr' : r.coeff 0≠0 := by rw [hr]; decide
  rw [if_neg hr']
  have h0 : (r+1).coeff 0=0 := by simp [hr,coeff_add]; decide
  have h1 : ((1+X)*r+1 : P).coeff 0=0 := by simp [hr,coeff_add]; decide
  apply mul_left_cancel₀ (X_ne_zero : (X:P)≠0)
  rw [x_mul_div_of_zero _ h1]
  symm
  calc
    _ = X+(1+X)*(X*(r+1).divX) := by ring
    _ = X+(1+X)*(r+1) := by rw [x_mul_div_of_zero _ h0]
    _ = _ := by
      have ht : (2:P)=0 := CharP.cast_eq_zero P 2
      ring_nf
      rw [ht,mul_zero,add_zero]

theorem block_conjugate_numerator (d : ℕ) (hd : 2≤d) (r : P) :
    (A d)^[d] (L d*substPow d r)=L d*substPow d (block d r) := by
  have hd0 : 0<d := by omega
  rcases binary (r.coeff 0) with hr|hr
  · have he := substPow_divX d r hr
    have hp : L d*substPow d r=X^d*(L d*substPow d r.divX) := by
      rw [←he]
      ring
    rw [hp,iterate_zero_perturb,block_even d r hr,map_mul,map_pow,substPow_one_add_X]
    ring
  · have h0 : (r+1).coeff 0=0 := by simp [hr,coeff_add]; decide
    have he := substPow_divX d (r+1) h0
    have hp : L d*substPow d r=L d+X^d*(L d*substPow d (r+1).divX) := by
      calc
        _ = L d+L d*substPow d (r+1) := by
          rw [map_add,map_one,mul_add,mul_one,add_comm (L d) (L d*substPow d r+L d),add_cancel_twice]
        _ = _ := by rw [←he]; ring
    rw [hp,odd_cycle_perturb d hd,block_odd d r hr,map_add,map_one,map_mul,substPow_one_add_X]
    ring

theorem actual_block_conjugacy (d : ℕ) (hd : 2≤d) (r f : P)
    (hf : N d f=L d*substPow d r) :
    N d ((T d)^[d] f)=L d*substPow d (block d r) := by
  rw [iterate_numerator d (by omega),hf,block_conjugate_numerator d hd]

theorem sub_as_add (a b : P) : a-b=a+b := by
  have h : -b=b := by exact neg_eq_of_add_eq_zero_right (twice_zero b)
  rw [sub_eq_add_neg,h]

theorem Q_subst_divisible (d : ℕ) : D d ∣ substPow d (Q d) := by
  have h := sub_dvd_pow_sub_pow (m d) (X:P) d
  rw [sub_as_add,sub_as_add] at h
  simpa [D,Q,map_pow] using h

def familyR (d : ℕ) (s : P) : P := 1+Q d*s

theorem family_start_exists (d : ℕ) (s : P) :
    ∃ f : P, N d f=L d*substPow d (familyR d s) := by
  obtain ⟨h,hh⟩ := Q_subst_divisible d
  refine ⟨X+L d*h*substPow d s,?_⟩
  unfold N familyR
  rw [map_add,map_one,map_mul,hh]
  unfold L
  ring

theorem degree_m (d : ℕ) : (m d).natDegree=d := by
  unfold m
  rw [add_comm]
  simpa only [←C_1] using (natDegree_X_pow_add_C (n:=d) (r:=(1:ZMod 2)))

theorem degree_D (d : ℕ) (hd : 2≤d) : (D d).natDegree=d := by
  unfold D
  rw [natDegree_add_eq_left_of_natDegree_lt]
  · exact degree_m d
  · rw [natDegree_X,degree_m]; omega

theorem degree_L (d : ℕ) (hd : 2≤d) : (L d).natDegree=d+1 := by
  unfold L
  rw [←C_1,natDegree_add_C,natDegree_mul (by
      intro h; have hh := degree_D d hd; simp [h] at hh; omega) X_ne_zero,
    degree_D d hd,natDegree_X]

theorem degree_Q (d : ℕ) (hd : 2≤d) : (Q d).natDegree=d := by
  unfold Q
  have hbase : ((1+X):P).natDegree=1 := by rw [add_comm,←C_1,natDegree_X_add_C]
  rw [natDegree_add_eq_left_of_natDegree_lt,natDegree_pow,hbase,mul_one]
  rw [natDegree_X,natDegree_pow,hbase,mul_one]
  omega

theorem degree_familyR (d : ℕ) (hd : 2≤d) (s : P) (hs : s≠0) :
    (familyR d s).natDegree=d+s.natDegree := by
  unfold familyR
  rw [←C_1,natDegree_C_add,natDegree_mul (by
      intro h; have hh := degree_Q d hd; simp [h] at hh; omega) hs,degree_Q d hd]

theorem degree_encoded (d : ℕ) (hd : 2≤d) (r f : P) (hr : 0<r.natDegree)
    (hf : N d f=L d*substPow d r) : f.natDegree=d*r.natDegree+1 := by
  have hsub : (substPow d r).natDegree=r.natDegree*d := by
    change (r.comp (X^d)).natDegree=_
    rw [natDegree_comp,natDegree_X_pow]
  have hL : L d≠0 := by intro h; have hh := degree_L d hd; simp [h] at hh
  have hR : substPow d r≠0 := by
    intro h
    simp [h] at hsub
    omega
  have hh := congrArg natDegree hf
  rw [natDegree_mul hL hR,degree_L d hd,hsub] at hh
  have hD : D d≠0 := by intro h; have hh := degree_D d hd; simp [h] at hh; omega
  have hfn : f≠0 := by intro h; simp [N,h] at hh; omega
  unfold N at hh
  rw [←C_1,natDegree_add_C,natDegree_mul hD hfn,degree_D d hd] at hh
  rw [Nat.mul_comm]
  omega

theorem family_start_degree (d : ℕ) (hd : 2≤d) (s f : P) (hs : s≠0)
    (hf : N d f=L d*substPow d (familyR d s)) :
    f.natDegree=d*d+d*s.natDegree+1 := by
  rw [degree_encoded d hd _ f (by rw [degree_familyR d hd s hs]; omega) hf,
    degree_familyR d hd s hs,Nat.mul_add]
theorem degree_one_add_X : ((1+X):P).natDegree=1 := by
  rw [add_comm,←C_1,natDegree_X_add_C]

theorem degree_block (d : ℕ) (_hd : 2≤d) (r : P) (hr : 0<r.natDegree) :
    (block d r).natDegree=if r.coeff 0=0 then r.natDegree+d-1 else r.natDegree := by
  have hr0 : r≠0 := by intro h; simp [h] at hr
  have hb : ((1+X):P)≠0 := by intro h; have hh := degree_one_add_X; simp [h] at hh
  unfold block
  split_ifs with h
  · rw [natDegree_divX_eq_natDegree_tsub_one,natDegree_mul (pow_ne_zero _ hb) hr0,
      natDegree_pow,degree_one_add_X,mul_one,Nat.add_comm d]
  · rw [natDegree_divX_eq_natDegree_tsub_one,←C_1,natDegree_add_C,C_1,natDegree_mul hb hr0,
      degree_one_add_X]
    omega

theorem block_degree_mono (d : ℕ) (hd : 2≤d) (r : P) (hr : 0<r.natDegree) :
    r.natDegree≤(block d r).natDegree := by
  rw [degree_block d hd r hr]
  split_ifs <;> omega

theorem block_odd_valuation_drop (d : ℕ) (_hd : 2≤d) (r : P) (hr : 0<r.natDegree)
    (hodd : r.coeff 0=1) :
    (block d r+1).natTrailingDegree < (r+1).natTrailingDegree := by
  have hr1 : r+1≠0 := by
    intro h
    have he : r=1 := by
      have hh := congrArg (fun x : P=>x+1) h
      change r+1+1=0+1 at hh
      rwa [add_cancel_twice,zero_add] at hh
    simp [he] at hr
  have hconst : (r+1).coeff 0=0 := by simp [hodd,coeff_add]; decide
  have hdiv : (r+1).divX≠0 := by
    intro h
    have hh := x_mul_div_of_zero (r+1) hconst
    rw [h,mul_zero] at hh
    exact hr1 hh.symm
  have hb : ((1+X):P)≠0 := by intro h; have hh := degree_one_add_X; simp [h] at hh
  have ht : ((1+X):P).natTrailingDegree=0 := by
    rw [natTrailingDegree_eq_zero]
    right
    simp
  have htX : (X:P).natTrailingDegree=1 := by simp
  have he : block d r+1=(1+X)*(r+1).divX := by
    rw [block_odd d r hodd,add_comm 1 ((1+X)*(r+1).divX),add_cancel_twice]
  have hv := congrArg natTrailingDegree (x_mul_div_of_zero (r+1) hconst)
  rw [natTrailingDegree_mul X_ne_zero hdiv,htX] at hv
  rw [he,natTrailingDegree_mul hb hdiv,ht,zero_add]
  omega

theorem eventual_block_increase (d : ℕ) (hd : 2≤d) (r : P) (hr : 0<r.natDegree) :
    ∃ j : ℕ, r.natDegree<((block d)^[j] r).natDegree := by
  generalize hv : (r+1).natTrailingDegree=k
  induction k using Nat.strong_induction_on generalizing r with
  | h k ih =>
    rcases binary (r.coeff 0) with he|ho
    · refine ⟨1,?_⟩
      rw [Function.iterate_one,degree_block d hd r hr,if_pos he]
      omega
    · have hm := block_degree_mono d hd r hr
      have hdrop := block_odd_valuation_drop d hd r hr ho
      obtain ⟨j,hj⟩ := ih (block d r+1).natTrailingDegree (by omega)
        (block d r) (by omega) rfl
      refine ⟨j+1,?_⟩
      rw [Function.iterate_succ_apply]
      omega

theorem iterate_block_mono (d : ℕ) (hd : 2≤d) (r : P) (hr : 0<r.natDegree) (k : ℕ) :
    r.natDegree≤((block d)^[k] r).natDegree := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply']
    exact ih.trans (block_degree_mono d hd _ (by omega))

theorem block_unbounded (d : ℕ) (hd : 2≤d) (r : P) (hr : 0<r.natDegree) (M : ℕ) :
    ∃ k : ℕ, M≤((block d)^[k] r).natDegree := by
  induction M with
  | zero => exact ⟨0,Nat.zero_le _⟩
  | succ M ih =>
    obtain ⟨k,hk⟩ := ih
    have hm := iterate_block_mono d hd r hr k
    obtain ⟨j,hj⟩ := eventual_block_increase d hd ((block d)^[k] r) (by omega)
    refine ⟨j+k,?_⟩
    rw [Function.iterate_add_apply]
    omega

theorem block_divergence (d : ℕ) (hd : 2≤d) (r : P) (hr : 0<r.natDegree) (M : ℕ) :
    ∃ k₀ : ℕ, ∀ k≥k₀, M≤((block d)^[k] r).natDegree := by
  obtain ⟨k₀,hk₀⟩ := block_unbounded d hd r hr M
  refine ⟨k₀,?_⟩
  intro k hk
  have hpos := iterate_block_mono d hd r hr k₀
  have h := iterate_block_mono d hd ((block d)^[k₀] r) (by omega) (k-k₀)
  rw [←Function.iterate_add_apply,Nat.sub_add_cancel hk] at h
  exact hk₀.trans h

theorem T_degree_loss (d : ℕ) (hd : 0<d) (f : P) :
    f.natDegree≤(T d f).natDegree+1 := by
  unfold T
  split_ifs with h
  · rw [natDegree_divX_eq_natDegree_tsub_one]
    omega
  · have hf : f≠0 := by intro hh; simp [hh] at h
    have hm : m d≠0 := by intro hh; have he := degree_m d; simp [hh] at he; omega
    rw [natDegree_divX_eq_natDegree_tsub_one,←C_1,natDegree_add_C]
    rw [natDegree_mul hm hf,degree_m]
    omega

theorem T_iter_degree_loss (d : ℕ) (hd : 0<d) (f : P) (k : ℕ) :
    f.natDegree≤((T d)^[k] f).natDegree+k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply']
    have h := T_degree_loss d hd ((T d)^[k] f)
    omega

theorem iterate_block_encoded (d : ℕ) (hd : 2≤d) (r f : P)
    (hf : N d f=L d*substPow d r) (k : ℕ) :
    N d ((T d)^[d*k] f)=L d*substPow d ((block d)^[k] r) := by
  induction k with
  | zero => simpa
  | succ k ih =>
    rw [Nat.mul_succ,Nat.add_comm (d*k),Function.iterate_add_apply,
      Function.iterate_succ_apply']
    exact actual_block_conjugacy d hd _ _ ih

theorem full_orbit_divergence (d : ℕ) (hd : 2≤d) (r f : P)
    (hr : 0<r.natDegree) (hf : N d f=L d*substPow d r) (M : ℕ) :
    ∃ k₀ : ℕ, ∀ k≥k₀, M≤((T d)^[k] f).natDegree := by
  obtain ⟨j,hj⟩ := block_divergence d hd r hr (M+d)
  refine ⟨d*j,?_⟩
  intro k hk
  let q := k/d
  let a := k%d
  have hq : j≤q := (Nat.le_div_iff_mul_le (by omega : 0<d)).mpr (by rwa [Nat.mul_comm])
  have ha : a<d := Nat.mod_lt _ (by omega)
  have hk' : k=a+d*q := (Nat.mod_add_div k d).symm
  have hdeg : (((T d)^[d*q] f)).natDegree=d*((block d)^[q] r).natDegree+1 :=
    degree_encoded d hd _ _ (by
      have h := iterate_block_mono d hd r hr q
      omega) (iterate_block_encoded d hd r f hf q)
  have hl := T_iter_degree_loss d (by omega) ((T d)^[d*q] f) a
  rw [←Function.iterate_add_apply,←hk'] at hl
  have hbig : M+d≤((block d)^[q] r).natDegree := hj q hq
  have hmult : ((block d)^[q] r).natDegree≤d*((block d)^[q] r).natDegree := by
    nth_rw 1 [←one_mul (((block d)^[q] r).natDegree)]
    exact Nat.mul_le_mul_right _ (by omega)
  omega

theorem all_family_divergent (d : ℕ) (hd : 2≤d) (s : P) (hs : s≠0) :
    ∃ f : P, N d f=L d*substPow d (familyR d s) ∧
      f.natDegree=d*d+d*s.natDegree+1 ∧
      ∀ M : ℕ, ∃ k₀ : ℕ, ∀ k≥k₀, M≤((T d)^[k] f).natDegree := by
  obtain ⟨f,hf⟩ := family_start_exists d s
  refine ⟨f,hf,family_start_degree d hd s f hs hf,?_⟩
  exact full_orbit_divergence d hd _ f (by rw [degree_familyR d hd s hs]; omega) hf

theorem every_degree_has_divergent_start (d : ℕ) (hd : 2≤d) :
    ∃ f : P, f.natDegree=d*d+1 ∧
      ∀ M : ℕ, ∃ k₀ : ℕ, ∀ k≥k₀, M≤((T d)^[k] f).natDegree := by
  obtain ⟨f,_,hf,hdiv⟩ := all_family_divergent d hd 1 one_ne_zero
  exact ⟨f,by simpa using hf,hdiv⟩

theorem substPow_injective (d : ℕ) (hd : 0<d) : Function.Injective (substPow d) := by
  intro a b hab
  have h : substPow d (a-b)=0 := by rw [map_sub,hab,sub_self]
  change (a-b).comp (X^d)=0 at h
  rcases comp_eq_zero_iff.mp h with hz|⟨_,he⟩
  · exact sub_eq_zero.mp hz
  · have hh := congrArg natDegree he
    rw [natDegree_X_pow,natDegree_C] at hh
    omega

theorem family_encoding_injective (d : ℕ) (hd : 2≤d) (s s' f : P)
    (hs : N d f=L d*substPow d (familyR d s))
    (hs' : N d f=L d*substPow d (familyR d s')) : s=s' := by
  have hL : L d≠0 := by intro h; have he := degree_L d hd; simp [h] at he
  have hQ : Q d≠0 := by intro h; have he := degree_Q d hd; simp [h] at he; omega
  have h := substPow_injective d (by omega) (mul_left_cancel₀ hL (hs.symm.trans hs'))
  exact mul_left_cancel₀ hQ (add_left_cancel h)

def start (d : ℕ) (s : P) : P := Classical.choose (family_start_exists d s)

theorem start_encoded (d : ℕ) (s : P) : N d (start d s)=L d*substPow d (familyR d s) :=
  Classical.choose_spec (family_start_exists d s)

theorem start_injective (d : ℕ) (hd : 2≤d) : Function.Injective (start d) := by
  intro s s' h
  exact family_encoding_injective d hd s s' (start d s) (start_encoded d s)
    (h ▸ start_encoded d s')

theorem start_divergent (d : ℕ) (hd : 2≤d) (s : P) (hs : s≠0) (M : ℕ) :
    ∃ k₀ : ℕ, ∀ k≥k₀, M≤((T d)^[k] (start d s)).natDegree :=
  full_orbit_divergence d hd _ _ (by rw [degree_familyR d hd s hs]; omega) (start_encoded d s) M

theorem prepend_even (d k : ℕ) (f : P) : (T d)^[k] (X^k*f)=f := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply]
    have hstep : T d (X^(k+1)*f)=X^k*f := by
      unfold T
      rw [if_pos (by simp [coeff_zero_eq_eval_zero]),divX_shift]
    rw [hstep,ih]

theorem prepend_divergent (d k : ℕ) (f : P)
    (hf : ∀ M : ℕ, ∃ k₀ : ℕ, ∀ j≥k₀, M≤((T d)^[j] f).natDegree) :
    ∀ M : ℕ, ∃ k₀ : ℕ, ∀ j≥k₀, M≤((T d)^[j] (X^k*f)).natDegree := by
  intro M
  obtain ⟨j₀,hj₀⟩ := hf M
  refine ⟨j₀+k,?_⟩
  intro j hj
  have he : j=j-k+k := by omega
  conv_rhs => rw [he]
  rw [Function.iterate_add_apply,prepend_even]
  exact hj₀ _ (by omega)

def monicBits (j : ℕ) (bits : Fin j→ZMod 2) : P :=
  Polynomial.ofFn (j+1) (Fin.lastCases 1 bits)

theorem monicBits_degree (j : ℕ) (bits : Fin j→ZMod 2) : (monicBits j bits).natDegree=j := by
  have h := ofFn_natDegree_lt (by omega : 1≤j+1) (Fin.lastCases (1:ZMod 2) bits)
  change (monicBits j bits).natDegree<j+1 at h
  have hc : (monicBits j bits).coeff j=1 := by
    unfold monicBits
    rw [ofFn_coeff_eq_val_of_lt _ (by omega)]
    exact Fin.lastCases_last
  have hle : j≤(monicBits j bits).natDegree := le_natDegree_of_ne_zero (by rw [hc]; decide)
  omega

theorem monicBits_nonzero (j : ℕ) (bits : Fin j→ZMod 2) : monicBits j bits≠0 := by
  intro h
  have hh := congrArg (fun p : P=>p.coeff j) h
  change (monicBits j bits).coeff j=0 at hh
  unfold monicBits at hh
  rw [ofFn_coeff_eq_val_of_lt _ (by omega)] at hh
  change Fin.lastCases (1:ZMod 2) bits (Fin.last j)=(0:ZMod 2) at hh
  rw [Fin.lastCases_last] at hh
  exact one_ne_zero hh

theorem monicBits_injective (j : ℕ) : Function.Injective (monicBits j) := by
  intro a b h
  have he := injective_ofFn (R:=ZMod 2) (j+1) h
  funext i
  have hi := congrFun he (Fin.castSucc i)
  simpa only [Fin.lastCases_castSucc] using hi

theorem divergent_many_exact_degree (d : ℕ) (hd : 2≤d) (j r : ℕ) :
    ∃ F : (Fin j→ZMod 2) → P, Function.Injective F ∧
      ∀ bits, (F bits).natDegree=d*d+d*j+1+r ∧
      ∀ M : ℕ, ∃ k₀ : ℕ, ∀ k≥k₀, M≤((T d)^[k] (F bits)).natDegree := by
  let F := fun bits : Fin j→ZMod 2=>X^r*start d (monicBits j bits)
  refine ⟨F,?_,?_⟩
  · intro a b hab
    exact monicBits_injective j (start_injective d hd
      (mul_left_cancel₀ (pow_ne_zero _ X_ne_zero) hab))
  · intro bits
    have hs := monicBits_nonzero j bits
    have hn := family_start_degree d hd _ _ hs (start_encoded d (monicBits j bits))
    rw [monicBits_degree] at hn
    have hstart : start d (monicBits j bits)≠0 := by
      intro h; rw [h,natDegree_zero] at hn; omega
    refine ⟨?_,prepend_divergent d r _ (start_divergent d hd _ hs)⟩
    change (X^r*start d (monicBits j bits)).natDegree=_
    rw [natDegree_mul (pow_ne_zero _ X_ne_zero) hstart,natDegree_X_pow,hn]
    omega
theorem all_large_degrees_many_divergent (d : ℕ) (hd : 2≤d) (n : ℕ) (hn : d*d+1≤n) :
    ∃ F : Fin (2^((n-(d*d+1))/d)) → P, Function.Injective F ∧
      ∀ i, (F i).natDegree=n ∧
      ∀ M : ℕ, ∃ k₀ : ℕ, ∀ k≥k₀, M≤((T d)^[k] (F i)).natDegree := by
  let j := (n-(d*d+1))/d
  let r := (n-(d*d+1))%d
  have hn' : d*d+d*j+1+r=n := by
    have h := Nat.mod_add_div (n-(d*d+1)) d
    change r+d*j=n-(d*d+1) at h
    omega
  obtain ⟨F,hF,hdiv⟩ := divergent_many_exact_degree d hd j r
  have hcard : Fintype.card (Fin j→ZMod 2)=2^j := by simp [ZMod.card]
  let e : (Fin j→ZMod 2) ≃ Fin (2^j) := (Fintype.equivFin _).trans (finCongr hcard)
  refine ⟨F∘e.symm,hF.comp e.symm.injective,?_⟩
  intro i
  simpa only [Function.comp_apply,hn'] using hdiv (e.symm i)
end BinomialCollatz

#print axioms BinomialCollatz.binary
#print axioms BinomialCollatz.twice_zero
#print axioms BinomialCollatz.add_cancel_twice
#print axioms BinomialCollatz.eval_m
#print axioms BinomialCollatz.eval_D
#print axioms BinomialCollatz.eval_N
#print axioms BinomialCollatz.x_mul_div_of_zero
#print axioms BinomialCollatz.divX_mul_X_right
#print axioms BinomialCollatz.divX_shift
#print axioms BinomialCollatz.original_step
#print axioms BinomialCollatz.numerator_step
#print axioms BinomialCollatz.T_pow
#print axioms BinomialCollatz.T_one_pos
#print axioms BinomialCollatz.iterate_numerator
#print axioms BinomialCollatz.A_zero
#print axioms BinomialCollatz.perturb
#print axioms BinomialCollatz.iterate_zero_perturb
#print axioms BinomialCollatz.even_pow_numerator_perturb
#print axioms BinomialCollatz.odd_cycle_perturb
#print axioms BinomialCollatz.substPow_zero_coeff
#print axioms BinomialCollatz.substPow_X
#print axioms BinomialCollatz.substPow_one_add_X
#print axioms BinomialCollatz.substPow_divX
#print axioms BinomialCollatz.block_even
#print axioms BinomialCollatz.block_odd
#print axioms BinomialCollatz.block_conjugate_numerator
#print axioms BinomialCollatz.actual_block_conjugacy
#print axioms BinomialCollatz.sub_as_add
#print axioms BinomialCollatz.Q_subst_divisible
#print axioms BinomialCollatz.family_start_exists
#print axioms BinomialCollatz.degree_m
#print axioms BinomialCollatz.degree_D
#print axioms BinomialCollatz.degree_L
#print axioms BinomialCollatz.degree_Q
#print axioms BinomialCollatz.degree_familyR
#print axioms BinomialCollatz.degree_encoded
#print axioms BinomialCollatz.family_start_degree
#print axioms BinomialCollatz.degree_one_add_X
#print axioms BinomialCollatz.degree_block
#print axioms BinomialCollatz.block_degree_mono
#print axioms BinomialCollatz.block_odd_valuation_drop
#print axioms BinomialCollatz.eventual_block_increase
#print axioms BinomialCollatz.iterate_block_mono
#print axioms BinomialCollatz.block_unbounded
#print axioms BinomialCollatz.block_divergence
#print axioms BinomialCollatz.T_degree_loss
#print axioms BinomialCollatz.T_iter_degree_loss
#print axioms BinomialCollatz.iterate_block_encoded
#print axioms BinomialCollatz.full_orbit_divergence
#print axioms BinomialCollatz.all_family_divergent
#print axioms BinomialCollatz.every_degree_has_divergent_start
#print axioms BinomialCollatz.substPow_injective
#print axioms BinomialCollatz.family_encoding_injective
#print axioms BinomialCollatz.start_encoded
#print axioms BinomialCollatz.start_injective
#print axioms BinomialCollatz.start_divergent
#print axioms BinomialCollatz.prepend_even
#print axioms BinomialCollatz.prepend_divergent
#print axioms BinomialCollatz.monicBits_degree
#print axioms BinomialCollatz.monicBits_nonzero
#print axioms BinomialCollatz.monicBits_injective
#print axioms BinomialCollatz.divergent_many_exact_degree
#print axioms BinomialCollatz.all_large_degrees_many_divergent
