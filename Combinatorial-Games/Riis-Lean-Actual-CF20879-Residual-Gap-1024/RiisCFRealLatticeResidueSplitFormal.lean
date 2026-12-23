import RiisCFRealLatticeArithmeticSplitFormal
open Classical
noncomputable section
namespace RiisCFRealLattice
open RiisDyadicNumeric RiisDyadicSeries RiisDyadicLogBounds RiisNormalizedFiniteLattice
open RiisBitLeadingGaps RiisP16FiniteGates RiisLowCountMeans RiisLeadingApproximationRigidity RiisLogLatticeSeparation
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
set_option exponentiation.threshold 100000

theorem residue_row_bounds (T Q:Nat) (r:ResRow) (H:resValid T Q r=true):
    ∃ j:Int,RiisDyadicSeries.val RiisDyadicNumeric.D r.lo≤(Q:Real)*gamma (r.z,r.o)-(j:Real) ∧
      (Q:Real)*gamma (r.z,r.o)-(j:Real)≤RiisDyadicSeries.val RiisDyadicNumeric.D r.hi := by
  let I:=periodInterval r.z r.o
  let a:=Q*I.1
  let b:=Q*I.2
  have H' : 0<r.z ∧ 0<r.o ∧ r.z≤11*T ∧ r.o≤T/4 ∧ a/RiisDyadicNumeric.D=b/RiisDyadicNumeric.D ∧ r.lo=a%RiisDyadicNumeric.D ∧ r.hi=b%RiisDyadicNumeric.D:=of_decide_eq_true H
  obtain ⟨hz,ho,_,_,Hquot,Hlo,Hhi⟩:=H'
  let j:=a/RiisDyadicNumeric.D
  have A:a=j*RiisDyadicNumeric.D+r.lo:=by rw [Hlo];simpa only [Nat.mul_comm] using (Nat.div_add_mod a RiisDyadicNumeric.D).symm
  have B:b=j*RiisDyadicNumeric.D+r.hi:=by rw [Hhi];unfold j;rw [Hquot];simpa only [Nat.mul_comm] using (Nat.div_add_mod b RiisDyadicNumeric.D).symm
  have Hreal:=periodInterval_sound r.z r.o ho
  rw [←gamma_real_eq r.z r.o hz ho] at Hreal
  have H1:=mul_le_mul_of_nonneg_left Hreal.lower (show 0≤(Q:Real) by positivity)
  have H2:=mul_le_mul_of_nonneg_left Hreal.upper (show 0≤(Q:Real) by positivity)
  have A':(Q:Real)*(I.1:Real)=(j:Real)*(RiisDyadicNumeric.D:Real)+(r.lo:Real):=by exact_mod_cast A
  have B':(Q:Real)*(I.2:Real)=(j:Real)*(RiisDyadicNumeric.D:Real)+(r.hi:Real):=by exact_mod_cast B
  have hd:(0:Real)<RiisDyadicNumeric.D:=by exact_mod_cast D_pos
  refine ⟨(j:Int),?_,?_⟩
  · change (Q:Real)*RiisDyadicSeries.val RiisDyadicNumeric.D I.1≤(Q:Real)*gamma (r.z,r.o) at H1
    unfold RiisDyadicSeries.val at H1 ⊢
    rw [←mul_div_assoc] at H1
    have H1':(Q:Real)*(I.1:Real)≤((Q:Real)*gamma (r.z,r.o))*(RiisDyadicNumeric.D:Real):=
      (div_le_iff₀ hd).mp H1
    push_cast
    apply (div_le_iff₀ hd).mpr
    rw [sub_mul]
    linarith only [A',H1']
  · change (Q:Real)*gamma (r.z,r.o)≤(Q:Real)*RiisDyadicSeries.val RiisDyadicNumeric.D I.2 at H2
    unfold RiisDyadicSeries.val at H2 ⊢
    rw [←mul_div_assoc] at H2
    have H2':((Q:Real)*gamma (r.z,r.o))*(RiisDyadicNumeric.D:Real)≤(Q:Real)*(I.2:Real):=
      (le_div_iff₀ hd).mp H2
    push_cast
    apply (le_div_iff₀ hd).mpr
    rw [sub_mul]
    linarith only [B',H2']

