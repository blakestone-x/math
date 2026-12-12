import OddDyadicIsometry

/-! The unique odd completed dyadic zero at each binary Wiesner tie. -/
namespace WiesnerOddMultiplier
open WiesnerCompletion WiesnerOddDyadic WiesnerSmallRows WiesnerTie
     WiesnerAllRowExponentPair WiesnerPairPropagation
set_option maxHeartbeats 1500000
set_option maxRecDepth 3000
local notation "M2" => WiesnerCompletion.modulus

def ExactAt (x : Z2) (e : Nat) : Prop :=
  x.res e=0 ∧ x.res (e+1)≠0

theorem exactAt_vanishes {x : Z2} {e : Nat} (h : ExactAt x e) (k : Nat) :
    x.res k=0 ↔ k≤e := by
  constructor
  · intro h0
    by_cases hh : k≤e
    · exact hh
    · exact False.elim (h.2 (Z2.vanishes_lower (by omega) h0))
  · intro hk
    exact Z2.vanishes_lower hk h.1

private theorem res_ofNat_zero (n k : Nat) :
    (Z2.ofInt n).res k=0 ↔ 2^k∣n := by
  rw [ofNat_res]
  change ((n%2^k:Nat):Int)=((0:Nat):Int) ↔ _
  rw [Int.ofNat_inj,Nat.dvd_iff_mod_eq_zero]

private theorem exactAt_ofNat (n k : Nat) :
    ExactAt (Z2.ofInt n) k ↔ ExactTwoOrder n k := by
  unfold ExactAt ExactTwoOrder
  simp only [res_ofNat_zero,ne_eq]

private theorem residue_sub_zero (x y : Z2) (k : Nat) :
    (x-y).res k=0 ↔ x.res k=y.res k := by
  change (x.res k-y.res k)%M2 k=0 ↔ _
  constructor
  · intro h
    have he := congr_residue (Int.dvd_iff_emod_eq_zero.mpr h)
    rwa [x.canonical,y.canonical] at he
  · intro he
    rw [he,Int.sub_self,Int.zero_emod]

private theorem exactAt_scale_reverse {x : Z2} {e l : Nat}
    (h : ExactAt (Z2.ofInt (M2 l)*x) (l+e)) : ExactAt x e := by
  obtain ⟨h0,h1⟩ := h
  change (Z2.mul (Z2.ofInt (M2 l)) x).res (l+e)=0 at h0
  change (Z2.mul (Z2.ofInt (M2 l)) x).res (l+(e+1))≠0 at h1
  rw [Z2.mul_power_res] at h0 h1
  constructor
  · apply Int.eq_of_mul_eq_mul_left (modulus_ne l)
    rw [h0,Int.mul_zero]
  · intro hz
    exact h1 (by rw [hz,Int.mul_zero])

private theorem nat_diff_congruence (a b : Nat) (h : a≤b)
    (e k : Nat) (he : ExactTwoOrder (b-a) e) :
    a%2^k=b%2^k ↔ k≤e := by
  have hn : Z2.ofInt (b-a:Nat)=Z2.ofInt b-Z2.ofInt a := by
    rw [Int.ofNat_sub h,Z2.cast_sub]
  have he := (exactAt_ofNat (b-a) e).mpr he
  rw [hn] at he
  have hh := exactAt_vanishes he k
  rw [residue_sub_zero,ofNat_res,ofNat_res,Int.ofNat_inj] at hh
  exact (eq_comm (a:=a%2^k) (b:=b%2^k)).trans hh

def exponentAt (q d : Nat) : Nat := 1+2^(tieIndex q)*d

def norm (q : Nat) : Nat := 2^q-1

private theorem exponentAt_odd (q d : Nat) (hq : 3≤q) : exponentAt q d %2=1 := by
  have hh : 2∣2^(tieIndex q)*d := Nat.dvd_mul_right_of_dvd
    (Nat.pow_dvd_pow 2 (tieIndex_pos q hq)) d
  have h := Nat.dvd_iff_mod_eq_zero.mp hh
  unfold exponentAt
  omega

private theorem exponentAt_lt (q a b : Nat) (h : a<b) : exponentAt q a<exponentAt q b :=
  Nat.add_lt_add_left (Nat.mul_lt_mul_of_pos_left h (Nat.two_pow_pos _)) 1

