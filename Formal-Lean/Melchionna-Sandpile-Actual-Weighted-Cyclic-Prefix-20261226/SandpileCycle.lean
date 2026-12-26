import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.BigOperators.Group.Finset.Interval
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega

open Finset
namespace SandpileCycle

def pref (f : ℕ → ℝ) (n : ℕ) : ℝ := ∑ i ∈ range n, f i

theorem pref_add (f : ℕ → ℝ) (m n : ℕ) :
    pref f (m+n) = pref f m + pref (fun i => f (m+i)) n := by
  exact sum_range_add f m n

theorem pref_shift_period (f : ℕ → ℝ) (n q : ℕ)
    (hper : ∀ i, f (i+n) = f i) :
    pref (fun i => f (q+i)) n = pref f n := by
  have h₁ := pref_add f q n
  have h₂ := pref_add f n q
  rw [Nat.add_comm n q] at h₂
  have h₃ : pref (fun i => f (n+i)) q = pref f q := by
    unfold pref
    apply sum_congr rfl
    intro i hi
    change f (n+i) = f i
    rw [Nat.add_comm n i, hper]
  linarith

theorem min_prefix_shift (f : ℕ → ℝ) (n : ℕ)
    (hn : 0 < n) (hper : ∀ i, f (i+n) = f i)
    (htot : 0 ≤ pref f n) (hneg : f 0 < 0) (hnz : ∀ i, f i ≠ 0) :
    ∃ k < n, f k < 0 ∧ ∀ r ≤ n, 0 ≤ pref (fun i => f (k+1+i)) r := by
  classical
  obtain ⟨j,hj,hmin⟩ := exists_min_image (range (n+1)) (pref f) (by
    exact ⟨0, by simp⟩)
  have hjle : j ≤ n := by
    simp only [mem_range] at hj
    omega
  have hnegpref : pref f j < 0 := by
    have h := hmin 1 (by simpa using hn)
    simpa [pref] using lt_of_le_of_lt h (by simpa [pref] using hneg)
  have hjpos : 0 < j := by
    by_contra h
    have : j=0 := Nat.eq_zero_of_not_pos h
    simp [this,pref] at hnegpref
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hjpos)
  have hklt : k<n := by omega
  have hprev := hmin k (by simp; omega)
  have hs : pref f (k+1) = pref f k + f k := by
    simp [pref,sum_range_succ]
  have hfk : f k ≤ 0 := by linarith
  refine ⟨k,hklt,lt_of_le_of_ne hfk (hnz k),?_⟩
  intro r hr
  have hsplit := pref_add f (k+1) r
  by_cases hkr : k+1+r ≤ n
  · have h := hmin (k+1+r) (by simp; omega)
    linarith
  · let u := k+1+r-n
    have hu : u ≤ n := by dsimp [u]; omega
    have hku : n+u = k+1+r := by dsimp [u]; omega
    have hwrap := pref_add f n u
    rw [hku] at hwrap
    have hperu : pref (fun i => f (n+i)) u = pref f u := by
      unfold pref
      apply sum_congr rfl
      intro i hi
      change f (n+i) = f i
      rw [Nat.add_comm n i,hper]
    rw [hperu] at hwrap
    have h := hmin u (by simp; omega)
    linarith

def activeCount (flags : ℕ → Bool) (n start r : ℕ) : ℕ :=
    ((range r).filter (fun i => flags ((start+i)%n))).card

def sleepingCount (flags : ℕ → Bool) (n start r : ℕ) : ℕ :=
    ((range r).filter (fun i => !flags ((start+i)%n))).card

def flagWeight (flags : ℕ → Bool) (n : ℕ) (δ : ℝ) (i : ℕ) :=
    δ - if flags (i%n) then 1 else 0

theorem weight_periodic (flags : ℕ → Bool) (n : ℕ) (δ : ℝ) :
    ∀ i, flagWeight flags n δ (i+n) = flagWeight flags n δ i := by
  intro i
  simp [flagWeight,Nat.add_mod_right]

