import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Rat.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Pi
import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
open scoped BigOperators Topology
open Filter
namespace AldousFourPoint
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 4096
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

def rankXor (s r : Fin 4) : Fin 4 :=
  ![![0,1,2,3],![1,0,3,2],![2,3,0,1],![3,2,1,0]] s r

def distances (s t : Fin 4) : ℕ :=
  ![![0,100,102,104],![100,0,105,103],![102,105,0,101],![104,103,101,0]] s t

theorem distance_symm (s t : Fin 4) : distances s t = distances t s := by fin_cases s <;> fin_cases t <;> decide
theorem distance_zero (s t : Fin 4) : distances s t = 0 ↔ s=t := by fin_cases s <;> fin_cases t <;> decide
theorem distance_triangle (s t u : Fin 4) : distances s u ≤ distances s t + distances t u := by
  fin_cases s <;> fin_cases t <;> fin_cases u <;> decide
theorem distance_distinct : ∀ s t u v : Fin 4, s<t → u<v → distances s t = distances u v → s=u ∧ t=v := by decide +kernel
theorem rank_orders (s : Fin 4) (r q : Fin 4) :
    distances s (rankXor s r) < distances s (rankXor s q) ↔ r<q := by
  fin_cases s <;> fin_cases r <;> fin_cases q <;> decide
theorem rank_involution (s t : Fin 4) : rankXor s (rankXor s t) = t := by
  fin_cases s <;> fin_cases t <;> decide

abbrev Vec := Fin 4 → ℝ
abbrev Mat := Fin 4 → Fin 4 → ℝ
def U : Vec := fun _ => 1/4
def A : Vec := ![1,-1,1,-1]
def B : Vec := ![1,1,-1,-1]
def C : Vec := ![1,-1,-1,1]

def pref (x : Vec) (s : Fin 4) (i : Fin 5) : ℝ :=
  ![0, x (rankXor s 0), x (rankXor s 0)+x (rankXor s 1),
    x (rankXor s 0)+x (rankXor s 1)+x (rankXor s 2),
    x (rankXor s 0)+x (rankXor s 1)+x (rankXor s 2)+x (rankXor s 3)] i

def prev (r : Fin 4) : Fin 5 := ![0,1,2,3] r
def next (r : Fin 4) : Fin 5 := ![1,2,3,4] r

def transition (F : ℝ → ℝ) (x : Vec) : Mat :=
  fun s t => F (pref x s (next (rankXor s t))) - F (pref x s (prev (rankXor s t)))

def dTransition (f : ℝ → ℝ) (h : Vec) : Mat :=
  fun s t => f (pref U s (next (rankXor s t))) * pref h s (next (rankXor s t)) -
    f (pref U s (prev (rankXor s t))) * pref h s (prev (rankXor s t))

def rowAction (x : Vec) (P : Mat) : Vec := fun t => ∑ s, x s * P s t

def sum4 (x : Vec) : ℝ := x 0+x 1+x 2+x 3
def aCoeff (x : Vec) : ℝ := (x 0-x 1+x 2-x 3)/4
def bCoeff (x : Vec) : ℝ := (x 0+x 1-x 2-x 3)/4
def cCoeff (x : Vec) : ℝ := (x 0-x 1-x 2+x 3)/4

theorem sum_univ4 (x : Fin 4 → ℝ) : ∑ s, x s = sum4 x := by
  simp [Fin.sum_univ_succ,sum4]; ring
theorem reconstruction (x : Vec) (hx : sum4 x=0) (t : Fin 4) :
    x t = aCoeff x*A t+bCoeff x*B t+cCoeff x*C t := by
  unfold sum4 at hx
  fin_cases t <;> simp [aCoeff,bCoeff,cCoeff,A,B,C] <;> linarith [hx]

theorem pref_uniform (s : Fin 4) (i : Fin 5) : pref U s i = i.val/4 := by
  fin_cases s <;> fin_cases i
  · change (0 : ℝ) = ((0:ℕ):ℝ)/4
    norm_num
  · change ((1/4) : ℝ) = ((1:ℕ):ℝ)/4
    norm_num
  · change ((1/4)+(1/4) : ℝ) = (2:ℝ)/4
    norm_num
  · change ((1/4)+(1/4)+(1/4) : ℝ) = (3:ℝ)/4
    norm_num
  · change ((1/4)+(1/4)+(1/4)+(1/4) : ℝ) = (4:ℝ)/4
    norm_num
  · change (0 : ℝ) = ((0:ℕ):ℝ)/4
    norm_num
  · change ((1/4) : ℝ) = ((1:ℕ):ℝ)/4
    norm_num
  · change ((1/4)+(1/4) : ℝ) = (2:ℝ)/4
    norm_num
  · change ((1/4)+(1/4)+(1/4) : ℝ) = (3:ℝ)/4
    norm_num
  · change ((1/4)+(1/4)+(1/4)+(1/4) : ℝ) = (4:ℝ)/4
    norm_num
  · change (0 : ℝ) = ((0:ℕ):ℝ)/4
    norm_num
  · change ((1/4) : ℝ) = ((1:ℕ):ℝ)/4
    norm_num
  · change ((1/4)+(1/4) : ℝ) = (2:ℝ)/4
    norm_num
  · change ((1/4)+(1/4)+(1/4) : ℝ) = (3:ℝ)/4
    norm_num
  · change ((1/4)+(1/4)+(1/4)+(1/4) : ℝ) = (4:ℝ)/4
    norm_num
  · change (0 : ℝ) = ((0:ℕ):ℝ)/4
    norm_num
  · change ((1/4) : ℝ) = ((1:ℕ):ℝ)/4
    norm_num
  · change ((1/4)+(1/4) : ℝ) = (2:ℝ)/4
    norm_num
  · change ((1/4)+(1/4)+(1/4) : ℝ) = (3:ℝ)/4
    norm_num
  · change ((1/4)+(1/4)+(1/4)+(1/4) : ℝ) = (4:ℝ)/4
    norm_num

theorem transition_row_sum (F : ℝ → ℝ) (x : Vec) (s : Fin 4) (hx : sum4 x=1)
    (h0 : F 0=0) (h1 : F 1=1) :
    ∑ t, transition F x s t = 1 := by
  rw [sum_univ4]
  unfold sum4 at hx
  have hs1 : x 1+x 0+x 3+x 2=1 := by linarith
  have hs2 : x 2+x 3+x 0+x 1=1 := by linarith
  have hs3 : x 3+x 2+x 1+x 0=1 := by linarith
  fin_cases s
  · change (F (x 0)-F (0))+(F (x 0+x 1)-F (x 0))+(F (x 0+x 1+x 2)-F (x 0+x 1))+(F (x 0+x 1+x 2+x 3)-F (x 0+x 1+x 2)) = 1
    rw [h0,hx,h1]
    ring
  · change (F (x 1+x 0)-F (x 1))+(F (x 1)-F (0))+(F (x 1+x 0+x 3+x 2)-F (x 1+x 0+x 3))+(F (x 1+x 0+x 3)-F (x 1+x 0)) = 1
    rw [h0,hs1,h1]
    ring
  · change (F (x 2+x 3+x 0)-F (x 2+x 3))+(F (x 2+x 3+x 0+x 1)-F (x 2+x 3+x 0))+(F (x 2)-F (0))+(F (x 2+x 3)-F (x 2)) = 1
    rw [h0,hs2,h1]
    ring
  · change (F (x 3+x 2+x 1+x 0)-F (x 3+x 2+x 1))+(F (x 3+x 2+x 1)-F (x 3+x 2))+(F (x 3+x 2)-F (x 3))+(F (x 3)-F (0)) = 1
    rw [h0,hs3,h1]
    ring

