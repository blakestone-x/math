import Mathlib
import RiisUnequalFormal
/-! Equal genuine border profiles give identical independent Bernoulli first-hit
    distributions, and hence identical race scores against every word, not
    merely an equivalent finite residual calculation. -/
noncomputable section
open Finset
open scoped BigOperators

namespace RiisProfile
open RiisUnequal

def ones (w : Bits) (m : Nat) : Nat := ∑ j ∈ range m, if w j then 1 else 0

theorem ones_le (w : Bits) (m : Nat) : ones w m ≤ m := by
  unfold ones
  calc
    _ ≤ ∑ j ∈ range m, (1:Nat) := by
      apply sum_le_sum
      intro j hj
      split <;> omega
    _ = m := by simp

theorem coin_ones (p : Real) (w : Bits) (m : Nat) :
    coin p w m = p^(ones w m)*(1-p)^(m-ones w m) := by
  induction m with
  | zero => simp [coin,ones]
  | succ m ih =>
    have H := ones_le w m
    unfold coin ones at *
    rw [prod_range_succ, sum_range_succ,← Nat.succ_eq_add_one,ih]
    cases hw : w m
    · simp only [hw,Bool.false_eq_true,if_false,add_zero]
      rw [show m+1-(∑ j ∈ range m, if w j then 1 else 0) =
          m-(∑ j ∈ range m, if w j then 1 else 0)+1 by omega,pow_succ]
      ring
    · simp only [hw,if_true]
      rw [show m+1-((∑ j ∈ range m, if w j then 1 else 0)+1) =
          m-(∑ j ∈ range m, if w j then 1 else 0) by omega,pow_succ]
      ring

theorem coin_pos {p : Real} (hp : 0<p) (hq : p<1) (w : Bits) (m : Nat) :
    0 < coin p w m := by
  rw [coin_ones]
  exact mul_pos (pow_pos hp _) (pow_pos (sub_pos.mpr hq) _)

theorem coin_split (p : Real) (w : Bits) (a b : Nat) :
    coin p w (a+b) = coin p w a * coin p (fun i => w (a+i)) b := by
  unfold coin
  rw [prod_range_add]

/-- Same border lengths and numbers of ones in each nonempty border. -/
def sameProfile (a b : Bits) (m : Nat) : Prop :=
  ∀ l, l ≤ m → 0 < l →
    (overlap a m (m-l) ↔ overlap b m (m-l)) ∧
    (overlap a m (m-l) → ones a l=ones b l)

theorem full_overlap (a : Bits) (m : Nat) : overlap a m 0 := by
  simp [overlap]

theorem profile_coin_eq {p : Real} {a b : Bits} {m : Nat} (h : sameProfile a b m) :
    coin p a m = coin p b m := by
  by_cases hm : m=0
  · subst m; simp [coin]
  · have H := (h m le_rfl (by omega)).2
    rw [Nat.sub_self] at H
    rw [coin_ones,coin_ones,H (full_overlap a m)]

theorem profile_ret_eq {p : Real} (hp : 0<p) (hq : p<1) {a b : Bits} {m : Nat}
    (h : sameProfile a b m) (d : Nat) : ret p a m d = ret p b m d := by
  have hcoin : coin p a m = coin p b m := profile_coin_eq h
  by_cases hd : m ≤ d
  · rw [ret_memory p a m d hd,ret_memory p b m d hd,hcoin]
  · have hdm : d ≤ m := by omega
    rw [ret_short p a m d hdm,ret_short p b m d hdm]
    let l := m-d
    have hl : l ≤ m := by dsimp [l]; omega
    have hl0 : 0<l := by dsimp [l]; omega
    have hdl : m-l=d := by dsimp [l]; omega
    have he := h l hl hl0
    rw [hdl] at he
    by_cases hoa : overlap a m d
    · have hob := he.1.mp hoa
      rw [if_pos hoa,if_pos hob]
      have hcpre : coin p a l = coin p b l := by
        rw [coin_ones,coin_ones,he.2 hoa]
      have hca := coin_split p a l d
      have hcb := coin_split p b l d
      have hld : l+d=m := by dsimp [l]; omega
      rw [hld,hcoin,hcpre] at hca
      rw [hld] at hcb
      have hmul := hca.symm.trans hcb
      exact mul_left_cancel₀ (ne_of_gt (coin_pos hp hq b l)) hmul
    · rw [if_neg hoa,if_neg (mt he.1.mpr hoa)]

