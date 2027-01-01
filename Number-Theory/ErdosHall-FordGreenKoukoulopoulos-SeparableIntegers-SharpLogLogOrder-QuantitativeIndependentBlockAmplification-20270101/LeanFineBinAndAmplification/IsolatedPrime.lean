import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic
open Finset
namespace ErdosHall
/-- Literal interlocking, equivalent to checking consecutive nontrivial divisors:
if no opposite divisor lies between a pair, some consecutive subpair also fails. -/
def Interlock (m n:ℕ) : Prop :=
  (∀ a b:ℕ, 1<a → a<b → a∣m → b∣m → ∃ c:ℕ,a<c ∧ c<b ∧ c∣n) ∧
  (∀ a b:ℕ, 1<a → a<b → a∣n → b∣n → ∃ c:ℕ,a<c ∧ c<b ∧ c∣m)
def Smooth (A d:ℕ):Prop := ∀ p:ℕ,p.Prime→p∣d→p≤A
theorem smooth_dvd {A d e:ℕ} (h:Smooth A d) (he:e∣d):Smooth A e :=
  fun p hp hd=>h p hp (hd.trans he)
theorem prime_factor_of_large (d:ℕ) (h:1<d) : ∃ p:ℕ,p.Prime ∧ p∣d :=
  ⟨d.minFac,Nat.minFac_prime (by omega),Nat.minFac_dvd d⟩
theorem smooth_two_above (A d:ℕ) (hA:1<A) (hd:A^2<d) (hs:Smooth A d) :
    ∃ x y:ℕ, A<x ∧ x<y ∧ y≤A^3 ∧ x∣d ∧ y∣d := by
  let P := fun x:ℕ=>A<x ∧ x∣d
  have hP : ∃ x,P x := ⟨d,by dsimp[P]; exact ⟨by nlinarith,dvd_rfl⟩⟩
  let x := Nat.find hP
  have hx : A<x ∧ x∣d := Nat.find_spec hP
  have hx1:1<x := by omega
  obtain ⟨r,hr,hrd⟩ := prime_factor_of_large x hx1
  have hrA := hs r hr (hrd.trans hx.2)
  obtain ⟨z,hz⟩ := hrd
  have hzpos:0<z := by
    by_contra! H
    have hz0:z=0 := by omega
    simp [hz0] at hz
    omega
  have hzx:z<x := by nlinarith [hr.two_le]
  have hzd:z∣d := (show z∣x by rw [hz]; exact dvd_mul_left _ _).trans hx.2
  have hzA:z≤A := by
    by_contra! H
    have H' : P z := ⟨H,hzd⟩
    exact not_lt_of_ge (Nat.find_min' hP H') hzx
  have hxA:x≤A^2 := by rw [hz,pow_two]; exact Nat.mul_le_mul hrA hzA
  obtain ⟨e,he⟩ := hx.2
  have he1:1<e := by
    by_contra! H
    nlinarith
  obtain ⟨q,hq,hqe⟩ := prime_factor_of_large e he1
  have hed:e∣d := by rw [he]; exact dvd_mul_left _ _
  have hqA := hs q hq (hqe.trans hed)
  refine ⟨x,x*q,hx.1,by nlinarith [hq.two_le],?_,hx.2,?_⟩
  · rw [pow_succ]
    exact Nat.mul_le_mul hxA hqA
  · rw [he]
    exact Nat.mul_dvd_mul_left x hqe
