import RiisActualScaleGapFormal
import RiisProperResidualWeightFormal
import RiisSharpCutoff51ArithmeticFormal
open Finset Classical
noncomputable section
namespace RiisSharpCutoff51
open RiisUnequal RiisProfile RiisBorderCounts RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisP16FiniteGates RiisProfileLists RiisCatalogActual RiisImmediateParent RiisResidualStripping
open RiisP16RankAssembly RiisActualRankObstruction RiisStateBounds RiisLowCountMeans
open RiisActualTailObstruction RiisCanonicalDominanceActual RiisGeometricPeriodMean RiisActualScaleGap RiisResidualDominance
open RiisOneOneResidualFar RiisFiniteRootPrefix
set_option maxHeartbeats 3000000

/-- The near comparison of actual genuine residuals has a sharply reduced
    coefficient; uses one positive residual (otherwise canonical dominance)
    and the exact all-bias normalized mean theorem. -/
theorem actual_near_scale_sharp (a b:Bits) (n:Nat) (P:List Comp) (U V:Comp) (A B:List Comp)
    (HA:entries a n=P++U::A) (HB:entries b n=P++V::B) (HN:¬accepted a b n)
    (Hdom:¬canonicalDominance U V) (ho:4≤ones a n) (hz:1≤n-ones a n) :
    |listMean (U::A)-listMean (V::B)|≤(21/4:Real)*((n:Real)*(lawOf hp hq a n).prob)*max (weight U) (weight V) := by
  let X:=listMean (U::A)
  let Y:=listMean (V::B)
  let D:=|X-Y|
  let H:=max (weight U) (weight V)
  let N:Real:=(n:Real)*(lawOf hp hq a n).prob
  have hN:0≤N:=by unfold N;exact mul_nonneg (by positivity) (RiisRenewalMean.coin_pos hp hq a n).le
  have hD:0≤D:=abs_nonneg _
  have hH:0<H:=(show 0<weight U by unfold weight beta;positivity).trans_le (le_max_left _ _)
  have Hglobal:=RiisAllLengthParentBound.parent_bound_all 0 0 (n-ones a n) (ones a n) (Nat.zero_le _) (Nat.zero_le _) hz ho
  change (((n-ones a n)+ones a n:Nat):Real)*RiisP16Tail.u (n-ones a n) (ones a n)≤globalNu at Hglobal
  rw [Nat.sub_add_cancel (ones_le a n),←P16.coin_u] at Hglobal
  change N≤globalNu at Hglobal
  have hsmall:(20/21:Real)≤1-2*N:=by linarith [global_nu_small.2]
  have HM: X≤(5/4:Real)*H∨Y≤(5/4:Real)*H:=by
    by_cases HU:0<U.2
    · exact Or.inl ((residual_positive_mean_le5_4_head a n P U A HA HU).trans (mul_le_mul_of_nonneg_left (le_max_left _ _) (by norm_num)))
    · have HV:0<V.2:=by
        by_contra! HV
        exact Hdom (Or.inl ⟨by omega,by omega⟩)
      exact Or.inr ((residual_positive_mean_le5_4_head b n P V B HB HV).trans (mul_le_mul_of_nonneg_left (le_max_right _ _) (by norm_num)))
  have HD:=abs_le.mp (show |X-Y|≤D from le_rfl)
  have Hsum:X+Y≤(5/2:Real)*H+D:=by rcases HM with K|K <;> linarith [HD.1,HD.2]
  have HS:=residual_mass_upper (U::A) (V::B) n
    (fun C HC=>rep_len a n (entries a n) (entries_rep a n) C (by rw [HA];exact List.mem_append.mpr (Or.inr HC)))
    (fun C HC=>rep_len b n (entries b n) (entries_rep b n) C (by rw [HB];exact List.mem_append.mpr (Or.inr HC)))
  have E:=cancellation_actual a b n P (U::A) (V::B) HA HB
  have Hnear:|mean (lawOf hp hq b n)-mean (lawOf hp hq a n)|≤2*N*S (lawOf hp hq a n) (lawOf hp hq b n):=by
    by_contra! E
    apply HN
    right
    left
    dsimp [N] at E
    linarith only [E]
  rw [E.1,E.2,abs_sub_comm] at Hnear
  change D≤2*N*listS (U::A) (V::B) n at Hnear
  have Hnear':D≤2*N*(X+Y):=Hnear.trans (mul_le_mul_of_nonneg_left HS (by positivity))
  have Hnear'':D≤2*N*((5/2:Real)*H+D):=Hnear'.trans (mul_le_mul_of_nonneg_left Hsum (by positivity))
  have Hmul:=mul_le_mul_of_nonneg_right hsmall hD
  change D≤(21/4:Real)*N*H
  nlinarith only [Hnear'',Hmul]

/-- The stronger near coefficient and exact monotonic dyadic bound suffice
    for an original probability cutoff 2^-51. Residual separation remains
    an explicit hypothesis, not a race theorem disguised as mean bound. -/