private theorem exponentAt_one (q : Nat) : exponentAt q 1=exponent (tieIndex q) := by
  simp [exponentAt,exponent]

theorem multiplier_integral (q d : Nat) (hq : 3≤q) (hd : OddNat d) :
    (Z2.ofInt (franel q (exponentAt q d))).res (norm q)=0 := by
  apply (res_ofNat_zero _ _).mpr
  have dh : 0<d := by unfold OddNat at hd; omega
  have hR : 1<exponentAt q d := by
    unfold exponentAt
    have h := Nat.mul_pos (Nat.two_pow_pos (tieIndex q)) dh
    omega
  have hGap : exponentAt q d-1=2^(tieIndex q)*d := by unfold exponentAt; omega
  have hOrder : ExactTwoOrder (exponentAt q d-1) (tieIndex q) := by
    rw [hGap]
    exact exact_pow_mul_odd _ _ hd
  have hD := exponent_pair_order q (exponentAt q d) 1 (tieIndex q) (by omega) hR
    (exponentAt_odd q d hq) (by decide) hOrder
  have he : 3*q-3+tieIndex q=norm q := by
    have ht := tieIndex_precision q hq
    unfold unitPrec at ht
    unfold norm
    omega
  rw [he] at hD
  have hm := franel_mono q (exponentAt q d) 1 (by decide) (by omega)
  have hF : franel q (exponentAt q d)=franel q 1+(franel q (exponentAt q d)-franel q 1) := by omega
  have h1 : 2^norm q∣franel q 1 := by
    rw [franel_one]
    exact Nat.dvd_refl _
  rw [hF]
  exact Nat.dvd_add h1 hD.1

/-- The normalized natural tie map. The unused even-input fallback is
outside the domain of the isometric extension. -/
def multiplierMap (q : Nat) (hq : 3≤q) (d : Nat) : Z2 :=
  if hd : d%2=1 then
    Z2.divPow (norm q) (Z2.ofInt (franel q (exponentAt q d))) (multiplier_integral q d hq hd)
  else Z2.ofInt 0

theorem multiplier_mul (q d : Nat) (hq : 3≤q) (hd : OddNat d) :
    Z2.ofInt (M2 (norm q))*multiplierMap q hq d=Z2.ofInt (franel q (exponentAt q d)) := by
  unfold multiplierMap
  change d%2=1 at hd
  rw [dif_pos hd]
  exact Z2.mul_divPow _ _ _

private theorem multiplier_exact_of_pair (q a b e : Nat) (hq : 3≤q) (hab : a<b)
    (ha : OddNat a) (hb : OddNat b) (hGap : ExactTwoOrder (b-a) e) :
    ExactAt (multiplierMap q hq b-multiplierMap q hq a) e := by
  let m := tieIndex q
  have he : ExactTwoOrder (exponentAt q b-exponentAt q a) (m+e) := by
    obtain ⟨l,d,hd,hD⟩ := odd_part (b-a) (by omega)
    have ht := exact_pow_mul_odd l d hd
    rw [← hD] at ht
    have hl := exact_order_unique hGap ht
    subst l
    have hh : exponentAt q b-exponentAt q a=2^(m+e)*d := by
      unfold exponentAt
      rw [Nat.add_sub_add_left,← Nat.mul_sub_left_distrib,show tieIndex q=m by rfl,hD,Nat.pow_add]
      grind only
    rw [hh]
    exact exact_pow_mul_odd _ _ hd
  have hR := exponentAt_lt q a b hab
  have hO := exponent_pair_order q (exponentAt q b) (exponentAt q a) (m+e) (by omega) hR
    (exponentAt_odd q b hq) (exponentAt_odd q a hq) he
  have hE : 3*q-3+(m+e)=norm q+e := by
    have H := tieIndex_precision q hq
    unfold unitPrec at H
    change 3*q+m-3=norm q at H
    omega
  rw [hE] at hO
  have ha' : 0<exponentAt q a := by unfold exponentAt; omega
  have hF := franel_mono q (exponentAt q b) (exponentAt q a) ha' (by omega)
  have hcast : Z2.ofInt (franel q (exponentAt q b)-franel q (exponentAt q a):Nat)=
      Z2.ofInt (franel q (exponentAt q b))-Z2.ofInt (franel q (exponentAt q a)) := by
    rw [Int.ofNat_sub hF,Z2.cast_sub]
  have h := (exactAt_ofNat _ _).mpr hO
  rw [hcast,← multiplier_mul q b hq hb,← multiplier_mul q a hq ha] at h
  have hlin : Z2.ofInt (M2 (norm q))*multiplierMap q hq b-
      Z2.ofInt (M2 (norm q))*multiplierMap q hq a=
      Z2.ofInt (M2 (norm q))*(multiplierMap q hq b-multiplierMap q hq a) := by grind only
  rw [hlin] at h
  exact exactAt_scale_reverse h

