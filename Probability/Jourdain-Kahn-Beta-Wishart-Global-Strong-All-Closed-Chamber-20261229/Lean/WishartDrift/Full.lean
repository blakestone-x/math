import Mathlib.Tactic

open Finset
namespace WishartDrift

variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]

noncomputable def ratio (x : I → ℝ) (i j : I) : ℝ := x i/(x i-x j)

noncomputable def drift (δ β gam : ℝ) (x : I → ℝ) (i : I) : ℝ :=
  δ-2*gam*x i+2*β*∑ j, ratio x i j

omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem ratio_diag (x : I → ℝ) (i : I) : ratio x i i=0 := by simp [ratio]

omit [Fintype I] [DecidableEq I] in
theorem pair_cancellation (x : I → ℝ) (hx : StrictMono x) (i j : I) (hij : i≠j) :
    ratio x i j+ratio x j i=1 := by
  have h : x i≠x j := hx.injective.ne hij
  unfold ratio
  field_simp [sub_ne_zero.mpr h,sub_ne_zero.mpr (Ne.symm h)]
  ring

omit [Fintype I] in
theorem sum_ratio_on (x : I → ℝ) (hx : StrictMono x) (S : Finset I) :
    ∑ i ∈ S, ∑ j ∈ S, ratio x i j = (S.card:ℝ)*((S.card:ℝ)-1)/2 := by
  classical
  let T := ∑ i ∈ S, ∑ j ∈ S, ratio x i j
  have hsym : (∑ i ∈ S, ∑ j ∈ S, ratio x j i)=T := sum_comm
  have he : 2*T=∑ i ∈ S, ∑ j ∈ S, (if i=j then (0:ℝ) else 1) := by
    have hh : (∑ i ∈ S, ∑ j ∈ S, (ratio x i j+ratio x j i)) =
        ∑ i ∈ S, ∑ j ∈ S, if i=j then (0:ℝ) else 1 := by
      apply sum_congr rfl; intro i hi
      apply sum_congr rfl; intro j hj
      by_cases h : i=j
      · subst j; simp [ratio]
      · simp [h,pair_cancellation x hx i j h]
    calc
      2*T = T+(∑ i ∈ S, ∑ j ∈ S, ratio x j i) := by rw [hsym]; ring
      _ = _ := by
        change (∑ i ∈ S, ∑ j ∈ S, ratio x i j)+(∑ i ∈ S, ∑ j ∈ S, ratio x j i)=_
        rw [← sum_add_distrib]
        simp_rw [← sum_add_distrib]
        exact hh
  have hinner : ∀ i ∈ S, (∑ j ∈ S, if i=j then (0:ℝ) else 1)=(S.card:ℝ)-1 := by
    intro i hi
    have hh : (∑ j ∈ S, if i=j then (0:ℝ) else 1)=
        ∑ j ∈ S, (1-(if i=j then (1:ℝ) else 0)) := by
      apply sum_congr rfl; intro j _
      by_cases h : i=j <;> simp [h]
    rw [hh,sum_sub_distrib]
    simp [hi]
  rw [sum_congr rfl hinner] at he
  simp only [sum_const,nsmul_eq_mul] at he
  linarith

theorem drift_total (δ β gam : ℝ) (x : I → ℝ) (hx : StrictMono x) :
    ∑ i, drift δ β gam x i =
      (Fintype.card I:ℝ)*(δ+((Fintype.card I:ℝ)-1)*β)-2*gam*∑ i,x i := by
  unfold drift
  rw [sum_add_distrib,sum_sub_distrib,← mul_sum,← mul_sum]
  simp only [sum_const,nsmul_eq_mul,card_univ]
  rw [sum_ratio_on x hx univ]
  simp only [card_univ]
  ring

theorem ratio_monotone_neighbor (x y z : ℝ) (hx : 0 ≤ x) (hyz : y≤z)
    (hs : (x-y)*(x-z)>0) :
    x/(x-y) ≤ x/(x-z) := by
  have h1 : x-y≠0 := by intro h; rw [h,zero_mul] at hs; linarith
  have h2 : x-z≠0 := by intro h; rw [h,mul_zero] at hs; linarith
  have he : x/(x-z)-x/(x-y)=x*(z-y)/((x-y)*(x-z)) := by field_simp; ring
  have hp : 0 ≤ x*(z-y)/((x-y)*(x-z)) := div_nonneg (mul_nonneg hx (sub_nonneg.mpr hyz)) hs.le
  linarith

