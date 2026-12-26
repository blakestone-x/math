import PrisonerMarginals
open Finset BigOperators Filter Topology
namespace Prisoner
lemma choose2_le_product (b a N : ℕ) (hb : b ≤ a) (hbN : b ≤ N) :
   b.choose 2 ≤ a*(N-1) := by
  rw [Nat.choose_two_right]
  exact (Nat.div_le_self _ _).trans (Nat.mul_le_mul hb (by omega))
lemma both_probability_excess (N a : ℕ) (hN : 2 ≤ N) (ha : a ≤ N) :
    ((a:ℝ)/(N:ℝ))^2 ≤ probBoth N a := by
  have hn : (2:ℝ) ≤ N := by exact_mod_cast hN
  have hNpos : 0 < (N:ℝ) := by linarith
  have hd : 0 < (N:ℝ)*((N:ℝ)-1) := mul_pos hNpos (by linarith)
  unfold probBoth
  rw [exact_all_budgets N a (by omega) ha,card_placements]
  split_ifs with h
  · push_cast [Nat.cast_choose_two,Nat.cast_sub (by omega : 1 ≤ N)]
    have ha0 : 0 ≤ (a:ℝ) := by positivity
    have hc : 0 ≤ (a:ℝ)*((a:ℝ)-1)/2 := by
      by_cases h0 : a=0
      · simp [h0]
      · have : (1:ℝ) ≤ a := by exact_mod_cast (by omega : 1 ≤ a)
        exact div_nonneg (mul_nonneg ha0 (by linarith)) (by norm_num)
    calc
      _ = (a:ℝ)^2/(N:ℝ)^2 := by ring
      _ ≤ (a:ℝ)^2/((N:ℝ)*((N:ℝ)-1)) :=
        div_le_div_of_nonneg_left (sq_nonneg _) hd (by nlinarith)
      _ ≤ _ := div_le_div_of_nonneg_right (by nlinarith) hd.le
  · have hb : N-a ≤ a := by omega
    have hB : (N-a).choose 2 ≤ a*(N-1) := choose2_le_product _ _ _ hb (by omega)
    push_cast [Nat.cast_sub hB,Nat.cast_sub ha,Nat.cast_sub (by omega : 1 ≤ N),Nat.cast_choose_two]
    have hba : (N:ℝ)-(a:ℝ) ≤ (a:ℝ) := by exact_mod_cast hb
    have hbn : (a:ℝ) ≤ N := by exact_mod_cast ha
    apply (le_div_iff₀ hd).mpr
    field_simp [hNpos.ne']
    have hTerm : 0 ≤ 2*(a:ℝ)*((N:ℝ)-1)-(N:ℝ)*((N:ℝ)-(a:ℝ)-1) := by
      have hA : 0 ≤ (a:ℝ) := by positivity
      nlinarith [mul_nonneg hA (show 0 ≤ (N:ℝ)-2 by linarith),
        mul_nonneg hNpos.le (show 0 ≤ (a:ℝ)-((N:ℝ)-(a:ℝ)) by linarith)]
    have hprod := mul_nonneg (show 0 ≤ (N:ℝ)-(a:ℝ) by linarith) hTerm
    nlinarith [mul_nonneg hprod hNpos.le]
theorem distanceAt_exact (N a : ℕ) (hN : 2 ≤ N) (ha : a ≤ N) :
  distanceAt N a = 4*(probBoth N a-((a:ℝ)/(N:ℝ))^2) := by
  have h := both_probability_excess N a hN ha
  unfold distanceAt
  norm_num [Finset.sum_range_succ,benchmarkMass,actualMass_zero N a hN ha,actualMass_one N a hN ha,actualMass_two]
  rw [show 1-2*(a:ℝ)/(N:ℝ)+probBoth N a-(1-(a:ℝ)/(N:ℝ))^2
       =probBoth N a-((a:ℝ)/(N:ℝ))^2 by ring,
      show 2*(a:ℝ)/(N:ℝ)-2*probBoth N a-2*((a:ℝ)/(N:ℝ))*(1-(a:ℝ)/(N:ℝ))
       = -2*(probBoth N a-((a:ℝ)/(N:ℝ))^2) by ring]
  rw [abs_of_nonneg (sub_nonneg.mpr h),abs_of_nonpos (by linarith : -2*(probBoth N a-((a:ℝ)/(N:ℝ))^2) ≤ 0)]
  ring
end Prisoner

namespace Prisoner
lemma sum_small_counts (m : ℕ) :
    (∑ a ∈ Icc 1 m, ((3*(a:ℝ)^2-(a:ℝ))/2)) = (m:ℝ)^2*((m:ℝ)+1)/2 := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hs : Icc 1 (m+1) = insert (m+1) (Icc 1 m) := by
      ext a; simp [Finset.mem_Icc]; omega
    rw [hs,Finset.sum_insert (by simp [Finset.mem_Icc]), ih]
    push_cast
    ring
lemma sum_large_counts (N k : ℕ) (hk : k ≤ N) :
    (∑ a ∈ Icc (N-k+1) N, ((a:ℝ)*((N:ℝ)-1)-((N:ℝ)-(a:ℝ))*((N:ℝ)-(a:ℝ)-1)/2)) =
    ((N:ℝ)-1)*((k:ℝ)*(N:ℝ)-(k:ℝ)*((k:ℝ)-1)/2)-
      (k:ℝ)*((k:ℝ)-1)*((k:ℝ)-2)/6 := by
  induction k with
  | zero =>
    have hs : Icc (N-0+1) N = ∅ := by ext a; simp [Finset.mem_Icc]
    rw [hs]
    simp
  | succ k ih =>
    have hs : Icc (N-(k+1)+1) N = insert (N-k) (Icc (N-k+1) N) := by
      ext a; simp [Finset.mem_Icc]; omega
    have hn : N-k ∉ Icc (N-k+1) N := by simp [Finset.mem_Icc]
    rw [hs,Finset.sum_insert hn,ih (by omega)]
    push_cast [Nat.cast_sub (by omega : k ≤ N)]
    ring
lemma sum_squares (N:ℕ) :
   (∑ a ∈ Icc 1 N, (a:ℝ)^2) = (N:ℝ)*((N:ℝ)+1)*(2*(N:ℝ)+1)/6 := by
  induction N with
  | zero => simp
  | succ n ih =>
    have hs : Icc 1 (n+1) = insert (n+1) (Icc 1 n) := by
      ext a; simp [Finset.mem_Icc]; omega
    rw [hs,Finset.sum_insert (by simp [Finset.mem_Icc]),ih]
    push_cast
    ring
lemma sum_both_counts (N : ℕ) (hN : 2 ≤ N) :
    let m := N/2
    let k := N-m
    (∑ a ∈ Icc 1 N, ((both N a).card:ℝ)) =
      (m:ℝ)^2*((m:ℝ)+1)/2 +
      ((N:ℝ)-1)*((k:ℝ)*(N:ℝ)-(k:ℝ)*((k:ℝ)-1)/2)-
        (k:ℝ)*((k:ℝ)-1)*((k:ℝ)-2)/6 := by
  dsimp
  let m := N/2
  let k := N-m
  have hm : m ≤ N := by dsimp [m]; omega
  have hk : k ≤ N := by dsimp [k]; omega
  have hs : Icc 1 N = Icc 1 m ∪ Icc (m+1) N := by
    ext a; simp [Finset.mem_Icc]; omega
  have hd : Disjoint (Icc 1 m) (Icc (m+1) N) := by
    apply Finset.disjoint_left.mpr; intro a h1 h2
    have h := Finset.mem_Icc.mp h1
    have h' := Finset.mem_Icc.mp h2
    omega
  have hsmall : (∑ a ∈ Icc 1 m, ((both N a).card:ℝ)) =
      (m:ℝ)^2*((m:ℝ)+1)/2 := by
    rw [← sum_small_counts m]
    apply Finset.sum_congr rfl
    intro a ha
    obtain ⟨ha1,ha2⟩ := Finset.mem_Icc.mp ha
    have hma : 2*a ≤ N := by dsimp [m] at ha2; omega
    rw [exact_count_small N a (by omega) hma]
    push_cast [Nat.cast_choose_two]
    ring
  have hlarge : (∑ a ∈ Icc (m+1) N, ((both N a).card:ℝ)) =
    ((N:ℝ)-1)*((k:ℝ)*(N:ℝ)-(k:ℝ)*((k:ℝ)-1)/2)-
      (k:ℝ)*((k:ℝ)-1)*((k:ℝ)-2)/6 := by
    rw [← sum_large_counts N k hk,show N-k=m by dsimp [k]; omega]
    apply Finset.sum_congr rfl
    intro a ha
    obtain ⟨ha1,ha2⟩ := Finset.mem_Icc.mp ha
    have hma : N < 2*a := by dsimp [m] at ha1; omega
    rw [exact_count_large N a (by omega) ha2 hma.le]
    have hB : (N-a).choose 2 ≤ a*(N-1) := choose2_le_product _ _ _ (by omega) (by omega)
    push_cast [Nat.cast_sub hB,Nat.cast_sub ha2,Nat.cast_sub (by omega : 1≤N),Nat.cast_choose_two]
    <;> ring
  change (∑ a ∈ Icc 1 N, ((both N a).card:ℝ)) = _
  rw [hs,Finset.sum_union hd,hsmall,hlarge]
  ring
end Prisoner

namespace Prisoner
noncomputable def limitFormula (x y h : ℝ) : ℝ :=
  (4/3)*((x^2*(x+h)/2+(1-h)*(y-y*(y-h)/2)-y*(y-h)*(y-2*h)/6)/(1-h)-
    (1+h)*(2+h)/6)
theorem sourceEpsilon_exact (N : ℕ) (hN : 2 ≤ N) :
    sourceEpsilon N = limitFormula ((N/2:ℕ)/(N:ℝ)) ((N-N/2:ℕ)/(N:ℝ)) (1/(N:ℝ)) := by
  have hn : (2:ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (N:ℝ) ≠ 0 := by linarith
  have hN1 : (N:ℝ)-1 ≠ 0 := by linarith
  have hsum : (∑ a ∈ Icc 1 N, distanceAt N a) =
      4*((∑ a ∈ Icc 1 N, ((both N a).card:ℝ))/((N:ℝ)*((N:ℝ)-1))-
          (∑ a ∈ Icc 1 N, (a:ℝ)^2)/(N:ℝ)^2) := by
    calc
      _ = ∑ a ∈ Icc 1 N, 4*(((both N a).card:ℝ)/((N:ℝ)*((N:ℝ)-1))-
            (a:ℝ)^2/(N:ℝ)^2) := by
        apply Finset.sum_congr rfl
        intro a ha
        rw [distanceAt_exact N a hN (Finset.mem_Icc.mp ha).2]
        unfold probBoth
        rw [card_placements]
        push_cast [Nat.cast_sub (by omega : 1 ≤ N)]
        ring
      _ = _ := by rw [← Finset.mul_sum,Finset.sum_sub_distrib,Finset.sum_div,Finset.sum_div]
  unfold sourceEpsilon
  rw [hsum,sum_both_counts N hN,sum_squares]
  unfold limitFormula
  have ht : 1-1/(N:ℝ) ≠ 0 := by
    intro h
    have h' : 1/(N:ℝ)=1 := by linarith
    have : (1:ℝ)=N := (div_eq_iff hN0).mp h' |>.trans (one_mul _)
    linarith
  field_simp
  <;> ring
theorem sourceEpsilon_tendsto : Tendsto sourceEpsilon atTop (𝓝 (1/9:ℝ)) := by
  have hH : Tendsto (fun n : ℕ => 1/(n:ℝ)) atTop (𝓝 0) := by
    simpa [one_div] using tendsto_inv_atTop_zero.comp tendsto_natCast_atTop_atTop
  have hX : Tendsto (fun n : ℕ => ((n/2:ℕ):ℝ)/(n:ℝ)) atTop (𝓝 (1/2:ℝ)) := by
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' (g := fun n : ℕ => (1/2:ℝ)-1/(n:ℝ)) (h := fun _ : ℕ => (1/2:ℝ))
    · simpa using tendsto_const_nhds.sub hH
    · exact tendsto_const_nhds
    · filter_upwards [eventually_ge_atTop (2:ℕ)] with n hn
      have hnR : (2:ℝ) ≤ n := by exact_mod_cast hn
      have hNpos : 0 < (n:ℝ) := by linarith
      have hlow : n ≤ 2*(n/2)+1 := by omega
      have hh : (n:ℝ) ≤ 2*((n/2:ℕ):ℝ)+1 := by exact_mod_cast hlow
      apply (le_div_iff₀ hNpos).mpr
      field_simp [hNpos.ne']
      nlinarith [mul_nonneg hNpos.le (show 0 ≤ 2*((n/2:ℕ):ℝ)+1-(n:ℝ) by linarith)]
    · filter_upwards [eventually_ge_atTop (2:ℕ)] with n hn
      have hnR : (2:ℝ) ≤ n := by exact_mod_cast hn
      have hh : 2*((n/2:ℕ):ℝ) ≤ n := by exact_mod_cast (by omega : 2*(n/2)≤n)
      apply (div_le_iff₀ (by linarith : (0:ℝ)<n)).mpr
      linarith
  have hY : Tendsto (fun n : ℕ => ((n-n/2:ℕ):ℝ)/(n:ℝ)) atTop (𝓝 (1/2:ℝ)) := by
    have hh := (tendsto_const_nhds (x:=(1:ℝ))).sub hX
    have he : (fun n : ℕ => (1:ℝ)-((n/2:ℕ):ℝ)/(n:ℝ)) =ᶠ[atTop]
        (fun n : ℕ => ((n-n/2:ℕ):ℝ)/(n:ℝ)) := by
      filter_upwards [eventually_ge_atTop (2:ℕ)] with n hn
      have hnR : (2:ℝ) ≤ n := by exact_mod_cast hn
      push_cast [Nat.cast_sub (by omega : n/2 ≤ n)]
      field_simp [show (n:ℝ)≠0 by linarith]
    norm_num at hh
    exact hh.congr' he
  let φ : (ℝ×ℝ)×ℝ → ℝ := fun v => limitFormula v.1.1 v.1.2 v.2
  have hc : ContinuousAt φ (((1/2:ℝ),(1/2:ℝ)),(0:ℝ)) := by
    unfold φ limitFormula
    fun_prop (disch := norm_num)
  have hT := hc.tendsto.comp ((hX.prodMk_nhds hY).prodMk_nhds hH)
  have he : (fun n : ℕ => φ ((((n/2:ℕ):ℝ)/(n:ℝ),((n-n/2:ℕ):ℝ)/(n:ℝ)),1/(n:ℝ))) =ᶠ[atTop] sourceEpsilon := by
    filter_upwards [eventually_ge_atTop (2:ℕ)] with n hn
    exact (sourceEpsilon_exact n hn).symm
  have hfinal := hT.congr' he
  norm_num [φ,limitFormula] at hfinal
  exact hfinal
#print axioms both_probability_excess
#print axioms distanceAt_exact
#print axioms sum_both_counts
#print axioms sourceEpsilon_exact
#print axioms sourceEpsilon_tendsto
end Prisoner
