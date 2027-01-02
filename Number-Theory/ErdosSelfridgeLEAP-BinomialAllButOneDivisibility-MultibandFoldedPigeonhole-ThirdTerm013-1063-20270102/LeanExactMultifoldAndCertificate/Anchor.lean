import Mathlib.Data.Nat.Choose.Factorization
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Push

namespace Anchor
open Finset

theorem carry_mod_iff (n k q : ℕ) (hkn:k≤n) (hq:0<q) :
    q≤k%q+(n-k)%q ↔ n%q<k%q := by
  have h0 := Nat.mod_lt k hq
  have h1 := Nat.mod_lt (n-k) hq
  have h := Nat.add_mod_eq_sub (a:=k) (b:=n-k) (c:=q)
  rw [show k+(n-k)=n by omega] at h
  split at h <;> omega

theorem choose_carries (n k p b : ℕ) (hp:p.Prime) (hkn:k≤n) (hnb:Nat.log p n<b) :
    (n.choose k).factorization p = ((Ico 1 b).filter (fun a=>n%p^a<k%p^a)).card := by
  rw [Nat.factorization_choose hp hkn hnb]
  congr 1
  ext a
  simp only [mem_filter]
  exact and_congr_right (fun _=>carry_mod_iff n k (p^a) hkn (pow_pos hp.pos _))

theorem high_carry (n k i q : ℕ) (hkn:k≤n) (hi:i<k) (hq:k<q)
    (hd:q∣n-i) : n%q<k%q := by
  have he : n=(n-i)+i := by omega
  nth_rewrite 1 [he]
  rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd hd,zero_add,Nat.mod_eq_of_lt (hi.trans hq),Nat.mod_eq_of_lt hq]
  simpa [Nat.mod_eq_of_lt (hi.trans hq)] using hi

theorem valuation_cover (n k i p b A : ℕ) (hp:p.Prime) (hkn:k≤n) (hi:i<k)
    (hnb:Nat.log p n<b) (hpow:n<p^b)
    (hlarge:∀a,A<a→k<p^a)
    (hlow:((Ico 1 b).filter (fun a=>p^a∣n-i ∧ a≤A)).card≤
      ((Ico 1 b).filter (fun a=>n%p^a<k%p^a ∧ a≤A)).card) :
    (n-i).factorization p≤(n.choose k).factorization p := by
  rw [choose_carries n k p b hp hkn hnb,
    Nat.factorization_eq_card_pow_dvd_of_lt hp (by omega : 0<n-i) (by omega : n-i<p^b)]
  let D := (Ico 1 b).filter (fun a=>p^a∣n-i)
  let C := (Ico 1 b).filter (fun a=>n%p^a<k%p^a)
  have hD : (D.filter (·≤A)).card + (D.filter (fun a=>¬a≤A)).card = D.card :=
    Finset.card_filter_add_card_filter_not _
  have hC : (C.filter (·≤A)).card + (C.filter (fun a=>¬a≤A)).card = C.card :=
    Finset.card_filter_add_card_filter_not _
  have hhi : (D.filter (fun a=>¬a≤A)).card≤(C.filter (fun a=>¬a≤A)).card := by
    apply Finset.card_le_card
    intro a ha
    simp only [D, C, Finset.mem_filter] at ha ⊢
    exact ⟨⟨ha.1.1,high_carry n k i (p^a) hkn hi (hlarge a (by omega)) ha.1.2⟩,ha.2⟩
  have hlow' : (D.filter (·≤A)).card≤(C.filter (·≤A)).card := by
    simpa [D,C,Finset.filter_filter] using hlow
  change D.card≤C.card
  omega

#print axioms carry_mod_iff
#print axioms choose_carries
#print axioms high_carry
#print axioms valuation_cover

theorem anchor_factor (k r p b : ℕ) (hr:r<k) (hp:p.Prime) (hnb:Nat.log p k<b) (hpow:k<p^b) :
    (k*(k-1).choose r).factorization p =
      ((Ico 1 b).filter (fun a=>k%p^a≤r%p^a)).card := by
  have hD : k*(k-1).choose r=(r+1)*k.choose (r+1) := by
    have h := Nat.add_one_mul_choose_eq (k-1) r
    rw [show k-1+1=k by omega,mul_comm (k.choose (r+1))] at h
    exact h
  rw [hD,Nat.factorization_mul (by omega : r+1≠0) (Nat.choose_pos (by omega : r+1≤k)).ne',
    Finsupp.add_apply,choose_carries k (r+1) p b hp (by omega) hnb,
    Nat.factorization_eq_card_pow_dvd_of_lt hp (by omega : 0<r+1) (by omega : r+1<p^b)]
  let D := (Ico 1 b).filter (fun a=>p^a∣r+1)
  let C := (Ico 1 b).filter (fun a=>k%p^a<(r+1)%p^a)
  let A := (Ico 1 b).filter (fun a=>k%p^a≤r%p^a)
  have hm (a : ℕ) : (p^a∣r+1 ∨ k%p^a<(r+1)%p^a) ↔ k%p^a≤r%p^a := by
    let q:=p^a
    have hq : 0<q := pow_pos hp.pos _
    have h0:= Nat.mod_lt k hq
    have h1:= Nat.mod_lt r hq
    have h2:= Nat.add_mod_eq_sub (a:=r) (b:=1) (c:=q)
    change q∣r+1 ∨ k%q<(r+1)%q ↔ k%q≤r%q
    rw [Nat.dvd_iff_mod_eq_zero]
    by_cases hh:q=1
    · simp only [hh,Nat.mod_one,zero_le,eq_self,true_or]
    · rw [Nat.mod_eq_of_lt (by omega : 1<q)] at h2
      split at h2 <;> omega
  have hu : D∪C=A := by
    ext a
    simp only [D,C,A,mem_union,mem_filter]
    constructor
    · intro h
      rcases h with h|h
      · exact ⟨h.1,(hm a).mp (Or.inl h.2)⟩
      · exact ⟨h.1,(hm a).mp (Or.inr h.2)⟩
    · intro h
      rcases (hm a).mpr h.2 with hd|hc
      · exact Or.inl ⟨h.1,hd⟩
      · exact Or.inr ⟨h.1,hc⟩
  have hd : Disjoint D C := by
    rw [Finset.disjoint_left]
    intro a ha hb
    simp only [D,C,mem_filter] at ha hb
    have he:=Nat.mod_eq_zero_of_dvd ha.2
    rw [he] at hb
    exact Nat.not_lt_zero _ hb.2
  change D.card+C.card=A.card
  rw [←Finset.card_union_of_disjoint hd,hu]

#print axioms anchor_factor

end Anchor