theorem uniform_fixed (F : ℝ → ℝ) (h0 : F 0=0) (h1 : F 1=1) (t : Fin 4) :
    rowAction U (transition F U) t = U t := by
  unfold rowAction
  rw [sum_univ4]
  fin_cases t
  · change (1/4)*(F ((1/4))-F (0))+(1/4)*(F ((1/4)+(1/4))-F ((1/4)))+(1/4)*(F ((1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)))+(1/4)*(F ((1/4)+(1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)+(1/4))) = 1/4
    norm_num [h0,h1]
    ring
  · change (1/4)*(F ((1/4)+(1/4))-F ((1/4)))+(1/4)*(F ((1/4))-F (0))+(1/4)*(F ((1/4)+(1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)+(1/4)))+(1/4)*(F ((1/4)+(1/4)+(1/4))-F ((1/4)+(1/4))) = 1/4
    norm_num [h0,h1]
    ring
  · change (1/4)*(F ((1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)))+(1/4)*(F ((1/4)+(1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)+(1/4)))+(1/4)*(F ((1/4))-F (0))+(1/4)*(F ((1/4)+(1/4))-F ((1/4))) = 1/4
    norm_num [h0,h1]
    ring
  · change (1/4)*(F ((1/4)+(1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)+(1/4)))+(1/4)*(F ((1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)))+(1/4)*(F ((1/4)+(1/4))-F ((1/4)))+(1/4)*(F ((1/4))-F (0)) = 1/4
    norm_num [h0,h1]
    ring

def eA (F : ℝ → ℝ) := 2*F (1/4)-2*F (1/2)+2*F (3/4)-1
def eB (F : ℝ → ℝ) := 2*F (1/2)-1
def eC (F : ℝ → ℝ) := 1+2*F (1/4)-2*F (3/4)
def bA (f : ℝ → ℝ) := (f (1/4)+f (3/4))/2
def bB (f : ℝ → ℝ) := f (1/2)
def bC (f : ℝ → ℝ) := (f (1/4)+f (3/4))/2

theorem row0 (F : ℝ → ℝ) (x : Vec) : rowAction x (transition F U) 0 = x 0*(F (1/4)-F 0)+x 1*(F (1/2)-F (1/4))+x 2*(F (3/4)-F (1/2))+x 3*(F 1-F (3/4)) := by
  unfold rowAction
  rw [sum_univ4]
  change x 0*(F ((1/4))-F (0))+x 1*(F ((1/4)+(1/4))-F ((1/4)))+x 2*(F ((1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)))+x 3*(F ((1/4)+(1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)+(1/4))) = x 0*(F (1/4)-F 0)+x 1*(F (1/2)-F (1/4))+x 2*(F (3/4)-F (1/2))+x 3*(F 1-F (3/4))
  norm_num

theorem row1 (F : ℝ → ℝ) (x : Vec) : rowAction x (transition F U) 1 = x 0*(F (1/2)-F (1/4))+x 1*(F (1/4)-F 0)+x 2*(F 1-F (3/4))+x 3*(F (3/4)-F (1/2)) := by
  unfold rowAction
  rw [sum_univ4]
  change x 0*(F ((1/4)+(1/4))-F ((1/4)))+x 1*(F ((1/4))-F (0))+x 2*(F ((1/4)+(1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)+(1/4)))+x 3*(F ((1/4)+(1/4)+(1/4))-F ((1/4)+(1/4))) = x 0*(F (1/2)-F (1/4))+x 1*(F (1/4)-F 0)+x 2*(F 1-F (3/4))+x 3*(F (3/4)-F (1/2))
  norm_num

theorem row2 (F : ℝ → ℝ) (x : Vec) : rowAction x (transition F U) 2 = x 0*(F (3/4)-F (1/2))+x 1*(F 1-F (3/4))+x 2*(F (1/4)-F 0)+x 3*(F (1/2)-F (1/4)) := by
  unfold rowAction
  rw [sum_univ4]
  change x 0*(F ((1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)))+x 1*(F ((1/4)+(1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)+(1/4)))+x 2*(F ((1/4))-F (0))+x 3*(F ((1/4)+(1/4))-F ((1/4))) = x 0*(F (3/4)-F (1/2))+x 1*(F 1-F (3/4))+x 2*(F (1/4)-F 0)+x 3*(F (1/2)-F (1/4))
  norm_num

theorem row3 (F : ℝ → ℝ) (x : Vec) : rowAction x (transition F U) 3 = x 0*(F 1-F (3/4))+x 1*(F (3/4)-F (1/2))+x 2*(F (1/2)-F (1/4))+x 3*(F (1/4)-F 0) := by
  unfold rowAction
  rw [sum_univ4]
  change x 0*(F ((1/4)+(1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)+(1/4)))+x 1*(F ((1/4)+(1/4)+(1/4))-F ((1/4)+(1/4)))+x 2*(F ((1/4)+(1/4))-F ((1/4)))+x 3*(F ((1/4))-F (0)) = x 0*(F 1-F (3/4))+x 1*(F (3/4)-F (1/2))+x 2*(F (1/2)-F (1/4))+x 3*(F (1/4)-F 0)
  norm_num

theorem drow0 (f : ℝ → ℝ) (h : Vec) : rowAction U (dTransition f h) 0 = (1/4)*(f (1/4)*(h 0)-f 0*(0))+(1/4)*(f (1/2)*(h 1+h 0)-f (1/4)*(h 1))+(1/4)*(f (3/4)*(h 2+h 3+h 0)-f (1/2)*(h 2+h 3))+(1/4)*(f 1*(h 3+h 2+h 1+h 0)-f (3/4)*(h 3+h 2+h 1)) := by
  unfold rowAction
  rw [sum_univ4]
  change (1/4)*(f ((1/4))*(h 0)-f (0)*(0))+(1/4)*(f ((1/4)+(1/4))*(h 1+h 0)-f ((1/4))*(h 1))+(1/4)*(f ((1/4)+(1/4)+(1/4))*(h 2+h 3+h 0)-f ((1/4)+(1/4))*(h 2+h 3))+(1/4)*(f ((1/4)+(1/4)+(1/4)+(1/4))*(h 3+h 2+h 1+h 0)-f ((1/4)+(1/4)+(1/4))*(h 3+h 2+h 1)) = (1/4)*(f (1/4)*(h 0)-f 0*(0))+(1/4)*(f (1/2)*(h 1+h 0)-f (1/4)*(h 1))+(1/4)*(f (3/4)*(h 2+h 3+h 0)-f (1/2)*(h 2+h 3))+(1/4)*(f 1*(h 3+h 2+h 1+h 0)-f (3/4)*(h 3+h 2+h 1))
  norm_num

