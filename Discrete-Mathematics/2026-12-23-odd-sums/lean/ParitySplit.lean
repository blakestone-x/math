import AnyOrder
import ParityBase

/-! Split an ordinary two-basis. B counts even residues that are missed
by the even part, hence require two odd jumps. -/
namespace Descent
open Finset Parity
set_option maxHeartbeats 900000

variable {w : ℕ} [NeZero w]
noncomputable def evenPart (S : Finset (ZMod (2*w))) :=
  univ.filter (fun a : ZMod w => dbl w a ∈ S)
noncomputable def oddPart (S : Finset (ZMod (2*w))) :=
  univ.filter (fun a : ZMod w => dbl w a+1 ∈ S)
noncomputable def missing (S : Finset (ZMod (2*w))) :=
  univ \ ((evenPart S ×ˢ evenPart S).image (fun a => a.1+a.2))

omit [NeZero w] in
private theorem inj : Function.Injective (dbl w) := by
  intro a b h
  obtain ⟨i,rfl⟩ := ZMod.intCast_surjective a
  obtain ⟨j,rfl⟩ := ZMod.intCast_surjective b
  rw [dbl_int,dbl_int,← Int.cast_ofNat (R:=ZMod (2*w)) (n:=2),
    ← Int.cast_mul,← Int.cast_mul,ZMod.intCast_eq_intCast_iff_dvd_sub] at h
  rw [ZMod.intCast_eq_intCast_iff_dvd_sub]
  rw [← mul_sub,Nat.cast_mul,Nat.cast_ofNat] at h
  exact (mul_dvd_mul_iff_left (by norm_num : (2:ℤ) ≠ 0)).mp h

omit [NeZero w] in
private theorem diff (a b : ZMod w) : dbl w a ≠ dbl w b+1 := by
  intro he
  obtain ⟨i,rfl⟩ := ZMod.intCast_surjective a
  obtain ⟨j,rfl⟩ := ZMod.intCast_surjective b
  rw [dbl_int,dbl_int] at he
  let p := ZMod.castHom (dvd_mul_right 2 w) (ZMod 2)
  have h := congrArg p he
  rw [map_mul,map_add,map_mul,map_one,map_ofNat,show (2:ZMod 2)=0 by decide,
      zero_mul,zero_mul,zero_add] at h
  exact zero_ne_one h

private theorem cover {S : Finset (ZMod (2*w))} {x : ZMod (2*w)} (hx : x ∈ S) :
    (∃ a ∈ evenPart S, dbl w a=x) ∨ ∃ a ∈ oddPart S, dbl w a+1=x := by
  rcases parity_cases x with ⟨a,rfl⟩|⟨a,rfl⟩
  · exact .inl ⟨a,by simp [evenPart,hx],rfl⟩
  exact .inr ⟨a,by simp [oddPart,hx],rfl⟩

theorem counts (S : Finset (ZMod (2*w))) :
    (evenPart S).card + (oddPart S).card = S.card := by
  let X := (evenPart S).image (dbl w)
  let Y := (oddPart S).image (fun a => dbl w a+1)
  have ds : Disjoint X Y := by
    apply disjoint_left.mpr
    intro z hz h
    obtain ⟨a,_,rfl⟩ := mem_image.mp hz
    obtain ⟨b,_,he⟩ := mem_image.mp h
    exact diff a b he.symm
  have e : X ∪ Y = S := by
    ext x
    rw [mem_union]
    constructor
    · rintro (h|h) <;> obtain ⟨a,ha,rfl⟩ := mem_image.mp h <;> exact (mem_filter.mp ha).2
    intro hx
    exact (cover hx).imp mem_image.mpr mem_image.mpr
  have f := card_union_of_disjoint ds
  rw [e] at f
  unfold X Y at f
  rw [card_image_of_injective _ inj,card_image_of_injective _
    (show Function.Injective (fun a => dbl w a+1) from fun _ _ h => inj (add_right_cancel h))] at f
  exact f.symm

variable (S : Finset (ZMod (2*w)))
  (h : ∀ z, ∃ x ∈ S, ∃ y ∈ S, x+y=z)

include h in
theorem mixed : w ≤ (evenPart S).card * (oddPart S).card := by
  let F (p : ZMod w × ZMod w) := p.1+p.2
  have sub : (univ : Finset (ZMod w)) ⊆ (evenPart S ×ˢ oddPart S).image F := by
    intro a _
    obtain ⟨x,hx,y,hy,e⟩ := h (dbl w a+1)
    rcases cover hx with ⟨i,hi,rfl⟩|⟨i,hi,rfl⟩ <;>
      rcases cover hy with ⟨j,hj,rfl⟩|⟨j,hj,rfl⟩
    · rw [← map_add] at e
      exact False.elim (diff _ _ e)
    · rw [← add_assoc,← map_add] at e
      exact mem_image.mpr ⟨(i,j),mem_product.mpr ⟨hi,hj⟩,inj (add_right_cancel e)⟩
    · rw [add_comm (dbl w i+1),← add_assoc,← map_add] at e
      exact mem_image.mpr ⟨(j,i),mem_product.mpr ⟨hj,hi⟩,inj (add_right_cancel e)⟩
    rw [← add_assoc,add_right_cancel_iff,add_right_comm,← map_add] at e
    exact False.elim (diff _ _ e.symm)
  simpa only [card_univ,ZMod.card,card_product] using (card_le_card sub).trans card_image_le

include h in
theorem required (a : ZMod w) (ha : a ∈ missing S) :
    ∃ i ∈ oddPart S, ∃ j ∈ oddPart S, (dbl w i+1)+(dbl w j+1)=dbl w a := by
  obtain ⟨x,hx,y,hy,e⟩ := h (dbl w a)
  rcases cover hx with ⟨i,hi,rfl⟩|⟨i,hi,rfl⟩ <;>
    rcases cover hy with ⟨j,hj,rfl⟩|⟨j,hj,rfl⟩
  · rw [← map_add] at e
    exact False.elim ((mem_sdiff.mp ha).2 (mem_image.mpr
      ⟨(i,j),mem_product.mpr ⟨hi,hj⟩,inj e⟩))
  · rw [← add_assoc,← map_add] at e
    exact False.elim (diff _ _ e.symm)
  · rw [add_right_comm,← map_add] at e
    exact False.elim (diff _ _ e.symm)
  exact ⟨i,hi,j,hj,e⟩

theorem restricted (sym : ∀ x ∈ S, -x ∈ S) :
    (∀ x ∈ evenPart S, -x ∈ evenPart S) ∧
      ∀ z, z ∉ missing S → ∃ x ∈ evenPart S, ∃ y ∈ evenPart S, x+y=z := by
  constructor
  · intro x hx
    refine mem_filter.mpr ⟨mem_univ _,?_⟩
    rw [map_neg]
    exact sym _ (mem_filter.mp hx).2
  intro z hz
  unfold missing at hz
  rw [mem_sdiff, and_iff_right (mem_univ z),not_not] at hz
  obtain ⟨⟨x,y⟩,hxy,rfl⟩ := mem_image.mp hz
  exact ⟨x,(mem_product.mp hxy).1,y,(mem_product.mp hxy).2,rfl⟩

#print axioms required
end Descent
