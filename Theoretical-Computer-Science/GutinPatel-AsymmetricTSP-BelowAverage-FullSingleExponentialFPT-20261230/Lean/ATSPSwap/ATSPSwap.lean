import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace ATSPSwap
open Finset
variable {V : Type*} [DecidableEq V]
variable (adj : V → V → Prop) [DecidableRel adj]
variable (g : V → ℤ)

def closed (S : Finset V) (v : V) : Finset V :=
  S.filter (fun u => u = v ∨ adj v u)

def Independent (I : Finset V) : Prop :=
  ∀ u ∈ I, ∀ v ∈ I, u ≠ v → ¬ adj u v

theorem independent_gain (S : Finset V) (d : ℕ)
    (hsym : ∀ a b, adj a b → adj b a)
    (hg : ∀ v ∈ S, 0 ≤ g v)
    (hdeg : ∀ v ∈ S, (closed adj S v).card ≤ d + 1) :
    ∃ I ⊆ S, Independent adj I ∧
      (∑ v ∈ S, g v) ≤ ((d+1 : ℕ) : ℤ) * (∑ v ∈ I, g v) := by
  classical
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    by_cases he : S.Nonempty
    · obtain ⟨v, hv, hmax⟩ := Finset.exists_max_image S g he
      let C := closed adj S v
      let T := S \ C
      have hvC : v ∈ C := by simp [C, closed, hv]
      have hCS : C ⊆ S := Finset.filter_subset _ _
      have hTS : T ⊆ S := Finset.sdiff_subset
      have hlt : T ⊂ S := Finset.ssubset_iff_subset_ne.mpr ⟨hTS, fun h => by
        have : v ∈ T := h ▸ hv
        exact (Finset.mem_sdiff.mp this).2 hvC⟩
      obtain ⟨I, hIT, hI, hgain⟩ := ih T hlt
        (fun u hu => hg u (hTS hu))
        (fun u hu => (Finset.card_le_card (Finset.filter_subset_filter _ hTS)).trans
          (hdeg u (hTS hu)))
      have hvI : v ∉ I := fun h => (Finset.mem_sdiff.mp (hIT h)).2 hvC
      have hCI : ∀ u ∈ I, ¬ adj v u := by
        intro u hu h
        have huT := hIT hu
        apply (Finset.mem_sdiff.mp huT).2
        exact Finset.mem_filter.mpr ⟨hTS huT, Or.inr h⟩
      refine ⟨insert v I, ?_, ?_, ?_⟩
      · exact Finset.insert_subset_iff.mpr ⟨hv, hIT.trans hTS⟩
      · intro a ha b hb hab
        rcases Finset.mem_insert.mp ha with rfl | haI
        · rcases Finset.mem_insert.mp hb with rfl | hb
          · exact (hab rfl).elim
          · exact hCI b hb
        · rcases Finset.mem_insert.mp hb with rfl | hb
          · exact fun h => hCI a haI (hsym _ _ h)
          · exact hI a haI b hb hab
      · have hCsum : (∑ u ∈ C, g u) ≤ ((d+1 : ℕ) : ℤ) * g v := by
          calc
            _ ≤ ∑ _u ∈ C, g v := Finset.sum_le_sum (fun u hu => hmax u (hCS hu))
            _ = (C.card : ℤ) * g v := by simp
            _ ≤ _ := mul_le_mul_of_nonneg_right (by exact_mod_cast hdeg v hv) (hg v hv)
        have hsplit : (∑ u ∈ T, g u) + (∑ u ∈ C, g u) = ∑ u ∈ S, g u :=
          Finset.sum_sdiff hCS
        rw [Finset.sum_insert hvI, mul_add]
        linarith
    · have : S = ∅ := Finset.not_nonempty_iff_eq_empty.mp he
      subst S
      exact ⟨∅, by simp, by simp [Independent], by simp⟩
section Simultaneous
variable {P : Type*} [DecidableEq P] [Fintype V]
variable (owner : V → Option P) (mate : V → V)
variable (hm : Function.Involutive mate) (ho : ∀ x, owner (mate x) = owner x)

def flip (A : Finset P) (x : V) : V :=
  if ∃ p ∈ A, owner x = some p then mate x else x

omit [DecidableEq V] [Fintype V] in
include hm ho in
theorem flip_involutive (A : Finset P) : Function.Involutive (flip owner mate A) := by
  intro x
  classical
  by_cases hx : ∃ p ∈ A, owner x = some p
  · simpa [flip, hx, ho] using hm x
  · simp [flip, hx]

def flipPerm (A : Finset P) : Equiv.Perm V :=
  (flip_involutive owner mate hm ho A).toPerm _

