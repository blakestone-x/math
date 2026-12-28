import Incidence
namespace Rhombus
noncomputable section
open Classical

theorem delta3_le_three (S F : Finset Pt)
    (h : ∀ v ∈ F, v ∉ S ∧ RhombusSet (insert v S)) : F.card ≤ 3 := by
  by_cases hf : F.Nonempty
  · obtain ⟨v,hv⟩ := hf
    obtain ⟨a,b,c,he,_,_,_,_⟩ := complete_of_rhombus S v (h v hv).1 (h v hv).2
    have hsub : F ⊆ {b+c-a,a+c-b,a+b-c} := by
      intro w hw
      have hh := completion_of_set he (complete_of_rhombus S w (h w hw).1 (h w hw).2)
      rcases hh with hh|hh|hh <;> simp [hh.2]
    exact (Finset.card_le_card hsub).trans ((Finset.card_insert_le _ _).trans (by
      have hh := Finset.card_insert_le (a+c-b) ({a+b-c} : Finset Pt)
      simp only [Finset.card_singleton] at hh; omega))
  · rw [Finset.not_nonempty_iff_eq_empty.mp hf]; simp

-- General exact deterministic alteration: one chosen point per nonempty forbidden edge.
theorem alteration {V : Type*} (J : Finset V) (G : Finset (Finset V))
    (h : ∀ e ∈ G, e.Nonempty) : ∃ S ⊆ J, (∀ e ∈ G, ¬e ⊆ S) ∧ J.card ≤ S.card+G.card := by
  classical
  by_cases hG : G.Nonempty
  · obtain ⟨e0,he0⟩ := hG
    let g : Finset V → V := fun e => if he : e∈G then (h e he).choose else (h e0 he0).choose
    let D : Finset V := G.image g
    have hcard : D.card ≤ G.card := Finset.card_image_le
    refine ⟨J\D,Finset.sdiff_subset,?_,?_⟩
    · intro e he hsub
      have hw := (h e he).choose_spec
      have hd : (h e he).choose ∈ D := Finset.mem_image.mpr ⟨e,he,by simp [g,he]⟩
      exact (Finset.mem_sdiff.mp (hsub hw)).2 hd
    · have hh := Finset.card_sdiff_add_card_inter J D
      have hi : (J∩D).card ≤ D.card := Finset.card_le_card Finset.inter_subset_right
      omega
  · have he : G = ∅ := Finset.not_nonempty_iff_eq_empty.mp hG
    subst G
    exact ⟨J,Finset.Subset.rfl,by simp,by simp⟩

end
end Rhombus

#print axioms Rhombus.delta3_le_three
#print axioms Rhombus.alteration
