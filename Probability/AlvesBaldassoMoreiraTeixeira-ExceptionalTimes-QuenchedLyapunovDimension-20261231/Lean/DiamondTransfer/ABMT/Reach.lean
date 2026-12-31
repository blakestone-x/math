import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Card
import Mathlib.Tactic

namespace ABMT
open scoped BigOperators

abbrev Seed (v m : ℕ) := Fin m → Fin v × Fin v
abbrev Config (m : ℕ) := Fin m → Bool

/-- Undirected adjacency in the actual retained open edges. -/
def Adj {v m : ℕ} (E : Seed v m) (e : Fin m) (ω : Config m)
    (x y : Fin v) : Prop :=
  ∃ i, i ≠ e ∧ ω i = true ∧
    ((E i).1 = x ∧ (E i).2 = y ∨ (E i).2 = x ∧ (E i).1 = y)

instance {v m : ℕ} (E : Seed v m) (e : Fin m) (ω : Config m)
    (x y : Fin v) : Decidable (Adj E e ω x y) :=
  inferInstanceAs (Decidable (∃ i, i ≠ e ∧ ω i = true ∧
    ((E i).1 = x ∧ (E i).2 = y ∨ (E i).2 = x ∧ (E i).1 = y)))

/-- One breadth-first expansion. -/
def step {v m : ℕ} (E : Seed v m) (e : Fin m) (ω : Config m)
    (S : Finset (Fin v)) : Finset (Fin v) :=
  S ∪ Finset.univ.filter (fun y => ∃ x ∈ S, Adj E e ω x y)

theorem subset_step {v m : ℕ} (E : Seed v m) (e : Fin m) (ω : Config m)
    (S : Finset (Fin v)) : S ⊆ step E e ω S := Finset.subset_union_left

theorem step_mono {v m : ℕ} (E : Seed v m) (e : Fin m) (ω : Config m)
    {S T : Finset (Fin v)} (h : S ⊆ T) :
    step E e ω S ⊆ step E e ω T := by
  intro y hy
  simp only [step, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and] at hy ⊢
  rcases hy with hy | ⟨x,hx,hxy⟩
  · exact Or.inl (h hy)
  · exact Or.inr ⟨x,h hx,hxy⟩

def flood {v m : ℕ} (E : Seed v m) (e : Fin m) (ω : Config m)
    (S : Finset (Fin v)) : ℕ → Finset (Fin v)
  | 0 => S
  | n+1 => step E e ω (flood E e ω S n)

theorem flood_subset {v m : ℕ} (E : Seed v m) (e : Fin m) (ω : Config m)
    (S : Finset (Fin v)) (n : ℕ) :
    flood E e ω S n ⊆ flood E e ω S (n+1) :=
  subset_step E e ω _

theorem flood_at_stable {v m : ℕ} (E : Seed v m) (e : Fin m) (ω : Config m)
    (S : Finset (Fin v)) (n k : ℕ)
    (h : flood E e ω S (n+1) = flood E e ω S n) :
    flood E e ω S (n+k+1) = flood E e ω S (n+k) := by
  induction k with
  | zero => simpa using h
  | succ k ih =>
    exact congrArg (step E e ω) ih

theorem flood_stable {v m : ℕ} (E : Seed v m) (e : Fin m) (ω : Config m)
    (S : Finset (Fin v)) :
    flood E e ω S (v+1) = flood E e ω S v := by
  by_contra hn
  have hlt : ∀ n ≤ v, (flood E e ω S n).card < (flood E e ω S (n+1)).card := by
    intro n hn'
    apply Finset.card_lt_card
    apply Finset.ssubset_iff_subset_ne.mpr
    refine ⟨flood_subset E e ω S n, ?_⟩
    intro eq
    have hs := flood_at_stable E e ω S n (v-n) eq.symm
    rw [Nat.add_sub_of_le hn'] at hs
    exact hn hs
  have hcount : ∀ n ≤ v+1, n ≤ (flood E e ω S n).card := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      intro hn'
      have h1 := ih (by omega)
      have h2 := hlt n (by omega)
      omega
  have hc := hcount (v+1) le_rfl
  have hu := Finset.card_le_univ (flood E e ω S (v+1))
  simp at hu
  omega

/-- Genuine graph reachability, calculated by at most v breadth-first layers. -/
def reached {v m : ℕ} (E : Seed v m) (e : Fin m) (ω : Config m)
    (S : Finset (Fin v)) := flood E e ω S v

theorem flood_sound {v m : ℕ} (E : Seed v m) (e : Fin m) (ω : Config m)
    (S : Finset (Fin v)) (n : ℕ) {y : Fin v} (hy : y ∈ flood E e ω S n) :
    ∃ x ∈ S, Relation.ReflTransGen (Adj E e ω) x y := by
  induction n generalizing y with
  | zero => exact ⟨y,hy,Relation.ReflTransGen.refl⟩
  | succ n ih =>
    simp only [flood, step, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and] at hy
    rcases hy with hy | ⟨z,hz,hzy⟩
    · exact ih hy
    · obtain ⟨x,hx,hr⟩ := ih hz
      exact ⟨x,hx,hr.tail hzy⟩

theorem flood_contains {v m : ℕ} (E : Seed v m) (e : Fin m) (ω : Config m)
    (S : Finset (Fin v)) (n : ℕ) : S ⊆ flood E e ω S n := by
  induction n with
  | zero => exact Finset.Subset.rfl
  | succ n ih => exact ih.trans (flood_subset E e ω S n)

theorem reached_iff {v m : ℕ} (E : Seed v m) (e : Fin m) (ω : Config m)
    (S : Finset (Fin v)) (y : Fin v) :
    y ∈ reached E e ω S ↔ ∃ x ∈ S, Relation.ReflTransGen (Adj E e ω) x y := by
  constructor
  · exact flood_sound E e ω S v
  · rintro ⟨x,hx,hr⟩
    induction hr with
    | refl => exact flood_contains E e ω S v hx
    | @tail a b _ hab ih =>
      have h : b ∈ step E e ω (reached E e ω S) := by
        simp only [step, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and]
        exact Or.inr ⟨a,ih,hab⟩
      change b ∈ flood E e ω S (v+1) at h
      rw [flood_stable E e ω S] at h
      exact h

#print axioms ABMT.subset_step
#print axioms ABMT.step_mono
#print axioms ABMT.flood_subset
#print axioms ABMT.flood_at_stable
#print axioms ABMT.flood_stable
#print axioms ABMT.flood_sound
#print axioms ABMT.flood_contains
#print axioms ABMT.reached_iff

end ABMT