theorem drow1 (f : ℝ → ℝ) (h : Vec) : rowAction U (dTransition f h) 1 = (1/4)*(f (1/2)*(h 0+h 1)-f (1/4)*(h 0))+(1/4)*(f (1/4)*(h 1)-f 0*(0))+(1/4)*(f 1*(h 2+h 3+h 0+h 1)-f (3/4)*(h 2+h 3+h 0))+(1/4)*(f (3/4)*(h 3+h 2+h 1)-f (1/2)*(h 3+h 2)) := by
  unfold rowAction
  rw [sum_univ4]
  change (1/4)*(f ((1/4)+(1/4))*(h 0+h 1)-f ((1/4))*(h 0))+(1/4)*(f ((1/4))*(h 1)-f (0)*(0))+(1/4)*(f ((1/4)+(1/4)+(1/4)+(1/4))*(h 2+h 3+h 0+h 1)-f ((1/4)+(1/4)+(1/4))*(h 2+h 3+h 0))+(1/4)*(f ((1/4)+(1/4)+(1/4))*(h 3+h 2+h 1)-f ((1/4)+(1/4))*(h 3+h 2)) = (1/4)*(f (1/2)*(h 0+h 1)-f (1/4)*(h 0))+(1/4)*(f (1/4)*(h 1)-f 0*(0))+(1/4)*(f 1*(h 2+h 3+h 0+h 1)-f (3/4)*(h 2+h 3+h 0))+(1/4)*(f (3/4)*(h 3+h 2+h 1)-f (1/2)*(h 3+h 2))
  norm_num

theorem drow2 (f : ℝ → ℝ) (h : Vec) : rowAction U (dTransition f h) 2 = (1/4)*(f (3/4)*(h 0+h 1+h 2)-f (1/2)*(h 0+h 1))+(1/4)*(f 1*(h 1+h 0+h 3+h 2)-f (3/4)*(h 1+h 0+h 3))+(1/4)*(f (1/4)*(h 2)-f 0*(0))+(1/4)*(f (1/2)*(h 3+h 2)-f (1/4)*(h 3)) := by
  unfold rowAction
  rw [sum_univ4]
  change (1/4)*(f ((1/4)+(1/4)+(1/4))*(h 0+h 1+h 2)-f ((1/4)+(1/4))*(h 0+h 1))+(1/4)*(f ((1/4)+(1/4)+(1/4)+(1/4))*(h 1+h 0+h 3+h 2)-f ((1/4)+(1/4)+(1/4))*(h 1+h 0+h 3))+(1/4)*(f ((1/4))*(h 2)-f (0)*(0))+(1/4)*(f ((1/4)+(1/4))*(h 3+h 2)-f ((1/4))*(h 3)) = (1/4)*(f (3/4)*(h 0+h 1+h 2)-f (1/2)*(h 0+h 1))+(1/4)*(f 1*(h 1+h 0+h 3+h 2)-f (3/4)*(h 1+h 0+h 3))+(1/4)*(f (1/4)*(h 2)-f 0*(0))+(1/4)*(f (1/2)*(h 3+h 2)-f (1/4)*(h 3))
  norm_num

theorem drow3 (f : ℝ → ℝ) (h : Vec) : rowAction U (dTransition f h) 3 = (1/4)*(f 1*(h 0+h 1+h 2+h 3)-f (3/4)*(h 0+h 1+h 2))+(1/4)*(f (3/4)*(h 1+h 0+h 3)-f (1/2)*(h 1+h 0))+(1/4)*(f (1/2)*(h 2+h 3)-f (1/4)*(h 2))+(1/4)*(f (1/4)*(h 3)-f 0*(0)) := by
  unfold rowAction
  rw [sum_univ4]
  change (1/4)*(f ((1/4)+(1/4)+(1/4)+(1/4))*(h 0+h 1+h 2+h 3)-f ((1/4)+(1/4)+(1/4))*(h 0+h 1+h 2))+(1/4)*(f ((1/4)+(1/4)+(1/4))*(h 1+h 0+h 3)-f ((1/4)+(1/4))*(h 1+h 0))+(1/4)*(f ((1/4)+(1/4))*(h 2+h 3)-f ((1/4))*(h 2))+(1/4)*(f ((1/4))*(h 3)-f (0)*(0)) = (1/4)*(f 1*(h 0+h 1+h 2+h 3)-f (3/4)*(h 0+h 1+h 2))+(1/4)*(f (3/4)*(h 1+h 0+h 3)-f (1/2)*(h 1+h 0))+(1/4)*(f (1/2)*(h 2+h 3)-f (1/4)*(h 2))+(1/4)*(f (1/4)*(h 3)-f 0*(0))
  norm_num

theorem aCoeff_transition (F : ℝ → ℝ) (x : Vec) (h0 : F 0=0) (h1 : F 1=1) :
    aCoeff (rowAction x (transition F U)) = eA F * aCoeff x := by
  unfold aCoeff eA
  rw [row0,row1,row2,row3,h0,h1]
  ring
theorem aCoeff_dTransition (f : ℝ → ℝ) (h : Vec) (h0 : f 0=0) (h1 : f 1=0) :
    aCoeff (rowAction U (dTransition f h)) = bA f * aCoeff h := by
  unfold aCoeff bA
  rw [drow0,drow1,drow2,drow3,h0,h1]
  ring

theorem bCoeff_transition (F : ℝ → ℝ) (x : Vec) (h0 : F 0=0) (h1 : F 1=1) :
    bCoeff (rowAction x (transition F U)) = eB F * bCoeff x := by
  unfold bCoeff eB
  rw [row0,row1,row2,row3,h0,h1]
  ring
theorem bCoeff_dTransition (f : ℝ → ℝ) (h : Vec) (h0 : f 0=0) (h1 : f 1=0) :
    bCoeff (rowAction U (dTransition f h)) = bB f * bCoeff h := by
  unfold bCoeff bB
  rw [drow0,drow1,drow2,drow3,h0,h1]
  ring

theorem cCoeff_transition (F : ℝ → ℝ) (x : Vec) (h0 : F 0=0) (h1 : F 1=1) :
    cCoeff (rowAction x (transition F U)) = eC F * cCoeff x := by
  unfold cCoeff eC
  rw [row0,row1,row2,row3,h0,h1]
  ring
theorem cCoeff_dTransition (f : ℝ → ℝ) (h : Vec) (h0 : f 0=0) (h1 : f 1=0) :
    cCoeff (rowAction U (dTransition f h)) = bC f * cCoeff h := by
  unfold cCoeff bC
  rw [drow0,drow1,drow2,drow3,h0,h1]
  ring
def F66 (t : ℝ) : ℝ :=
  ∑ i ∈ Finset.range 27, (Nat.choose 66 (i+40) : ℝ)*t^(i+40)*(1-t)^(66-(i+40))