theorem rank_of_scale_gap_51 (Hbound:Real) (gap:ResidualGapBelow Hbound (1/2^40))
    (a b:Bits) (n:Nat) (Horig:weight (top a n)≤Hbound)
    (hprob:(lawOf hp hq a n).prob≤(1:Real)/2^51)
    (he:ones a n=ones b n) (ho:4≤ones a n) (hz:1≤n-ones a n)
    (hw:1/2<W p n n a b) : rank (lawOf hp hq a n)<rank (lawOf hp hq b n) := by
  by_contra Hbad
  obtain ⟨P,C,U,V,A,B,HA,HB,Hne,_,Hnot⟩:=rank_obstruction a b n he ho hz hw Hbad
  have HA':entries a n=(P++[C])++U::A:=by simpa [List.append_assoc] using HA
  have HB':entries b n=(P++[C])++V::B:=by simpa [List.append_assoc] using HB
  have Hdom:¬canonicalDominance U V:=fun D=>Hbad (canonical_residual_rank a b n (P++[C]) U V A B HA' HB' Hne D (by omega) he hw)
  have Hnear:=actual_near_scale_sharp a b n (P++[C]) U V A B HA' HB' Hnot Hdom ho hz
  have HUa:=suffix_cut a n (P++[C]) U A HA'
  have HVb:=suffix_cut b n (P++[C]) V B HB'
  have Hcu:=comp_counts a n U (by rw [HA'];simp)
  have Hcv:=comp_counts b n V (by rw [HB'];simp)
  have HU:top a (len U)=U:=(Prod.ext Hcu.1 Hcu.2).symm
  have HV:top b (len V)=V:=(Prod.ext Hcv.1 Hcv.2).symm
  have HlenU:0<len U:=(entries_mem a n U (by rw [HA'];simp)).2.1
  have HlenV:0<len V:=(entries_mem b n V (by rw [HB'];simp)).2.1
  have Htop:top a n=top b n:=by unfold top;rw [he]
  have HUb:weight (top a (len U))≤Hbound:=
    (weight_mono_prefix a _ _ (rep_len a n _ (entries_rep a n) U (by rw [HA'];simp))).trans Horig
  have HVb':weight (top b (len V))≤Hbound:=
    (weight_mono_prefix b _ _ (rep_len b n _ (entries_rep b n) V (by rw [HB'];simp))).trans (by rwa [←Htop])
  have E:=gap a b (len U) (len V) HlenU HlenV (by rwa [HU,HV]) (by rwa [HU,HV]) HUb HVb'
  rw [HU,HV,←HUa,←HVb] at E
  have Hmax:0 < max (weight U) (weight V):=(show 0<weight U by unfold weight beta;positivity).trans_le (le_max_left _ _)
  change coin p a n≤(1:Real)/2^51 at hprob
  rw [P16.coin_u] at hprob
  have Hsmall:=factor_51 (n-ones a n) (ones a n) ho hprob
  rw [Nat.sub_add_cancel (ones_le a n),←P16.coin_u] at Hsmall
  have T:=mul_lt_mul_of_pos_right Hsmall Hmax
  exact (not_lt_of_ge E) (Hnear.trans_lt T)

theorem no_triangle_of_scale_gap_51 (Hbound:Real) (gap:ResidualGapBelow Hbound (1/2^40))
    (a b c:Bits) (n:Nat) (Horig:weight (top a n)≤Hbound)
    (hprob:(lawOf hp hq a n).prob≤(1:Real)/2^51) :
    ¬(1/2<W p n n a b ∧ 1/2<W p n n b c ∧ 1/2<W p n n c a) := by
  intro H
  obtain ⟨e1,e2,ho,hz⟩:=RiisLowCountFullActual.strict_triangle_high_count a b c n H
  have EB:(lawOf hp hq a n).prob=(lawOf hp hq b n).prob:=by change coin p a n=coin p b n;rw [P16.coin_u,P16.coin_u,e1]
  have EC:(lawOf hp hq a n).prob=(lawOf hp hq c n).prob:=by change coin p a n=coin p c n;rw [P16.coin_u,P16.coin_u,e1,e2]
  have TB:top a n=top b n:=by unfold top;rw [e1]
  have TC:top a n=top c n:=by unfold top;rw [e1,e2]
  have H1:=rank_of_scale_gap_51 Hbound gap a b n Horig hprob e1 ho (by omega) H.1
  have H2:=rank_of_scale_gap_51 Hbound gap b c n (by rwa [←TB]) (by rwa [←EB]) e2 (by omega) (by omega) H.2.1
  have H3:=rank_of_scale_gap_51 Hbound gap c a n (by rwa [←TC]) (by rwa [←EC]) (e1.trans e2).symm (by omega) (by omega) H.2.2
  exact lt_irrefl _ (H1.trans (H2.trans H3))

end RiisSharpCutoff51
#print axioms RiisSharpCutoff51.actual_near_scale_sharp
#print axioms RiisSharpCutoff51.no_triangle_of_scale_gap_51