theorem profile_mass_eq {p : Real} (hp : 0<p) (hq : p<1) {a b : Bits} {m : Nat}
    (h : sameProfile a b m) : mass p a m = mass p b m := by
  have hcoin : coin p a m = coin p b m := profile_coin_eq h
  have Hr (d : Nat) := profile_ret_eq hp hq h d
  have h0 : ret p b m 0=1 := by
    rw [ret_short p b m 0 (by omega),if_pos (full_overlap b m)]
    simp [coin]
  funext t
  induction t using Nat.strong_induction_on with
  | h t ih =>
    have Ha := mass_renewal p a m t
    have Hb := mass_renewal p b m t
    rw [sum_range_succ'] at Ha Hb
    simp only [Nat.sub_zero] at Ha Hb
    rw [Hr,hcoin,h0,one_mul] at Ha
    rw [h0,one_mul] at Hb
    have Hsum :
        (∑ d ∈ range t, ret p a m (d+1)*mass p a m (t-(d+1))) =
        ∑ d ∈ range t, ret p b m (d+1)*mass p b m (t-(d+1)) := by
      apply sum_congr rfl
      intro d hd
      rw [Hr,ih _ (by have H:= mem_range.mp hd; omega)]
    rw [Hsum] at Ha
    linarith

theorem profile_race_left {p : Real} (hp : 0<p) (hq : p<1) {a b : Bits} {m : Nat}
    (h : sameProfile a b m) (c : Bits) (n : Nat) :
    W p m n a c = W p m n b c := by
  unfold W
  rw [profile_mass_eq hp hq h]

theorem profile_race_right {p : Real} (hp : 0<p) (hq : p<1) {a b : Bits} {m : Nat}
    (h : sameProfile a b m) (c : Bits) (n : Nat) :
    W p n m c a = W p n m c b := by
  unfold W
  rw [profile_mass_eq hp hq h]

end RiisProfile
#print axioms RiisProfile.profile_mass_eq
#print axioms RiisProfile.profile_race_left
#print axioms RiisProfile.profile_race_right


/-! Elementary common-denominator separation lemma for rational border means.
    No p-adic valuation or lifting-the-exponent theorem is needed. -/
open Finset
open scoped BigOperators
namespace RiisRationalSeparation

theorem not_dvd_small {m x : Int} (hm : 0 < m) (hx : x ≠ 0) (hl : |x| < m) :
    ¬m ∣ x := by
  rintro ⟨t,ht⟩
  have htn : t≠0 := by intro H; rw [H,mul_zero] at ht; contradiction
  have htpos : 1 ≤ |t| := by have H:=abs_pos.mpr htn; omega
  have H := mul_le_mul_of_nonneg_left htpos hm.le
  rw [ht,abs_mul,abs_of_pos hm] at hl
  omega

theorem first_term_nondiv (D U x : Int) (j g : Nat) (hD : 0 < D)
    (hc : IsCoprime D U) (hx : x≠0) (hl : |x| < D^g) :
    ¬ D^(j+g) ∣ D^j*U*x := by
  intro H
  rw [pow_add,mul_assoc] at H
  have H' := Int.dvd_of_mul_dvd_mul_left (pow_ne_zero j hD.ne') H
  have hc' : IsCoprime (D^g) U := hc.pow_left
  have H'' := hc'.dvd_of_dvd_mul_left H'
  exact not_dvd_small (pow_pos hD _) hx hl H''

theorem isolated_sum_nonzero (f : Nat→Int) (s : Finset Nat) (j : Nat) (M : Int)
    (hj : j∈s) (hfirst : ¬M∣f j) (hothers : ∀ i∈s, i≠j → M∣f i) :
    (∑ i∈s,f i) ≠ 0 := by
  intro H
  have HD : M ∣ ∑ i∈s.erase j,f i := by
    apply Finset.dvd_sum
    intro i hi
    have h := mem_erase.mp hi
    exact hothers i h.2 h.1
  have HE := sum_erase_add s f hj
  rw [H] at HE
  have he : f j=-(∑ i∈s.erase j,f i) := by omega
  apply hfirst
  rw [he]
  exact dvd_neg.mpr HD