variable (w : V → V → ℤ) (f : Equiv.Perm V)

def affected (A : Finset P) (x : V) : Finset P :=
  A.filter (fun p => owner x = some p ∨ owner (f x) = some p)

def localGain (A : Finset P) (x : V) : ℤ :=
  w x (f x) - w (flip owner mate A x) (flip owner mate A (f x))

omit [DecidableEq V] [Fintype V] in
theorem unaffected_zero (A : Finset P) (x : V)
    (h : affected owner f A x = ∅) : localGain owner mate w f A x = 0 := by
  have h1 : ¬ ∃ p ∈ A, owner x = some p := by
    rintro ⟨p,hp,hx⟩
    have : p ∈ affected owner f A x := Finset.mem_filter.mpr ⟨hp,Or.inl hx⟩
    simp [h] at this
  have h2 : ¬ ∃ p ∈ A, owner (f x) = some p := by
    rintro ⟨p,hp,hx⟩
    have : p ∈ affected owner f A x := Finset.mem_filter.mpr ⟨hp,Or.inr hx⟩
    simp [h] at this
  simp [localGain, flip, h1, h2]

omit [DecidableEq V] [Fintype V] in
theorem affected_single (A : Finset P) (x : V) (p : P)
    (h : affected owner f A x = {p}) :
    localGain owner mate w f A x = localGain owner mate w f {p} x := by
  have hp : p ∈ A := (Finset.mem_filter.mp (show p ∈ affected owner f A x by simp [h])).1
  have h1 : (∃ q ∈ A, owner x = some q) ↔ (∃ q ∈ ({p} : Finset P), owner x = some q) := by
    constructor
    · rintro ⟨q,hq,hx⟩
      have hq' : q ∈ affected owner f A x := Finset.mem_filter.mpr ⟨hq,Or.inl hx⟩
      exact ⟨q,by rwa [h] at hq',hx⟩
    · rintro ⟨q,hq,hx⟩
      have : q = p := Finset.mem_singleton.mp hq
      exact ⟨q,this ▸ hp,hx⟩
  have h2 : (∃ q ∈ A, owner (f x) = some q) ↔ (∃ q ∈ ({p} : Finset P), owner (f x) = some q) := by
    constructor
    · rintro ⟨q,hq,hx⟩
      have hq' : q ∈ affected owner f A x := Finset.mem_filter.mpr ⟨hq,Or.inr hx⟩
      exact ⟨q,by rwa [h] at hq',hx⟩
    · rintro ⟨q,hq,hx⟩
      have : q = p := Finset.mem_singleton.mp hq
      exact ⟨q,this ▸ hp,hx⟩
  simp [localGain, flip, h1, h2]

