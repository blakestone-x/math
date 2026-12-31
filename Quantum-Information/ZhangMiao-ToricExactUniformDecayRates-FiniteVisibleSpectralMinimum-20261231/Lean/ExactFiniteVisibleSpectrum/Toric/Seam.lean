import Toric.SideTwo
import Mathlib.Logic.Equiv.Fin.Rotate

namespace Toric
open scoped BigOperators
set_option linter.unusedSectionVars false

abbrev Side (n : ℕ) := Fin (n+2)
abbrev Vert (n : ℕ) := Side n × Side n
abbrev Edge (n : ℕ) := Vert n × Bool

def tail {n : ℕ} (e : Edge n) : Vert n := e.1
def head {n : ℕ} (e : Edge n) : Vert n :=
  if e.2 then (finRotate (n+2) e.1.1,e.1.2) else (e.1.1,finRotate (n+2) e.1.2)

def seam {n : ℕ} (h v : Bool) (e : Edge n) : Bool :=
  if e.2 then h && decide (e.1.1 = Fin.last (n+1))
  else v && decide (e.1.2 = Fin.last (n+1))

def negative {n : ℕ} (h v : Bool) (T : Vert n → Bool) (e : Edge n) : Bool :=
  Bool.xor (seam h v e) (Bool.xor (T (tail e)) (T (head e)))

theorem next_regular {n j : ℕ} (hj : j+1<n+2) :
    finRotate (n+2) ⟨j,by omega⟩ = (⟨j+1,hj⟩ : Side n) := by
  apply Fin.ext
  rw [finRotate_apply]
  exact Fin.val_add_one_of_lt (show (⟨j,by omega⟩ : Side n) < Fin.last (n+1) by
    simpa [Fin.lt_def] using (show j<n+1 by omega))

theorem xor_eq_false (a b : Bool) : Bool.xor a b = false ↔ a=b := by
  cases a <;> cases b <;> decide
theorem xor_eq_true (a b : Bool) : Bool.xor a b = true ↔ a≠b := by
  cases a <;> cases b <;> decide

theorem line_negative_exists {n : ℕ} (T : Side n → Bool) :
    ∃ x : Side n, Bool.xor (decide (x=Fin.last (n+1))) (Bool.xor (T x) (T (finRotate (n+2) x))) = true := by
  by_contra hn
  push Not at hn
  have hh : ∀ x : Side n, Bool.xor (decide (x=Fin.last (n+1)))
      (Bool.xor (T x) (T (finRotate (n+2) x))) = false := by
    intro x
    have hx := hn x
    cases h : Bool.xor (decide (x=Fin.last (n+1))) (Bool.xor (T x) (T (finRotate (n+2) x))) <;> simp_all
  have hconst : ∀ j : ℕ, ∀ hj : j<n+2, T ⟨j,hj⟩ = T 0 := by
    intro j
    induction j with
    | zero => intro hj; rfl
    | succ j ih =>
      intro hj
      have hne : (⟨j,by omega⟩ : Side n) ≠ Fin.last (n+1) := by
        intro he
        have hv := congrArg Fin.val he
        simp at hv
        omega
      have he := hh ⟨j,by omega⟩
      rw [next_regular hj] at he
      simp [hne] at he
      exact he.symm.trans (ih (by omega))
  have hlast := hh (Fin.last (n+1))
  have hC : T (Fin.last (n+1)) = T 0 := hconst (n+1) (by omega)
  simp [hC] at hlast

def rowCount {n : ℕ} (h v : Bool) (T : Vert n → Bool) (y : Side n) : ℕ :=
  ∑ x : Side n, if negative h v T ((x,y),true) then 1 else 0

def colCount {n : ℕ} (h v : Bool) (T : Vert n → Bool) (x : Side n) : ℕ :=
  ∑ y : Side n, if negative h v T ((x,y),false) then 1 else 0

