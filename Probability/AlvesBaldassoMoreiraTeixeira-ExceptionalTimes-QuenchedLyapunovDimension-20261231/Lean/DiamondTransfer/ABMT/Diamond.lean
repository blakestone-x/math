import ABMT.Transfer

namespace ABMT
open scoped BigOperators

def diamond : Seed 4 4 := ![(0,2),(2,1),(0,3),(3,1)]

def diamondCounts (e : Fin 4) (i j : Fin 3) (k : Fin 4) : ℕ :=
  match e.val, i.val, j.val, k.val with
  | 0, 0, 0, 0 => 1
  | 0, 0, 0, 1 => 3
  | 0, 0, 0, 2 => 2
  | 0, 0, 2, 0 => 1
  | 0, 0, 2, 1 => 2
  | 0, 1, 1, 1 => 1
  | 0, 1, 1, 2 => 2
  | 0, 2, 0, 2 => 1
  | 0, 2, 0, 3 => 1
  | 0, 2, 1, 3 => 1
  | 0, 2, 2, 1 => 1
  | 0, 2, 2, 2 => 3
  | 0, 2, 2, 3 => 1
  | 1, 0, 0, 1 => 1
  | 1, 0, 0, 2 => 2
  | 1, 1, 1, 0 => 1
  | 1, 1, 1, 1 => 3
  | 1, 1, 1, 2 => 2
  | 1, 1, 2, 0 => 1
  | 1, 1, 2, 1 => 2
  | 1, 2, 0, 3 => 1
  | 1, 2, 1, 2 => 1
  | 1, 2, 1, 3 => 1
  | 1, 2, 2, 1 => 1
  | 1, 2, 2, 2 => 3
  | 1, 2, 2, 3 => 1
  | 2, 0, 0, 0 => 1
  | 2, 0, 0, 1 => 3
  | 2, 0, 0, 2 => 2
  | 2, 0, 2, 0 => 1
  | 2, 0, 2, 1 => 2
  | 2, 1, 1, 1 => 1
  | 2, 1, 1, 2 => 2
  | 2, 2, 0, 2 => 1
  | 2, 2, 0, 3 => 1
  | 2, 2, 1, 3 => 1
  | 2, 2, 2, 1 => 1
  | 2, 2, 2, 2 => 3
  | 2, 2, 2, 3 => 1
  | 3, 0, 0, 1 => 1
  | 3, 0, 0, 2 => 2
  | 3, 1, 1, 0 => 1
  | 3, 1, 1, 1 => 3
  | 3, 1, 1, 2 => 2
  | 3, 1, 2, 0 => 1
  | 3, 1, 2, 1 => 2
  | 3, 2, 0, 3 => 1
  | 3, 2, 1, 2 => 1
  | 3, 2, 1, 3 => 1
  | 3, 2, 2, 1 => 1
  | 3, 2, 2, 2 => 3
  | 3, 2, 2, 3 => 1
  | _, _, _, _ => 0

set_option maxHeartbeats 0 in
theorem diamond_count (e : Fin 4) (i j : Fin 3) (k : Fin 4) :
    count diamond 0 1 e i j k = diamondCounts e i j k := by
  fin_cases e <;> fin_cases i <;> fin_cases j <;> fin_cases k <;> decide

noncomputable def L (p : ℝ) (i j : Fin 3) : ℝ :=
  match i.val,j.val with
  | 0,0 => p
  | 0,2 => p^3
  | 1,1 => p^2
  | 2,0 => p^2
  | 2,1 => p^3
  | 2,2 => 2*p^2
  | _,_ => 0
noncomputable def R (p : ℝ) (i j : Fin 3) : ℝ :=
  match i.val,j.val with
  | 0,0 => p^2
  | 1,1 => p
  | 1,2 => p^3
  | 2,0 => p^3
  | 2,1 => p^2
  | 2,2 => 2*p^2
  | _,_ => 0

theorem diamond_matrix {p : ℝ} (h : p^2 + p = 1) (e : Fin 4) (i j : Fin 3) :
    transfer diamond 0 1 p e i j = (if e = 0 ∨ e = 2 then L p else R p) i j := by
  rw [transfer_count]
  simp only [diamond_count, Fin.sum_univ_four]
  have h3 : p^3 = 2*p-1 := by linear_combination p*h - h
  fin_cases e <;> fin_cases i <;> fin_cases j <;>
    norm_num [diamondCounts,L,R,Matrix.cons_val_succ,Fin.ext_iff] <;> nlinarith [h,h3]

/-- Orientation reversal swaps the external endpoint columns, preserving both. -/
def orientCol (rev : Bool) (j : Fin 3) : Fin 3 :=
  if rev then if j = 0 then 1 else if j = 1 then 0 else 2 else j

def reversedSeed {v m : ℕ} (E : Seed v m) (e : Fin m) (rev : Bool) : Seed v m :=
  fun i => if i = e ∧ rev = true then ((E i).2,(E i).1) else E i

theorem reversed_adj {v m : ℕ} (E : Seed v m) (e : Fin m) (rev : Bool) (ω : Config m)
    (x y : Fin v) : Adj (reversedSeed E e rev) e ω x y ↔ Adj E e ω x y := by
  unfold Adj reversedSeed
  constructor <;> rintro ⟨i,hi,hω,he⟩ <;> exact ⟨i,hi,hω,by simpa [hi] using he⟩

theorem reversed_start {v m : ℕ} (E : Seed v m) (e : Fin m) (rev : Bool) (j : Fin 3) :
    start (reversedSeed E e rev) e j = start E e (orientCol rev j) := by
  cases rev <;> fin_cases j <;> simp [start,reversedSeed,orientCol,Finset.pair_comm]

theorem reversed_row {v m : ℕ} (E : Seed v m) (a b : Fin v) (e : Fin m) (rev : Bool)
    (ω : Config m) (i j : Fin 3) :
    rowMatch (reversedSeed E e rev) a b e ω i j ↔ rowMatch E a b e ω i (orientCol rev j) := by
  have hr : Adj (reversedSeed E e rev) e ω = Adj E e ω := by
    funext x y
    exact propext (reversed_adj E e rev ω x y)
  unfold rowMatch
  rw [reversed_start]
  split_ifs <;> simp only [reached_iff,hr]

theorem reversed_transfer {v m : ℕ} (E : Seed v m) (a b : Fin v) (e : Fin m) (rev : Bool)
    (p : ℝ) (i j : Fin 3) :
    transfer (reversedSeed E e rev) a b p e i j = transfer E a b p e i (orientCol rev j) := by
  unfold transfer
  apply Finset.sum_congr _ (fun _ _ => rfl)
  ext ω
  simp only [configs,Finset.mem_filter,Finset.mem_univ,true_and,reversed_row]

noncomputable def M (p : ℝ) (e : Fin 4) (rev : Bool) (i j : Fin 3) :=
  transfer (reversedSeed diamond e rev) 0 1 p e i j

theorem oriented_diamond_matrix {p : ℝ} (h : p^2+p=1) (e : Fin 4)
    (rev : Bool) (i j : Fin 3) :
    M p e rev i j = (if e = 0 ∨ e = 2 then L p else R p) i (orientCol rev j) := by
  rw [M,reversed_transfer,diamond_matrix h]

#print axioms ABMT.diamond_count
#print axioms ABMT.diamond_matrix
#print axioms ABMT.reversed_adj
#print axioms ABMT.reversed_start
#print axioms ABMT.reversed_row
#print axioms ABMT.reversed_transfer
#print axioms ABMT.oriented_diamond_matrix

end ABMT
