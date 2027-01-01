import PalUpperFinite
namespace Palindrome
open scoped BigOperators

theorem pow_linear_decay (b:ℝ) (_hb:0<b) (hb1:b ≤ 1) (J:ℕ):
    (1-b)^J*(1+(J:ℝ)*b) ≤ 1:=by
  induction J with
  | zero=>simp
  | succ J ih=>
    rw [pow_succ,Nat.cast_succ]
    have H:(1-b)*(1+((J:ℝ)+1)*b) ≤ 1+(J:ℝ)*b:=by nlinarith [mul_nonneg (show 0 ≤ (J:ℝ)+1 by positivity) (sq_nonneg b)]
    have Hp:0 ≤ (1-b)^J:=pow_nonneg (by linarith) _
    calc
      _ = (1-b)^J*((1-b)*(1+((J:ℝ)+1)*b)):=by ring
      _  ≤  (1-b)^J*(1+(J:ℝ)*b):=mul_le_mul_of_nonneg_left H Hp
      _  ≤  _:=ih

theorem pow_decay_inv (b:ℝ) (hb:0<b) (hb1:b ≤ 1) (J:ℕ):
    (1-b)^J ≤ 1/(b*((J:ℝ)+1)):=by
  apply (le_div_iff₀ (mul_pos hb (by positivity))).mpr
  have H:=pow_linear_decay b hb hb1 J
  have H2:b*((J:ℝ)+1) ≤ 1+(J:ℝ)*b:=by linarith
  exact (mul_le_mul_of_nonneg_left H2 (pow_nonneg (by linarith) _)).trans H

theorem nat_pow_dominates (g d:ℕ) (hg:2 ≤ g):d+1 ≤ g^d:=by
  induction d with
  | zero=>simp
  | succ d ih=>
    rw [pow_succ]
    have H:=Nat.mul_le_mul_right g ih
    have H':(d+1)*2 ≤ (d+1)*g:=Nat.mul_le_mul_left _ hg
    omega

theorem block_count_lower (g m d:ℕ) (hg:2 ≤ g):
    m+d ≤ 14*g^d*((layoutBlocks g m d).card+1):=by
  let J:ℕ:=(m/2-1)/blockSize g d
  have HS:blockSize g d ≤ 5*g^d:=by
    unfold blockSize
    have :=nat_pow_dominates g d hg
    omega
  have HP:0<blockSize g d:=by unfold blockSize; omega
  have Hdiv:=Nat.mod_add_div (m/2-1) (blockSize g d)
  have Hmod:=Nat.mod_lt (m/2-1) HP
  have H1:m/2-1<(J+1)*blockSize g d:=by
    rw [Nat.succ_mul]
    change (m/2-1)%blockSize g d+blockSize g d*J=m/2-1 at Hdiv
    rw [mul_comm (blockSize g d) J] at Hdiv
    omega
  have H2:(J+1)*blockSize g d ≤ (J+1)*(5*g^d):=Nat.mul_le_mul_left _ HS
  have Hd:=nat_pow_dominates g d hg
  have H3:2*(m/2-1)+3≥m:=by omega
  have H4:1 ≤ J+1:=Nat.succ_le_succ (Nat.zero_le J)
  have H5:g^d ≤ g^d*(J+1):=by simpa only [mul_one] using Nat.mul_le_mul_left (g^d) H4
  let T:=g^d*(J+1)
  have HT:g^d ≤ T:=H5
  have HT1:1 ≤ T:=by omega
  have H7:2*((J+1)*blockSize g d) ≤ 10*T:=by
    calc
      _ ≤ 2*((J+1)*(5*g^d)):=Nat.mul_le_mul_left 2 H2
      _ = _:=by dsimp [T]; ring
  have Hm:m+d ≤ 14*T:=by omega
  simpa [layoutBlocks,J,T,mul_assoc] using Hm

end Palindrome
#print axioms Palindrome.pow_linear_decay
#print axioms Palindrome.pow_decay_inv
#print axioms Palindrome.nat_pow_dominates
#print axioms Palindrome.block_count_lower
