import Telescope

noncomputable section
open Finset
namespace Ordered

variable {ι : Type*} [Fintype ι]

def avg (p : ι → ℂ) : ℕ → (List ι → ℂ) → ℂ
  | 0, F => F []
  | n+1, F => ∑ i, p i * avg p n (fun w => F (i::w))

def readWord (F : List ι → ι → List ι → ℂ) (past : List ι) : List ι → ℂ
  | [] => 0
  | i::w => F past i w + readWord F (past ++ [i]) w

theorem avg_add (p : ι → ℂ) (n : ℕ) (f g : List ι → ℂ) :
    avg p n (fun w => f w + g w) = avg p n f + avg p n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    simp only [avg]
    rw [← sum_add_distrib]
    apply sum_congr rfl
    intro i _
    rw [← mul_add, ih (fun w => f (i::w)) (fun w => g (i::w))]

def splitAt (p : ι → ℂ) (n : ℕ) (F : List ι → ι → List ι → ℂ)
    (past : List ι) (s : ℕ) : ℂ :=
  avg p s (fun u => ∑ i, p i * avg p (n - 1 - s) (F (past ++ u) i))

/-- Split all readings of a random word into three independent portions.
No conditions on the complex weights are needed for this identity. -/
theorem condition (p : ι → ℂ) (n : ℕ) (F : List ι → ι → List ι → ℂ)
    (past : List ι) :
    avg p n (readWord F past) = ∑ s ∈ range n, splitAt p n F past s := by
  induction n generalizing past with
  | zero => simp [avg, readWord]
  | succ n ih =>
    rw [avg, sum_range_succ']
    simp only [readWord]
    have h (i : ι) : avg p n (fun w => F past i w + readWord F (past ++ [i]) w) =
        avg p n (F past i) + ∑ s ∈ range n, splitAt p n F (past ++ [i]) s := by
      rw [avg_add p n (F past i) (readWord F (past ++ [i])), ih]
    simp only [h, mul_add, sum_add_distrib, mul_sum]
    rw [add_comm, sum_comm]
    simp only [splitAt, avg, List.append_nil, List.append_assoc,
      List.singleton_append, Nat.add_sub_cancel, Nat.sub_sub, Nat.sub_zero, add_comm 1]

end Ordered
#print axioms Ordered.avg_add
#print axioms Ordered.condition
