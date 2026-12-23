import Mathlib
import RiisP16ActualRankFormal
import RiisP16RankAssemblyFormal
import RiisP16ActualMeanFormal
import RiisP16CatalogFormal
import RiisP16ListedParentRealGate
/-! Connect exact integer catalog profiles to actual Bernoulli statistics.
    Representation is length-by-length profile equality, with one entry at
    each genuine positive border and no spurious entries. -/
noncomputable section
open Finset
open scoped BigOperators
namespace RiisCatalogActual
open RiisUnequal RiisProfile RiisBorderGeometry RiisRationalSeparation RiisP16Normalization
open RiisP16ActualMean RiisActualRank
open RiisRenewalMean RiisKernelIdentity
open RiisP16FiniteGates
set_option maxHeartbeats 2000000
set_option maxRecDepth 10000

def represents (w : Bits) (n : Nat) (P : List Comp) : Prop :=
  ∀ j, P.filter (fun c=>len c == j) =
    match datum w n j with | none=>[] | some z=>[(z,j-z)]

theorem weights_cap (P : List Comp) (K : Nat) (cap : ∀ x∈P,len x < K) :
    RiisP16FiniteGates.mean P=∑ j∈range K,massAt P j := by
  induction P with
  | nil => simp [RiisP16FiniteGates.mean,massAt]
  | cons x P ih =>
    have hx:=cap x (by simp)
    have hp : ∀ y∈P,len y < K := fun y hy=>cap y (by simp [hy])
    have E (j : Nat) : massAt (x::P) j=massAt P j+(if len x=j then RiisP16FiniteGates.h x else 0) := by
      unfold massAt
      by_cases H : len x=j <;> simp [List.filter_cons,H,RiisP16FiniteGates.mean,add_comm]
    simp_rw [E,sum_add_distrib,← ih hp]
    have H : (∑ j∈range K,if len x=j then RiisP16FiniteGates.h x else 0)=RiisP16FiniteGates.h x := by
      rw [sum_eq_single (len x)]
      · simp
      · intro b hb hh;simp [Ne.symm hh]
      · intro h;exact False.elim (h (mem_range.mpr hx))
    rw [H]
    simp [RiisP16FiniteGates.mean,add_comm]

theorem moment_cap (P : List Comp) (K : Nat) (cap : ∀ x∈P,len x < K) :
    RiisP16FiniteGates.moment P=∑ j∈range K,(j:Int)*massAt P j := by
  induction P with
  | nil => simp [RiisP16FiniteGates.moment,RiisP16FiniteGates.mean,massAt]
  | cons x P ih =>
    have hx:=cap x (by simp)
    have hp : ∀ y∈P,len y < K := fun y hy=>cap y (by simp [hy])
    have E (j : Nat) : massAt (x::P) j=massAt P j+(if len x=j then RiisP16FiniteGates.h x else 0) := by
      unfold massAt
      by_cases H : len x=j <;> simp [List.filter_cons,H,RiisP16FiniteGates.mean,add_comm]
    simp_rw [E,mul_add,sum_add_distrib,← ih hp]
    have H : (∑ j∈range K,(j:Int)*(if len x=j then RiisP16FiniteGates.h x else 0))=(len x:Int)*RiisP16FiniteGates.h x := by
      rw [sum_eq_single (len x)]
      · simp
      · intro b hb hh;simp [Ne.symm hh]
      · intro h;exact False.elim (h (mem_range.mpr hx))
    rw [H]
    simp [RiisP16FiniteGates.moment,add_comm]

theorem rep_len (w : Bits) (n : Nat) (P : List Comp) (H : represents w n P) :
    ∀ x∈P, len x ≤ n := by
  intro x hx
  have Hx : x∈P.filter (fun c=>len c==len x) := List.mem_filter.mpr ⟨hx,by simp⟩
  rw [H] at Hx
  cases E : datum w n (len x) with
  | none => simp [E] at Hx
  | some z => exact (datum_some_bound w n (len x) z E).2.2.1