def f66 (t : ℝ) : ℝ :=
  ∑ i ∈ Finset.range 27, (Nat.choose 66 (i+40) : ℝ)*
    (((i+40:ℕ):ℝ)*t^((i+40)-1)*(1-t)^(66-(i+40)) -
    t^(i+40)*((66-(i+40):ℕ):ℝ)*(1-t)^((66-(i+40))-1))

theorem term_hasDerivAt (a : ℝ) (v w : ℕ) (t : ℝ) :
    HasDerivAt (fun z : ℝ => a*z^v*(1-z)^w)
      (a*((v:ℝ)*t^(v-1)*(1-t)^w-t^v*(w:ℝ)*(1-t)^(w-1))) t := by
  have h1 := (hasDerivAt_id t).pow v
  have h2 := ((hasDerivAt_id t).const_sub (1:ℝ)).pow w
  have hh := (h1.mul h2).const_mul a
  convert hh using 1
  · funext z
    change a*z^v*(1-z)^w = a*(z^v*(1-z)^w)
    ring
  · change a*((v:ℝ)*t^(v-1)*(1-t)^w-t^v*(w:ℝ)*(1-t)^(w-1)) =
      a*((v:ℝ)*t^(v-1)*1*(1-t)^w + t^v*((w:ℝ)*(1-t)^(w-1)*(-1)))
    ring

theorem F66_hasDerivAt (t : ℝ) : HasDerivAt F66 (f66 t) t := by
  unfold F66 f66
  have h : ∀ i ∈ Finset.range 27,
    HasDerivAt (fun z : ℝ => (Nat.choose 66 (i+40) : ℝ)*z^(i+40)*(1-z)^(66-(i+40)))
      ((Nat.choose 66 (i+40) : ℝ)*
      (((i+40:ℕ):ℝ)*t^((i+40)-1)*(1-t)^(66-(i+40)) -
      t^(i+40)*((66-(i+40):ℕ):ℝ)*(1-t)^((66-(i+40))-1))) t :=
    fun i _ => term_hasDerivAt _ _ _ _
  exact HasDerivAt.fun_sum h

def fastC (n k : ℕ) : ℕ := n.descFactorial k / k.factorial

def F66Q (t : ℚ) : ℚ :=
  ∑ i ∈ Finset.range 27, (fastC 66 (i+40) : ℚ)*t^(i+40)*(1-t)^(66-(i+40))
def f66Q (t : ℚ) : ℚ :=
  ∑ i ∈ Finset.range 27, (fastC 66 (i+40) : ℚ)*
    (((i+40:ℕ):ℚ)*t^((i+40)-1)*(1-t)^(66-(i+40)) -
    t^(i+40)*((66-(i+40):ℕ):ℚ)*(1-t)^((66-(i+40))-1))

theorem F66_cast (t : ℚ) : F66 (t:ℝ) = (F66Q t:ℝ) := by
  unfold F66 F66Q
  simp_rw [Nat.choose_eq_descFactorial_div_factorial]
  push_cast
  rfl
theorem f66_cast (t : ℚ) : f66 (t:ℝ) = (f66Q t:ℝ) := by
  unfold f66 f66Q
  simp_rw [Nat.choose_eq_descFactorial_div_factorial]
  push_cast
  rfl
theorem F66Q_zero : F66Q 0=0 := by decide +kernel
theorem F66Q_one : F66Q 1=1 := by decide +kernel
theorem f66Q_zero : f66Q 0=0 := by decide +kernel
theorem f66Q_one : f66Q 1=0 := by decide +kernel

theorem F66Q_values :
    F66Q (1/4) = 5309808287155508992984350880240/5444517870735015415413993718908291383296 ∧
    F66Q (1/2) = 296336844041332410334036940137997271040/5444517870735015415413993718908291383296 ∧
    F66Q (3/4) = 5426636484977372286387735465507728144112/5444517870735015415413993718908291383296 := by
  decide +kernel
theorem f66Q_values :
    f66Q (1/4) = 672794914275871999071892094234880/5444517870735015415413993718908291383296 ∧
    f66Q (1/2) = 9765169710707482068589918221828662231040/5444517870735015415413993718908291383296 ∧
    f66Q (3/4) = 1072652406113051073176296219356836586240/5444517870735015415413993718908291383296 := by
  decide +kernel
def line (h : Vec) (z : ℝ) : Vec := fun t => U t+z*h t

theorem pref_line (h : Vec) (z : ℝ) (s : Fin 4) (i : Fin 5) :
    pref (line h z) s i = pref U s i + z*pref h s i := by
  fin_cases s <;> fin_cases i
  · change 0 = (0) + z*(0)
    ring
  · change (1/4+z*h 0) = ((1/4)) + z*(h 0)
    ring
  · change (1/4+z*h 0)+(1/4+z*h 1) = ((1/4)+(1/4)) + z*(h 0+h 1)
    ring
  · change (1/4+z*h 0)+(1/4+z*h 1)+(1/4+z*h 2) = ((1/4)+(1/4)+(1/4)) + z*(h 0+h 1+h 2)
    ring
  · change (1/4+z*h 0)+(1/4+z*h 1)+(1/4+z*h 2)+(1/4+z*h 3) = ((1/4)+(1/4)+(1/4)+(1/4)) + z*(h 0+h 1+h 2+h 3)
    ring
  · change 0 = (0) + z*(0)
    ring
  · change (1/4+z*h 1) = ((1/4)) + z*(h 1)
    ring
  · change (1/4+z*h 1)+(1/4+z*h 0) = ((1/4)+(1/4)) + z*(h 1+h 0)
    ring
  · change (1/4+z*h 1)+(1/4+z*h 0)+(1/4+z*h 3) = ((1/4)+(1/4)+(1/4)) + z*(h 1+h 0+h 3)
    ring
  · change (1/4+z*h 1)+(1/4+z*h 0)+(1/4+z*h 3)+(1/4+z*h 2) = ((1/4)+(1/4)+(1/4)+(1/4)) + z*(h 1+h 0+h 3+h 2)
    ring
  · change 0 = (0) + z*(0)
    ring
  · change (1/4+z*h 2) = ((1/4)) + z*(h 2)
    ring
  · change (1/4+z*h 2)+(1/4+z*h 3) = ((1/4)+(1/4)) + z*(h 2+h 3)
    ring
  · change (1/4+z*h 2)+(1/4+z*h 3)+(1/4+z*h 0) = ((1/4)+(1/4)+(1/4)) + z*(h 2+h 3+h 0)
    ring
  · change (1/4+z*h 2)+(1/4+z*h 3)+(1/4+z*h 0)+(1/4+z*h 1) = ((1/4)+(1/4)+(1/4)+(1/4)) + z*(h 2+h 3+h 0+h 1)
    ring
  · change 0 = (0) + z*(0)
    ring
  · change (1/4+z*h 3) = ((1/4)) + z*(h 3)
    ring
  · change (1/4+z*h 3)+(1/4+z*h 2) = ((1/4)+(1/4)) + z*(h 3+h 2)
    ring
  · change (1/4+z*h 3)+(1/4+z*h 2)+(1/4+z*h 1) = ((1/4)+(1/4)+(1/4)) + z*(h 3+h 2+h 1)
    ring
  · change (1/4+z*h 3)+(1/4+z*h 2)+(1/4+z*h 1)+(1/4+z*h 0) = ((1/4)+(1/4)+(1/4)+(1/4)) + z*(h 3+h 2+h 1+h 0)
    ring

