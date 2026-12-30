import Mathlib.Tactic
import Mathlib.Data.Nat.Prime.Basic

namespace GabaArithmetic
open Finset

def CandidateData (p d t u : ℕ) : Prop :=
  0<t ∧ t<2*p ∧ t%p≠0 ∧ 0<u ∧ 0<d ∧
  u*u*d+t*t=4*p*p ∧
  ((-(d:ℤ))%4=0 ∨ (-(d:ℤ))%4=1) ∧
  ((t:ℤ)-(u:ℤ)*((-(d:ℤ))%4))%2=0 ∧
  Nat.gcd u (((t:ℤ)-(u:ℤ)*((-(d:ℤ))%4))/2).natAbs=1 ∧ d%p≠0

instance (p d t u : ℕ) : Decidable (CandidateData p d t u) := by unfold CandidateData; infer_instance

def Candidate (p d : ℕ) : Prop := ∃ t u : ℕ, CandidateData p d t u

def BoundedCandidate (p d : ℕ) : Prop :=
  ∃ t u : Fin (2*p), CandidateData p d t.val u.val

instance (p d : ℕ) : Decidable (BoundedCandidate p d) := by unfold BoundedCandidate; infer_instance

theorem candidate_bounds {p d t u : ℕ} (h : CandidateData p d t u) :
    u<2*p ∧ d<4*p*p := by
  rcases h with ⟨ht,htp,_,hu,hd,he,_,_,_,_⟩
  have hu2 : u≤u*u := by nlinarith
  have hu2' : u*u≤u*u*d := by nlinarith
  have hd' : d≤u*u*d := by nlinarith
  have ht2 : 0<t*t := by positivity
  refine ⟨?_,by omega⟩
  by_contra! hup
  have hh := Nat.mul_self_le_mul_self hup
  nlinarith

theorem candidate_iff_bounded (p d : ℕ) : Candidate p d ↔ BoundedCandidate p d := by
  constructor
  · rintro ⟨t,u,h⟩
    exact ⟨⟨t,h.2.1⟩,⟨u,(candidate_bounds h).1⟩,h⟩
  · rintro ⟨t,u,h⟩
    exact ⟨t.val,u.val,h⟩

def list2 : Finset ℕ := {15,7}
def list3 : Finset ℕ := {35,32,20,11,8}
def list5 : Finset ℕ := {99,96,91,84,64,51,36,24,19,16,11,4}

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bounded2 : ∀ d : Fin (4*2*2), BoundedCandidate 2 d.val ↔ d.val∈list2 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bounded3 : ∀ d : Fin (4*3*3), BoundedCandidate 3 d.val ↔ d.val∈list3 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bounded5 : ∀ d : Fin (4*5*5), BoundedCandidate 5 d.val ↔ d.val∈list5 := by decide

theorem candidate2 (d : ℕ) : Candidate 2 d ↔ d∈list2 := by
  constructor
  · rintro ⟨t,u,h⟩
    exact (bounded2 ⟨d,(candidate_bounds h).2⟩).mp ((candidate_iff_bounded 2 d).mp ⟨t,u,h⟩)
  · intro hd
    have hb : d<4*2*2 := by simp [list2] at hd; omega
    exact (candidate_iff_bounded 2 d).mpr ((bounded2 ⟨d,hb⟩).mpr hd)

theorem candidate3 (d : ℕ) : Candidate 3 d ↔ d∈list3 := by
  constructor
  · rintro ⟨t,u,h⟩
    exact (bounded3 ⟨d,(candidate_bounds h).2⟩).mp ((candidate_iff_bounded 3 d).mp ⟨t,u,h⟩)
  · intro hd
    have hb : d<4*3*3 := by simp [list3] at hd; omega
    exact (candidate_iff_bounded 3 d).mpr ((bounded3 ⟨d,hb⟩).mpr hd)

