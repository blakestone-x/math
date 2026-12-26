import Mathlib
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
open Finset BigOperators
namespace Prisoner
def up (x : ℕ) : List ℕ := List.range (x+1)
def down (N x : ℕ) : List ℕ := ((List.range (N-x)).map (fun z => x+z)).reverse
def path1 (N x y : ℕ) : List ℕ := if x < y then up x else up y ++ down N x
def path2 (N x y : ℕ) : List ℕ := if x < y then down N y else down N x ++ up y
def placements (N : ℕ) : Finset (ℕ × ℕ) := (range N ×ˢ range N).filter (fun p => p.1 ≠ p.2)
def both (N a : ℕ) : Finset (ℕ × ℕ) := (placements N).filter (fun p => (path1 N p.1 p.2).length  ≤  a ∧ (path2 N p.1 p.2).length  ≤  a)
def initial (N a : ℕ) : Finset (ℕ × ℕ) :=
  (range a ×ˢ Ico (N-a) N).filter (fun p => p.1  <  p.2)
def switched (N a : ℕ) : Finset (ℕ × ℕ) :=
  (range N ×ˢ range N).filter (fun p => p.2  <  p.1 ∧ p.2+1+(N-p.1)  ≤  a)
def tri (n : ℕ) : Finset (ℕ × ℕ) :=
  (range n ×ˢ range n).filter (fun p => p.1  <  p.2)
def weakTri (n : ℕ) : Finset (ℕ × ℕ) :=
  (range n ×ˢ range n).filter (fun p => p.1  ≤  p.2)
def badInitial (N a : ℕ) : Finset (ℕ × ℕ) :=
  (range a ×ˢ Ico (N-a) N).filter (fun p => p.2  ≤  p.1)
lemma length_up (x : ℕ) : (up x).length=x+1 := by simp [up]
lemma length_down (N x : ℕ) : (down N x).length=N-x := by simp [down]
lemma mem_up {x z : ℕ} : z ∈ up x ↔ z ≤ x := by simp [up]
lemma mem_down {N x z : ℕ} (hx : x ≤ N) : z ∈ down N x ↔ x ≤ z ∧ z < N := by
  simp only [down,List.mem_reverse,List.mem_map,List.mem_range]
  constructor
  · rintro ⟨w, hw, rfl⟩; omega
  · rintro ⟨hz,hz'⟩; exact ⟨z-x, by omega, by omega⟩
lemma nodup_up (x : ℕ) : (up x).Nodup := List.nodup_range
lemma nodup_down (N x : ℕ) : (down N x).Nodup := by
  unfold down
  apply List.nodup_reverse.mpr
  exact List.Nodup.map (fun a b h => Nat.add_left_cancel h) List.nodup_range
lemma path1_nodup (N x y : ℕ) (hx : x < N) (hxy : x≠y) : (path1 N x y).Nodup := by
  unfold path1
  split_ifs with h
  · exact nodup_up _
  · rw [List.nodup_append]
    refine ⟨nodup_up _,nodup_down _ _,?_⟩
    intro z hz w hz'
    rw [mem_up] at hz
    rw [mem_down (Nat.le_of_lt hx)] at hz'
    omega
lemma path2_nodup (N x y : ℕ) (hx : x < N) (hxy : x≠y) : (path2 N x y).Nodup := by
  unfold path2
  split_ifs with h
  · exact nodup_down _ _
  · rw [List.nodup_append]
    refine ⟨nodup_down _ _,nodup_up _,?_⟩
    intro z hz w hz'
    rw [mem_down (Nat.le_of_lt hx)] at hz
    rw [mem_up] at hz'
    omega
lemma path1_bounded (N x y : ℕ) (hx : x < N) (hy : y < N) :
    ∀ z ∈ path1 N x y, z < N := by
  intro z hz
  unfold path1 at hz
  split_ifs at hz with h
  · rw [mem_up] at hz; omega
  · rw [List.mem_append, mem_up, mem_down (Nat.le_of_lt hx)] at hz
    omega
