import PakInt.Insert
namespace PakInt
open PakPerm
def cost (w : ℤ) : ℕ := w.natAbs.log2
def digit (w : ℤ) : ℤ := if 0≤w then (w.natAbs%2:ℕ) else -(w.natAbs%2:ℕ)
def half (w : ℤ) : ℤ := if 0≤w then (w.natAbs/2:ℕ) else -(w.natAbs/2:ℕ)

theorem digit_abs (w : ℤ) : (digit w).natAbs = w.natAbs%2 := by
  unfold digit
  split
  · exact Int.natAbs_natCast _
  · rw [Int.natAbs_neg, Int.natAbs_natCast]
theorem half_abs (w : ℤ) : (half w).natAbs = w.natAbs/2 := by
  unfold half
  split
  · exact Int.natAbs_natCast _
  · rw [Int.natAbs_neg, Int.natAbs_natCast]

theorem split_binary (w : ℤ) : w = digit w + 2*half w := by
  have h := Nat.mod_add_div w.natAbs 2
  have hc : (↑(w.natAbs % 2):ℤ) + 2*(↑(w.natAbs / 2):ℤ) = w.natAbs := by exact_mod_cast h
  unfold digit half
  by_cases hw : 0≤w
  · rw [if_pos hw,if_pos hw]
    have hh := Int.natAbs_of_nonneg hw
    omega
  · rw [if_neg hw,if_neg hw]
    have hn : (w.natAbs:ℤ) = -w := by
      have hh := Int.natAbs_of_nonneg (show 0≤-w by omega)
      rw [Int.natAbs_neg] at hh
      exact hh
    omega

theorem cost_digit (w : ℤ) : cost (digit w) = 0 := by
  unfold cost
  rw [digit_abs,Nat.log2_def]
  rw [if_neg (by have := Nat.mod_lt w.natAbs (by decide : 0<2); omega)]
theorem cost_half (w : ℤ) (h : 2≤w.natAbs) :
    cost (half w)+1 = cost w := by
  unfold cost
  rw [half_abs,Nat.log2_def w.natAbs,if_pos h]

theorem cost_unit_iff (w : ℤ) : cost w=0 ↔ w∈({-1,0,1}:Finset ℤ) := by
  unfold cost
  rw [Nat.log2_def]
  simp only [Finset.mem_insert,Finset.mem_singleton]
  by_cases h : 2≤w.natAbs
  · rw [if_pos h]
    constructor
    · omega
    · rintro (rfl|rfl|rfl) <;> norm_num at h
  · rw [if_neg h]
    constructor
    · intro _
      omega
    · simp

theorem cost_small (w : ℤ) (h : w∈({-1,0,1}:Finset ℤ)) : cost w=0 := (cost_unit_iff w).2 h

variable {I : Type*} [Fintype I] [DecidableEq I]

noncomputable def complexity (A : I→I→ℤ) : ℕ := ∑ a : I×I,cost (A a.1 a.2)

