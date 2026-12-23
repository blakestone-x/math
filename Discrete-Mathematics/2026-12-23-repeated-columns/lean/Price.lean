import Diagonal
import Reserve
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Sqrt

/-! Put together the three disjoint parts of the bill. -/
namespace Column.Model
open Finset
set_option maxHeartbeats 1800000
variable {n p M L W : ℕ} [NeZero n] [NeZero p] [NeZero M]
  {q : ZMod M →+ Labels n p} {S : Finset (ZMod M)}
  {f : ZMod n → ZMod p} {a : ZMod p}

omit [NeZero n] in
theorem pay_mixed (h : Model q S f a L) {B : Finset (ZMod n)} (no : 0 ∉ B)
    (b : B.card=p) (lo : W*W ≤ L) :
    2*p*W ≤ (∑ i ∈ B, weight q S i) + weight q S 0 := by
  have v : (p*W)*(p*W) ≤ (∑ i ∈ B, weight q S i)*weight q S 0 := by
    calc
      _ ≤ p*(p*L) := by nlinarith [Nat.mul_le_mul_left (p*p) lo]
      _ = ∑ _ ∈ B, p*L := by rw [sum_const,smul_eq_mul,b]
      _ ≤ _ := by
        rw [sum_mul]
        apply sum_le_sum
        intro i hi
        exact h.mixed (fun he => no (he ▸ hi))
  by_contra! e
  let X := ∑ i ∈ B, weight q S i
  let Y := weight q S 0
  have sq : 4*(X*Y) ≤ (X+Y)*(X+Y) := by
    rcases le_total X Y with r|r
    · nlinarith [Nat.mul_le_mul r r,Nat.mul_le_mul_right (Y-X) r,
        congrArg (· * Y) (Nat.sub_add_cancel r),congrArg (· * X) (Nat.sub_add_cancel r)]
    · nlinarith [Nat.mul_le_mul r r,Nat.mul_le_mul_right (X-Y) r,
        congrArg (· * Y) (Nat.sub_add_cancel r),congrArg (· * X) (Nat.sub_add_cancel r)]
  change X+Y < 2*p*W at e
  change _ ≤ X*Y at v
  nlinarith [Nat.mul_self_lt_mul_self e]

private theorem combine {D k x y z p b W : ℕ} (tot : x+y+z=D)
    (hp : 100000 ≤ p) (hw : 10000000 ≤ W)
    (ct : k+p+b+2=2*p) (frac : 398*p ≤ 1000*b+999)
    (hx : k*W ≤ x+20*W) (hy : 2*p*W ≤ y) (hz : b*(1413*W) ≤ 1000*z) :
    3164*p*(W+1)+1000 ≤ 1000*D := by
  have g := congrArg (· * W) ct
  have q := Nat.mul_le_mul_right W frac
  have r := Nat.mul_le_mul_right W hp
  have s := Nat.mul_le_mul_left p hw
  nlinarith

theorem cost (h : Model q S f a L) (hp : 100000 ≤ p)
    (hw : 10000000 ≤ W) (lo : W*W ≤ L) :
    3164*p*(W+1)+1000 ≤ 1000*S.card := by
  by_cases bd : S.card ≤ 4*p*W
  swap
  · nlinarith [Nat.mul_le_mul_left p hw]
  let I := univ.erase (0:ZMod n)
  have ci : I.card+2=2*p := by
    have size := h.size
    have pn := NeZero.pos n
    unfold I
    rw [card_erase_of_mem (mem_univ _),card_univ,ZMod.card]
    omega
  have fat := h.thick hw lo hp bd
  obtain ⟨H,sh,ch⟩ := exists_subset_card_eq
    (show 398*p/1000 ≤ (heavy q S W).card by omega)
  have hi : H ⊆ I := sh.trans (filter_subset _ _)
  have c := card_sdiff_add_card_eq_card hi
  obtain ⟨B,sb,cb⟩ := exists_subset_card_eq (show p ≤ (I \ H).card by omega)
  let U := (I \ H) \ B
  have u : U.card+B.card=(I \ H).card := card_sdiff_add_card_eq_card sb
  have no : 0 ∉ I \ H := by intro he;exact notMem_erase _ _ (mem_sdiff.mp he).1
  have r := h.reserve (U:=U) (fun he => no (mem_sdiff.mp he).1) hp (by omega) lo
  have m := h.pay_mixed (fun he => no (sb he)) cb lo
  have z : H.card*(1413*W) ≤ 1000*(∑ i ∈ H, weight q S i) := by
    rw [mul_sum,← smul_eq_mul,← sum_const]
    exact sum_le_sum (fun i hi => (mem_filter.mp (sh hi)).2)
  have all : (∑ i ∈ U, weight q S i)+((∑ i ∈ B,weight q S i)+weight q S 0)+
      (∑ i ∈ H, weight q S i) = S.card := by
    have t := sum_sdiff sb (f:=weight q S)
    have j := sum_sdiff hi (f:=weight q S)
    change (∑ i ∈ U, weight q S i)+_=_ at t
    have g : (∑ i ∈ I,weight q S i)+weight q S 0=S.card :=
      (sum_erase_add _ _ (mem_univ _)).trans (full_bill q S)
    omega
  exact combine all hp hw (by omega) (by omega) r m z

#print axioms cost
end Column.Model
