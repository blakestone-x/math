import CountingTree

namespace A202062.LeftToSolve

-- Increasing-index occurrences; the lower bound is the first permitted index.
def occursFrom : List Nat → List Nat → Nat → Prop
  | [], _, _ => True
  | a :: p, w, k => ∃ i ≥ k, w[i]? = some a ∧ occursFrom p w (i + 1)

theorem occursFrom_cons_shift (p w : List Nat) (a k : Nat) :
    occursFrom p (a :: w) (k+1) ↔ occursFrom p w k := by
  induction p generalizing k with
  | nil => simp [occursFrom]
  | cons b p ih =>
    simp only [occursFrom]
    constructor
    · rintro ⟨i, hi, he, ht⟩
      cases i with
      | zero => omega
      | succ i =>
        exact ⟨i, by omega, by simpa using he, (ih (i+1)).mp ht⟩
    · rintro ⟨i, hi, he, ht⟩
      exact ⟨i+1, by omega, by simpa using he, (ih (i+1)).mpr ht⟩

theorem occursFrom_zero_iff_sublist (p w : List Nat) :
    occursFrom p w 0 ↔ p.Sublist w := by
  induction w generalizing p with
  | nil =>
    cases p <;> simp [occursFrom]
  | cons a w ih =>
    cases p with
    | nil => simp [occursFrom]
    | cons b p =>
      constructor
      · rintro ⟨i, hi, he, ht⟩
        cases i with
        | zero =>
          have eq : a = b := by simpa using he
          subst b
          exact List.Sublist.cons_cons a ((ih p).mp ((occursFrom_cons_shift p w a 0).mp ht))
        | succ i =>
          exact List.Sublist.cons a ((ih (b :: p)).mp
            ⟨i, Nat.zero_le i, by simpa using he, (occursFrom_cons_shift p w a (i+1)).mp ht⟩)
      · intro h
        cases h with
        | cons _ h =>
          obtain ⟨i, hi, he, ht⟩ := (ih (b::p)).mpr h
          exact ⟨i+1, Nat.zero_le _, by simpa using he,
            (occursFrom_cons_shift p w a (i+1)).mpr ht⟩
        | cons_cons _ h =>
          exact ⟨0, Nat.zero_le _, by simp, (occursFrom_cons_shift p w a 0).mpr ((ih p).mpr h)⟩

-- Exact index convention for the local reversed list.
theorem avoids_indexed (w : List Nat) :
    A202062.Counting.Avoids w ↔
      ¬ ∃ i j k a b c : Nat, i < j ∧ j < k ∧ b < a ∧ a < c ∧
        w[i]? = some a ∧ w[j]? = some b ∧ w[k]? = some c := by
  rw [A202062.Counting.avoids_iff_no_sublist]
  apply not_congr
  constructor
  · rintro ⟨a,b,c,hab,hac,hs⟩
    obtain ⟨i,_,hi,j,hij,hj,k,hjk,hk,_⟩ :=
      (occursFrom_zero_iff_sublist [a,b,c] w).mpr hs
    exact ⟨i,j,k,a,b,c,by omega,by omega,hab,hac,hi,hj,hk⟩
  · rintro ⟨i,j,k,a,b,c,hij,hjk,hab,hac,hi,hj,hk⟩
    exact ⟨a,b,c,hab,hac,(occursFrom_zero_iff_sublist [a,b,c] w).mp
      ⟨i,Nat.zero_le _,hi,j,by omega,hj,k,by omega,hk,trivial⟩⟩

#print axioms avoids_indexed
end A202062.LeftToSolve
