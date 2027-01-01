import Lean

namespace KelvinSpanner

/-- Count partition for the two clone-bit cases. -/
theorem filter_partition {A : Type} (p : A → Bool) (l : List A) :
    (l.filter p).length + (l.filter fun a => !p a).length = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    cases h : p a <;> simp [h] <;> omega

/-- A list of at least 2f+1 distinct clones contains f+1 distinct
clones of a single prescribed bit case. -/
theorem choose_majority_clones {A : Type} (p : A → Bool) (l : List A)
    (hl : 2*f+1 ≤ l.length) (hn : l.Nodup) :
    ∃ b : Bool, ∃ kept : List A, kept.length = f+1 ∧ kept.Nodup ∧
      (∀ x ∈ kept, x ∈ l ∧ p x = b) := by
  have hpart := filter_partition p l
  by_cases hpos : f+1 ≤ (l.filter p).length
  · refine ⟨true, (l.filter p).take (f+1), ?_, ?_, ?_⟩
    · rw [List.length_take, Nat.min_eq_left hpos]
    · exact (List.take_sublist _ _).nodup (List.filter_sublist.nodup hn)
    · intro x hx
      exact List.mem_filter.mp (List.mem_of_mem_take hx)
  · have hneg : f+1 ≤ (l.filter fun a => !p a).length := by omega
    refine ⟨false, (l.filter fun a => !p a).take (f+1), ?_, ?_, ?_⟩
    · rw [List.length_take, Nat.min_eq_left hneg]
    · exact (List.take_sublist _ _).nodup (List.filter_sublist.nodup hn)
    · intro x hx
      have hh := List.mem_filter.mp (List.mem_of_mem_take hx)
      refine ⟨hh.1, ?_⟩
      cases h : p x
      · rfl
      · simp [h] at hh

/-- A clockwise interval of length len in a cycle with m points,
written without modular arithmetic to make the two wrap cases explicit. -/
def InCyclicInterval (m start len i : Nat) : Prop :=
  (if start ≤ i then i-start else m+i-start) < len

def cyclicPred (m i : Nat) : Nat :=
  if i = 0 then m-1 else i-1

/-- For a proper nonempty interval, its starting point belongs to the
interval and its cyclic predecessor does not. -/
theorem interval_start_boundary (m a len : Nat)
    (ha : a < m) (hl : 0 < len) (hh : len < m) :
    InCyclicInterval m a len a ∧ ¬ InCyclicInterval m a len (cyclicPred m a) := by
  constructor
  · simp [InCyclicInterval, hl]
  · by_cases hz : a = 0
    · subst a
      simp [InCyclicInterval, cyclicPred]
      omega
    · have hlt : ¬ a ≤ a-1 := by omega
      simp [InCyclicInterval, cyclicPred, hz, hlt]
      omega

/-- A proper cyclic interval has a unique point where its predecessor
is outside the interval. -/
theorem interval_boundary_unique (m a len i : Nat)
    (ha : a < m) (_hi : i < m)
    (hin : InCyclicInterval m a len i)
    (hout : ¬ InCyclicInterval m a len (cyclicPred m i)) :
    i = a := by
  by_cases he : i = a
  · exact he
  exfalso
  by_cases hz : i = 0
  · have ha0 : a ≠ 0 := by omega
    have h2 : a ≤ m-1 := by omega
    simp [InCyclicInterval, cyclicPred, hz, ha0, h2] at hin hout
    omega
  · by_cases h1 : a ≤ i
    · have h2 : a ≤ i-1 := by omega
      simp [InCyclicInterval, h1, cyclicPred, hz, h2] at hin hout
      omega
    · have h2 : ¬ a ≤ i-1 := by omega
      simp [InCyclicInterval, h1, cyclicPred, hz, h2] at hin hout
      omega

/-- Equal nontrivial cyclic intervals of the same length have the same
start. This is the key internal-disjointness invariant of the cyclic
control geodesics. -/
theorem equal_cyclic_intervals_start (m a b len : Nat)
    (ha : a < m) (hb : b < m) (hl : 0 < len) (hh : len < m)
    (heq : ∀ i, i < m →
      (InCyclicInterval m a len i ↔ InCyclicInterval m b len i)) :
    a = b := by
  have hbound := interval_start_boundary m a len ha hl hh
  have hp : cyclicPred m a < m := by
    unfold cyclicPred
    split <;> omega
  apply interval_boundary_unique m b len a hb ha
  · exact (heq a ha).mp hbound.1
  · intro he
    exact hbound.2 ((heq (cyclicPred m a) hp).mpr he)

