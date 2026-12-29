import Mathlib.Data.Finset.Card
import Mathlib.Tactic
namespace Celik
open Finset

/- Fixed-point-free involutions on an invariant finite set pair its
   actual elements. -/
theorem card_even_no_fixed {α : Type*} [DecidableEq α] (f : α→α)
    (hf : Function.Involutive f) (S : Finset α)
    (hclosed : ∀a∈S,f a∈S) (hfree : ∀a∈S,f a≠a) : Even S.card := by
  classical
  generalize hn : S.card=n
  induction n using Nat.strong_induction_on generalizing S with
  | h n ih =>
    by_cases h0 : S.Nonempty
    · obtain ⟨a,ha⟩ := h0
      have hfa := hclosed a ha
      have hne := hfree a ha
      let T := (S.erase a).erase (f a)
      have hTcard : T.card+2=S.card := by
        dsimp [T]
        rw [card_erase_of_mem (mem_erase.mpr ⟨hne,hfa⟩),card_erase_of_mem ha]
        have hcard : 0<(S.erase a).card := card_pos.mpr ⟨f a,mem_erase.mpr ⟨hne,hfa⟩⟩
        rw [card_erase_of_mem ha] at hcard
        omega
      have hTS : T⊆S := fun x hx => (mem_erase.mp (mem_erase.mp hx).2).2
      have hTc : ∀x∈T,f x∈T := by
        intro x hx
        have hx' := mem_erase.mp hx
        have hx'' := mem_erase.mp hx'.2
        apply mem_erase.mpr
        refine ⟨?_,mem_erase.mpr ⟨?_,hclosed x hx''.2⟩⟩
        · intro he
          have := hf.injective he
          exact hx''.1 this
        · intro he
          have hh := congrArg f he
          rw [hf x] at hh
          exact hx'.1 hh
      have hEven := ih T.card (by omega) T hTc (fun x hx => hfree x (hTS hx)) rfl
      obtain ⟨k,hk⟩ := hEven
      exact ⟨k+1,by omega⟩
    · have hS : S=∅ := not_nonempty_iff_eq_empty.mp h0
      rw [hS] at hn
      simp at hn
      subst n
      decide

abbrev Vertex (g : ℕ) := Fin (2*g)
abbrev Chord (g : ℕ) := Finset (Vertex g)

def opposite {g : ℕ} (i : Vertex g) : Vertex g :=
  if h : i.val<g then ⟨i.val+g,by omega⟩ else ⟨i.val-g,by omega⟩

theorem opposite_val {g : ℕ} (i : Vertex g) :
    (opposite i).val = if i.val<g then i.val+g else i.val-g := by
  unfold opposite
  split <;> rfl

theorem opposite_involutive (g : ℕ) : Function.Involutive (@opposite g) := by
  intro i
  apply Fin.ext
  rw [opposite_val,opposite_val]
  split <;> split <;> omega

theorem opposite_ne {g : ℕ} (i : Vertex g) : opposite i≠i := by
  intro h
  have he := congrArg Fin.val h
  rw [opposite_val] at he
  split at he <;> omega

def reflection (g : ℕ) : Vertex g ≃ Vertex g :=
  ⟨opposite,opposite,opposite_involutive g,opposite_involutive g⟩

def reflectChord {g : ℕ} (c : Chord g) : Chord g :=
  c.map (reflection g).toEmbedding

theorem reflect_mem {g : ℕ} (c : Chord g) (i : Vertex g) :
    opposite i∈reflectChord c ↔ i∈c := by
  simp [reflectChord,reflection]
  rw [opposite_involutive g i]

theorem reflect_involutive (g : ℕ) : Function.Involutive (@reflectChord g) := by
  intro c
  ext i
  have h1 := reflect_mem (reflectChord c) (opposite i)
  rw [opposite_involutive g i] at h1
  exact h1.trans (reflect_mem c i)

def diameter {g : ℕ} (i : Fin g) : Chord g :=
    {⟨i.val,by omega⟩,⟨i.val+g,by omega⟩}

theorem diameter_fixed {g : ℕ} (i : Fin g) : reflectChord (diameter i)=diameter i := by
  unfold diameter reflectChord
  simp only [map_insert,map_singleton]
  have h1 : (reflection g) (⟨i.val,by omega⟩ : Vertex g) = ⟨i.val+g,by omega⟩ := by
    apply Fin.ext
    change (opposite _).val=_
    rw [opposite_val,if_pos i.isLt]
  have h2 : (reflection g) (⟨i.val+g,by omega⟩ : Vertex g) = ⟨i.val,by omega⟩ := by
    apply Fin.ext
    change (opposite _).val=_
    change (opposite (⟨i.val+g,by omega⟩ : Vertex g)).val=i.val
    rw [opposite_val]
    change (if i.val+g<g then i.val+g+g else i.val+g-g)=i.val
    split <;> omega
  change ({(reflection g) _,(reflection g) _}:Chord g)=_
  rw [h1,h2]
  exact pair_comm _ _

