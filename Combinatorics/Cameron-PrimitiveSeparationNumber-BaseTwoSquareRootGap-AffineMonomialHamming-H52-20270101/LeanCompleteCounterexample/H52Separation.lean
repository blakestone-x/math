import H52Primitive
namespace H52
variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]
def Separating (S : Finset (V F)) : Prop :=
  ∀ x y : V F, x≠y → ∃ s∈S, ¬FixOrbit s x y

theorem orbit_distance (hc : ringChar F ≠ 2) (s x y : V F) :
    FixOrbit s x y ↔ wt (x-s)=wt (y-s) :=
  (orbit_zero_translate s x y).trans (orbit_iff_wt hc _ _)

theorem separating_iff (hc : ringChar F ≠ 2) (S : Finset (V F)) :
    Separating S ↔ ∀ x y : V F, x≠y → ∃ s∈S, wt (x-s) ≠ wt (y-s) := by
  simp only [Separating,orbit_distance hc]

theorem no_two_empty_rows (hc : ringChar F ≠ 2) {S : Finset (V F)} (hS : Separating S)
    {a b : F} (ha : ∀ s∈S, s.1≠a) (hb : ∀ s∈S, s.1≠b) : a=b := by
  by_contra hn
  have hxy : ((a,0) : V F) ≠ (b,0) := fun h => hn (congrArg Prod.fst h)
  obtain ⟨s,hs,h⟩ := (separating_iff hc S).mp hS _ _ hxy
  exact h (by classical
    simp [wt,sub_eq_zero,Ne.symm (ha s hs),Ne.symm (hb s hs)])

theorem separation_lower (hc : ringChar F ≠ 2) {S : Finset (V F)} (hS : Separating S) :
    Fintype.card F ≤ S.card+1 := by
  classical
  let R : Finset F := S.image Prod.fst
  have hcard : (Finset.univ \ R).card ≤ 1 := by
    rw [Finset.card_le_one]
    intro a ha b hb
    apply no_two_empty_rows hc hS
    · intro s hs he
      exact (Finset.mem_sdiff.mp ha).2 (Finset.mem_image.mpr ⟨s,hs,he⟩)
    · intro s hs he
      exact (Finset.mem_sdiff.mp hb).2 (Finset.mem_image.mpr ⟨s,hs,he⟩)
  have hsum : (Finset.univ \ R).card+R.card=Fintype.card F := by
    rw [Finset.card_sdiff,Finset.inter_univ,Finset.card_univ]
    exact Nat.sub_add_cancel (Finset.card_le_univ R)
  have hR : R.card ≤ S.card := Finset.card_image_le
  omega

theorem rank_three (hc : ringChar F ≠ 2) :
    ∃ w : V F → ℕ, (∀ x, w x < 3) ∧ Function.Surjective (fun x : V F => (⟨wt x,by have := wt_le_two x; omega⟩ : Fin 3)) ∧
    ∀ x y, FixOrbit 0 x y ↔ w x=w y := by
  refine ⟨wt,fun x => by have := wt_le_two x; omega,?_,orbit_iff_wt hc⟩
  intro i
  fin_cases i
  · exact ⟨0,by apply Fin.ext; simp [wt]⟩
  · exact ⟨(1,0),by apply Fin.ext; simp [wt]⟩
  · exact ⟨(1,1),by apply Fin.ext; simp [wt]⟩

theorem singleton_not_base (hc : ringChar F ≠ 2) (s : V F) : ¬BaseSet {s} := by
  intro hs
  have hchi : quadraticChar F ((-1:F)*(-1))=1 := by simp
  let g := diag (s+s) (-1) (-1) (neg_ne_zero.mpr one_ne_zero) (neg_ne_zero.mpr one_ne_zero) hchi
  have hfix : g • s=s := by ext <;> simp [g]
  have hident := hs g (by intro x hx; have he : x=s := Finset.mem_singleton.mp hx; subst x; exact hfix)
  have hx : g • (s+(1,0)) = s+(1,0) := by rw [hident,one_smul]
  have hneg : (-1:F)=1 := by
    have h := congrArg Prod.fst hx
    simp [g] at h
    linear_combination h
  exact Ring.neg_one_ne_one_of_char_ne_two hc hneg

theorem minimum_base_two (hc : ringChar F ≠ 2) :
    (∃ S : Finset (V F), S.card=2 ∧ BaseSet S) ∧ ∀ S : Finset (V F), BaseSet S → 2≤S.card := by
  refine ⟨base_two,?_⟩
  intro S hS
  by_contra h
  have hsmall : S.card≤1 := by omega
  rcases Finset.card_le_one_iff_subset_singleton.mp hsmall with ⟨s,hs⟩
  exact singleton_not_base hc s (fun g hg => hS g (fun x hx => hg x (hs hx)))

end H52

#print axioms H52.Separating
#print axioms H52.orbit_distance
#print axioms H52.separating_iff
#print axioms H52.no_two_empty_rows
#print axioms H52.separation_lower
#print axioms H52.rank_three
#print axioms H52.singleton_not_base
#print axioms H52.minimum_base_two
