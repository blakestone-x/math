import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic



namespace PerfectOrder
open Finset
variable {V:Type*} [Fintype V] [DecidableEq V]
def clique (G:SimpleGraph V) (S:Finset V) : Prop := ∀ x∈S,∀ y∈S,x≠y→G.Adj x y
def stable (G:SimpleGraph V) (S:Finset V) : Prop := ∀ x∈S,∀ y∈S,x≠y→¬G.Adj x y
def hits (C:ℕ→Finset V) (t:ℕ) (v:V) : ℕ := ((range t).filter (fun k=>v∈C k)).card
omit [Fintype V] in theorem hits_zero (C:ℕ→Finset V) (v:V) : hits C 0 v=0 := by simp [hits]
omit [Fintype V] in theorem hits_succ (C:ℕ→Finset V) (t:ℕ) (v:V) :
    hits C (t+1) v=hits C t v+(if v∈C t then 1 else 0) := by
  rw [hits,range_add_one,filter_insert]
  split
  · rw [card_insert_of_notMem]
    · simp [hits]
    · simp
  · rfl
def mass (w:V→ℝ) (S:Finset V) : ℝ := ∑ v∈S,w v
def normalized (C:ℕ→Finset V) (d:ℝ) (t:ℕ) (v:V) : ℝ := (1-d)^hits C t v
def potential (C:ℕ→Finset V) (d:ℝ) (t:ℕ) : ℝ := mass (normalized C d t) univ
omit [Fintype V] in theorem normalized_succ (C:ℕ→Finset V) (d:ℝ) (t:ℕ) (v:V) :
    normalized C d (t+1) v=if v∈C t then (1-d)*normalized C d t v else normalized C d t v := by
  rw [normalized,hits_succ]
  by_cases h:v∈C t <;> simp [h,normalized,pow_succ,mul_comm]
theorem potential_zero (C:ℕ→Finset V) (d:ℝ) : potential C d 0=Fintype.card V := by
  simp [potential,mass,normalized,hits_zero]
theorem potential_succ (C:ℕ→Finset V) (d:ℝ) (t:ℕ) :
    potential C d (t+1)=potential C d t-d*mass (normalized C d t) (C t) := by
  unfold potential mass
  simp_rw [normalized_succ]
  have h : ∀ v:V, (if v∈C t then (1-d)*normalized C d t v else normalized C d t v)=
      normalized C d t v-(if v∈C t then d*normalized C d t v else 0) := by
    intro v
    split <;> ring
  simp_rw [h,sum_sub_distrib]
  congr 1
  rw [←sum_filter]
  simp [mul_sum]
omit [Fintype V] in theorem normalized_nonneg (C:ℕ→Finset V) (d:ℝ) (hd:d≤1) (t:ℕ) (v:V) :
    0≤normalized C d t v:=pow_nonneg (by linarith) _
theorem potential_nonneg (C:ℕ→Finset V) (d:ℝ) (hd:d≤1) (t:ℕ) :
    0≤potential C d t := by
  exact sum_nonneg fun v _=>normalized_nonneg C d hd t v
theorem normalized_le_potential (C:ℕ→Finset V) (d:ℝ) (hd:d≤1) (t:ℕ) (v:V) :
    normalized C d t v≤potential C d t := by
  exact single_le_sum (fun j _=>normalized_nonneg C d hd t j) (mem_univ v)
theorem potential_bound (C:ℕ→Finset V) (d a:ℝ) (hd:0≤d) (ha:0≤1-d*a)
    (hC:∀ t,a*potential C d t≤mass (normalized C d t) (C t)) (T:ℕ) :
    potential C d T≤Fintype.card V*(1-d*a)^T := by
  induction T with
  | zero => simp [potential_zero]
  | succ t ih =>
    rw [potential_succ,pow_succ,←mul_assoc]
    calc
      potential C d t-d*mass (normalized C d t) (C t)≤(1-d*a)*potential C d t := by
        have hh:=mul_le_mul_of_nonneg_left (hC t) hd
        nlinarith
      _≤Fintype.card V*(1-d*a)^t*(1-d*a) := by
        rw [mul_comm (1-d*a)]
        exact mul_le_mul_of_nonneg_right ih ha
end PerfectOrder

#print axioms PerfectOrder.clique
#print axioms PerfectOrder.stable
#print axioms PerfectOrder.hits
#print axioms PerfectOrder.hits_zero
#print axioms PerfectOrder.hits_succ
#print axioms PerfectOrder.mass
#print axioms PerfectOrder.normalized
#print axioms PerfectOrder.potential
#print axioms PerfectOrder.normalized_succ
#print axioms PerfectOrder.potential_zero
#print axioms PerfectOrder.potential_succ
#print axioms PerfectOrder.normalized_nonneg
#print axioms PerfectOrder.potential_nonneg
#print axioms PerfectOrder.normalized_le_potential
#print axioms PerfectOrder.potential_bound
