import Fuchs.Lift
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.ZMod.Basic
import Mathlib.FieldTheory.Finite.Basic
namespace Fuchs
open scoped BigOperators

variable {R : Type*} [CommRing R]

def geom (g : R) (l : ℕ) : R := ∑ j∈Finset.range l,g^j
def evenGeom (g : R) (k : ℕ) : R := ∑ j∈Finset.range k,g^(2*j)

theorem geom_fixed (g : R) (l : ℕ) (hl : 0<l) (hg : g^l=1) :
    g*geom g l=geom g l := by
  obtain ⟨n,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hl)
  unfold geom
  rw [Finset.mul_sum]
  have H : (∑ j∈Finset.range (n+1),g*g^j)=(∑ j∈Finset.range (n+1),g^(j+1)) := by
    apply Finset.sum_congr rfl
    intro j hj
    rw [pow_succ,mul_comm]
  rw [H,Finset.sum_range_succ,Finset.sum_range_succ' (fun j=>g^j)]
  rw [hg,pow_zero]

theorem geom_mul_power (g : R) (l : ℕ) (hl : 0<l) (hg : g^l=1) (n : ℕ) :
    geom g l*g^n=geom g l := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ,← mul_assoc,ih,mul_comm,geom_fixed g l hl hg]

theorem geom_square (g : R) (l : ℕ) (hl : 0<l) (hg : g^l=1) :
    geom g l*geom g l=(l:R)*geom g l := by
  conv_lhs => rw [show geom g l=∑ j∈Finset.range l,g^j by rfl] 
  -- rewrite only the second factor using an explicit calculation
  calc
    _ = ∑ j∈Finset.range l,geom g l*g^j := by rw [← Finset.mul_sum]; rfl
    _ = _ := by simp [geom_mul_power g l hl hg,nsmul_eq_mul]

theorem geom_even (g : R) (l k : ℕ) (hl : 0<l) (hg : g^l=1) :
    geom g l*evenGeom g k=(k:R)*geom g l := by
  rw [evenGeom,Finset.mul_sum]
  simp [geom_mul_power g l hl hg,nsmul_eq_mul]

theorem even_pair (g : R) (k : ℕ) : (1+g)*evenGeom g k=geom g (2*k) := by
  induction k with
  | zero => simp [evenGeom,geom]
  | succ k ih =>
    rw [evenGeom,Finset.sum_range_succ,mul_add]
    change (1+g)*evenGeom g k+(1+g)*g^(2*k)=geom g (2*(k+1))
    rw [ih,show 2*(k+1)=2*k+1+1 by omega]
    unfold geom
    rw [Finset.sum_range_succ,Finset.sum_range_succ]
    simp [pow_succ]
    ring

theorem even_pair_norm (g : R) (l k : ℕ) (hlk : 2*k=l+1) (hg : g^l=1) :
    (1+g)*evenGeom g k=1+geom g l := by
  rw [even_pair,hlk,geom,Finset.sum_range_succ,hg]
  rw [add_comm]
  rfl

theorem scalar_norm_power (A N : R) (a : ℤ) (h : A*N=(a:R)*N) (m : ℕ) :
    A^m*N=(a^m:ℤ)*N := by
  induction m with
  | zero => simp
  | succ m ih =>
    push_cast
    rw [pow_succ',mul_assoc,ih]
    push_cast
    calc
      A*((a:R)^m*N)=(a:R)^m*(A*N) := by ring
      _ = _ := by rw [h,pow_succ,mul_assoc]

theorem norm_binomial (N : R) (l : ℕ) (h : N*N=(l:R)*N) (m : ℕ) :
    ∃ q : ℤ,(1+N)^m=1+(q:R)*N ∧ 1+(l:ℤ)*q=(1+(l:ℤ))^m := by
  induction m with
  | zero => exact ⟨0,by simp,by simp⟩
  | succ m ih =>
    obtain ⟨q,hq,hI⟩:=ih
    refine ⟨1+q+(l:ℤ)*q,?_,?_⟩
    · rw [pow_succ,hq]
      push_cast
      calc
        _ = 1+N+(q:R)*N+(q:R)*(N*N) := by ring
        _ = _ := by rw [h]; ring
    · rw [pow_succ,← hI]
      ring

theorem corrected_inverse (A B N : R) (l k m : ℕ) (hl : 0<l) (hlk : 2*k=l+1)
    (hAB : A*B=1+N) (hA : A*N=(2:R)*N) (hB : B*N=(k:R)*N) (hNN : N*N=(l:R)*N)
    (c d : ℤ) (hc : 2^m+c*(l:ℤ)=1) (hd : (k:ℤ)^m+d*(l:ℤ)=1) :
    (A^m+(c:R)*N)*(B^m+(d:R)*N)=1 := by
  obtain ⟨q,hq,hqZ⟩:=norm_binomial N l hNN m
  have hL : (l:ℤ)≠0 := by exact_mod_cast (Nat.ne_of_gt hl)
  have hK : (2:ℤ)*k=1+l := by exact_mod_cast (by omega : 2*k=1+l)
  have hzero : q+d*2^m+c*(k:ℤ)^m+c*d*(l:ℤ)=0 := by
    apply mul_left_cancel₀ hL
    rw [mul_zero]
    calc
      _ = (2^m+c*l)*((k:ℤ)^m+d*l)-1 := by
        have H : (2:ℤ)^m*(k:ℤ)^m=1+l*q := by rw [← mul_pow,hK,← hqZ]
        linear_combination -H
      _ = _ := by rw [hc,hd]; norm_num
  calc
    _ = (A*B)^m+(d:R)*(A^m*N)+(c:R)*(B^m*N)+(c:R)*(d:R)*(N*N) := by rw [mul_pow]; ring
    _ = (1+N)^m+(d:R)*(((2:ℤ)^m:ℤ)*N)+(c:R)*(((k:ℤ)^m:ℤ)*N)+(c:R)*(d:R)*((l:R)*N) := by
      rw [hAB,scalar_norm_power A N 2 (by simpa using hA) m,
        scalar_norm_power B N (k:ℤ) (by simpa using hB) m,hNN]
    _ = 1+((q+d*2^m+c*(k:ℤ)^m+c*d*(l:ℤ):ℤ):R)*N := by rw [hq]; push_cast; ring
    _ = 1 := by rw [hzero]; simp

end Fuchs

#print axioms Fuchs.geom_fixed
#print axioms Fuchs.geom_mul_power
#print axioms Fuchs.geom_square
#print axioms Fuchs.geom_even
#print axioms Fuchs.even_pair
#print axioms Fuchs.even_pair_norm
#print axioms Fuchs.scalar_norm_power
#print axioms Fuchs.norm_binomial
#print axioms Fuchs.corrected_inverse
