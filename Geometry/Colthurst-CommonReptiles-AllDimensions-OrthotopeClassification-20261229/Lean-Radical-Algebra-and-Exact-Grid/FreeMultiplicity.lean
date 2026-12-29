import LinearFactors
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Data.Multiset.Count
namespace Orthotope
open Finset
variable {G : Type*} [Group G]

def Invariant (H : Subgroup G) (M : Multiset G) [DecidableEq G] : Prop :=
  ∀ h : H,∀ x : G,M.count ((h:G)*x)=M.count x

theorem invariant_group_finite [DecidableEq G] (H : Subgroup G) (M : Multiset G)
    (hM : M≠0) (hInv : Invariant H M) : Finite H := by
  have hne := Multiset.exists_mem_of_ne_zero hM
  obtain ⟨x,hx⟩:=hne
  let f : H→(M.toFinset : Set G) := fun h=>⟨(h:G)*x,Multiset.mem_toFinset.mpr (Multiset.count_pos.mp (by rw [hInv]; exact Multiset.count_pos.mpr hx))⟩
  apply Finite.of_injective f
  intro h j he
  apply Subtype.ext
  exact mul_right_cancel (congrArg Subtype.val he)

noncomputable def orbitFinset [DecidableEq G] (H : Subgroup G) [Fintype H] (x : G) : Finset G :=
  univ.image (fun h : H=>(h:G)*x)

theorem orbitFinset_card [DecidableEq G] (H : Subgroup G) [Fintype H] (x : G) :
    (orbitFinset H x).card=Fintype.card H := by
  rw [orbitFinset,card_image_of_injective]
  · exact card_univ
  · intro h j he
    exact Subtype.ext (mul_right_cancel he)

theorem orbit_mem_invariant [DecidableEq G] (H : Subgroup G) [Fintype H] (x y : G) (h : H) :
    (h:G)*y∈orbitFinset H x ↔ y∈orbitFinset H x := by
  constructor
  · intro he
    obtain ⟨j,_,hj⟩:=mem_image.mp he
    refine mem_image.mpr ⟨h⁻¹*j,mem_univ _,?_⟩
    change ((h:G)⁻¹*(j:G))*x=y
    rw [mul_assoc,hj,inv_mul_cancel_left]
  · intro he
    obtain ⟨j,_,hj⟩:=mem_image.mp he
    refine mem_image.mpr ⟨h*j,mem_univ _,?_⟩
    change ((h:G)*(j:G))*x=(h:G)*y
    rw [mul_assoc,hj]

theorem orbit_count_invariant [DecidableEq G] (H : Subgroup G) [Fintype H] (x : G) :
    Invariant H (orbitFinset H x).val := by
  intro h y
  rw [Multiset.count_eq_of_nodup (orbitFinset H x).nodup,
    Multiset.count_eq_of_nodup (orbitFinset H x).nodup]
  change (if (h:G)*y∈orbitFinset H x then 1 else 0)=(if y∈orbitFinset H x then 1 else 0)
  simp only [orbit_mem_invariant]

theorem orbit_submultiset [DecidableEq G] (H : Subgroup G) [Fintype H]
    (M : Multiset G) (hInv : Invariant H M) (x : G) (hx : x∈M) :
    (orbitFinset H x).val≤M := by
  apply Multiset.le_iff_count.mpr
  intro y
  rw [Multiset.count_eq_of_nodup (orbitFinset H x).nodup]
  by_cases he : y∈orbitFinset H x
  · change (if y∈orbitFinset H x then 1 else 0)≤M.count y
    rw [if_pos he]
    obtain ⟨j,_,hj⟩:=mem_image.mp he
    rw [←hj,hInv]
    exact Multiset.count_pos.mpr hx
  · change (if y∈orbitFinset H x then 1 else 0)≤M.count y
    rw [if_neg he]
    omega

theorem invariant_sub [DecidableEq G] (H : Subgroup G) (M N : Multiset G)
    (hM : Invariant H M) (hN : Invariant H N) : Invariant H (M-N) := by
  intro h x
  rw [Multiset.count_sub,Multiset.count_sub,hM,hN]

theorem finite_invariant_card_divides [DecidableEq G] (H : Subgroup G) [Fintype H] (M : Multiset G)
    (hInv : Invariant H M) : Fintype.card H ∣ M.card := by
  classical
  induction M using WellFounded.induction (measure Multiset.card).wf with
  | h M ih =>
    by_cases hM : M=0
    · simp [hM]
    obtain ⟨x,hx⟩:=Multiset.exists_mem_of_ne_zero hM
    let O := (orbitFinset H x).val
    have hO : O.card=Fintype.card H := orbitFinset_card H x
    have hsub : O≤M := orbit_submultiset H M hInv x hx
    have hOpos : 0<O.card := by rw [hO]; exact Fintype.card_pos
    have hsmall : (M-O).card<M.card := by
      rw [Multiset.card_sub hsub]
      have hh:=Multiset.card_le_card hsub
      omega
    have hI : Invariant H (M-O) := invariant_sub H M O hInv (orbit_count_invariant H x)
    have hd : Fintype.card H ∣ (M-O).card := ih (M-O) hsmall hI
    have hsum : (M-O).card+O.card=M.card := by
      rw [Multiset.card_sub hsub]
      exact Nat.sub_add_cancel (Multiset.card_le_card hsub)
    rw [←hsum,hO]
    exact Nat.dvd_add hd (dvd_refl _)

theorem invariant_group_dvd [DecidableEq G] (H : Subgroup G) (M : Multiset G)
    (hM : M≠0) (hInv : Invariant H M) :
    Finite H ∧ Nat.card H ∣ M.card := by
  have hfin:=invariant_group_finite H M hM hInv
  letI : Finite H:=hfin
  letI : Fintype H:=Fintype.ofFinite H
  exact ⟨hfin,by rw [Nat.card_eq_fintype_card]; exact finite_invariant_card_divides H M hInv⟩

end Orthotope
#print axioms Orthotope.Invariant
#print axioms Orthotope.invariant_group_finite
#print axioms Orthotope.orbitFinset
#print axioms Orthotope.orbitFinset_card
#print axioms Orthotope.orbit_mem_invariant
#print axioms Orthotope.orbit_count_invariant
#print axioms Orthotope.orbit_submultiset
#print axioms Orthotope.invariant_sub
#print axioms Orthotope.finite_invariant_card_divides
#print axioms Orthotope.invariant_group_dvd
