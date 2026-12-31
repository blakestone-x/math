import VT.Cayley

open Relation
namespace VT

noncomputable def basePerms {V W : Type*} [DecidableEq V] (v₀ : V) {G : Graph V} {H : Graph W}
    {D : ℕ} (F : Fin D → Hom G H)
    (hb : ∀ v v' h, frequency (fun i => F i v) h = frequency (fun i => F i v') h)
    (v : V) : Equiv.Perm (Fin D) :=
  if v=v₀ then Equiv.refl _ else
    fiberPerm (fun i => F i v) (fun i => F i v₀) (hb v v₀)

theorem basePerms_zero {V W : Type*} [DecidableEq V] (v₀ : V) {G : Graph V} {H : Graph W}
    {D : ℕ} (F : Fin D → Hom G H) (hb) :
    basePerms v₀ F hb v₀ = 1 := by
  simp [basePerms]; rfl

theorem basePerms_spec {V W : Type*} [DecidableEq V] (v₀ : V) {G : Graph V} {H : Graph W}
    {D : ℕ} (F : Fin D → Hom G H) (hb) (v : V) (i : Fin D) :
    F (basePerms v₀ F hb v i) v₀ = F i v := by
  by_cases he : v=v₀
  · subst v; simp [basePerms]
  · simpa [basePerms,he] using fiberPerm_spec (fun i => F i v) (fun i => F i v₀) (hb v v₀) i

theorem basePerms_ne {V W : Type*} [DecidableEq V] (v₀ : V) {G : Graph V} {H : Graph W}
    {D : ℕ} (hD : 0<D) (F : Fin D → Hom G H) (hb) :
    ∀ x y, G.Adj x y → basePerms v₀ F hb x ≠ basePerms v₀ F hb y := by
  intro x y he h
  let i : Fin D := ⟨0,hD⟩
  have h1 := basePerms_spec v₀ F hb x i
  have h2 := basePerms_spec v₀ F hb y i
  rw [h] at h1
  have hAdj := (F i).preserve he
  have H' : F i x = F i y := h1.symm.trans h2
  rw [H'] at hAdj
  exact H.loopless _ hAdj

theorem perm_cayley_hom {V W : Type*} [DecidableEq V] (v₀ : V) {G : Graph V} {H : Graph W}
    {D : ℕ} (hD : 0<D) (F : Fin D → Hom G H) (hb) :
    Nonempty (Hom (cayley G (generator (basePerms v₀ F hb)) (gen_ne (basePerms_ne v₀ hD F hb))) H) := by
  let p := basePerms v₀ F hb
  let i₀ : Fin D := ⟨0,hD⟩
  let C := cayley G (generator p) (gen_ne (basePerms_ne v₀ hD F hb))
  let c : Fin D → W := fun i => F i v₀
  let f : generated p → W := fun x => c (x.val i₀)
  refine ⟨⟨f,?_⟩⟩
  rintro x y ⟨a,b,he,hy⟩
  let j := (p a)⁻¹ (x.val i₀)
  have hxj : p a j = x.val i₀ := by simp [j]
  have hyj : y.val i₀ = p b j := by
    rw [hy]
    rfl
  change H.Adj (c (x.val i₀)) (c (y.val i₀))
  rw [← hxj,hyj]
  change H.Adj (F (p a j) v₀) (F (p b j) v₀)
  rw [basePerms_spec v₀ F hb a j,basePerms_spec v₀ F hb b j]
  exact (F j).preserve he

theorem perm_subgroup_card {V : Type*} {D : ℕ} (p : V → Equiv.Perm (Fin D)) :
    Nat.card (generated p) ≤ D.factorial := by
  have h := Nat.card_le_card_of_injective (f := (Subtype.val : generated p → Equiv.Perm (Fin D))) Subtype.val_injective
  simpa only [Nat.card_eq_fintype_card,Fintype.card_perm,Fintype.card_fin] using h

theorem balanced_cayley {V W : Type*} [DecidableEq V] [Finite V] (v₀ : V)
    {G : Graph V} {H : Graph W} {D : ℕ} (hD : 0<D) (F : Fin D → Hom G H) (hb) :
    let p := basePerms v₀ F hb
    let J := cayley G (generator p) (gen_ne (basePerms_ne v₀ hD F hb))
    Transitive J ∧ Nonempty (Hom G J) ∧ Nonempty (Hom J H) ∧
    Nat.card (generated p) ≤ D.factorial ∧
    (∀ x : generated p, Nat.card {y // J.Adj x y} ≤ Nat.card {ab : V × V // G.Adj ab.1 ab.2}) ∧
    (Connected G → Connected J) := by
  dsimp only
  refine ⟨cayley_transitive _ _ _,cayley_embedding _ _ _,perm_cayley_hom v₀ hD F hb,
    perm_subgroup_card _,cayley_degree_bound _ _ _,?_⟩
  exact generated_connected (basePerms_ne v₀ hD F hb) v₀ (basePerms_zero v₀ F hb)

end VT

#print axioms VT.basePerms_zero
#print axioms VT.basePerms_spec
#print axioms VT.basePerms_ne
#print axioms VT.perm_cayley_hom
#print axioms VT.perm_subgroup_card
#print axioms VT.balanced_cayley