/-- A fractional displacement safely inside [delta,1-delta] stays at least
    delta from every integer. -/
theorem circle_interval (u delta:Real) (H:delta≤u ∧ u≤1-delta) (k:Int):delta≤|u-(k:Real)| := by
  by_cases E:k≤0
  · have Er:(k:Real)≤0:=by exact_mod_cast E
    -- If delta is negative the claim is immediate.
    by_cases Hn:delta≤0
    · exact Hn.trans (abs_nonneg _)
    · rw [abs_of_nonneg (by linarith)]
      linarith
  · have Er:1≤(k:Real):=by exact_mod_cast (show (1:Int)≤k by omega)
    by_cases Hn:delta≤0
    · exact Hn.trans (abs_nonneg _)
    · rw [abs_of_nonpos (by linarith)]
      linarith

theorem cf_residue_lift (P Q M E g:Nat) (hQ:0<Q)
    (Happrox:|alpha-(P:Real)/Q|≤1/(Q:Real)^2)
    (Hspacing:2*M*RiisDyadicNumeric.D<g*Q) (Htarget:2*RiisDyadicNumeric.D*Q≤2^E*g)
    (m k:Int) (hm:|m|≤(M:Int)) (x:Real)
    (Hcircle:∀ j:Int,RiisDyadicSeries.val RiisDyadicNumeric.D g≤|(Q:Real)*x-(j:Real)|):
    dyad E≤|(m:Real)*alpha+(k:Real)+x|:=by
  have hQR:(0:Real)<Q:=by exact_mod_cast hQ
  have hDR:(0:Real)<RiisDyadicNumeric.D:=by exact_mod_cast D_pos
  have hmR:|(m:Real)|≤(M:Real):=by exact_mod_cast hm
  have HS:2*(M:Real)/(Q:Real)≤RiisDyadicSeries.val RiisDyadicNumeric.D g:=by
    unfold RiisDyadicSeries.val
    apply (div_le_div_iff₀ hQR hDR).2
    exact_mod_cast Hspacing.le
  have HT:dyad E≤RiisDyadicSeries.val RiisDyadicNumeric.D g/(2*(Q:Real)):=by
    unfold RiisDyadicSeries.val dyad
    rw [div_div]
    apply (div_le_div_iff₀ (by positivity) (by positivity)).2
    have E':(2:Real)*RiisDyadicNumeric.D*Q≤(2:Real)^E*g:=by exact_mod_cast Htarget
    nlinarith only [E']
  let j:Int:=-(m*(P:Int)+k*(Q:Int))
  let u:Real:=(Q:Real)*((m:Real)*alpha+(k:Real)+x)
  let v:Real:=(Q:Real)*x-(j:Real)
  have Hres:RiisDyadicSeries.val RiisDyadicNumeric.D g≤|v|:=Hcircle j
  have Eq:u-v=(Q:Real)*(m:Real)*(alpha-(P:Real)/Q):=by unfold u v j;push_cast;field_simp;ring
  have Herr:|u-v|≤(M:Real)/Q:=by
    rw [Eq,abs_mul,abs_mul,abs_of_pos hQR]
    have K:=mul_le_mul hmR Happrox (abs_nonneg _) (show 0≤(M:Real) by positivity)
    have L:=mul_le_mul_of_nonneg_left K hQR.le
    convert L using 1 <;> field_simp <;> ring
  have Htri:|v|≤|u|+|u-v|:=by
    calc
      |v|=|u+(v-u)|:=by congr 1;ring
      _≤|u|+|v-u|:=abs_add_le _ _
      _=|u|+|u-v|:=by rw [abs_sub_comm]
  have Hhalf:RiisDyadicSeries.val RiisDyadicNumeric.D g/2≤|u|:=by
    have E2:2*(M:Real)/Q=2*((M:Real)/Q):=by ring
    rw [E2] at HS
    have E':(M:Real)/Q≤RiisDyadicSeries.val RiisDyadicNumeric.D g/2:=by linarith only [HS]
    linarith
  unfold u at Hhalf
  rw [abs_mul,abs_of_pos hQR] at Hhalf
  apply HT.trans
  apply (div_le_iff₀ (by positivity:(0:Real)<2*Q)).2
  linarith

#print axioms RiisCFRealLattice.cfApprox_sound
#print axioms RiisCFRealLattice.cf_hom_sound
#print axioms RiisCFRealLattice.residue_row_bounds
#print axioms RiisCFRealLattice.cf_residue_lift

theorem residue_inside (g:Nat) (r:ResRow) (H:resRange g r=true) (u:Real)
    (HL:RiisDyadicSeries.val RiisDyadicNumeric.D r.lo≤u) (HU:u≤RiisDyadicSeries.val RiisDyadicNumeric.D r.hi):RiisDyadicSeries.val RiisDyadicNumeric.D g≤u ∧ u≤1-RiisDyadicSeries.val RiisDyadicNumeric.D g:=by
  unfold resRange at H
  obtain ⟨A,_,B⟩:=of_decide_eq_true H
  have hd:(0:Real)<RiisDyadicNumeric.D:=by exact_mod_cast D_pos
  have Ar:(g:Real)≤r.lo:=by exact_mod_cast A
  have Br:(r.hi:Real)+g≤RiisDyadicNumeric.D:=by exact_mod_cast B
  constructor
  · exact (div_le_div_of_nonneg_right Ar hd.le).trans HL
  · apply HU.trans
    unfold RiisDyadicSeries.val
    have T:=div_le_div_of_nonneg_right Br hd.le
    rw [add_div,div_self hd.ne'] at T
    linarith

theorem residue_adjacent_pairwise (g:Nat) (R:List ResRow) (Hr:∀ r∈R,r.lo≤r.hi)
    (H:adjacentResGap g R=true):R.Pairwise (fun a b=>a.hi+g≤b.lo):=by
  induction R with
  | nil=>simp
  | cons a R ih=>
    cases R with
    | nil=>simp
    | cons b R=>
      simp only [adjacentResGap,Bool.and_eq_true] at H
      have Htail:=ih (fun r hr=>Hr r (by simp [hr])) H.2
      apply List.pairwise_cons.mpr
      refine ⟨?_,Htail⟩
      intro c hc
      rcases List.mem_cons.mp hc with rfl|hc
      · exact of_decide_eq_true H.1
      · have A:=of_decide_eq_true H.1
        have B:=Hr b (by simp)
        have C: b.hi+g≤c.lo:=(List.pairwise_cons.mp Htail).1 c hc
        omega

theorem pairwise_or_of_mem {α:Type} (R:List α) (rel:α→α→Prop) (H:R.Pairwise rel)
    (a b:α) (ha:a∈R) (hb:b∈R) (hne:a≠b):rel a b ∨ rel b a:=by
  induction R with
  | nil=>simp at ha
  | cons c R ih=>
    obtain ⟨Hhead,Htail⟩:=List.pairwise_cons.mp H
    rcases List.mem_cons.mp ha with Hac|hA
    · rcases List.mem_cons.mp hb with Hbc|hB
      · exact False.elim (hne (Hac.trans Hbc.symm))
      · left
        rw [Hac]
        exact Hhead b hB
    · rcases List.mem_cons.mp hb with Hbc|hB
      · right
        rw [Hbc]
        exact Hhead a hA
      · exact ih Htail hA hB

end RiisCFRealLattice
