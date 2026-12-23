import Mathlib
import RiisUniformFiniteGateFormal
import RiisFiniteCensusFormal
import RiisFiniteVerifierFormal
open Finset Classical
noncomputable section
namespace RiisUniformFiniteCheck
open RiisUnequal RiisProfile RiisP16Normalization RiisRenewalMean RiisActualRank
open RiisFiniteRelativeGate RiisFiniteProfile RiisFiniteIntegerRank RiisLowCountMeans RiisSparseUnscaled
open RiisUniformFiniteGate RiisFiniteCensus RiisFiniteVerifier
set_option maxHeartbeats 2000000

theorem checked_exponents (M o : Nat) (Ho : o=2∨o=3) (A : Shape)
    (H : candidateCheck M o A=true) : A.t≤M-o ∧ (∀ e,A.s=some e→e≤M-o) ∧ (∀ e,A.r=some e→e≤M-o) := by
  have E : candidateData M o A := by
    unfold candidateCheck at H
    dsimp only [candidateData]
    rcases A with ⟨t,s,r⟩
    dsimp only at H ⊢
    rw [Bool.and_eq_true] at H
    have ht := of_decide_eq_true H.1
    refine ⟨ht,?_,?_,?_⟩
    · intro v hv
      subst s
      cases r <;> simp at H
      · exact H.2.1
      · exact H.2.2.1
    · intro ho
      subst o
      cases s <;> cases r <;> simp at H ⊢ <;> tauto
    · intro ho
      subst o
      cases s <;> cases r <;> simp at H ⊢ <;> tauto
  dsimp only [candidateData] at E
  refine ⟨by omega,?_,?_⟩
  · intro s hs
    rcases Ho with h|h
    · have K:=(E.2.2.1 h).2 s hs
      omega
    · have K:=(E.2.2.2 h).1 s hs
      omega
  · intro r hr
    rcases Ho with h|h
    · have K:=(E.2.2.1 h).1
      rw [K] at hr
      contradiction
    · obtain ⟨s,hs,J,K⟩:=(E.2.2.2 h).2 r hr
      have P:=(E.2.2.2 h).1 s hs
      omega

theorem Pnum_cast_gen (M o : Nat) (A : Shape)
    (H : A.t≤M-o ∧ (∀ e,A.s=some e→e≤M-o) ∧ (∀ e,A.r=some e→e≤M-o)) :
    (Pnum M o A:Real)=(D M o:Real)*sp A := by
  unfold Pnum sp
  push_cast
  rw [bp_cast _ _ H.1,optP_cast _ _ _ _ H.2.1,optP_cast _ _ _ _ H.2.2]
  have HD : (D M o:Real)=(15:Real)^(M-o) := by unfold D;push_cast;rfl
  rw [HD]
  ring

theorem Jnum_cast_gen (M o : Nat) (A : Shape)
    (H : A.t≤M-o ∧ (∀ e,A.s=some e→e≤M-o) ∧ (∀ e,A.r=some e→e≤M-o)) :
    (Jnum M o A:Real)=(D M o:Real)*sj A := by
  unfold Jnum sj
  push_cast
  rw [bp_cast _ _ H.1,optJ_cast _ _ _ _ H.2.1,optJ_cast _ _ _ _ H.2.2]
  have HD : (D M o:Real)=(15:Real)^(M-o) := by unfold D;push_cast;rfl
  rw [HD]
  ring

def gate (N M o : Nat) (A B : Shape) : Bool :=
  let PA:=Pnum M o A
  let PB:=Pnum M o B
  let JA:=Jnum M o A
  let JB:=Jnum M o B
  let d:=D N o
  let l:=L N
  decide (0≤PA ∧ PA<PB ∧ 52*(N:Int)^2*d^2*PB < (l-(N:Int)*d)*l*(PB-PA)-d*l*max 0 (JA-JB))

def U (N o : Nat) : Real := (D N o:Real)/(L N:Real)
def v (N o : Nat) : Real := (N:Real)*U N o