theorem low_divisor_blocks (A p B d:ℕ)
    (hA:0<A) (hp:p.Prime) (hB:0<B)
    (hlarge:∀ q:ℕ,q.Prime→q∣B→p^3<q)
    (hd:d∣A*p*B) (hdBound:d≤p^3) :
    d∣A ∨ ∃ a:ℕ,a∣A∧d=p*a := by
  have hdc : d.Coprime B := by
    by_contra H
    obtain ⟨q,hq,hqd,hqB⟩ := Nat.Prime.not_coprime_iff_dvd.1 H
    have hdpos : 0<d := Nat.pos_of_dvd_of_pos hd (Nat.mul_pos (Nat.mul_pos hA hp.pos) hB)
    exact not_lt_of_ge ((Nat.le_of_dvd hdpos hqd).trans hdBound) (hlarge q hq hqB)
  have hd' : d∣A*p := hdc.dvd_of_dvd_mul_right hd
  by_cases H:p∣d
  · right
    obtain ⟨a,ha⟩ := H
    have hda : p*a∣p*A := by simpa [ha,mul_comm] using hd'
    have haA : a∣A := (Nat.mul_dvd_mul_iff_left hp.pos).1 hda
    exact ⟨a,haA,ha⟩
  · exact Or.inl ((hp.coprime_iff_not_dvd.2 H).symm.dvd_of_dvd_mul_right hd')
theorem isolated_gaps (A p B:ℕ)
    (hA:1<A) (hp:p.Prime) (hB:0<B) (hsep:A^3<p)
    (hlarge:∀ q:ℕ,q.Prime→q∣B→p^3<q) :
    (∀ d:ℕ,d∣A*p*B→A<d→d<p→False) ∧
    (∀ d:ℕ,d∣A*p*B→p*A<d→d<p^3→False) := by
  have hAp:A<p := (show A≤A^3 by simpa using Nat.pow_le_pow_right (by omega : 0<A) (show 1≤3 by decide)).trans_lt hsep
  have hpp:p≤p^3 := by simpa using Nat.pow_le_pow_right hp.pos (show 1≤3 by decide)
  have hn:0<A*p*B := Nat.mul_pos (Nat.mul_pos (by omega) hp.pos) hB
  constructor
  · intro d hd hAd hdp
    rcases low_divisor_blocks A p B d (by omega) hp hB hlarge hd (hdp.le.trans hpp) with H|⟨a,ha,he⟩
    · exact not_lt_of_ge (Nat.le_of_dvd (by omega) H) hAd
    · have ha0:0<a := Nat.pos_of_dvd_of_pos ha (by omega)
      nlinarith
  · intro d hd hAd hdp
    rcases low_divisor_blocks A p B d (by omega) hp hB hlarge hd hdp.le with H|⟨a,ha,he⟩
    · have hle:=Nat.le_of_dvd (by omega : 0<A) H
      nlinarith [hp.two_le]
    · have hle:=Nat.le_of_dvd (by omega : 0<A) ha
      nlinarith
theorem no_two_in_gap (m n a b x y:ℕ) (h:Interlock m n)
    (hgap:∀ d:ℕ,d∣n→a<d→d<b→False)
    (hx1:1<x) (hax:a<x) (hxy:x<y) (hyb:y<b) (hxd:x∣m) (hyd:y∣m) : False := by
  obtain ⟨c,hxc,hcy,hcd⟩ := h.1 x y hx1 hxy hxd hyd
  exact hgap c hcd (hax.trans hxc) (hcy.trans hyb)
theorem isolated_prime_square_obstruction (A p B m z:ℕ)
    (hA:1<A) (hp:p.Prime) (hB:0<B) (hsquare:m=z*z)
    (hsep:A^3<p)
    (hlarge:∀ q:ℕ,q.Prime→q∣B→p^3<q)
    (hdiv:∃ u v:ℕ,1<u ∧ u<v ∧ u∣A ∧ v∣A) :
    ¬Interlock m (A*p*B) := by
  intro h
  have hAp:A<p := (show A≤A^3 by simpa using Nat.pow_le_pow_right (by omega : 0<A) (show 1≤3 by decide)).trans_lt hsep
  have hA2:A^2<p := (Nat.pow_le_pow_right (by omega : 0<A) (show 2≤3 by decide)).trans_lt hsep
  have hpn:0<p:=hp.pos
  have hn:0<A*p*B := Nat.mul_pos (Nat.mul_pos (by omega) hp.pos) hB
  obtain ⟨gap1,gap2⟩ := isolated_gaps A p B hA hp hB hsep hlarge
  have hAd : A∣A*p*B := dvd_trans (dvd_mul_right A p) (dvd_mul_right (A*p) B)
  have hpd : p∣A*p*B := dvd_trans (dvd_mul_left p A) (dvd_mul_right (A*p) B)
  obtain ⟨u,v,hu,huv,hud,hvd⟩ := hdiv
  obtain ⟨b,hub,hbv,hbm⟩ := h.2 u v hu huv (hud.trans hAd) (hvd.trans hAd)
  have hb1:1<b := hu.trans hub
  obtain ⟨r,hr,hrb⟩ := prime_factor_of_large b hb1
  have hrm:=hrb.trans hbm
  have hrA:r≤A := (Nat.le_of_dvd (by omega : 0<b) hrb).trans (hbv.le.trans (Nat.le_of_dvd (by omega : 0<A) hvd))
  have hSmoothBound : ∀ d:ℕ,d∣m→Smooth A d→d≤A^2 := by
    intro d hdm hs
    by_contra! hd
    obtain ⟨x,y,hax,hxy,hy3,hxd,hyd⟩ := smooth_two_above A d hA hd hs
    exact no_two_in_gap m _ A p x y h gap1 (by omega) hax hxy (hy3.trans_lt hsep)
      (hxd.trans hdm) (hyd.trans hdm)
  let a := A.minFac
  have haPrime : a.Prime := Nat.minFac_prime (by omega)
  have haA: a∣A := Nat.minFac_dvd A
  have haLe:a≤A := Nat.minFac_le (by omega)
  have ha2:2≤a := haPrime.two_le
  have hpa:p*a∣A*p*B := by
    have H := Nat.mul_dvd_mul_left p haA
    exact (show p*a∣A*p by simpa [mul_comm] using H).trans (dvd_mul_right _ _)
  obtain ⟨d,hpd',hdpa,hdm⟩ := h.2 p (p*a) hp.one_lt (by nlinarith) hpd hpa
  have hdnotSmooth : ¬Smooth A d := fun H=>not_lt_of_ge ((hSmoothBound d hdm H).trans hA2.le) hpd'
  unfold Smooth at hdnotSmooth
  push Not at hdnotSmooth
  obtain ⟨q,hq,hqd,hqA⟩ := hdnotSmooth
  have hqm:q∣m := hqd.trans hdm
  have hqUpper:q<p*A := (Nat.le_of_dvd (by omega : 0<d) hqd).trans_lt (hdpa.trans_le (Nat.mul_le_mul_left p haLe))
  have hrq:r≠q := by omega
  have hqr:q*r∣m := (Nat.coprime_primes hq hr |>.2 hrq.symm).mul_dvd_of_dvd_of_dvd hqm hrm
  have hqLower:p≤q*A := by
    by_cases H:q<p
    · by_contra! hbad
      have hqrp:q*r<p := (Nat.mul_le_mul_left q hrA).trans_lt hbad
      exact no_two_in_gap m _ A p q (q*r) h gap1 (by omega) hqA (by nlinarith [hr.two_le]) hqrp hqm hqr
    · have hle:p≤q := le_of_not_gt H
      nlinarith
  have hqz:q∣z := hq.dvd_mul.mp (hsquare ▸ hqm) |>.elim id id
  have hq2:q^2∣m := by
    rw [hsquare,pow_two]
    exact Nat.mul_dvd_mul hqz hqz
  have hrq2:r*q^2∣m := ((Nat.coprime_primes hr hq).2 hrq |>.pow_right 2).mul_dvd_of_dvd_of_dvd hrm hq2
  have hq2Lower:p*A<q^2 := by
    by_contra! H
    have h1 : (q*A)^2≤(p*A)*A^2 := by
      rw [mul_pow]
      exact Nat.mul_le_mul_right (A^2) H
    have h2 : p^2≤(q*A)^2 := Nat.pow_le_pow_left hqLower 2
    have h3 : (p*A)*A^2<p^2 := by
      rw [show p*A*A^2=p*A^3 by ring,pow_two]
      exact Nat.mul_lt_mul_of_pos_left hsep hpn
    omega
  have hq2Upper:q^2<(p*A)^2 := Nat.pow_lt_pow_left hqUpper (by norm_num)
  have hrq2Upper:r*q^2<p^3 := by
    have h1 : r*q^2≤A*q^2 := Nat.mul_le_mul_right _ hrA
    have h2 : A*q^2<A*(p*A)^2 := Nat.mul_lt_mul_of_pos_left hq2Upper (by omega)
    have h3 : A*(p*A)^2<p^3 := by
      rw [show A*(p*A)^2=p^2*A^3 by ring,show p^3=p^2*p by ring]
      exact Nat.mul_lt_mul_of_pos_left hsep (by positivity)
    exact h1.trans_lt (h2.trans h3)
  exact no_two_in_gap m _ (p*A) (p^3) (q^2) (r*q^2) h gap2
    (by nlinarith [hq.two_le]) hq2Lower (by nlinarith [hr.two_le,hq.two_le]) hrq2Upper hq2 hrq2
theorem two_nontrivial_divisors (A:ℕ) (hA:0<A) (hc:3≤A.divisors.card) :
    ∃ u v:ℕ,1<u ∧ u<v ∧ u∣A ∧ v∣A := by
  have h1 : 1∈A.divisors := Nat.one_mem_divisors.2 hA.ne'
  have h : 1<(A.divisors.erase 1).card := by rw [card_erase_of_mem h1]; omega
  obtain ⟨u,hu,v,hv,hne⟩ := one_lt_card.1 h
  have hu' := mem_erase.1 hu
  have hv' := mem_erase.1 hv
  have hu0 := Nat.pos_of_mem_divisors hu'.2
  have hv0 := Nat.pos_of_mem_divisors hv'.2
  rcases lt_or_gt_of_ne hne with H|H
  · exact ⟨u,v,by omega,H,Nat.dvd_of_mem_divisors hu'.2,Nat.dvd_of_mem_divisors hv'.2⟩
  · exact ⟨v,u,by omega,H,Nat.dvd_of_mem_divisors hv'.2,Nat.dvd_of_mem_divisors hu'.2⟩
theorem isolated_prime_no_square_partner (A p B:ℕ)
    (hA:0<A) (hc:3≤A.divisors.card) (hp:p.Prime) (hB:0<B) (hsep:A^3<p)
    (hlarge:∀ q:ℕ,q.Prime→q∣B→p^3<q) :
    ∀ m:ℕ, IsSquare m → ¬Interlock m (A*p*B) := by
  have H := two_nontrivial_divisors A hA hc
  have hA1:1<A := by
    obtain ⟨u,v,hu,huv,hud,hvd⟩ := H
    have := Nat.le_of_dvd hA hud
    omega
  intro m hm
  obtain ⟨z,rfl⟩ := hm
  exact isolated_prime_square_obstruction A p B (z*z) z hA1 hp hB rfl hsep hlarge H
def ConsecutiveInterlock (m n : ℕ) : Prop :=
  (∀ a b : ℕ, 1 < a → a < b → a∣m → b∣m →
    (∀ d : ℕ, a < d → d < b → ¬d∣m) → ∃ c : ℕ,a < c ∧ c < b ∧ c∣n) ∧
  (∀ a b : ℕ, 1 < a → a < b → a∣n → b∣n →
    (∀ d : ℕ, a < d → d < b → ¬d∣n) → ∃ c : ℕ,a < c ∧ c < b ∧ c∣m)
theorem interlock_iff_consecutive (m n : ℕ) :
    Interlock m n ↔ ConsecutiveInterlock m n := by
  constructor
  · intro H
    exact ⟨fun a b ha hab had hbd _ => H.1 a b ha hab had hbd,
      fun a b ha hab had hbd _ => H.2 a b ha hab had hbd⟩
  · intro H
    have hhelper : ∀ x y : ℕ,
        (∀ a b : ℕ,1 < a → a < b → a∣x → b∣x →
          (∀ d : ℕ,a < d → d < b → ¬d∣x) → ∃ c : ℕ,a < c ∧ c < b ∧ c∣y) →
        (∀ a b : ℕ,1 < a → a < b → a∣x → b∣x → ∃ c : ℕ,a < c ∧ c < b ∧ c∣y) := by
      intro x y H a b ha hab had hbd
      let P := fun d : ℕ => a < d ∧ d∣x
      have hP : ∃ d,P d := ⟨b,hab,hbd⟩
      let d := Nat.find hP
      have hd : a < d ∧ d∣x := Nat.find_spec hP
      have hdb : d≤b := Nat.find_min' hP ⟨hab,hbd⟩
      have hcon : ∀ e : ℕ,a < e → e < d → ¬e∣x := by
        intro e hae hed hex
        exact not_lt_of_ge (Nat.find_min' hP ⟨hae,hex⟩) hed
      obtain ⟨c,hac,hcd,hcy⟩ := H a d ha hd.1 had hd.2 hcon
      exact ⟨c,hac,hcd.trans_le hdb,hcy⟩
    exact ⟨hhelper m n H.1,hhelper n m H.2⟩
end ErdosHall

#print axioms ErdosHall.Interlock
#print axioms ErdosHall.Smooth
#print axioms ErdosHall.smooth_dvd
#print axioms ErdosHall.prime_factor_of_large
#print axioms ErdosHall.smooth_two_above
#print axioms ErdosHall.low_divisor_blocks
#print axioms ErdosHall.isolated_gaps
#print axioms ErdosHall.no_two_in_gap
#print axioms ErdosHall.isolated_prime_square_obstruction
#print axioms ErdosHall.two_nontrivial_divisors
#print axioms ErdosHall.isolated_prime_no_square_partner
#print axioms ErdosHall.ConsecutiveInterlock
#print axioms ErdosHall.interlock_iff_consecutive
