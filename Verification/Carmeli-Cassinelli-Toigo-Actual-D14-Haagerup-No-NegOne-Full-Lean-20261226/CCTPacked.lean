import Mathlib
set_option maxHeartbeats 1000000
open BigOperators
namespace Packed
def enc (P : ℕ) {n : ℕ} (v : Fin n → ℕ) := ∑ j, v j * P^j.val
lemma enc_succ (P : ℕ) {n : ℕ} (v : Fin (n+1) → ℕ) :
    enc P v = v 0 + P*enc P (fun j => v j.succ) := by
  unfold enc
  rw [Fin.sum_univ_succ, Finset.mul_sum]
  simp only [Fin.val_zero, pow_zero, mul_one]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  simp only [Fin.val_succ, pow_succ]
  ring
lemma enc_injective (P : ℕ) (hp : 0 < P) {n : ℕ} (v w : Fin n → ℕ)
    (hv : ∀ j, v j < P) (hw : ∀ j, w j < P)
    (he : enc P v = enc P w) : v = w := by
  induction n with
  | zero => funext j; exact Fin.elim0 j
  | succ n ih =>
    rw [enc_succ, enc_succ] at he
    have hm := congrArg (fun x : ℕ => x % P) he
    simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (hv 0),Nat.mod_eq_of_lt (hw 0)] at hm
    have ht : enc P (fun j => v j.succ) = enc P (fun j => w j.succ) := by
      rw [hm] at he
      have hmul := Nat.add_left_cancel he
      exact Nat.eq_of_mul_eq_mul_left hp hmul
    have hi := ih (fun j => v j.succ) (fun j => w j.succ) (fun j => hv j.succ) (fun j => hw j.succ) ht
    funext j
    refine Fin.cases hm (fun i => congrFun hi i) j
def digit (P x : ℕ) {n : ℕ} (j : Fin n) := x / P^j.val % P
lemma enc_digit (P : ℕ) (hp : 0 < P) {n : ℕ} (x : ℕ) (hx : x < P^n) :
    enc P (digit P x : Fin n → ℕ) = x := by
  induction n generalizing x with
  | zero =>
    simp [enc] 
    have : x < 1 := by simpa using hx
    omega
  | succ n ih =>
    rw [enc_succ]
    have hd : x/P < P^n := by
      apply (Nat.div_lt_iff_lt_mul hp).mpr
      simpa [pow_succ] using hx
    have he : (fun j : Fin n => digit P x j.succ) = digit P (x/P) := by
      funext j
      unfold digit
      rw [Nat.div_div_eq_div_mul]
      simp [pow_succ, Nat.mul_comm]
    rw [he, ih (x/P) hd]
    simp only [digit,Fin.val_zero,pow_zero,Nat.div_one]
    simpa [Nat.add_comm] using Nat.div_add_mod x P
lemma enc_linear (P : ℕ) {n m : ℕ} (u : Fin m → ℕ) (v : Fin m → Fin n → ℕ) :
    enc P (fun j => ∑ k, u k * v k j) = ∑ k, u k * enc P (v k) := by
  unfold enc
  simp only [Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro j _
  ring
#print axioms enc_injective
#print axioms enc_digit
#print axioms enc_linear
end Packed

namespace Packed
lemma decode_lt (P x : ℕ) (hp : 0 < P) {n : ℕ} (j : Fin n) : digit P x j < P := Nat.mod_lt _ hp
theorem packed_matrix_product
    (P : ℕ) (hp : 0 < P) {n : ℕ}
    (a : Fin n → Fin n → ℕ) (b s : Fin n → ℕ)
    (hb : ∀ i, b i < P^n) (hs : ∀ i, s i < P^n)
    (hbound : ∀ i j : Fin n, (∑ k, a i k * digit P (b k) j) < P)
    (hpacked : ∀ i, ∑ k, a i k * b k = s i) :
    ∀ i j : Fin n, ∑ k, a i k * digit P (b k) j = digit P (s i) j := by
  intro i j
  have he : enc P (fun j : Fin n => ∑ k, a i k * digit P (b k) j) =
      enc P (digit P (s i) : Fin n → ℕ) := by
    rw [enc_linear, enc_digit P hp _ (hs i)]
    simp_rw [enc_digit P hp _ (hb _)]
    exact hpacked i
  have hfun := enc_injective P hp _ _ (hbound i) (decode_lt P (s i) hp) he
  exact congrFun hfun j
end Packed

#print axioms Packed.packed_matrix_product
