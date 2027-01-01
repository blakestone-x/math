import JordanValuation
open Matrix
open scoped BigOperators

namespace JordanPair
def jordanRank (l : List ℕ) (k : ℕ) : ℕ := (l.map fun d => d-k).sum
def blockCount (l : List ℕ) (k : ℕ) : ℕ := l.count k
theorem jordan_rank_formula (l : List ℕ) (h : ∀ d∈l, 1≤d ∧ d≤4) :
    jordanRank l 0 = blockCount l 1+2*blockCount l 2+3*blockCount l 3+4*blockCount l 4 ∧
    jordanRank l 1 = blockCount l 2+2*blockCount l 3+3*blockCount l 4 ∧
    jordanRank l 2 = blockCount l 3+2*blockCount l 4 ∧
    jordanRank l 3 = blockCount l 4 := by
  induction l with
  | nil => decide
  | cons d l ih =>
    have hd := h d (by simp)
    obtain ⟨h0,h1,h2,h3⟩ := ih (fun a ha => h a (List.mem_cons_of_mem _ ha))
    have dh : d=1 ∨ d=2 ∨ d=3 ∨ d=4 := by omega
    rcases dh with rfl|rfl|rfl|rfl <;>
      simp [jordanRank,blockCount] at * <;> omega
theorem exact_jordan_partition_counts (l : List ℕ) (n r : ℕ)
    (h : ∀ d∈l, 1≤d ∧ d≤4)
    (h0 : jordanRank l 0=2*n) (h1 : jordanRank l 1=n+r)
    (h2 : jordanRank l 2=2*r) (h3 : jordanRank l 3=r) :
    blockCount l 1=0 ∧ blockCount l 2=n-2*r ∧ blockCount l 3=0 ∧ blockCount l 4=r := by
  obtain ⟨a,b,c,d⟩ := jordan_rank_formula l h
  omega
end JordanPair

#print axioms JordanPair.jordanRank
#print axioms JordanPair.blockCount
#print axioms JordanPair.jordan_rank_formula
#print axioms JordanPair.exact_jordan_partition_counts
