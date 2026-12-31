import Fox.Bands
namespace Fox
open scoped Pointwise BigOperators

def commonBands (h L : ℕ) (S : Finset ℕ) :=
  ((Finset.range (h+1)).erase 1).biUnion (fun j => band h j L S)

theorem race_decomp (h L : ℕ) (S : Finset ℕ) (hh : 0<h) :
    h • race L S=commonBands h L S∪band h 1 L S := by
  rw [race_expand]
  ext x; simp only [commonBands,Finset.mem_biUnion,Finset.mem_erase,Finset.mem_range,Finset.mem_union]
  constructor
  · rintro ⟨j,hj,hx⟩
    by_cases he : j=1
    · subst j; exact Or.inr hx
    · exact Or.inl ⟨j,⟨he,hj⟩,hx⟩
  · rintro (⟨j,⟨_,hj⟩,hx⟩|hx)
    · exact ⟨j,hj,hx⟩
    · exact ⟨1,by omega,hx⟩

theorem common_eq (h L D q : ℕ) (S T : Finset ℕ) (hq : 0<q) (hD : q≤D)
    (hs : ∀ x∈S,x≤D) (ht : ∀ x∈T,x≤D) :
    commonBands h L (outer D q S)=commonBands h L (outer D q T) := by
  apply Finset.biUnion_congr rfl
  intro j hj
  have hj' : j≠1 := (Finset.mem_erase.mp hj).1
  by_cases hz : j=0
  · subst j; simp [band]
  · have hj2 : 2≤j := by omega
    simp only [band,outer_nsmul D q S hq hD hs j hj2,outer_nsmul D q T hq hD ht j hj2]

theorem bands_disjoint (h H L D q : ℕ) (S : Finset ℕ) (hh : 0<h) (hH : h≤H)
    (hL : L=3*D+H+1) (hq : q≤D) (hs : ∀ x∈S,x≤D) :
    Disjoint (commonBands h L (outer D q S)) (band h 1 L (outer D q S)) := by
  rw [Finset.disjoint_left]
  intro x hx hy
  obtain ⟨j,hj,hx⟩ := Finset.mem_biUnion.mp hx
  have hj' : j≠1 := (Finset.mem_erase.mp hj).1
  rw [band_one] at hy
  obtain ⟨z,hz,he⟩ := mem_shift.mp hy
  obtain ⟨s,hs',h1,h2⟩ := mem_dilate.mp hz
  have h3 := outer_bound D q S hq hs s hs'
  have hlow : L≤x := by omega
  have hhigh : x<2*L := by omega
  by_cases hj0 : j=0
  · subst j
    simp only [band,zero_mul,tsub_zero,zero_nsmul,add_zero] at hx
    obtain ⟨u,hu,he'⟩ := mem_shift.mp hx
    have hu' := mem_interval.mp hu
    omega
  · obtain ⟨u,hu,he'⟩ := mem_shift.mp hx
    have hj2 : 2≤j := by omega
    have hmul := Nat.mul_le_mul_right L hj2
    omega

theorem race_card_diff (h H D q : ℕ) (S T : Finset ℕ) (hh : 0<h) (hH : h≤H)
    (hq : 0<q) (hD : q≤D) (hs : ∀ x∈S,x≤D) (ht : ∀ x∈T,x≤D)
    (hs0 : 0∈S) (ht0 : 0∈T) (hsD : D∈S) (htD : D∈T) :
    ((h • race (3*D+H+1) (outer D q S)).card : ℤ)-
      (h • race (3*D+H+1) (outer D q T)).card=
      (dilate h S).card-(dilate h T).card := by
  let L := 3*D+H+1
  change ((h • race L (outer D q S)).card : ℤ)-(h • race L (outer D q T)).card=_
  rw [race_decomp _ _ _ hh,race_decomp _ _ _ hh,
    Finset.card_union_of_disjoint (bands_disjoint h H L D q S hh hH rfl hD hs),
    Finset.card_union_of_disjoint (bands_disjoint h H L D q T hh hH rfl hD ht),
    common_eq h L D q S T hq hD hs ht,band_one,band_one,card_shift,card_shift,
    outer_dilate_card h D q S hh hD hs hs0 hsD,outer_dilate_card h D q T hh hD ht ht0 htD]
  push_cast
  ring

theorem race_eventual (h L D q : ℕ) (S T : Finset ℕ) (hh : 0<h)
    (hq : 0<q) (hD : q≤D) (hs : ∀ x∈S,x≤D) (ht : ∀ x∈T,x≤D)
    (he : dilate h S=dilate h T) :
    h • race L (outer D q S)=h • race L (outer D q T) := by
  rw [race_decomp _ _ _ hh,race_decomp _ _ _ hh,common_eq h L D q S T hq hD hs ht,
    band_one,band_one,dilate_outer,dilate_outer,he]

theorem race_bound (L D q : ℕ) (S : Finset ℕ) (hq : q≤D) (hs : ∀ x∈S,x≤D)
    (hL : 1≤L+3*D) : ∀ x∈race L (outer D q S),x≤L+3*D := by
  intro x hx
  simp only [race,Finset.mem_union,mem_interval,mem_shift] at hx
  rcases hx with hx | ⟨y,hy,rfl⟩
  · omega
  · have := outer_bound D q S hq hs y hy; omega
theorem race_zero (L : ℕ) (S : Finset ℕ) : 0∈race L S := by simp [race]
theorem race_card (L D q : ℕ) (S : Finset ℕ) :
    (race L (outer D q S)).card≤2+2*(sparse D q).card+S.card := by
  have hc := Finset.card_union_le (interval 1) (shift L (outer D q S))
  rw [card_interval,card_shift] at hc
  have ho := outer_card D q S
  unfold race; omega

#print axioms Fox.race_decomp
#print axioms Fox.common_eq
#print axioms Fox.bands_disjoint
#print axioms Fox.race_card_diff
#print axioms Fox.race_eventual
#print axioms Fox.race_bound
#print axioms Fox.race_zero
#print axioms Fox.race_card

end Fox