theorem pref_hasDerivAt (h : Vec) (s : Fin 4) (i : Fin 5) :
    HasDerivAt (fun z => pref (line h z) s i) (pref h s i) 0 := by
  simp_rw [pref_line]
  have hh := ((hasDerivAt_id (0:ℝ)).mul_const (pref h s i)).const_add (pref U s i)
  simpa only [id,one_mul] using hh

theorem transition_hasDerivAt (F f : ℝ → ℝ)
    (hf : ∀ t, HasDerivAt F (f t) t) (h : Vec) (s t : Fin 4) :
    HasDerivAt (fun z => transition F (line h z) s t) (dTransition f h s t) 0 := by
  let i := next (rankXor s t)
  let j := prev (rankXor s t)
  have hz : line h 0 = U := by funext t; simp [line]
  have h1 := (hf (pref U s i))
  have h2 := (hf (pref U s j))
  have hp1 := pref_hasDerivAt h s i
  have hp2 := pref_hasDerivAt h s j
  have h1' : HasDerivAt F (f (pref U s i)) ((fun z => pref (line h z) s i) 0) := by simpa only [hz] using h1
  have h2' : HasDerivAt F (f (pref U s j)) ((fun z => pref (line h z) s j) 0) := by simpa only [hz] using h2
  exact (h1'.comp 0 hp1).sub (h2'.comp 0 hp2)

theorem F66_transition_hasDerivAt (h : Vec) (s t : Fin 4) :
    HasDerivAt (fun z => transition F66 (line h z) s t) (dTransition f66 h s t) 0 :=
  transition_hasDerivAt F66 f66 F66_hasDerivAt h s t

theorem stationary_tangent_identity (F f : ℝ → ℝ)
    (hf : ∀ t, HasDerivAt F (f t) t) (h g : Vec) (γ : ℝ → Vec)
    (hγ : γ 0 = U)
    (hder : ∀ t, HasDerivAt (fun z => γ z t) (g t) 0)
    (hstat : ∀ᶠ z in nhds (0:ℝ), ∀ t,
      rowAction (γ z) (transition F (line h z)) t = γ z t) (t : Fin 4) :
    g t - rowAction g (transition F U) t = rowAction U (dTransition f h) t := by
  have hz : line h 0 = U := by funext t; simp [line]
  have hterm : ∀ s ∈ (Finset.univ : Finset (Fin 4)),
      HasDerivAt (fun z => γ z s * transition F (line h z) s t)
        (g s * transition F U s t + U s * dTransition f h s t) 0 := by
    intro s hs
    have hh := (hder s).mul (transition_hasDerivAt F f hf h s t)
    simpa only [Pi.mul_apply,hγ,hz] using hh
  have hsum := HasDerivAt.fun_sum hterm
  have heq : (fun z => γ z t) =ᶠ[nhds (0:ℝ)]
      (fun z => ∑ s, γ z s * transition F (line h z) s t) :=
    hstat.mono fun z hz => (hz t).symm
  have hnew := hsum.congr_of_eventuallyEq heq
  have hd := (hder t).unique hnew
  rw [Finset.sum_add_distrib] at hd
  unfold rowAction
  linarith

theorem stationary_tangent_sum (g : Vec) (γ : ℝ → Vec)
    (hder : ∀ t, HasDerivAt (fun z => γ z t) (g t) 0)
    (hnorm : ∀ᶠ z in nhds (0:ℝ), ∑ t, γ z t = 1) :
    sum4 g=0 := by
  have hh := HasDerivAt.fun_sum (u := (Finset.univ : Finset (Fin 4))) (fun t _ => hder t)
  have heq : (fun _ : ℝ => (1:ℝ)) =ᶠ[nhds (0:ℝ)] (fun z => ∑ t, γ z t) :=
    hnorm.mono fun z hz => hz.symm
  have hd := (hh.congr_of_eventuallyEq heq).unique (hasDerivAt_const 0 (1:ℝ))
  rwa [sum_univ4] at hd

theorem F66_zero : F66 0=0 := by
  have h := F66_cast 0
  rw [F66Q_zero] at h
  simpa using h
theorem F66_one : F66 1=1 := by
  have h := F66_cast 1
  rw [F66Q_one] at h
  simpa using h
theorem f66_zero : f66 0=0 := by
  have h := f66_cast 0
  rw [f66Q_zero] at h
  simpa using h
theorem f66_one : f66 1=0 := by
  have h := f66_cast 1
  rw [f66Q_one] at h
  simpa using h

theorem F66_values :
    F66 (1/4) = 5309808287155508992984350880240/5444517870735015415413993718908291383296 ∧
    F66 (1/2) = 296336844041332410334036940137997271040/5444517870735015415413993718908291383296 ∧
    F66 (3/4) = 5426636484977372286387735465507728144112/5444517870735015415413993718908291383296 := by
  constructor
  · have h := F66_cast (1/4)
    rw [F66Q_values.1] at h
    push_cast at h
    exact h
  constructor
  · have h := F66_cast (1/2)
    rw [F66Q_values.2.1] at h
    push_cast at h
    exact h
  · have h := F66_cast (3/4)
    rw [F66Q_values.2.2] at h
    push_cast at h
    exact h

theorem f66_values :
    f66 (1/4) = 672794914275871999071892094234880/5444517870735015415413993718908291383296 ∧
    f66 (1/2) = 9765169710707482068589918221828662231040/5444517870735015415413993718908291383296 ∧
    f66 (3/4) = 1072652406113051073176296219356836586240/5444517870735015415413993718908291383296 := by
  constructor
  · have h := f66_cast (1/4)
    rw [f66Q_values.1] at h
    push_cast at h
    exact h
  constructor
  · have h := f66_cast (1/2)
    rw [f66Q_values.2.1] at h
    push_cast at h
    exact h
  · have h := f66_cast (3/4)
    rw [f66Q_values.2.2] at h
    push_cast at h
    exact h

def vA (F f : ℝ → ℝ) := bA f/(1-eA F)
def vB (F f : ℝ → ℝ) := bB f/(1-eB F)
def vC (F f : ℝ → ℝ) := bC f/(1-eC F)

theorem exact_e_denoms :
    0<1-eA F66 ∧ 0<1-eB F66 ∧ 0<1-eC F66 := by
  rcases F66_values with ⟨h1,h2,h3⟩
  norm_num [eA,eB,eC,h1,h2,h3]

theorem exact_v_bounds :
    (0<vA F66 f66 ∧ vA F66 f66 < 86/100) ∧
    (0<vB F66 f66 ∧ vB F66 f66 < 95/100) ∧
    (0<vC F66 f66 ∧ vC F66 f66 < 5/100) := by
  rcases F66_values with ⟨h1,h2,h3⟩
  rcases f66_values with ⟨g1,g2,g3⟩
  norm_num [vA,vB,vC,eA,eB,eC,bA,bB,bC,h1,h2,h3,g1,g2,g3]

