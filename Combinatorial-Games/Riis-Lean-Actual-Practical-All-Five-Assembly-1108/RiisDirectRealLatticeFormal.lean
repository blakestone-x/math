import RiisCFRealLatticeStageSplitFormal
import RiisDirectCircleWitnessFormal
open Classical
noncomputable section
namespace RiisDirectRealLattice
open RiisDyadicNumeric RiisDyadicSeries RiisDyadicLogBounds RiisDirectNumeric RiisDirectCrossGap
open RiisNormalizedFiniteLattice RiisCFRealLattice RiisBitLeadingGaps RiisLogLatticeSeparation
open RiisActualBitLattice RiisP16FiniteGates
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
set_option exponentiation.threshold 100000

theorem DD_pos:0<DD:=by decide
theorem DA_pos:0<DA:=by decide
theorem scale_eq:RiisDyadicNumeric.D=DD*DA:=by decide +kernel

theorem alpha_round_real (AF:Nat) (H:alphaRepCheck AF=true):|(DD:Real)*alpha-(AF:Real)|≤1 := by
  unfold alphaRepCheck at H
  obtain ⟨H1,H2⟩:=of_decide_eq_true H
  have H1r:(AF:Real)*logBeta.2≤4*(logTwo.1:Real)*DD:=by exact_mod_cast H1
  have H2r:4*(logTwo.2:Real)*DD≤((AF:Real)+1)*logBeta.1:=by exact_mod_cast H2
  have hL:0<(logBeta.1:Real):=by exact_mod_cast logBeta_pos_exact
  have hU:0<(logBeta.2:Real):=by norm_num [logBeta]
  have hD:(0:Real)<DD:=by exact_mod_cast DD_pos
  have A:=alpha_interval
  have E1:(AF:Real)≤(DD:Real)*(4*(logTwo.1:Real)/logBeta.2):=by
    calc
      _ ≤ ((DD:Real)*(4*(logTwo.1:Real)))/(logBeta.2:Real) :=
        (le_div_iff₀ hU).2 (by nlinarith only [H1r])
      _ = _ := by ring
  have E2:(DD:Real)*(4*(logTwo.2:Real)/logBeta.1)≤(AF:Real)+1:=by
    calc
      _ = ((DD:Real)*(4*(logTwo.2:Real)))/(logBeta.1:Real) := by ring
      _ ≤ _ := (div_le_iff₀ hL).2 (by nlinarith only [H2r])
  have L:=E1.trans (mul_le_mul_of_nonneg_left A.1 hD.le)
  have U:=(mul_le_mul_of_nonneg_left A.2 hD.le).trans E2
  rw [abs_of_nonneg (by linarith)]
  linarith

