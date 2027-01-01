import PalWindowRun
namespace Palindrome
open scoped BigOperators
noncomputable section

def finitePr {ω:Type*} [Fintype ω] (E:ω → Prop):ℚ:=
  (Nat.card {x:ω // E x}:ℚ)/(Fintype.card ω:ℚ)

theorem finitePr_union {ω β:Type*} [Fintype ω] (B:Finset β) (E:β → ω → Prop):
    finitePr (fun x=>∃j∈B,E j x) ≤ ∑j∈B,finitePr (E j):=by
  classical
  let U:Finset ω:=Finset.univ
  let F:=fun j=>U.filter (E j)
  have H:(U.filter (fun x=>∃j∈B,E j x))=B.biUnion F:=by
    ext x
    simp [U,F]
  have HC:Nat.card {x:ω // ∃j∈B,E j x} ≤ ∑j∈B,Nat.card {x:ω // E j x}:=by
    have HE(j:β):Nat.card {x:ω // E j x}=(F j).card:=by
      rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
    simp_rw [HE]
    rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
    change (U.filter (fun x=>∃j∈B,E j x)).card ≤ _
    rw [H]
    exact Finset.card_biUnion_le
  unfold finitePr
  rw [←Finset.sum_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast HC

theorem finitePr_or {ω:Type*} [Fintype ω] (E F:ω → Prop):
    finitePr (fun x=>E x ∨ F x) ≤ finitePr E+finitePr F:=by
  classical
  have HC:Nat.card {x:ω // E x ∨ F x} ≤ Nat.card {x:ω // E x}+Nat.card {x:ω // F x}:=by
    rw [Nat.card_eq_fintype_card,Fintype.card_subtype,Nat.card_eq_fintype_card,Fintype.card_subtype,Nat.card_eq_fintype_card,Fintype.card_subtype]
    have H:Finset.univ.filter (fun x=>E x ∨ F x)=Finset.univ.filter E∪Finset.univ.filter F:=by ext x; simp
    rw [H]
    exact Finset.card_union_le _ _
  unfold finitePr
  rw [←add_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast HC

local instance (g n:ℕ):Fintype (FreeDigits g n):=inferInstanceAs (Fintype (Fin (g-1) × (Fin (half n-1) → Fin g)))

theorem finitePr_run (g n:ℕ) (W:Finset (Fin n)) (c:Fin g):
    finitePr (RunEvent g n W c)=runProbability g n W c:=by
  unfold finitePr runProbability
  have H:Nat.card (FreeDigits g n)=Fintype.card (FreeDigits g n):=Nat.card_eq_fintype_card
  rw [H]

def BadWindow (g n ℓ:ℕ) (hg:0<g) (x:FreeDigits g n):Prop:=
  ∃j∈Finset.range (n-ℓ+1),RunEvent g n (runWindow n ℓ j) (BottomDigit g hg) x ∨ 
      RunEvent g n (runWindow n ℓ j) (TopDigit g hg) x

theorem bad_window_bound (g n ℓ:ℕ) (hg:2 ≤ g) (hn:0<n) (hℓ:0<ℓ) (hℓn:ℓ ≤ n):
    finitePr (BadWindow g n ℓ (by omega)) ≤ 
      2*(n:ℚ)/(g:ℚ)^(ℓ-1)+2*((ℓ+1:ℕ):ℚ)/(g:ℚ)^((ℓ+1)/2-1):=by
  classical
  let B:=Finset.range (n-ℓ+1)
  let F:=fun j (x:FreeDigits g n)=>RunEvent g n (runWindow n ℓ j) (BottomDigit g (by omega)) x ∨ 
      RunEvent g n (runWindow n ℓ j) (TopDigit g (by omega)) x
  have H:=finitePr_union B F
  change finitePr (BadWindow g n ℓ (by omega)) ≤ ∑j∈B,finitePr (F j) at H
  apply H.trans
  have Hf (j:ℕ) (hj:j∈B) (hf:¬NearMid n ℓ j):finitePr (F j) ≤ 2/(g:ℚ)^(ℓ-1):=by
    have hj':j+ℓ ≤ n:=by have :=Finset.mem_range.mp hj; omega
    have H:=finitePr_or (RunEvent g n (runWindow n ℓ j) (BottomDigit g (by omega)))
      (RunEvent g n (runWindow n ℓ j) (TopDigit g (by omega)))
    rw [finitePr_run,finitePr_run] at H
    change finitePr (F j) ≤ _ at H
    have h0:=window_run_far g n ℓ j hg hn hℓ hj' hf (BottomDigit g (by omega))
    have h1:=window_run_far g n ℓ j hg hn hℓ hj' hf (TopDigit g (by omega))
    exact H.trans ((add_le_add h0 h1).trans_eq (by ring))
  have Hn (j:ℕ) (hj:j∈B):finitePr (F j) ≤ 2/(g:ℚ)^((ℓ+1)/2-1):=by
    have hj':j+ℓ ≤ n:=by have :=Finset.mem_range.mp hj; omega
    have H:=finitePr_or (RunEvent g n (runWindow n ℓ j) (BottomDigit g (by omega)))
      (RunEvent g n (runWindow n ℓ j) (TopDigit g (by omega)))
    rw [finitePr_run,finitePr_run] at H
    change finitePr (F j) ≤ _ at H
    have h0:=window_run_near g n ℓ j hg hn hℓ hj' (BottomDigit g (by omega))
    have h1:=window_run_near g n ℓ j hg hn hℓ hj' (TopDigit g (by omega))
    exact H.trans ((add_le_add h0 h1).trans_eq (by ring))
  let N:=NearStarts n ℓ
  let R:=B.filter (fun j=>¬NearMid n ℓ j)
  have hU:N∪R=B:=by ext j; simp [N,R,NearStarts,B,←and_or_left,Classical.em]
  have hD:Disjoint N R:=by
    apply Finset.disjoint_left.mpr
    intro i hi hj
    exact (Finset.mem_filter.mp hj).2 (Finset.mem_filter.mp hi).2
  rw [←hU,Finset.sum_union hD]
  have hSumN:∑j∈N,finitePr (F j) ≤ (N.card:ℚ)*(2/(g:ℚ)^((ℓ+1)/2-1)):=by
    rw [←nsmul_eq_mul,←Finset.sum_const]
    exact Finset.sum_le_sum (fun j hj=>Hn j (Finset.mem_filter.mp hj).1)
  have hSumR:∑j∈R,finitePr (F j) ≤ (R.card:ℚ)*(2/(g:ℚ)^(ℓ-1)):=by
    rw [←nsmul_eq_mul,←Finset.sum_const]
    exact Finset.sum_le_sum (fun j hj=>Hf j (Finset.mem_filter.mp hj).1 (Finset.mem_filter.mp hj).2)
  have hN:(N.card:ℚ) ≤ ((ℓ+1:ℕ):ℚ):=by exact_mod_cast near_start_count n ℓ
  have hR:(R.card:ℚ) ≤ n:=by
    have H:=Finset.card_le_card (Finset.filter_subset (fun j=>¬NearMid n ℓ j) B)
    change R.card ≤ B.card at H
    have H':B.card=n-ℓ+1:=Finset.card_range _
    rw [H'] at H
    exact_mod_cast (show R.card ≤ n by omega)
  have hNr:=mul_le_mul_of_nonneg_right hN (show 0 ≤ 2/(g:ℚ)^((ℓ+1)/2-1) by positivity)
  have hRr:=mul_le_mul_of_nonneg_right hR (show 0 ≤ 2/(g:ℚ)^(ℓ-1) by positivity)
  exact (add_le_add hSumN hSumR).trans ((add_le_add hNr hRr).trans_eq (by ring))

end
end Palindrome
#print axioms Palindrome.finitePr_union
#print axioms Palindrome.finitePr_or
#print axioms Palindrome.bad_window_bound
