import ABPPeriod
open Nat Polynomial
namespace ABP
section Generic
variable {S : Type*} (T B : S → S) (bad : S → Prop) [DecidablePred bad]
variable (hB : ∀ x, B x=if bad x then T x else T (T x))
variable (hskip : ∀ x, ¬bad x → bad (T x))
def elapsed (x : S) : ℕ → ℕ
  | 0 => 0
  | t+1 => elapsed x t + if bad (B^[t] x) then 1 else 2
lemma elapsed_succ_le (x : S) (t : ℕ) :
    elapsed B bad x t  <  elapsed B bad x (t+1) ∧ elapsed B bad x (t+1) ≤ elapsed B bad x t+2 := by
  rw [elapsed]
  split_ifs <;> omega
lemma elapsed_mono (x : S) : Monotone (elapsed B bad x) := monotone_nat_of_le_succ (fun t => (elapsed_succ_le B bad x t).1.le)
lemma elapsed_ge (x : S) (t : ℕ) : t ≤ elapsed B bad x t := by
  induction t with
  | zero => exact Nat.zero_le _
  | succ t ih => have h := (elapsed_succ_le B bad x t).1; omega
include hB in
lemma elapsed_iterate (x : S) (t : ℕ) : (T^[elapsed B bad x t] x)=(B^[t] x) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [elapsed,Function.iterate_succ_apply',hB]
    split_ifs with hz
    · rw [Nat.add_comm,Function.iterate_add_apply,ih]; rfl
    · rw [Nat.add_comm,Function.iterate_add_apply,ih]; rfl
def onCycle (F : S → S) (x : S) : Prop := ∃ k>0, F^[k] x=x
lemma onCycle_forward (F : S → S) (x : S) (h : onCycle F x) : onCycle F (F x) := by
  obtain ⟨k,hk,hh⟩ := h
  refine ⟨k,hk,?_⟩
  rw [← Function.iterate_succ_apply,Function.iterate_succ_apply',hh]
lemma onCycle_iterate (F : S → S) (x : S) (h : onCycle F x) (t : ℕ) : onCycle F (F^[t] x) := by
  induction t with
  | zero => exact h
  | succ t ih => rw [Function.iterate_succ_apply']; exact onCycle_forward F _ ih
include hB in
lemma Bcycle_Tcycle (x : S) (h : onCycle B x) : onCycle T x := by
  obtain ⟨k,hk,hh⟩ := h
  exact ⟨elapsed B bad x k,by have := elapsed_ge B bad x k; omega,(elapsed_iterate T B bad hB x k).trans hh⟩
lemma elapsed_crossing (x : S) (r : ℕ) :
    ∃ t, elapsed B bad x t=r ∨
      (elapsed B bad x t=r+1 ∧ ∃ j, t=j+1 ∧ elapsed B bad x j+1=r ∧ ¬bad (B^[j] x)) := by
  have hex : ∃ t, r ≤ elapsed B bad x t := ⟨r,elapsed_ge B bad x r⟩
  let t := Nat.find hex
  have ht : r ≤ elapsed B bad x t := Nat.find_spec hex
  refine ⟨t,?_⟩
  by_cases he : elapsed B bad x t=r
  · exact Or.inl he
  · have ht0 : 0 < t := by
      by_contra! hc
      have ht' : t=0 := by omega
      rw [ht',elapsed] at ht he
      omega
    let j := t-1
    have hj : j < t := by omega
    have hjlt : elapsed B bad x j < r := by
      exact Nat.lt_of_not_ge (Nat.find_min hex hj)
    have hteq : t=j+1 := by omega
    have hbound := (elapsed_succ_le B bad x j).2
    rw [← hteq] at hbound
    have h1 : elapsed B bad x t=r+1 := by omega
    have h2 : elapsed B bad x j+1=r := by omega
    have hbad : ¬bad (B^[j] x) := by
      intro hb
      have h3 : elapsed B bad x t=elapsed B bad x j+1 := by rw [hteq,elapsed,if_pos hb]
      omega
    exact Or.inr ⟨h1,j,hteq,h2,hbad⟩
include hB hskip in
theorem Tcycle_Bcycle_or_bad_next (x : S) (h : onCycle T x) :
    onCycle B x ∨ (bad x ∧ onCycle B (B x)) := by
  obtain ⟨r,hr,hret⟩ := h
  obtain ⟨t,ht | ⟨ht,j,hj,hjtime,hjbad⟩⟩ := elapsed_crossing B bad x r
  · have htpos : 0 < t := by
      by_contra! hh
      have ht0 : t=0 := by omega
      rw [ht0,elapsed] at ht
      omega
    exact Or.inl ⟨t,htpos,(elapsed_iterate T B bad hB x t).symm.trans (by rw [ht,hret])⟩
  · have hskipx : bad x := by
      have he := hskip (B^[j] x) hjbad
      rw [← elapsed_iterate T B bad hB x j,← Function.iterate_succ_apply' T (elapsed B bad x j) x,Nat.succ_eq_add_one,hjtime,hret] at he
      exact he
    have hBbad : B x=T x := by rw [hB,if_pos hskipx]
    have hretB : B^[t] x=B x := by
      rw [← elapsed_iterate T B bad hB x t,ht,Function.iterate_succ_apply',hret,hBbad]
    have ht2 : 1 < t := by
      by_contra! ht1
      have hj0 : j=0 := by omega
      rw [hj0,Function.iterate_zero_apply] at hjbad
      exact hjbad hskipx
    refine Or.inr ⟨hskipx,t-1,by omega,?_⟩
    have hte : t-1+1=t := by omega
    rw [← Function.iterate_succ_apply,show Nat.succ (t-1)=t by omega]
    exact hretB
include hB hskip in
lemma Tcycle_bad_next (x : S) (h : onCycle T x) (hx : bad x) : onCycle B (B x) := by
  rcases Tcycle_Bcycle_or_bad_next T B bad hB hskip x h with h' | h'
  · exact onCycle_forward B x h'
  · exact h'.2
include hB hskip in
theorem Tcycle_reached_B_by_next (x : S) (r : ℕ) (hr : onCycle T (T^[r] x)) :
    ∃ t, onCycle B (B^[t] x) ∧ elapsed B bad x t ≤ r+1 := by
  obtain ⟨t,ht | ⟨ht,j,hj,hjtime,hjbad⟩⟩ := elapsed_crossing B bad x r
  · have hT : onCycle T (B^[t] x) := by rw [← elapsed_iterate T B bad hB x t,ht]; exact hr
    rcases Tcycle_Bcycle_or_bad_next T B bad hB hskip _ hT with h | ⟨hb,h⟩
    · exact ⟨t,h,by omega⟩
    · refine ⟨t+1,?_ ,?_⟩
      · rw [Function.iterate_succ_apply']; exact h
      · rw [elapsed,if_pos hb,ht]
  · have hskipr : bad (T^[r] x) := by
      have he := hskip (B^[j] x) hjbad
      rw [← elapsed_iterate T B bad hB x j,← Function.iterate_succ_apply' T (elapsed B bad x j) x,Nat.succ_eq_add_one,hjtime] at he
      exact he
    have h := Tcycle_bad_next T B bad hB hskip _ hr hskipr
    refine ⟨t,?_ ,by omega⟩
    rw [← elapsed_iterate T B bad hB x t,ht,Function.iterate_succ_apply']
    simpa [hB,if_pos hskipr] using h
include hB hskip in
theorem first_cycle_elapsed_comparison (x : S) (A U : ℕ)
    (hA : onCycle B (B^[A] x)) (minA : ∀ j < A, ¬onCycle B (B^[j] x))
    (hU : onCycle T (T^[U] x)) (minU : ∀ j < U, ¬onCycle T (T^[j] x)) :
    U ≤ elapsed B bad x A ∧ elapsed B bad x A ≤ U+1 := by
  constructor
  · by_contra! h
    exact minU _ h (by rw [elapsed_iterate T B bad hB x A]; exact Bcycle_Tcycle T B bad hB _ hA)
  · obtain ⟨t,ht,hbound⟩ := Tcycle_reached_B_by_next T B bad hB hskip x U hU
    have hh : A ≤ t := by by_contra! h; exact minA t h ht
    exact ((elapsed_mono B bad x) hh).trans hbound
end Generic
#print axioms first_cycle_elapsed_comparison
end ABP

namespace ABP
open Nat Polynomial
variable {R : Type*} [CommRing R] [DecidableEq R]
def badPolynomial (f : R[X]) : Prop := f.coeff 0=0
instance : DecidablePred (badPolynomial (R:=R)) := fun f => inferInstanceAs (Decidable (f.coeff 0=0))
lemma actual_bad (f : R[X]) : polyStep f=if badPolynomial f then polyT f else polyT (polyT f) :=
  polyStep_accelerates_T f
lemma actual_skip (f : R[X]) (h : ¬badPolynomial f) : badPolynomial (polyT f) :=
  polyT_coeff_zero f h
lemma actual_elapsed_count (n t : ℕ) (f : R[X]) :
    elapsed polyStep badPolynomial f t=t+(run n f.coeff t).2.1 := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [elapsed,ih,run]
    have hs : (polyStep^[t] f).coeff=(run n f.coeff t).2.2 := by rw [polyStep_iterate_coeff,run_coeff]
    by_cases hz : (run n f.coeff t).2.2 0=0
    · have hh : badPolynomial (polyStep^[t] f) := by unfold badPolynomial; rw [hs]; exact hz
      simp [hh,next,hz]
      omega
    · have hh : ¬badPolynomial (polyStep^[t] f) := by unfold badPolynomial; rw [hs]; exact hz
      simp [hh,next,hz]
      omega
theorem actual_elapsed_formula (n t : ℕ) (a : R) (ha : a≠0) (f : R[X])
    (hf : degreeTop n a f.coeff) :
    elapsed polyStep badPolynomial f t=2*t-(n-(run n f.coeff t).1) := by
  rw [actual_elapsed_count n t f]
  have h := run_steps_balance n a ha f.coeff hf t
  have h' := (reverse_state_family n a ha f.coeff hf t).1
  omega
theorem actual_first_cycle_comparison (n A U : ℕ) (a : R) (ha : a≠0) (f : R[X])
    (hf : degreeTop n a f.coeff)
    (hA : onCycle polyStep (polyStep^[A] f)) (minA : ∀ j < A, ¬onCycle polyStep (polyStep^[j] f))
    (hU : onCycle polyT (polyT^[U] f)) (minU : ∀ j < U, ¬onCycle polyT (polyT^[j] f)) :
    let D := (run n f.coeff A).1
    U ≤ 2*A-(n-D) ∧ 2*A-(n-D) ≤ U+1 := by
  dsimp only
  rw [← actual_elapsed_formula n A a ha f hf]
  exact first_cycle_elapsed_comparison polyT polyStep badPolynomial actual_bad actual_skip f A U hA minA hU minU
theorem actual_first_cycle_bounded (m n : ℕ) [CharP R m] (hm : 0 < m) (a : R) (ha : a≠0)
    (f : R[X]) (hf : degreeTop n a f.coeff) :
    ∃ A U : ℕ, A ≤ m*(n+1)^(m.primeFactors.card+1) ∧ U ≤ 2*m*(n+1)^(m.primeFactors.card+1) ∧
       onCycle polyStep (polyStep^[A] f) ∧ (∀ j < A, ¬onCycle polyStep (polyStep^[j] f)) ∧
       onCycle polyT (polyT^[U] f) ∧ (∀ j < U, ¬onCycle polyT (polyT^[j] f)) ∧
       U ≤ 2*A-(n-(run n f.coeff A).1) ∧ 2*A-(n-(run n f.coeff A).1) ≤ U+1 := by
  obtain ⟨j,hj,hcycle⟩ := accelerated_stopping_time_bound m n hm a ha f hf
  have hBe : ∃ A, onCycle polyStep (polyStep^[A] f) := ⟨j,hcycle⟩
  classical
  let A := Nat.find hBe
  have hA : onCycle polyStep (polyStep^[A] f) := Nat.find_spec hBe
  have hminA : ∀ j < A, ¬onCycle polyStep (polyStep^[j] f) := fun j hj => Nat.find_min hBe hj
  have hAb : A ≤ m*(n+1)^(m.primeFactors.card+1) :=
     ((Nat.find_min' hBe hcycle).trans hj).trans (timeBound_polynomial m n)
  have hTe : ∃ U, onCycle polyT (polyT^[U] f) := by
    refine ⟨elapsed polyStep badPolynomial f A,?_⟩
    rw [elapsed_iterate polyT polyStep badPolynomial actual_bad f A]
    exact Bcycle_Tcycle polyT polyStep badPolynomial actual_bad _ hA
  let U := Nat.find hTe
  have hU : onCycle polyT (polyT^[U] f) := Nat.find_spec hTe
  have hminU : ∀ j < U, ¬onCycle polyT (polyT^[j] f) := fun j hj => Nat.find_min hTe hj
  have hh := actual_first_cycle_comparison n A U a ha f hf hA hminA hU hminU
  dsimp only at hh
  refine ⟨A,U,hAb,?_,hA,hminA,hU,hminU,hh.1,hh.2⟩
  have hUb : U ≤ 2*A := hh.1.trans (Nat.sub_le _ _)
  calc
    U ≤ 2*A := hUb
    _ ≤ 2*(m*(n+1)^(m.primeFactors.card+1)) := Nat.mul_le_mul_left _ hAb
    _=_ := by ring
#print axioms actual_elapsed_formula
#print axioms actual_first_cycle_comparison
#print axioms actual_first_cycle_bounded
end ABP