theorem rational_difference_small (D a b : Int) (d g : Nat)
    (hD : 1 < D) (ha : 0 < a) (hb : 0 < b) (haD : a < D) (hbD : b < D)
    (hab : a≠b) (hd : 0 < d) (hg : d ≤ g) :
    a^d-b^d≠0 ∧ |a^d-b^d| < D^g := by
  have h1 : a^d < D^d := pow_lt_pow_left₀ haD ha.le hd.ne'
  have h2 : b^d < D^d := pow_lt_pow_left₀ hbD hb.le hd.ne'
  have h3 : D^d ≤ D^g := pow_le_pow_right₀ hD.le hg
  have ha0 := pow_nonneg ha.le d
  have hb0 := pow_nonneg hb.le d
  constructor
  · rcases lt_or_gt_of_ne hab with h|h
    · have H := pow_lt_pow_left₀ h ha.le hd.ne'
      omega
    · have H := pow_lt_pow_left₀ h hb.le hd.ne'
      omega
  · exact abs_lt.mpr ⟨by omega,by omega⟩

/-- Arithmetic p16 border contributions scaled by common denominator 15^N.
    The option stores a zero count, none denotes an absent border. -/
def entry (N i : Nat) : Option Nat → Int
  | none => 0
  | some z => 16^i*15^(N-z)

theorem entry_dvd (N i j : Nat) (h : j ≤ i) (z : Option Nat) : (16:Int)^j ∣ entry N i z := by
  cases z with
  | none => simp [entry]
  | some z =>
    unfold entry
    refine ⟨16^(i-j)*15^(N-z),?_⟩
    have H : (16:Int)^i=16^j*16^(i-j) := by rw [← pow_add,Nat.add_sub_of_le h]
    simp only [entry,H,mul_assoc]

theorem coprime_16_15 : IsCoprime (16:Int) 15 := ⟨1,-1,by norm_num⟩

theorem absent_first_nondiv (N j z : Nat) :
    ¬ (16:Int)^(j+1) ∣ entry N j (some z)-entry N j none := by
  simp only [entry,sub_zero]
  have h := first_term_nondiv 16 (15^(N-z)) 1 j 1 (by norm_num)
      (coprime_16_15.pow_right) (by norm_num) (by norm_num)
  simpa using h

theorem count_first_nondiv (N j a b : Nat) (hab : a < b) (hb : b ≤ N) :
    ¬ (16:Int)^(j+(b-a)) ∣ entry N j (some a)-entry N j (some b) := by
  have he : N-a=(N-b)+(b-a) := by omega
  have H : entry N j (some a)-entry N j (some b) =
      (16:Int)^j*15^(N-b)*(15^(b-a)-1) := by
    simp only [entry]
    rw [he,pow_add]
    ring
  rw [H]
  have hd : 0 < b-a := by omega
  have H' := rational_difference_small 16 15 1 (b-a) (b-a)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) hd le_rfl
  simp only [one_pow] at H'
  exact first_term_nondiv 16 (15^(N-b)) (15^(b-a)-1) j (b-a)
    (by norm_num) coprime_16_15.pow_right H'.1 H'.2

theorem count_first_nondiv_any (N j a b : Nat) (hab : a≠b) (ha : a ≤ N) (hb : b ≤ N) :
    ¬ (16:Int)^(j+max (a-b) (b-a)) ∣ entry N j (some a)-entry N j (some b) := by
  rcases lt_or_gt_of_ne hab with h|h
  · have he : max (a-b) (b-a)=b-a := by omega
    rw [he]
    exact count_first_nondiv N j a b h hb
  · have he : max (a-b) (b-a)=a-b := by omega
    rw [he]
    intro H
    have H' := dvd_neg.mpr H
    rw [neg_sub] at H'
    exact count_first_nondiv N j b a h ha H'

def firstGap (a b : Option Nat) : Nat :=
  match a,b with
  | some x,some y => max (x-y) (y-x)
  | _,_ => 1

