import PalLiteralPairs
import PalMoment
namespace Palindrome
open scoped BigOperators
noncomputable section
local instance (g n:ℕ):Fintype (FreeDigits g n):=inferInstanceAs (Fintype (Fin (g-1) × (Fin (half n-1) → Fin g)))
local instance (g m d:ℕ):Fintype (PairSample g m d):=inferInstanceAs (Fintype (FreeDigits g (m+d) × FreeDigits g m))

theorem eventMass_sample (g m d:ℕ) (E:PairSample g m d → Prop) [DecidablePred E]:
    eventMass Finset.univ E=(Fintype.card (PairSample g m d):ℝ)*(sampleProbability g m d E:ℝ):=by
  classical
  unfold eventMass sampleProbability
  have HC:Nat.card {x:PairSample g m d // E x}=(Finset.univ.filter E).card:=by
    rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
  rw [HC,Nat.card_eq_fintype_card]
  push_cast
  by_cases H:Fintype.card (PairSample g m d)=0
  · have Hf:(Finset.univ.filter E).card=0:=by
      have :=Finset.card_filter_le Finset.univ E
      rw [Finset.card_univ,H] at this
      omega
    simp [H,Hf]
  · have Hn:(Fintype.card (PairSample g m d):ℝ) ≠ 0:=by exact_mod_cast H
    field_simp

theorem actual_block_probability (g m d:ℕ) (B:Finset ℕ) (hg:2 ≤ g)
    (hstarts:∀ j∈B,1 ≤ j  ∧  j+d+2 ≤ m/2)
    (hsize:2*g^d ≤ B.card):
    let a:=(((g:ℝ)-1)/g)^4
    2*a/(1+8*a) ≤ (sampleProbability g m d (fun x:PairSample g m d=>∃ j∈B,SampleSuccess g m d j x):ℝ):=by
  classical
  letI : ∀ j,DecidablePred (SampleSuccess g m d j):=fun _=>Classical.decPred _
  let A:Finset (PairSample g m d):=Finset.univ
  let a:ℝ:=(((g:ℝ)-1)/g)^4
  let η:ℝ:=a/(g:ℝ)^d
  let E:=SampleSuccess g m d
  have hg':(1:ℝ)<g:=by exact_mod_cast (show 1<g by omega)
  have ha:0<a:=by dsimp [a]; exact pow_pos (div_pos (sub_pos.mpr hg') (by linarith)) _
  have hη:0 ≤ η:=by dsimp [η]; exact div_nonneg ha.le (pow_nonneg (by linarith) _)
  have hA:0<A.card:=by
    have x:PairSample g m d:=((⟨0,by omega⟩,fun _=>⟨0,by omega⟩),(⟨0,by omega⟩,fun _=>⟨0,by omega⟩))
    exact Finset.card_pos.mpr ⟨x,Finset.mem_univ _⟩
  have hfirst:∀ j∈B,eventMass A (E j)=(A.card:ℝ)*η:=by
    intro j hj
    have H:=literal_sample_probability g m d j hg (hstarts j hj).1 (hstarts j hj).2
    rw [show A=Finset.univ from rfl,eventMass_sample,H]
    simp [η,a]
  have hcross:∀ j∈B,∀ k∈B,j ≠ k → eventMass A (fun x=>E j x  ∧  E k x) ≤ (A.card:ℝ)*4*η^2:=by
    intro j hj k hk hne
    have hpair (j k:ℕ) (hj:j∈B) (hk:k∈B) (hjk:j<k):
        (sampleProbability g m d (fun x=>E j x  ∧  E k x):ℝ) ≤ 4*η^2:=by
      have H:=literal_pair_upper g m d j k hg (hstarts j hj).1 hjk (hstarts k hk).2
      have HH: (sampleProbability g m d (fun x=>E j x  ∧  E k x):ℝ) ≤ 
          ((g:ℝ)/((g:ℝ)-1))^2*η^2:=by
        dsimp [η,a,E]
        exact_mod_cast H
      have HC:(g:ℝ)/((g:ℝ)-1) ≤ 2:=by
        rw [div_le_iff₀ (by linarith : 0<(g:ℝ)-1)]
        have : (2:ℝ) ≤ g:=by exact_mod_cast hg
        linarith
      have Hp:0 ≤ (g:ℝ)/((g:ℝ)-1):=div_nonneg (by linarith) (by linarith)
      exact HH.trans (mul_le_mul_of_nonneg_right (by nlinarith [sq_nonneg ((g:ℝ)/((g:ℝ)-1)-2)]) (sq_nonneg η))
    have Hpair: (sampleProbability g m d (fun x=>E j x  ∧  E k x):ℝ) ≤ 4*η^2:=by
      rcases lt_or_gt_of_ne hne with h|h
      · exact hpair j k hj hk h
      · have H: (fun x=>E j x  ∧  E k x)=(fun x=>E k x  ∧  E j x):=funext fun x=>propext and_comm
        rw [H]
        exact hpair k j hk hj h
    rw [show A=Finset.univ from rfl,eventMass_sample,Finset.card_univ]
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left Hpair (by positivity)
  have hm:2*a ≤ (B.card:ℝ)*η:=by
    have H:(2:ℝ)*(g:ℝ)^d ≤ B.card:=by exact_mod_cast hsize
    dsimp [η]
    rw [←mul_div_assoc,le_div_iff₀ (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_right H ha.le]
  have H:=block_probability_lower A B E η 4 a hη (by norm_num) ha hA hm hfirst hcross
  have hfilter:A.filter (fun x=>0<tests B E x)=Finset.univ.filter (fun x=>∃ j∈B,E j x):=by
    ext x
    simp only [A,Finset.mem_filter,Finset.mem_univ,true_and]
    constructor
    · intro h
      by_contra hn
      push Not at hn
      have h0:tests B E x=0:=Finset.sum_eq_zero (fun j hj=>by simp [indicator,hn j hj])
      linarith
    · rintro ⟨j,hj,he⟩
      have H:indicator (E j x)≤tests B E x:=by
        apply Finset.single_le_sum (f:=fun j=>indicator (E j x)) _ hj
        intro i hi
        change 0 ≤ indicator (E i x)
        unfold indicator
        split <;> norm_num
      have H1:indicator (E j x)=1:=by simp [indicator,he]
      rw [H1] at H
      exact lt_of_lt_of_le (by norm_num : (0:ℝ)<1) H
  rw [hfilter,show A.card=Fintype.card (PairSample g m d) by simp [A]] at H
  have Hm:=eventMass_sample g m d (fun x=>∃j∈B,E j x)
  unfold eventMass at Hm
  rw [Hm] at H
  have hN:(Fintype.card (PairSample g m d):ℝ) ≠ 0:=by
    apply Nat.cast_ne_zero.mpr
    exact Nat.ne_of_gt (by simpa [A] using hA)
  rw [mul_comm (Fintype.card (PairSample g m d):ℝ),mul_div_cancel_right₀ _ hN] at H
  norm_num at H ⊢
  simpa [a,E] using H

end
end Palindrome
#print axioms Palindrome.eventMass_sample
#print axioms Palindrome.actual_block_probability