theorem multiplier_isometry (q : Nat) (hq : 3≤q) :
    Isometry (multiplierMap q hq) := by
  have he (a b : Nat) (ha : OddNat a) (hb : OddNat b) (hab : a<b) (k : Nat) :
      (multiplierMap q hq a).res k=(multiplierMap q hq b).res k ↔ a%2^k=b%2^k := by
    obtain ⟨e,n,hn,hN⟩ := odd_part (b-a) (by omega)
    have he := exact_pow_mul_odd e n hn
    rw [← hN] at he
    have h := multiplier_exact_of_pair q a b e hq hab ha hb he
    have ht := exactAt_vanishes h k
    rw [residue_sub_zero] at ht
    exact (eq_comm (a:=(multiplierMap q hq a).res k) (b:=(multiplierMap q hq b).res k)).trans
      (ht.trans (nat_diff_congruence a b (by omega) e k he).symm)
  intro a b ha hb k
  by_cases hab : a<b
  · exact he a b ha hb hab k
  by_cases hba : b<a
  · exact eq_comm.trans ((he b a hb ha hba k).trans eq_comm)
  · have h : a=b := by omega
    subst b
    exact ⟨fun _=>rfl,fun _=>rfl⟩

theorem multiplier_one_order_two (q : Nat) (hq : 3≤q) :
    ExactAt (multiplierMap q hq 1) 2 := by
  have H := equality_tie_order q hq
  have hE : 2^q+1=norm q+2 := by
    have h := Nat.two_pow_pos q
    unfold norm
    omega
  rw [hE] at H
  have h := (exactAt_ofNat _ _).mpr H
  rw [← exponentAt_one q,← multiplier_mul q 1 hq (by unfold OddNat; decide)] at h
  exact exactAt_scale_reverse h

def multiplierRoot (q : Nat) (hq : 3≤q) : OddPoint :=
  rootPoint (multiplierMap q hq) (multiplier_isometry q hq)
    ((exactAt_vanishes (multiplier_one_order_two q hq) 1).mpr (by decide))

def multiplierExtension (q : Nat) (hq : 3≤q) (x : OddPoint) : Z2 :=
  extend (multiplierMap q hq) (multiplier_isometry q hq) x

/-- Everything here is an equality of residues of the actual normalized
Franel expressions or of their unique compatible extension. -/
theorem multiplier_distance_to_root (q : Nat) (hq : 3≤q) (x : OddPoint) (k : Nat) :
    (multiplierExtension q hq x).res k=0 ↔ x.val.res k=(multiplierRoot q hq).val.res k :=
  extend_distance_to_root _ _ _ x k

theorem natural_multiplier_distance (q d : Nat) (hq : 3≤q) (hd : OddNat d) (k : Nat) :
    (multiplierMap q hq d).res k=0 ↔ ((d%2^k:Nat):Int)=(multiplierRoot q hq).val.res k :=
  f_root_congruence _ _ _ d hd k

theorem multiplier_unique_zero (q : Nat) (hq : 3≤q) :
    multiplierExtension q hq (multiplierRoot q hq)=Z2.ofInt 0 ∧
      ∀ x : OddPoint, multiplierExtension q hq x=Z2.ofInt 0 → x=multiplierRoot q hq :=
  ⟨extend_root _ _ _,extend_unique_root _ _ _⟩

/-- The exceptional multiplier is 5 mod 8. This follows from the distance
formula and the exact order at d=1, not a new finite residue table. -/
theorem multiplier_root_mod_eight (q : Nat) (hq : 3≤q) :
    (multiplierRoot q hq).val.res 3=5 := by
  have hh := multiplier_one_order_two q hq
  have h2 := (natural_multiplier_distance q 1 hq (by unfold OddNat; decide) 2).mp hh.1
  have h3 : (multiplierRoot q hq).val.res 3≠1 := by
    intro h
    exact hh.2 ((natural_multiplier_distance q 1 hq (by unfold OddNat; decide) 3).mpr h.symm)
  have hc := (multiplierRoot q hq).val.coherent (show 2≤3 by decide)
  have hb := (multiplierRoot q hq).val.bounds 3
  change (1:Int)=(multiplierRoot q hq).val.res 2 at h2
  rw [← h2] at hc
  change (multiplierRoot q hq).val.res 3%4=1 at hc
  change 0≤(multiplierRoot q hq).val.res 3 ∧ (multiplierRoot q hq).val.res 3<8 at hb
  omega

