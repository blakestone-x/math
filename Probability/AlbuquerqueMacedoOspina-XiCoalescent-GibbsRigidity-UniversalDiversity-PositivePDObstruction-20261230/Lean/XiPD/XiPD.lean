import Mathlib.Data.Real.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Real.Archimedean
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

open scoped BigOperators
namespace XiPD
noncomputable section

def conv (a b : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range (n+1), a i * b (n-i)

def A (α : ℝ) : ℕ → ℝ
  | 0 => 1
  | n+1 => ((n:ℝ)+1-α)*A α n/((n:ℝ)+1)

def D (α : ℝ) : ℕ → ℝ
  | 0 => 1
  | n+1 => ((n:ℝ)-1+α)*D α n/((n:ℝ)+1)

theorem A_step (α : ℝ) (n : ℕ) :
    ((n:ℝ)+1)*A α (n+1)=((n:ℝ)+1-α)*A α n := by
  rw [A]
  field_simp

theorem D_step (α : ℝ) (n : ℕ) :
    ((n:ℝ)+1)*D α (n+1)=((n:ℝ)-1+α)*D α n := by
  rw [D]
  field_simp

theorem conv_zero (a b : ℕ → ℝ) : conv a b 0=a 0*b 0 := by simp [conv]

theorem conv_derivative (a b : ℕ → ℝ) (n : ℕ) :
    ((n:ℝ)+1)*conv a b (n+1)=
      (∑ i ∈ Finset.range (n+1), ((i:ℝ)+1)*a (i+1)*b (n-i))+
      (∑ i ∈ Finset.range (n+1), (((n-i:ℕ):ℝ)+1)*a i*b (n-i+1)) := by
  simp only [conv, Finset.mul_sum]
  have hsplit : ∑ i ∈ Finset.range (n+2), (((n:ℝ)+1)*(a i*b (n+1-i))) =
      (∑ i ∈ Finset.range (n+2), (i:ℝ)*(a i*b (n+1-i)))+
      (∑ i ∈ Finset.range (n+2), ((n+1-i:ℕ):ℝ)*(a i*b (n+1-i))) := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    have h : i≤n+1 := by exact Nat.le_of_lt_succ (Finset.mem_range.mp hi)
    rw [Nat.cast_sub h, Nat.cast_add, Nat.cast_one]
    ring
  rw [hsplit]
  rw [Finset.sum_range_succ' (fun i => (i:ℝ)*(a i*b (n+1-i))),
      Finset.sum_range_succ (fun i => ((n+1-i:ℕ):ℝ)*(a i*b (n+1-i)))]
  simp only [Nat.cast_zero, zero_mul, add_zero, Nat.sub_self]
  congr 1
  · apply Finset.sum_congr rfl
    intro i hi
    have h : n+1-(i+1)=n-i := by omega
    rw [h,Nat.cast_succ]
    ring
  · apply Finset.sum_congr rfl
    intro i hi
    have h : n+1-i=n-i+1 := by have := Finset.mem_range.mp hi; omega
    rw [h,Nat.cast_succ]
    ring

theorem inverse_step (α : ℝ) (n : ℕ) :
    ((n:ℝ)+1)*conv (D α) (A α) (n+1)=(n:ℝ)*conv (D α) (A α) n := by
  rw [conv_derivative]
  unfold conv
  rw [← Finset.sum_add_distrib, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  rw [D_step, mul_right_comm (((n-i:ℕ):ℝ)+1) (D α i) (A α (n-i+1)), A_step]
  have hn : i≤n := Nat.le_of_lt_succ (Finset.mem_range.mp hi)
  rw [Nat.cast_sub hn]
  ring

theorem inverse (α : ℝ) (n : ℕ) : conv (D α) (A α) n=if n=0 then 1 else 0 := by
  induction n with
  | zero => simp [conv_zero,D,A]
  | succ n ih =>
    have h := inverse_step α n
    rw [ih] at h
    have hn : (0:ℝ)<(n:ℝ)+1 := by positivity
    have h0 : (n:ℝ)*(if n=0 then 1 else 0)=0 := by split <;> simp_all
    rw [h0] at h
    have hh : conv (D α) (A α) (n+1)=0 := (mul_eq_zero.mp h).resolve_left (ne_of_gt hn)
    simpa using hh

def shift (a : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n+1 => a n

theorem conv_shift (a b : ℕ → ℝ) (n : ℕ) :
    conv (shift a) b n=shift (conv a b) n := by
  cases n with
  | zero => simp [conv_zero,shift]
  | succ n =>
    unfold conv
    rw [Finset.sum_range_succ']
    simp only [shift,zero_mul,add_zero,Nat.add_sub_add_right]

theorem conv_sub (a b c : ℕ → ℝ) (n : ℕ) :
    conv (fun i=>a i-b i) c n=conv a c n-conv b c n := by
  simp [conv,sub_mul,Finset.sum_sub_distrib]

theorem conv_scale (r : ℝ) (a b : ℕ → ℝ) (n : ℕ) :
    conv (fun i=>r*a i) b n=r*conv a b n := by
  simp [conv,Finset.mul_sum,mul_assoc]

def delta (n : ℕ) : ℝ := if n=0 then 1 else 0

theorem conv_delta (a : ℕ → ℝ) (n : ℕ) : conv delta a n=a n := by
  unfold conv delta
  rw [Finset.sum_eq_single 0]
  · simp
  · intro b hb hn
    simp [hn]
  · simp

theorem conv_injective (a b c : ℕ → ℝ) (hc : c 0=1)
    (h : ∀ n, conv a c n=conv b c n) : a=b := by
  funext n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    have hh := h n
    unfold conv at hh
    rw [Finset.sum_range_succ,Finset.sum_range_succ] at hh
    have he : ∑ i ∈ Finset.range n, a i*c (n-i)=∑ i ∈ Finset.range n,b i*c (n-i) := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [ih i (Finset.mem_range.mp hi)]
    rw [he,Nat.sub_self,hc,mul_one,mul_one] at hh
    exact add_left_cancel hh

theorem conv_prefix_injective (a b c : ℕ → ℝ) (hc : c 0=1)
    (m : ℕ) (h : ∀ n≤m, conv a c n=conv b c n) : a m=b m := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    have hh := h m le_rfl
    unfold conv at hh
    rw [Finset.sum_range_succ,Finset.sum_range_succ] at hh
    have he : ∑ i ∈ Finset.range m, a i*c (m-i)=∑ i ∈ Finset.range m,b i*c (m-i) := by
      apply Finset.sum_congr rfl
      intro i hi
      have hi' : i<m := Finset.mem_range.mp hi
      rw [ih i hi' (fun n hn=>h n (hn.trans (le_of_lt hi')))]
    rw [he,Nat.sub_self,hc,mul_one,mul_one] at hh
    exact add_left_cancel hh

def candidate (α r : ℝ) (n : ℕ) : ℝ :=
  (r/α^2)*(D α n-α*shift (D α) n-delta n+shift delta n)

def target (α r : ℝ) (n : ℕ) : ℝ :=
  if 2≤n then (r/α)*A α (n-1)/(n:ℝ) else 0

theorem conv_add (a b c : ℕ → ℝ) (n : ℕ) :
    conv (fun i=>a i+b i) c n=conv a c n+conv b c n := by
  simp [conv,add_mul,Finset.sum_add_distrib]

theorem inverse_delta (α : ℝ) : conv (D α) (A α)=delta := by
  funext n
  exact inverse α n

theorem candidate_convolution (α r : ℝ) (n : ℕ) :
    conv (candidate α r) (A α) n=
      (r/α^2)*(delta n-α*shift delta n-A α n+shift (A α) n) := by
  unfold candidate
  rw [conv_scale,conv_add,conv_sub,conv_sub,conv_scale,conv_delta,conv_shift,conv_shift,
    inverse_delta]
  have h : conv delta (A α)=A α := funext (conv_delta (A α))
  rw [h]

theorem candidate_target (α r : ℝ) (hα : α≠0) (n : ℕ) :
    conv (candidate α r) (A α) n=target α r n := by
  rw [candidate_convolution]
  cases n with
  | zero => simp [delta,shift,A,target]
  | succ n =>
    cases n with
    | zero => simp [delta,shift,A,target]; right; ring
    | succ n =>
      have h : (0:ℝ)<(n:ℝ)+2 := by positivity
      have hstep := A_step α (n+1)
      push_cast at hstep
      simp only [delta, Nat.succ_ne_zero, if_false, shift, Nat.reduceLeDiff, Nat.add_sub_cancel, target, if_true]
      push_cast
      have he : A α (n+1)-A α (n+1+1)=α*A α (n+1)/((n:ℝ)+2) := by
        apply (eq_div_iff (ne_of_gt h)).2
        nlinarith only [hstep]
      rw [show 0-α*0-A α (n+1+1)+A α (n+1)=A α (n+1)-A α (n+1+1) by ring,he]
      field_simp
      ring

theorem D_negative (α : ℝ) (hα : 0<α) (ha : α<1) (n : ℕ) :
    D α (n+1)<0 := by
  induction n with
  | zero => simp [D]; linarith
  | succ n ih =>
    rw [D]
    apply div_neg_of_neg_of_pos
    · apply mul_neg_of_pos_of_neg _ ih
      push_cast
      have hn : 0≤(n:ℝ) := by positivity
      linarith
    · positivity

theorem candidate_negative (α r : ℝ) (hα : 0<α) (ha : α<1) (hr : 0<r)
    (n : ℕ) (hn : (n:ℝ)*(1-α)>α) :
    candidate α r (n+2)<0 := by
  have hD := D_negative α hα ha n
  have hstep := D_step α (n+1)
  push_cast at hstep
  have hk : 0<(n:ℝ)+2 := by positivity
  have hcoef : α < ((n:ℝ)+α)/((n:ℝ)+2) := by
    apply (lt_div_iff₀ hk).2
    nlinarith
  have he : D α (n+2)=((n:ℝ)+α)/((n:ℝ)+2)*D α (n+1) := by
    rw [div_mul_eq_mul_div]
    apply (eq_div_iff (ne_of_gt hk)).2
    change ((n:ℝ)+1+1)*D α (n+1+1)=((n:ℝ)+1-1+α)*D α (n+1) at hstep
    nlinarith only [hstep]
  unfold candidate
  simp only [shift,delta, Nat.succ_ne_zero, if_false, sub_zero, add_zero]
  rw [he]
  apply mul_neg_of_pos_of_neg
  · positivity
  · nlinarith [mul_neg_of_pos_of_neg (sub_pos.mpr hcoef) hD]

theorem no_nonnegative_convolution (α r : ℝ) (hα : 0<α) (ha : α<1) (hr : 0<r)
    (c : ℕ → ℝ) (hc : ∀ n, 0≤c n)
    (h : ∀ n, conv c (A α) n=target α r n) : False := by
  have he : c=candidate α r := conv_injective c _ (A α) rfl
    (fun n=>(h n).trans (candidate_target α r (ne_of_gt hα) n).symm)
  obtain ⟨n,hn⟩ := exists_nat_gt (α/(1-α))
  have hn' : (n:ℝ)*(1-α)>α := (div_lt_iff₀ (sub_pos.mpr ha)).mp hn
  have hneg := candidate_negative α r hα ha hr n hn'
  rw [←he] at hneg
  exact (not_lt_of_ge (hc _)) hneg

def w (α : ℝ) : ℕ → ℝ
  | 0 => 0
  | 1 => 1
  | n+2 => ((n:ℝ)+1-α)*w α (n+1)

theorem weight_product (α : ℝ) (n : ℕ) :
    w α (n+1)=∏ i ∈ Finset.range n, ((i:ℝ)+1-α) := by
  induction n with
  | zero => simp [w]
  | succ n ih =>
    rw [w,ih,Finset.prod_range_succ]
    ring

theorem A_factorial (α : ℝ) (n : ℕ) :
    A α n=w α (n+1)/(n.factorial:ℝ) := by
  induction n with
  | zero => simp [A,w]
  | succ n ih =>
    rw [A,ih,w,Nat.factorial_succ]
    push_cast
    field_simp

def normalized (C : ℕ → ℝ) (n : ℕ) : ℝ := C n/(n.factorial:ℝ)

theorem convolution_egf (α : ℝ) (C : ℕ → ℝ) (n : ℕ) :
    conv (normalized C) (A α) n =
      (∑ i ∈ Finset.range (n+1), (n.choose i:ℝ)*C i*w α (n-i+1))/(n.factorial:ℝ) := by
  rw [div_eq_mul_inv,Finset.sum_mul]
  unfold conv
  apply Finset.sum_congr rfl
  intro i hi
  rw [normalized,A_factorial]
  have hf := Nat.choose_mul_factorial_mul_factorial (n:=n) (k:=i) (Nat.le_of_lt_succ (Finset.mem_range.mp hi))
  have hh : (n.choose i:ℝ)*(i.factorial:ℝ)*((n-i).factorial:ℝ)=(n.factorial:ℝ) := by exact_mod_cast hf
  have hi0 : (i.factorial:ℝ)≠0 := by positivity
  have hni0 : ((n-i).factorial:ℝ)≠0 := by positivity
  have hn0 : (n.factorial:ℝ)≠0 := by positivity
  field_simp
  nlinarith only [congrArg (fun x : ℝ => x*C i*w α (n-i+1)) hh]

theorem normalized_target (α r : ℝ) (C : ℕ → ℝ)
    (h0 : C 0=0) (h1 : C 1=0)
    (n : ℕ)
    (hB : 2≤n → (∑ i ∈ Finset.range (n+1), (n.choose i:ℝ)*C i*w α (n-i+1))=(r/α)*w α n) : conv (normalized C) (A α) n=target α r n := by
  cases n with
  | zero => simp [conv_zero,normalized,h0,target]
  | succ n =>
    cases n with
    | zero => simp [conv,Finset.sum_range_succ,normalized,h0,h1,target]
    | succ n =>
      rw [convolution_egf,hB (by omega)]
      unfold target
      rw [if_pos (by omega), A_factorial]
      simp only [Nat.add_sub_cancel]
      rw [Nat.factorial_succ]
      push_cast
      field_simp

theorem source_prefix_coefficient (α r : ℝ) (hα : α≠0)
    (C : ℕ → ℝ) (h0 : C 0=0) (h1 : C 1=0)
    (m : ℕ) (hm : 2≤m)
    (hB : ∀ n≥2, n≤m → (∑ i ∈ Finset.range (n+1), (n.choose i:ℝ)*C i*w α (n-i+1))=(r/α)*w α n) :
    C m/(m.factorial:ℝ)=(r/α^2)*(D α m-α*D α (m-1)) := by
  have hnorm := conv_prefix_injective (normalized C) (candidate α r) (A α) rfl m
    (fun n hn=>(normalized_target α r C h0 h1 n (fun h=>hB n h hn)).trans (candidate_target α r hα n).symm)
  obtain ⟨n,rfl⟩ : ∃ n,m=n+2 := ⟨m-2,by omega⟩
  simpa [normalized,candidate,shift,delta] using hnorm

theorem source_forced_negative (α r : ℝ) (hα : 0<α) (ha : α<1) (hr : 0<r)
    (C : ℕ → ℝ) (h0 : C 0=0) (h1 : C 1=0)
    (m : ℕ) (hm : (2-α)/(1-α)<(m:ℝ))
    (hB : ∀ n≥2, n≤m → (∑ i ∈ Finset.range (n+1), (n.choose i:ℝ)*C i*w α (n-i+1))=(r/α)*w α n) : C m<0 := by
  have hnorm := conv_prefix_injective (normalized C) (candidate α r) (A α) rfl m
    (fun n hn=>(normalized_target α r C h0 h1 n (fun h=>hB n h hn)).trans (candidate_target α r (ne_of_gt hα) n).symm)
  have hm' := (div_lt_iff₀ (sub_pos.mpr ha)).mp hm
  have hm2 : 2≤m := by
    by_contra h
    have hz : (m:ℝ)≤1 := by exact_mod_cast (show m≤1 by omega)
    nlinarith only [hm', hz,hα,ha,mul_nonneg (sub_nonneg.mpr hz) (sub_nonneg.mpr (le_of_lt ha))]
  obtain ⟨n,rfl⟩ : ∃ n,m=n+2 := ⟨m-2,by omega⟩
  push_cast at hm'
  have hn : (n:ℝ)*(1-α)>α := by nlinarith only [hm']
  have hh := candidate_negative α r hα ha hr n hn
  have hh' : normalized C (n+2)<0 := by rw [hnorm]; exact hh
  unfold normalized at hh'
  exact (div_neg_iff.mp hh').elim (fun h=>False.elim ((not_lt_of_ge (by positivity : 0≤((n+2).factorial:ℝ))) h.2)) (fun h=>h.1)

theorem source_recurrence_impossible (α r : ℝ) (hα : 0<α) (ha : α<1) (hr : 0<r)
    (C : ℕ → ℝ) (h0 : C 0=0) (h1 : C 1=0)
    (hB : ∀ n≥2, (∑ i ∈ Finset.range (n+1), (n.choose i:ℝ)*C i*w α (n-i+1))=(r/α)*w α n)
    (hn : ∀ n≥2, 0≤C n) : False := by
  obtain ⟨m,hm⟩ := exists_nat_gt ((2-α)/(1-α))
  have hm2 : 2≤m := by
    have h2 : (2:ℝ)<(2-α)/(1-α) := by
      apply (lt_div_iff₀ (sub_pos.mpr ha)).2
      linarith
    exact_mod_cast (le_of_lt (lt_trans h2 hm))
  exact (not_lt_of_ge (hn m hm2)) (source_forced_negative α r hα ha hr C h0 h1 m hm (fun n h _=>hB n h))

end
end XiPD

#print axioms XiPD.A_step
#print axioms XiPD.D_step
#print axioms XiPD.conv_zero
#print axioms XiPD.conv_derivative
#print axioms XiPD.inverse_step
#print axioms XiPD.inverse
#print axioms XiPD.conv_shift
#print axioms XiPD.conv_sub
#print axioms XiPD.conv_scale
#print axioms XiPD.conv_delta
#print axioms XiPD.conv_injective
#print axioms XiPD.conv_prefix_injective
#print axioms XiPD.conv_add
#print axioms XiPD.inverse_delta
#print axioms XiPD.candidate_convolution
#print axioms XiPD.candidate_target
#print axioms XiPD.D_negative
#print axioms XiPD.candidate_negative
#print axioms XiPD.no_nonnegative_convolution
#print axioms XiPD.weight_product
#print axioms XiPD.A_factorial
#print axioms XiPD.convolution_egf
#print axioms XiPD.normalized_target
#print axioms XiPD.source_prefix_coefficient
#print axioms XiPD.source_forced_negative
#print axioms XiPD.source_recurrence_impossible
