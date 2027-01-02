import Anchor
import Multifold
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset

namespace Anchor
open Finset
open scoped BigOperators

theorem low_complement (k r p : ℕ) (hr:r<k) (hp:p.Prime) :
    ((Ico 1 (Nat.log p k+1)).filter (fun a=>r%p^a<k%p^a)).card +
      (k*(k-1).choose r).factorization p = Nat.log p k := by
  rw [anchor_factor k r p (Nat.log p k+1) hr hp (by omega) (Nat.lt_pow_succ_log_self hp.one_lt k)]
  have h := Finset.card_filter_add_card_filter_not (s:=Ico 1 (Nat.log p k+1)) (fun a=>r%p^a<k%p^a)
  simpa only [not_lt, Nat.card_Ico, Nat.add_sub_cancel] using h

theorem pow_dvd_down (p V a b : ℕ) (h:a≤b) (hd:p^b∣V) : p^a∣V :=
  (pow_dvd_pow p h).trans hd

theorem residue_anchor (r V q : ℕ) (hd:q∣V) : (r+V)%q=r%q := by
  rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd hd,add_zero,Nat.mod_mod]

theorem residue_window (n i q : ℕ) (hi:i≤n) (hd:q∣n-i) :
    n%q=i%q := by
  rw [show n=i+(n-i) by omega]
  exact residue_anchor i (n-i) q hd

theorem nonexceptional_val_small (k r V i p A : ℕ)
    (hr:r<k) (hi:i<k) (hrin:k≤r+V) (hne:i≠r) (hp:p.Prime)
    (hq:k<p^(A+1)) (hd:p^(A+1)∣V) :
    ((r+V)-i).factorization p≤A := by
  by_contra hn
  push Not at hn
  have hdiv := (hp.pow_dvd_iff_le_factorization (by omega : (r+V)-i≠0)).2 (show A+1≤((r+V)-i).factorization p by omega)
  have h1 := residue_anchor r V (p^(A+1)) hd
  have h2 := residue_window (r+V) i (p^(A+1)) (by omega) hdiv
  rw [Nat.mod_eq_of_lt (hr.trans hq)] at h1
  rw [Nat.mod_eq_of_lt (hi.trans hq)] at h2
  exact hne (h2.symm.trans h1)

theorem carry_count_lower (k r V p A h b : ℕ) (hr:r<k) (hn:k≤r+V) (hp:p.Prime)
    (hnb:Nat.log p (r+V)<b) (hAB:A+h<b)
    (hbig:k<p^(A+1)) (hd:p^(A+h)∣V) :
    ((Ico 1 (A+1)).filter (fun a=>r%p^a<k%p^a)).card+h≤((r+V).choose k).factorization p := by
  rw [choose_carries _ _ _ _ hp hn hnb]
  let L := (Ico 1 (A+1)).filter (fun a=>r%p^a<k%p^a)
  let H := Ico (A+1) (A+h+1)
  have hH : H.card=h := by simp [H,Nat.card_Ico]
  have hdis : Disjoint L H := by
    rw [Finset.disjoint_left]
    intro a ha hb
    simp only [L,H,mem_filter,mem_Ico] at ha hb
    omega
  have hin : L∪H ⊆ (Ico 1 b).filter (fun a=>(r+V)%p^a<k%p^a) := by
    intro a ha
    simp only [L,H,mem_union,mem_filter,mem_Ico] at ha ⊢
    rcases ha with ha|ha
    · have hh : a≤A+h := by omega
      refine ⟨⟨ha.1.1,by omega⟩,?_⟩
      rw [residue_anchor r V (p^a) (pow_dvd_down p V a (A+h) hh hd)]
      exact ha.2
    · obtain ⟨ha1,ha2⟩ := ha
      have hh : a≤A+h := by omega
      have hq : k<p^a := hbig.trans_le (Nat.pow_le_pow_right hp.pos ha1)
      refine ⟨⟨by omega,by omega⟩,?_⟩
      rw [residue_anchor r V (p^a) (pow_dvd_down p V a (A+h) hh hd),
        Nat.mod_eq_of_lt (hr.trans hq),Nat.mod_eq_of_lt hq]
      exact hr
  have hh := Finset.card_le_card hin
  rw [Finset.card_union_of_disjoint hdis,hH] at hh
  exact hh

#print axioms low_complement
#print axioms pow_dvd_down
#print axioms residue_anchor
#print axioms residue_window
#print axioms nonexceptional_val_small
#print axioms carry_count_lower


