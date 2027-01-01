import Std
open Nat
namespace Rectangle

-- Abstract product rectangles as coordinate predicates on an arbitrary alphabet.
def InRect {ι α : Type} (A : ι → α → Prop) (z : ι → α) : Prop :=
  ∀ k, A k (z k)

def ExitAt {ι α : Type} (A : ι → α → Prop) (z : ι → α) (j : ι) : Prop :=
  ¬ A j (z j) ∧ ∀ k, k ≠ j → A k (z k)

def Conflict {ι α : Type} (A B : ι → α → Prop) (k : ι) : Prop :=
  ∀ v, ¬ (A k v ∧ B k v)

def Separated {ι α : Type} (A B : ι → α → Prop) : Prop :=
  ∃ k l, k ≠ l ∧ Conflict A B k ∧ Conflict A B l

theorem conflict_must_be_exit {ι α : Type} (A B : ι → α → Prop)
    (z : ι → α) (i j k : ι)
    (ha : ExitAt A z i) (hb : ExitAt B z j)
    (h : Conflict A B k) : k = i ∨ k = j := by
  classical
  by_cases hi : k = i
  · exact Or.inl hi
  · by_cases hj : k = j
    · exact Or.inr hj
    · exact False.elim (h (z k) ⟨ha.2 k hi, hb.2 k hj⟩)

theorem separated_exits_distinct_and_both_conflict {ι α : Type}
    (A B : ι → α → Prop) (z : ι → α) (i j : ι)
    (ha : ExitAt A z i) (hb : ExitAt B z j)
    (hs : Separated A B) : i ≠ j ∧ Conflict A B i ∧ Conflict A B j := by
  obtain ⟨k,l,hkl,hk,hl⟩ := hs
  rcases conflict_must_be_exit A B z i j k ha hb hk with hki | hkj
  · rcases conflict_must_be_exit A B z i j l ha hb hl with hli | hlj
    · exact False.elim (hkl (hki.trans hli.symm))
    · subst k
      subst l
      exact ⟨hkl,hk,hl⟩
  · rcases conflict_must_be_exit A B z i j l ha hb hl with hli | hlj
    · subst k
      subst l
      exact ⟨Ne.symm hkl,hl,hk⟩
    · exact False.elim (hkl (hkj.trans hlj.symm))

-- Exact integer-scaled stick-breaking capacity.  No division, no rounding.
def Den : List (Nat × Nat) → Nat
  | [] => 1
  | (_a,b)::xs => b * Den xs

def Vacant : List (Nat × Nat) → Nat
  | [] => 1
  | (a,b)::xs => (b-a) * Vacant xs

def Load : List (Nat × Nat) → Nat
  | [] => 0
  | (a,b)::xs => a * Den xs + (b-a) * Load xs

theorem stick_breaking_identity (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.1 ≤ p.2) : Load xs + Vacant xs = Den xs := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    have hp := h p (List.mem_cons_self)
    have ht : ∀ q ∈ xs, q.1 ≤ q.2 := fun q hq => h q (List.mem_cons_of_mem _ hq)
    rcases p with ⟨a,b⟩
    simp only [Load, Vacant, Den]
    rw [Nat.add_assoc, ← Nat.mul_add, ih ht, ← Nat.add_mul, Nat.add_sub_of_le hp]

theorem stick_breaking_capacity (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.1 ≤ p.2) : Load xs ≤ Den xs := by
  have h1 := stick_breaking_identity xs h
  omega

-- Integer-scaled prefix terms, and arbitrary loads dominated term by term.
def Terms : List (Nat × Nat) → List Nat
  | [] => []
  | (a,b)::xs => (a * Den xs) :: (Terms xs).map (fun v => (b-a)*v)

theorem sum_map_mul (c : Nat) (xs : List Nat) :
    (xs.map (fun x => c*x)).sum = c*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, ih, Nat.mul_add]

theorem sum_terms_eq_load (xs : List (Nat × Nat)) :
    (Terms xs).sum = Load xs := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    rcases p with ⟨a,b⟩
    simp only [Terms, Load, List.sum_cons, sum_map_mul, ih]

inductive Dominated : List Nat → List Nat → Prop
  | nil : Dominated [] []
  | cons {x y xs ys} : x ≤ y → Dominated xs ys → Dominated (x::xs) (y::ys)

theorem sum_le_of_pairwise_dominance {xs ys : List Nat}
    (h : Dominated xs ys) : xs.sum ≤ ys.sum := by
  induction h with
  | nil => simp
  | cons hxy _ ih =>
    simp only [List.sum_cons]
    exact Nat.add_le_add hxy ih

theorem dominated_load_capacity (xs : List (Nat × Nat)) (loads : List Nat)
    (h : ∀ p ∈ xs, p.1 ≤ p.2)
    (hd : Dominated loads (Terms xs)) :
    loads.sum ≤ Den xs := by
  have hs := sum_le_of_pairwise_dominance hd
  rw [sum_terms_eq_load] at hs
  exact Nat.le_trans hs (stick_breaking_capacity xs h)

#print axioms conflict_must_be_exit
#print axioms separated_exits_distinct_and_both_conflict
#print axioms stick_breaking_identity
#print axioms stick_breaking_capacity
#print axioms sum_map_mul
#print axioms sum_terms_eq_load
#print axioms sum_le_of_pairwise_dominance
#print axioms dominated_load_capacity
end Rectangle