theorem option_first_nondiv (N j : Nat) (a b : Option Nat) (hab : a≠b)
    (ha : ∀ z, a=some z → z ≤ N) (hb : ∀ z, b=some z → z ≤ N) :
    0 < firstGap a b ∧ ¬ (16:Int)^(j+firstGap a b) ∣ entry N j a-entry N j b := by
  cases a with
  | none =>
    cases b with
    | none => contradiction
    | some b =>
      dsimp [firstGap]
      refine ⟨by omega,?_⟩
      intro H
      have H' := dvd_neg.mpr H
      rw [neg_sub] at H'
      exact absent_first_nondiv N j b H'
  | some a =>
    cases b with
    | none =>
      dsimp [firstGap]
      exact ⟨by omega,absent_first_nondiv N j a⟩
    | some b =>
      dsimp [firstGap]
      have H : a≠b := by intro h; subst b; contradiction
      exact ⟨by omega,count_first_nondiv_any N j a b H (ha a rfl) (hb b rfl)⟩

end RiisRationalSeparation
#print axioms RiisRationalSeparation.first_term_nondiv
#print axioms RiisRationalSeparation.count_first_nondiv




/-! Geometric border nesting and first-disagreement gap bound, using actual
    finite bit words and source-defined overlap. -/
open Finset
open scoped BigOperators

namespace RiisBorderGeometry
open RiisUnequal RiisProfile

def border (w : Bits) (m j : Nat) : Prop := j ≤ m ∧ overlap w m (m-j)

theorem borderNested (w : Bits) (m j k : Nat) (hjk : j ≤ k)
    (hj : border w m j) (hk : border w m k) : border w k j := by
  have hjm := hj.1
  have hkm := hk.1
  refine ⟨hjk,?_⟩
  unfold overlap
  intro i hi
  have him : i < j := by omega
  have hki : k-j+i < k := by omega
  have E1 := hk.2 (k-j+i) (by omega)
  have E2 := hj.2 i (by omega)
  have E3 : m-k+(k-j+i)=m-j+i := by omega
  rw [E3] at E1
  exact E1.symm.trans E2

theorem borderTrans (w : Bits) (m j k : Nat)
    (hk : border w m k) (hj : border w k j) : border w m j := by
  have hjk := hj.1
  have hkm := hk.1
  refine ⟨hj.1.trans hk.1,?_⟩
  unfold overlap
  intro i hi
  have hki : k-j+i < k := by omega
  have E1 := hk.2 (k-j+i) (by omega)
  have E2 := hj.2 i (by omega)
  have E3 : m-k+(k-j+i)=m-j+i := by omega
  rw [E3] at E1
  exact E1.trans E2

theorem skip_border (w : Bits) (j g : Nat) (hg : g < j)
    (h : border w (j+g) j) : border w (j+g) (j-g) := by
  refine ⟨by omega,?_⟩
  unfold overlap
  intro i hi
  have hip : i < j-g := by omega
  have H1 := h.2 i (by omega)
  have H2 := h.2 (g+i) (by omega)
  have E1 : j+g-j=g := by omega
  have E2 : j+g-(j-g)=g+g := by omega
  rw [E1] at H1 H2
  rw [E2,add_assoc]
  exact H2.trans H1

theorem ones_increment (w : Bits) (a b : Nat) :
    ones w a ≤ ones w (a+b) ∧ ones w (a+b)≤ ones w a+b := by
  unfold ones
  rw [sum_range_add]
  have H : (∑ i∈range b, if w (a+i) then 1 else 0) ≤ b := by
    calc
      _ ≤ ∑ i∈range b, (1:Nat) := by apply sum_le_sum; intro i hi; split <;> omega
      _ = b := by simp
  omega

noncomputable def datum (w : Bits) (m j : Nat) : Option Nat := by
  classical
  exact if 0 < j ∧ border w m j then some (j-ones w j) else none

theorem datum_some (w : Bits) (m j : Nat) (hj0 : 0 < j) (hj : border w m j) :
    datum w m j=some (j-ones w j) := by
  simp [datum,hj0,hj]

theorem datum_some_bound (w : Bits) (m j z : Nat) (h : datum w m j=some z) :
    z ≤ j ∧ 0 < j ∧ border w m j := by
  unfold datum at h
  split_ifs at h with H
  · have he := Option.some.inj h
    exact ⟨by omega,H⟩