lemma path2_bounded (N x y : ℕ) (hx : x < N) (hy : y < N) :
    ∀ z ∈ path2 N x y, z < N := by
  intro z hz
  unfold path2 at hz
  split_ifs at hz with h
  · rw [mem_down (Nat.le_of_lt hy)] at hz; omega
  · rw [List.mem_append, mem_up, mem_down (Nat.le_of_lt hx)] at hz
    omega
lemma path1_length_le (N x y : ℕ) (hx : x < N) (hy : y < N) (hxy : x≠y) :
    (path1 N x y).length ≤ N := by
  unfold path1
  split_ifs with h <;> simp only [length_up,List.length_append,length_down] <;> omega
lemma path2_length_le (N x y : ℕ) (hx : x < N) (hy : y < N) (hxy : x≠y) :
    (path2 N x y).length ≤ N := by
  unfold path2
  split_ifs with h <;> simp only [length_up,List.length_append,length_down] <;> omega
lemma both_partition (N a : ℕ) (ha : a ≤ N) :
    both N a = initial N a ∪ switched N a := by
  ext p
  rcases p with ⟨x,y⟩
  simp only [both,placements,initial,switched,Finset.mem_filter,Finset.mem_product,Finset.mem_range,Finset.mem_Ico,Finset.mem_union,Prod.fst,Prod.snd]
  by_cases h : x < y
  · simp only [path1,path2,if_pos h,length_up,length_down]
    omega
  · simp only [path1,path2,if_neg h,List.length_append,length_up,length_down]
    omega
lemma initial_disjoint_switched (N a : ℕ) : Disjoint (initial N a) (switched N a) := by
  refine Finset.disjoint_left.mpr ?_
  intro p hp hq
  have h := (Finset.mem_filter.mp hp).2
  have h' := (Finset.mem_filter.mp hq).2.1
  omega
lemma card_tri (n : ℕ) : (tri n).card = n.choose 2 := by
  unfold tri
  rw [Finset.card_filter, Finset.sum_product, Finset.sum_comm]
  calc
    _ = ∑ y ∈ range n, y := by
      apply Finset.sum_congr rfl
      intro y hy
      rw [← Finset.card_filter]
      have he : (range n).filter (fun x => x < y)=range y := by
        ext x; simp [Finset.mem_range] at hy ⊢; omega
      rw [he, Finset.card_range]
    _ = _ := by rw [Finset.sum_range_id, Nat.choose_two_right]