theorem drift_neighbor_monotone (δ β gam : ℝ) (hβ : 0 ≤ β)
    (x z : I → ℝ) (hx : StrictMono x) (hz : StrictMono z)
    (hx0 : ∀ i,0 ≤ x i) (hle : ∀ j,x j≤z j) (i : I) (he : x i=z i) :
    drift δ β gam x i ≤ drift δ β gam z i := by
  have h : ∀ j, ratio x i j ≤ ratio z i j := by
    intro j
    by_cases hij : i=j
    · subst j; simp [ratio]
    · have hsign : (x i-x j)*(x i-z j)>0 := by
        rcases lt_or_gt_of_ne hij with h|h
        · exact mul_pos_of_neg_of_neg (sub_neg.mpr (hx h)) (sub_neg.mpr (by rw [he]; exact hz h))
        · exact mul_pos (sub_pos.mpr (hx h)) (sub_pos.mpr (by rw [he]; exact hz h))
      simpa [ratio,← he] using ratio_monotone_neighbor (x i) (x j) (z j) (hx0 i) (hle j) hsign
  have hh : ∑ j, ratio x i j ≤ ∑ j, ratio z i j := sum_le_sum (fun j _ => h j)
  unfold drift
  rw [he]
  nlinarith [mul_le_mul_of_nonneg_left hh (by positivity : 0≤2*β)]

omit [Fintype I] [DecidableEq I] in
theorem strict_max (x y : I → ℝ) (hx : StrictMono x) (hy : StrictMono y) :
    StrictMono (fun i => max (x i) (y i)) := by
  intro i j hij
  rw [max_lt_iff]
  exact ⟨lt_of_lt_of_le (hx hij) (le_max_left _ _),lt_of_lt_of_le (hy hij) (le_max_right _ _)⟩