theorem tangent_diagonal (F f : ℝ → ℝ) (h g : Vec)
    (F0 : F 0=0) (F1 : F 1=1) (f0 : f 0=0) (f1 : f 1=0)
    (e1 : 0<1-eA F) (e2 : 0<1-eB F) (e3 : 0<1-eC F)
    (hstat : ∀ t, g t - rowAction g (transition F U) t = rowAction U (dTransition f h) t) :
    aCoeff g = vA F f*aCoeff h ∧ bCoeff g = vB F f*bCoeff h ∧ cCoeff g = vC F f*cCoeff h := by
  have ha : aCoeff g-aCoeff (rowAction g (transition F U)) = aCoeff (rowAction U (dTransition f h)) := by
    unfold aCoeff
    linarith only [hstat 0,hstat 1,hstat 2,hstat 3]
  have hb : bCoeff g-bCoeff (rowAction g (transition F U)) = bCoeff (rowAction U (dTransition f h)) := by
    unfold bCoeff
    linarith only [hstat 0,hstat 1,hstat 2,hstat 3]
  have hc : cCoeff g-cCoeff (rowAction g (transition F U)) = cCoeff (rowAction U (dTransition f h)) := by
    unfold cCoeff
    linarith only [hstat 0,hstat 1,hstat 2,hstat 3]
  rw [aCoeff_transition F g F0 F1,aCoeff_dTransition f h f0 f1] at ha
  rw [bCoeff_transition F g F0 F1,bCoeff_dTransition f h f0 f1] at hb
  rw [cCoeff_transition F g F0 F1,cCoeff_dTransition f h f0 f1] at hc
  constructor
  · unfold vA
    rw [div_mul_eq_mul_div,eq_div_iff (ne_of_gt e1)]
    linarith only [ha]
  constructor
  · unfold vB
    rw [div_mul_eq_mul_div,eq_div_iff (ne_of_gt e2)]
    linarith only [hb]
  · unfold vC
    rw [div_mul_eq_mul_div,eq_div_iff (ne_of_gt e3)]
    linarith only [hc]

def sqNorm (x : Vec) : ℝ := (x 0)^2+(x 1)^2+(x 2)^2+(x 3)^2

theorem parseval (x : Vec) (hx : sum4 x=0) :
    sqNorm x = 4*((aCoeff x)^2+(bCoeff x)^2+(cCoeff x)^2) := by
  have hh : sqNorm x = 4*((aCoeff x)^2+(bCoeff x)^2+(cCoeff x)^2)+(sum4 x)^2/4 := by
    unfold sqNorm aCoeff bCoeff cCoeff sum4
    ring
  rw [hx] at hh
  simpa using hh

theorem square_scale_bound (a q x : ℝ) (ha : 0≤a) (hq : a≤q) :
    (a*x)^2≤q^2*x^2 := by
  have hs : a^2≤q^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hq) (show 0 ≤ q+a by linarith)]
  have hh := mul_le_mul_of_nonneg_right hs (sq_nonneg x)
  calc
    (a*x)^2 = a^2*x^2 := by ring
    _ ≤ _ := hh

theorem exact_tangent_contraction (h g : Vec) (hh : sum4 h=0) (hg : sum4 g=0)
    (hstat : ∀ t, g t - rowAction g (transition F66 U) t = rowAction U (dTransition f66 h) t) :
    sqNorm g ≤ (95/100)^2 * sqNorm h := by
  obtain ⟨e1,e2,e3⟩ := exact_e_denoms
  obtain ⟨ha,hb,hc⟩ := tangent_diagonal F66 f66 h g F66_zero F66_one f66_zero f66_one e1 e2 e3 hstat
  obtain ⟨⟨a1,a2⟩,⟨b1,b2⟩,⟨c1,c2⟩⟩ := exact_v_bounds
  have h1 := square_scale_bound (vA F66 f66) (95/100) (aCoeff h) a1.le (by linarith)
  have h2 := square_scale_bound (vB F66 f66) (95/100) (bCoeff h) b1.le b2.le
  have h3 := square_scale_bound (vC F66 f66) (95/100) (cCoeff h) c1.le (by linarith)
  rw [parseval g hg,parseval h hh,ha,hb,hc]
  nlinarith only [h1,h2,h3]

/-- Exact actual derivative criterion for a differentiable normalized stationary curve
    along any tangent direction. Analytic existence of such curves is separate. -/
theorem stationary_curve_contraction (h g : Vec) (γ : ℝ → Vec)
    (hh : sum4 h=0) (hγ : γ 0=U)
    (hder : ∀ t, HasDerivAt (fun z => γ z t) (g t) 0)
    (hstat : ∀ᶠ z in nhds (0:ℝ), ∀ t,
      rowAction (γ z) (transition F66 (line h z)) t = γ z t)
    (hnorm : ∀ᶠ z in nhds (0:ℝ), ∑ t, γ z t=1) :
    sqNorm g ≤ (95/100)^2 * sqNorm h := by
  have hg := stationary_tangent_sum g γ hder hnorm
  exact exact_tangent_contraction h g hh hg (stationary_tangent_identity F66 f66 F66_hasDerivAt h g γ hγ hder hstat)

theorem line_hasDerivAt (h : Vec) : HasDerivAt (line h) h 0 := by
  have hd := ((hasDerivAt_id (0:ℝ)).smul_const h).const_add U
  simpa only [id,one_smul] using hd

theorem line_normalization (h : Vec) (hh : sum4 h=0) (z : ℝ) : sum4 (line h z)=1 := by
  unfold sum4 at hh
  change (1/4+z*h 0)+(1/4+z*h 1)+(1/4+z*h 2)+(1/4+z*h 3)=1
  nlinarith [congrArg (fun x : ℝ => z*x) hh]

theorem frechet_tangent_contraction (Γ : Vec → Vec) (L : Vec →L[ℝ] Vec)
    (hγ : Γ U=U) (hd : HasFDerivAt Γ L U)
    (hstat : ∀ᶠ x in nhds U, sum4 x=1 → ∀ t,
      rowAction (Γ x) (transition F66 x) t = Γ x t)
    (hnorm : ∀ᶠ x in nhds U, sum4 x=1 → ∑ t, Γ x t=1)
    (h : Vec) (hh : sum4 h=0) :
    sqNorm (L h) ≤ (95/100)^2*sqNorm h := by
  have hz : line h 0=U := by funext t; simp [line]
  have hl := line_hasDerivAt h
  have hd' : HasFDerivAt Γ L (line h 0) := by simpa only [hz] using hd
  have hcurve := hd'.comp_hasDerivAt 0 hl
  have hcoord : ∀ t, HasDerivAt (fun z => Γ (line h z) t) (L h t) 0 := by
    intro t
    exact (ContinuousLinearMap.proj (R:=ℝ) (φ:=fun _ : Fin 4 => ℝ) t).hasFDerivAt.comp_hasDerivAt 0 hcurve
  have hcont : Tendsto (line h) (nhds (0:ℝ)) (nhds U) := by
    have hc := hl.continuousAt
    change Tendsto (line h) (nhds (0:ℝ)) (nhds (line h 0)) at hc
    rw [hz] at hc
    exact hc
  have hs := hcont.eventually hstat
  have hn := hcont.eventually hnorm
  apply stationary_curve_contraction h (L h) (fun z => Γ (line h z)) hh (by simpa only [hz] using hγ) hcoord
  · exact hs.mono (fun z hz => hz (line_normalization h hh z))
  · exact hn.mono (fun z hz => hz (line_normalization h hh z))

