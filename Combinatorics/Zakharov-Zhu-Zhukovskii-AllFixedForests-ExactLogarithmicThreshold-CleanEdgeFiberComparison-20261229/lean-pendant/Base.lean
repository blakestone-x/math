import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Tactic

namespace PendantBootstrap
variable {W V U : Type*}

def Product (K : SimpleGraph V) (H : SimpleGraph U) : SimpleGraph (V×U) where
  Adj a b := (a.2=b.2 ∧ K.Adj a.1 b.1) ∨ (a.1=b.1 ∧ H.Adj a.2 b.2)
  symm := by
    intro a b h
    rcases h with h|h
    · exact Or.inl ⟨h.1.symm,K.symm h.2⟩
    · exact Or.inr ⟨h.1.symm,H.symm h.2⟩
  loopless := by
    constructor
    intro a
    simp

def Closed (F : SimpleGraph W) (G : SimpleGraph V) (A : V → V→Prop) : Prop :=
  ∀ f : W → V, Function.Injective f →
    (∀ i j, F.Adj i j → G.Adj (f i) (f j)) →
    ∀ i j, F.Adj i j →
      (∀ a b, F.Adj a b → ¬((a=i ∧ b=j) ∨ (a=j ∧ b=i)) → A (f a) (f b)) →
      A (f i) (f j)

structure Motif (F : SimpleGraph W) (u x z : W) : Prop where
  uz : u≠z
  ux : u≠x
  xz : x≠z
  leaf : ∀ w, F.Adj z w ↔ w=x
  support : ∀ w, F.Adj x w ↔ w=u ∨ w=z

structure PartialEmbed (F : SimpleGraph W) (K : SimpleGraph V) (excluded : W → Prop) (f : W → V) : Prop where
  inj : ∀ i j, ¬excluded i → ¬excluded j → f i=f j → i=j
  adj : ∀ i j, ¬excluded i → ¬excluded j → F.Adj i j → K.Adj (f i) (f j)

def TransitiveGraph (K : SimpleGraph V) : Prop :=
  ∀ a b : V, ∃ e : K ≃g K, e a=b

theorem translate_partial {F : SimpleGraph W} {K : SimpleGraph V} {excluded : W → Prop}
    {f : W → V} (hf : PartialEmbed F K excluded f) (ht : TransitiveGraph K) (w : W) (b : V) :
    ∃ g : W → V, PartialEmbed F K excluded g ∧ g w=b := by
  obtain ⟨e,he⟩ := ht (f w) b
  refine ⟨fun x => e (f x),⟨?_,?_⟩,he⟩
  · intro i j hi hj h
    exact hf.inj i j hi hj (e.injective h)
  · intro i j hi hj h
    exact e.map_rel_iff.mpr (hf.adj i j hi hj h)

theorem restrict_partial {F : SimpleGraph W} {K : SimpleGraph V} {f : W → V}
    {x z : W} (h : PartialEmbed F K (fun w => w=z) f) :
    PartialEmbed F K (fun w => w=x ∨ w=z) f := by
  constructor
  · intro i j hi hj he
    exact h.inj i j (fun e => hi (Or.inr e)) (fun e => hj (Or.inr e)) he
  · intro i j hi hj he
    exact h.adj i j (fun e => hi (Or.inr e)) (fun e => hj (Or.inr e)) he

def LayerFull (K : SimpleGraph V) (A : (V×U) → (V×U) → Prop) (h : U) :=
  ∀ a b, K.Adj a b → A (a,h) (b,h)

def LayerStars (K : SimpleGraph V) (H : SimpleGraph U) (A : (V×U) → (V×U) → Prop) (h : U) :=
  ∀ a : V, ∀ b : V×U, (Product K H).Adj (a,h) b → A (a,h) b

theorem stars_full {K : SimpleGraph V} {H : SimpleGraph U} {A : (V×U) → (V×U) → Prop} {h : U}
    (hs : LayerStars K H A h) : LayerFull K A h :=
  fun a b hab => hs a (b,h) (Or.inl ⟨rfl,hab⟩)

end PendantBootstrap

#print axioms PendantBootstrap.translate_partial
#print axioms PendantBootstrap.restrict_partial
#print axioms PendantBootstrap.stars_full