theorem drift_positive_part (δ β gam : ℝ) (hβ : 0 ≤ β)
    (x y : I → ℝ) (hx : StrictMono x) (hy : StrictMono y)
    (hx0 : ∀ i, 0≤x i) (hy0 : ∀ i,0≤y i) :
    (∑ i ∈ univ.filter (fun i => y i < x i), (drift δ β gam x i-drift δ β gam y i)) ≤
      -2*gam*∑ i,max 0 (x i-y i) := by
  let z := fun i => max (x i) (y i)
  let P := univ.filter (fun i => y i < x i)
  have hz := strict_max x y hx hy
  have hxz : ∀ i,x i≤z i := fun i => le_max_left _ _
  have hyz : ∀ i,y i≤z i := fun i => le_max_right _ _
  have h1 : ∀ i ∈ P, drift δ β gam x i≤drift δ β gam z i := by
    intro i hi
    have hi' := (mem_filter.mp hi).2
    exact drift_neighbor_monotone δ β gam hβ x z hx hz hx0 hxz i
      (by dsimp [z]; rw [max_eq_left hi'.le])
  have h2 : ∀ i ∈ univ \ P, 0≤drift δ β gam z i-drift δ β gam y i := by
    intro i hi
    have hi' : ¬y i < x i := by intro h; exact (mem_sdiff.mp hi).2 (mem_filter.mpr ⟨mem_univ _,h⟩)
    exact sub_nonneg.mpr (drift_neighbor_monotone δ β gam hβ y z hy hz hy0 hyz i
      (by dsimp [z]; rw [max_eq_right (le_of_not_gt hi')]))
  have hinc : ∑ i ∈ P, (drift δ β gam z i-drift δ β gam y i) ≤
      ∑ i, (drift δ β gam z i-drift δ β gam y i) := by
    exact sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun i hi hni => h2 i (mem_sdiff.mpr ⟨hi,hni⟩))
  have htotal : (∑ i, (drift δ β gam z i-drift δ β gam y i)) =
      -2*gam*∑ i,max 0 (x i-y i) := by
    rw [sum_sub_distrib,drift_total δ β gam z hz,drift_total δ β gam y hy]
    have he : ∑ i,max 0 (x i-y i)= (∑ i,z i)-(∑ i,y i) := by
      rw [← sum_sub_distrib]
      apply sum_congr rfl
      intro i _
      dsimp [z]
      by_cases hi : y i≤x i
      · rw [max_eq_right (sub_nonneg.mpr hi),max_eq_left hi]
      · have hh : x i≤y i := le_of_not_ge hi
        rw [max_eq_left (sub_nonpos.mpr hh),max_eq_right hh,sub_self]
    rw [he]
    ring
  calc
    _ ≤ ∑ i ∈ P,(drift δ β gam z i-drift δ β gam y i) := sum_le_sum (fun i hi => sub_le_sub_right (h1 i hi) _)
    _ ≤ _ := hinc
    _ = _ := htotal

theorem drift_cut (δ β gam : ℝ) (x : I → ℝ) (hx : StrictMono x) (S : Finset I) :
    ∑ i ∈ S, drift δ β gam x i =
      (S.card:ℝ)*δ+β*(S.card:ℝ)*((S.card:ℝ)-1)-2*gam*(∑ i ∈ S,x i)+
        2*β*(∑ i ∈ S, ∑ j ∈ univ \ S, ratio x i j) := by
  classical
  have hp : ∀ i, (∑ j, ratio x i j)=
      (∑ j ∈ S, ratio x i j)+(∑ j ∈ univ \ S, ratio x i j) := by
    intro i
    exact (sum_sdiff (subset_univ S)).symm.trans (add_comm _ _)
  unfold drift
  simp_rw [hp]
  rw [sum_add_distrib,sum_sub_distrib,← mul_sum,← mul_sum]
  simp only [sum_const,nsmul_eq_mul]
  rw [sum_add_distrib,sum_ratio_on x hx S]
  ring

theorem cross_cut_nonnegative (x : I → ℝ) (hx : StrictMono x) (hx0 : ∀ i,0≤x i)
    (S : Finset I) (hup : ∀ i ∈ S, ∀ j ∉ S, j < i) :
    0 ≤ ∑ i ∈ S, ∑ j ∈ univ \ S, ratio x i j := by
  apply sum_nonneg
  intro i hi
  apply sum_nonneg
  intro j hj
  exact div_nonneg (hx0 i) (sub_nonneg.mpr (hx (hup i hi j (mem_sdiff.mp hj).2)).le)

omit [Fintype I] [DecidableEq I] in
theorem pair_lower_numerator (x : I → ℝ) (hx : StrictMono x) (hx0 : ∀ i,0≤x i)
    (i j : I) (h : j < i) :
    |ratio x j i|≤ratio x i j := by
  have hp : 0 < x i-x j := sub_pos.mpr (hx h)
  unfold ratio
  rw [abs_div,abs_of_nonneg (hx0 j),abs_of_neg (sub_neg.mpr (hx h)),neg_sub]
  exact div_le_div_of_nonneg_right (hx h).le hp.le

theorem top_cut_integrand_bound (δ β gam : ℝ) (x : I → ℝ) (hx : StrictMono x)
    (hβ : 0 < β) (hx0 : ∀ i,0≤x i) (S : Finset I)
    (hup : ∀ i ∈ S, ∀ j ∉ S, j < i)
    (i j : I) (hi : i ∈ S) (hj : j ∉ S) :
    2*β*|ratio x j i| ≤
      (∑ i ∈ S, drift δ β gam x i)-((S.card:ℝ)*δ+β*(S.card:ℝ)*((S.card:ℝ)-1)-2*gam*(∑ i ∈ S,x i)) := by
  have h := pair_lower_numerator x hx hx0 i j (hup i hi j hj)
  have hn : ∀ i ∈ S, ∀ j ∈ univ \ S, 0≤ratio x i j := by
    intro i hi j hj
    exact div_nonneg (hx0 i) (sub_nonneg.mpr (hx (hup i hi j (mem_sdiff.mp hj).2)).le)
  have h1 : ratio x i j ≤ ∑ j ∈ univ \ S, ratio x i j :=
    single_le_sum (fun j hj => hn i hi j hj) (mem_sdiff.mpr ⟨mem_univ _,hj⟩)
  have h2 : (∑ j ∈ univ \ S, ratio x i j) ≤ ∑ i ∈ S, ∑ j ∈ univ \ S, ratio x i j :=
    single_le_sum (fun i hi => sum_nonneg (hn i hi)) hi
  rw [drift_cut δ β gam x hx S]
  linarith [mul_le_mul_of_nonneg_left (le_trans h (le_trans h1 h2)) (by positivity : 0≤2*β)]

noncomputable def literalDrift (α β gam : ℝ) (x : I → ℝ) (i : I) : ℝ :=
  α-2*gam*x i+β*∑ j ∈ univ.erase i, (x i+x j)/(x i-x j)

theorem literal_drift_eq (δ β gam : ℝ) (x : I → ℝ) (hx : StrictMono x) (i : I) :
    literalDrift (δ+((Fintype.card I:ℝ)-1)*β) β gam x i = drift δ β gam x i := by
  classical
  have he : ∀ j ∈ univ.erase i, (x i+x j)/(x i-x j)=2*ratio x i j-1 := by
    intro j hj
    have hn : x i≠x j := hx.injective.ne (Ne.symm (mem_erase.mp hj).1)
    unfold ratio
    field_simp [sub_ne_zero.mpr hn]
    ring
  unfold literalDrift drift
  rw [sum_congr rfl he,sum_sub_distrib,← mul_sum]
  have hsum : (∑ j ∈ univ.erase i, ratio x i j) = ∑ j,ratio x i j := by
    have hh := sum_erase_add univ (fun j => ratio x i j) (mem_univ i)
    simpa only [ratio_diag,add_zero] using hh
  rw [hsum]
  have hcard : ((univ.erase i).card:ℝ)= (Fintype.card I:ℝ)-1 := by
    have hh := card_erase_add_one (mem_univ i)
    have hh' : ((univ.erase i).card:ℝ)+1=(Fintype.card I:ℝ) := by exact_mod_cast (by simpa using hh : (univ.erase i).card+1=Fintype.card I)
    linarith
  simp only [sum_const,nsmul_eq_mul,mul_one,hcard]
  ring

theorem drift_absolute_part (δ β gam : ℝ) (hβ : 0 ≤ β)
    (x y : I → ℝ) (hx : StrictMono x) (hy : StrictMono y)
    (hx0 : ∀ i,0≤x i) (hy0 : ∀ i,0≤y i) :
    (∑ i ∈ univ.filter (fun i => y i < x i), (drift δ β gam x i-drift δ β gam y i)) +
      (∑ i ∈ univ.filter (fun i => x i < y i), (drift δ β gam y i-drift δ β gam x i)) ≤
      -2*gam*∑ i,|x i-y i| := by
  have h1 := drift_positive_part δ β gam hβ x y hx hy hx0 hy0
  have h2 := drift_positive_part δ β gam hβ y x hy hx hy0 hx0
  have he : (∑ i,max 0 (x i-y i))+(∑ i,max 0 (y i-x i))=∑ i,|x i-y i| := by
    rw [← sum_add_distrib]
    apply sum_congr rfl
    intro i _
    by_cases h : y i≤x i
    · rw [max_eq_right (sub_nonneg.mpr h),max_eq_left (sub_nonpos.mpr h),add_zero,abs_of_nonneg (sub_nonneg.mpr h)]
    · have hh : x i≤y i := le_of_not_ge h
      rw [max_eq_left (sub_nonpos.mpr hh),max_eq_right (sub_nonneg.mpr hh),zero_add,abs_of_nonpos (sub_nonpos.mpr hh)]
      ring
  linarith [congrArg (fun t : ℝ => -2*gam*t) he]

end WishartDrift
#print axioms WishartDrift.ratio_diag
#print axioms WishartDrift.pair_cancellation
#print axioms WishartDrift.sum_ratio_on
#print axioms WishartDrift.drift_total
#print axioms WishartDrift.ratio_monotone_neighbor
#print axioms WishartDrift.drift_neighbor_monotone
#print axioms WishartDrift.strict_max
#print axioms WishartDrift.drift_positive_part
#print axioms WishartDrift.drift_cut
#print axioms WishartDrift.cross_cut_nonnegative
#print axioms WishartDrift.pair_lower_numerator
#print axioms WishartDrift.top_cut_integrand_bound
#print axioms WishartDrift.literal_drift_eq
#print axioms WishartDrift.drift_absolute_part