theorem fixed_is_diameter {g : ℕ} (c : Chord g) (hc : c.card=2)
    (hfixed : reflectChord c=c) : ∃i : Fin g,c=diameter i := by
  have hne : c.Nonempty := card_pos.mp (by omega)
  obtain ⟨a,ha⟩ := hne
  have hop : opposite a∈c := by rw [←hfixed]; exact (reflect_mem c a).2 ha
  have hsub : ({a,opposite a}:Chord g)⊆c := by
    intro x hx
    simp at hx
    rcases hx with rfl|rfl <;> assumption
  have he : ({a,opposite a}:Chord g)=c := eq_of_subset_of_card_le hsub (by
    rw [hc,card_pair (Ne.symm (opposite_ne a))])
  by_cases h : a.val<g
  · refine ⟨⟨a.val,h⟩,?_⟩
    rw [←he]
    unfold diameter
    congr 2
    apply Fin.ext
    rw [opposite_val,if_pos h]
  · have hlow : (opposite a).val<g := by rw [opposite_val,if_neg h]; omega
    refine ⟨⟨(opposite a).val,hlow⟩,?_⟩
    rw [←he,pair_comm]
    unfold diameter
    congr 2
    apply Fin.ext
    change a.val=(opposite a).val+g
    rw [opposite_val,if_neg h]
    omega

/- Literal sorted cyclic alternation of two unordered chords. -/
def crosses {g : ℕ} (c d : Chord g) : Prop :=
  ∃a b e f : Vertex g, a<b ∧ b<e ∧ e<f ∧
    ((c={a,e} ∧ d={b,f}) ∨ (d={a,e} ∧ c={b,f}))

theorem distinct_diameters_cross {g : ℕ} (i j : Fin g) (h : i≠j) :
    crosses (diameter i) (diameter j) := by
  have hlt : i < j ∨ j < i := lt_or_gt_of_ne h
  rcases hlt with hlt|hlt
  · refine ⟨⟨i.val,by omega⟩,⟨j.val,by omega⟩,⟨i.val+g,by omega⟩,
      ⟨j.val+g,by omega⟩,?_,?_,?_,Or.inl ⟨rfl,rfl⟩⟩
    · change i.val < j.val; exact hlt
    · change j.val < i.val+g; omega
    · change i.val+g < j.val+g; omega
  · refine ⟨⟨j.val,by omega⟩,⟨i.val,by omega⟩,⟨j.val+g,by omega⟩,
      ⟨i.val+g,by omega⟩,?_,?_,?_,Or.inr ⟨rfl,rfl⟩⟩
    · change j.val < i.val; exact hlt
    · change i.val < j.val+g; omega
    · change j.val+g < i.val+g; omega

theorem diameter_injective {g : ℕ} : Function.Injective (@diameter g) := by
  intro i j h
  have hm : (⟨i.val,by omega⟩ : Vertex g)∈diameter j := by
    rw [←h]; simp [diameter]
  simp [diameter] at hm
  rcases hm with he|he
  · exact Fin.ext he
  · omega

theorem unique_diameter {g : ℕ} (hg : 2≤g) (S : Finset (Chord g))
    (hsize : S.card=2*g-3) (hch : ∀c∈S,c.card=2)
    (hclosed : ∀c∈S,reflectChord c∈S)
    (hnoncross : ∀c∈S,∀d∈S,c≠d → ¬crosses c d) :
    ∃! i : Fin g,diameter i∈S := by
  classical
  have hex : ∃ c∈S,reflectChord c=c := by
    by_contra! h
    have hEven := card_even_no_fixed (@reflectChord g) (reflect_involutive g) S hclosed h
    obtain ⟨k,hk⟩ := hEven
    omega
  obtain ⟨c,hc,hfc⟩ := hex
  obtain ⟨i,hi⟩ := fixed_is_diameter c (hch c hc) hfc
  have hiS : diameter i∈S := by rwa [←hi]
  refine ⟨i,hiS,?_⟩
  intro j hj
  by_contra hne
  exact hnoncross (diameter j) hj (diameter i) hiS
    (fun he => hne (diameter_injective he)) (distinct_diameters_cross j i hne)

end Celik

#print axioms Celik.card_even_no_fixed
#print axioms Celik.opposite_val
#print axioms Celik.opposite_involutive
#print axioms Celik.opposite_ne
#print axioms Celik.reflect_mem
#print axioms Celik.reflect_involutive
#print axioms Celik.diameter_fixed
#print axioms Celik.fixed_is_diameter
#print axioms Celik.distinct_diameters_cross
#print axioms Celik.diameter_injective
#print axioms Celik.unique_diameter