/-- Exact version for natural positive odd multipliers: the output order is
the order of the distance to the exceptional dyadic multiplier. -/
theorem natural_multiplier_exact_order (q d k : Nat) (hq : 3≤q) (hd : OddNat d)
    (h0 : ((d%2^k:Nat):Int)=(multiplierRoot q hq).val.res k)
    (h1 : ((d%2^(k+1):Nat):Int)≠(multiplierRoot q hq).val.res (k+1)) :
    ExactTwoOrder (franel q (exponentAt q d)) (norm q+k) := by
  have hh0 := (natural_multiplier_distance q d hq hd k).mpr h0
  have hh1 : (multiplierMap q hq d).res (k+1)≠0 := fun H=>
    h1 ((natural_multiplier_distance q d hq hd (k+1)).mp H)
  apply (exactAt_ofNat _ _).mp
  rw [← multiplier_mul q d hq hd]
  constructor
  · change (Z2.mul (Z2.ofInt (M2 (norm q))) _).res (norm q+k)=0
    rw [Z2.mul_power_res,hh0,Int.mul_zero]
  · change (Z2.mul (Z2.ofInt (M2 (norm q))) _).res (norm q+(k+1))≠0
    rw [Z2.mul_power_res]
    intro hz
    apply hh1
    apply Int.eq_of_mul_eq_mul_left (modulus_ne (norm q))
    rw [hz,Int.mul_zero]

private theorem franel_positive (q r : Nat) : 0<franel q r := by
  have he : (full q).getD 0 0=1 := by
    unfold full
    rw [← WiesnerBlock.choose_eq_pascal,WiesnerBlock.choose_zero]
  unfold franel
  cases hl : full q with
  | nil => rw [hl,List.getD_nil] at he; omega
  | cons a l =>
    rw [hl,List.getD_cons_zero] at he
    rw [he,List.map_cons,List.sum_cons,Nat.one_pow]
    omega

/-- Every positive odd natural multiplier has a finite first differing bit
from the root. At that bit k, the original unnormalized valuation is
exactly 2^q−1+k. In particular the completed root is not a natural input. -/
theorem natural_multiplier_finite_distance (q d : Nat) (hq : 3≤q) (hd : OddNat d) :
    ∃ k, ((d%2^k:Nat):Int)=(multiplierRoot q hq).val.res k ∧
      ((d%2^(k+1):Nat):Int)≠(multiplierRoot q hq).val.res (k+1) ∧
      ExactTwoOrder (franel q (exponentAt q d)) (norm q+k) := by
  let F := franel q (exponentAt q d)
  obtain ⟨e,o,ho,hF⟩ := odd_part F (franel_positive q _)
  have he := exact_pow_mul_odd e o ho
  rw [← hF] at he
  have hDiv := (res_ofNat_zero F (norm q)).mp (multiplier_integral q d hq hd)
  have hnorm : norm q≤e := by
    by_cases H : norm q≤e
    · exact H
    · exact False.elim (he.2 (Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) hDiv))
  let k := e-norm q
  have hk : e=norm q+k := by unfold k; omega
  rw [hk] at he
  have hh := (exactAt_ofNat F (norm q+k)).mpr he
  change ExactAt (Z2.ofInt (franel q (exponentAt q d))) (norm q+k) at hh
  rw [← multiplier_mul q d hq hd] at hh
  have H := exactAt_scale_reverse hh
  refine ⟨k,(natural_multiplier_distance q d hq hd k).mp H.1,?_,he⟩
  intro hdif
  exact H.2 ((natural_multiplier_distance q d hq hd (k+1)).mpr hdif)

#print axioms multiplier_isometry
#print axioms multiplier_unique_zero
#print axioms multiplier_root_mod_eight
#print axioms natural_multiplier_exact_order
#print axioms natural_multiplier_finite_distance

end WiesnerOddMultiplier