theorem datum_agree_counts (a b : Bits) (m n j : Nat)
    (h : datum a m j=datum b n j) (hj0 : 0 < j) (ha : border a m j) :
    border b n j ∧ ones a j=ones b j := by
  have H := (datum_some a m j hj0 ha).symm.trans h
  have hB := datum_some_bound b n j (j-ones a j) H.symm
  have hB' := datum_some b n j hj0 hB.2.2
  have hc := Option.some.inj (H.trans hB')
  have HA := ones_le a j
  have HB := ones_le b j
  exact ⟨hB.2.2,by omega⟩

/-- First-disagreement gap lemma. If two border profiles first disagree in
    counts at j, any later differing border at k imposes a count gap ≤ k-j. -/
theorem count_gap (a b : Bits) (m n j k : Nat)
    (hj : 0 < j) (hjk : j < k) (ha : border a m j) (hb : border b n j)
    (hbefore : ∀ l, l < j → datum a m l=datum b n l)
    (hk : border a m k ∨ border b n k) :
    max ((j-ones a j)-(j-ones b j)) ((j-ones b j)-(j-ones a j)) ≤ k-j := by
  have HA := ones_le a j
  have HB := ones_le b j
  let g := k-j
  by_cases hg : j ≤ g
  · dsimp [g] at hg; omega
  · have hkeg : k=j+g := by dsimp [g]; omega
    have hgj : g < j := by omega
    have hg0 : 0 < g := by dsimp [g]; omega
    have hl0 : 0 < j-g := by omega
    have hl : j-g < j := by omega
    have hcount : ones a (j-g)=ones b (j-g) := by
      rcases hk with h|h
      · have H := borderNested a m j k hjk.le ha h
        rw [hkeg] at H h
        have H' := borderTrans a m (j-g) (j+g) h (skip_border a j g hgj H)
        exact (datum_agree_counts a b m n (j-g) (hbefore _ hl) hl0 H').2
      · have H := borderNested b n j k hjk.le hb h
        rw [hkeg] at H h
        have H' := borderTrans b n (j-g) (j+g) h (skip_border b j g hgj H)
        exact (datum_agree_counts b a n m (j-g) (hbefore _ hl).symm hl0 H').2.symm
    have H1 := ones_increment a (j-g) g
    have H2 := ones_increment b (j-g) g
    rw [Nat.sub_add_cancel hgj.le] at H1 H2
    dsimp [g] at *
    omega

end RiisBorderGeometry
#print axioms RiisBorderGeometry.count_gap

namespace RiisP16MeanInjectivity
open RiisUnequal RiisProfile RiisBorderGeometry RiisRationalSeparation
open Finset
open scoped BigOperators

theorem datum_none_of_gt (w : Bits) (m j : Nat) (h : m < j) : datum w m j=none := by
  unfold datum border
  split_ifs with H
  · omega
  · rfl

theorem datum_zero (w : Bits) (m : Nat) : datum w m 0=none := by simp [datum]

theorem datum_diff_has_border (a b : Bits) (m n j : Nat) (h : datum a m j≠datum b n j) :
    border a m j ∨ border b n j := by
  cases hA : datum a m j with
  | none =>
    cases hB : datum b n j with
    | none => exact False.elim (h (hA.trans hB.symm))
    | some z => exact Or.inr (datum_some_bound b n j z hB).2.2
  | some z => exact Or.inl (datum_some_bound a m j z hA).2.2

def gap (a b : Option Nat) : Nat := firstGap a b

theorem gap_later (a b : Bits) (m n j i : Nat) (hj : j < i)
    (hbefore : ∀ l, l < j → datum a m l=datum b n l)
    (hfirst : datum a m j≠datum b n j)
    (hlater : datum a m i≠datum b n i) :
    j+gap (datum a m j) (datum b n j) ≤ i := by
  cases hA : datum a m j with
  | none => simp [gap,firstGap]; omega
  | some za =>
    cases hB : datum b n j with
    | none => simp [gap,firstGap]; omega
    | some zb =>
      have ha := datum_some_bound a m j za hA
      have hb := datum_some_bound b n j zb hB
      have hza := Option.some.inj (hA.symm.trans (datum_some a m j ha.2.1 ha.2.2))
      have hzb := Option.some.inj (hB.symm.trans (datum_some b n j hb.2.1 hb.2.2))
      have H := count_gap a b m n j i ha.2.1 hj ha.2.2 hb.2.2 hbefore (datum_diff_has_border a b m n i hlater)
      simp [gap,firstGap,hza,hzb]
      omega

noncomputable def scaledMean (w : Bits) (m N : Nat) : Int :=
  ∑ i∈range (N+1), entry N i (datum w m i)

theorem scaledMean_injective (a b : Bits) (m n N : Nat) (hm : m ≤ N) (hn : n ≤ N)
    (he : scaledMean a m N=scaledMean b n N) :
    ∀ j, datum a m j=datum b n j := by
  classical
  by_contra! h
  let j := Nat.find h
  have hjdiff : datum a m j≠datum b n j := Nat.find_spec h
  have hjN : j ≤ N := by
    by_contra! H
    exact hjdiff ((datum_none_of_gt a m j (by omega)).trans (datum_none_of_gt b n j (by omega)).symm)
  have hbefore (i : Nat) (hi : i < j) : datum a m i=datum b n i := by
    by_contra H
    have H' := Nat.find_min' h H
    omega
  let g := gap (datum a m j) (datum b n j)
  let f : Nat→Int := fun i => entry N i (datum a m i)-entry N i (datum b n i)
  have hN1 (z : Nat) (H : datum a m j=some z) : z ≤ N :=
    (datum_some_bound a m j z H).1.trans hjN
  have hN2 (z : Nat) (H : datum b n j=some z) : z ≤ N :=
    (datum_some_bound b n j z H).1.trans hjN
  have hfirst : ¬ (16:Int)^(j+g) ∣ f j := by
    exact (option_first_nondiv N j _ _ hjdiff hN1 hN2).2
  have hothers (i : Nat) (hi : i∈range (N+1)) (hne : i≠j) : (16:Int)^(j+g)∣f i := by
    by_cases H : datum a m i=datum b n i
    · simp [f,H]
    · have hij : j < i := lt_of_le_of_ne (le_of_not_gt (fun hi => H (hbefore i hi))) hne.symm
      have hg : j+g ≤ i := gap_later a b m n j i hij hbefore hjdiff H
      exact dvd_sub (entry_dvd N i (j+g) hg _) (entry_dvd N i (j+g) hg _)
  have H := isolated_sum_nonzero f (range (N+1)) j ((16:Int)^(j+g))
    (mem_range.mpr (by omega)) hfirst hothers
  apply H
  dsimp [f]
  rw [sum_sub_distrib]
  exact sub_eq_zero.mpr he

noncomputable def borderMeanN (w : Bits) (m N : Nat) : Rat :=
  ∑ i∈range (N+1), match datum w m i with
    | none => 0
    | some z => (16:Rat)^i/(15:Rat)^z

theorem scaledMean_correct (w : Bits) (m N : Nat) (hm : m ≤ N) :
    (15:Rat)^N*borderMeanN w m N = (scaledMean w m N:Rat) := by
  unfold borderMeanN scaledMean
  rw [mul_sum]
  push_cast
  apply sum_congr rfl
  intro i hi
  cases H : datum w m i with
  | none => simp [entry,H]
  | some z =>
    have hb := datum_some_bound w m i z H
    have hz : z ≤ N := hb.1.trans (hb.2.2.1.trans hm)
    simp only [H,entry,Int.cast_mul,Int.cast_pow,Int.cast_ofNat]
    have he : (15:Rat)^N=15^(N-z)*15^z := by rw [← pow_add,Nat.sub_add_cancel hz]
    rw [he]
    field_simp
    ring

/-- Equal exact reciprocal border sums, at arbitrary lengths, force identical
    genuine border profiles. This supplies the nonzero modular-pruning premise. -/
theorem borderMean_injective (a b : Bits) (m n N : Nat) (hm : m ≤ N) (hn : n ≤ N)
    (he : borderMeanN a m N=borderMeanN b n N) : ∀ j, datum a m j=datum b n j := by
  have H1 := scaledMean_correct a m N hm
  have H2 := scaledMean_correct b n N hn
  rw [he] at H1
  have H := H1.symm.trans H2
  exact scaledMean_injective a b m n N hm hn (by exact_mod_cast H)

end RiisP16MeanInjectivity
#print axioms RiisP16MeanInjectivity.borderMean_injective