theorem candidate5 (d : ℕ) : Candidate 5 d ↔ d∈list5 := by
  constructor
  · rintro ⟨t,u,h⟩
    exact (bounded5 ⟨d,(candidate_bounds h).2⟩).mp ((candidate_iff_bounded 5 d).mp ⟨t,u,h⟩)
  · intro hd
    have hb : d<4*5*5 := by simp [list5] at hd; omega
    exact (candidate_iff_bounded 5 d).mpr ((bounded5 ⟨d,hb⟩).mpr hd)

def StrictFormData (d a b c : ℕ) : Prop :=
  0<b ∧ b<a ∧ a<c ∧ Nat.gcd (Nat.gcd a b) c=1 ∧ 4*a*c=d+b*b

instance (d a b c : ℕ) : Decidable (StrictFormData d a b c) := by unfold StrictFormData; infer_instance

def StrictForm (d : ℕ) : Prop := ∃ a b c : ℕ, StrictFormData d a b c

def SmallStrictForm (d : ℕ) : Prop :=
  ∃ a b : Fin 6, StrictFormData d a.val b.val ((d+b.val*b.val)/(4*a.val))

instance (d : ℕ) : Decidable (SmallStrictForm d) := by unfold SmallStrictForm; infer_instance

theorem strictForm_bound {d a b c : ℕ} (h : StrictFormData d a b c) :
    3*a*a<d := by
  obtain ⟨hb,hba,hac,_,he⟩ := h
  have hb2 := Nat.mul_self_lt_mul_self hba
  have ha : 0<a := by omega
  have hc2 : a*a<a*c := Nat.mul_lt_mul_of_pos_left hac ha
  nlinarith

theorem strictForm_iff_small (d : ℕ) (hd : d<100) : StrictForm d ↔ SmallStrictForm d := by
  constructor
  · rintro ⟨a,b,c,h⟩
    have hba : b<a := h.2.1
    have ha : 0<a := by omega
    have hbound := strictForm_bound h
    have ha6 : a<6 := by
      by_contra! hh
      have hs := Nat.mul_self_le_mul_self hh
      nlinarith
    have hb6 : b<6 := by omega
    have hc : (d+b*b)/(4*a)=c := by
      rw [← h.2.2.2.2,Nat.mul_div_cancel_left _ (by positivity)]
    exact ⟨⟨a,ha6⟩,⟨b,hb6⟩,by simpa [hc] using h⟩
  · rintro ⟨a,b,h⟩
    exact ⟨a.val,b.val,_,h⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_small_forms : ∀ d : Fin 100,
    d.val∈list2 ∪ list3 ∪ list5 → ¬SmallStrictForm d.val := by decide

theorem no_small_prime_strict {p d : ℕ} (hp : p=2 ∨ p=3 ∨ p=5)
    (hc : Candidate p d) : ¬StrictForm d := by
  have hmem : d∈list2 ∪ list3 ∪ list5 := by
    rcases hp with rfl|rfl|rfl
    · exact mem_union.mpr (Or.inl (mem_union.mpr (Or.inl ((candidate2 d).mp hc))))
    · exact mem_union.mpr (Or.inl (mem_union.mpr (Or.inr ((candidate3 d).mp hc))))
    · exact mem_union.mpr (Or.inr ((candidate5 d).mp hc))
  have hd : d<100 := by simp [list2,list3,list5] at hmem; omega
  exact fun h => no_small_forms ⟨d,hd⟩ hmem ((strictForm_iff_small d hd).mp h)

structure Witness where
  p : ℕ
  t : ℕ
  d : ℕ
  a : ℕ
  b : ℕ
  c : ℕ
deriving DecidableEq

