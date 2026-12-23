import Rich
import Labels
namespace Sharp
open Finset Transfer
set_option maxHeartbeats 1000000

theorem repair {n q p k : ℕ} [NeZero n] [NeZero q] [NeZero p]
    (hn : 4 ∣ n) (R : ℕ) (rq : R ≤ q) (rp : R ≤ p) (le : q ≤ p) (size : 2*k ≤ R^2) :
    ∃ S : Finset (V n q p), S.card ≤ 4*R*p ∧ (∀ a ∈ S, -a ∈ S) ∧
      (∀ a ∈ S, -a ≠ a) ∧ ∀ z : V n q p, z.1+z.1 = 0 → Paths S k z := by
  let a := ((n/4:ℕ):ZMod n)
  have halfA : a+a=half n := by
    unfold a half
    rw [← Nat.cast_add,show n/4+n/4=n/2 by omega]
  have nonzero := (halves (show n%2=0 by omega)).1
  have na : -a ≠ a := by
    intro h
    apply nonzero
    rw [← halfA]
    nth_rw 1 [← h]
    exact neg_add_cancel _
  let A := (univ ×ˢ range R).image (fun t : ZMod q × ℕ => (a,t.1,(↑t.2:ZMod p)))
  let B := (range R ×ˢ univ).image (fun t : ℕ × ZMod p => (a,(↑t.1:ZMod q),t.2))
  let C := A ∪ B
  let S := C ∪ C.image Neg.neg
  have ne : ∀ x ∈ C, -x ≠ x := by
    intro x hx h
    rcases mem_union.mp hx with v|v
    · obtain ⟨y,_,rfl⟩ := mem_image.mp v
      exact na (congrArg Prod.fst h)
    obtain ⟨y,_,rfl⟩ := mem_image.mp v
    exact na (congrArg Prod.fst h)
  refine ⟨S,?_,?_,?_,?_⟩
  · have hA : A.card ≤ p*R := by
      apply card_image_le.trans
      rw [card_product,card_range,card_univ,ZMod.card]
      exact Nat.mul_le_mul_right _ le
    have hB : B.card ≤ R*p := by
      apply card_image_le.trans
      rw [card_product,card_range,card_univ,ZMod.card]
    have s : S.card ≤ C.card+C.card :=
      (card_union_le _ _).trans (Nat.add_le_add_left card_image_le _)
    have c : C.card ≤ A.card+B.card := card_union_le _ _
    nlinarith
  · intro x hx
    rcases mem_union.mp hx with v|v
    · exact mem_union.mpr (.inr (mem_image_of_mem _ v))
    obtain ⟨y,hy,rfl⟩ := mem_image.mp v
    exact mem_union.mpr (.inl (by rw [neg_neg]; exact hy))
  · intro x hx e
    rcases mem_union.mp hx with v|v
    · exact ne _ v e
    obtain ⟨y,hy,rfl⟩ := mem_image.mp v
    exact ne _ hy (neg_injective e)
  rintro ⟨z,s,t⟩ (h : z+z=0)
  let sign : ZMod q ≃+ ZMod q := if z-a=a then AddEquiv.refl _ else AddEquiv.neg _
  let f (ij : ℕ × ℕ) : V n q p := (a,s-sign ij.1,↑ij.2)
  let I := range R ×ˢ range R
  have inj : Set.InjOn f I := by
    rintro ⟨i,j⟩ h ⟨u,v⟩ g e
    simp only [I,mem_coe,mem_product,mem_range] at h g
    have e1 : s-sign (i:ZMod q) = s-sign u := congrArg (fun z => z.2.1) e
    have e2 : (j:ZMod p) = ↑v := congrArg (fun z => z.2.2) e
    have eq := congrArg ZMod.val (sign.injective (sub_right_injective e1))
    have et := congrArg ZMod.val e2
    rw [ZMod.val_natCast_of_lt (h.1.trans_le rq),ZMod.val_natCast_of_lt (g.1.trans_le rq)] at eq
    rw [ZMod.val_natCast_of_lt (h.2.trans_le rp),ZMod.val_natCast_of_lt (g.2.trans_le rp)] at et
    exact Prod.ext eq et
  have alt : z-a=a ∨ z-a= -a := by
    rcases fixed (neg_eq_of_add_eq_zero_right h) with g|g
    · right; rw [g,zero_sub]
    · left; rw [g,← halfA,add_sub_cancel_right]
  have nd : -(z-a) ≠ z-a := by
    rcases alt with g|g
    · rwa [g]
    · rw [g,neg_neg]
      exact Ne.symm na
  refine ⟨I.image f,?_,?_,?_,?_⟩
  · intro x hx
    obtain ⟨⟨i,j⟩,b,rfl⟩ := mem_image.mp hx
    obtain ⟨hi,hj⟩ := mem_product.mp b
    refine ⟨mem_union.mpr (.inl (mem_union.mpr (.inl ?_))),?_⟩
    · exact mem_image.mpr ⟨(s-sign i,j),mem_product.mpr ⟨mem_univ _,hj⟩,rfl⟩
    · have mem (u : ZMod p) : (a,(i:ZMod q),u) ∈ C :=
        mem_union.mpr (.inr (mem_image.mpr ⟨(i,u),mem_product.mpr ⟨hi,mem_univ _⟩,rfl⟩))
      rcases alt with g|g
      · exact mem_union.mpr (.inl (by simpa [f,g,sign] using mem (t-j)))
      · -- For a negative point, use
        -- the negative horizontal index in the choice of first step.
        exact mem_union.mpr (.inr (mem_image.mpr ⟨_,mem (-(t-j)),by simp [f,g,sign,na]⟩))
  · rw [card_image_iff.mpr inj,card_product,card_range,← sq]
    exact size
  · intro x hx y hy e
    obtain ⟨i,_,rfl⟩ := mem_image.mp hx
    obtain ⟨j,_,rfl⟩ := mem_image.mp hy
    exact nd (congrArg Prod.fst e)
  · intro x hx h
    obtain ⟨i,_,rfl⟩ := mem_image.mp hx
    obtain ⟨j,_,e⟩ := mem_image.mp h
    exact na (congrArg Prod.fst e.symm)

#print axioms repair
end Sharp
