import PalBlockIndep
namespace Palindrome
open scoped BigOperators
noncomputable section

def blockSize (g d:ℕ):ℕ:=2*g^d+d+2
def blockStartCount (g d:ℕ):ℕ:=2*g^d+1
def layoutBlocks (g m d:ℕ):Finset ℕ:=Finset.range ((m/2-1)/blockSize g d)
def layoutStarts (g d b:ℕ):Finset ℕ:=Finset.Ico (1+b*blockSize g d) (1+b*blockSize g d+blockStartCount g d)

theorem layout_start_count (g d b:ℕ):(layoutStarts g d b).card=blockStartCount g d:=by
  rw [layoutStarts,Nat.card_Ico]
  omega

theorem layout_eligible (g m d:ℕ) (b:ℕ) (hb:b∈layoutBlocks g m d) (j:ℕ) (hj:j∈layoutStarts g d b):
    1 ≤ j  ∧  j+d+2 ≤ m/2:=by
  have H:=Finset.mem_range.mp hb
  have hj':=Finset.mem_Ico.mp hj
  have H1:(b+1)*blockSize g d ≤ ((m/2-1)/blockSize g d)*blockSize g d:=
    Nat.mul_le_mul_right _ (by omega)
  have H2:=Nat.div_mul_le_self (m/2-1) (blockSize g d)
  rw [Nat.succ_mul] at H1
  unfold blockSize blockStartCount at *
  omega

theorem layout_separated (g d b c:ℕ) (hbc:b<c) (j k:ℕ)
    (hj:j∈layoutStarts g d b) (hk:k∈layoutStarts g d c):
    j+d+2 ≤ k:=by
  have hj':=Finset.mem_Ico.mp hj
  have hk':=Finset.mem_Ico.mp hk
  have H:(b+1)*blockSize g d ≤ c*blockSize g d:=Nat.mul_le_mul_right _ hbc
  rw [Nat.succ_mul] at H
  unfold blockSize blockStartCount at *
  omega

local instance (g n:ℕ):Fintype (FreeDigits g n):=inferInstanceAs (Fintype (Fin (g-1) × (Fin (half n-1) → Fin g)))
local instance (g m d:ℕ):Fintype (PairSample g m d):=inferInstanceAs (Fintype (FreeDigits g (m+d) × FreeDigits g m))

theorem layout_independence (g m d:ℕ) (hg:2 ≤ g):
    mean (fun x:PairSample g m d=>∏b∈layoutBlocks g m d,sampleBlockWeight g m d (layoutStarts g d b) x)=
      ∏b∈layoutBlocks g m d,mean (sampleBlockWeight g m d (layoutStarts g d b)):=by
  apply actual_block_independence g m d hg
  · exact layout_eligible g m d
  · intro b hb c hc hne j hj k hk
    rcases lt_or_gt_of_ne hne with h|h
    · exact Or.inl (layout_separated g d b c h j k hj hk)
    · exact Or.inr (layout_separated g d c b h k j hk hj)

theorem sample_weight_mean (g m d:ℕ) (hg:2 ≤ g) (B:Finset ℕ):
    mean (sampleBlockWeight g m d B)=1-sampleProbability g m d (fun x=>∃j∈B,SampleSuccess g m d j x)/2:=by
  classical
  let E:=fun x:PairSample g m d=>∃j∈B,SampleSuccess g m d j x
  have H:=block_factor E
  have hW:sampleBlockWeight g m d B=(fun x=>if E x then (1/2:ℚ) else 1):=by funext x; rfl
  rw [hW]
  unfold mean sampleProbability
  rw [H,Nat.card_eq_fintype_card,Fintype.card_subtype,Nat.card_eq_fintype_card]
  have Hn:(Fintype.card (PairSample g m d):ℚ) ≠ 0:=by
    have x:PairSample g m d:=((⟨0,by omega⟩,fun _=>⟨0,by omega⟩),(⟨0,by omega⟩,fun _=>⟨0,by omega⟩))
    exact_mod_cast (Nat.ne_of_gt (Fintype.card_pos_iff.mpr ⟨x⟩))
  change ((Fintype.card (PairSample g m d):ℚ) - ((Finset.univ.filter E).card:ℚ)/2) /
      (Fintype.card (PairSample g m d):ℚ)=1-((Finset.univ.filter E).card:ℚ)/(Fintype.card (PairSample g m d):ℚ)/2
  field_simp

theorem layout_mean_bound (g m d:ℕ) (hg:2 ≤ g):
    let a:ℚ:=(((g:ℚ)-1)/g)^4
    mean (fun x:PairSample g m d=>∏b∈layoutBlocks g m d,sampleBlockWeight g m d (layoutStarts g d b) x) ≤ 
      (1-a/(1+8*a))^(layoutBlocks g m d).card:=by
  classical
  dsimp only
  let a:ℚ:=(((g:ℚ)-1)/g)^4
  let C:ℚ:=1-a/(1+8*a)
  rw [layout_independence g m d hg]
  have H (b:ℕ) (hb:b∈layoutBlocks g m d):mean (sampleBlockWeight g m d (layoutStarts g d b)) ≤ C:=by
    rw [sample_weight_mean g m d hg]
    have H:=actual_block_probability g m d (layoutStarts g d b) hg (layout_eligible g m d b hb) (by rw [layout_start_count]; unfold blockStartCount; omega)
    have Hq:2*a/(1+8*a) ≤ sampleProbability g m d (fun x=>∃j∈layoutStarts g d b,SampleSuccess g m d j x):=by
      have HC:((2*a/(1+8*a):ℚ):ℝ) ≤ (sampleProbability g m d (fun x=>∃j∈layoutStarts g d b,SampleSuccess g m d j x):ℝ):=by
        dsimp [a]
        push_cast
        exact H
      exact_mod_cast HC
    have Hq':a/(1+8*a) ≤ sampleProbability g m d (fun x=>∃j∈layoutStarts g d b,SampleSuccess g m d j x)/2:=by
      calc
        _ = (2*a/(1+8*a))/2:=by ring
        _ ≤ _:=div_le_div_of_nonneg_right Hq (by norm_num)
    exact sub_le_sub_left Hq' 1
  have Hpos (b:ℕ) (_hb:b∈layoutBlocks g m d):0 ≤ mean (sampleBlockWeight g m d (layoutStarts g d b)):=by
    unfold mean
    apply div_nonneg _ (by positivity)
    apply Finset.sum_nonneg
    intro x hx
    unfold sampleBlockWeight
    split <;> norm_num
  change _ ≤ C^(layoutBlocks g m d).card
  rw [←Finset.prod_const]
  exact Finset.prod_le_prod Hpos H

end
end Palindrome
#print axioms Palindrome.layout_start_count
#print axioms Palindrome.layout_eligible
#print axioms Palindrome.layout_separated
#print axioms Palindrome.layout_independence
#print axioms Palindrome.sample_weight_mean
#print axioms Palindrome.layout_mean_bound