omit [DecidableEq V] [Fintype V] in
theorem unaffected_single_zero (A : Finset P) (x : V) (p : P)
    (hp : p ∈ A) (h : p ∉ affected owner f A x) :
    localGain owner mate w f {p} x = 0 := by
  apply unaffected_zero
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro q hq
  have hq' := Finset.mem_filter.mp hq
  have he : q = p := Finset.mem_singleton.mp hq'.1
  subst q
  exact h (Finset.mem_filter.mpr ⟨hp,hq'.2⟩)

omit [DecidableEq V] [Fintype V] in
theorem local_additivity (A : Finset P) (x : V)
    (h : (affected owner f A x).card ≤ 1) :
    localGain owner mate w f A x = ∑ p ∈ A, localGain owner mate w f {p} x := by
  by_cases h0 : affected owner f A x = ∅
  · rw [unaffected_zero owner mate w f A x h0, Finset.sum_eq_zero]
    intro p hp
    exact unaffected_single_zero owner mate w f A x p hp (by simp [h0])
  · have hcard : (affected owner f A x).card = 1 :=
      Nat.le_antisymm h (Nat.succ_le_of_lt (Finset.card_pos.mpr (Finset.nonempty_iff_ne_empty.mpr h0)))
    obtain ⟨p,hp⟩ := Finset.card_eq_one.mp hcard
    rw [affected_single owner mate w f A x p hp]
    symm
    apply Finset.sum_eq_single_of_mem p
      ((Finset.mem_filter.mp (show p ∈ affected owner f A x by simp [hp])).1)
    intro q hq hne
    apply unaffected_single_zero owner mate w f A x q hq
    simp [hp,hne]

def totalGain (A : Finset P) : ℤ := ∑ x, localGain owner mate w f A x

omit [DecidableEq V] in
theorem total_additivity (A : Finset P)
    (h : ∀ x, (affected owner f A x).card ≤ 1) :
    totalGain owner mate w f A = ∑ p ∈ A, totalGain owner mate w f {p} := by
  unfold totalGain
  simp_rw [local_additivity owner mate w f A _ (h _)]
  rw [Finset.sum_comm]
def conflict (a b : P) : Prop :=
  ∃ x, (owner x = some a ∧ owner (f x) = some b) ∨
       (owner x = some b ∧ owner (f x) = some a)

instance conflictDecidable : DecidableRel (conflict owner f) := fun a b => by
  unfold conflict
  infer_instance

omit [DecidableEq V] [DecidableEq P] [Fintype V] in
theorem conflict_symm (a b : P) : conflict owner f a b → conflict owner f b a := by
  rintro ⟨x,h⟩
  exact ⟨x,h.symm⟩

omit [DecidableEq V] in
theorem conflict_closed_card (A : Finset P)
    (hpair : ∀ p ∈ A, (Finset.univ.filter (fun x : V => owner x = some p)).card ≤ 2)
    (p : P) (hp : p ∈ A) :
    (closed (conflict owner f) A p).card ≤ 5 := by
  classical
  let U := Finset.univ.filter (fun x : V => owner x = some p)
  let N := U.image (fun x => owner (f x)) ∪ U.image (fun x => owner (f.symm x))
  have hN : N.card ≤ 4 := by
    calc
      _ ≤ (U.image (fun x => owner (f x))).card + (U.image (fun x => owner (f.symm x))).card :=
        Finset.card_union_le _ _
      _ ≤ U.card + U.card := Nat.add_le_add Finset.card_image_le Finset.card_image_le
      _ ≤ 4 := by have hh : U.card ≤ 2 := hpair p hp; omega
  have hsub : (closed (conflict owner f) A p).image some ⊆ insert (some p) N := by
    intro q hq
    obtain ⟨b,hb,rfl⟩ := Finset.mem_image.mp hq
    rcases (Finset.mem_filter.mp hb).2 with rfl | h
    · simp
    · obtain ⟨x,hx | hx⟩ := h
      · apply Finset.mem_insert_of_mem
        apply Finset.mem_union_left
        exact Finset.mem_image.mpr ⟨x,by simp [U,hx.1],hx.2⟩
      · apply Finset.mem_insert_of_mem
        apply Finset.mem_union_right
        exact Finset.mem_image.mpr ⟨f x,by simp [U,hx.2],by simpa using hx.1⟩
  calc
    _ = ((closed (conflict owner f) A p).image some).card := (Finset.card_image_of_injective _ (Option.some_injective _)).symm
    _ ≤ (insert (some p) N).card := Finset.card_le_card hsub
    _ ≤ N.card+1 := Finset.card_insert_le _ _
    _ ≤ 5 := by omega

omit [DecidableEq V] [Fintype V] in
theorem independent_affected (A : Finset P) (h : Independent (conflict owner f) A) (x : V) :
    (affected owner f A x).card ≤ 1 := by
  apply Finset.card_le_one.mpr
  intro a ha b hb
  have ha' := Finset.mem_filter.mp ha
  have hb' := Finset.mem_filter.mp hb
  by_contra hab
  apply h a ha'.1 b hb'.1 hab
  rcases ha'.2 with hax | hax <;> rcases hb'.2 with hbx | hbx
  · exact (hab (Option.some.inj (hax.symm.trans hbx))).elim
  · exact ⟨x,Or.inl ⟨hax,hbx⟩⟩
  · exact ⟨x,Or.inr ⟨hbx,hax⟩⟩
  · exact (hab (Option.some.inj (hax.symm.trans hbx))).elim

omit [DecidableEq V] in
theorem simultaneous_gain_fifth (A : Finset P)
    (hpair : ∀ p ∈ A, (Finset.univ.filter (fun x : V => owner x = some p)).card ≤ 2) :
    ∃ I ⊆ A, Independent (conflict owner f) I ∧
      (∑ p ∈ A, max (totalGain owner mate w f {p}) 0) ≤
        5 * totalGain owner mate w f I := by
  classical
  let B := A.filter (fun p => 0 ≤ totalGain owner mate w f {p})
  obtain ⟨I,hIB,hInd,hgain⟩ := independent_gain (conflict owner f)
    (fun p => totalGain owner mate w f {p}) B 4 (conflict_symm owner f)
    (fun p hp => (Finset.mem_filter.mp hp).2)
    (fun p hp => (Finset.card_le_card (Finset.filter_subset_filter _ (Finset.filter_subset _ _))).trans
      (conflict_closed_card owner f A hpair p (Finset.mem_filter.mp hp).1))
  refine ⟨I,hIB.trans (Finset.filter_subset _ _),hInd,?_⟩
  rw [total_additivity owner mate w f I (independent_affected owner f I hInd)]
  have hB : ∑ p ∈ A, max (totalGain owner mate w f {p}) 0 =
      ∑ p ∈ B, totalGain owner mate w f {p} := by
    rw [Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro p hp
    by_cases hh : 0 ≤ totalGain owner mate w f {p}
    · simp [hh]
    · simp [hh,max_eq_right (le_of_not_ge hh)]
  rw [hB]
  exact hgain
def Cyclic (f : Equiv.Perm V) : Prop := ∀ x y : V, ∃ n : ℕ, f^[n] x = y

def relabel (A : Finset P) : Equiv.Perm V :=
  let e := flipPerm owner mate hm ho A
  e.symm.trans (f.trans e)

omit [DecidableEq V] [Fintype V] in
include hm ho in
theorem relabel_conjugate (A : Finset P) (x : V) :
    relabel owner mate hm ho f A (flipPerm owner mate hm ho A x) =
      flipPerm owner mate hm ho A (f x) := by
  simp [relabel]

omit [DecidableEq V] [Fintype V] in
include hm ho in
theorem relabel_iterate (A : Finset P) (x : V) (n : ℕ) :
    (relabel owner mate hm ho f A)^[n] (flipPerm owner mate hm ho A x) =
      flipPerm owner mate hm ho A (f^[n] x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply', relabel_conjugate]

omit [DecidableEq V] [Fintype V] in
include hm ho in
theorem relabel_cyclic (A : Finset P) (h : Cyclic f) :
    Cyclic (relabel owner mate hm ho f A) := by
  intro x y
  let e := flipPerm owner mate hm ho A
  obtain ⟨n,hn⟩ := h (e.symm x) (e.symm y)
  refine ⟨n,?_⟩
  have hh := relabel_iterate owner mate hm ho f A (e.symm x) n
  simpa [e,hn] using hh

def tourWeight (f : Equiv.Perm V) : ℤ := ∑ x, w x (f x)

omit [DecidableEq V] in
include hm ho in
theorem relabel_weight (A : Finset P) :
    tourWeight w f - tourWeight w (relabel owner mate hm ho f A) =
      totalGain owner mate w f A := by
  let e := flipPerm owner mate hm ho A
  have hh : (∑ x, w x (relabel owner mate hm ho f A x)) =
      ∑ x, w (e x) (e (f x)) := by
    calc
      _ = ∑ x, w (e x) (relabel owner mate hm ho f A (e x)) :=
        (Equiv.sum_comp e (fun x => w x (relabel owner mate hm ho f A x))).symm
      _ = _ := Finset.sum_congr rfl (fun x _ => by rw [relabel_conjugate])
  unfold tourWeight totalGain localGain
  rw [hh, Finset.sum_sub_distrib]
  rfl

omit [DecidableEq V] in
include hm ho in
theorem cycle_swap_fifth (A : Finset P) (hcyc : Cyclic f)
    (hpair : ∀ p ∈ A, (Finset.univ.filter (fun x : V => owner x = some p)).card ≤ 2) :
    ∃ f' : Equiv.Perm V, Cyclic f' ∧
      (∑ p ∈ A, max (totalGain owner mate w f {p}) 0) ≤
      5 * (tourWeight w f - tourWeight w f') := by
  obtain ⟨I,_,_,hI⟩ := simultaneous_gain_fifth owner mate w f A hpair
  refine ⟨relabel owner mate hm ho f I,relabel_cyclic owner mate hm ho f I hcyc,?_⟩
  rw [relabel_weight]
  exact hI
end Simultaneous


end ATSPSwap


#print axioms ATSPSwap.independent_gain
#print axioms ATSPSwap.flip_involutive
#print axioms ATSPSwap.unaffected_zero
#print axioms ATSPSwap.affected_single
#print axioms ATSPSwap.unaffected_single_zero
#print axioms ATSPSwap.local_additivity
#print axioms ATSPSwap.total_additivity
#print axioms ATSPSwap.conflict_symm
#print axioms ATSPSwap.conflict_closed_card
#print axioms ATSPSwap.independent_affected
#print axioms ATSPSwap.simultaneous_gain_fifth
#print axioms ATSPSwap.relabel_conjugate
#print axioms ATSPSwap.relabel_iterate
#print axioms ATSPSwap.relabel_cyclic
#print axioms ATSPSwap.relabel_weight
#print axioms ATSPSwap.cycle_swap_fifth