def witnesses : List Witness :=
  [⟨7,5,171,5,3,9⟩,⟨11,3,475,7,1,17⟩,⟨13,1,675,7,5,25⟩,
   ⟨17,2,1152,11,6,27⟩,⟨19,1,1443,11,3,33⟩,⟨23,1,2115,9,3,59⟩,
   ⟨29,1,3363,7,5,121⟩,⟨31,1,3843,9,3,107⟩,⟨37,1,5475,11,5,125⟩,
   ⟨41,1,6723,7,5,241⟩,⟨43,1,7395,7,5,265⟩,⟨47,1,8835,11,3,201⟩]

def witnessValid (w : Witness) : Prop :=
  CandidateData w.p w.d w.t 1 ∧ StrictFormData w.d w.a w.b w.c

instance (w : Witness) : Decidable (witnessValid w) := by unfold witnessValid; infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witnesses_valid : ∀ w∈witnesses,witnessValid w := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witnesses_cover_primes : ∀ p : Fin 53, Nat.Prime p.val → 7≤p.val →
    ∃ w∈witnesses,w.p=p.val := by decide

theorem small_excluded_prime_has_form (p : ℕ) (hp : Nat.Prime p) (h7 : 7≤p) (h53 : p<53) :
    ∃ d, Candidate p d ∧ StrictForm d := by
  obtain ⟨w,hw,hwp⟩ := witnesses_cover_primes ⟨p,h53⟩ hp h7
  obtain ⟨h1,h2⟩ := witnesses_valid w hw
  exact ⟨w.d,⟨w.t,1,by simpa [hwp] using h1⟩,⟨w.a,w.b,w.c,h2⟩⟩

