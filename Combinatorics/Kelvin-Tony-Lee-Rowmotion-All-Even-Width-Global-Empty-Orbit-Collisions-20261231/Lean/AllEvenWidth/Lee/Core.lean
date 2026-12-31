import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Tactic

namespace Lee
abbrev State := ℕ → ℕ

def cap (r b h : ℕ) : State := fun i =>
  if i < r then 2*b - (if i+1 = r then 1-h else 0)
  else if i < 2*r then b - (if i+1 = 2*r then h else 0)
  else 0

def cand (n : ℕ) (lam x : State) (i : ℕ) :=
  if i < n ∧ x i < lam i ∧ (i = 0 ∨ x i < x (i-1)) then x i+1 else 0

def row (n : ℕ) (lam x : State) : State := fun i =>
  (Finset.Ico i n).sup (cand n lam x)

theorem row_out (n : ℕ) (lam x : State) {i : ℕ} (hi : n ≤ i) :
    row n lam x i = 0 := by
  simp [row,Finset.Ico_eq_empty_of_le hi]

theorem row_step (n : ℕ) (lam x : State) {i : ℕ} (hi : i < n) :
    row n lam x i = max (cand n lam x i) (row n lam x (i+1)) := by
  have he : Finset.Ico i n = insert i (Finset.Ico (i+1) n) := by
    ext j
    simp [Finset.mem_Ico]
    omega
  simp [row,he]

theorem row_eq (n : ℕ) (lam x y : State)
    (hout : ∀ i ≥ n, y i = 0)
    (hlocal : ∀ i < n, y i = max (cand n lam x i) (y (i+1))) :
    row n lam x = y := by
  funext i
  by_cases hi : n ≤ i
  · rw [row_out n lam x hi, hout i hi]
  · have hl : ∀ k ≤ n, row n lam x (n-k) = y (n-k) := by
      intro k
      induction k with
      | zero => intro _; rw [Nat.sub_zero,row_out n lam x le_rfl,hout n le_rfl]
      | succ k ih =>
        intro hk
        have hk' : n-(k+1)+1 = n-k := by omega
        rw [row_step n lam x (by omega),hk',ih (by omega),← hk']
        exact (hlocal _ (by omega)).symm
    have he := hl (n-i) (by omega)
    simpa [show n-(n-i)=i by omega] using he

def clip (n : ℕ) (x : State) : State := fun i => if i<n then x i else 0

def block (r : ℕ) (u v : State) : State :=
  clip (2*r) (fun i => if i<r then u i else v (i-r))

def D (a : ℕ) : State := fun i => a-i
def Ramp (t : ℕ) : State := fun i => t-i
def U (j a : ℕ) : State := fun i => a-(i-j)
def crowded (a s : ℕ) : State := fun i => a+(s-i)
def shift (n j : ℕ) (x : State) : State := clip n (fun i => x i+j)

def initRamp (r t : ℕ) : State := clip (2*r) (Ramp t)

def Ishift (r j : ℕ) : State := shift (2*r) j (initRamp r (2*r-1))

def II (r b j : ℕ) : State := block r (D (b+r+j)) (U j b)
def IIIramp (r b h t : ℕ) : State := block r (D (b+2*r-h+t)) (Ramp t)
def IIIshift (r b h j : ℕ) : State := shift (2*r) j (IIIramp r b h (r-1))
def IV (r b h j : ℕ) : State := block r (U j (2*b)) (D (b-2*r+h+j))
def V (r b h s : ℕ) : State := block r (crowded (b-r-1+2*h) s) (U s (b-r-1+2*h))
def VIramp (r b h t : ℕ) : State := block r (D (b-1+2*h+t)) (Ramp t)
def VIshift (r b h j : ℕ) : State := shift (2*r) j (VIramp r b h (r-1))
def VII (r b h j : ℕ) : State :=
  block r (fun i => 2*b-(i+1-h-j)) (fun i => b-(i+h-j))

theorem I_ramp (r b h t : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1)
    (ht : t < 2*r-1) :
    row (2*r) (cap r b h) (initRamp r t) = initRamp r (t+1) := by
  apply row_eq
  · intro i hi; simp [initRamp,clip,show ¬ i<2*r by omega]
  · intro i hi
    unfold initRamp clip Ramp cand cap
    simp only [hi,if_true]
    by_cases hi0 : i=0
    · subst i
      simp [show 0<2*r by omega,show 0<r by omega]
      split_ifs <;> omega
    · simp only [hi0,false_or]
      have hip : i-1<2*r := by omega
      simp only [hip,if_true,true_and]
      simp only [Nat.max_def]
      split_ifs <;> omega

#print axioms Lee.row_out
#print axioms Lee.row_step
#print axioms Lee.row_eq
#print axioms Lee.I_ramp

end Lee