theorem complexity_replace (A : I→I→ℤ) (i j : I) (r : ℤ) :
    complexity (replace A i j r)+cost (A i j) = complexity A+cost r := by
  classical
  unfold complexity
  have h₁ := Finset.sum_erase_add Finset.univ (fun a : I×I => cost (replace A i j r a.1 a.2))
    (Finset.mem_univ (i,j))
  have h₂ := Finset.sum_erase_add Finset.univ (fun a : I×I => cost (A a.1 a.2))
    (Finset.mem_univ (i,j))
  have he : (∑ a ∈ Finset.univ.erase (i,j),cost (replace A i j r a.1 a.2)) =
      ∑ a ∈ Finset.univ.erase (i,j),cost (A a.1 a.2) := by
    apply Finset.sum_congr rfl
    intro a ha
    have hn := (Finset.mem_erase.mp ha).1
    have hn' : ¬(a.1=i ∧ a.2=j) := fun h => hn (Prod.ext h.1 h.2)
    simp [replace,hn']
  rw [he] at h₁
  change (∑ a ∈ Finset.univ.erase (i,j),cost (A a.1 a.2)) + cost (replace A i j r i j) = (∑ a : I×I,cost (replace A i j r a.1 a.2)) at h₁
  rw [show replace A i j r i j = r by simp [replace]] at h₁
  change (∑ a ∈ Finset.univ.erase (i,j),cost (A a.1 a.2)) + cost (A i j) = (∑ a : I×I,cost (A a.1 a.2)) at h₂
  omega

theorem complexity_insert (A : I→I→ℤ) (i j : I) (r s t : ℤ) :
    complexity (insertVertex A i j r s t) = complexity (replace A i j r)+cost s+cost t := by
  classical
  unfold complexity
  rw [Fintype.sum_prod_type,Fintype.sum_option]
  simp_rw [Fintype.sum_option]
  have h₁ : (∑ b : I,cost (insertVertex A i j r s t none (some b))) = cost t := by
    rw [Finset.sum_eq_single j]
    · simp [insertVertex]
    · intro b _ hb; simp [insertVertex,hb,cost]
    · simp
  have h₂ : (∑ a : I,cost (insertVertex A i j r s t (some a) none)) = cost s := by
    rw [Finset.sum_eq_single i]
    · simp [insertVertex]
    · intro a _ ha; simp [insertVertex,ha,cost]
    · simp
  rw [Finset.sum_add_distrib,h₁,h₂]
  simp only [insertVertex]
  rw [Fintype.sum_prod_type]
  dsimp only
  have ho : cost 1=0 := by decide
  omega

def splitEntry (A : I→I→ℤ) (i j : I) : Option (Option I) → Option (Option I) → ℤ :=
  insertVertex (insertVertex A i j (digit (A i j)) 2 (half (A i j))) (some i) none 1 1 1

theorem splitEntry_permanent (A : I→I→ℤ) (i j : I) :
    permanent (splitEntry A i j) = permanent A := by
  unfold splitEntry
  rw [exact_insert _ _ _ _ _ _ (by simp [insertVertex])]
  exact exact_insert A i j _ _ _ (split_binary (A i j))

theorem splitEntry_cost (A : I→I→ℤ) (i j : I) (h : 2≤(A i j).natAbs) :
    complexity (splitEntry A i j)+1 = complexity A := by
  unfold splitEntry
  rw [complexity_insert]
  have h₁ := complexity_replace (insertVertex A i j (digit (A i j)) 2 (half (A i j))) (some i) none 1
  have h₂ := complexity_insert A i j (digit (A i j)) 2 (half (A i j))
  have h₃ := complexity_replace A i j (digit (A i j))
  have h₄ := cost_half (A i j) h
  have h₅ := cost_digit (A i j)
  have h₆ : cost 1=0 := by decide
  have h₇ : cost 2=1 := by decide
  have he : insertVertex A i j (digit (A i j)) 2 (half (A i j)) (some i) none=2 := by simp [insertVertex]
  rw [he] at h₁
  omega

omit [DecidableEq I] in
theorem cost_entry_le (A : I→I→ℤ) (i j : I) :
    cost (A i j) ≤ complexity A := by
  unfold complexity
  exact Finset.single_le_sum (f:=fun a : I×I => cost (A a.1 a.2)) (fun _ _ => Nat.zero_le _) (Finset.mem_univ (i,j))
end PakInt

#print axioms PakInt.cost
#print axioms PakInt.digit
#print axioms PakInt.half
#print axioms PakInt.digit_abs
#print axioms PakInt.half_abs
#print axioms PakInt.split_binary
#print axioms PakInt.cost_digit
#print axioms PakInt.cost_half
#print axioms PakInt.cost_unit_iff
#print axioms PakInt.cost_small
#print axioms PakInt.complexity
#print axioms PakInt.complexity_replace
#print axioms PakInt.complexity_insert
#print axioms PakInt.splitEntry
#print axioms PakInt.splitEntry_permanent
#print axioms PakInt.splitEntry_cost
#print axioms PakInt.cost_entry_le