theorem sqNorm_nonneg (x : Vec) : 0≤sqNorm x := by unfold sqNorm; positivity
theorem norm_sq_le_sqNorm (x : Vec) : ‖x‖^2≤sqNorm x := by
  have hs := sqNorm_nonneg x
  have hn : ‖x‖≤Real.sqrt (sqNorm x) := by
    apply (pi_norm_le_iff_of_nonneg (Real.sqrt_nonneg _)).mpr
    intro i
    rw [Real.norm_eq_abs]
    have hi : (x i)^2≤sqNorm x := by
      fin_cases i
      · change (x 0)^2≤sqNorm x
        unfold sqNorm
        nlinarith [sq_nonneg (x 1),sq_nonneg (x 2),sq_nonneg (x 3)]
      · change (x 1)^2≤sqNorm x
        unfold sqNorm
        nlinarith [sq_nonneg (x 0),sq_nonneg (x 2),sq_nonneg (x 3)]
      · change (x 2)^2≤sqNorm x
        unfold sqNorm
        nlinarith [sq_nonneg (x 0),sq_nonneg (x 1),sq_nonneg (x 3)]
      · change (x 3)^2≤sqNorm x
        unfold sqNorm
        nlinarith [sq_nonneg (x 0),sq_nonneg (x 1),sq_nonneg (x 2)]
    have hsq := Real.sq_sqrt hs
    nlinarith [abs_nonneg (x i),sq_abs (x i),Real.sqrt_nonneg (sqNorm x)]
  nlinarith [Real.sq_sqrt hs, norm_nonneg x,Real.sqrt_nonneg (sqNorm x)]
theorem sqNorm_le_four_norm_sq (x : Vec) : sqNorm x ≤ 4*‖x‖^2 := by
  have hb : ∀ i, (x i)^2≤‖x‖^2 := by
    intro i
    have hn := norm_le_pi_norm x i
    rw [Real.norm_eq_abs] at hn
    nlinarith [sq_abs (x i),abs_nonneg (x i),norm_nonneg x]
  unfold sqNorm
  linarith only [hb 0,hb 1,hb 2,hb 3]

theorem sqNorm_add_bound (x y : Vec) :
    sqNorm (x+y) ≤ (101/100)*sqNorm x+101*sqNorm y := by
  unfold sqNorm
  simp only [Pi.add_apply]
  nlinarith [sq_nonneg (x 0/10-10*y 0),sq_nonneg (x 1/10-10*y 1),
    sq_nonneg (x 2/10-10*y 2),sq_nonneg (x 3/10-10*y 3)]

theorem local_radial_contraction (Γ : Vec → Vec) (L : Vec →L[ℝ] Vec)
    (hγ : Γ U=U) (hd : HasFDerivAt Γ L U)
    (hstat : ∀ᶠ x in nhds U, sum4 x=1 → ∀ t,
      rowAction (Γ x) (transition F66 x) t = Γ x t)
    (hnorm : ∀ᶠ x in nhds U, sum4 x=1 → ∑ t, Γ x t=1) :
    ∀ᶠ x in nhds U, sum4 x=1 →
      sqNorm (Γ x-U) ≤ (98/100)^2*sqNorm (x-U) := by
  have hrem := hd.isLittleO.bound (c := (1/1000:ℝ)) (by norm_num)
  filter_upwards [hrem] with x hx hsum
  rw [hγ] at hx
  let h : Vec := x-U
  let r : Vec := Γ x-U-L h
  have hh : sum4 h=0 := by
    unfold h sum4 at *
    change (x 0-1/4)+(x 1-1/4)+(x 2-1/4)+(x 3-1/4)=0
    linarith
  have hL := frechet_tangent_contraction Γ L hγ hd hstat hnorm h hh
  have hr : ‖r‖ ≤ (1/1000)*‖h‖ := hx
  have hrsq : sqNorm r≤4*(1/1000)^2*sqNorm h := by
    have h1 := sqNorm_le_four_norm_sq r
    have h2 := norm_sq_le_sqNorm h
    have h3 : ‖r‖^2≤ ((1/1000:ℝ)*‖h‖)^2 := by
      nlinarith [norm_nonneg r,norm_nonneg h]
    nlinarith only [h1,h2,h3]
  have hadd := sqNorm_add_bound (L h) r
  have he : L h+r = Γ x-U := by
    unfold r
    abel
  rw [he] at hadd
  change sqNorm (Γ x-U) ≤ (98/100)^2*sqNorm h
  have hn := sqNorm_nonneg h
  linarith only [hL,hrsq,hadd,hn]

theorem sum4_U : sum4 U=1 := by norm_num [sum4,U]