theorem cover_from_all_low (n k i p A : ℕ) (hp:p.Prime) (hn:k≤n) (hi:i<k)
    (hbig:k<p^(A+1)) (hall:∀a,1≤a→a≤A→n%p^a<k%p^a) :
    (n-i).factorization p≤(n.choose k).factorization p := by
  let b:=Nat.log p n+1
  have hnb : Nat.log p n<b := by dsimp [b]; omega
  have hpow : n<p^b := Nat.lt_pow_succ_log_self hp.one_lt n
  rw [choose_carries n k p b hp hn hnb,
    Nat.factorization_eq_card_pow_dvd_of_lt hp (by omega : 0<n-i) (by omega : n-i<p^b)]
  apply Finset.card_le_card
  intro a ha
  simp only [mem_filter,mem_Ico] at ha ⊢
  refine ⟨ha.1,?_⟩
  by_cases h:a≤A
  · exact hall a ha.1.1 h
  · have hq:k<p^a := hbig.trans_le (Nat.pow_le_pow_right hp.pos (by omega))
    exact high_carry n k i (p^a) hn hi hq ha.2

theorem all_low_from_anchor_zero (k r V p : ℕ) (hr:r<k) (hp:p.Prime)
    (hd:p^(Nat.log p k)∣V) (hzero:(k*(k-1).choose r).factorization p=0) :
    ∀a,1≤a→a≤Nat.log p k→(r+V)%p^a<k%p^a := by
  have h := low_complement k r p hr hp
  rw [hzero,add_zero] at h
  have hcard : (Ico 1 (Nat.log p k+1)).card=Nat.log p k := by simp [Nat.card_Ico]
  have he : (Ico 1 (Nat.log p k+1)).filter (fun a=>r%p^a<k%p^a)=Ico 1 (Nat.log p k+1) := by
    apply Finset.eq_of_subset_of_card_le (Finset.filter_subset _ _)
    omega
  intro a ha1 ha2
  have hm : a∈Ico 1 (Nat.log p k+1) := by simp [mem_Ico]; omega
  rw [←he] at hm
  rw [residue_anchor r V (p^a) (pow_dvd_down p V a _ ha2 hd)]
  exact (Finset.mem_filter.mp hm).2

theorem cover_anchor_positive (k r V i p : ℕ) (hr:r<k) (hi:i<k)
    (hn:k≤r+V) (hne:i≠r) (hp:p.Prime)
    (hpos:0<(k*(k-1).choose r).factorization p)
    (hd:p^(Nat.log p k+(k*(k-1).choose r).factorization p)∣V) :
    ((r+V)-i).factorization p≤((r+V).choose k).factorization p := by
  let A:=Nat.log p k
  let h:=(k*(k-1).choose r).factorization p
  have hlarge:k<p^(A+1) := Nat.lt_pow_succ_log_self hp.one_lt k
  have hsmall := nonexceptional_val_small k r V i p A hr hi hn hne hp hlarge
    (pow_dvd_down p V (A+1) (A+h) (by dsimp [h]; omega) hd)
  let b:=Nat.log p (r+V)+A+h+1
  have hnb : Nat.log p (r+V)<b := by dsimp [b]; omega
  have hAB : A+h<b := by dsimp [b]; omega
  have hc := carry_count_lower k r V p A h b hr hn hp hnb hAB hlarge hd
  have he := low_complement k r p hr hp
  change ((Ico 1 (A+1)).filter (fun a=>r%p^a<k%p^a)).card+h=A at he
  rw [he] at hc
  exact hsmall.trans hc

#print axioms cover_from_all_low
#print axioms all_low_from_anchor_zero
#print axioms cover_anchor_positive


