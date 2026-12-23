import RiisAdaptiveAbsTransferCoreFormal
open Classical
noncomputable section
namespace RiisAdaptiveNormalizedReal
open RiisDirectNormalizedRealCore RiisDirectNumeric RiisWeightedCircleBins RiisAdaptiveAbsTransfer
open RiisDyadicNumeric RiisDyadicSeriesAnalytic RiisLogLatticeSeparation
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

def periodWeight (C:Comp):Real:=(16:Real)^(C.1+C.2)/(15:Real)^C.1
theorem upper_real (r:RepRow) (u:Nat) (H:(16:Nat)^(r.z+r.o)≤u*15^r.z):
    periodWeight (r.z,r.o)≤(u:Real):=by
  unfold periodWeight
  apply (div_le_iff₀ (by positivity)).2
  exact_mod_cast H

theorem periodTypes_weight (T:Nat) (C:Comp) (HC:C∈periodTypes T):
    periodWeight C≤(2:Real)^T:=by
  unfold periodTypes at HC
  obtain ⟨o,ho,HC⟩:=List.mem_flatMap.mp HC
  obtain ⟨z,hz,rfl⟩:=List.mem_map.mp HC
  have HH:=of_decide_eq_true (List.mem_filter.mp hz).2
  unfold periodWeight
  apply (div_le_iff₀ (by positivity)).2
  exact_mod_cast HH.2.2

theorem lb_lower:(2:Real)/31≤lb:=by
  have A:=(atanh_log_bounds (1/31:Real) (by norm_num) (by norm_num) 1).1
  have E:Real.log (1+1/31:Real)-Real.log (1-1/31:Real)=lb:=by
    unfold lb
    rw [←Real.log_div (by norm_num) (by norm_num)]
    congr 1
    norm_num
  rw [E] at A
  norm_num [atanhSum,Finset.sum_range_succ] at A
  exact A

/-- Exact real adaptive leading form budget, independently useful at the
    original source boundary. All nonzero forms, including the integer
    tie m=0 and identical period representative, are included. -/
structure AdaptiveNormalized (M h T U:Nat):Prop where
  bound:∀ m k:Int,∀ C D:Comp,|m|≤(M:Int)→C∈periodTypes T→D∈periodTypes U→
    (m:Real)*alpha+(k:Real)+gamma C-gamma D≠0→
    ∃ u v:Nat,∃ L:Real,
      periodWeight C≤(u:Real) ∧ periodWeight D≤(v:Real) ∧
      0≤L ∧ L≤1/31 ∧
      L≤lb*|(m:Real)*alpha+(k:Real)+gamma C-gamma D| ∧
      (5/4:Real)*((u:Real)+(v:Real))<((49/50:Real)*L-dyad 29)*(2:Real)^h

