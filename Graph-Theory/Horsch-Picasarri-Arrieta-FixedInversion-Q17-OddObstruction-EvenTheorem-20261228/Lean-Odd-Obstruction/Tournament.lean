import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Option
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic

namespace FixedInversion
open Finset
open scoped BigOperators

variable {V : Type*} [Fintype V] [DecidableEq V]

structure Tour (V : Type*) where
  arc : V → V → Bool
  loopless : ∀ x, arc x x = false
  opposite : ∀ x y, x ≠ y → arc x y = !(arc y x)

def bit (b : Bool) : ℕ := if b then 1 else 0

def Tour.out (T : Tour V) (x : V) := ∑ y, bit (T.arc x y)
def Tour.inc (T : Tour V) (x : V) := ∑ y, bit (T.arc y x)
def Tour.cutOut (T : Tour V) (S : Finset V) :=
  ∑ x ∈ S, ∑ y ∈ Sᶜ, bit (T.arc x y)
def Tour.cutIn (T : Tour V) (S : Finset V) :=
  ∑ x ∈ S, ∑ y ∈ Sᶜ, bit (T.arc y x)
def Tour.strong (T : Tour V) (k : ℕ) :=
  ∀ S : Finset V, S.Nonempty → Sᶜ.Nonempty → k ≤ T.cutOut S ∧ k ≤ T.cutIn S

def underlyingCut (S : Finset V) := S.card * (Fintype.card V-S.card)

theorem bit_pair (a b : Bool) (h : a = !b) : bit a + bit b = 1 := by
  cases a <;> cases b <;> simp_all [bit]

omit [Fintype V] in
theorem arc_pair (T : Tour V) (x y : V) :
    bit (T.arc x y) + bit (T.arc y x) = if x=y then 0 else 1 := by
  by_cases h : x=y
  · subst y; simp [T.loopless,bit]
  · simp only [h,if_false]
    exact bit_pair _ _ (T.opposite x y h)

theorem degree_sum (T : Tour V) (x : V) :
    T.out x + T.inc x = Fintype.card V-1 := by
  unfold Tour.out Tour.inc
  rw [←sum_add_distrib]
  simp_rw [arc_pair]
  have he := sum_erase_add univ (fun y => if x=y then 0 else 1) (mem_univ x)
  simp at he
  rw [←he]
  have hsum : ∑ y ∈ univ.erase x, (if x=y then 0 else 1) = (univ.erase x).card := by
    rw [card_eq_sum_ones]; apply sum_congr rfl; intro y hy
    simp [Ne.symm (mem_erase.mp hy).1]
  rw [hsum,card_erase_of_mem (mem_univ x),card_univ]

theorem total_degree (T : Tour V) :
    2*(∑ x, T.out x) = Fintype.card V*(Fintype.card V-1) := by
  have h : ∑ x, (T.out x + T.inc x) = ∑ _x : V, (Fintype.card V-1) :=
    sum_congr rfl (fun x _ => degree_sum T x)
  rw [sum_add_distrib] at h
  have hc : ∑ x, T.inc x = ∑ x, T.out x := by unfold Tour.out Tour.inc; exact sum_comm
  rw [hc] at h
  simp at h ⊢
  omega

theorem cut_total (T : Tour V) (S : Finset V) :
    T.cutOut S + T.cutIn S = underlyingCut S := by
  unfold Tour.cutOut Tour.cutIn underlyingCut
  rw [←sum_add_distrib]
  simp_rw [←sum_add_distrib,arc_pair]
  have he (x : V) (hx : x ∈ S) : ∑ y ∈ Sᶜ, (if x=y then 0 else 1) = (Sᶜ).card := by
    rw [card_eq_sum_ones]
    apply sum_congr rfl
    intro y hy
    have hn : x ≠ y := by intro h; subst y; exact (mem_compl.mp hy) hx
    simp [hn]
  rw [sum_congr rfl he]
  simp [card_compl]

theorem cut_min (S : Finset V) (hS : S.Nonempty) (hSc : Sᶜ.Nonempty) :
    Fintype.card V-1 ≤ underlyingCut S := by
  have h1 : 0 < S.card := card_pos.mpr hS
  have h2 : 0 < Fintype.card V-S.card := by rw [←card_compl]; exact card_pos.mpr hSc
  unfold underlyingCut
  have hh : S.card ≤ Fintype.card V := card_le_univ _
  generalize hA : S.card = a at *
  generalize hB : Fintype.card V-a = b at *
  have hn : Fintype.card V = a+b := by omega
  rw [hn]
  cases a with
  | zero => omega
  | succ a =>
    cases b with
    | zero => omega
    | succ b =>
      rw [Nat.succ_mul,Nat.mul_succ]
      omega

theorem singleton_cut (T : Tour V) (x : V) :
    T.cutOut {x} = T.out x ∧ T.cutIn {x} = T.inc x := by
  unfold Tour.cutOut Tour.cutIn Tour.out Tour.inc
  simp only [sum_singleton]
  have hs : ({x} : Finset V)ᶜ = univ.erase x := by ext y; simp [eq_comm]
  rw [hs]
  constructor
  · have h := sum_erase_add univ (fun y => bit (T.arc x y)) (mem_univ x)
    simpa [T.loopless,bit] using h
  · have h := sum_erase_add univ (fun y => bit (T.arc y x)) (mem_univ x)
    simpa [T.loopless,bit] using h

