import Benso.Skeleton
namespace Benso
universe u v
variable {V : Type u} {T : Type v}
theorem finite_length_le (α : Type*) [Finite α] (n : ℕ) : {l : List α | l.length ≤ n}.Finite := by
  classical
  induction n with
  | zero =>
    apply (Set.finite_singleton ([] : List α)).subset
    intro l hl
    simp only [Set.mem_setOf_eq,Nat.le_zero] at hl
    simpa using hl
  | succ n ih =>
    letI : Finite ↥{l : List α | l.length ≤ n} := ih
    let f : α × ↥{l : List α | l.length ≤ n} → List α := fun x => x.1 :: x.2.val
    apply ((Set.finite_singleton ([] : List α)).union (Set.finite_range f)).subset
    intro l hl
    cases l with
    | nil => exact Or.inl rfl
    | cons a l => exact Or.inr ⟨⟨a,⟨l,by simpa using hl⟩⟩,rfl⟩
def level (b : ℕ) : ℕ → Set (Tree V T)
  | 0 => Set.range Tree.leaf
  | n+1 => Set.range Tree.leaf ∪ {t | ∃ A ts, t = .node A ts ∧ ts.length ≤ b ∧ ∀ s ∈ ts, s ∈ level b n}
theorem level_finite [Finite V] [Finite T] (b n : ℕ) : (level (V := V) (T := T) b n).Finite := by
  classical
  induction n with
  | zero => exact Set.finite_range _
  | succ n ih =>
    letI : Finite ↥(level (V := V) (T := T) b n) := ih
    have hfin : {l : List ↥(level (V := V) (T := T) b n) | l.length ≤ b}.Finite :=
      finite_length_le _ _
    letI : Finite ↥{l : List ↥(level (V := V) (T := T) b n) | l.length ≤ b} := hfin
    let build (z : V × ↥{l : List ↥(level (V := V) (T := T) b n) | l.length ≤ b}) : Tree V T :=
      .node z.1 (z.2.val.map Subtype.val)
    have hr : (Set.range build).Finite := Set.finite_range _
    apply (Set.finite_range (Tree.leaf (V := V) (T := T))).union ?_
    apply hr.subset
    rintro t ⟨A,ts,rfl,hb,ht⟩
    refine ⟨⟨A,⟨ts.attach.map (fun s => ⟨s.val,ht _ s.property⟩),by simpa using hb⟩⟩,?_⟩
    simp only [build,Tree.node.injEq,true_and,List.map_map,Function.comp_def]
    exact List.unattach_attach
noncomputable def remaining [Fintype V] (F : Set V) : Finset V := by
  classical
  exact Finset.univ.filter (fun A => A ∉ F)
theorem remaining_insert [Fintype V] [DecidableEq V] (F : Set V) (A : V) :
    remaining (insert A F) = (remaining F).erase A := by
  classical
  ext B
  simp [remaining, Set.mem_insert_iff]
theorem remaining_mem [Fintype V] (F : Set V) (A : V) : A ∈ remaining F ↔ A ∉ F := by
  classical
  simp [remaining]
theorem valid_bounded_level [Fintype V] (P : Grammar V T) (b : ℕ)
    (hb : ∀ A l, P A l → l.length ≤ b) (n : ℕ) (F : Set V)
    (hcard : (remaining F).card ≤ n) (t : Tree V T)
    (ht : valid P t) (hn : noRepeat F t) : t ∈ level b n := by
  classical
  induction n generalizing F t with
  | zero =>
    cases t with
    | leaf a => exact ⟨a,rfl⟩
    | node A ts =>
      have hm := (remaining_mem F A).2 ((noRepeat_node F A ts).1 hn).1
      have hp := Finset.card_pos.mpr ⟨A,hm⟩
      omega
  | succ n ih =>
    cases t with
    | leaf a => exact Or.inl ⟨a,rfl⟩
    | node A ts =>
      have hno := (noRepeat_node F A ts).1 hn
      have hm := (remaining_mem F A).2 hno.1
      have hcard' : (remaining (insert A F)).card ≤ n := by
        rw [remaining_insert,Finset.card_erase_of_mem hm]
        omega
      have hv := (valid_node P A ts).1 ht
      refine Or.inr ⟨A,ts,rfl,by simpa using hb A (ts.map symbol) hv.1,?_⟩
      intro s hs
      exact ih (insert A F) hcard' s (hv.2 s hs) (hno.2 s hs)
theorem finite_skeletons [Fintype V] [Finite T] (P : Grammar V T) (b : ℕ)
    (hb : ∀ A l, P A l → l.length ≤ b) (A : V) :
    {s : Tree V T | symbol s = Sum.inl A ∧ valid P s ∧ noRepeat ∅ s}.Finite := by
  apply (level_finite b (Fintype.card V)).subset
  intro s hs
  exact valid_bounded_level P b hb (Fintype.card V) ∅ (Finset.card_le_univ _) s hs.2.1 hs.2.2
end Benso

#print axioms Benso.finite_length_le
#print axioms Benso.level
#print axioms Benso.level_finite
#print axioms Benso.remaining
#print axioms Benso.remaining_insert
#print axioms Benso.remaining_mem
#print axioms Benso.valid_bounded_level
#print axioms Benso.finite_skeletons