theorem rep_mass (w : Bits) (n : Nat) (P : List Comp) (H : represents w n P)
    (Cap : ∀ x∈P,x.1 ≤ 102) (j : Nat) :
    (massAt P j:Real)=(D:Real)*RiisP16ActualMean.val w n j := by
  unfold massAt
  rw [H j]
  cases E : datum w n j with
  | none => simp [E,RiisP16ActualMean.val,RiisP16FiniteGates.mean]
  | some z =>
    have hZ := (datum_some_bound w n j z E).1
    have hx' : (z,j-z)∈P.filter (fun c=>len c==j) := by rw [H,E];simp
    have hz : z ≤ 102 := Cap _ (List.mem_filter.mp hx').1
    simp only [E,RiisP16ActualMean.val,RiisP16FiniteGates.mean,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,add_zero]
    unfold RiisP16FiniteGates.h D
    push_cast
    rw [Nat.add_sub_of_le hZ]
    have HH : (15:Real)^102=15^(102-z)*15^z := by rw [←pow_add,Nat.sub_add_cancel hz]
    norm_num at HH
    rw [HH]
    field_simp
    ring

theorem val_h (w : Bits) (n d : Nat) (hd : d < n) :
    RiisP16ActualMean.val w n (n-d)=RiisKernelIdentity.h (lawOf hp hq w n) d := by
  rw [actual_h_border hp hq w n d hd]
  unfold RiisP16ActualMean.val datum
  by_cases H : overlap w n d
  · have Hb : border w n (n-d) := ⟨Nat.sub_le _ _,by rwa [Nat.sub_sub_self hd.le]⟩
    rw [if_pos H,if_pos (show 0 < n-d ∧ border w n (n-d) from ⟨by omega,Hb⟩)]
    exact (inv_coin_formula w (n-d)).symm
  · rw [if_neg H,if_neg]
    intro K;exact H (by have E:=K.2.2;rwa [Nat.sub_sub_self hd.le] at E)

theorem rep_stats (w : Bits) (n : Nat) (P : List Comp) (H : represents w n P)
    (Cap : ∀ x∈P,x.1 ≤ 102) :
    (RiisP16FiniteGates.mean P:Real)= (D:Real)*RiisRenewalMean.mean (lawOf hp hq w n) ∧
    (RiisP16FiniteGates.moment P:Real)= (D:Real)*RiisActualRank.moment (lawOf hp hq w n) := by
  have Hlen : ∀ x∈P,len x < n+1 := fun x hx=>Nat.lt_succ_of_le (rep_len w n P H x hx)
  constructor
  · rw [weights_cap P (n+1) Hlen]
    push_cast
    simp_rw [rep_mass w n P H Cap,←mul_sum]
    congr 1
    -- direct reindex and remove zero
    rw [RiisRenewalMean.mean,sum_range_succ',val_zero,add_zero]
    rw [←sum_range_reflect]
    apply sum_congr rfl
    intro i hi
    have hi' := mem_range.mp hi
    -- reflect first sum means RiisP16ActualMean.val at n−1−i+1
    rw [show n-1-i+1=n-i by omega,val_h w n i hi']
  · rw [moment_cap P (n+1) Hlen]
    push_cast
    simp_rw [rep_mass w n P H Cap]
    have Hpoint (j : Nat) : (j:Real)*((D:Real)*RiisP16ActualMean.val w n j)=(D:Real)*((j:Real)*RiisP16ActualMean.val w n j) := by ring
    simp_rw [Hpoint,←mul_sum]
    congr 1
    unfold RiisActualRank.moment
    rw [sum_range_succ']
    simp only [Nat.cast_zero,zero_mul,add_zero]
    rw [←sum_range_reflect]
    apply sum_congr rfl
    intro i hi
    have hi' := mem_range.mp hi
    rw [show n-1-i+1=n-i by omega,val_h w n i hi']


theorem sumRange_list (f : Nat→Int) (n : Nat) :
    ((List.range n).map f).sum=∑ i∈range n,f i := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ,List.map_append,List.sum_append,sum_range_succ,ih]
    simp

theorem shared_massAt (P : List Comp) (C : Comp) (j : Nat) :
    massAt (C::P) j=massAt P j+(if len C=j then RiisP16FiniteGates.h C else 0) := by
  unfold massAt
  by_cases H : len C=j <;> simp [List.filter_cons,H,RiisP16FiniteGates.mean,add_comm]

theorem massAt_above (P : List Comp) (K j : Nat)
    (H : ∀ x∈P,len x < K) (hj : K ≤ j) : massAt P j=0 := by
  have E : P.filter (fun c=>len c==j)=[] := by
    apply List.filter_eq_nil_iff.mpr
    intro x hx
    have := H x hx
    simp [show len x≠j by omega]
  simp [massAt,E,RiisP16FiniteGates.mean]

theorem signedL1_actual (a b : Bits) (n : Nat) (P Q : List Comp) (C : Comp)
    (hPA : represents a n (C::P)) (hQB : represents b n (C::Q))
    (hPcap : ∀ x∈C::P,x.1 ≤ 102) (hQcap : ∀ x∈C::Q,x.1 ≤ 102)
    (hP : ∀ x∈P,len x < 105) (hQ : ∀ x∈Q,len x < 105)
    (hPr : ∀ x∈P,len x ≤ n) (hQr : ∀ x∈Q,len x ≤ n) :
    (signedL1 P Q:Real)=(D:Real)*S (lawOf hp hq a n) (lawOf hp hq b n) := by
  unfold signedL1
  rw [sumRange_list]
  rw [Int.cast_sum]
  have E (j : Nat) : ((massAt Q j-massAt P j:Int):Real) =
      (D:Real)*(RiisP16ActualMean.val b n j-RiisP16ActualMean.val a n j) := by
    have HA := rep_mass a n (C::P) hPA hPcap j
    have HB := rep_mass b n (C::Q) hQB hQcap j
    rw [shared_massAt,Int.cast_add] at HA HB
    push_cast
    linarith
  have E' (j : Nat) : ((Int.ofNat (massAt Q j-massAt P j).natAbs:Int):Real) =
      (D:Real)*|RiisP16ActualMean.val b n j-RiisP16ActualMean.val a n j| := by
    have Habs : Int.ofNat (massAt Q j-massAt P j).natAbs=|massAt Q j-massAt P j| := Int.natCast_natAbs _
    rw [Habs,Int.cast_abs,E,abs_mul,abs_of_nonneg (by unfold D;positivity)]
  simp_rw [E',←mul_sum]
  congr 1
  have Htrim : (∑ j∈range 105,|RiisP16ActualMean.val b n j-RiisP16ActualMean.val a n j|) =
      ∑ j∈range (n+1),|RiisP16ActualMean.val b n j-RiisP16ActualMean.val a n j| := by
    rcases le_total 105 (n+1) with H|H
    · apply sum_subset (range_mono H)
      intro j hj hnot
      have Hj : 105 ≤ j := by have H0:¬j < 105:=fun K=>hnot (mem_range.mpr K);omega
      have HA := massAt_above P 105 j hP Hj
      have HB := massAt_above Q 105 j hQ Hj
      have HE := E j
      rw [HA,HB,sub_self,Int.cast_zero] at HE
      have Hzero : RiisP16ActualMean.val b n j-RiisP16ActualMean.val a n j=0 := by
        have Hpos : 0 < (D:Real) := by unfold D;positivity
        exact (mul_eq_zero.mp HE.symm).resolve_left Hpos.ne'
      simp [Hzero]
    · symm
      apply sum_subset (range_mono H)
      intro j hj hnot
      have Hj : n < j := by have H0:¬j < n+1:=fun K=>hnot (mem_range.mpr K);omega
      rw [val_above a n j Hj,val_above b n j Hj,sub_self,abs_zero]
  rw [Htrim,sum_range_succ',val_zero,val_zero,sub_self,abs_zero,add_zero]
  unfold S delta
  rw [←sum_range_reflect]
  apply sum_congr rfl
  intro i hi
  have hi' := mem_range.mp hi
  rw [show n-1-i+1=n-i by omega,val_h a n i hi',val_h b n i hi']


/-- If a genuine pair has one of the explicitly catalogued full profiles
    and listed parent, its finite gate certifies actual strict rank order.
    Exact arithmetic is linked to the actual waiting law, with no assumed
    numerical equality of statistics. -/
theorem listed_actual_gate (r : Row) (C : Comp) (a b : Bits) (n : Nat)
    (hr : r∈catalog) (hC : C∈r.parents) (he : eligible r C=true)
    (hcomp : C=(n-ones a n,ones a n)) (hcount : ones a n=ones b n)
    (ho : 2 ≤ ones a n)
    (hPA : represents a n (C::r.A)) (hQB : represents b n (C::r.B))
    (hPcap : ∀ x∈C::r.A,x.1 ≤ 102) (hQcap : ∀ x∈C::r.B,x.1 ≤ 102)
    (hP : ∀ x∈r.A,len x < 105) (hQ : ∀ x∈r.B,len x < 105) :
    ((1/2 < W p n n a b ↔ rank (lawOf hp hq a n) < rank (lawOf hp hq b n)) ∧
    (W p n n a b < 1/2 ↔ rank (lawOf hp hq b n) < rank (lawOf hp hq a n))) := by
  have Hlen : len C=n := by rw [hcomp];exact Nat.sub_add_cancel (ones_le a n)
  have H1 := rep_stats a n (C::r.A) hPA hPcap
  have H2 := rep_stats b n (C::r.B) hQB hQcap
  have HPr : ∀ x∈r.A,len x ≤ n := fun x hx=>rep_len a n _ hPA x (by simp [hx])
  have HQr : ∀ x∈r.B,len x ≤ n := fun x hx=>rep_len b n _ hQB x (by simp [hx])
  have H3 := signedL1_actual a b n r.A r.B C hPA hQB hPcap hQcap hP hQ HPr HQr
  have HS:=all_stats r hr
  let A := lawOf hp hq a n
  let B := lawOf hp hq b n
  have hD : 0 < (D:Real) := by unfold D;positivity
  have hH : 0 < (RiisP16FiniteGates.h C:Real) := by unfold RiisP16FiniteGates.h;positivity
  have Hcoin : A.prob=(D:Real)/(RiisP16FiniteGates.h C:Real) := by
    have hn : 0 < n := by have := ones_le a n;omega
    have Hfull := rep_mass a n (C::r.A) hPA hPcap n
    have Hdatum : datum a n n=some (n-ones a n) := RiisP16MeanInjectivity.datum_full a n hn
    have Hval : RiisP16ActualMean.val a n n=1/A.prob := by
      rw [show RiisP16ActualMean.val a n n=(16:Real)^n/(15:Real)^(n-ones a n) by simp [RiisP16ActualMean.val,Hdatum]]
      exact (inv_coin_formula a n).symm
    -- full border's mass is exactly the full composition weight.
    have HH : massAt (C::r.A) n=RiisP16FiniteGates.h C := by
      unfold massAt
      have Hcomp' : (n-ones a n,n-(n-ones a n))=C := by rw [hcomp];congr 1;have := ones_le a n;omega
      rw [hPA n,Hdatum]
      change RiisP16FiniteGates.mean [(n-ones a n,n-(n-ones a n))]=_
      rw [Hcomp']
      simp [RiisP16FiniteGates.mean]
    rw [HH,Hval] at Hfull
    have hu : 0 < A.prob := RiisRenewalMean.coin_pos hp hq a n
    apply (eq_div_iff hH.ne').2
    field_simp [hu.ne'] at Hfull
    linarith
  have hμA := RiisP16RankAssembly.actual_mean_positive a n (by have := ones_le a n;omega)
  have hμB := RiisP16RankAssembly.actual_mean_positive b n (by have := ones_le a n;omega)
  have HA : ((r.ma+RiisP16FiniteGates.h C:Int):Real)=(D:Real)*RiisRenewalMean.mean A := by
    rw [HS.1]
    rw [add_comm]
    exact H1.1
  have HB : ((r.mb+RiisP16FiniteGates.h C:Int):Real)=(D:Real)*RiisRenewalMean.mean B := by
    rw [HS.2.1]
    -- rewrite commuted sum explicitly
    rw [add_comm]
    exact H2.1
  have HJA : ((r.ja+(len C:Int)*RiisP16FiniteGates.h C:Int):Real)=(D:Real)*RiisActualRank.moment A := by
    rw [HS.2.2.1]
    rw [add_comm]
    exact H1.2
  have HJB : ((r.jb+(len C:Int)*RiisP16FiniteGates.h C:Int):Real)=(D:Real)*RiisActualRank.moment B := by
    rw [HS.2.2.2.1]
    rw [add_comm]
    exact H2.2
  have HX : (r.S:Real)=(D:Real)*S A B := by rw [HS.2.2.2.2];exact H3
  have G := listed_parent_real_gate r C hr hC he
  dsimp only at G
  rw [←Hcoin,HX,HA,HB,HJA,HJB,Hlen,Int.cast_natCast] at G
  -- cancel common scaling D from the rational moment and mean expressions.
  have Hc (x : Real) : (D:Real)*x/(D:Real)=x := by field_simp
  have Hk (x y : Real) (hy : 0 < y) : (D:Real)*x/((D:Real)*y)=x/y := by field_simp;ring
  simp only [Hc] at G
  rw [Hk (RiisActualRank.moment B) (RiisRenewalMean.mean B) hμB,Hk (RiisActualRank.moment A) (RiisRenewalMean.mean A) hμA] at G
  have Hrank : RiisRenewalMean.mean B+RiisActualRank.moment B/RiisRenewalMean.mean B-RiisRenewalMean.mean A-RiisActualRank.moment A/RiisRenewalMean.mean A=rank B-rank A := by unfold rank K;ring
  rw [Hrank] at G
  exact P16.p16_affine_gate_actual a b n ho hcount G

end RiisCatalogActual
#print axioms RiisCatalogActual.rep_stats

#print axioms RiisCatalogActual.signedL1_actual

#print axioms RiisCatalogActual.listed_actual_gate