theorem adaptive_normalized_of_integer (M h T U:Nat) (R S:List RepRow)
    (HT:T≤U) (K:AdaptiveCircle M h R S) (RA:RepCatalog T R) (RB:RepCatalog U S)
    (Hα:alphaRepCheck 49529755329949340511=true)
    (Htie:(5/4:Real)*((2:Real)^T+(2:Real)^U)<((49/50:Real)*(1/31)-dyad 29)*(2:Real)^h):
    AdaptiveNormalized M h T U := by
  constructor
  intro m k C V hm HC HV Hnon
  by_cases tie:m=0∧C=V
  · have hm0:=tie.1
    have HCV:=tie.2
    subst m
    subst V
    simp only [Int.cast_zero,zero_mul,zero_add,add_sub_cancel_right] at Hnon ⊢
    have hk:k≠0:=by exact_mod_cast Hnon
    have hki:(1:Int)≤|k|:=by have:=abs_pos.mpr hk;omega
    have hkr:(1:Real)≤|(k:Real)|:=by exact_mod_cast hki
    refine ⟨2^T,2^U,1/31,?_,?_,by norm_num,le_rfl,?_,?_⟩
    · have E:=periodTypes_weight T C HC
      exact_mod_cast E
    · have E:=periodTypes_weight U C HV
      exact_mod_cast E
    · have E:=mul_le_mul_of_nonneg_left hkr lb_pos.le
      nlinarith only [E,lb_lower]
    · exact_mod_cast Htie
  obtain ⟨r,hr,EQr⟩:=catalog_rep_exists T R RA C HC
  obtain ⟨s,hs,EQs⟩:=catalog_rep_exists U S RB V HV
  have hne:m≠0∨r.rep≠s.rep:=by
    by_cases H:m=0
    · right
      intro E
      have HC':C∈periodTypes U:=periodTypes_mono HT C HC
      obtain ⟨t,ht,EQt⟩:=catalog_rep_exists U S RB C HC'
      have Hrt:r.rep=t.rep:=rep_deterministic T U R S RA RB r t hr ht
        (congrArg Prod.fst (EQr.trans EQt.symm)) (congrArg Prod.snd (EQr.trans EQt.symm))
      have Hts:t=s:=rep_injective U S RB t s ht hs (Hrt.symm.trans E)
      have HCV:C=V:=EQt.symm.trans (by rw [Hts];exact EQs)
      exact tie ⟨H,HCV⟩
    · exact Or.inl H
  have hmN:m.natAbs≤M:=by rw [←Int.natCast_natAbs] at hm;exact_mod_cast hm
  obtain ⟨u,v,g,hu,hv,hG,hcirc,hmargin⟩:=K.circle r hr s hs m hmN hne
  have Hr:=rep_round_real T r (RA.valid r hr)
  have Hs:=rep_round_real U s (RB.valid s hs)
  rw [EQr] at Hr
  rw [EQs] at Hs
  let L:Real:=(2/31:Real)*((g:Real)-(M:Real)-2)/(DD:Real)
  have hDG:(0:Real)<(DD:Real):=by exact_mod_cast DD_pos
  have hG':(M:Real)+2≤(g:Real):=by exact_mod_cast hG
  have hL:0≤L:=by unfold L;exact div_nonneg (mul_nonneg (by norm_num) (by linarith)) hDG.le
  have hU:periodWeight C≤(u:Real):=by rw [←EQr];exact upper_real r u hu
  have hV:periodWeight V≤(v:Real):=by rw [←EQs];exact upper_real s v hv
  have D2:2*(g:Int)≤(DD:Int):=by omega
  have D2R:2*(g:Real)≤(DD:Real):=by exact_mod_cast D2
  have Hmax:((g:Real)-(M:Real)-2)/(DD:Real)≤1/2:=(div_le_iff₀ hDG).2 (by linarith [show 0≤(M:Real) by positivity])
  have hLmax:L≤1/31:=by
    unfold L
    rw [mul_div_assoc]
    nlinarith only [mul_le_mul_of_nonneg_left Hmax (show (0:Real)≤2/31 by norm_num)]
  have HαR:=alpha_round_real _ Hα
  have Q:=rounded_inhomogeneous_gap DD (49529755329949340511:Int) (r.rep:Int) (s.rep:Int) m (-k) alpha
    (gamma C) (gamma V) DD_pos HαR Hr Hs
  have hmR:|(m:Real)|≤(M:Real):=by rw [←Int.cast_abs,←Int.cast_natAbs];exact_mod_cast hmN
  let R0:Int:=min ((m*49529755329949340511+(r.rep:Int)-(s.rep:Int))%(DD:Int))
    ((DD:Int)-(m*49529755329949340511+(r.rep:Int)-(s.rep:Int))%(DD:Int))
  have HCReal:(g:Real)≤(R0:Real):=by exact_mod_cast hcirc
  change ((R0:Real)-|(m:Real)|-2)/(DD:Real)≤_ at Q
  have W:=div_le_div_of_nonneg_right (show (g:Real)-(M:Real)-2≤(R0:Real)-|(m:Real)|-2 by linarith only [hmR,HCReal]) hDG.le
  have G:=W.trans Q
  have G':((g:Real)-(M:Real)-2)/(DD:Real)≤|(m:Real)*alpha+(k:Real)+gamma C-gamma V|:=by
    convert G using 2 <;> push_cast <;> ring
  have A:=mul_le_mul_of_nonneg_left G' (show (0:Real)≤2/31 by norm_num)
  have E:=mul_le_mul_of_nonneg_right lb_lower (abs_nonneg ((m:Real)*alpha+(k:Real)+gamma C-gamma V))
  have HL:L≤lb*|(m:Real)*alpha+(k:Real)+gamma C-gamma V|:=by unfold L;rw [mul_div_assoc];exact A.trans E
  exact ⟨u,v,L,hU,hV,hL,hLmax,HL,margin_sound M h u v g hG hmargin⟩

end RiisAdaptiveNormalizedReal
#print axioms RiisAdaptiveNormalizedReal.adaptive_normalized_of_integer
