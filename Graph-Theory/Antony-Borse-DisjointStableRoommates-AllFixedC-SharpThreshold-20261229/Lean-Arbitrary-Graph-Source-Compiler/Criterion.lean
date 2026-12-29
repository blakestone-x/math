import Model
namespace Roommates
open Finset
variable {V : Type*} {c : ℕ} {G : Instance V c}

def better (C : Coloring G) (v : V) (r : Fin c) : Finset (Fin c) :=
  (Iio r).image (C.col v)

def worse (C : Coloring G) (v : V) (r : Fin c) : Finset (Fin c) :=
  (Ioi r).image (C.col v)

theorem mem_better (C : Coloring G) (v : V) (r h : Fin c) :
    h∈better C v r ↔ (C.col v).symm h<r := by
  simp only [better,mem_image,mem_Iio]
  constructor
  · rintro ⟨a,ha,he⟩
    simpa [←he] using ha
  · intro ha
    exact ⟨(C.col v).symm h,ha,by simp⟩

theorem mem_worse (C : Coloring G) (v : V) (r h : Fin c) :
    h∈worse C v r ↔ r<(C.col v).symm h := by
  simp only [worse,mem_image,mem_Ioi]
  constructor
  · rintro ⟨a,ha,he⟩
    simpa [←he] using ha
  · intro ha
    exact ⟨(C.col v).symm h,ha,by simp⟩

theorem blocking_iff (C : Coloring G) (v : V) (r h : Fin c) :
    (Prefers (colorMatching C h) v r ∧ Prefers (colorMatching C h) (G.nbr v r) r.rev)
       ↔ h∈worse C v r ∧ h∈worse C (G.nbr v r) r.rev := by
  simp [Prefers,colorMatching,mem_worse]

theorem better_worse_card (C : Coloring G) (v u : V) (r : Fin c) :
    (better C v r).card=(worse C u r.rev).card := by
  rw [better,worse,card_image_of_injective _ (C.col v).injective,
    card_image_of_injective _ (C.col u).injective,Fin.card_Iio,Fin.card_Ioi,Fin.val_rev]
  have hr:=r.isLt
  omega

theorem no_block_iff_prefix (C : Coloring G) (v : V) (r : Fin c) :
    (∀ h,¬(Prefers (colorMatching C h) v r ∧ Prefers (colorMatching C h) (G.nbr v r) r.rev))
      ↔ better C v r=worse C (G.nbr v r) r.rev := by
  constructor
  · intro H
    symm
    apply eq_of_subset_of_card_le ?_ (le_of_eq (better_worse_card C v (G.nbr v r) r))
    intro h hh
    have hn := ((blocking_iff C v r h).not.mp (H h))
    have hn' : h∉worse C v r := fun he=>hn ⟨he,hh⟩
    have hle : (C.col v).symm h≤r := le_of_not_gt (fun he=>hn' ((mem_worse C v r h).2 he))
    have hne : (C.col v).symm h≠r := by
      intro he
      have he' : h=C.col v r := by rw [←he]; simp
      rw [he',C.shared v r,mem_worse] at hh
      simp at hh
    exact (mem_better C v r h).2 (lt_of_le_of_ne hle hne)
  · intro H h hb
    obtain ⟨hw,hwy⟩ := (blocking_iff C v r h).1 hb
    rw [←H] at hwy
    exact (not_lt_of_ge (le_of_lt ((mem_better C v r h).1 hwy))) ((mem_worse C v r h).1 hw)

theorem stable_coloring_iff (C : Coloring G) :
    (∀ h,Stable G (colorMatching C h)) ↔ ∀ v r,better C v r=worse C (G.nbr v r) r.rev := by
  constructor
  · intro hs v r
    exact (no_block_iff_prefix C v r).1 (fun h=>(hs h).2 v r)
  · intro h j
    exact ⟨color_matching C j,fun v r=>(no_block_iff_prefix C v r).2 (h v r) j⟩

theorem family_iff_prefix (G : Instance V c) :
    (∃ m : Fin c→V→Option (Fin c),DisjointFamily G m) ↔
      ∃ C : Coloring G,∀ v r,better C v r=worse C (G.nbr v r) r.rev := by
  constructor
  · rintro ⟨m,hm⟩
    obtain ⟨C,hC⟩:=family_coloring m hm
    refine ⟨C,(stable_coloring_iff C).1 ?_⟩
    intro h
    have he : colorMatching C h=m h := funext (hC h)
    rw [he]
    exact hm.1 h
  · rintro ⟨C,hC⟩
    exact ⟨colorMatching C,⟨(stable_coloring_iff C).2 hC,color_disjoint C⟩⟩

end Roommates
#print axioms Roommates.better
#print axioms Roommates.worse
#print axioms Roommates.mem_better
#print axioms Roommates.mem_worse
#print axioms Roommates.blocking_iff
#print axioms Roommates.better_worse_card
#print axioms Roommates.no_block_iff_prefix
#print axioms Roommates.stable_coloring_iff
#print axioms Roommates.family_iff_prefix
