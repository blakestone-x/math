import Signing
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

open scoped BigOperators
namespace RankBalance

def sign (P : Finset ℕ) (a : ℕ) : ℚ := if a∈P then 1 else -1

theorem sign_pm (P : Finset ℕ) (a : ℕ) : sign P a=1 ∨ sign P a= -1 := by
  by_cases h : a∈P <;> simp [sign,h]

theorem sign_square (P : Finset ℕ) (a : ℕ) : sign P a*sign P a=1 := by
  by_cases h : a∈P <;> simp [sign,h]

theorem signed_rank_sum {A P M : Finset ℕ} (h : Balanced A P M) :
    ∑ a∈A,sign P a*(a:ℚ) = (residual P M:ℚ) := by
  rw [← h.cover,Finset.sum_union h.disj]
  have hp : (∑ a∈P,sign P a*(a:ℚ))=∑ a∈P,(a:ℚ) := by
    apply Finset.sum_congr rfl
    intro a ha
    simp [sign,ha]
  have hm : (∑ a∈M,sign P a*(a:ℚ))= -(∑ a∈M,(a:ℚ)) := by
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro a ha
    have hn : a∉P := fun hP => Finset.disjoint_left.mp h.disj hP ha
    simp [sign,hn]
  rw [hp,hm]
  unfold residual
  simp only [Int.cast_sub,Int.cast_sum,Int.cast_natCast]
  ring

def correctedLength (P M : Finset ℕ) (K a : ℕ) : ℚ :=
  (a:ℚ)-sign P a*(residual P M:ℚ)/(K:ℚ)

theorem corrected_signed_zero (A P M : Finset ℕ) (K : ℕ)
    (h : Balanced A P M) (hcard : A.card=K) (hK : 0<K) :
    ∑ a∈A,sign P a*correctedLength P M K a=0 := by
  have he (a : ℕ) :
      sign P a*correctedLength P M K a=sign P a*(a:ℚ)-(residual P M:ℚ)/(K:ℚ) := by
    unfold correctedLength
    have hh := sign_square P a
    rw [mul_sub,mul_div_assoc,← mul_assoc,hh,one_mul]
  simp_rw [he,Finset.sum_sub_distrib]
  rw [signed_rank_sum h,Finset.sum_const,nsmul_eq_mul,hcard]
  have hn : (K:ℚ)≠0 := by exact_mod_cast (Nat.ne_of_gt hK)
  field_simp [hn]
  ring

theorem corrected_error (P M : Finset ℕ) (K L a : ℕ) (hK : 0<K)
    (hR : |residual P M|≤(L:ℤ)) :
    |correctedLength P M K a-(a:ℚ)|≤(L:ℚ)/(K:ℚ) := by
  have he : correctedLength P M K a-(a:ℚ) = -(sign P a*(residual P M:ℚ)/(K:ℚ)) := by
    unfold correctedLength
    ring
  rw [he,abs_neg,abs_div,abs_mul]
  have hs : |sign P a|=1 := by rcases sign_pm P a with h | h <;> simp [h]
  have hKq : 0<(K:ℚ) := by exact_mod_cast hK
  rw [hs,one_mul,abs_of_pos hKq]
  apply div_le_div_of_nonneg_right _ hKq.le
  exact_mod_cast hR

theorem dyadic_corrected_error (k q : ℕ) (P M : Finset ℕ) (a : ℕ)
    (hk : 0<k) (hq : 0<q) (hR : |residual P M|≤(64*k*q:ℕ)) :
    |correctedLength P M (256*k*q) a-(a:ℚ)|≤1/4 := by
  have hK : 0<256*k*q := by positivity
  have hE := corrected_error P M (256*k*q) (64*k*q) a hK hR
  have hkq : (0:ℚ)<k := by exact_mod_cast hk
  have hqq : (0:ℚ)<q := by exact_mod_cast hq
  have he : ((64*k*q:ℕ):ℚ)/((256*k*q:ℕ):ℚ)=1/4 := by
    push_cast
    field_simp
    norm_num
  rwa [he] at hE

theorem corrected_positive (a : ℕ) (ell : ℚ)
    (ha : 1≤a) (hE : |ell-(a:ℚ)|≤1/4) : 0<ell := by
  have ha' : (1:ℚ)≤a := by exact_mod_cast ha
  have h := abs_le.mp hE
  linarith

