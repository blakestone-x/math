import VT.Graph

open Relation
namespace VT
universe u v

abbrev WordType {Ω V : Type*} (c : Ω → V) :=
  {f : Ω → V // ∀ h, frequency f h = frequency c h}

def wordAction {Ω V : Type*} (c : Ω → V) (p : Equiv.Perm Ω) :
    Equiv.Perm (WordType c) where
  toFun w := ⟨fun i => w.val (p i),fun h => (frequency_perm w.val p h).trans (w.property h)⟩
  invFun w := ⟨fun i => w.val (p.symm i),fun h => (frequency_perm w.val p.symm h).trans (w.property h)⟩
  left_inv w := by apply Subtype.ext; funext i; simp
  right_inv w := by apply Subtype.ext; funext i; simp

def typeGraph {Ω V : Type*} (H : Graph V) (c : Ω → V) (i₀ : Ω) :
    Graph (WordType c) where
  Adj := fun x y => ∀ i, H.Adj (x.val i) (y.val i)
  symm := fun h i => H.symm (h i)
  loopless := fun _ h => H.loopless _ (h i₀)

theorem wordAction_aut {Ω V : Type*} (H : Graph V) (c : Ω → V) (i₀ : Ω)
    (p : Equiv.Perm Ω) : ∀ x y,
      (typeGraph H c i₀).Adj (wordAction c p x) (wordAction c p y) ↔
        (typeGraph H c i₀).Adj x y := by
  intro x y
  constructor
  · intro h i
    have hh := h (p.symm i)
    change H.Adj (x.val (p (p.symm i))) (y.val (p (p.symm i))) at hh
    simpa using hh
  · intro h i
    exact h (p i)

theorem typeGraph_transitive {Ω V : Type*} [Finite Ω] (H : Graph V) (c : Ω → V) (i₀ : Ω) :
    Transitive (typeGraph H c i₀) := by
  intro x y
  let p := fiberPerm y.val x.val (fun h => (y.property h).trans (x.property h).symm)
  refine ⟨⟨wordAction c p,wordAction_aut H c i₀ p⟩,?_⟩
  apply Subtype.ext
  funext i
  exact fiberPerm_spec y.val x.val (fun h => (y.property h).trans (x.property h).symm) i

theorem typeGraph_card {Ω V : Type*} [Fintype Ω] [Fintype V] (c : Ω → V) :
    Nat.card (WordType c) ≤ Fintype.card V ^ Fintype.card Ω := by
  classical
  have h := Nat.card_le_card_of_injective (f := (Subtype.val : WordType c → Ω → V)) Subtype.val_injective
  simpa only [Nat.card_eq_fintype_card,Fintype.card_fun] using h

theorem balanced_typeGraph {V W : Type u} [Nonempty V] [Fintype W] {G : Graph V} {H : Graph W}
    {D : ℕ} (hD : 0<D) (F : Fin D → Hom G H)
    (hb : ∀ v v' h, frequency (fun i => F i v) h = frequency (fun i => F i v') h) :
    ∃ (K : Type u) (_ : Finite K) (J : Graph K),
      Transitive J ∧ Nonempty (Hom G J) ∧ Nonempty (Hom J H) ∧
        Nat.card K ≤ Fintype.card W ^ D := by
  classical
  let v₀ : V := Classical.choice inferInstance
  let c : Fin D → W := fun i => F i v₀
  let i₀ : Fin D := ⟨0,hD⟩
  let J := typeGraph H c i₀
  let a : Hom G J :=
    ⟨fun v => ⟨fun i => F i v,fun h => hb v v₀ h⟩,fun he i => (F i).preserve he⟩
  let b : Hom J H := ⟨fun w => w.val i₀,fun he => he i₀⟩
  refine ⟨WordType c,inferInstance,J,typeGraph_transitive H c i₀,⟨a⟩,⟨b⟩,?_⟩
  simpa using typeGraph_card c

theorem finite_criterion {V W : Type u} [Nonempty V] [Fintype W]
    (G : Graph V) (H : Graph W) :
    (∃ (K : Type u) (_ : Finite K) (J : Graph K),
      Transitive J ∧ Nonempty (Hom G J) ∧ Nonempty (Hom J H)) ↔ Balanced G H := by
  constructor
  · rintro ⟨K,hK,J,ht,⟨a⟩,⟨b⟩⟩
    exact finite_transitive_balanced a b ht
  · rintro ⟨D,hD,F,hb⟩
    obtain ⟨K,hK,J,ht,ha,hh,_⟩ := balanced_typeGraph hD F hb
    exact ⟨K,hK,J,ht,ha,hh⟩

end VT

#print axioms VT.wordAction_aut
#print axioms VT.typeGraph_transitive
#print axioms VT.typeGraph_card
#print axioms VT.balanced_typeGraph
#print axioms VT.finite_criterion