lemma card_weakTri (n : ℕ) : (weakTri n).card=(n+1).choose 2 := by
  unfold weakTri
  rw [Finset.card_filter, Finset.sum_product, Finset.sum_comm]
  calc
    _ = ∑ y ∈ range n, (y+1) := by
      apply Finset.sum_congr rfl
      intro y hy
      rw [← Finset.card_filter]
      have he : (range n).filter (fun x => x ≤ y)=range (y+1) := by
        ext x; simp [Finset.mem_range] at hy ⊢; omega
      rw [he, Finset.card_range]
    _ = (∑ y ∈ range n, y) + n := by rw [Finset.sum_add_distrib]; simp
    _ = _ := by rw [Finset.sum_range_id, ← Nat.choose_two_right, Nat.choose_succ_succ']; simp [Nat.add_comm]
lemma card_switched (N a : ℕ) (ha : a ≤ N) : (switched N a).card=a.choose 2 := by
  rw [← card_tri]
  refine Finset.card_bij' (fun p _ => (p.2,p.1-(N-a))) (fun q _ => (N-a+q.2,q.1)) ?_ ?_ ?_ ?_
  · intro p hp
    rcases p with ⟨x,y⟩
    simp only [switched,tri,Finset.mem_filter,Finset.mem_product,Finset.mem_range] at hp ⊢
    omega
  · intro p hp
    rcases p with ⟨x,y⟩
    simp only [switched,tri,Finset.mem_filter,Finset.mem_product,Finset.mem_range] at hp ⊢
    omega
  · intro p hp
    rcases p with ⟨x,y⟩
    simp only [switched,Finset.mem_filter,Finset.mem_product,Finset.mem_range] at hp
    apply Prod.ext <;> simp <;> omega
  · intro p hp
    rcases p with ⟨x,y⟩
    simp only [tri,Finset.mem_filter,Finset.mem_product,Finset.mem_range] at hp
    apply Prod.ext <;> simp <;> omega
lemma card_badInitial (N a : ℕ) (ha : a ≤ N) :
    (badInitial N a).card = (2*a-N+1).choose 2 := by
  rw [← card_weakTri]
  refine Finset.card_bij' (fun p _ => (p.2-(N-a),p.1-(N-a))) (fun q _ => (N-a+q.2,N-a+q.1)) ?_ ?_ ?_ ?_
  · intro p hp
    rcases p with ⟨x,y⟩
    simp only [badInitial,weakTri,Finset.mem_filter,Finset.mem_product,Finset.mem_range,Finset.mem_Ico] at hp ⊢
    omega
  · intro p hp
    rcases p with ⟨x,y⟩
    simp only [badInitial,weakTri,Finset.mem_filter,Finset.mem_product,Finset.mem_range,Finset.mem_Ico] at hp ⊢
    omega
  · intro p hp
    rcases p with ⟨x,y⟩
    simp only [badInitial,Finset.mem_filter,Finset.mem_product,Finset.mem_range,Finset.mem_Ico] at hp
    apply Prod.ext <;> simp <;> omega
  · intro p hp
    rcases p with ⟨x,y⟩
    simp only [weakTri,Finset.mem_filter,Finset.mem_product,Finset.mem_range] at hp
    apply Prod.ext <;> simp <;> omega
lemma initial_bad_partition (N a : ℕ) :
    initial N a ∪ badInitial N a = range a ×ˢ Ico (N-a) N := by
  ext p
  simp only [initial,badInitial,Finset.mem_union,Finset.mem_filter]
  by_cases hh : p.1  <  p.2 <;> simp_all [Nat.le_of_not_gt]
lemma initial_bad_disjoint (N a : ℕ) : Disjoint (initial N a) (badInitial N a) := by
  apply Finset.disjoint_left.mpr
  intro p hp hq
  have h := (Finset.mem_filter.mp hp).2
  have h' := (Finset.mem_filter.mp hq).2
  omega
lemma card_initial_add_bad (N a : ℕ) (ha : a ≤ N) :
    (initial N a).card+(2*a-N+1).choose 2=a*a := by
  rw [← card_badInitial N a ha, ← Finset.card_union_of_disjoint (initial_bad_disjoint N a), initial_bad_partition]
  simp [Finset.card_product, Nat.card_Ico]; omega
theorem exact_count_combined (N a : ℕ) (ha : a ≤ N) :
    (both N a).card = a*a - (2*a-N+1).choose 2 + a.choose 2 := by
  rw [both_partition N a ha, Finset.card_union_of_disjoint (initial_disjoint_switched N a),card_switched N a ha]
  have h := card_initial_add_bad N a ha
  omega
theorem exact_count_small (N a : ℕ) (ha : a ≤ N) (hs : 2*a ≤ N) :
    (both N a).card=a*a+a.choose 2 := by
  rw [exact_count_combined N a ha, show 2*a-N+1=1 by omega]
  simp
lemma last_up (x : ℕ) : (up x).getLast?=some x := by
  simp [up,List.getLast?_range]
lemma last_down (N x : ℕ) (hx : x < N) : (down N x).getLast?=some x := by
  have h : N-x≠0 := by omega
  simp [down,List.getLast?_reverse,List.head?_map,List.head?_range,h]
theorem path1_finds_own (N x y : ℕ) (hx : x < N) : (path1 N x y).getLast?=some x := by
  unfold path1
  split_ifs
  · exact last_up _
  · rw [List.getLast?_append,last_down N x hx]; simp
theorem path2_finds_own (N x y : ℕ) (hy : y < N) : (path2 N x y).getLast?=some y := by
  unfold path2
  split_ifs
  · exact last_down N y hy
  · rw [List.getLast?_append,last_up]; simp
theorem plan_proper (N x y : ℕ) (hx : x < N) (hy : y < N) (hxy : x≠y) :
    (path1 N x y).Nodup ∧ (path2 N x y).Nodup ∧
    (path1 N x y).getLast?=some x ∧ (path2 N x y).getLast?=some y ∧
    (path1 N x y).length ≤ N ∧ (path2 N x y).length ≤ N ∧
    (∀ z ∈ path1 N x y, z < N) ∧ (∀ z ∈ path2 N x y, z < N) :=
  ⟨path1_nodup N x y hx hxy,path2_nodup N x y hx hxy,
    path1_finds_own N x y hx,path2_finds_own N x y hy,
    path1_length_le N x y hx hy hxy,path2_length_le N x y hx hy hxy,
    path1_bounded N x y hx hy,path2_bounded N x y hx hy⟩
lemma choose_identity (N a : ℕ) (hN : 0 < N) (ha : a ≤ N) (hs : N ≤ 2*a) :
    a*a+a.choose 2+(N-a).choose 2 = a*(N-1)+(2*a-N+1).choose 2 := by
  apply (Nat.cast_injective (R:=ℚ))
  push_cast [Nat.cast_choose_two, Nat.cast_sub ha, Nat.cast_sub hs, Nat.cast_sub (Nat.one_le_iff_ne_zero.mpr hN.ne')]
  ring
theorem exact_count_large (N a : ℕ) (hN : 0 < N) (ha : a ≤ N) (hs : N ≤ 2*a) :
    (both N a).card=a*(N-1)-(N-a).choose 2 := by
  have h := choose_identity N a hN ha hs
  have hI := card_initial_add_bad N a ha
  rw [both_partition N a ha, Finset.card_union_of_disjoint (initial_disjoint_switched N a),card_switched N a ha]
  omega
theorem exact_all_budgets (N a : ℕ) (hN : 0 < N) (ha : a ≤ N) :
    (both N a).card =
       if 2*a ≤ N then a*a+a.choose 2 else a*(N-1)-(N-a).choose 2 := by
  split_ifs with h
  · exact exact_count_small N a ha h
  · exact exact_count_large N a hN ha (by omega)
lemma card_placements (N : ℕ) : (placements N).card=N*(N-1) := by
  unfold placements
  rw [Finset.card_filter,Finset.sum_product]
  calc
    _ = ∑ x ∈ range N, (N-1) := by
      apply Finset.sum_congr rfl
      intro x hx
      rw [← Finset.card_filter]
      have h : (range N).filter (fun y => x≠y)=(range N).erase x := by
        ext y; simp [ne_comm,and_comm]
      rw [h,Finset.card_erase_of_mem hx,Finset.card_range]
    _ = _ := by simp
noncomputable def probBoth (N a : ℕ) : ℝ := ((both N a).card:ℝ)/((placements N).card:ℝ)
theorem half_budget_probability (m : ℕ) (hm : 0 < m) :
    probBoth (2*m) m = (3*(m:ℝ)-1)/(4*(2*(m:ℝ)-1)) := by
  unfold probBoth
  rw [exact_count_small (2*m) m (by omega) (by omega),card_placements]
  push_cast [Nat.cast_choose_two, Nat.cast_sub (by omega : 1 ≤ 2*m)]
  have hm' : (0:ℝ) < m := by exact_mod_cast hm
  have hn : (2*(m:ℝ)-1)≠0 := by 
    have : (1:ℝ) ≤ m := by exact_mod_cast hm
    linarith
  field_simp
  <;> ring
theorem half_budget_excess (m : ℕ) (hm : 0 < m) : (3/8:ℝ)  <  probBoth (2*m) m := by
  rw [half_budget_probability m hm]
  apply (lt_div_iff₀ _).mpr
  · ring_nf; linarith
  · have h : (1:ℝ) ≤ m := by exact_mod_cast hm
    linarith
def winCount (N a : ℕ) (p : ℕ × ℕ) : ℕ :=
  (if (path1 N p.1 p.2).length ≤ a then 1 else 0) +
  (if (path2 N p.1 p.2).length ≤ a then 1 else 0)
lemma winCount_two_iff (N a : ℕ) (p : ℕ × ℕ) :
    winCount N a p=2 ↔ (path1 N p.1 p.2).length ≤ a ∧ (path2 N p.1 p.2).length ≤ a := by
  unfold winCount
  split_ifs <;> simp_all
noncomputable def actualMass (N a w : ℕ) : ℝ :=
  (((placements N).filter (fun p => winCount N a p=w)).card:ℝ)/((placements N).card:ℝ)
noncomputable def benchmarkMass (N a w : ℕ) : ℝ :=
  let p := (a:ℝ)/(N:ℝ)
  if w=0 then (1-p)^2 else if w=1 then 2*p*(1-p) else if w=2 then p^2 else 0
lemma actualMass_two (N a : ℕ) : actualMass N a 2 = probBoth N a := by
  unfold actualMass probBoth
  have he : (placements N).filter (fun p => winCount N a p=2)=both N a := by
    ext p; simp [both,winCount_two_iff]
  rw [he]
lemma benchmarkMass_two (N a : ℕ) : benchmarkMass N a 2=((a:ℝ)/(N:ℝ))^2 := by simp [benchmarkMass]
noncomputable def distanceAt (N a : ℕ) : ℝ :=
  ∑ w ∈ range 3, |actualMass N a w-benchmarkMass N a w|
noncomputable def sourceEpsilon (N : ℕ) : ℝ :=
  (∑ a ∈ Icc 1 N, distanceAt N a)/(3*(N:ℝ))
lemma distanceAt_nonneg (N a : ℕ) : 0 ≤ distanceAt N a := by
  unfold distanceAt
  exact Finset.sum_nonneg (fun w hw => abs_nonneg _)
lemma distanceAt_both (N a : ℕ) : |probBoth N a-((a:ℝ)/(N:ℝ))^2|  ≤  distanceAt N a := by
  rw [← actualMass_two, ← benchmarkMass_two]
  unfold distanceAt
  exact Finset.single_le_sum (f:=fun w : ℕ => |actualMass N a w-benchmarkMass N a w|) (s:=range 3) (fun w hw => abs_nonneg _) (show 2∈range 3 from by decide)
lemma sparse_excess (m a : ℕ) (hm : 2 ≤ m) (ha1 : m ≤ a) (ha2 : a ≤ 2*m) :
    (1/64:ℝ)  ≤  probBoth (4*m) a - ((a:ℝ)/(4*m:ℕ))^2 := by
  have hm' : (2:ℝ) ≤ m := by exact_mod_cast hm
  have ha' : (m:ℝ) ≤ a := by exact_mod_cast ha1
  have hN : 0 < (4*(m:ℝ)) := by positivity
  have hN' : 0 < 4*(m:ℝ)-1 := by linarith
  have hA : (2:ℝ) ≤ a := le_trans hm' ha'
  have hp : (1/4:ℝ) ≤ (a:ℝ)/(4*(m:ℝ)) := by
    apply (le_div_iff₀ hN).mpr
    linarith
  have hpSq : (1/16:ℝ) ≤ ((a:ℝ)/(4*(m:ℝ)))^2 := by
    nlinarith [sq_nonneg ((a:ℝ)/(4*(m:ℝ))-1/4)]
  unfold probBoth
  rw [exact_count_small (4*m) a (by omega) (by omega),card_placements]
  push_cast [Nat.cast_choose_two, Nat.cast_sub (by omega : 1 ≤ 4*m)]
  have hnum : (a:ℝ)^2+(a:ℝ)^2/4 ≤ (a:ℝ)*(a:ℝ)+(a:ℝ)*((a:ℝ)-1)/2 := by
    nlinarith [mul_nonneg (show 0 ≤ (a:ℝ) by linarith) (show 0 ≤ (a:ℝ)-2 by linarith)]
  have hden : (4*(m:ℝ))*(4*(m:ℝ)-1)  ≤  (4*(m:ℝ))^2 := by nlinarith
  have hpden : 0 < (4*(m:ℝ))*(4*(m:ℝ)-1) := mul_pos hN hN'
  have hnum0 : 0 ≤ (a:ℝ)^2+(a:ℝ)^2/4 := by positivity
  have hJ : ((a:ℝ)^2+(a:ℝ)^2/4)/(4*(m:ℝ))^2  ≤ 
      ((a:ℝ)*(a:ℝ)+(a:ℝ)*((a:ℝ)-1)/2)/((4*(m:ℝ))*(4*(m:ℝ)-1)) := by
    calc
      _  ≤  ((a:ℝ)^2+(a:ℝ)^2/4)/((4*(m:ℝ))*(4*(m:ℝ)-1)) :=
        div_le_div_of_nonneg_left hnum0 hpden hden
      _  ≤  _ := div_le_div_of_nonneg_right hnum hpden.le
  have heq : ((a:ℝ)^2+(a:ℝ)^2/4)/(4*(m:ℝ))^2 =
      ((a:ℝ)/(4*(m:ℝ)))^2+((a:ℝ)/(4*(m:ℝ)))^2/4 := by ring
  rw [heq] at hJ
  linarith
theorem sparse_source_distance_lower (m : ℕ) (hm : 2 ≤ m) :
    (1/768:ℝ)  ≤  sourceEpsilon (4*m) := by
  have hsum : (∑ a ∈ Icc m (2*m), (1/64:ℝ))  ≤  ∑ a ∈ Icc 1 (4*m), distanceAt (4*m) a := by
    calc
      _  ≤  ∑ a ∈ Icc m (2*m), distanceAt (4*m) a := by
        apply Finset.sum_le_sum
        intro a ha
        have ha' := Finset.mem_Icc.mp ha
        have h := sparse_excess m a hm ha'.1 ha'.2
        exact h.trans (le_abs_self _ |>.trans (distanceAt_both (4*m) a))
      _  ≤  _ := by
        apply Finset.sum_le_sum_of_subset_of_nonneg
        · intro a ha
          have h := Finset.mem_Icc.mp ha
          exact Finset.mem_Icc.mpr (by omega)
        · intro a ha _
          exact distanceAt_nonneg _ _
  have hcard : (Icc m (2*m)).card=m+1 := by rw [Nat.card_Icc]; omega
  rw [Finset.sum_const,hcard,nsmul_eq_mul] at hsum
  unfold sourceEpsilon
  apply (le_div_iff₀ (by positivity : (0:ℝ) < 3*(4*m:ℕ))).mpr
  push_cast
  push_cast at hsum
  linarith
open Filter Topology in
theorem source_sparse_nonconvergence :
    ¬ Tendsto (fun m : ℕ => sourceEpsilon (4*m)) atTop (𝓝 0) := by
  intro h
  have hev := (tendsto_order.1 h).2 (1/768:ℝ) (by norm_num)
  have hcontra : ∀ᶠ m : ℕ in atTop, False := by
    filter_upwards [hev, eventually_ge_atTop (2:ℕ)] with m hm hm'
    exact (not_lt_of_ge (sparse_source_distance_lower m hm')) hm
  obtain ⟨m,hm⟩ := hcontra.exists
  exact hm
#print axioms plan_proper
#print axioms both_partition
#print axioms exact_count_combined
#print axioms exact_count_small
#print axioms exact_count_large
#print axioms exact_all_budgets
#print axioms card_placements
#print axioms half_budget_probability
#print axioms half_budget_excess
#print axioms sparse_excess
#print axioms sparse_source_distance_lower
#print axioms source_sparse_nonconvergence
end Prisoner