theorem prefix_active (flags : ℕ → Bool) (n start r : ℕ) (δ : ℝ) :
    pref (fun i => flagWeight flags n δ (start+i)) r =
      δ * (r:ℝ) - activeCount flags n start r := by
  unfold pref flagWeight activeCount
  rw [sum_sub_distrib]
  simp [mul_comm]

theorem prefix_sleep (flags : ℕ → Bool) (n start r : ℕ) (δ : ℝ) :
    pref (fun i => flagWeight flags n δ (start+i)) r =
      (sleepingCount flags n start r : ℝ) - (1-δ)*r := by
  unfold pref flagWeight sleepingCount
  have h : (∑ i ∈ range r, (δ - if flags ((start+i)%n) then (1:ℝ) else 0)) =
      ∑ i ∈ range r, ((if !flags ((start+i)%n) then (1:ℝ) else 0) - (1-δ)) := by
    apply sum_congr rfl
    intro i hi
    cases flags ((start+i)%n) <;> simp
  rw [h,sum_sub_distrib]
  simp [mul_comm]; ring

theorem select_active_cyclic_prefix (flags : ℕ → Bool) (n : ℕ) (δ : ℝ)
    (hn : 0<n) (hd0 : 0<δ) (hd1 : δ<1)
    (hactive : ∃ q<n, flags q = true)
    (hcount : (activeCount flags n 0 n : ℝ) ≤ δ*n) :
    ∃ x<n, flags x = true ∧ ∀ r ≤ n-1,
      (1-δ)*r ≤ (sleepingCount flags n (x+1) r : ℝ) := by
  obtain ⟨q,hqn,hq⟩ := hactive
  let f := flagWeight flags n δ
  let g := fun i => f (q+i)
  have hfper := weight_periodic flags n δ
  have hgper : ∀ i, g (i+n) = g i := by
    intro i
    dsimp [g]
    rw [←Nat.add_assoc]
    exact hfper (q+i)
  have htot : 0 ≤ pref f n := by
    have h : pref f n = δ * (n:ℝ) - activeCount flags n 0 n := by
      simpa [f] using prefix_active flags n 0 n δ
    linarith
  have hgtot : 0 ≤ pref g n := by
    rw [show pref g n = pref f n from pref_shift_period f n q hfper]
    exact htot
  have hgneg : g 0 < 0 := by
    simp [g,f,flagWeight,Nat.mod_eq_of_lt hqn,hq]
    linarith
  have hgnz : ∀ i, g i ≠ 0 := by
    intro i
    by_cases h : flags ((q+i)%n)
    · simp [g,f,flagWeight,h]; linarith
    · simp [g,f,flagWeight,h]; linarith
  obtain ⟨k,hkn,hkneg,hkprefix⟩ := min_prefix_shift g n hn hgper hgtot hgneg hgnz
  let x := (q+k)%n
  have hxn : x<n := Nat.mod_lt _ hn
  have hx : flags x = true := by
    by_contra h
    have hh : flags x = false := Bool.eq_false_of_not_eq_true h
    simp [g,f,flagWeight,x,hh] at hkneg
    linarith
  refine ⟨x,hxn,hx,?_⟩
  intro r hr
  have h := hkprefix r (by omega)
  have heq : pref (fun i => g (k+1+i)) r =
      pref (fun i => flagWeight flags n δ (x+1+i)) r := by
    unfold pref
    apply sum_congr rfl
    intro i hi
    have hm : (q+(k+1+i))%n = (x+1+i)%n := by
      dsimp [x]
      rw [show q+(k+1+i) = (q+k)+(1+i) by omega]
      rw [show (q+k)%n+1+i = (q+k)%n+(1+i) by omega]
      exact (Nat.mod_add_mod _ _ _).symm
    simp [g,f,flagWeight,hm]
  rw [heq,prefix_sleep] at h
  linarith

#print axioms pref_add
#print axioms pref_shift_period
#print axioms min_prefix_shift
#print axioms weight_periodic
#print axioms prefix_active
#print axioms prefix_sleep
#print axioms select_active_cyclic_prefix
end SandpileCycle

