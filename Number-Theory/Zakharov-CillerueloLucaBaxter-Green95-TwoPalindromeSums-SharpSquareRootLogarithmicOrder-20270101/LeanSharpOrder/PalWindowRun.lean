import PalRunCount
namespace Palindrome
open scoped BigOperators
noncomputable section

def runWindow (n ℓ j:ℕ):Finset (Fin n):=
  Finset.univ.filter (fun i=>j ≤ i.val  ∧  i.val<j+ℓ)

theorem runWindow_card (n ℓ j:ℕ) (hℓ:0<ℓ) (hj:j+ℓ ≤ n):
    (runWindow n ℓ j).card=ℓ:=by
  let a:Fin n:=⟨j,by omega⟩
  let b:Fin n:=⟨j+ℓ-1,by omega⟩
  have H:runWindow n ℓ j=Finset.Icc a b:=by
    ext i
    simp only [runWindow,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_Icc]
    change (j ≤ i.val  ∧  i.val<j+ℓ)↔(j ≤ i.val  ∧  i.val ≤ j+ℓ-1)
    omega
  rw [H,Fin.card_Icc]
  change j+ℓ-1+1-j=ℓ
  omega

def NearMid (n ℓ j:ℕ):Prop:=j < half n  ∧  half n < j+ℓ

theorem window_notnear_fixed (n ℓ j:ℕ) (hℓ:0<ℓ) (hj:j+ℓ ≤ n) (hfar:¬NearMid n ℓ j):
    ℓ-1 ≤ (fixedIndices n (runWindow n ℓ j)).card:=by
  let W:=runWindow n ℓ j
  have hcard:W.card=ℓ:=runWindow_card n ℓ j hℓ hj
  have H: (mirrorSet n W).card=W.card:=by
    by_cases h:j+ℓ ≤ half n
    · apply mirror_left_injective
      intro i hi
      have H: j ≤ i.val  ∧  i.val<j+ℓ:=(Finset.mem_filter.mp hi).2
      unfold MirrorLeft half at *
      omega
    · apply mirror_right_injective
      intro i hi
      have H: j ≤ i.val  ∧  i.val<j+ℓ:=(Finset.mem_filter.mp hi).2
      unfold MirrorLeft
      have Hnear:half n ≤ j:=by unfold NearMid at hfar; omega
      unfold half at Hnear
      omega
  have H':=fixedIndices_card n W
  rw [H,hcard] at H'
  exact Nat.sub_le_of_le_add H'

theorem window_fixed_lower (n ℓ j:ℕ) (hℓ:0<ℓ) (hj:j+ℓ ≤ n):
    (ℓ+1)/2-1 ≤ (fixedIndices n (runWindow n ℓ j)).card:=by
  have H:=fixedIndices_run_bound n (runWindow n ℓ j)
  rw [runWindow_card n ℓ j hℓ hj] at H
  omega

def NearStarts (n ℓ:ℕ):Finset ℕ:=by
  classical
  exact (Finset.range (n-ℓ+1)).filter (NearMid n ℓ)

theorem near_start_count (n ℓ:ℕ): (NearStarts n ℓ).card ≤ ℓ+1:=by
  classical
  unfold NearStarts
  have H:((Finset.range (n-ℓ+1)).filter (NearMid n ℓ))⊆Finset.Icc (half n-ℓ) (half n):=by
    intro j hj
    have h:= (Finset.mem_filter.mp hj).2
    unfold NearMid at h
    exact Finset.mem_Icc.mpr ⟨by omega,by omega⟩
  have H':=Finset.card_le_card H
  rw [Nat.card_Icc] at H'
  omega

theorem window_run_far (g n ℓ j:ℕ) (hg:2 ≤ g) (hn:0<n) (hℓ:0<ℓ) (hj:j+ℓ ≤ n)
    (hfar:¬NearMid n ℓ j) (c:Fin g):
    runProbability g n (runWindow n ℓ j) c ≤ 1/(g:ℚ)^(ℓ-1):=by
  apply (run_probability_upper g n hg hn _ c).trans
  apply one_div_le_one_div_of_le (by positivity)
  apply pow_le_pow_right₀ (by exact_mod_cast (show 1 ≤ g by omega))
  exact window_notnear_fixed n ℓ j hℓ hj hfar

theorem window_run_near (g n ℓ j:ℕ) (hg:2 ≤ g) (hn:0<n) (hℓ:0<ℓ) (hj:j+ℓ ≤ n)
    (c:Fin g):
    runProbability g n (runWindow n ℓ j) c ≤ 1/(g:ℚ)^((ℓ+1)/2-1):=by
  apply (run_probability_upper g n hg hn _ c).trans
  apply one_div_le_one_div_of_le (by positivity)
  apply pow_le_pow_right₀ (by exact_mod_cast (show 1 ≤ g by omega))
  exact window_fixed_lower n ℓ j hℓ hj

end
end Palindrome
#print axioms Palindrome.runWindow_card
#print axioms Palindrome.window_notnear_fixed
#print axioms Palindrome.window_fixed_lower
#print axioms Palindrome.near_start_count
#print axioms Palindrome.window_run_far
#print axioms Palindrome.window_run_near