theorem positive_of_small_sqNorm (x : Vec) (r : ℝ) (hr : 0<r) (hr' : r≤1/8)
    (hx : sqNorm (x-U)<r^2) : ∀ t, 0<x t := by
  intro t
  have hnorm := norm_sq_le_sqNorm (x-U)
  have hn : ‖x-U‖<r := by nlinarith [norm_nonneg (x-U)]
  have h := norm_le_pi_norm (x-U) t
  change ‖x t-1/4‖≤‖x-U‖ at h
  rw [Real.norm_eq_abs] at h
  have hz : -(x t-1/4)≤|x t-1/4| := neg_le_abs _
  linarith

theorem local_attracting_ball (Γ : Vec → Vec) (L : Vec →L[ℝ] Vec)
    (hγ : Γ U=U) (hd : HasFDerivAt Γ L U)
    (hstat : ∀ᶠ x in nhds U, sum4 x=1 → ∀ t,
      rowAction (Γ x) (transition F66 x) t = Γ x t)
    (hnorm : ∀ᶠ x in nhds U, sum4 x=1 → ∑ t, Γ x t=1) :
    ∃ r : ℝ, 0<r ∧ r≤1/8 ∧
      ∀ x : Vec, sum4 x=1 → sqNorm (x-U)<r^2 →
      (∀ n : ℕ, sum4 (Γ^[n] x)=1 ∧
        (∀ t, 0<(Γ^[n] x) t) ∧ sqNorm (Γ^[n] x-U) ≤ ((98/100:ℝ)^2)^n*sqNorm (x-U)) ∧
      Tendsto (fun n : ℕ => Γ^[n] x) atTop (nhds U) := by
  obtain ⟨ε,hε,hεprop⟩ := Metric.eventually_nhds_iff.mp ((local_radial_contraction Γ L hγ hd hstat hnorm).and hnorm)
  let r := min ε (1/8)
  have hr : 0<r := lt_min hε (by norm_num)
  have hr1 : r≤1/8 := min_le_right _ _
  have hr2 : r≤ε := min_le_left _ _
  refine ⟨r,hr,hr1,?_⟩
  intro x hx hxsmall
  have hstep : ∀ y : Vec, sum4 y=1 → sqNorm (y-U)<r^2 →
      sum4 (Γ y)=1 ∧ sqNorm (Γ y-U)≤(98/100)^2*sqNorm (y-U) := by
    intro y hy hys
    have hs := norm_sq_le_sqNorm (y-U)
    have hdist : dist y U<ε := by
      rw [dist_eq_norm]
      have hh : ‖y-U‖<r := by nlinarith [norm_nonneg (y-U)]
      exact hh.trans_le hr2
    obtain ⟨hc,hn⟩ := hεprop hdist
    exact ⟨by simpa only [sum_univ4] using hn hy,hc hy⟩
  let q : ℝ := (98/100)^2
  have hq0 : 0≤q := by norm_num [q]
  have hq1 : q≤1 := by norm_num [q]
  have hit : ∀ n : ℕ, sum4 (Γ^[n] x)=1 ∧
      sqNorm (Γ^[n] x-U)<r^2 ∧ sqNorm (Γ^[n] x-U)≤q^n*sqNorm (x-U) := by
    intro n
    induction n with
    | zero => simpa using And.intro hx (And.intro hxsmall (le_refl (sqNorm (x-U))))
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      have hh := hstep (Γ^[n] x) ih.1 ih.2.1
      have hin : q*sqNorm (Γ^[n] x-U)≤sqNorm (Γ^[n] x-U) :=
        mul_le_of_le_one_left (sqNorm_nonneg _) hq1
      refine ⟨hh.1, (hh.2.trans hin).trans_lt ih.2.1,?_⟩
      calc
        _ ≤ q*sqNorm (Γ^[n] x-U) := hh.2
        _ ≤ q*(q^n*sqNorm (x-U)) := mul_le_mul_of_nonneg_left ih.2.2 hq0
        _ = q^(n+1)*sqNorm (x-U) := by rw [pow_succ]; ring
  constructor
  · intro n
    exact ⟨(hit n).1,positive_of_small_sqNorm _ _ hr hr1 (hit n).2.1,(hit n).2.2⟩
  · have hlim0 : Tendsto (fun n : ℕ => q^n) atTop (nhds 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one hq0 (by norm_num [q])
    have hlim1 : Tendsto (fun n : ℕ => q^n * sqNorm (x-U)) atTop (nhds 0) := by
      simpa [mul_comm] using hlim0.const_mul (sqNorm (x-U))
    have hlim : Tendsto (fun n : ℕ => sqNorm (Γ^[n] x-U)) atTop (nhds 0) :=
      squeeze_zero (fun _ => sqNorm_nonneg _) (fun n => (hit n).2.2) hlim1
    apply Metric.tendsto_atTop.mpr
    intro δ hδ
    obtain ⟨N,hN⟩ := Metric.tendsto_atTop.mp hlim (δ^2) (by positivity)
    refine ⟨N,?_⟩
    intro n hn
    have hs := hN n hn
    rw [Real.dist_eq,sub_zero,abs_of_nonneg (sqNorm_nonneg _)] at hs
    rw [dist_eq_norm]
    have hh := norm_sq_le_sqNorm (Γ^[n] x-U)
    nlinarith [norm_nonneg (Γ^[n] x-U)]

end
end AldousFourPoint

#print axioms AldousFourPoint.distance_symm
#print axioms AldousFourPoint.distance_zero
#print axioms AldousFourPoint.distance_triangle
#print axioms AldousFourPoint.distance_distinct
#print axioms AldousFourPoint.rank_orders
#print axioms AldousFourPoint.rank_involution
#print axioms AldousFourPoint.sum_univ4
#print axioms AldousFourPoint.reconstruction
#print axioms AldousFourPoint.pref_uniform
#print axioms AldousFourPoint.transition_row_sum
#print axioms AldousFourPoint.uniform_fixed
#print axioms AldousFourPoint.row0
#print axioms AldousFourPoint.row1
#print axioms AldousFourPoint.row2
#print axioms AldousFourPoint.row3
#print axioms AldousFourPoint.drow0
#print axioms AldousFourPoint.drow1
#print axioms AldousFourPoint.drow2
#print axioms AldousFourPoint.drow3
#print axioms AldousFourPoint.aCoeff_transition
#print axioms AldousFourPoint.aCoeff_dTransition
#print axioms AldousFourPoint.bCoeff_transition
#print axioms AldousFourPoint.bCoeff_dTransition
#print axioms AldousFourPoint.cCoeff_transition
#print axioms AldousFourPoint.cCoeff_dTransition
#print axioms AldousFourPoint.term_hasDerivAt
#print axioms AldousFourPoint.F66_hasDerivAt
#print axioms AldousFourPoint.F66_cast
#print axioms AldousFourPoint.f66_cast
#print axioms AldousFourPoint.F66Q_zero
#print axioms AldousFourPoint.F66Q_one
#print axioms AldousFourPoint.f66Q_zero
#print axioms AldousFourPoint.f66Q_one
#print axioms AldousFourPoint.F66Q_values
#print axioms AldousFourPoint.f66Q_values
#print axioms AldousFourPoint.pref_line
#print axioms AldousFourPoint.pref_hasDerivAt
#print axioms AldousFourPoint.transition_hasDerivAt
#print axioms AldousFourPoint.F66_transition_hasDerivAt
#print axioms AldousFourPoint.stationary_tangent_identity
#print axioms AldousFourPoint.stationary_tangent_sum
#print axioms AldousFourPoint.F66_zero
#print axioms AldousFourPoint.F66_one
#print axioms AldousFourPoint.f66_zero
#print axioms AldousFourPoint.f66_one
#print axioms AldousFourPoint.F66_values
#print axioms AldousFourPoint.f66_values
#print axioms AldousFourPoint.exact_e_denoms
#print axioms AldousFourPoint.exact_v_bounds
#print axioms AldousFourPoint.tangent_diagonal
#print axioms AldousFourPoint.parseval
#print axioms AldousFourPoint.square_scale_bound
#print axioms AldousFourPoint.exact_tangent_contraction
#print axioms AldousFourPoint.stationary_curve_contraction
#print axioms AldousFourPoint.line_hasDerivAt
#print axioms AldousFourPoint.line_normalization
#print axioms AldousFourPoint.frechet_tangent_contraction
#print axioms AldousFourPoint.sqNorm_nonneg
#print axioms AldousFourPoint.norm_sq_le_sqNorm
#print axioms AldousFourPoint.sqNorm_le_four_norm_sq
#print axioms AldousFourPoint.sqNorm_add_bound
#print axioms AldousFourPoint.local_radial_contraction
#print axioms AldousFourPoint.sum4_U
#print axioms AldousFourPoint.positive_of_small_sqNorm
#print axioms AldousFourPoint.local_attracting_ball