theorem norm_rigidity (m d t u : ℤ) (hm : 1≤m) (hd : 0≤d) (hdm : d≤m) (hu : u≠0)
    (he : 4*d^2=t^2+(4*m^2-1)*u^2) :
    d=m ∧ (u=1 ∨ u= -1) ∧ (t=1 ∨ t= -1) := by
  have hu2 : 1≤u^2 := by
    rcases lt_or_gt_of_ne hu with h|h
    · have h' : u≤ -1 := by omega
      nlinarith
    · have h' : 1≤u := by omega
      nlinarith
  have hm2 : 1≤m^2 := by nlinarith
  have hprod := mul_le_mul_of_nonneg_left hu2 (show 0≤4*m^2-1 by omega)
  have hd2 : d^2≤m^2 := by nlinarith
  have hdm' : d=m := by
    by_contra hn
    have hlt : d<m := lt_of_le_of_ne hdm hn
    have hsq : d^2<m^2 := by nlinarith
    have hsq' : d^2+1≤m^2 := by omega
    nlinarith [sq_nonneg t]
  have hu2' : u^2=1 := by
    by_contra hne
    have hhu : 2≤u^2 := by omega
    have hmul := mul_le_mul_of_nonneg_left hhu (show 0≤4*m^2-1 by omega)
    rw [hdm'] at he
    nlinarith [sq_nonneg t]
  have ht2 : t^2=1 := by rw [hdm',hu2'] at he; nlinarith
  have hunit (x : ℤ) (hx : x^2=1) : x=1 ∨ x= -1 := by
    by_contra! hn
    have hh : x≤ -2 ∨ x=0 ∨ 2≤x := by omega
    rcases hh with hh|rfl|hh <;> nlinarith
  exact ⟨hdm',hunit u hu2',hunit t ht2⟩

theorem extremal_composite_form (p q : ℕ) (hp : 2≤p) (hq : p<q) :
    StrictFormData (4*(p*q)*(p*q)-1) (p*p) 1 (q*q) := by
  have hpp : 1<p*p := by nlinarith
  have hqq : p*p<q*q := Nat.mul_self_lt_mul_self hq
  have hprod : 1≤4*(p*q)*(p*q) := by
    have hh : 0<p*q := Nat.mul_pos (by omega) (by omega)
    exact Nat.succ_le_of_lt (Nat.mul_pos (Nat.mul_pos (by decide) hh) hh)
  refine ⟨by decide,hpp,hqq,by simp,?_⟩
  have he : 4*(p*p)*(q*q)=4*(p*q)*(p*q) := by ring
  omega

def traces (p : ℕ) : Finset ℕ := ((range (2*p)).erase 0).erase p

def discMag (p t : ℕ) : ℕ := 4*p*p-t*t

theorem traces_mem {p t : ℕ} : t∈traces p ↔ t≠p ∧ t≠0 ∧ t<2*p := by
  simp [traces,mem_erase,mem_range]

theorem traces_card (p : ℕ) (hp : 1≤p) : (traces p).card=2*p-2 := by
  unfold traces
  rw [card_erase_of_mem (by simp; omega),card_erase_of_mem (by simp; omega),card_range]
  omega

theorem discMag_injOn (p : ℕ) : Set.InjOn (discMag p) ↑(traces p) := by
  intro t ht s hs he
  have ht' := (traces_mem.mp ht).2.2
  have hs' := (traces_mem.mp hs).2.2
  have h1 := Nat.mul_self_lt_mul_self ht'
  have h2 := Nat.mul_self_lt_mul_self hs'
  rw [show 2*p*(2*p)=4*p*p by ring] at h1 h2
  have he' : t*t=s*s := by dsimp [discMag] at he; omega
  by_contra hn
  rcases lt_or_gt_of_ne hn with hn|hn
  · have hlt := Nat.mul_self_lt_mul_self hn; omega
  · have hlt := Nat.mul_self_lt_mul_self hn; omega

theorem not_dvd_trace (p t : ℕ) (_hp : 1≤p) (ht : t∈traces p) : t%p≠0 := by
  obtain ⟨hne,hn0,hlt⟩ := traces_mem.mp ht
  intro hz
  obtain ⟨q,hq⟩ := Nat.dvd_of_mod_eq_zero hz
  have hq0 : q≠0 := by intro he; simp [he] at hq; exact hn0 hq
  have hq1 : q≠1 := by intro he; simp [he] at hq; exact hne hq
  have hh : 2≤q := by omega
  have hmul := Nat.mul_le_mul_left p hh
  rw [hq] at hlt
  omega

theorem trace_magnitude_pos (p t : ℕ) (ht : t∈traces p) : 0<discMag p t := by
  have hh := Nat.mul_self_lt_mul_self (traces_mem.mp ht).2.2
  rw [show 2*p*(2*p)=4*p*p by ring] at hh
  unfold discMag
  omega

theorem trace_discriminant_residue (p t : ℕ) (ht : t∈traces p) :
    ((-(discMag p t:ℤ))%4=0 ∨ (-(discMag p t:ℤ))%4=1) ∧
    ((t:ℤ)-((-(discMag p t:ℤ))%4))%2=0 := by
  have ht' := (traces_mem.mp ht).2.2
  have hsq := Nat.mul_self_lt_mul_self ht'
  have hcast : (-(discMag p t:ℤ)) = (t:ℤ)*(t:ℤ)-4*(p:ℤ)*(p:ℤ) := by
    unfold discMag
    rw [Nat.cast_sub (by nlinarith : t*t≤4*p*p)]
    push_cast
    ring
  rw [hcast]
  have he : ((t:ℤ)*(t:ℤ)-4*(p:ℤ)*(p:ℤ))%4=((t:ℤ)%4)*((t:ℤ)%4)%4 := by
    rw [Int.sub_emod,Int.mul_emod (4*(p:ℤ)),Int.mul_emod 4 (p:ℤ)]
    simp [Int.mul_emod (t:ℤ)]
  rw [he]
  have hr : 0≤(t:ℤ)%4 := Int.emod_nonneg _ (by decide)
  have hr' : (t:ℤ)%4<4 := Int.emod_lt_of_pos _ (by decide)
  have hcases : (t:ℤ)%4=0 ∨ (t:ℤ)%4=1 ∨ (t:ℤ)%4=2 ∨ (t:ℤ)%4=3 := by omega
  rcases hcases with h|h|h|h <;> rw [h] <;> norm_num <;> omega

theorem trace_magnitude_candidate (p t : ℕ) (hp : Nat.Prime p) (ht : t∈traces p) :
    Candidate p (discMag p t) := by
  have ⟨hne,hn0,hlt⟩ := traces_mem.mp ht
  have hp1 : 1≤p := hp.pos
  have hdiv := not_dvd_trace p t hp1 ht
  have hd := trace_magnitude_pos p t ht
  have hsq := Nat.mul_self_lt_mul_self hlt
  rw [show 2*p*(2*p)=4*p*p by ring] at hsq
  have hEq : discMag p t+t*t=4*p*p := by unfold discMag; omega
  have hmod : discMag p t%p≠0 := by
    intro hz
    have hD : p∣discMag p t := Nat.dvd_of_mod_eq_zero hz
    have hpP : p∣4*p*p := ⟨4*p,by ring⟩
    rw [← hEq] at hpP
    have ht2 : p∣t*t := (Nat.dvd_add_iff_right hD).mpr hpP
    exact hdiv (Nat.mod_eq_zero_of_dvd ((hp.dvd_mul.mp ht2).elim id id))
  have hres := trace_discriminant_residue p t ht
  refine ⟨t,1,by omega,hlt,hdiv,by decide,hd,?_,hres.1,?_,?_,hmod⟩
  · simpa using hEq
  · simpa using hres.2
  · simp

theorem many_candidate_discriminants (p : ℕ) (hp : Nat.Prime p) :
    ∃ S : Finset ℕ, S.card=2*p-2 ∧ ∀ d∈S, Candidate p d := by
  refine ⟨(traces p).image (discMag p),?_,?_⟩
  · rw [card_image_of_injOn (discMag_injOn p),traces_card p hp.pos]
  · intro d hd
    obtain ⟨t,ht,rfl⟩ := mem_image.mp hd
    exact trace_magnitude_candidate p t hp ht

theorem large_prime_pigeonhole (p : ℕ) (hp : Nat.Prime p) (h53 : 53≤p)
    (known : Finset ℕ) (hknown : known.card≤103) :
    ∃ d, Candidate p d ∧ d∉known := by
  obtain ⟨S,hcard,hS⟩ := many_candidate_discriminants p hp
  by_contra! hn
  have hsub : S⊆known := fun d hd => hn d (hS d hd)
  have hle := card_le_card hsub
  omega

end GabaArithmetic

#print axioms GabaArithmetic.candidate_bounds
#print axioms GabaArithmetic.candidate_iff_bounded
#print axioms GabaArithmetic.bounded2
#print axioms GabaArithmetic.bounded3
#print axioms GabaArithmetic.bounded5
#print axioms GabaArithmetic.candidate2
#print axioms GabaArithmetic.candidate3
#print axioms GabaArithmetic.candidate5
#print axioms GabaArithmetic.strictForm_bound
#print axioms GabaArithmetic.strictForm_iff_small
#print axioms GabaArithmetic.no_small_forms
#print axioms GabaArithmetic.no_small_prime_strict
#print axioms GabaArithmetic.witnesses_valid
#print axioms GabaArithmetic.witnesses_cover_primes
#print axioms GabaArithmetic.small_excluded_prime_has_form
#print axioms GabaArithmetic.norm_rigidity
#print axioms GabaArithmetic.extremal_composite_form
#print axioms GabaArithmetic.traces_mem
#print axioms GabaArithmetic.traces_card
#print axioms GabaArithmetic.discMag_injOn
#print axioms GabaArithmetic.not_dvd_trace
#print axioms GabaArithmetic.trace_magnitude_pos
#print axioms GabaArithmetic.trace_discriminant_residue
#print axioms GabaArithmetic.trace_magnitude_candidate
#print axioms GabaArithmetic.many_candidate_discriminants
#print axioms GabaArithmetic.large_prime_pigeonhole
