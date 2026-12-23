import Mathlib
import RiisUniversalPositiveKernelFormal
import RiisTwoOneProfileFormal
open Finset Classical
noncomputable section
namespace RiisOneZeroActual
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisDescriptorCoverage RiisLowCountShape RiisLowCountMeans
open RiisP16Normalization RiisRenewalMean RiisP16ActualMean RiisActualRank RiisKernelIdentity RiisKernelReindex
open RiisTwoOneProfile RiisUniversalPositiveKernel
set_option maxHeartbeats 2000000

theorem zero_or_full_tie (a b : Bits) (n : Nat) (H : ones a n=ones b n) (Ho : ones a n=0∨ones a n=n) :
    W p n n a b=1/2 := by
  have HS : sameProfile a b n := by
    intro j hj hj0
    have ha : j∈profile a n := by
      rw [pure_profile a n (by omega),mem_erase,mem_range];omega
    have hb : j∈profile b n := by
      rw [pure_profile b n (by omega),mem_erase,mem_range];omega
    exact ⟨⟨fun _=>(mem_profile b n j).mp hb |>.2.2,fun _=>(mem_profile a n j).mp ha |>.2.2⟩,fun _=>by
      rcases Ho with H0|Hn
      · have A:=(pure_prefix_counts a n j hj).1 H0
        have B:=(pure_prefix_counts b n j hj).1 (by omega)
        omega
      · have A:=(pure_prefix_counts a n j hj).2 (by omega)
        have B:=(pure_prefix_counts b n j hj).2 (by omega)
        have HA:=ones_le a j
        have HB:=ones_le b j
        omega⟩
  rw [profile_race_left hp hq HS b n]
  have E:=score_swap (lawOf hp hq b n) (lawOf hp hq b n) n n
  rw [score_half_unequal hp hq] at E
  linarith

def oneFull (n j : Nat) : Real := if j=n then 16*beta^(n-1) else 0
def oneShape (w : Bits) (n t : Nat) : Prop :=
  t<n ∧ ∀ j,RiisP16ActualMean.val w n j=pure t j+oneFull n j

theorem one_has_shape (w : Bits) (n : Nat) (H : ones w n=1) : ∃ t,oneShape w n t := by
  obtain ⟨t,ht,Ht⟩:=pure_chain w n
  have ht':=pure_endpoint_strict w n t (by omega) ht Ht
  refine ⟨t,ht',?_⟩
  intro j
  by_cases Hn:j=n
  · subst j
    rw [border_val w n n (full_mem w n (by have := ones_le w n;omega)),H,pow_one]
    simp [oneFull,RiisTwoOneProfile.pure,show ¬n≤t by omega]
  · by_cases Hpure:0<j∧j≤t
    · have HM:=(mem_filter.mp ((Ht j).mpr Hpure))
      rw [border_val w n j HM.1,HM.2,pow_zero,one_mul,Nat.sub_zero]
      simp [RiisTwoOneProfile.pure,oneFull,Hn,Hpure]
    · have Hnone : j∉profile w n := by
        intro Hm
        have HB:=(mem_profile w n j).mp Hm
        by_cases H0:ones w j=0
        · exact Hpure ((Ht j).mp (mem_filter.mpr ⟨Hm,H0⟩))
        · have E:=positive_proper_counts w n j 1 H (lt_of_le_of_ne HB.2.1 Hn) HB.2 (by omega)
          omega
      rw [val_outside w n j Hnone]
      simp [RiisTwoOneProfile.pure,oneFull,Hn,Hpure]

theorem weak_order (a b : Bits) (n tA tB : Nat) (HA : oneShape a n tA) (HB : oneShape b n tB)
    (ht : tA≤tB) : 1/2≤W p n n a b := by
  let A:=lawOf hp hq a n
  let B:=lawOf hp hq b n
  have hn : 0<n:=by have := HA.1;omega
  have hD (d : Nat) (hd : d<n) : 0≤delta A B d := by
    unfold delta
    rw [←RiisCatalogActual.val_h a n d hd,←RiisCatalogActual.val_h b n d hd,HA.2,HB.2]
    unfold RiisTwoOneProfile.pure
    split_ifs with h1 h2
    · simp
    · have Hpos : 0≤beta^(n-d) := by unfold beta;positivity
      linarith
    · omega
    · simp
  have HF:=source_score_identity A B hn (RiisRenewalMean.coin_pos hp hq a n) (RiisRenewalMean.coin_pos hp hq b n)
  have Hnon : 0≤∑ d∈range n,(h B d-h A d)*G A B (n-d) := by
    apply sum_nonneg
    intro d hd
    exact mul_nonneg (hD d (mem_range.mp hd)) (G_positive hp hq a b n (n-d) hn (by omega)).le
  rw [←HF] at Hnon
  have E:=score_half_unequal hp hq n n a b
  change score A B n n=2*W p n n a b-1 at E
  linarith

theorem one_no_triangle (a b c : Bits) (n : Nat) (HA : ones a n=1) (HB : ones b n=1) (HC : ones c n=1) :
    ¬(1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  obtain ⟨x,Hx⟩:=one_has_shape a n HA
  obtain ⟨y,Hy⟩:=one_has_shape b n HB
  obtain ⟨z,Hz⟩:=one_has_shape c n HC
  have helper (a b : Bits) (x y : Nat) (Hx : oneShape a n x) (Hy : oneShape b n y)
      (H : 1/2<W p n n a b) : x<y := by
    by_contra! K
    have E:=weak_order b a n y x Hy Hx K
    have S:=score_swap (lawOf hp hq a n) (lawOf hp hq b n) n n
    rw [score_half_unequal hp hq,score_half_unequal hp hq] at S
    linarith
  rintro ⟨U,V,T⟩
  have H1:=helper a b x y Hx Hy U
  have H2:=helper b c y z Hy Hz V
  have H3:=helper c a z x Hz Hx T
  omega

end RiisOneZeroActual
#print axioms RiisOneZeroActual.zero_or_full_tie
#print axioms RiisOneZeroActual.one_no_triangle

