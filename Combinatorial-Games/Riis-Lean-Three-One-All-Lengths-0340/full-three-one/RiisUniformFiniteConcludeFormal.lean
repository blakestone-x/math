import Mathlib
import RiisUniformFiniteCheckFormal
open Finset Classical
noncomputable section
namespace RiisUniformFiniteConclude
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisFiniteRelativeGate RiisFiniteProfile RiisFiniteIntegerRank RiisLowCountMeans RiisSparseUnscaled
open RiisUniformFiniteGate RiisUniformFiniteCheck RiisFiniteCensus RiisFiniteVerifier
set_option maxHeartbeats 2000000

theorem U_eq (N o : Nat) (H : o≤N) : U N o=RiisP16Tail.u (N-o) o := by
  unfold U D L RiisP16Tail.u
  push_cast
  rw [div_pow,div_pow,one_pow,show (16:Real)^N=(16:Real)^(N-o)*16^o by rw [←pow_add,Nat.sub_add_cancel H]]
  field_simp
  ring

theorem actual_bounds (a : Bits) (n N o : Nat) (hN : 15≤N) (H : N≤n) (Ho : o≤N)
    (ha : ones a n=o) :
    (lawOf hp hq a n).prob≤U N o ∧ (n:Real)*(lawOf hp hq a n).prob≤v N o := by
  have hno : o≤n:=Ho.trans H
  have Hu : (lawOf hp hq a n).prob=RiisP16Tail.u (n-o) o := by
    change coin p a n=_
    rw [P16.coin_u,ha]
  rw [Hu,U_eq N o Ho,v,U_eq N o Ho]
  have E:=RiisP16Tail.u_monotone (N-o) o (n-o) o (by omega) (by omega)
  have F:=RiisP16Tail.nu_monotone (N-o) o (n-o) o (by omega) (by omega) (by omega)
  rw [Nat.sub_add_cancel Ho,Nat.sub_add_cancel hno] at F
  exact ⟨E,F⟩

theorem uniform_mean_order (a b : Bits) (N M n o : Nat) (A B : Shape) (rows : List Shape)
    (hN : 15≤N) (hNn : N≤n) (hnM : n≤M) (Ho : o=2∨o=3)
    (HA : wordMatches a n o A) (HB : wordMatches b n o B)
    (hA : A.r=none) (hB : B.r=none) (H : verify N M o rows=true) :
    (1/2 < W p n n a b ↔ sp A<sp B) ∧ (W p n n a b<1/2 ↔ sp B<sp A) := by
  have H' := H
  simp only [verify,Bool.and_eq_true,decide_eq_true_eq] at H'
  have HC:=List.all_eq_true.mp H'.1.2
  have HS:=RiisUniformFiniteCheck.adjacent_sound N M o rows Ho HC H'.2
  have Hcover:=uniform_cover N M o rows Ho H
  have HAm:=Hcover A (simple_monotone n M o A Ho hnM HA.2.2.1 hA)
  have HBm:=Hcover B (simple_monotone n M o B Ho hnM HB.2.2.1 hB)
  have E:=actual_bounds a n N o hN hNn (by omega) HA.1
  have F:=actual_bounds b n N o hN hNn (by omega) HB.1
  have Hswap:=score_swap (lawOf hp hq a n) (lawOf hp hq b n) n n
  rw [score_half_unequal hp hq,score_half_unequal hp hq] at Hswap
  by_cases Heq:A=B
  · subst B
    have Htie:=same_shape_tie a b n o A HA HB
    rw [Htie]
    simp
  · rcases pairwise_comparable _ _ HS A B HAm HBm Heq with Hab|Hba
    · have Hwin:=actual_good a b n o A B _ _ HA HB E.2 E.1 Hab
      exact ⟨⟨fun _=>Hab.2.1,fun _=>Hwin⟩,⟨fun H=>by linarith,fun H=>False.elim (lt_asymm Hab.2.1 H)⟩⟩
    · have Hwin:=actual_good b a n o B A _ _ HB HA F.2 F.1 Hba
      have Hloss : W p n n a b<1/2 := by linarith
      exact ⟨⟨fun H=>by linarith,fun H=>False.elim (lt_asymm Hba.2.1 H)⟩,⟨fun _=>Hba.2.1,fun _=>Hloss⟩⟩

end RiisUniformFiniteConclude
#print axioms RiisUniformFiniteConclude.uniform_mean_order

