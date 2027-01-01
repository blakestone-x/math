import Lean

namespace KelvinSpanner
namespace BinarySyndrome

/-- One control coordinate is labeled by its binary syndrome column and current bit. -/
abbrev Control (r : Nat) := List (BitVec r × Bool)

def contribution {r : Nat} (a : BitVec r × Bool) : BitVec r :=
  if a.2 then a.1 else 0

/-- XOR of all selected labeled columns. -/
def syndrome {r : Nat} : Control r → BitVec r
  | [] => 0
  | a :: xs => contribution a ^^^ syndrome xs

theorem syndrome_append {r : Nat} (xs ys : Control r) :
    syndrome (xs ++ ys) = syndrome xs ^^^ syndrome ys := by
  induction xs with
  | nil => simp [syndrome, BitVec.zero_xor]
  | cons a xs ih => simp [syndrome, ih, BitVec.xor_assoc]

/-- Toggling a single bit changes the total syndrome by precisely its column. -/
theorem flip_changes_syndrome {r : Nat} (xs ys : Control r)
    (c : BitVec r) (b : Bool) :
    syndrome (xs ++ (c, !b) :: ys) =
      syndrome (xs ++ (c,b) :: ys) ^^^ c := by
  rw [syndrome_append, syndrome_append]
  simp only [syndrome, contribution]
  cases b
  · simp
    rw [BitVec.xor_comm c (syndrome ys), ← BitVec.xor_assoc]
  · simp
    rw [BitVec.xor_comm c (syndrome ys), BitVec.xor_assoc,
        BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero]

/-- The explicit list of all nonzero binary columns has 2^r−1 entries. -/
def allNonzeroColumns (r : Nat) : List (BitVec r) :=
  (List.range' 1 (2^r - 1)).map (BitVec.ofNat r)

theorem allNonzeroColumns_length (r : Nat) :
    (allNonzeroColumns r).length = 2^r - 1 := by
  simp [allNonzeroColumns]

theorem allNonzeroColumns_mem {r : Nat} (c : BitVec r) (hc : c ≠ 0) :
    c ∈ allNonzeroColumns r := by
  apply List.mem_map.mpr
  refine ⟨c.toNat, ?_, ?_⟩
  · have hpos : 0 < c.toNat := by
      by_cases h : 0 < c.toNat
      · exact h
      · exfalso
        apply hc
        apply BitVec.eq_of_toNat_eq
        change c.toNat = 0
        omega
    have hlt := c.isLt
    apply List.mem_range'.mpr
    refine ⟨c.toNat - 1, ?_, ?_⟩ <;> simp_all <;> omega
  · apply BitVec.eq_of_toNat_eq
    rw [BitVec.toNat_ofNat, Nat.mod_eq_of_lt c.isLt]

/-- Reaching a syndrome is either a zero-move operation or one coordinate
toggle with exactly the same prefix/suffix labels and bits. -/
def OneControlMove {r : Nat} (xs ys : Control r) : Prop :=
  xs = ys ∨ ∃ (pre post : Control r) (c : BitVec r) (b : Bool),
    xs = pre ++ (c,b) :: post ∧ ys = pre ++ (c,!b) :: post

/-- Exact radius-one syndrome covering, for any control state whose labels
contain all nonzero vectors; no restriction on the bits. -/
theorem one_move_cover {r : Nat} (xs : Control r)
    (hcols : ∀ c : BitVec r, c ≠ 0 → c ∈ xs.map Prod.fst)
    (target : BitVec r) :
    ∃ ys : Control r, OneControlMove xs ys ∧ syndrome ys = target := by
  by_cases h : syndrome xs = target
  · exact ⟨xs, Or.inl rfl, h⟩
  · let c := syndrome xs ^^^ target
    have hc : c ≠ 0 := by
      intro hzero
      apply h
      have hs : syndrome xs ^^^ c = target := by
        dsimp [c]
        rw [← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor]
      rw [hzero] at hs
      simpa using hs
    obtain ⟨pair, hpair, hlabel⟩ := List.mem_map.mp (hcols c hc)
    rcases pair with ⟨label,b⟩
    change label = c at hlabel
    subst label
    obtain ⟨pre,post,hdecomp⟩ := List.mem_iff_append.mp hpair
    refine ⟨pre ++ (c,!b) :: post, Or.inr ⟨pre,post,c,b,hdecomp,rfl⟩, ?_⟩
    rw [flip_changes_syndrome, ← hdecomp]
    dsimp [c]
    rw [← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor]

/-- Actual prescribed 2^r−1-column catalog guarantees one-move coverage. -/
theorem explicit_catalog_cover {r : Nat} (xs : Control r)
    (hcols : xs.map Prod.fst = allNonzeroColumns r)
    (target : BitVec r) :
    ∃ ys : Control r, OneControlMove xs ys ∧ syndrome ys = target := by
  apply one_move_cover xs
  · intro c hc
    rw [hcols]
    exact allNonzeroColumns_mem c hc

#print axioms syndrome_append
#print axioms flip_changes_syndrome
#print axioms allNonzeroColumns_length
#print axioms allNonzeroColumns_mem
#print axioms one_move_cover
#print axioms explicit_catalog_cover
end BinarySyndrome
end KelvinSpanner
