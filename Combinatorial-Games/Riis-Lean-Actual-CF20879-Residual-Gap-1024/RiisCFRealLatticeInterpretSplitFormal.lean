import RiisCFRealLatticeResidueSplitFormal
open Classical
noncomputable section
namespace RiisCFRealLattice
open RiisDyadicNumeric RiisDyadicSeries RiisDyadicLogBounds RiisNormalizedFiniteLattice
open RiisBitLeadingGaps RiisP16FiniteGates RiisLowCountMeans RiisLeadingApproximationRigidity RiisLogLatticeSeparation
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
set_option exponentiation.threshold 100000

theorem residue_one_sound (T M E P Q g:Nat) (R:List ResRow) (K:CFResidueWitness T M E P Q g false R)
    (C:Comp) (HC:C∈periodTypes T) (m k:Int) (hm:|m|≤(M:Int)) :
    dyad E≤|(m:Real)*alpha+(k:Real)+gamma C|:=by
  obtain ⟨hQ,_,Happrox⟩:=cfApprox_sound P Q K.approx
  obtain ⟨r,hr,hz,ho⟩:=K.coverage C.1 C.2 (by simpa using HC)
  have EQ:(r.z,r.o)=C:=Prod.ext hz ho
  obtain ⟨j,HL,HU⟩:=residue_row_bounds T Q r (K.valid r hr)
  rw [EQ] at HL HU
  have Hinside:=residue_inside g r (K.ranges r hr) _ HL HU
  have Hcircle (l:Int):RiisDyadicSeries.val RiisDyadicNumeric.D g≤|(Q:Real)*gamma C-(l:Real)|:=by
    have E:=circle_interval _ _ Hinside (l-j)
    convert E using 2 <;> push_cast <;> ring
  exact cf_residue_lift P Q M E g hQ Happrox K.gapBound.1 K.gapBound.2 m k hm (gamma C) Hcircle

theorem residue_two_distinct_sound (T M E P Q g:Nat) (R:List ResRow)
    (K:CFResidueWitness T M E P Q g true R)
    (C V:Comp) (HC:C∈periodTypes T) (HV:V∈periodTypes T) (HCV:C≠V)
    (m k:Int) (hm:|m|≤(M:Int)) :
    dyad E≤|(m:Real)*alpha+(k:Real)+gamma C-gamma V|:=by
  obtain ⟨hQ,_,Happrox⟩:=cfApprox_sound P Q K.approx
  obtain ⟨r,hr,hz,ho⟩:=K.coverage C.1 C.2 (by simpa using HC)
  obtain ⟨s,hs,hx,hy⟩:=K.coverage V.1 V.2 (by simpa using HV)
  have EQr:(r.z,r.o)=C:=Prod.ext hz ho
  have EQs:(s.z,s.o)=V:=Prod.ext hx hy
  have Hne:r≠s:=by intro E;subst s;exact HCV (EQr.symm.trans EQs)
  obtain ⟨j,HL,HU⟩:=residue_row_bounds T Q r (K.valid r hr)
  obtain ⟨l,SL,SU⟩:=residue_row_bounds T Q s (K.valid s hs)
  rw [EQr] at HL HU
  rw [EQs] at SL SU
  let u:Real:=(Q:Real)*gamma C-(j:Real)
  let v:Real:=(Q:Real)*gamma V-(l:Real)
  change RiisDyadicSeries.val RiisDyadicNumeric.D r.lo≤u at HL
  change u≤RiisDyadicSeries.val RiisDyadicNumeric.D r.hi at HU
  change RiisDyadicSeries.val RiisDyadicNumeric.D s.lo≤v at SL
  change v≤RiisDyadicSeries.val RiisDyadicNumeric.D s.hi at SU
  have Hu:=residue_inside g r (K.ranges r hr) u HL HU
  have Hv:=residue_inside g s (K.ranges s hs) v SL SU
  have Hrange:∀ t∈R,t.lo≤t.hi:=fun t ht=>(of_decide_eq_true (K.ranges t ht)).2.1
  have Hpair:=residue_adjacent_pairwise g R Hrange (K.ordered rfl)
  have Hord:=pairwise_or_of_mem R _ Hpair r s hr hs Hne
  have hd:(0:Real)<RiisDyadicNumeric.D:=by exact_mod_cast D_pos
  have hdelta:0≤RiisDyadicSeries.val RiisDyadicNumeric.D g:=val_nonneg _ _
  have Hcircle (i:Int):RiisDyadicSeries.val RiisDyadicNumeric.D g≤|(Q:Real)*(gamma C-gamma V)-(i:Real)|:=by
    rcases Hord with E|E
    · have Er:(r.hi:Real)+g≤s.lo:=by exact_mod_cast E
      have T:=div_le_div_of_nonneg_right Er hd.le
      have T':RiisDyadicSeries.val RiisDyadicNumeric.D (r.hi+g)≤RiisDyadicSeries.val RiisDyadicNumeric.D s.lo:=by unfold RiisDyadicSeries.val;push_cast;exact T
      have EE:RiisDyadicSeries.val RiisDyadicNumeric.D (r.hi+g)=RiisDyadicSeries.val RiisDyadicNumeric.D r.hi+RiisDyadicSeries.val RiisDyadicNumeric.D g:=by unfold RiisDyadicSeries.val;push_cast;ring
      rw [EE] at T'
      have Hdiff:RiisDyadicSeries.val RiisDyadicNumeric.D g≤v-u ∧ v-u≤1-RiisDyadicSeries.val RiisDyadicNumeric.D g:=by
        constructor <;> linarith [HL,HU,SL,SU,Hu.1,Hu.2,Hv.1,Hv.2]
      have W:=circle_interval (v-u) _ Hdiff (j-l-i)
      have Eq:v-u-((j-l-i:Int):Real)= -((Q:Real)*(gamma C-gamma V)-(i:Real)):=by unfold u v;push_cast;ring
      rwa [Eq,abs_neg] at W
    · have Er:(s.hi:Real)+g≤r.lo:=by exact_mod_cast E
      have T:=div_le_div_of_nonneg_right Er hd.le
      have T':RiisDyadicSeries.val RiisDyadicNumeric.D (s.hi+g)≤RiisDyadicSeries.val RiisDyadicNumeric.D r.lo:=by unfold RiisDyadicSeries.val;push_cast;exact T
      have EE:RiisDyadicSeries.val RiisDyadicNumeric.D (s.hi+g)=RiisDyadicSeries.val RiisDyadicNumeric.D s.hi+RiisDyadicSeries.val RiisDyadicNumeric.D g:=by unfold RiisDyadicSeries.val;push_cast;ring
      rw [EE] at T'
      have Hdiff:RiisDyadicSeries.val RiisDyadicNumeric.D g≤u-v ∧ u-v≤1-RiisDyadicSeries.val RiisDyadicNumeric.D g:=by
        constructor <;> linarith [HL,HU,SL,SU,Hu.1,Hu.2,Hv.1,Hv.2]
      have W:=circle_interval (u-v) _ Hdiff (i-j+l)
      have Eq:u-v-((i-j+l:Int):Real)= (Q:Real)*(gamma C-gamma V)-(i:Real):=by unfold u v;push_cast;ring
      rwa [Eq] at W
  have G:=cf_residue_lift P Q M E g hQ Happrox K.gapBound.1 K.gapBound.2 m k hm (gamma C-gamma V) Hcircle
  convert G using 2 <;> ring