def negCount {n : ℕ} (h v : Bool) (T : Vert n → Bool) : ℕ :=
  ∑ e : Edge n, if negative h v T e then 1 else 0

theorem row_twist_lower {n : ℕ} (v : Bool) (T : Vert n → Bool) (y : Side n) :
    1 ≤ rowCount true v T y := by
  obtain ⟨x,hx⟩ := line_negative_exists (fun x => T (x,y))
  have hh : negative true v T ((x,y),true) = true := by simpa [negative,seam,tail,head] using hx
  unfold rowCount
  calc
    1 = (if negative true v T ((x,y),true) then 1 else 0) := by simp [hh]
    _ ≤ _ := Finset.single_le_sum (f := fun i : Side n => if negative true v T ((i,y),true) then 1 else 0) (fun _ _ => Nat.zero_le _) (Finset.mem_univ x)

theorem col_twist_lower {n : ℕ} (h : Bool) (T : Vert n → Bool) (x : Side n) :
    1 ≤ colCount h true T x := by
  obtain ⟨y,hy⟩ := line_negative_exists (fun y => T (x,y))
  have hh : negative h true T ((x,y),false) = true := by simpa [negative,seam,tail,head] using hy
  unfold colCount
  calc
    1 = (if negative h true T ((x,y),false) then 1 else 0) := by simp [hh]
    _ ≤ _ := Finset.single_le_sum (f := fun i : Side n => if negative h true T ((x,i),false) then 1 else 0) (fun _ _ => Nat.zero_le _) (Finset.mem_univ y)

theorem negCount_split {n : ℕ} (h v : Bool) (T : Vert n → Bool) :
    negCount h v T = (∑ y,rowCount h v T y) + ∑ x,colCount h v T x := by
  unfold negCount rowCount colCount
  rw [Fintype.sum_prod_type,Fintype.sum_prod_type]
  simp only [Fintype.sum_bool,Finset.sum_add_distrib]
  rw [Finset.sum_comm (f := fun x y : Side n => if negative h v T ((x,y),true) then 1 else 0)]

theorem source_seam_lower {n : ℕ} (h v : Bool) (T : Vert n → Bool) :
    (n+2)*(bit h+bit v) ≤ negCount h v T := by
  rw [negCount_split]
  have hh : (n+2)*bit h ≤ ∑ y,rowCount h v T y := by
    cases h
    · simp [bit]
    · simp only [bit,if_true, mul_one]
      have hs := Finset.sum_le_sum (s := Finset.univ) (f := fun _ : Side n => 1)
        (g := fun y => rowCount true v T y) (fun y _ => row_twist_lower v T y)
      simpa using hs
  have hv : (n+2)*bit v ≤ ∑ x,colCount h v T x := by
    cases v
    · simp [bit]
    · simp only [bit,if_true, mul_one]
      have hs := Finset.sum_le_sum (s := Finset.univ) (f := fun _ : Side n => 1)
        (g := fun x => colCount h true T x) (fun x _ => col_twist_lower h T x)
      simpa using hs
  rw [mul_add]
  omega

theorem source_seam_attain (n : ℕ) (h v : Bool) :
    negCount h v (fun _ : Vert n => false) = (n+2)*(bit h+bit v) := by
  rw [negCount_split]
  have hh (y : Side n) : rowCount h v (fun _ => false) y = bit h := by
    cases h <;> simp [rowCount,negative,seam,bit]
  have hv (x : Side n) : colCount h v (fun _ => false) x = bit v := by
    cases v <;> simp [colCount,negative,seam,bit]
  simp [hh,hv,mul_add]


#print axioms Toric.next_regular
#print axioms Toric.xor_eq_false
#print axioms Toric.xor_eq_true
#print axioms Toric.line_negative_exists
#print axioms Toric.row_twist_lower
#print axioms Toric.col_twist_lower
#print axioms Toric.negCount_split
#print axioms Toric.source_seam_lower
#print axioms Toric.source_seam_attain

end Toric