/-- The wrapped interval is exactly the set of indices visited by the
first len successive positions in a cyclic enumeration. -/
theorem cyclic_interval_iff_offset (m a len i : Nat)
    (ha : a < m) (hi : i < m) (hl : len < m) :
    InCyclicInterval m a len i ↔ ∃ j, j < len ∧ (a+j) % m = i := by
  constructor
  · intro hin
    by_cases h : a ≤ i
    · refine ⟨i-a, ?_, ?_⟩
      · simpa [InCyclicInterval, h] using hin
      · have he : a+(i-a) = i := by omega
        rw [he, Nat.mod_eq_of_lt hi]
    · refine ⟨m+i-a, ?_, ?_⟩
      · simpa [InCyclicInterval, h] using hin
      · have he : a+(m+i-a) = m+i := by omega
        rw [he, Nat.mod_eq_sub_mod (by omega : m ≤ m+i)]
        have he' : m+i-m = i := by omega
        rw [he', Nat.mod_eq_of_lt hi]
  · rintro ⟨j, hj, he⟩
    by_cases h : a+j < m
    · rw [Nat.mod_eq_of_lt h] at he
      have h1 : a ≤ i := by omega
      simp [InCyclicInterval, h1]
      omega
    · rw [Nat.mod_eq_sub_mod (by omega : m ≤ a+j),
          Nat.mod_eq_of_lt (by omega : a+j-m < m)] at he
      have h1 : ¬ a ≤ i := by omega
      simp [InCyclicInterval, h1]
      omega

def cyclicSucc (m e : Nat) : Nat :=
  if e+1 = m then 0 else e+1

/-- Different chosen last coordinates generate different starts, and
therefore distinct sets of flipped coordinates at every common proper
positive prefix length. -/
theorem cyclic_control_prefix_injective (m e e' len : Nat)
    (he : e < m) (he' : e' < m) (hl : 0 < len) (hh : len < m)
    (hsame : ∀ i, i < m →
       ((∃ j, j < len ∧ (cyclicSucc m e+j) % m = i) ↔
        (∃ j, j < len ∧ (cyclicSucc m e'+j) % m = i))) :
    e = e' := by
  have ha : cyclicSucc m e < m := by
    unfold cyclicSucc
    split <;> omega
  have hb : cyclicSucc m e' < m := by
    unfold cyclicSucc
    split <;> omega
  have hstart : cyclicSucc m e = cyclicSucc m e' := by
    apply equal_cyclic_intervals_start m (cyclicSucc m e) (cyclicSucc m e') len ha hb hl hh
    intro i hi
    rw [cyclic_interval_iff_offset m (cyclicSucc m e) len i ha hi hh,
      cyclic_interval_iff_offset m (cyclicSucc m e') len i hb hi hh]
    exact hsame i hi
  unfold cyclicSucc at hstart
  split at hstart <;> split at hstart <;> omega

/-- Even with unequal proper positive prefix lengths, different
chosen last coordinates cannot produce the same set of flipped
control coordinates. Thus the intersection of two cyclic control
geodesics cannot occur at either internal state. -/
theorem cyclic_control_interior_disjoint (m e e' len len' : Nat)
    (he : e < m) (he' : e' < m) (hl : 0 < len) (hh : len < m)
    (_hl' : 0 < len') (hh' : len' < m) (hne : e ≠ e') :
    ¬ (∀ i, i < m →
       ((∃ j, j < len ∧ (cyclicSucc m e+j) % m = i) ↔
        (∃ j, j < len' ∧ (cyclicSucc m e'+j) % m = i))) := by
  intro hsame
  let a := cyclicSucc m e
  let b := cyclicSucc m e'
  have ha : a < m := by
    unfold a cyclicSucc
    split <;> omega
  have hb : b < m := by
    unfold b cyclicSucc
    split <;> omega
  have heq : ∀ i, i < m →
      (InCyclicInterval m a len i ↔ InCyclicInterval m b len' i) := by
    intro i hi
    rw [cyclic_interval_iff_offset m a len i ha hi hh,
      cyclic_interval_iff_offset m b len' i hb hi hh']
    exact hsame i hi
  have hbound := interval_start_boundary m a len ha hl hh
  have hp : cyclicPred m a < m := by
    unfold cyclicPred
    split <;> omega
  have hstart : a = b := interval_boundary_unique m b len' a hb ha
    ((heq a ha).mp hbound.1)
    (fun he => hbound.2 ((heq (cyclicPred m a) hp).mpr he))
  apply hne
  unfold a b cyclicSucc at hstart
  split at hstart <;> split at hstart <;> omega

#print axioms choose_majority_clones
#print axioms interval_start_boundary
#print axioms interval_boundary_unique
#print axioms equal_cyclic_intervals_start
#print axioms cyclic_interval_iff_offset
#print axioms cyclic_control_prefix_injective
#print axioms cyclic_control_interior_disjoint

end KelvinSpanner
