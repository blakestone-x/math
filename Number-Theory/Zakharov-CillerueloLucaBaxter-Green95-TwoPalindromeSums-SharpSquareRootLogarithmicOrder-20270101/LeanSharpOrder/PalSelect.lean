import PalLayout
namespace Palindrome
open scoped BigOperators
noncomputable section

def successfulStarts (g m d b:ℕ) (x:PairSample g m d):Finset ℕ:=by
  classical
  exact (layoutStarts g d b).filter (fun j=>SampleSuccess g m d j x)

def successfulBlocks (g m d:ℕ) (x:PairSample g m d):Finset ℕ:=by
  classical
  exact (layoutBlocks g m d).filter (fun b=> (successfulStarts g m d b x).Nonempty)

def chosenStart (g m d:ℕ) (x:PairSample g m d) (b:ℕ):ℕ:=
  if h:(successfulStarts g m d b x).Nonempty then (successfulStarts g m d b x).min' h else 0

def chosenWindows (g m d:ℕ) (x:PairSample g m d):Finset ℕ:=
  (successfulBlocks g m d x).image (chosenStart g m d x)

theorem chosen_mem (g m d:ℕ) (x:PairSample g m d) (b:ℕ) (hb:b∈successfulBlocks g m d x):
    chosenStart g m d x b∈layoutStarts g d b  ∧  SampleSuccess g m d (chosenStart g m d x b) x:=by
  classical
  have H:(successfulStarts g m d b x).Nonempty:=(Finset.mem_filter.mp hb).2
  unfold chosenStart
  rw [dif_pos H]
  exact Finset.mem_filter.mp (Finset.min'_mem _ H)

theorem chosen_count (g m d:ℕ) (x:PairSample g m d):
    (chosenWindows g m d x).card=(successfulBlocks g m d x).card:=by
  unfold chosenWindows
  apply Finset.card_image_of_injOn
  intro b hb c hc he
  by_contra hne
  have Hj:chosenStart g m d x b∈layoutStarts g d b:=(chosen_mem g m d x b hb).1
  have Hk:chosenStart g m d x c∈layoutStarts g d c:=(chosen_mem g m d x c hc).1
  rcases lt_or_gt_of_ne hne with h|h
  · have :=layout_separated g d b c h _ _ Hj Hk
    omega
  · have :=layout_separated g d c b h _ _ Hk Hj
    omega

theorem chosen_valid (g m d:ℕ) (x:PairSample g m d):
    (∀ j∈chosenWindows g m d x,SampleSuccess g m d j x)  ∧ 
    (∀ j∈chosenWindows g m d x,∀ k∈chosenWindows g m d x,j ≠ k → j+d+2 ≤ k ∨ k+d+2 ≤ j):=by
  constructor
  · intro j hj
    obtain ⟨b,hb,rfl⟩:=Finset.mem_image.mp hj
    exact (chosen_mem g m d x b hb).2
  · intro j hj k hk hne
    obtain ⟨b,hb,rfl⟩:=Finset.mem_image.mp hj
    obtain ⟨c,hc,rfl⟩:=Finset.mem_image.mp hk
    have hbc:b ≠ c:=fun he=>hne (by rw [he])
    have Hj:chosenStart g m d x b∈layoutStarts g d b:=(chosen_mem g m d x b hb).1
    have Hk:chosenStart g m d x c∈layoutStarts g d c:=(chosen_mem g m d x c hc).1
    rcases lt_or_gt_of_ne hbc with h|h
    · exact Or.inl (layout_separated g d b c h _ _ Hj Hk)
    · exact Or.inr (layout_separated g d c b h _ _ Hk Hj)

theorem chosen_weight_product (g m d:ℕ) (x:PairSample g m d):
    (1/2:ℚ)^(chosenWindows g m d x).card=
      ∏ b∈layoutBlocks g m d,sampleBlockWeight g m d (layoutStarts g d b) x:=by
  classical
  rw [chosen_count]
  let S:=successfulBlocks g m d x
  let J:=layoutBlocks g m d
  have H (b:ℕ) (hb:b∈J):sampleBlockWeight g m d (layoutStarts g d b) x=(if b∈S then 1/2 else 1):=by
    have HH:b∈S ↔ ∃j∈layoutStarts g d b,SampleSuccess g m d j x:=by
      change b∈successfulBlocks g m d x↔_
      constructor
      · intro h
        obtain ⟨j,hj⟩:=(Finset.mem_filter.mp h).2
        exact ⟨j,(Finset.mem_filter.mp hj).1,(Finset.mem_filter.mp hj).2⟩
      · rintro ⟨j,hj,h⟩
        exact Finset.mem_filter.mpr ⟨hb,⟨j,Finset.mem_filter.mpr ⟨hj,h⟩⟩⟩
    unfold sampleBlockWeight
    by_cases h:b∈S
    · rw [if_pos h,if_pos (HH.mp h)]
    · rw [if_neg h,if_neg (fun h'=>h (HH.mpr h'))]
  rw [Finset.prod_congr rfl H]
  have HS:S⊆J:=Finset.filter_subset _ _
  have HP:∏b∈J,(if b∈S then (1/2:ℚ) else 1)=∏b∈S,(if b∈S then (1/2:ℚ) else 1):=by
    symm
    apply Finset.prod_subset HS
    intro b hb h
    rw [if_neg h]
  rw [HP,Finset.prod_congr rfl (g:=fun _=> (1/2:ℚ)) (fun b hb=>if_pos hb),Finset.prod_const]

end
end Palindrome
#print axioms Palindrome.chosen_count
#print axioms Palindrome.chosen_valid
#print axioms Palindrome.chosen_weight_product
