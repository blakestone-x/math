import Mathlib.Tactic
open Finset BigOperators
namespace NeriQuantile
theorem small_increment (q a b : ℝ) (hq : 1 ≤ q) (hq2 : q ≤ 2)
    (ha : 0 < a) (hb : 0 ≤ b) (hle : b ≤ a) :
    (a+b)^q ≤ a^q + 3*a^(q-1)*b := by
  let t := b/a
  have ht : 0 ≤ t := div_nonneg hb ha.le
  have ht1 : t ≤ 1 := (div_le_one ha).mpr hle
  have hc := (convexOn_rpow hq).2
    (show a ∈ Set.Ici (0:ℝ) from ha.le)
    (show 2*a ∈ Set.Ici (0:ℝ) from by change 0 ≤ 2*a; positivity)
    (show 0 ≤ 1-t from by linarith) ht (show (1-t)+t=1 by ring)
  simp only [smul_eq_mul] at hc
  have he : (1-t)*a+t*(2*a)=a+b := by
    dsimp [t]; field_simp; ring
  rw [he,Real.mul_rpow (by norm_num : 0 ≤ (2:ℝ)) ha.le] at hc
  have h2 := Real.rpow_le_rpow_of_exponent_le (by norm_num : 1 ≤ (2:ℝ)) hq2
  rw [Real.rpow_two] at h2
  have hp := mul_le_mul_of_nonneg_right h2 (Real.rpow_nonneg ha.le q)
  have htP := mul_le_mul_of_nonneg_left hp ht
  have hterm : t*a^q = a^(q-1)*b := by
    rw [Real.rpow_sub_one ha.ne']
    dsimp [t]; ring
  nlinarith

theorem cross_power (q a b : ℝ) (hq : 1 < q) (hq2 : q < 2)
    (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (a+b)^q ≤ a^q+b^q+3*a^(q-1)*b := by
  by_cases ha0 : a=0
  · subst a
    rw [zero_add,Real.zero_rpow (by linarith : q ≠ 0),Real.zero_rpow (by linarith : q-1 ≠ 0)]
    ring_nf
    rfl
  by_cases hb0 : b=0
  · subst b; rw [add_zero,Real.zero_rpow (by linarith : q ≠ 0)]; ring_nf; rfl
  have hp : 0 < a := lt_of_le_of_ne ha (Ne.symm ha0)
  have hp' : 0 < b := lt_of_le_of_ne hb (Ne.symm hb0)
  by_cases h : b ≤ a
  · have hh := small_increment q a b hq.le hq2.le hp hb h
    have hbp := Real.rpow_nonneg hb q
    linarith
  · have hh := small_increment q b a hq.le hq2.le hp' ha (by linarith)
    rw [add_comm b a] at hh
    have hc : b^(q-1)*a ≤ a^(q-1)*b := by
      have hratio : a/b ≤ 1 := (div_le_one hp').mpr (by linarith)
      have hratio0 : 0 < a/b := div_pos hp hp'
      have hpow := Real.rpow_le_rpow_of_exponent_ge hratio0 hratio (show q-1 ≤ 1 by linarith)
      rw [Real.rpow_one,Real.div_rpow ha hb] at hpow
      have hbpow : 0 < b^(q-1) := Real.rpow_pos_of_pos hp' _
      have h1 := (div_le_div_iff₀ hp' hbpow).mp hpow
      nlinarith
    have hap := Real.rpow_nonneg ha q
    linarith

theorem sum_subadd (q : ℝ) (hq : 0 < q) (hq1 : q ≤ 1) (b : ℕ → ℝ)
    (hb : ∀ i, 0 ≤ b i) (n : ℕ) :
    (∑ i ∈ range n, b i)^q ≤ ∑ i ∈ range n, (b i)^q := by
  induction n with
  | zero => simp [Real.zero_rpow hq.ne']
  | succ n ih =>
      rw [sum_range_succ,sum_range_succ]
      exact (Real.rpow_add_le_add_rpow (sum_nonneg fun i _ => hb i) (hb n) hq.le hq1).trans
        (add_le_add_left ih _)

theorem sparse_pair_bound (q : ℝ) (hq : 1 < q) (hq2 : q < 2)
    (b : ℕ → ℝ) (hb : ∀ i, 0 ≤ b i) (n : ℕ) :
    (∑ i ∈ range n, b i)^q ≤ (∑ i ∈ range n, (b i)^q) +
      3*(∑ l ∈ range n, ∑ i ∈ range l, (b i)^(q-1)*b l) := by
  induction n with
  | zero => simp [Real.zero_rpow (by linarith : q ≠ 0)]
  | succ n ih =>
      rw [sum_range_succ,sum_range_succ,sum_range_succ]
      have h := cross_power q (∑ i ∈ range n, b i) (b n) hq hq2
        (sum_nonneg fun i _ => hb i) (hb n)
      have hs := sum_subadd (q-1) (by linarith) (by linarith) b hb n
      have hs' := mul_le_mul_of_nonneg_right hs (hb n)
      rw [sum_mul] at hs'
      linarith

theorem weighted_power {I : Type} (s : Finset I) (h a : I → ℝ)
    (hh : ∀ i ∈ s, 0 ≤ h i) (ha : ∀ i ∈ s, 0 ≤ a i) (q : ℝ) (hq : 1 < q) :
    (∑ i ∈ s, h i*a i)^q ≤ (∑ i ∈ s, h i)^(q-1) * ∑ i ∈ s, h i*(a i)^q := by
  let H := ∑ i ∈ s, h i
  have hH : 0 ≤ H := sum_nonneg hh
  by_cases hzero : H=0
  · have hz : ∀ i ∈ s, h i=0 := by
      intro i hi
      have hi' := single_le_sum hh hi
      change h i ≤ H at hi'
      rw [hzero] at hi'
      exact le_antisymm hi' (hh i hi)
    have he : ∑ i ∈ s, h i*a i = 0 := by
      apply sum_eq_zero; intro i hi; simp [hz i hi]
    have he' : ∑ i ∈ s, h i*(a i)^q = 0 := by
      apply sum_eq_zero; intro i hi; simp [hz i hi]
    rw [he,he',mul_zero,Real.zero_rpow (by linarith : q ≠ 0)]
  have hp : 0 < H := lt_of_le_of_ne hH (Ne.symm hzero)
  have hw : ∑ i ∈ s, h i / H = 1 := by
    rw [← sum_div]
    change H/H=1
    exact div_self hzero
  have hJ := Real.rpow_arith_mean_le_arith_mean_rpow s
    (fun i => h i/H) (fun i => H*a i)
    (fun i hi => div_nonneg (hh i hi) hH) hw
    (fun i hi => mul_nonneg hH (ha i hi)) hq.le
  have he : (∑ i ∈ s, h i/H*(H*a i)) = ∑ i ∈ s, h i*a i := by
    apply sum_congr rfl; intro i _; field_simp
  rw [he] at hJ
  have he' : (∑ i ∈ s, h i/H*(H*a i)^q) = H^(q-1)*∑ i ∈ s, h i*(a i)^q := by
    rw [mul_sum]
    apply sum_congr rfl
    intro i hi
    rw [Real.mul_rpow hH (ha i hi),Real.rpow_sub_one hzero]
    ring
  rw [he'] at hJ
  exact hJ

theorem shifted_sum_bound (N L : ℕ) (f : ℕ → ℝ) (hf : ∀ i, 0 ≤ f i) :
    ∑ n ∈ range N, f (n+L) ≤ ∑ n ∈ range (N+L), f n := by
  have h : (range N).image (fun n => n+L) ⊆ range (N+L) := by
    intro x hx
    obtain ⟨n,hn,rfl⟩ := mem_image.mp hx
    exact mem_range.mpr (by have := mem_range.mp hn; omega)
  have he : ∑ n ∈ (range N).image (fun n => n+L), f n = ∑ n ∈ range N, f (n+L) := by
    apply sum_image
    intro x _ y _ h; change x+L=y+L at h; omega
  rw [← he]
  exact sum_le_sum_of_subset_of_nonneg h (fun i _ _ => hf i)

theorem forward_dense_bound (q : ℝ) (hq : 1 < q)
    (a h : ℕ → ℝ) (ha : ∀ i, 0 ≤ a i) (hh : ∀ i, 0 ≤ h i) (N L : ℕ) :
    (∑ n ∈ range N, (∑ l ∈ range L, h l*a (n+l))^q) ≤
      (∑ l ∈ range L, h l)^q * ∑ m ∈ range (N+L), (a m)^q := by
  let H := ∑ l ∈ range L, h l
  have hH : 0 ≤ H := sum_nonneg fun l _ => hh l
  have hstep : ∀ n ∈ range N, (∑ l ∈ range L, h l*a (n+l))^q ≤
      H^(q-1) * ∑ l ∈ range L, h l*(a (n+l))^q :=
    fun n _ => weighted_power _ h (fun l => a (n+l)) (fun i _ => hh i) (fun i _ => ha _) q hq
  have hs := sum_le_sum hstep
  simp only [← mul_sum] at hs
  have ht : (∑ n ∈ range N, ∑ l ∈ range L, h l*(a (n+l))^q) ≤
      H*∑ m ∈ range (N+L), (a m)^q := by
    rw [sum_comm]
    change (∑ l ∈ range L, ∑ n ∈ range N, h l*(a (n+l))^q) ≤
      (∑ l ∈ range L, h l) * ∑ m ∈ range (N+L), (a m)^q
    rw [sum_mul]
    apply sum_le_sum
    intro l hl
    rw [← mul_sum]
    have hl' := mem_range.mp hl
    have hb := shifted_sum_bound N l (fun i => (a i)^q) (fun i => Real.rpow_nonneg (ha i) _)
    have hb' : (∑ m ∈ range (N+l), (a m)^q) ≤ ∑ m ∈ range (N+L), (a m)^q :=
      sum_le_sum_of_subset_of_nonneg (range_mono (by omega)) (fun i _ _ => Real.rpow_nonneg (ha i) _)
    exact mul_le_mul_of_nonneg_left (hb.trans hb') (hh l)
  have hfin := hs.trans (mul_le_mul_of_nonneg_left ht (Real.rpow_nonneg hH _))
  have hp : H^(q-1)*H=H^q := by
    calc
      _ = H^(q-1)*H^(1:ℝ) := by rw [Real.rpow_one]
      _ = H^(q-1+1) := (Real.rpow_add_of_nonneg hH (by linarith) (by norm_num)).symm
      _ = _ := by ring_nf
  rw [← mul_assoc,hp] at hfin
  exact hfin

theorem backward_sum_bound (N L : ℕ) (f : ℕ → ℝ) (hf : ∀ i, 0 ≤ f i) :
    ∑ n ∈ range N, (if L ≤ n then f (n-L) else 0) ≤ ∑ n ∈ range N, f n := by
  rw [← sum_filter]
  let s := (range N).filter fun n => L ≤ n
  have hsub : s.image (fun n => n-L) ⊆ range N := by
    intro x hx
    obtain ⟨n,hn,rfl⟩ := mem_image.mp hx
    have h := mem_range.mp (mem_filter.mp hn).1
    exact mem_range.mpr (by omega)
  have he : ∑ n ∈ s.image (fun n => n-L), f n = ∑ n ∈ s, f (n-L) := by
    apply sum_image
    intro x hx y hy h
    have hx' := (mem_filter.mp hx).2
    have hy' := (mem_filter.mp hy).2
    change x-L=y-L at h
    omega
  change ∑ n ∈ s, f (n-L) ≤ _
  rw [← he]
  exact sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => hf i)

theorem backward_dense_bound (q : ℝ) (hq : 1 < q)
    (a h : ℕ → ℝ) (ha : ∀ i, 0 ≤ a i) (hh : ∀ i, 0 ≤ h i) (N L : ℕ) :
    (∑ n ∈ range N, (∑ l ∈ range L, h l*(if l≤n then a (n-l) else 0))^q) ≤
      (∑ l ∈ range L, h l)^q * ∑ m ∈ range N, (a m)^q := by
  let H := ∑ l ∈ range L, h l
  have hH : 0 ≤ H := sum_nonneg fun l _ => hh l
  have hstep : ∀ n ∈ range N, (∑ l ∈ range L, h l*(if l≤n then a (n-l) else 0))^q ≤
      H^(q-1) * ∑ l ∈ range L, h l*((if l≤n then a (n-l) else 0):ℝ)^q := by
    intro n _
    apply weighted_power _ h _ (fun i _ => hh i) _ q hq
    intro i _; split_ifs
    · exact ha _
    · exact le_refl _
  have hs := sum_le_sum hstep
  simp only [← mul_sum] at hs
  have ht : (∑ n ∈ range N, ∑ l ∈ range L, h l*((if l≤n then a (n-l) else 0):ℝ)^q) ≤
      H*∑ m ∈ range N, (a m)^q := by
    rw [sum_comm]
    change (∑ l ∈ range L, ∑ n ∈ range N, h l*((if l≤n then a (n-l) else 0):ℝ)^q) ≤
      (∑ l ∈ range L, h l) * ∑ m ∈ range N, (a m)^q
    rw [sum_mul]
    apply sum_le_sum
    intro l _
    rw [← mul_sum]
    have he : ∀ n : ℕ, ((if l≤n then a (n-l) else 0):ℝ)^q =
      if l≤n then (a (n-l))^q else 0 := by
      intro n; split_ifs <;> simp [Real.zero_rpow (by linarith : q ≠ 0)]
    simp only [he]
    exact mul_le_mul_of_nonneg_left (backward_sum_bound N l _ (fun i => Real.rpow_nonneg (ha i) _)) (hh l)
  have hfin := hs.trans (mul_le_mul_of_nonneg_left ht (Real.rpow_nonneg hH _))
  have hp : H^(q-1)*H=H^q := by
    calc
      _ = H^(q-1)*H^(1:ℝ) := by rw [Real.rpow_one]
      _ = H^(q-1+1) := (Real.rpow_add_of_nonneg hH (by linarith) (by norm_num)).symm
      _ = _ := by ring_nf
  rw [← mul_assoc,hp] at hfin
  exact hfin

theorem conjugate_young (q a b : ℝ) (hq : 1 < q) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    a^(q-1)*b ≤ ((q-1)/q)*a^q+(1/q)*b^q := by
  have hq0 : 0 < q := by linarith
  have h := Real.geom_mean_le_arith_mean2_weighted
    (div_nonneg (by linarith) hq0.le : 0 ≤ (q-1)/q)
    (div_nonneg (by norm_num) hq0.le : 0 ≤ 1/q)
    (Real.rpow_nonneg ha q) (Real.rpow_nonneg hb q)
    (by field_simp; ring)
  rw [← Real.rpow_mul ha,← Real.rpow_mul hb] at h
  have he : q*((q-1)/q)=q-1 := by field_simp
  have he' : q*(1/q)=1 := by field_simp
  rw [he,he',Real.rpow_one] at h
  exact h

theorem sparse_forward_product (q : ℝ) (hq : 1 < q)
    (a u v : ℕ → ℝ) (ha : ∀ i, 0 ≤ a i) (hu : ∀ i, 0 ≤ u i) (hv : ∀ i, 0 ≤ v i)
    (N L : ℕ) :
    (∑ n ∈ range N,
       (∑ l ∈ range L, u l*(a (n+l))^(q-1))*
       (∑ r ∈ range L, v r*a (n+r))) ≤
      (∑ l ∈ range L, u l)*(∑ r ∈ range L, v r)*∑ m ∈ range (N+L), (a m)^q := by
  let A := ∑ m ∈ range (N+L), (a m)^q
  have hq0 : 0 < q := by linarith
  have hpair : ∀ l ∈ range L, ∀ r ∈ range L,
      (∑ n ∈ range N, (a (n+l))^(q-1)*a (n+r)) ≤ A := by
    intro l hl r hr
    have h := sum_le_sum (s := range N) (fun n _ =>
      conjugate_young q (a (n+l)) (a (n+r)) hq (ha _) (ha _))
    rw [sum_add_distrib,← mul_sum,← mul_sum] at h
    have hshift : ∀ i ∈ range L,
        ∑ n ∈ range N, (a (n+i))^q ≤ A := by
      intro i hi
      have hi' := mem_range.mp hi
      exact (shifted_sum_bound N i _ (fun j => Real.rpow_nonneg (ha j) _)).trans
        (sum_le_sum_of_subset_of_nonneg (range_mono (by omega)) (fun j _ _ => Real.rpow_nonneg (ha j) _))
    have h1 := mul_le_mul_of_nonneg_left (hshift l hl) (div_nonneg (by linarith : 0 ≤ q-1) hq0.le)
    have h2 := mul_le_mul_of_nonneg_left (hshift r hr) (div_nonneg (by norm_num : 0 ≤ (1:ℝ)) hq0.le)
    have he : (q-1)/q + 1/q = 1 := by field_simp; ring
    have h3 := add_le_add h1 h2
    rw [← add_mul,he,one_mul] at h3
    exact h.trans h3
  have he : (∑ n ∈ range N,
       (∑ l ∈ range L, u l*(a (n+l))^(q-1))*
       (∑ r ∈ range L, v r*a (n+r))) =
       ∑ l ∈ range L, ∑ r ∈ range L, u l*v r*(∑ n ∈ range N, (a (n+l))^(q-1)*a (n+r)) := by
    calc
      _ = ∑ n ∈ range N, ∑ l ∈ range L, ∑ r ∈ range L,
        (u l*(a (n+l))^(q-1))*(v r*a (n+r)) := by
          apply sum_congr rfl
          intro n _
          rw [sum_mul]
          apply sum_congr rfl
          intro l _
          rw [mul_sum]
      _ = _ := by
        rw [sum_comm]
        apply sum_congr rfl
        intro l _
        rw [sum_comm]
        apply sum_congr rfl
        intro r _
        rw [mul_sum]
        apply sum_congr rfl
        intro n _
        ring
  rw [he]
  calc
    _ ≤ ∑ l ∈ range L, ∑ r ∈ range L, u l*v r*A := by
      apply sum_le_sum
      intro l hl
      apply sum_le_sum
      intro r hr
      exact mul_le_mul_of_nonneg_left (hpair l hl r hr) (mul_nonneg (hu l) (hv r))
    _ = _ := by
      change (∑ l ∈ range L, ∑ r ∈ range L, u l*v r*A) = (∑ l ∈ range L,u l)*(∑ r ∈ range L,v r)*A
      rw [sum_mul,sum_mul]
      apply sum_congr rfl
      intro l _
      calc
        _ = (∑ r ∈ range L, u l*v r)*A := (sum_mul _ _ _).symm
        _ = (u l*∑ r ∈ range L,v r)*A := by
          apply congrArg (fun z : ℝ => z*A)
          exact (mul_sum _ _ _).symm
        _ = _ := by rw [mul_sum]

noncomputable def denseKernel (q : ℝ) (l : ℕ) : ℝ :=
  if l=0 then 0 else ((l:ℝ)+1)*(2:ℝ)^(-l*(1/q-1/2))
noncomputable def sparseU (q : ℝ) (l : ℕ) : ℝ := (2:ℝ)^(-(l:ℝ)/q)
noncomputable def sparseV (q : ℝ) (l : ℕ) : ℝ := (2:ℝ)^(-(l:ℝ)*(q-1)/q)
theorem denseKernel_summable (q : ℝ) (hq : 1 < q) (hq2 : q < 2) :
    Summable (denseKernel q) := by
  have hq0 : 0 < q := by linarith
  let r := (2:ℝ)^(-(1/q-1/2))
  have hr0 : 0 < r := Real.rpow_pos_of_pos (by norm_num) _
  have hr1 : r < 1 := by
    apply Real.rpow_lt_one_of_one_lt_of_neg (by norm_num)
    have h : 1/2 < 1/q := by
      apply (div_lt_div_iff₀ (by norm_num : (0:ℝ)<2) hq0).mpr
      linarith
    linarith
  have hnorm : ‖r‖ < 1 := by simpa [Real.norm_eq_abs,abs_of_pos hr0] using hr1
  have hs := (hasSum_coe_mul_geometric_of_norm_lt_one hnorm).summable.add
    (summable_geometric_of_lt_one hr0.le hr1)
  have hs' : Summable (fun l : ℕ => ((l:ℝ)+1)*r^l) := by
    convert hs using 1
    funext l; ring
  apply Summable.of_nonneg_of_le (f := fun l : ℕ => ((l:ℝ)+1)*r^l)
  · intro l; unfold denseKernel; split_ifs <;> positivity
  · intro l
    unfold denseKernel
    split_ifs with h
    · positivity
    · have he : (2:ℝ)^(-(l:ℝ)*(1/q-1/2)) = r^l := by
        dsimp [r]
        rw [← Real.rpow_natCast,← Real.rpow_mul (by norm_num : 0 ≤ (2:ℝ))]
        congr 1; ring
      rw [he]
  · exact hs'
theorem sparseU_summable (q : ℝ) (hq : 1 < q) : Summable (sparseU q) := by
  let r := (2:ℝ)^(-1/q)
  have hr0 : 0 < r := Real.rpow_pos_of_pos (by norm_num) _
  have hr1 : r < 1 := Real.rpow_lt_one_of_one_lt_of_neg (by norm_num) (by exact div_neg_of_neg_of_pos (by norm_num) (by linarith))
  convert summable_geometric_of_lt_one hr0.le hr1 using 1
  funext l
  unfold sparseU
  dsimp [r]
  rw [← Real.rpow_natCast,← Real.rpow_mul (by norm_num : 0 ≤ (2:ℝ))]
  congr 1; ring
theorem sparseV_summable (q : ℝ) (hq : 1 < q) : Summable (sparseV q) := by
  let r := (2:ℝ)^(-(q-1)/q)
  have hr0 : 0 < r := Real.rpow_pos_of_pos (by norm_num) _
  have hq0 : 0 < q := by linarith
  have hr1 : r < 1 := Real.rpow_lt_one_of_one_lt_of_neg (by norm_num) (by
    exact div_neg_of_neg_of_pos (by linarith) hq0)
  convert summable_geometric_of_lt_one hr0.le hr1 using 1
  funext l
  unfold sparseV
  dsimp [r]
  rw [← Real.rpow_natCast,← Real.rpow_mul (by norm_num : 0 ≤ (2:ℝ))]
  congr 1; ring

theorem dense_endpoint_summable (q : ℝ) (hq : 1 < q) (hq2 : q < 2)
    (a : ℕ → ℝ) (ha : ∀ i, 0 ≤ a i) (hA : Summable (fun i => (a i)^q)) :
    Summable (fun n => (∑ l ∈ range (n+1), denseKernel q l*a (n-l))^q) := by
  have hh : ∀ l, 0 ≤ denseKernel q l := by
    intro l; unfold denseKernel; split_ifs <;> positivity
  have hK := denseKernel_summable q hq hq2
  apply summable_of_sum_range_le (c := (∑' l, denseKernel q l)^q * ∑' m, (a m)^q)
  · intro n; exact Real.rpow_nonneg (sum_nonneg fun i _ => mul_nonneg (hh i) (ha _)) _
  · intro N
    have h := backward_dense_bound q hq a (denseKernel q) ha hh N N
    have he : ∀ n ∈ range N,
        (∑ l ∈ range (n+1), denseKernel q l*a (n-l)) =
        ∑ l ∈ range N, denseKernel q l*(if l≤n then a (n-l) else 0) := by
      intro n hn
      have hn' := mem_range.mp hn
      calc
        _ = ∑ l ∈ range (n+1), denseKernel q l*(if l≤n then a (n-l) else 0) := by
          apply sum_congr rfl
          intro l hl
          have hl' := mem_range.mp hl
          rw [if_pos (by omega)]
        _ = _ := by
          apply sum_subset (range_mono (by omega))
          intro l _ hl
          rw [if_neg (by simpa using hl),mul_zero]
    have h1 : (∑ l ∈ range N, denseKernel q l) ≤ ∑' l, denseKernel q l :=
      hK.sum_le_tsum _ (fun i _ => hh i)
    have h2 : (∑ m ∈ range N,(a m)^q) ≤ ∑' m,(a m)^q :=
      hA.sum_le_tsum _ (fun i _ => Real.rpow_nonneg (ha i) _)
    have h1'' : (∑ l ∈ range N,denseKernel q l)^q ≤ (∑' l,denseKernel q l)^q :=
      Real.rpow_le_rpow (sum_nonneg fun i _ => hh i) h1 (by linarith)
    have h3 := mul_le_mul h1'' h2 (sum_nonneg fun i _ => Real.rpow_nonneg (ha i) _)
      (Real.rpow_nonneg (tsum_nonneg hh) _)
    calc
      _ = ∑ n ∈ range N, (∑ l ∈ range N, denseKernel q l*(if l≤n then a (n-l) else 0))^q := by
        apply sum_congr rfl
        intro n hn; rw [he n hn]
      _ ≤ _ := h.trans h3

theorem forward_weighted_summable (q r : ℝ) (_hq : 1 < q) (hr : 0 ≤ r) (hrq : r ≤ q)
    (a w : ℕ → ℝ) (ha : ∀ i, 0 ≤ a i) (hw : ∀ i, 0 ≤ w i)
    (hA : Summable (fun i => (a i)^q)) (hW : Summable w) (n : ℕ) :
    Summable (fun l => w l*(a (n+l))^r) := by
  let C := 1+∑' i, (a i)^q
  have hsum0 : 0 ≤ ∑' i, (a i)^q := tsum_nonneg (fun i => Real.rpow_nonneg (ha i) q)
  have hC : 0 ≤ C := by dsimp [C]; linarith
  have hp : ∀ i, (a i)^r ≤ C := by
    intro i
    have hsum : (a i)^q ≤ ∑' j, (a j)^q := by
      have h := hA.sum_le_tsum ({i}:Finset ℕ) (fun j _ => Real.rpow_nonneg (ha j) q)
      simpa using h
    by_cases hi : a i ≤ 1
    · have hh := Real.rpow_le_one (ha i) hi hr
      dsimp [C]; linarith
    · have hh := Real.rpow_le_rpow_of_exponent_le (by linarith : 1 ≤ a i) hrq
      dsimp [C]; linarith
  apply Summable.of_nonneg_of_le (f := fun l => C*w l)
  · intro l; exact mul_nonneg (hw l) (Real.rpow_nonneg (ha _) _)
  · intro l; rw [mul_comm C]; exact mul_le_mul_of_nonneg_left (hp _) (hw l)
  · exact hW.mul_left C

theorem sparse_endpoint_summable (q : ℝ) (hq : 1 < q)
    (a : ℕ → ℝ) (ha : ∀ i, 0 ≤ a i) (hA : Summable (fun i => (a i)^q)) :
    Summable (fun n => (∑' l, sparseU q l*(a (n+l))^(q-1)) *
                         (∑' l, sparseV q l*a (n+l))) := by
  have hu : ∀ i, 0 ≤ sparseU q i := fun _ => Real.rpow_nonneg (by norm_num) _
  have hv : ∀ i, 0 ≤ sparseV q i := fun _ => Real.rpow_nonneg (by norm_num) _
  have hsU := sparseU_summable q hq
  have hsV := sparseV_summable q hq
  have hU (n : ℕ) := forward_weighted_summable q (q-1) hq (by linarith) (by linarith) a (sparseU q) ha hu hA hsU n
  have hV (n : ℕ) : Summable (fun l => sparseV q l*a (n+l)) := by
    simpa only [Real.rpow_one] using forward_weighted_summable q 1 hq (by norm_num) hq.le a (sparseV q) ha hv hA hsV n
  let C := (∑' l, sparseU q l)*(∑' r, sparseV q r)*∑' m,(a m)^q
  apply summable_of_sum_range_le (c := C)
  · intro n
    exact mul_nonneg (tsum_nonneg fun i => mul_nonneg (hu i) (Real.rpow_nonneg (ha _) _))
      (tsum_nonneg fun i => mul_nonneg (hv i) (ha _))
  · intro N
    have hlim : Filter.Tendsto
        (fun L => ∑ n ∈ range N,
          (∑ l ∈ range L, sparseU q l*(a (n+l))^(q-1))*(∑ r ∈ range L, sparseV q r*a (n+r)))
        Filter.atTop (nhds (∑ n ∈ range N,
          (∑' l, sparseU q l*(a (n+l))^(q-1))*(∑' r, sparseV q r*a (n+r)))) := by
      apply tendsto_finset_sum
      intro n _
      exact (hU n).hasSum.tendsto_sum_nat.mul (hV n).hasSum.tendsto_sum_nat
    apply le_of_tendsto' hlim
    intro L
    have hh := sparse_forward_product q hq a (sparseU q) (sparseV q) ha hu hv N L
    have h1 := hsU.sum_le_tsum (range L) (fun i _ => hu i)
    have h2 := hsV.sum_le_tsum (range L) (fun i _ => hv i)
    have h3 := hA.sum_le_tsum (range (N+L)) (fun i _ => Real.rpow_nonneg (ha i) _)
    exact hh.trans (mul_le_mul (mul_le_mul h1 h2 (sum_nonneg fun i _ => hv i) (tsum_nonneg hu)) h3
      (sum_nonneg fun i _ => Real.rpow_nonneg (ha i) _) (mul_nonneg (tsum_nonneg hu) (tsum_nonneg hv)))
end NeriQuantile
#print axioms NeriQuantile.small_increment
#print axioms NeriQuantile.cross_power
#print axioms NeriQuantile.sum_subadd
#print axioms NeriQuantile.sparse_pair_bound
#print axioms NeriQuantile.weighted_power
#print axioms NeriQuantile.shifted_sum_bound
#print axioms NeriQuantile.forward_dense_bound
#print axioms NeriQuantile.backward_sum_bound
#print axioms NeriQuantile.backward_dense_bound
#print axioms NeriQuantile.conjugate_young
#print axioms NeriQuantile.sparse_forward_product
#print axioms NeriQuantile.denseKernel_summable
#print axioms NeriQuantile.sparseU_summable
#print axioms NeriQuantile.sparseV_summable
#print axioms NeriQuantile.dense_endpoint_summable
#print axioms NeriQuantile.forward_weighted_summable
#print axioms NeriQuantile.sparse_endpoint_summable