theorem periodTypes_mono {T U:Nat} (H:T≤U) (C:Comp) (HC:C∈periodTypes T):C∈periodTypes U:=by
  unfold periodTypes at *
  obtain ⟨o,ho,HC⟩:=List.mem_flatMap.mp HC
  obtain ⟨z,hz,rfl⟩:=List.mem_map.mp HC
  have HOC:=List.mem_range.mp ho
  have HZ:=List.mem_filter.mp hz
  have HZc:=List.mem_range.mp HZ.1
  have HH:=of_decide_eq_true HZ.2
  refine List.mem_flatMap.mpr ⟨o,List.mem_range.mpr (by omega),List.mem_map.mpr ⟨z,List.mem_filter.mpr ⟨List.mem_range.mpr (by omega),?_⟩,rfl⟩⟩
  exact decide_eq_true ⟨HH.1,HH.2.1,HH.2.2.trans (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by norm_num) H))⟩

/-- Complete mathematical interpretation of one certified homogeneous and
    two certified finite CF residue checks. Same coefficient type is handled
    by the homogeneous gate and cannot create a hidden exception. -/
theorem normalized_of_CF (B E1 E2 E3 P0 Q0 P1 Q1 g1 P2 Q2 g2:Nat)
    (R1 R2:List ResRow) (h13:E1≤E3) (h12:E1≤E2)
    (H0:cfHomCheck (M B) E1 P0 Q0=true)
    (H1:CFResidueWitness (E1+12) (M B) E2 P1 Q1 g1 false R1)
    (H2:CFResidueWitness (E2+12) (M B) E3 P2 Q2 g2 true R2):
    NormalizedLattice B E1 E2 E3 := by
  constructor
  · exact cf_hom_sound B E1 P0 Q0 H0
  · intro m k C hm HC Hne
    exact residue_one_sound _ _ _ _ _ _ _ H1 C HC m k hm
  · intro m k C V hm HC HV Hne
    by_cases H:C=V
    · subst V
      simp only [add_sub_cancel_right] at Hne ⊢
      exact (dyad_antitone h13).trans (cf_hom_sound B E1 P0 Q0 H0 m k hm Hne)
    · exact residue_two_distinct_sound _ _ _ _ _ _ _ H2 C V (periodTypes_mono (by omega) C HC) HV H m k hm
end RiisCFRealLattice
#print axioms RiisCFRealLattice.normalized_of_CF