theorem strong_degrees (T : Tour V) (k : ℕ) (hn : 2 ≤ Fintype.card V) (h : T.strong k) :
    ∀ x, k ≤ T.out x ∧ k ≤ T.inc x := by
  intro x
  have hc : ({x} : Finset V)ᶜ.Nonempty := by
    apply card_pos.mp
    rw [card_compl,card_singleton]
    omega
  have hh := h {x} (singleton_nonempty _) hc
  rwa [(singleton_cut T x).1,(singleton_cut T x).2] at hh

def Tour.invert (T : Tour V) (S : Finset V) : Tour V where
  arc x y := if x ≠ y ∧ x ∈ S ∧ y ∈ S then !(T.arc x y) else T.arc x y
  loopless := by intro x; simp [T.loopless]
  opposite := by
    intro x y h
    by_cases hx : x ∈ S <;> by_cases hy : y ∈ S <;> simp [h,Ne.symm h,hx,hy,T.opposite x y h]

theorem invert_out_unselected (T : Tour V) (S : Finset V) (x : V) (hx : x ∉ S) :
    (T.invert S).out x = T.out x := by simp [Tour.out,Tour.invert,hx]

theorem selected_degree_identity (T : Tour V) (S : Finset V) (x : V) (hx : x ∈ S) :
    T.out x + (T.invert S).out x =
      2*(∑ y ∈ Sᶜ, bit (T.arc x y)) + (S.card-1) := by
  classical
  unfold Tour.out
  rw [←sum_add_distrib]
  rw [←sum_compl_add_sum S]
  have h1 : ∑ y ∈ Sᶜ, (bit (T.arc x y) + bit ((T.invert S).arc x y)) =
      2*(∑ y ∈ Sᶜ, bit (T.arc x y)) := by
    rw [mul_sum]
    apply sum_congr rfl
    intro y hy
    have hny := mem_compl.mp hy
    simp [Tour.invert,hny,two_mul]
  rw [h1]
  have h2 : ∑ y ∈ S, (bit (T.arc x y) + bit ((T.invert S).arc x y)) = S.card-1 := by
    have he : ∑ y ∈ S, (bit (T.arc x y) + bit ((T.invert S).arc x y)) =
        ∑ y ∈ S, if x=y then 0 else 1 := by
      apply sum_congr rfl
      intro y hy
      by_cases h : x=y
      · subst y; simp [Tour.invert,T.loopless,bit]
      · simp [Tour.invert,h,hx,hy,bit_pair]
    rw [he]
    have hh := sum_erase_add S (fun y => if x=y then 0 else 1) hx
    simp at hh
    rw [←hh]
    have hsum : ∑ y ∈ S.erase x, (if x=y then 0 else 1) = (S.erase x).card := by
      rw [card_eq_sum_ones]; apply sum_congr rfl; intro y hy
      simp [Ne.symm (mem_erase.mp hy).1]
    rw [hsum,card_erase_of_mem hx]
  rw [h2]

theorem odd_inversion_parity (T : Tour V) (S : Finset V) (hp : S.card%2=1) (x : V) :
    (T.invert S).out x %2 = T.out x %2 := by
  by_cases hx : x ∈ S
  · have h := selected_degree_identity T S x hx
    omega
  · rw [invert_out_unselected T S x hx]

def Tour.execute (T : Tour V) : List (Finset V) → Tour V
| [] => T
| S::rest => (T.invert S).execute rest

theorem odd_execute_parity (T : Tour V) (L : List (Finset V)) (hL : ∀ S ∈ L, S.card%2=1)
    (x : V) : (T.execute L).out x%2 = T.out x%2 := by
  induction L generalizing T with
  | nil => rfl
  | cons S L ih =>
    change ((T.invert S).execute L).out x%2 = T.out x%2
    rw [ih _ (fun S' hS' => hL S' (List.mem_cons_of_mem _ hS'))]
    exact odd_inversion_parity T S (hL S (List.mem_cons_self)) x

#print axioms Tour
#print axioms bit
#print axioms Tour.out
#print axioms Tour.inc
#print axioms Tour.cutOut
#print axioms Tour.cutIn
#print axioms Tour.strong
#print axioms underlyingCut
#print axioms bit_pair
#print axioms arc_pair
#print axioms degree_sum
#print axioms total_degree
#print axioms cut_total
#print axioms cut_min
#print axioms singleton_cut
#print axioms strong_degrees
#print axioms Tour.invert
#print axioms invert_out_unselected
#print axioms selected_degree_identity
#print axioms odd_inversion_parity
#print axioms Tour.execute
#print axioms odd_execute_parity
#print axioms Tour.mk
#print axioms Tour.arc
#print axioms Tour.loopless
#print axioms Tour.opposite

end FixedInversion
