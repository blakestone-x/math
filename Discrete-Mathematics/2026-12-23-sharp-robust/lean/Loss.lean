import Rich
namespace Sharp
open Finset Robust
set_option maxHeartbeats 1000000
variable {m N : ℕ} {T : Finset (ZMod N)} {z : ZMod N}

/-- At least two surviving first steps per remaining unit of tolerance. -/
theorem residual (s : Paths T m z) (F : Finset (ZMod N)) (hf : F.card < m) :
    ∃ A : Finset (ZMod N), 2*(m-F.card) ≤ A.card ∧
      ∀ a ∈ A, (a ∈ T ∧ Safe F a) ∧ (z-a ∈ T ∧ Safe F (z-a)) := by
  obtain ⟨J,g,c⟩ := s
  let B := F ∪ F.image Neg.neg
  have kill (x) : x ∉ B → Safe F x := by
    intro h
    exact ⟨fun a => h (mem_union.mpr (.inl a)),fun a => h
      (mem_union.mpr (.inr (mem_image.mpr ⟨-x,a,neg_neg x⟩)))⟩
  have elim (C E : Finset (ZMod N)) (sz : 2*(m-F.card)+C.card+E.card ≤ J.card)
      (b : ∀ x ∈ J, x ∉ C → x ∉ B) (d : ∀ x ∈ J, z-x ∉ E → z-x ∉ B) :
      ∃ A : Finset (ZMod N), 2*(m-F.card) ≤ A.card ∧
        ∀ a ∈ A, (a ∈ T ∧ Safe F a) ∧ (z-a ∈ T ∧ Safe F (z-a)) := by
    let D := E.image (fun x => z-x)
    have e : D.card ≤ E.card := card_image_le
    refine ⟨J \ (C ∪ D),?_,?_⟩
    · have := card_sdiff_add_card_inter J (C ∪ D)
      have t := (card_le_card (show J ∩ (C ∪ D) ⊆ C ∪ D from inter_subset_right)).trans (card_union_le C D)
      omega
    · intro x hx
      obtain ⟨j,out⟩ := mem_sdiff.mp hx
      have a := not_or.mp (mt mem_union.mpr out)
      exact ⟨⟨(g x j).1,kill _ (b x j a.1)⟩,⟨(g x j).2,kill _ (d x j (fun u =>
        a.2 (mem_image.mpr ⟨z-x,u,sub_sub_cancel z x⟩)))⟩⟩
  obtain ⟨a,cl,sk⟩ := c
  have bound (I : Finset (ZMod N)) (u : ∀ x ∈ I, -x ∉ I) :
      (I ∩ B).card ≤ F.card := by
    have h : I ∩ B ⊆ F.image (fun x => if x ∈ I then x else -x) := by
      intro x hx
      obtain ⟨v,w⟩ := mem_inter.mp hx
      rcases mem_union.mp w with g|g
      · exact mem_image.mpr ⟨x,g,ite_eq_left v⟩
      obtain ⟨y,hy,rfl⟩ := mem_image.mp g
      exact mem_image.mpr ⟨y,hy,ite_eq_right (fun t => u y t v)⟩
    exact (card_le_card h).trans card_image_le
  let Q := J.image fun x => z-x
  have inv : ∀ x ∈ Q, -x ∉ Q := by
    intro x hx hy
    obtain ⟨u,hu,rfl⟩ := mem_image.mp hx
    obtain ⟨v,hv,eq⟩ := mem_image.mp hy
    exact cl u hu v hv eq.symm
  have := bound Q inv
  have := bound J sk
  exact elim (J ∩ B) (Q ∩ B) (by omega)
    (fun _ u w v => w (mem_inter.mpr ⟨u,v⟩))
    (fun x u w v => w (mem_inter.mpr ⟨mem_image_of_mem (fun y => z-y) u,v⟩))

#print axioms residual
end Sharp
