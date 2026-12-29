import Path
namespace PendantBootstrap
open Relation
variable {W V U : Type*}

theorem adjacent_layer_stars {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U}
    {u x z : W} {A : (V×U) → (V×U) → Prop} {h k : U}
    (hm : Motif F u x z) (hc : Closed F (Product K H) A) (hsym : Symmetric A)
    (hanchor : ∀ a : V, ∃ f : W → V, PartialEmbed F K (fun w => w=x ∨ w=z) f ∧ f u=a)
    (hstars : LayerStars K H A h) (hhk : H.Adj h k) : LayerStars K H A k := by
  classical
  have hkh : k≠h := hhk.symm.ne
  intro c b hab
  by_cases hb : b.2=h
  · rcases b with ⟨d,j⟩
    change j=h at hb
    subst j
    rcases hab with hab|hab
    · exact (hkh hab.1).elim
    · have he : c=d := hab.1
      subst d
      exact hsym (hstars c (c,k) (Or.inr ⟨rfl,hhk⟩))
  · obtain ⟨f,hf,he⟩ := hanchor c
    have hmatch : (Product K H).Adj (f u,h) (c,k) := Or.inr ⟨he,hhk⟩
    have hactive : A (f u,h) (c,k) := hstars _ _ hmatch
    have h := hc (pathGlue f x z h (c,k) b)
      (pathGlue_inj hf hm.xz hkh hb hab.ne) (pathGlue_edges hm hf hmatch hab)
      x z ((hm.support z).mpr (Or.inr rfl))
      (pathGlue_others_active hm hf hsym hactive (stars_full hstars))
    rwa [pathGlue_x,pathGlue_z f hm.xz _ _ _] at h

theorem connected_layers_fill {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U}
    {u x z : W} {A : (V×U) → (V×U) → Prop} {h₀ : U}
    (hm : Motif F u x z) (hc : Closed F (Product K H) A) (hsym : Symmetric A)
    (hanchor : ∀ a : V, ∃ f : W → V, PartialEmbed F K (fun w => w=x ∨ w=z) f ∧ f u=a)
    (hstars : LayerStars K H A h₀) (hH : H.Connected) :
    ∀ a b, (Product K H).Adj a b → A a b := by
  have hs_all : ∀ j, H.Reachable h₀ j → LayerStars K H A j := by
    intro j hr
    rw [H.reachable_iff_reflTransGen] at hr
    induction hr with
    | refl => exact hstars
    | tail _ hstep ih => exact adjacent_layer_stars hm hc hsym hanchor ih hstep
  rintro ⟨c,h⟩ b hb
  exact hs_all h (hH h₀ h) c b hb

theorem pendant_product_fill {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U}
    {u x z : W} {A : (V×U) → (V×U) → Prop} {h₀ : U}
    (hm : Motif F u x z) (hc : Closed F (Product K H) A) (hsym : Symmetric A)
    (hK : TransitiveGraph K) (hH : H.Connected)
    (hf : ∃ f : W → V, PartialEmbed F K (fun w => w=z) f)
    (hfull : LayerFull K A h₀) : ∀ a b, (Product K H).Adj a b → A a b := by
  obtain ⟨f,hf⟩ := hf
  have hleaf := fill_layer_stars hm hc (fun a => translate_partial hf hK x a) hfull
  exact connected_layers_fill hm hc hsym
    (fun a => translate_partial (restrict_partial (x:=x) hf) hK u a) hleaf hH

def BootstrapClosure (F : SimpleGraph W) (G : SimpleGraph V) (A : V → V → Prop)
    (u v : V) := ∀ B : V → V → Prop, Symmetric B → Closed F G B →
      (∀ a b, A a b → B a b) → B u v

theorem bootstrap_contains {F : SimpleGraph W} {G : SimpleGraph V} {A : V → V → Prop} :
    ∀ a b, A a b → BootstrapClosure F G A a b := by
  intro a b hab B _ _ h
  exact h a b hab

theorem bootstrap_symmetric {F : SimpleGraph W} {G : SimpleGraph V} {A : V → V → Prop} :
    Symmetric (BootstrapClosure F G A) := by
  intro a b h B hs hc hA
  exact hs (h B hs hc hA)

theorem bootstrap_closed {F : SimpleGraph W} {G : SimpleGraph V} {A : V → V → Prop} :
    Closed F G (BootstrapClosure F G A) := by
  intro f hfi hfa i j hij hother B hs hc hA
  apply hc f hfi hfa i j hij
  intro a b hab hn
  exact hother a b hab hn B hs hc hA

theorem pendant_bootstrap_percolates {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U}
    {u x z : W} {A : (V×U) → (V×U) → Prop} {h₀ : U}
    (hm : Motif F u x z) (hK : TransitiveGraph K) (hH : H.Connected)
    (hf : ∃ f : W → V, PartialEmbed F K (fun w => w=z) f)
    (hfull : LayerFull K A h₀) :
    ∀ a b, (Product K H).Adj a b → BootstrapClosure F (Product K H) A a b := by
  exact pendant_product_fill hm bootstrap_closed bootstrap_symmetric hK hH hf
    (fun a b hab => bootstrap_contains _ _ (hfull a b hab))

end PendantBootstrap

#print axioms PendantBootstrap.adjacent_layer_stars
#print axioms PendantBootstrap.connected_layers_fill
#print axioms PendantBootstrap.pendant_product_fill
#print axioms PendantBootstrap.bootstrap_contains
#print axioms PendantBootstrap.bootstrap_symmetric
#print axioms PendantBootstrap.bootstrap_closed
#print axioms PendantBootstrap.pendant_bootstrap_percolates