theorem gate_sound (N M o : Nat) (A B : Shape) (Ho : o=2∨o=3)
    (HA : candidateCheck M o A=true) (HB : candidateCheck M o B=true) (H : gate N M o A B=true) :
    good (v N o) (U N o) A B := by
  have HP:=Pnum_cast_gen M o A (checked_exponents M o Ho A HA)
  have HQ:=Pnum_cast_gen M o B (checked_exponents M o Ho B HB)
  have HJ:=Jnum_cast_gen M o A (checked_exponents M o Ho A HA)
  have HK:=Jnum_cast_gen M o B (checked_exponents M o Ho B HB)
  have hD : 0<(D M o:Real) := by unfold D;positivity
  have hL : 0<(L N:Real) := by unfold L;positivity
  have hDN : 0<(D N o:Real) := by unfold D;positivity
  unfold gate at H
  dsimp only at H
  have E:=of_decide_eq_true H
  have H1 : (0:Real)≤Pnum M o A := by exact_mod_cast E.1
  have H2 : (Pnum M o A:Real)<Pnum M o B := by exact_mod_cast E.2.1
  rw [HP,HQ] at H2
  rw [HP] at H1
  have H3 : 52*(N:Real)^2*(D N o:Real)^2*(Pnum M o B:Real) <
      ((L N:Real)-(N:Real)*(D N o:Real))*(L N:Real)*((Pnum M o B:Real)-(Pnum M o A:Real))-
      (D N o:Real)*(L N:Real)*max 0 ((Jnum M o A:Real)-(Jnum M o B:Real)) := by exact_mod_cast E.2.2
  rw [HP,HQ,HJ,HK] at H3
  have HM : max 0 ((D M o:Real)*sj A-(D M o:Real)*sj B)=(D M o:Real)*max 0 (sj A-sj B) := by
    rw [←mul_sub,mul_max_of_nonneg _ _ hD.le,mul_zero]
  rw [HM] at H3
  refine ⟨nonneg_of_mul_nonneg_right H1 hD,lt_of_mul_lt_mul_left H2 hD.le,?_⟩
  unfold v U
  have E' : 52*(N:Real)^2*(D N o:Real)^2*sp B <
      ((L N:Real)-(N:Real)*(D N o:Real))*(L N:Real)*(sp B-sp A)-
      (D N o:Real)*(L N:Real)*max 0 (sj A-sj B) := by
    apply lt_of_mul_lt_mul_left _ hD.le
    convert H3 using 1 <;> ring
  rw [gt_iff_lt]
  apply lt_of_mul_lt_mul_right _ (show 0≤(L N:Real)^2 by positivity)
  have HE1 : 52*((N:Real)*((D N o:Real)/(L N:Real)))^2*sp B*(L N:Real)^2=52*(N:Real)^2*(D N o:Real)^2*sp B := by
    field_simp [hL.ne']
    <;> ring <;> exact Or.inl trivial
  have HE2 : ((1-(N:Real)*((D N o:Real)/(L N:Real)))*(sp B-sp A)-(D N o:Real)/(L N:Real)*max 0 (sj A-sj B))*(L N:Real)^2 =
    ((L N:Real)-(N:Real)*(D N o:Real))*(L N:Real)*(sp B-sp A)-(D N o:Real)*(L N:Real)*max 0 (sj A-sj B) := by
    field_simp [hL.ne']
    <;> ring
  rw [HE1,HE2]
  exact E'

def simpleCandidates (M o : Nat) : List Shape :=
  (candidates M o).filter (fun A=>A.r.isNone)

def simpleCheck (M o : Nat) (A : Shape) : Bool :=
  candidateCheck M o A && A.r.isNone

theorem simple_mem (M o : Nat) (A : Shape) (Ho : o=2∨o=3) (H : simpleCheck M o A=true) :
    A∈simpleCandidates M o := by
  simp only [simpleCheck,Bool.and_eq_true] at H
  exact List.mem_filter.mpr ⟨check_mem M o A Ho H.1,H.2⟩

theorem simple_monotone (n M o : Nat) (A : Shape) (Ho : o=2∨o=3)
    (hn : n≤M) (H : candidateData n o A) (hr : A.r=none) :
    A∈simpleCandidates M o := by
  apply List.mem_filter.mpr
  refine ⟨candidateData_mem M o A Ho ?_,by simp [hr]⟩
  dsimp only [candidateData] at H ⊢
  refine ⟨by omega,H.2.1,?_,?_⟩
  · intro ho
    refine ⟨hr,?_⟩
    intro s hs
    have E:=(H.2.2.1 ho).2 s hs
    omega
  · intro ho
    refine ⟨?_,?_⟩
    · intro s hs
      have E:=(H.2.2.2 ho).1 s hs
      omega
    · intro r hr'
      rw [hr] at hr'
      contradiction

def adjacent (N M o : Nat) : List Shape→Bool
  | []=>true
  | [_]=>true
  | A::B::rest=>gate N M o A B && adjacent N M o (B::rest)

def verify (N M o : Nat) (rows : List Shape) : Bool :=
  decide (rows.length=(simpleCandidates M o).length) &&
  rows.all (simpleCheck M o) && adjacent N M o rows

theorem adjacent_sound (N M o : Nat) (rows : List Shape) (Ho : o=2∨o=3)
    (HC : ∀ A∈rows,simpleCheck M o A=true) (H : adjacent N M o rows=true) :
    rows.Pairwise (good (v N o) (U N o)) := by
  induction rows with
  | nil => exact .nil
  | cons A tail ih =>
    cases tail with
    | nil => simp
    | cons B rest =>
      simp only [adjacent,Bool.and_eq_true] at H
      have HAA:= HC A (by simp)
      have HBB:= HC B (by simp)
      simp only [simpleCheck,Bool.and_eq_true] at HAA HBB
      have HA:=HAA.1
      have HB:=HBB.1
      have AB:=gate_sound N M o A B Ho HA HB H.1
      have R:=ih (fun P hP=>HC P (by simp [hP])) H.2
      have hU : 0≤U N o := by unfold U D L;positivity
      apply List.pairwise_cons.mpr
      refine ⟨?_,R⟩
      intro C Hc
      rcases List.mem_cons.mp Hc with rfl|Hc
      · exact AB
      · exact good_trans _ _ hU _ _ _ AB ((List.pairwise_cons.mp R).1 C Hc)

theorem uniform_cover (N M o : Nat) (rows : List Shape) (Ho : o=2∨o=3)
    (H : verify N M o rows=true) : ∀ A∈simpleCandidates M o,A∈rows := by
  simp only [verify,Bool.and_eq_true,decide_eq_true_eq] at H
  have HC := List.all_eq_true.mp H.1.2
  have HS := adjacent_sound N M o rows Ho HC H.2
  have Hnd : rows.Nodup := HS.imp (fun {a b} h=>by intro E;subst b;exact lt_irrefl _ h.2.1)
  have Hsub : rows.toFinset⊆(simpleCandidates M o).toFinset := by
    intro P hP
    exact List.mem_toFinset.mpr (simple_mem M o P Ho (HC P (List.mem_toFinset.mp hP)))
  have Hcard : (simpleCandidates M o).toFinset.card ≤ rows.toFinset.card := by
    rw [List.toFinset_card_of_nodup Hnd,H.1.1]
    exact (simpleCandidates M o).toFinset_card_le
  have HE:=Finset.eq_of_subset_of_card_le Hsub Hcard
  intro P hP
  have HM : P∈(simpleCandidates M o).toFinset := List.mem_toFinset.mpr hP
  rw [←HE] at HM
  exact List.mem_toFinset.mp HM

end RiisUniformFiniteCheck
#print axioms RiisUniformFiniteCheck.gate_sound
#print axioms RiisUniformFiniteCheck.uniform_cover

