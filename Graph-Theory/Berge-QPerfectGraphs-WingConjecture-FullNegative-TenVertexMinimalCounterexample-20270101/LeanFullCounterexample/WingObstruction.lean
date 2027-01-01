import CycleCore

namespace BergeWing
def cv (i : Fin 5) : V := Fin.castLE (by decide : 5 ≤ 10) i
def pentCross (a b c d e : Fin 5) : Prop :=
  (adj (cv a) (cv c) ∧ adj (cv b) (cv d)) ∨
  (adj (cv a) (cv c) ∧ adj (cv b) (cv e)) ∨
  (adj (cv a) (cv d) ∧ adj (cv b) (cv e)) ∨
  (adj (cv a) (cv d) ∧ adj (cv c) (cv e)) ∨
  (adj (cv b) (cv d) ∧ adj (cv c) (cv e))
instance (a b c d e : Fin 5) : Decidable (pentCross a b c d e) := by unfold pentCross; infer_instance
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem pent_cross_check : ∀ a b c d e : Fin 5,
  pentAdj (cv a) (cv b) → pentAdj (cv b) (cv c) → pentAdj (cv c) (cv d) →
  pentAdj (cv d) (cv e) → pentAdj (cv e) (cv a) →
  a ≠ c → b ≠ d → c ≠ e → d ≠ a → e ≠ b → pentCross a b c d e := by decide
theorem cross_of_pent_cycle (f : Fin 5 → V) (hf : Function.Injective f)
    (hc : ∀ i, (f i).val < 5) (hp : ∀ i, pentAdj (f i) (f (next i))) : crossing f := by
  let g : Fin 5 → Fin 5 := fun i => ⟨(f i).val,hc i⟩
  have hmap : ∀ i, cv (g i) = f i := fun i => Fin.ext rfl
  have hi : Function.Injective g := fun a b h => hf (Fin.ext (congrArg (fun x : Fin 5 => x.val) h))
  have hn : ∀ i j : Fin 5, i ≠ j → g i ≠ g j := fun i j hne he => hne (hi he)
  have h := pent_cross_check (g 0) (g 1) (g 2) (g 3) (g 4)
  simp only [hmap] at h
  specialize h (hp 0) (hp 1) (hp 2) (hp 3) (hp 4)
    (hn 0 2 (by decide)) (hn 1 3 (by decide)) (hn 2 4 (by decide)) (hn 3 0 (by decide)) (hn 4 1 (by decide))
  unfold pentCross at h
  simp only [hmap] at h
  rcases h with h|h|h|h|h
  · exact ⟨0,1,2,3,by decide,by decide,by decide,h⟩
  · exact ⟨0,1,2,4,by decide,by decide,by decide,h⟩
  · exact ⟨0,1,3,4,by decide,by decide,by decide,h⟩
  · exact ⟨0,2,3,4,by decide,by decide,by decide,h⟩
  · exact ⟨1,2,3,4,by decide,by decide,by decide,h⟩
theorem no_allowed_winged_cycle {n : Nat} (hn : 3 ≤ n) (ho : Odd n) (f : Fin n → V)
    (hcy : cycle f) (hw : fullyWinged f) : crossing f := by
  have hc := central_of_winged hn f hcy hw
  have hle := central_size_bound f hcy.1 hc
  have hcases : n = 3 ∨ n = 5 := by obtain ⟨j,hj⟩ := ho; omega
  rcases hcases with rfl|rfl
  · have h := central_triangle_unwingable (f 0) (f 1) (f 2) (hc 0) (hc 1) (hc 2)
      ⟨hcy.2 0,hcy.2 1,hcy.2 2⟩
    rcases h with h|h|h
    · obtain ⟨w,hout,h0,h1⟩ := hw 0
      rcases h w h0 h1 with e|e|e
      · exact (hout 0 e).elim
      · exact (hout 1 e).elim
      · exact (hout 2 e).elim
    · obtain ⟨w,hout,h1,h2⟩ := hw 1
      rcases h w h1 h2 with e|e|e
      · exact (hout 0 e).elim
      · exact (hout 1 e).elim
      · exact (hout 2 e).elim
    · obtain ⟨w,hout,h2,h0⟩ := hw 2
      rcases h w h2 h0 with e|e|e
      · exact (hout 0 e).elim
      · exact (hout 1 e).elim
      · exact (hout 2 e).elim
  · apply cross_of_pent_cycle f hcy.1 hc
    intro i
    by_contra hp
    obtain ⟨w,hout,ha,hb⟩ := hw i
    have h5 := chord_common_central (f i) (f (next i)) w (hcy.2 i) (hc i) (hc _) hp ha hb
    let g : Fin 5 → Fin 5 := fun j => ⟨(f j).val,hc j⟩
    have hg : Function.Injective g := fun a b h => hcy.1 (Fin.ext (congrArg (fun x : Fin 5 => x.val) h))
    have hsurj : Function.Surjective g := Finite.injective_iff_surjective.mp hg
    obtain ⟨j,hj⟩ := hsurj ⟨w.val,h5⟩
    exact hout j (Fin.ext (congrArg (fun x : Fin 5 => x.val) hj).symm)
end BergeWing

#print axioms BergeWing.cv
#print axioms BergeWing.pentCross
#print axioms BergeWing.pent_cross_check
#print axioms BergeWing.cross_of_pent_cycle
#print axioms BergeWing.no_allowed_winged_cycle