theorem corrected_order_gap (a b : ℕ) (x y : ℚ) (hab : a<b)
    (hx : |x-(a:ℚ)|≤1/4) (hy : |y-(b:ℚ)|≤1/4) :
    1/2≤y-x := by
  have hgap : (a:ℚ)+1≤b := by exact_mod_cast (show a+1≤b by omega)
  have hx' := abs_le.mp hx
  have hy' := abs_le.mp hy
  linarith

theorem sign_positive_filter {A P M : Finset ℕ} (h : Balanced A P M) :
    A.filter (fun a => sign P a=1)=P := by
  ext a
  by_cases ha : a∈P
  · have hA := balanced_subset_left h ha
    simp [sign,ha,hA]
  · norm_num [sign,ha]

theorem sign_negative_filter {A P M : Finset ℕ} (h : Balanced A P M) :
    A.filter (fun a => sign P a= -1)=M := by
  ext a
  by_cases ha : a∈P
  · have hn : a∉M := fun hM => Finset.disjoint_left.mp h.disj ha hM
    norm_num [sign,ha,hn]
  · simp [sign,ha]
    constructor
    · intro hA
      rw [← h.cover,Finset.mem_union] at hA
      exact hA.resolve_left ha
    · exact fun hM => balanced_subset_right h hM

-- All k groups are corrected simultaneously (dyadic sufficient cycle length).
-- Every rank comparison, even between different groups, retains gap at least 1/2.
theorem simultaneous_rational_lengths (k q : ℕ) (A : Fin k → Finset ℕ)
    (hk : 0<k) (hq : 4*k≤2^q)
    (hcard : ∀ i,(A i).card=256*k*q)
    (hbound : ∀ i,Bounded (A i) (k*(256*k*q))) :
    ∃ ε ℓ : Fin k → ℕ → ℚ,
      (∀ i a, ε i a=1 ∨ ε i a= -1) ∧
      (∀ i, ((A i).filter (fun a => ε i a=1)).card=128*k*q ∧
            ((A i).filter (fun a => ε i a= -1)).card=128*k*q) ∧
      (∀ i, ∑ a∈A i,ε i a*ℓ i a=0) ∧
      (∀ i a, |ℓ i a-(a:ℚ)|≤1/4) ∧
      (∀ i a, a∈A i→0<ℓ i a) ∧
      (∀ i j a b, a<b→1/2≤ℓ j b-ℓ i a) := by
  classical
  have hqpos : 0<q := by
    by_contra h
    have he : q=0 := by omega
    rw [he,pow_zero] at hq
    omega
  have hK : 0<256*k*q := by positivity
  choose P M hBal hP hM hR using
    (fun i : Fin k => adaptive_dyadic_sign k q (A i) hk hq (hcard i) (hbound i))
  let ε : Fin k → ℕ → ℚ := fun i a => sign (P i) a
  let ℓ : Fin k → ℕ → ℚ := fun i a => correctedLength (P i) (M i) (256*k*q) a
  have hE : ∀ i a, |ℓ i a-(a:ℚ)|≤1/4 :=
    fun i a => dyadic_corrected_error k q (P i) (M i) a hk hqpos (hR i)
  refine ⟨ε,ℓ,?_,?_,?_,hE,?_,?_⟩
  · exact fun i a => sign_pm (P i) a
  · intro i
    change ((A i).filter (fun a => sign (P i) a=1)).card=128*k*q ∧
      ((A i).filter (fun a => sign (P i) a= -1)).card=128*k*q
    rw [sign_positive_filter (hBal i),sign_negative_filter (hBal i)]
    exact ⟨hP i,hM i⟩
  · exact fun i => corrected_signed_zero (A i) (P i) (M i) (256*k*q) (hBal i) (hcard i) hK
  · intro i a ha
    exact corrected_positive a _ ((hbound i a ha).1) (hE i a)
  · intro i j a b hab
    exact corrected_order_gap a b _ _ hab (hE i a) (hE j b)

end RankBalance

#print axioms RankBalance.sign
#print axioms RankBalance.sign_pm
#print axioms RankBalance.sign_square
#print axioms RankBalance.signed_rank_sum
#print axioms RankBalance.correctedLength
#print axioms RankBalance.corrected_signed_zero
#print axioms RankBalance.corrected_error
#print axioms RankBalance.dyadic_corrected_error
#print axioms RankBalance.corrected_positive
#print axioms RankBalance.corrected_order_gap
#print axioms RankBalance.sign_positive_filter
#print axioms RankBalance.sign_negative_filter
#print axioms RankBalance.simultaneous_rational_lengths