theorem rep_round_real (T:Nat) (r:RepRow) (H:repValid T r=true):
    |(DD:Real)*gamma (r.z,r.o)-(r.rep:Real)|≤1 := by
  let I:=periodInterval r.z r.o
  have H':0<r.z ∧ 0<r.o ∧ r.z≤11*T ∧ r.o≤T/4 ∧ r.rep=I.1/DA ∧ I.2≤(r.rep+1)*DA ∧ 0<r.rep ∧ r.rep<DD:=of_decide_eq_true H
  obtain ⟨hz,ho,_,_,Heq,Hhi,_,_⟩:=H'
  have HB:=periodInterval_sound r.z r.o ho
  rw [←gamma_real_eq r.z r.o hz ho] at HB
  have HloNat:r.rep*DA≤I.1:=by rw [Heq];exact Nat.div_mul_le_self _ _
  have Hlo:(r.rep:Real)*DA≤(I.1:Real):=by exact_mod_cast HloNat
  have Hhi':(I.2:Real)≤((r.rep:Real)+1)*DA:=by exact_mod_cast Hhi
  have hD:(0:Real)<RiisDyadicNumeric.D:=by exact_mod_cast D_pos
  have hDA:(0:Real)<DA:=by exact_mod_cast DA_pos
  have DEq:(RiisDyadicNumeric.D:Real)=(DD:Real)*(DA:Real):=by exact_mod_cast scale_eq
  have L:RiisDyadicSeries.val RiisDyadicNumeric.D I.1≤gamma (r.z,r.o):=HB.lower
  have U:gamma (r.z,r.o)≤RiisDyadicSeries.val RiisDyadicNumeric.D I.2:=HB.upper
  unfold RiisDyadicSeries.val at L U
  have L':(I.1:Real)≤gamma (r.z,r.o)*(RiisDyadicNumeric.D:Real):=(div_le_iff₀ hD).mp L
  have U':gamma (r.z,r.o)*(RiisDyadicNumeric.D:Real)≤I.2:=(le_div_iff₀ hD).mp U
  rw [DEq] at L' U'
  have A:(r.rep:Real)≤(DD:Real)*gamma (r.z,r.o):=by
    apply (mul_le_mul_right hDA).mp
    nlinarith only [Hlo,L']
  have B:(DD:Real)*gamma (r.z,r.o)≤(r.rep:Real)+1:=by
    apply (mul_le_mul_right hDA).mp
    nlinarith only [Hhi',U']
  rw [abs_of_nonneg (by linarith)]
  linarith

theorem rep_range (T:Nat) (R:List RepRow) (K:RepCatalog T R) (r:RepRow) (hr:r∈R):
    0<r.rep ∧ r.rep<DD := by
  have H:=of_decide_eq_true (K.valid r hr)
  exact H.2.2.2.2.2.2

theorem rep_deterministic (T U:Nat) (R S:List RepRow) (K:RepCatalog T R) (L:RepCatalog U S)
    (r s:RepRow) (hr:r∈R) (hs:s∈S) (hz:r.z=s.z) (ho:r.o=s.o):r.rep=s.rep := by
  have A:=of_decide_eq_true (K.valid r hr)
  have B:=of_decide_eq_true (L.valid s hs)
  rw [A.2.2.2.2.1,B.2.2.2.2.1,hz,ho]

theorem rep_injective (T:Nat) (R:List RepRow) (K:RepCatalog T R) (r s:RepRow) (hr:r∈R) (hs:s∈R)
    (H:r.rep=s.rep):r=s := by
  by_contra! Hne
  have HP:=List.pairwise_map.mp (adjacentStrict_sound _ K.strict)
  rcases pairwise_or_of_mem R (fun a b:RepRow=>a.rep<b.rep) HP r s hr hs Hne with E|E <;> omega

theorem rounded_direct_sound (M E g AF:Nat) (A B:List Int) (K:DirectCircleWitness M E g AF A B)
    (a b m k:Int) (ha:a∈A) (hb:b∈B) (hm:m.natAbs≤M)
    (HA:0≤a ∧ a<(DD:Int)) (HB:0≤b ∧ b<(DD:Int)) (Hne:m≠0 ∨ a≠b)
    (x y:Real) (HX:|(DD:Real)*x-(a:Real)|≤1) (HY:|(DD:Real)*y-(b:Real)|≤1):
    dyad E≤|(m:Real)*alpha+(k:Real)+x-y| := by
  have Hα:=alpha_round_real AF K.alphaRound
  have Hcirc:=K.circle a b m ha hb hm HA HB Hne
  have Hform:=rounded_inhomogeneous_gap DD (AF:Int) a b m (-k) alpha x y DD_pos Hα HX HY
  have hmR:|(m:Real)|≤(M:Real):=by rw [←Int.cast_abs,←Int.cast_natAbs];exact_mod_cast hm
  have HcircR : (g:Real) ≤ ((min ((m*(AF:Int)+a-b)%(DD:Int)) ((DD:Int)-(m*(AF:Int)+a-b)%(DD:Int)) : Int) : Real) := by exact_mod_cast Hcirc
  have HtargetNat:DD≤2^E*(g-(M+2)):=K.gapBound.1
  have Hbase:M+2≤g:=K.gapBound.2
  have Htarget:(DD:Real)≤(2:Real)^E*((g:Real)-((M:Real)+2)):=by
    have T:(DD:Real)≤(2:Real)^E*((g-(M+2):Nat):Real):=by exact_mod_cast HtargetNat
    simpa only [Nat.cast_sub Hbase,Nat.cast_add,Nat.cast_ofNat] using T
  have hDD:(0:Real)<DD:=by exact_mod_cast DD_pos
  have Hdy:dyad E≤((g:Real)-(M:Real)-2)/(DD:Real):=by
    unfold dyad
    apply (div_le_div_iff₀ (by positivity) hDD).2
    nlinarith only [Htarget]
  have W:=div_le_div_of_nonneg_right (show (g:Real)-(M:Real)-2≤((min ((m*(AF:Int)+a-b)%(DD:Int)) ((DD:Int)-(m*(AF:Int)+a-b)%(DD:Int)) : Int):Real)-|(m:Real)|-2 by linarith) hDD.le
  push_cast at Hform W
  have T:=Hdy.trans (W.trans Hform)
  convert T using 2 <;> ring

#print axioms RiisDirectRealLattice.rounded_direct_sound

theorem catalog_rep_exists (T:Nat) (R:List RepRow) (K:RepCatalog T R) (C:Comp) (HC:C∈periodTypes T):
    ∃ r∈R,(r.z,r.o)=C := by
  obtain ⟨r,hr,hz,ho⟩:=rep_coverage T R K.coverage K.valid C.1 C.2 (by simpa using HC)
  exact ⟨r,hr,Prod.ext hz ho⟩

/-- Actual normalized homogeneous and direct inhomogeneous lattice forms.
    Direct certificates include every signed shift, not merely sample shifts. -/
theorem normalized_of_direct (B E1 E2 E3 P0 Q0 AF g1 g2:Nat) (R S:List RepRow)
    (h12:E1≤E2) (h13:E1≤E3)
    (H0:cfHomCheck (M B) E1 P0 Q0=true)
    (C1:RepCatalog (E1+12) R) (C2:RepCatalog (E2+12) S)
    (K1:DirectCircleWitness (M B) E2 g1 AF (reps R) [0])
    (K2:DirectCircleWitness (M B) E3 g2 AF (reps R) (reps S)) :
    NormalizedLattice B E1 E2 E3 := by
  constructor
  · exact cf_hom_sound B E1 P0 Q0 H0
  · intro m k C hm HC Hne
    obtain ⟨r,hr,EQ⟩:=catalog_rep_exists (E1+12) R C1 C HC
    have Hr:=rep_round_real _ r (C1.valid r hr)
    rw [EQ] at Hr
    have Ha:(r.rep:Int)∈reps R:=by unfold reps;exact List.mem_cons.mpr (Or.inr (List.mem_map.mpr ⟨r,hr,rfl⟩))
    have Hrp:=rep_range _ R C1 r hr
    have hmN:m.natAbs≤M B:=by
      have E:|(m:Real)|≤(M B:Real):=by exact_mod_cast hm
      rw [←Int.cast_abs,←Int.cast_natAbs] at E
      exact_mod_cast E
    have G:=rounded_direct_sound (M B) E2 g1 AF (reps R) [0] K1 (r.rep:Int) 0 m k Ha (by simp) hmN
      ⟨by omega,by exact_mod_cast Hrp.2⟩ ⟨by omega,by exact_mod_cast DD_pos⟩
      (Or.inr (by exact_mod_cast Hrp.1.ne')) (gamma C) 0 Hr (by simp)
    simpa using G
  · intro m k C V hm HC HV Hne
    by_cases H:C=V
    · subst V
      simp only [add_sub_cancel_right] at Hne ⊢
      exact (dyad_antitone h13).trans (cf_hom_sound B E1 P0 Q0 H0 m k hm Hne)
    obtain ⟨r,hr,EQr⟩:=catalog_rep_exists (E1+12) R C1 C HC
    obtain ⟨s,hs,EQs⟩:=catalog_rep_exists (E2+12) S C2 V HV
    have HC':C∈periodTypes (E2+12):=periodTypes_mono (by omega) C HC
    obtain ⟨t,ht,EQt⟩:=catalog_rep_exists (E2+12) S C2 C HC'
    have E:r.rep=t.rep:=rep_deterministic _ _ R S C1 C2 r t hr ht
      (congrArg Prod.fst (EQr.trans EQt.symm)) (congrArg Prod.snd (EQr.trans EQt.symm))
    have Hrs:r.rep≠s.rep:=by
      intro H'
      have Eq:=rep_injective _ S C2 t s ht hs (E.symm.trans H')
      have Es : (t.z,t.o)=V:=by rw [Eq];exact EQs
      exact H (EQt.symm.trans Es)
    have Hr:=rep_round_real _ r (C1.valid r hr)
    have Hs:=rep_round_real _ s (C2.valid s hs)
    rw [EQr] at Hr
    rw [EQs] at Hs
    have Ha:(r.rep:Int)∈reps R:=by unfold reps;exact List.mem_cons.mpr (Or.inr (List.mem_map.mpr ⟨r,hr,rfl⟩))
    have Hb:(s.rep:Int)∈reps S:=by unfold reps;exact List.mem_cons.mpr (Or.inr (List.mem_map.mpr ⟨s,hs,rfl⟩))
    have Hrp:=rep_range _ R C1 r hr
    have Hsp:=rep_range _ S C2 s hs
    have hmN:m.natAbs≤M B:=by
      have E:|(m:Real)|≤(M B:Real):=by exact_mod_cast hm
      rw [←Int.cast_abs,←Int.cast_natAbs] at E
      exact_mod_cast E
    exact rounded_direct_sound (M B) E3 g2 AF (reps R) (reps S) K2 (r.rep:Int) (s.rep:Int) m k Ha Hb hmN
      ⟨by omega,by exact_mod_cast Hrp.2⟩ ⟨by omega,by exact_mod_cast Hsp.2⟩
      (Or.inr (by exact_mod_cast Hrs)) (gamma C) (gamma V) Hr Hs
end RiisDirectRealLattice
#print axioms RiisDirectRealLattice.normalized_of_direct
