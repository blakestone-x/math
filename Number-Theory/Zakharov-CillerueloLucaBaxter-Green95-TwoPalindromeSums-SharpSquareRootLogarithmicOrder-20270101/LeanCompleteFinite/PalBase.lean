import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.Int.Basic
import Mathlib.Tactic
namespace Palindrome
open scoped BigOperators

def val (g:ℤ) (n:ℕ) (a:ℕ → ℤ):ℤ:=∑i∈Finset.range n,a i*g^i
def revVal (g:ℤ) (n:ℕ) (a:ℕ → ℤ):ℤ:=∑i∈Finset.range n,a i*g^(n-1-i)

def Pal (g:ℤ) (n:ℕ) (a:ℕ → ℤ):Prop:=
  (∀i<n,0≤a i ∧ a i<g) ∧
  (∀ i : ℕ, n ≤ i → a i = 0) ∧
  (∀i<n,a (n-1-i)=a i) ∧ a 0≠0

theorem val_add (g:ℤ) (n:ℕ) (a b:ℕ → ℤ):
    val g n (fun i=>a i+b i)=val g n a+val g n b:=by
  simp [val,add_mul,Finset.sum_add_distrib]

theorem val_sub (g:ℤ) (n:ℕ) (a b:ℕ → ℤ):
    val g n (fun i=>a i-b i)=val g n a-val g n b:=by
  simp [val,sub_mul,Finset.sum_sub_distrib]

theorem val_neg (g:ℤ) (n:ℕ) (a:ℕ → ℤ):
    val g n (fun i=> -a i)=-val g n a:=by simp [val]

theorem val_pad (g:ℤ) (n m:ℕ) (a:ℕ → ℤ) (hm:m≤n) (ha:∀ i : ℕ, m ≤ i → a i = 0):
    val g n a=val g m a:=by
  unfold val
  symm
  apply Finset.sum_subset (Finset.range_subset_range.mpr hm)
  intro i _ hi
  have hmi : m ≤ i :=Nat.le_of_not_lt (fun hh=>hi (Finset.mem_range.mpr hh))
  rw [ha i hmi,zero_mul]

theorem val_rev (g:ℤ) (n:ℕ) (a:ℕ → ℤ) (ha:∀i<n,a (n-1-i)=a i):
    val g n a=revVal g n a:=by
  unfold val revVal
  conv_lhs=> rw [←Finset.sum_range_reflect (fun i=>a i*g^i) n]
  apply Finset.sum_congr rfl
  intro i hi
  rw [ha i (Finset.mem_range.mp hi)]

theorem geom (g:ℤ) (n:ℕ):∑i∈Finset.range n,(g-1)*g^i=g^n-1:=by
  induction n with
  | zero=>simp
  | succ n ih=>rw [Finset.sum_range_succ,ih,pow_succ]; ring

theorem geom_rev (g:ℤ) (n:ℕ):∑i∈Finset.range n,(g-1)*g^(n-1-i)=g^n-1:=by
  rw [Finset.sum_range_reflect (fun i=>(g-1)*g^i) n,geom]

theorem revVal_bounds (g:ℤ) (hg:2≤g) (n:ℕ) (a:ℕ → ℤ)
    (ha:∀i<n,-(g-1)≤a i ∧ a i≤g-1):
    -(g^n-1)≤revVal g n a ∧ revVal g n a≤g^n-1:=by
  constructor
  · rw [←geom_rev g n,←Finset.sum_neg_distrib]
    unfold revVal
    apply Finset.sum_le_sum
    intro i hi
    rw [←neg_mul]
    exact mul_le_mul_of_nonneg_right (ha i (Finset.mem_range.mp hi)).1 (pow_nonneg (by omega) _)
  · rw [←geom_rev g n]
    unfold revVal
    exact Finset.sum_le_sum (fun i hi=>mul_le_mul_of_nonneg_right (ha i (Finset.mem_range.mp hi)).2 (pow_nonneg (by omega) _))

theorem val_strip (g:ℤ) (n j:ℕ) (a:ℕ → ℤ) (hj:j≤n) (hzero:∀i<j,a i=0):
    val g n a=g^j*val g (n-j) (fun i=>a (j+i)):=by
  unfold val
  conv_lhs=> rw [←show j+(n-j)=n by omega,Finset.sum_range_add]
  have H:∑i∈Finset.range j,a i*g^i=0:=Finset.sum_eq_zero (fun i hi=>by rw [hzero i (Finset.mem_range.mp hi),zero_mul])
  rw [H,zero_add,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [pow_add]
  ring

theorem revVal_strip (g:ℤ) (n j:ℕ) (a:ℕ → ℤ) (hj:j≤n) (hzero:∀i<j,a i=0):
    revVal g n a=revVal g (n-j) (fun i=>a (j+i)):=by
  unfold revVal
  rw [←show j+(n-j)=n by omega,Finset.sum_range_add]
  have H:∑i∈Finset.range j,a i*g^(j+(n-j)-1-i)=0:=Finset.sum_eq_zero (fun i hi=>by rw [hzero i (Finset.mem_range.mp hi),zero_mul])
  rw [H,zero_add,show j+(n-j)-j=n-j by omega]
  apply Finset.sum_congr rfl
  intro i hi
  congr 2
  omega

theorem first_digit_divisible (g:ℤ) (hg:2≤g) (n j:ℕ) (a:ℕ → ℤ)
    (hj:j<n) (hzero:∀i<j,a i=0) (h:val g n a=0):
    g∣a j:=by
  rw [val_strip g n j a hj.le hzero] at h
  have H:val g (n-j) (fun i=>a (j+i))=0:=(mul_eq_zero.mp h).resolve_left (pow_ne_zero _ (by omega))
  unfold val at H
  rw [show n-j=(n-j-1)+1 by omega,Finset.sum_range_succ'] at H
  have H2:∑i∈Finset.range (n-j-1),a (j+(i+1))*g^(i+1)=
      g*(∑i∈Finset.range (n-j-1),a (j+(i+1))*g^i):=by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [pow_succ]
    ring
  rw [H2] at H
  simp only [Nat.add_zero,pow_zero,mul_one] at H
  refine ⟨-(∑i∈Finset.range (n-j-1),a (j+(i+1))*g^i),?_⟩
  linarith

theorem small_divisible (g x:ℤ) (hg:2≤g) (hx1:-(g-1)≤x) (hx2:x≤g-1) (h:g∣x):x=0:=by
  obtain ⟨k,rfl⟩:=h
  by_cases hk:k=0
  · simp [hk]
  · rcases lt_or_gt_of_ne hk with hk|hk
    · have hk':k≤ -1:=by omega
      nlinarith [mul_le_mul_of_nonneg_left hk' (show 0≤g by omega)]
    · have hk':1≤k:=by omega
      nlinarith [mul_le_mul_of_nonneg_left hk' (show 0≤g by omega)]

end Palindrome
#print axioms Palindrome.val_add
#print axioms Palindrome.val_sub
#print axioms Palindrome.val_pad
#print axioms Palindrome.val_rev
#print axioms Palindrome.geom
#print axioms Palindrome.geom_rev
#print axioms Palindrome.revVal_bounds
#print axioms Palindrome.val_strip
#print axioms Palindrome.revVal_strip
#print axioms Palindrome.first_digit_divisible
#print axioms Palindrome.small_divisible