theorem no_carry_above_val (k r V p B a : ℕ) (hr:r<k) (hV:0<V) (hp:p.Prime)
    (hB:B=V.factorization p) (hbig:k<p^B) (ha:B<a) :
    ¬(r+V)%p^a<k%p^a := by
  let q:=p^a
  let z:=V%q
  have hq : p^B≤q := Nat.pow_le_pow_right hp.pos ha.le
  have hqpos : 0<q := pow_pos hp.pos _
  have hzlt : z<q := Nat.mod_lt _ hqpos
  have hdq : p^B∣q := pow_dvd_pow p ha.le
  have hdV : p^B∣V := (hp.pow_dvd_iff_le_factorization hV.ne').2 (by omega)
  have hdz : p^B∣z := (Nat.dvd_mod_iff hdq).2 hdV
  have hzpos : 0<z := by
    by_contra hn
    have hz : z=0 := by omega
    have hvq : q∣V := Nat.dvd_of_mod_eq_zero hz
    have hv := (hp.pow_dvd_iff_le_factorization hV.ne').1 hvq
    omega
  have hzge : p^B≤z := Nat.le_of_dvd hzpos hdz
  have hgap : p^B≤q-z := Nat.le_of_dvd (by omega) (Nat.dvd_sub hdq hdz)
  have hzsum : r+z<q := by omega
  change ¬(r+V)%q<k%q
  rw [Nat.add_mod,Nat.mod_eq_of_lt (by omega : r<q)]
  change ¬(r+z)%q<k%q
  rw [Nat.mod_eq_of_lt hzsum,Nat.mod_eq_of_lt (by omega : k<q)]
  omega

theorem exceptional_failure (k r V p : ℕ) (hr:r<k) (hn:k≤r+V) (hV:0<V) (hp:p.Prime)
    (hD:0<(k*(k-1).choose r).factorization p)
    (hbig:Nat.log p k<V.factorization p) :
    ¬V∣(r+V).choose k := by
  let A:=Nat.log p k
  let B:=V.factorization p
  have hAB:A<B := hbig
  have hk:k<p^(A+1) := Nat.lt_pow_succ_log_self hp.one_lt k
  have hkB:k<p^B := hk.trans_le (Nat.pow_le_pow_right hp.pos (by omega))
  let b:=Nat.log p (r+V)+B+A+1
  have hnb : Nat.log p (r+V)<b := by dsimp [b]; omega
  have hBb : B<b := by dsimp [b]; omega
  have hd:p^B∣V := (hp.pow_dvd_iff_le_factorization hV.ne').2 le_rfl
  let L := (Ico 1 (A+1)).filter (fun a=>r%p^a<k%p^a)
  let H := Ico (A+1) (B+1)
  have hH : H.card=B-A := by simp [H,Nat.card_Ico,Nat.add_sub_add_right]
  have hdis : Disjoint L H := by
    rw [Finset.disjoint_left]
    intro a ha hb
    simp only [L,H,mem_filter,mem_Ico] at ha hb
    omega
  have he : (Ico 1 b).filter (fun a=>(r+V)%p^a<k%p^a)=L∪H := by
    ext a
    simp only [L,H,mem_union,mem_filter,mem_Ico]
    constructor
    · intro ha
      have haB:a≤B := by
        by_contra hh
        exact no_carry_above_val k r V p B a hr hV hp rfl hkB (by omega) ha.2
      by_cases haA:a≤A
      · apply Or.inl
        refine ⟨⟨ha.1.1,by omega⟩,?_⟩
        rw [residue_anchor r V (p^a) (pow_dvd_down p V a B haB hd)] at ha
        exact ha.2
      · exact Or.inr ⟨by omega,by omega⟩
    · intro ha
      rcases ha with ha|ha
      · have haB:a≤B := by omega
        exact ⟨⟨ha.1.1,by omega⟩,by rw [residue_anchor r V (p^a) (pow_dvd_down p V a B haB hd)]; exact ha.2⟩
      · have haB:a≤B := by omega
        have hq:k<p^a := hk.trans_le (Nat.pow_le_pow_right hp.pos ha.1)
        exact ⟨⟨by omega,by omega⟩,by
          rw [residue_anchor r V (p^a) (pow_dvd_down p V a B haB hd),
            Nat.mod_eq_of_lt (hr.trans hq),Nat.mod_eq_of_lt hq]
          exact hr⟩
  have hc := choose_carries (r+V) k p b hp hn hnb
  rw [he,Finset.card_union_of_disjoint hdis,hH] at hc
  have hlow := low_complement k r p hr hp
  change L.card+(k*(k-1).choose r).factorization p=A at hlow
  intro hdiv
  have hle := Nat.factorization_le_factorization_of_dvd_right hdiv hV.ne' (Nat.choose_pos hn).ne' (a:=p)
  change B≤((r+V).choose k).factorization p at hle
  omega

#print axioms no_carry_above_val
#print axioms exceptional_failure


def anchorD (k r : ℕ) : ℕ := k*(k-1).choose r
def anchorProd (k r : ℕ) : ℕ := ∏ p∈(range (r+1)).filter Nat.Prime,p^(Nat.log p k)
def anchorG (k r : ℕ) : ℕ := anchorD k r ^2 * anchorProd k r

theorem anchorD_ge (k r : ℕ) (hr:r<k) : k≤anchorD k r := by
  have h := Nat.choose_pos (by omega : r≤k-1)
  unfold anchorD
  nlinarith

theorem anchorProd_pos (k r : ℕ) : 0<anchorProd k r := by
  unfold anchorProd
  apply Finset.prod_pos
  intro p hp
  exact pow_pos (Finset.mem_filter.mp hp).2.pos _

theorem anchorG_ge_sq (k r : ℕ) (hr:r<k) : k^2≤anchorG k r := by
  have h := anchorD_ge k r hr
  have hP := anchorProd_pos k r
  unfold anchorG
  calc
    _ ≤ anchorD k r^2 := Nat.pow_le_pow_left h _
    _ ≤ _ := by nlinarith

theorem anchor_square_power (k r p u : ℕ) (hr:r<k) (hp:p.Prime) :
    p^(2*(anchorD k r).factorization p)∣anchorG k r*u := by
  have hD : 0<anchorD k r := (by omega : 0<k).trans_le (anchorD_ge k r hr)
  have hd : p^((anchorD k r).factorization p)∣anchorD k r :=
    (hp.pow_dvd_iff_le_factorization hD.ne').2 le_rfl
  have hs := pow_dvd_pow_of_dvd hd 2
  rw [←pow_mul,mul_comm ((anchorD k r).factorization p) 2] at hs
  exact hs.trans ((dvd_mul_right _ _).trans (dvd_mul_right _ _))

theorem anchor_small_power (k r p u : ℕ) (hr:r<k) (hp:p.Prime) (hpr:p≤r) :
    p^(Nat.log p k+2*(anchorD k r).factorization p)∣anchorG k r*u := by
  have hD : 0<anchorD k r := (by omega : 0<k).trans_le (anchorD_ge k r hr)
  have hd : p^((anchorD k r).factorization p)∣anchorD k r :=
    (hp.pow_dvd_iff_le_factorization hD.ne').2 le_rfl
  have hs := pow_dvd_pow_of_dvd hd 2
  rw [←pow_mul,mul_comm ((anchorD k r).factorization p) 2] at hs
  have hm : p∈(range (r+1)).filter Nat.Prime := by simp [hp,hpr]
  have hprod : p^(Nat.log p k)∣anchorProd k r := Finset.dvd_prod_of_mem _ hm
  unfold anchorG
  rw [pow_add,mul_comm (p^Nat.log p k)]
  exact (mul_dvd_mul hs hprod).trans (dvd_mul_right _ _)

theorem large_prime_log (k r p : ℕ) (hr:k<r*r) (hpr:r<p) (hpk:p≤k) :
    Nat.log p k=1 := by
  rw [Nat.log_eq_one_iff']
  exact ⟨hpk,by nlinarith⟩

theorem inactive_large_positive (k r p : ℕ) (hr:r<k) (hp:p.Prime)
    (hA:Nat.log p k=1) (hpr:r<p) (hs:k%p≤r) :
    0<(anchorD k r).factorization p := by
  have h := low_complement k r p hr hp
  rw [hA] at h
  have hI : Ico 1 (1+1)={1} := by decide
  rw [hI] at h
  have hz : (({1}:Finset ℕ).filter (fun a=>r%p^a<k%p^a)).card=0 := by
    simpa [Nat.mod_eq_of_lt hpr] using hs
  rw [hz] at h
  exact (show 0<(k*(k-1).choose r).factorization p by omega)

theorem anchor_all_nonexceptional (k r u i : ℕ) (hk:2≤k) (hr:r<k) (hrsq:k<r*r)
    (hu:0<u) (hi:i<k) (hne:i≠r)
    (hactive:∀ p : ℕ, p.Prime → r < p → p ≤ k → r < k % p → (r+anchorG k r*u)%p < k%p) :
    (r+anchorG k r*u-i)∣(r+anchorG k r*u).choose k := by
  let V:=anchorG k r*u
  have hG := anchorG_ge_sq k r hr
  have hV : 0<V := Nat.mul_pos (by nlinarith) hu
  have hVG : anchorG k r≤V := by dsimp [V]; nlinarith
  have hn : k≤r+V := by nlinarith
  rw [←Nat.factorization_le_iff_dvd (by omega : r+V-i≠0) (Nat.choose_pos hn).ne']
  intro p
  by_cases hp:p.Prime
  · let A:=Nat.log p k
    have hbig:k<p^(A+1) := Nat.lt_pow_succ_log_self hp.one_lt k
    by_cases hpk:p≤k
    · by_cases hpr:p≤r
      · let h:=(anchorD k r).factorization p
        have hdiv:p^(A+2*h)∣V := anchor_small_power k r p u hr hp hpr
        by_cases hh:h=0
        · apply cover_from_all_low (r+V) k i p A hp hn hi hbig
          exact all_low_from_anchor_zero k r V p hr hp (pow_dvd_down p V A (A+2*h) (by omega) hdiv) hh
        · exact cover_anchor_positive k r V i p hr hi hn hne hp (by change 0<h; omega)
            (pow_dvd_down p V (A+h) (A+2*h) (by omega) hdiv)
      · have hA:A=1 := large_prime_log k r p hrsq (by omega) hpk
        by_cases hs:r<k%p
        · apply cover_from_all_low (r+V) k i p A hp hn hi hbig
          intro a ha1 ha2
          have ha:a=1 := by omega
          subst a
          simpa [V] using hactive p hp (by omega) hpk hs
        · let h:=(anchorD k r).factorization p
          have hh:0<h := inactive_large_positive k r p hr hp hA (by omega) (by omega)
          have hdiv:p^(2*h)∣V := anchor_square_power k r p u hr hp
          exact cover_anchor_positive k r V i p hr hi hn hne hp hh
            (pow_dvd_down p V (A+h) (2*h) (by omega) hdiv)
    · have hA:A=0 := by dsimp [A]; exact Nat.log_eq_zero_iff.mpr (Or.inl (by omega))
      apply cover_from_all_low (r+V) k i p A hp hn hi hbig
      omega
  · rw [Nat.factorization_eq_zero_of_not_prime _ hp]
    exact Nat.zero_le _

#print axioms anchorD_ge
#print axioms anchorProd_pos
#print axioms anchorG_ge_sq
#print axioms anchor_square_power
#print axioms anchor_small_power
#print axioms large_prime_log
#print axioms inactive_large_positive
#print axioms anchor_all_nonexceptional


theorem anchor_exceptional (k r u : ℕ) (hk:2≤k) (hr:r<k) (hrsq:k<r*r) (hu:0<u) :
    ¬(anchorG k r*u)∣(r+anchorG k r*u).choose k := by
  let V:=anchorG k r*u
  have hG:=anchorG_ge_sq k r hr
  have hV:0<V := Nat.mul_pos (by nlinarith) hu
  have hn:k≤r+V := by dsimp [V]; nlinarith
  have hD:1<anchorD k r := (by omega : 1<k).trans_le (anchorD_ge k r hr)
  obtain ⟨p,hp,hpd⟩ := Nat.exists_prime_and_dvd (by omega : anchorD k r≠1)
  let A:=Nat.log p k
  let h:=(anchorD k r).factorization p
  have hh:0<h := (hp.dvd_iff_one_le_factorization (by omega : anchorD k r≠0)).1 hpd
  have hc := low_complement k r p hr hp
  change ((Ico 1 (A+1)).filter (fun a=>r%p^a<k%p^a)).card+h=A at hc
  have hpk:p≤k := (Nat.log_pos_iff.mp (by change 0<A; omega)).1
  have hb:A<V.factorization p := by
    by_cases hpr:p≤r
    · have hdiv:p^(A+2*h)∣V := anchor_small_power k r p u hr hp hpr
      have he := (hp.pow_dvd_iff_le_factorization hV.ne').1 hdiv
      omega
    · have hA:A=1 := large_prime_log k r p hrsq (by omega) hpk
      have hdiv:p^(2*h)∣V := anchor_square_power k r p u hr hp
      have he := (hp.pow_dvd_iff_le_factorization hV.ne').1 hdiv
      omega
  exact exceptional_failure k r V p hr hn hV hp hh hb

theorem anchor_exactly_one (k r u : ℕ) (hk:2≤k) (hr:r<k) (hrsq:k<r*r) (hu:0<u)
    (hactive:∀ p : ℕ, p.Prime → r < p → p ≤ k → r < k % p → (r+anchorG k r*u)%p < k%p) :
    2*k≤r+anchorG k r*u ∧ ∀ i < k, ((r+anchorG k r*u-i)∣(r+anchorG k r*u).choose k) ↔ i≠r := by
  have hG := anchorG_ge_sq k r hr
  constructor
  · nlinarith
  · intro i hi
    constructor
    · intro hd h
      subst i
      have he := anchor_exceptional k r u hk hr hrsq hu
      apply he
      simpa using hd
    · intro hne
      exact anchor_all_nonexceptional k r u i hk hr hrsq hu hi hne hactive

#print axioms anchor_exceptional
#print axioms anchor_exactly_one

end Anchor


namespace Anchor
open Finset
open scoped BigOperators

def activePrimes (k r : ℕ) : Finset ℕ :=
  (range (k+1)).filter (fun p=>p.Prime ∧ r<p ∧ r<k%p)

theorem mem_activePrimes (k r p : ℕ) :
    p∈activePrimes k r ↔ p.Prime ∧ r<p ∧ p≤k ∧ r<k%p := by
  simp only [activePrimes,mem_filter,mem_range]
  constructor
  · rintro ⟨h1,h2,h3,h4⟩
    exact ⟨h2,h3,by omega,h4⟩
  · rintro ⟨h1,h2,h3,h4⟩
    exact ⟨by omega,h1,h2,h4⟩

def boxProd (k r M : ℕ) (hM:1≤M) : ℕ :=
  ∏p∈activePrimes k r,Multifold.ceilingBoxes p (Multifold.foldCount p r (k%p:ℕ) M hM) (Multifold.foldWidth r (k%p:ℕ))

theorem finite_construction (k r M : ℕ) (hk:2≤k) (hr:r<k) (hrsq:k<r*r) (hM:1≤M) :
    ∃n : ℕ, 2*k≤n ∧ n≤anchorG k r*boxProd k r M hM+r ∧
      ∀ i < k, ((n-i)∣n.choose k) ↔ i≠r := by
  classical
  let P:=activePrimes k r
  have hmem (q : P) := (mem_activePrimes k r q.val).mp q.property
  let p : P→ℤ := fun q=>q.val
  let s : P→ℤ := fun q=>(k%q.val:ℕ)
  have hs : ∀q,r<s q := by
    intro q
    dsimp [s]
    exact_mod_cast (hmem q).2.2.2
  have hsp : ∀q,s q<p q := by
    intro q
    dsimp [s,p]
    exact_mod_cast (Nat.mod_lt k (hmem q).1.pos)
  obtain ⟨u,hu,hub,hgood⟩ := Multifold.simultaneous_exact_boxes (P:=P) (anchorG k r) r p s M hM (by positivity) hs hsp
  have hb:u≤boxProd k r M hM := by
    let F : ℕ→ℕ := fun q=>Multifold.ceilingBoxes q (Multifold.foldCount q r (k%q:ℕ) M hM) (Multifold.foldWidth r (k%q:ℕ))
    have h' : u≤∏ q : P,F q.val := hub
    rw [Finset.prod_coe_sort] at h'
    exact h'
  have ha : ∀ q : ℕ, q.Prime → r < q → q ≤ k → r < k % q → (r+anchorG k r*u)%q < k%q := by
    intro q hq hqr hqk hqs
    let x:P:=⟨q,(mem_activePrimes k r q).mpr ⟨hq,hqr,hqk,hqs⟩⟩
    have hh:=hgood x
    dsimp [x,p,s] at hh
    exact_mod_cast hh
  obtain ⟨hsize,hdiv⟩ := anchor_exactly_one k r u hk hr hrsq hu ha
  refine ⟨r+anchorG k r*u,hsize,?_,hdiv⟩
  nlinarith

#print axioms mem_activePrimes
#print axioms finite_construction


def allButOne (k n : ℕ) : Prop :=
    2*k≤n ∧ ∃! i : ℕ, i<k ∧ ¬((n-i)∣n.choose k)

theorem finite_minimum_bound (k r M : ℕ) (hk:2≤k) (hr:r<k) (hrsq:k<r*r) (hM:1≤M) :
    ∃n, allButOne k n ∧ n≤anchorG k r*boxProd k r M hM+r ∧
      ∀ m,allButOne k m→n≤m := by
  classical
  obtain ⟨n,hn,hbound,hdiv⟩ := finite_construction k r M hk hr hrsq hM
  have hvalid : allButOne k n := by
    refine ⟨hn,⟨r,⟨hr,?_⟩,?_⟩⟩
    · intro hd
      exact ((hdiv r hr).mp hd) rfl
    · intro i hi
      by_contra hh
      exact hi.2 ((hdiv i hi.1).mpr hh)
  have hex : ∃n,allButOne k n := ⟨n,hvalid⟩
  exact ⟨Nat.find hex,Nat.find_spec hex,(Nat.find_min' hex hvalid).trans hbound,
    fun m hm=>Nat.find_min' hex hm⟩

#print axioms finite_minimum_bound

end Anchor
