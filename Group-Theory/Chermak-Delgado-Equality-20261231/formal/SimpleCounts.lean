import Unrestricted
import Mathlib.GroupTheory.SpecificGroups.Alternating
open Subgroup Finset CD
namespace Solvability
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G]
local instance : Fintype (Subgroup G) := Fintype.ofFinite _

def number (G : Type) [Group G] [Finite G] (d : ℕ) :=
  ((univ : Finset (Subgroup G)).filter fun H : Subgroup G => Nat.card H = d).card

theorem budget (G : Type) [Group G] [Finite G] (s : Finset ℕ) :
    ∑ d ∈ s, number G d ≤ total G := by
  unfold number total
  rw [sum_card_fiberwise_eq_card_filter,Nat.card_eq_fintype_card]
  exact (card_filter_le _ _).trans (card_univ.le)

theorem orbit_bound (H : Subgroup G) : H.normalizer.index ≤ number G (Nat.card H) := by
  let f := fun q : G ⧸ H.normalizer => H.map (MulAut.conj q.out).toMonoidHom
  have inj : Function.Injective f := by
    intro u v eq
    rw [← QuotientGroup.out_eq' u,← QuotientGroup.out_eq' v,QuotientGroup.eq]
    apply mem_normalizer_iff.mpr
    intro x
    have m (q : G ⧸ H.normalizer) (y : G) : y ∈ f q ↔ q.out⁻¹ * y * q.out ∈ H := by
      unfold f
      rw [Subgroup.mem_map_equiv]
      rfl
    have e := (m v (v.out*x*v.out⁻¹)).symm.trans ((show v.out*x*v.out⁻¹ ∈ f v ↔
      v.out*x*v.out⁻¹ ∈ f u by rw [eq]).trans (m u _))
    rw [show v.out⁻¹*(v.out*x*v.out⁻¹)*v.out = x by group,
        show u.out⁻¹*(v.out*x*v.out⁻¹)*u.out = u.out⁻¹*v.out*x*(u.out⁻¹*v.out)⁻¹ by group] at e
    exact e
  letI := Fintype.ofFinite (G ⧸ H.normalizer)
  have sub : univ.image f ⊆ ((univ : Finset (Subgroup G)).filter fun U => Nat.card U = Nat.card H) := by
    intro U hu
    obtain ⟨q,_,rfl⟩ := mem_image.mp hu
    exact mem_filter.mpr ⟨mem_univ _,card_map_of_injective (MulAut.conj q.out).injective⟩
  have b := Finset.card_le_card sub
  rw [card_image_of_injective _ inj,card_univ,← Nat.card_eq_fintype_card] at b
  exact b

variable [IsSimpleGroup G] (ns : ¬IsSolvable G)
include ns

theorem degree {H : Subgroup G} (lt : H ≠ ⊤) :
    2 * Nat.card G ∣ H.index.factorial := by
  let X := G ⧸ H
  letI := Fintype.ofFinite X
  haveI : Nontrivial X := Finite.one_lt_card_iff_nontrivial.mp (one_lt_index_of_ne_top lt)
  let f := MulAction.toPermHom G X
  have inj : Function.Injective f := by
    apply (MonoidHom.ker_eq_bot_iff f).mp
    refine (IsSimpleGroup.eq_bot_or_eq_top_of_normal _ f.normal_ker).resolve_right ?_
    intro h
    apply lt
    apply top_unique
    intro x _
    have e := MonoidHom.mem_ker.mp (show x ∈ f.ker from h.symm ▸ mem_top _)
    have v : ((1 : G) : X) = ↑(x * 1) := congrArg (fun a : Equiv.Perm X => a (1:G)) e.symm
    simpa using (QuotientGroup.eq.mp v)
  let s := (Equiv.Perm.sign : Equiv.Perm X →* _).comp f
  have ker : s.ker = ⊤ := by
    refine (IsSimpleGroup.eq_bot_or_eq_top_of_normal _ s.normal_ker).resolve_left ?_
    intro h
    exact ns (isSolvable_of_comm fun x y =>
      (MonoidHom.ker_eq_bot_iff _).mp h (by rw [map_mul,map_mul,mul_comm]))
  let g := f.codRestrict (alternatingGroup X) (fun x =>
    show x ∈ s.ker from ker.symm ▸ mem_top _)
  have h := card_dvd_of_injective g (fun _ _ e => inj (congrArg Subtype.val e))
  have ix : H.index = Fintype.card X := Nat.card_eq_fintype_card
  rw [ix,← Fintype.card_perm,← two_mul_card_alternatingGroup,← Nat.card_eq_fintype_card]
  exact Nat.mul_dvd_mul_left 2 h

omit ns in
theorem normalizer_small {H : Subgroup G} (l : 1 < Nat.card H) (u : Nat.card H < Nat.card G) :
    H.normalizer ≠ ⊤ := by
  intro h
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal H (normalizer_eq_top_iff.mp h) with e|e
  · exact l.ne' (Subgroup.card_eq_one.mpr e)
  exact u.ne (H.card_eq_iff_eq_top.mpr e)
end
end Solvability
