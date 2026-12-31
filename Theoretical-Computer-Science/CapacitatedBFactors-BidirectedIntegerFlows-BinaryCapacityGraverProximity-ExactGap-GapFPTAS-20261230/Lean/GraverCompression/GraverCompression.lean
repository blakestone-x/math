import Mathlib.Tactic
open scoped BigOperators
namespace GraverCompression
variable {I J L : Type*} [Fintype I] [Fintype J]
def dot {R : Type*} [CommRing R] (c x : I → R) : R := ∑ i, c i*x i
def submove {R : Type*} [AddCommMonoid R] (g : J → I → R) (s : Finset J) : I → R :=
  fun i => ∑ j ∈ s, g j i
def addMove {R : Type*} [Add R] (x h : I → R) : I → R := fun i => x i+h i
def Between {R : Type*} [LinearOrder R] (x y z : I → R) : Prop :=
  ∀ i, min (x i) (y i) ≤ z i ∧ z i ≤ max (x i) (y i)
def Conformal {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (x y : I → R) (g : J → I → R) : Prop :=
  ∀ j i, (x i≤y i → 0≤g j i) ∧ (y i≤x i → g j i≤0)
def Feasible {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (A : L → I → R) (b : L → R)
    (lo hi x : I → R) : Prop :=
  (∀ i, lo i≤x i ∧ x i≤hi i) ∧ ∀ k, dot (A k) x=b k
theorem dot_add {R : Type*} [CommRing R] (c x h : I → R) :
    dot c (addMove x h)=dot c x+dot c h := by
  unfold dot addMove
  simp_rw [mul_add]
  rw [Finset.sum_add_distrib]
omit [Fintype J] in
theorem dot_submove {R : Type*} [CommRing R] (c : I → R) (g : J → I → R) (s : Finset J) :
    dot c (submove g s)=∑ j ∈ s, dot c (g j) := by
  unfold dot submove
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
omit [Fintype I] in
theorem between_submove {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (x y : I → R)
    (g : J → I → R) (hc : Conformal x y g) (hsum : ∀ i, x i+∑ j, g j i=y i) (s : Finset J) :
    Between x y (addMove x (submove g s)) := by
  intro i
  unfold addMove submove
  by_cases hxy : x i≤y i
  · have hn := Finset.sum_nonneg (s:=s) (fun j _ => (hc j i).1 hxy)
    have hle := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ s)
      (fun j _ _ => (hc j i).1 hxy)
    rw [min_eq_left hxy,max_eq_right hxy]
    constructor <;> linarith [hsum i]
  · have hyx : y i≤x i := le_of_not_ge hxy
    have hn := Finset.sum_nonpos (s:=s) (fun j _ => (hc j i).2 hyx)
    have hle := Finset.sum_le_sum_of_subset_of_nonneg (f:=fun j => -g j i) (Finset.subset_univ s)
      (fun j _ _ => neg_nonneg.mpr ((hc j i).2 hyx))
    simp only [Finset.sum_neg_distrib] at hle
    rw [min_eq_right hyx,max_eq_left hyx]
    constructor <;> linarith [hsum i]
omit [Fintype J] in
theorem submove_kernel {R : Type*} [CommRing R] (A : L → I → R)
    (g : J → I → R) (hk : ∀ j k, dot (A k) (g j)=0) (s : Finset J) :
    ∀ k, dot (A k) (submove g s)=0 := by
  intro k
  rw [dot_submove]
  simp [hk]
omit [Fintype I] in
theorem boxes_between {R : Type*} [LinearOrder R] (lo hi x y z : I → R)
    (hx : ∀ i, lo i≤x i ∧ x i≤hi i) (hy : ∀ i, lo i≤y i ∧ y i≤hi i)
    (hz : Between x y z) : ∀ i, lo i≤z i ∧ z i≤hi i := by
  intro i
  exact ⟨(le_min (hx i).1 (hy i).1).trans (hz i).1,
    (hz i).2.trans (max_le (hx i).2 (hy i).2)⟩
theorem feasible_submove {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (A : L → I → R) (b : L → R) (lo hi x y : I → R)
    (g : J → I → R) (hx : Feasible A b lo hi x) (hy : Feasible A b lo hi y)
    (hc : Conformal x y g) (hs : ∀ i, x i+∑ j, g j i=y i)
    (hk : ∀ j k, dot (A k) (g j)=0) (s : Finset J) :
    Feasible A b lo hi (addMove x (submove g s)) := by
  refine ⟨boxes_between lo hi x y _ hx.1 hy.1 (between_submove x y g hc hs s),?_⟩
  intro k
  rw [dot_add, submove_kernel A g hk s k,hx.2 k,add_zero]
theorem single_feasible {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (A : L → I → R) (b : L → R) (lo hi x y : I → R)
    (g : J → I → R) (hx : Feasible A b lo hi x) (hy : Feasible A b lo hi y)
    (hc : Conformal x y g) (hs : ∀ i, x i+∑ j, g j i=y i)
    (hk : ∀ j k, dot (A k) (g j)=0) (j : J) :
    Feasible A b lo hi (addMove x (g j)) := by
  classical
  have hh := feasible_submove A b lo hi x y g hx hy hc hs hk {j}
  exact (show submove g {j}=g j by funext i; simp [submove]) ▸ hh
theorem cost_each_nonneg (A : L → I → ℤ) (b : L → ℤ) (lo hi x y c : I → ℤ)
    (g : J → I → ℤ) (hx : Feasible A b lo hi x) (hy : Feasible A b lo hi y)
    (hc : Conformal x y g) (hs : ∀ i, x i+∑ j, g j i=y i)
    (hk : ∀ j k, dot (A k) (g j)=0)
    (hopt : ∀ z, Feasible A b lo hi z → dot c x≤dot c z) :
    ∀ j, 0≤dot c (g j) := by
  intro j
  have he := hopt _ (single_feasible A b lo hi x y g hx hy hc hs hk j)
  rw [dot_add] at he
  linarith
noncomputable def positiveMoves (c : I → ℤ) (g : J → I → ℤ) : Finset J :=
  Finset.univ.filter (fun j => 0<dot c (g j))
theorem positive_cost_sum (c : I → ℤ) (g : J → I → ℤ) (hn : ∀ j, 0≤dot c (g j)) :
    (∑ j ∈ positiveMoves c g, dot c (g j))=∑ j, dot c (g j) := by
  classical
  apply Finset.sum_subset (Finset.subset_univ _)
  intro j _ hj
  have h : ¬0<dot c (g j) := by simpa [positiveMoves] using hj
  exact le_antisymm (le_of_not_gt h) (hn j)
theorem positive_count (c : I → ℤ) (g : J → I → ℤ) :
    ((positiveMoves c g).card:ℤ) ≤ ∑ j ∈ positiveMoves c g, dot c (g j) := by
  have h : (∑ j ∈ positiveMoves c g, (1:ℤ)) ≤ ∑ j ∈ positiveMoves c g, dot c (g j) := by
    apply Finset.sum_le_sum
    intro j hj
    have : 0<dot c (g j) := by simpa [positiveMoves] using hj
    omega
  simpa using h
omit [Fintype I] [Fintype J] in
theorem coordinate_bound (g : J → I → ℤ) (s : Finset J) (H : ℤ)
    (hh : ∀ j i, |g j i|≤H) (i : I) :
    |submove g s i|≤(s.card:ℤ)*H := by
  unfold submove
  calc
    _ ≤ ∑ j ∈ s, |g j i| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _j ∈ s,H := Finset.sum_le_sum (fun j _ => hh j i)
    _ = _ := by simp
theorem exact_gap_compression (A : L → I → ℤ) (b : L → ℤ)
    (lo hi x y c : I → ℤ) (g : J → I → ℤ) (H K : ℤ)
    (hH : 0≤H)
    (hx : Feasible A b lo hi x) (hy : Feasible A b lo hi y)
    (hc : Conformal x y g) (hs : ∀ i, x i+∑ j, g j i=y i)
    (hk : ∀ j k, dot (A k) (g j)=0) (hh : ∀ j i, |g j i|≤H)
    (hopt : ∀ z, Feasible A b lo hi z → dot c x≤dot c z)
    (hgap : dot c y-dot c x≤K) :
    ∃ z, Feasible A b lo hi z ∧ dot c z=dot c y ∧
      (∀ i, |z i-x i|≤K*H) ∧ (∀ i, min (x i) (y i)≤z i ∧ z i≤max (x i) (y i)) := by
  let s := positiveMoves c g
  let z := addMove x (submove g s)
  have hnn := cost_each_nonneg A b lo hi x y c g hx hy hc hs hk hopt
  have hsum : dot c y=dot c x+∑ j, dot c (g j) := by
    have hyy : y=addMove x (submove g Finset.univ) := by funext i; exact (hs i).symm
    rw [hyy,dot_add,dot_submove]
  have hpos := positive_cost_sum c g hnn
  have hcnt := positive_count c g
  have hcntK : (s.card:ℤ)≤K := by dsimp [s]; linarith
  have hz : dot c z=dot c y := by
    unfold z
    rw [dot_add,dot_submove]
    dsimp [s]
    linarith
  refine ⟨z,feasible_submove A b lo hi x y g hx hy hc hs hk s,hz,?_,
    between_submove x y g hc hs s⟩
  intro i
  have hcoord := coordinate_bound g s H hh i
  have hdiff : z i-x i=submove g s i := by unfold z addMove; ring
  rw [hdiff]
  exact hcoord.trans (mul_le_mul_of_nonneg_right hcntK hH)
def castVec (x : I → ℤ) : I → ℝ := fun i => x i
def l1 (x y : I → ℝ) : ℝ := ∑ i, |y i-x i|
noncomputable def scaled (g : J → I → ℤ) (lam : J → ℝ) : J → I → ℝ :=
  fun j i => lam j*g j i
theorem dot_cast (c x : I → ℤ) :
    dot (castVec c) (castVec x)=((dot c x:ℤ):ℝ) := by
  unfold dot castVec
  push_cast
  rfl
theorem cast_feasible (A : L → I → ℤ) (b : L → ℤ) (lo hi z : I → ℤ)
    (h : Feasible A b lo hi z) :
    Feasible (fun k => castVec (A k)) (fun k => (b k:ℝ)) (castVec lo) (castVec hi) (castVec z) := by
  refine ⟨?_,?_⟩
  · intro i
    simpa [castVec] using h.1 i
  · intro k
    rw [dot_cast,h.2 k]
theorem feasible_of_cast (A : L → I → ℤ) (b : L → ℤ) (lo hi z : I → ℤ)
    (h : Feasible (fun k => castVec (A k)) (fun k => (b k:ℝ)) (castVec lo) (castVec hi) (castVec z)) :
    Feasible A b lo hi z := by
  refine ⟨?_,?_⟩
  · intro i
    simpa [castVec] using h.1 i
  · intro k
    have h' := h.2 k
    rw [dot_cast] at h'
    change ((dot (A k) z:ℤ):ℝ)=(b k:ℝ) at h'
    exact_mod_cast h'
theorem dot_neg {R : Type*} [CommRing R] (c h : I → R) :
    dot c (fun i => -h i)= -dot c h := by
  unfold dot
  simp
omit [Fintype I] in
theorem small_ray_between (x y : I → ℝ) (g : J → I → ℤ) (lam : J → ℝ)
    (hc : Conformal x y (scaled g lam)) (hs : ∀ i, x i+∑ j, scaled g lam j i=y i)
    (j : J) (hl : 1≤lam j) :
    Between x y (addMove x (castVec (g j))) ∧
    Between x y (fun i => y i-castVec (g j) i) := by
  classical
  have hb := between_submove x y (scaled g lam) hc hs {j}
  have hbs : ∀ i, min (x i) (y i)≤x i+lam j*g j i ∧ x i+lam j*g j i≤max (x i) (y i) := by
    simpa [Between,addMove,submove,scaled] using hb
  constructor <;> intro i
  · unfold addMove castVec
    by_cases hxy : x i≤y i
    · have he := (hc j i).1 hxy
      unfold scaled at he
      have hg : 0≤(g j i:ℝ) := nonneg_of_mul_nonneg_right he (by linarith)
      have hh := mul_nonneg (sub_nonneg.mpr hl) hg
      have hbi := (hbs i).2
      rw [min_eq_left hxy,max_eq_right hxy] at *
      constructor <;> nlinarith
    · have hyx : y i≤x i := le_of_not_ge hxy
      have he := (hc j i).2 hyx
      unfold scaled at he
      have hg : (g j i:ℝ)≤0 := nonpos_of_mul_nonpos_right he (by linarith)
      have hh := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hl) hg
      have hbi := (hbs i).1
      rw [min_eq_right hyx,max_eq_left hyx] at *
      constructor <;> nlinarith
  · unfold castVec
    by_cases hxy : x i≤y i
    · have he := (hc j i).1 hxy
      unfold scaled at he
      have hg : 0≤(g j i:ℝ) := nonneg_of_mul_nonneg_right he (by linarith)
      have hh := mul_nonneg (sub_nonneg.mpr hl) hg
      have hbi := (hbs i).2
      rw [min_eq_left hxy,max_eq_right hxy] at *
      constructor <;> nlinarith
    · have hyx : y i≤x i := le_of_not_ge hxy
      have he := (hc j i).2 hyx
      unfold scaled at he
      have hg : (g j i:ℝ)≤0 := nonpos_of_mul_nonpos_right he (by linarith)
      have hh := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hl) hg
      have hbi := (hbs i).1
      rw [min_eq_right hyx,max_eq_left hyx] at *
      constructor <;> nlinarith
theorem l1_between_add (x y z : I → ℝ) (hb : Between x y z) :
    l1 x y=l1 x z+l1 z y := by
  unfold l1
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  obtain ⟨hl,hu⟩ := hb i
  by_cases hxy : x i≤y i
  · rw [min_eq_left hxy] at hl
    rw [max_eq_right hxy] at hu
    rw [abs_of_nonneg (sub_nonneg.mpr hxy),abs_of_nonneg (sub_nonneg.mpr hl),abs_of_nonneg (sub_nonneg.mpr hu)]
    ring
  · have hyx : y i≤x i := le_of_not_ge hxy
    rw [min_eq_right hyx] at hl
    rw [max_eq_left hyx] at hu
    rw [abs_of_nonpos (sub_nonpos.mpr hyx),abs_of_nonpos (sub_nonpos.mpr hu),abs_of_nonpos (sub_nonpos.mpr hl)]
    ring
theorem l1_pos (x y : I → ℝ) (h : ∃ i, x i≠y i) : 0<l1 x y := by
  obtain ⟨i,hi⟩ := h
  have hh : 0 < |y i-x i| := abs_pos.mpr (sub_ne_zero.mpr hi.symm)
  exact hh.trans_le (Finset.single_le_sum (fun j _ => abs_nonneg (y j-x j)) (Finset.mem_univ i))
theorem proximity_ray_lt_one (A : L → I → ℤ) (b : L → ℤ) (lo hi y c : I → ℤ)
    (x : I → ℝ) (g : J → I → ℤ) (lam : J → ℝ)
    (hx : Feasible (fun k => castVec (A k)) (fun k => (b k:ℝ)) (castVec lo) (castVec hi) x)
    (hy : Feasible A b lo hi y)
    (hc : Conformal x (castVec y) (scaled g lam))
    (hs : ∀ i, x i+∑ j, scaled g lam j i=castVec y i)
    (hk : ∀ j k, dot (A k) (g j)=0)
    (hnz : ∀ j, ∃ i, g j i≠0)
    (hLP : ∀ z, Feasible (fun k => castVec (A k)) (fun k => (b k:ℝ)) (castVec lo) (castVec hi) z →
      dot (castVec c) x≤dot (castVec c) z)
    (hIP : ∀ z, Feasible A b lo hi z → dot c y≤dot c z)
    (hnear : ∀ z, Feasible A b lo hi z → dot c z=dot c y →
      l1 x (castVec y)≤l1 x (castVec z)) :
    ∀ j, lam j<1 := by
  intro j
  by_contra! hj
  obtain ⟨hplus,hminus⟩ := small_ray_between x (castVec y) g lam hc hs j hj
  have hyr := cast_feasible A b lo hi y hy
  let yp : I → ℤ := fun i => y i-g j i
  have hplusF : Feasible (fun k => castVec (A k)) (fun k => (b k:ℝ)) (castVec lo) (castVec hi)
      (addMove x (castVec (g j))) := by
    refine ⟨boxes_between _ _ _ _ _ hx.1 hyr.1 hplus,?_⟩
    intro k
    rw [dot_add,dot_cast,hk j k,hx.2 k]
    norm_num
  have hcastp : castVec yp=(fun i => castVec y i-castVec (g j) i) := by
    funext i
    simp [castVec,yp]
  have hminusF : Feasible A b lo hi yp := by
    apply feasible_of_cast
    rw [hcastp]
    refine ⟨boxes_between _ _ _ _ _ hx.1 hyr.1 hminus,?_⟩
    intro k
    rw [show (fun i => castVec y i-castVec (g j) i) =
      addMove (castVec y) (fun i => -castVec (g j) i) by funext i; unfold addMove; ring]
    rw [dot_add,dot_neg,dot_cast,dot_cast,hy.2 k,hk j k]
    norm_num
  have h1 := hLP _ hplusF
  rw [dot_add,dot_cast] at h1
  have hcost : 0≤dot c (g j) := by exact_mod_cast (show (0:ℝ)≤((dot c (g j):ℤ):ℝ) by linarith)
  have hycost : dot c yp=dot c y-dot c (g j) := by
    rw [show yp=addMove y (fun i => -g j i) by funext i; unfold yp addMove; ring,dot_add,dot_neg]
    ring
  have h2 := hIP yp hminusF
  have heq : dot c yp=dot c y := by linarith
  have h3 := hnear yp hminusF heq
  have h4 := l1_between_add x (castVec y) (castVec yp) (hcastp.symm ▸ hminus)
  obtain ⟨i,hi0⟩ := hnz j
  have hneq : castVec yp i≠castVec y i := by
    intro he
    have hzero : g j i=0 := by
      unfold castVec yp at he
      exact_mod_cast (show (g j i:ℝ)=0 by push_cast at he; linarith)
    exact hi0 hzero
  have h5 := l1_pos (castVec yp) (castVec y) ⟨i,hneq⟩
  linarith
theorem proximity_bound (A : L → I → ℤ) (b : L → ℤ) (lo hi y c : I → ℤ)
    (x : I → ℝ) (g : J → I → ℤ) (lam : J → ℝ) (H : ℝ)
    (hH : 0≤H)
    (hx : Feasible (fun k => castVec (A k)) (fun k => (b k:ℝ)) (castVec lo) (castVec hi) x)
    (hy : Feasible A b lo hi y)
    (hc : Conformal x (castVec y) (scaled g lam))
    (hs : ∀ i, x i+∑ j, scaled g lam j i=castVec y i)
    (hk : ∀ j k, dot (A k) (g j)=0)
    (hnz : ∀ j, ∃ i, g j i≠0) (hL : ∀ j, 0≤lam j)
    (hG : ∀ j i, |(g j i:ℝ)|≤H)
    (hLP : ∀ z, Feasible (fun k => castVec (A k)) (fun k => (b k:ℝ)) (castVec lo) (castVec hi) z →
      dot (castVec c) x≤dot (castVec c) z)
    (hIP : ∀ z, Feasible A b lo hi z → dot c y≤dot c z)
    (hnear : ∀ z, Feasible A b lo hi z → dot c z=dot c y →
      l1 x (castVec y)≤l1 x (castVec z))
    (hcard : Fintype.card J≤Fintype.card I) :
    ∀ i, |castVec y i-x i| ≤ (Fintype.card I:ℝ)*H := by
  have hlt := proximity_ray_lt_one A b lo hi y c x g lam hx hy hc hs hk hnz hLP hIP hnear
  intro i
  have hsum : castVec y i-x i=∑ j, scaled g lam j i := by linarith [hs i]
  rw [hsum]
  calc
    _ ≤ ∑ j, |scaled g lam j i| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _j : J,H := by
      apply Finset.sum_le_sum
      intro j _
      unfold scaled
      rw [abs_mul,abs_of_nonneg (hL j)]
      exact (mul_le_mul_of_nonneg_right (hlt j).le (abs_nonneg _)).trans (by simpa using hG j i)
    _ = (Fintype.card J:ℝ)*H := by simp
    _ ≤ _ := mul_le_mul_of_nonneg_right (by exact_mod_cast hcard) hH
def Conforms (h g : I → ℤ) : Prop := Between (fun _ => 0) g h
def IsKernel (A : L → I → ℤ) (g : I → ℤ) : Prop := ∀ k, dot (A k) g=0
def IsGraver (A : L → I → ℤ) (g : I → ℤ) : Prop :=
  g≠0 ∧ IsKernel A g ∧ ∀ h, h≠0 → IsKernel A h → Conforms h g → h=g
def normNat (g : I → ℤ) : ℕ := ∑ i, (g i).natAbs
omit [Fintype I] in
theorem conforms_refl (g : I → ℤ) : Conforms g g := by
  intro i
  exact ⟨min_le_right _ _,le_max_right _ _⟩
omit [Fintype I] in
theorem conforms_trans (a b c : I → ℤ) (hab : Conforms a b) (hbc : Conforms b c) :
    Conforms a c := by
  intro i
  obtain ⟨h1,h2⟩ := hab i
  obtain ⟨h3,h4⟩ := hbc i
  exact ⟨(le_min (min_le_left _ _) h3).trans h1,h2.trans (max_le (le_max_left _ _) h4)⟩
omit [Fintype I] in
theorem conforms_sub (h g : I → ℤ) (hc : Conforms h g) : Conforms (g-h) g := by
  intro i
  obtain ⟨hl,hu⟩ := hc i
  change min 0 (g i)≤g i-h i ∧ g i-h i≤max 0 (g i)
  by_cases hg : 0≤g i
  · simp only [min_eq_left hg,max_eq_right hg] at *
    constructor <;> omega
  · have hg' : g i≤0 := le_of_not_ge hg
    simp only [min_eq_right hg',max_eq_left hg'] at *
    constructor <;> omega
omit [Fintype I] in
theorem conforms_abs (h g : I → ℤ) (hc : Conforms h g) (i : I) :
    |h i|≤|g i| := by
  obtain ⟨hl,hu⟩ := hc i
  by_cases hg : 0≤g i
  · simp only [min_eq_left hg,max_eq_right hg] at hl hu
    rw [abs_of_nonneg hl,abs_of_nonneg hg]
    exact hu
  · have hg' : g i≤0 := le_of_not_ge hg
    simp only [min_eq_right hg',max_eq_left hg'] at hl hu
    rw [abs_of_nonpos hu,abs_of_nonpos hg']
    omega
theorem conforms_norm_strict (h g : I → ℤ) (hc : Conforms h g) (hne : h≠g) :
    normNat h<normNat g := by
  classical
  unfold normNat
  apply Finset.sum_lt_sum
  · intro i _
    have := conforms_abs h g hc i
    rw [← Int.natCast_natAbs,← Int.natCast_natAbs] at this
    exact_mod_cast this
  · obtain ⟨i,hi⟩ : ∃ i, h i≠g i := by
      by_contra! hh
      exact hne (funext hh)
    refine ⟨i,Finset.mem_univ _,?_⟩
    obtain ⟨hl,hu⟩ := hc i
    have hstrict : |h i| < |g i| := by
      by_cases hg : 0≤g i
      · simp only [min_eq_left hg,max_eq_right hg] at hl hu
        rw [abs_of_nonneg hl,abs_of_nonneg hg]
        omega
      · have hg' : g i≤0 := le_of_not_ge hg
        simp only [min_eq_right hg',max_eq_left hg'] at hl hu
        rw [abs_of_nonpos hu,abs_of_nonpos hg']
        omega
    rw [← Int.natCast_natAbs,← Int.natCast_natAbs] at hstrict
    exact_mod_cast hstrict
theorem kernel_sub (A : L → I → ℤ) (g h : I → ℤ)
    (hg : IsKernel A g) (hh : IsKernel A h) : IsKernel A (g-h) := by
  intro k
  have he : g-h=addMove g (fun i => -h i) := by funext i; simp [addMove,sub_eq_add_neg]
  rw [he,dot_add,dot_neg,hg k,hh k]
  simp
theorem graver_decompose (A : L → I → ℤ) (g : I → ℤ) (hg : IsKernel A g) :
    ∃ l : List (I → ℤ), l.sum=g ∧ ∀ h∈l, IsGraver A h ∧ Conforms h g := by
  classical
  generalize hn : normNat g=n
  induction n using Nat.strong_induction_on generalizing g with
  | h n ih =>
    by_cases hz : g=0
    · exact ⟨[],by simp [hz],by simp⟩
    by_cases hm : IsGraver A g
    · exact ⟨[g],by simp,by intro h hh; simp at hh; subst h; exact ⟨hm,conforms_refl g⟩⟩
    · have hex : ∃ h, h≠0 ∧ IsKernel A h ∧ Conforms h g ∧ h≠g := by
        by_contra! h
        exact hm ⟨hz,hg,h⟩
      obtain ⟨h,h0,hk,hconf,hne⟩ := hex
      have hsubne : g-h≠g := by
        intro he
        apply h0
        exact sub_eq_self.mp he
      have hsub := conforms_sub h g hconf
      have h1 := conforms_norm_strict h g hconf hne
      have h2 := conforms_norm_strict (g-h) g hsub hsubne
      rw [hn] at h1 h2
      obtain ⟨l1,hl1,ha⟩ := ih _ h1 h hk rfl
      obtain ⟨l2,hl2,hb⟩ := ih _ h2 (g-h) (kernel_sub A g h hg hk) rfl
      refine ⟨l1++l2,?_,?_⟩
      · rw [List.sum_append,hl1,hl2]
        abel
      · intro v hv
        rcases List.mem_append.mp hv with hv|hv
        · exact ⟨(ha v hv).1,conforms_trans v h g (ha v hv).2 hconf⟩
        · exact ⟨(hb v hv).1,conforms_trans v (g-h) g (hb v hv).2 hsub⟩
theorem graver_coordinate_from_norm (g : I → ℤ) (H : ℕ) (hh : normNat g≤H) (i : I) :
    |g i|≤(H:ℤ) := by
  have hi : (g i).natAbs≤normNat g :=
    Finset.single_le_sum (fun j _ => Nat.zero_le (g j).natAbs) (Finset.mem_univ i)
  rw [← Int.natCast_natAbs]
  exact_mod_cast hi.trans hh
theorem unconditional_gap_given_graver_bound (A : L → I → ℤ) (b : L → ℤ)
    (lo hi x y c : I → ℤ) (H K : ℕ)
    (hx : Feasible A b lo hi x) (hy : Feasible A b lo hi y)
    (hG : ∀ g, IsGraver A g → normNat g≤H)
    (hopt : ∀ z, Feasible A b lo hi z → dot c x≤dot c z)
    (hgap : dot c y-dot c x≤(K:ℤ)) :
    ∃ z, Feasible A b lo hi z ∧ dot c z=dot c y ∧
      ∀ i, |z i-x i|≤(K:ℤ)*(H:ℤ) := by
  have hg : IsKernel A (y-x) := by
    intro k
    rw [show y-x=addMove y (fun i => -x i) by funext i; simp [addMove,sub_eq_add_neg],
      dot_add,dot_neg,hy.2 k,hx.2 k]
    simp
  obtain ⟨l,hl,hmem⟩ := graver_decompose A (y-x) hg
  let gs : Fin l.length → I → ℤ := l.get
  have hall : ∀ j, IsGraver A (gs j) ∧ Conforms (gs j) (y-x) := fun j => hmem _ (List.get_mem l j)
  have hsum : ∑ j, gs j=y-x := by rw [← List.sum_ofFn]; simpa [gs,List.ofFn_get] using hl
  have hs : ∀ i, x i+∑ j, gs j i=y i := by
    intro i
    rw [← Finset.sum_apply,hsum]
    simp
  have hc : Conformal x y gs := by
    intro j i
    obtain ⟨hl,hu⟩ := (hall j).2 i
    change min 0 (y i-x i)≤gs j i at hl
    change gs j i≤max 0 (y i-x i) at hu
    constructor
    · intro hh
      rw [min_eq_left (sub_nonneg.mpr hh)] at hl
      exact hl
    · intro hh
      rw [max_eq_left (sub_nonpos.mpr hh)] at hu
      exact hu
  have hk : ∀ j k, dot (A k) (gs j)=0 := fun j => (hall j).1.2.1
  have hnorm : ∀ j i, |gs j i|≤(H:ℤ) := fun j i => graver_coordinate_from_norm _ H (hG _ (hall j).1) i
  obtain ⟨z,hz,hcst,hb,_⟩ := exact_gap_compression A b lo hi x y c gs H K (by positivity) hx hy hc hs hk hnorm hopt hgap
  exact ⟨z,hz,hcst,hb⟩
omit [Fintype I] in
theorem submove_conforms (g : I → ℤ) (h : J → I → ℤ)
    (hc : ∀ j, Conforms (h j) g) (hsum : ∑ j,h j=g) (s : Finset J) :
    Conforms (submove h s) g := by
  have hsign : Conformal (fun _ => 0) g h := by
    intro j i
    obtain ⟨hl,hu⟩ := hc j i
    constructor
    · intro hh
      simpa only [min_eq_left hh] using hl
    · intro hh
      simpa only [max_eq_left hh] using hu
  have hsum' : ∀ i, (0:ℤ)+∑ j,h j i=g i := by
    intro i
    rw [zero_add,← Finset.sum_apply,hsum]
  have hh := between_submove (fun _ => 0) g h hsign hsum' s
  rw [show addMove (fun _ => 0) (submove h s) = submove h s by funext i; simp [addMove]] at hh
  exact hh
omit [Fintype J] in
theorem submove_nonzero (g : I → ℤ) (h : J → I → ℤ) (s : Finset J)
    (hc : ∀ j, Conforms (h j) g) (hn : ∀ j,h j≠0) (hS : s.Nonempty) :
    submove h s≠0 := by
  obtain ⟨j,hj⟩ := hS
  obtain ⟨i,hi⟩ : ∃ i,h j i≠0 := by
    by_contra! hzero
    apply hn j
    exact funext hzero
  intro he
  have hsum : (∑ k ∈ s,h k i)=0 := congrFun he i
  by_cases hg : 0≤g i
  · have hnon : ∀ k,0≤h k i := fun k => (min_eq_left hg) ▸ (hc k i).1
    have hp := Finset.single_le_sum (s:=s) (fun k _ => hnon k) hj
    rw [hsum] at hp
    exact hi (le_antisymm hp (hnon j))
  · have hg' : g i≤0 := le_of_not_ge hg
    have hnon : ∀ k,h k i≤0 := fun k => (max_eq_left hg') ▸ (hc k i).2
    have hp := Finset.single_le_sum (s:=s) (f:=fun k => -h k i) (fun k _ => neg_nonneg.mpr (hnon k)) hj
    rw [Finset.sum_neg_distrib,hsum,neg_zero] at hp
    exact hi (le_antisymm (hnon j) (neg_nonpos.mp hp))
theorem proper_submove_ne [DecidableEq J] (g : I → ℤ) (h : J → I → ℤ) (s : Finset J)
    (hc : ∀ j, Conforms (h j) g) (hn : ∀ j,h j≠0) (hsum : ∑ j,h j=g)
    (hS : (Finset.univ\s).Nonempty) :
    submove h s≠g := by
  classical
  intro he
  have hnz := submove_nonzero g h (Finset.univ\s) hc hn hS
  apply hnz
  funext i
  have hsd := Finset.sum_sdiff (f:=fun j => h j i) (Finset.subset_univ s)
  have h' := congrFun he i
  have h'' := congrFun hsum i
  rw [Finset.sum_apply] at h''
  change (∑ j ∈ s, h j i)=g i at h'
  change (∑ j ∈ Finset.univ\s,h j i)=0
  linarith
def prefixSet {t : ℕ} (k : Fin t) : Finset (Fin t) :=
  Finset.univ.filter (fun j => j.val<k.val)
def prefixVec {t : ℕ} (h : Fin t → I → ℤ) (k : Fin t) : I → ℤ :=
  submove h (prefixSet k)
theorem prefix_labels_injective {D : Type*} (B : L → I → ℤ) (T : D → I → ℤ)
    (g : I → ℤ) {t : ℕ} (h : Fin t → I → ℤ)
    (hg : IsGraver (Sum.elim B T) g)
    (hc : ∀ j, Conforms (h j) g) (hn : ∀ j,h j≠0)
    (hk : ∀ j, IsKernel B (h j)) (hsum : ∑ j,h j=g) :
    Function.Injective (fun k : Fin t => fun d : D => dot (T d) (prefixVec h k)) := by
  classical
  have hlt : ∀ k l : Fin t, k<l →
    (∀ d, dot (T d) (prefixVec h k)=dot (T d) (prefixVec h l)) → False := by
    intro k l hkl he
    let s := prefixSet l\prefixSet k
    have hsubset : prefixSet k⊆prefixSet l := by
      intro j hj
      simp [prefixSet] at hj ⊢
      exact hj.trans hkl
    have hnS : s.Nonempty := by
      refine ⟨k,?_⟩
      simp [s,prefixSet,hkl]
    have hpS : (Finset.univ\s).Nonempty := by
      refine ⟨l,?_⟩
      simp [s,prefixSet]
    have hkS : IsKernel (Sum.elim B T) (submove h s) := by
      intro z
      cases z with
      | inl b => exact submove_kernel B h hk s b
      | inr d =>
        change dot (T d) (submove h s)=0
        rw [dot_submove]
        have hs := Finset.sum_sdiff_eq_sub (f:=fun j => dot (T d) (h j)) hsubset
        have he' := he d
        unfold prefixVec at he'
        rw [dot_submove,dot_submove] at he'
        exact hs.trans (sub_eq_zero.mpr he'.symm)
    have hEq := hg.2.2 _ (submove_nonzero g h s hc hn hnS) hkS (submove_conforms g h hc hsum s)
    exact (proper_submove_ne g h s hc hn hsum hpS) hEq
  intro k l he
  rcases lt_trichotomy k l with h|h|h
  · exact False.elim (hlt k l h (congrFun he))
  · exact h
  · exact False.elim (hlt l k h (congrFun he.symm))
theorem cube_count {D : Type*} [Fintype D] {t : ℕ}
    (f : Fin t → D → ℤ) (hf : Function.Injective f) (M : ℕ)
    (hb : ∀ j d, |f j d|≤(M:ℤ)) :
    t≤(2*M+1)^Fintype.card D := by
  classical
  let e : Fin t → D → Fin (2*M+1) := fun j d =>
    ⟨(f j d+M).toNat,by
      obtain ⟨hl,hu⟩ := abs_le.mp (hb j d)
      have hnon : 0≤f j d+M := by omega
      exact (Int.toNat_lt hnon).mpr (by push_cast; omega)⟩
  have he : Function.Injective e := by
    intro j k h
    apply hf
    funext d
    have h' := congrArg Fin.val (congrFun h d)
    change (f j d+M).toNat=(f k d+M).toNat at h'
    have hj : 0≤f j d+M := by have := (abs_le.mp (hb j d)).1; omega
    have hk : 0≤f k d+M := by have := (abs_le.mp (hb k d)).1; omega
    have h'' := congrArg (fun n : ℕ => (n:ℤ)) h'
    change ((f j d+M).toNat:ℤ)=((f k d+M).toNat:ℤ) at h''
    rw [Int.toNat_of_nonneg hj,Int.toNat_of_nonneg hk] at h''
    omega
  simpa using Fintype.card_le_of_injective e he
theorem normNat_sum_le (h : J → I → ℤ) :
    normNat (∑ j,h j)≤∑ j,normNat (h j) := by
  unfold normNat
  rw [Finset.sum_comm (s:=Finset.univ) (t:=Finset.univ)]
  apply Finset.sum_le_sum
  intro i _
  rw [Finset.sum_apply]
  have ha := Finset.abs_sum_le_sum_abs (fun j => h j i) Finset.univ
  have hcast : ((∑ j,(h j i).natAbs:ℕ):ℤ)=∑ j,|h j i| := by
    push_cast
    rfl
  rw [← Int.natCast_natAbs,← hcast] at ha
  exact_mod_cast ha
theorem augmented_graver_bound {D : Type*} [Fintype D]
    (B : L → I → ℤ) (T : D → I → ℤ) (g : I → ℤ) {t : ℕ}
    (h : Fin t → I → ℤ) (H0 M : ℕ)
    (hg : IsGraver (Sum.elim B T) g)
    (hc : ∀ j, Conforms (h j) g) (hn : ∀ j,h j≠0)
    (hk : ∀ j, IsKernel B (h j)) (hsum : ∑ j,h j=g)
    (hN : ∀ j, normNat (h j)≤H0)
    (hprefix : ∀ j d, |dot (T d) (prefixVec h j)|≤(M:ℤ)) :
    normNat g≤H0*(2*M+1)^Fintype.card D := by
  have ht := cube_count _ (prefix_labels_injective B T g h hg hc hn hk hsum) M hprefix
  rw [← hsum]
  calc
    _ ≤ ∑ j,normNat (h j) := normNat_sum_le h
    _ ≤ ∑ _j : Fin t,H0 := Finset.sum_le_sum (fun j _ => hN j)
    _ = t*H0 := by simp
    _ ≤ _ := by nlinarith
theorem label_image_bound (c h : I → ℤ) (C H0 : ℕ)
    (hc : ∀ i, |c i|≤(C:ℤ)) (hh : normNat h≤H0) :
    |dot c h|≤(C:ℤ)*(H0:ℤ) := by
  unfold dot
  calc
    _ ≤ ∑ i, |c i*h i| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i,(C:ℤ)*|h i| := by
      apply Finset.sum_le_sum
      intro i _
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_right (hc i) (abs_nonneg _)
    _ = (C:ℤ)*(normNat h:ℤ) := by
      unfold normNat
      push_cast
      rw [Finset.mul_sum]
    _ ≤ _ := mul_le_mul_of_nonneg_left (by exact_mod_cast hh) (by positivity)
/-- The standard Steinitz rearrangement theorem, here exposed as a hypothesis,
    at the exact integer scale used by the augmentation bound. -/
def SteinitzAt (D : Type*) [Fintype D] (K : ℕ) : Prop :=
  ∀ (t : ℕ) (v : Fin t → D → ℤ), (∀ d, ∑ j,v j d=0) →
    (∀ j d, |v j d|≤(K:ℤ)) →
    ∃ e : Equiv.Perm (Fin t), ∀ k d,
      |∑ j ∈ prefixSet k,v (e j) d|≤((Fintype.card D*K:ℕ):ℤ)
theorem full_augmented_bound {D : Type*} [Fintype D] (B : L → I → ℤ) (T : D → I → ℤ)
    (C H0 : ℕ) (hbase : ∀ h, IsGraver B h → normNat h≤H0)
    (hT : ∀ d i, |T d i|≤(C:ℤ)) (hSteinitz : SteinitzAt D (C*H0))
    (g : I → ℤ) (hg : IsGraver (Sum.elim B T) g) :
    normNat g≤H0*(2*Fintype.card D*C*H0+1)^Fintype.card D := by
  have hgB : IsKernel B g := fun k => hg.2.1 (Sum.inl k)
  obtain ⟨l,hl,hmem⟩ := graver_decompose B g hgB
  let h : Fin l.length → I → ℤ := l.get
  have hvalid : ∀ j, IsGraver B (h j) ∧ Conforms (h j) g := fun j => hmem _ (List.get_mem l j)
  have hs : ∑ j,h j=g := by rw [← List.sum_ofFn]; simpa [h,List.ofFn_get] using hl
  let v : Fin l.length → D → ℤ := fun j d => dot (T d) (h j)
  have hv0 : ∀ d, ∑ j,v j d=0 := by
    intro d
    have he : submove h Finset.univ=g := by funext i; unfold submove; rw [← Finset.sum_apply,hs]
    unfold v
    rw [← dot_submove,he]
    exact hg.2.1 (Sum.inr d)
  have hvB : ∀ j d, |v j d|≤((C*H0:ℕ):ℤ) := by
    intro j d
    push_cast
    exact label_image_bound (T d) (h j) C H0 (hT d) (hbase _ (hvalid j).1)
  obtain ⟨e,he⟩ := hSteinitz l.length v hv0 hvB
  let hp : Fin l.length → I → ℤ := fun j => h (e j)
  have hsum : ∑ j,hp j=g := (Equiv.sum_comp e h).trans hs
  have hprefix : ∀ j d, |dot (T d) (prefixVec hp j)|≤((Fintype.card D*(C*H0):ℕ):ℤ) := by
    intro j d
    unfold prefixVec
    rw [dot_submove]
    exact he j d
  have hb := augmented_graver_bound B T g hp H0 (Fintype.card D*(C*H0)) hg
    (fun j => (hvalid (e j)).2) (fun j => (hvalid (e j)).1.1)
    (fun j => (hvalid (e j)).1.2.1) hsum (fun j => hbase _ (hvalid (e j)).1) hprefix
  convert hb using 2
  ring
theorem augmented_gap_window {D : Type*} [Fintype D] (B : L → I → ℤ) (T : D → I → ℤ)
    (b : Sum L D → ℤ) (lo hi x y c : I → ℤ) (C H0 K : ℕ)
    (hbase : ∀ h, IsGraver B h → normNat h≤H0)
    (hT : ∀ d i, |T d i|≤(C:ℤ)) (hSteinitz : SteinitzAt D (C*H0))
    (hx : Feasible (Sum.elim B T) b lo hi x) (hy : Feasible (Sum.elim B T) b lo hi y)
    (hopt : ∀ z, Feasible (Sum.elim B T) b lo hi z → dot c x≤dot c z)
    (hgap : dot c y-dot c x≤(K:ℤ)) :
    ∃ z, Feasible (Sum.elim B T) b lo hi z ∧ dot c z=dot c y ∧
      ∀ i, |z i-x i|≤(K:ℤ)*((H0*(2*Fintype.card D*C*H0+1)^Fintype.card D:ℕ):ℤ) := by
  exact unconditional_gap_given_graver_bound (Sum.elim B T) b lo hi x y c _ K hx hy
    (full_augmented_bound B T C H0 hbase hT hSteinitz) hopt hgap
end GraverCompression

#print axioms GraverCompression.dot_add
#print axioms GraverCompression.dot_submove
#print axioms GraverCompression.between_submove
#print axioms GraverCompression.submove_kernel
#print axioms GraverCompression.boxes_between
#print axioms GraverCompression.feasible_submove
#print axioms GraverCompression.single_feasible
#print axioms GraverCompression.cost_each_nonneg
#print axioms GraverCompression.positive_cost_sum
#print axioms GraverCompression.positive_count
#print axioms GraverCompression.coordinate_bound
#print axioms GraverCompression.exact_gap_compression
#print axioms GraverCompression.dot_cast
#print axioms GraverCompression.cast_feasible
#print axioms GraverCompression.feasible_of_cast
#print axioms GraverCompression.dot_neg
#print axioms GraverCompression.small_ray_between
#print axioms GraverCompression.l1_between_add
#print axioms GraverCompression.l1_pos
#print axioms GraverCompression.proximity_ray_lt_one
#print axioms GraverCompression.proximity_bound
#print axioms GraverCompression.conforms_refl
#print axioms GraverCompression.conforms_trans
#print axioms GraverCompression.conforms_sub
#print axioms GraverCompression.conforms_abs
#print axioms GraverCompression.conforms_norm_strict
#print axioms GraverCompression.kernel_sub
#print axioms GraverCompression.graver_decompose
#print axioms GraverCompression.graver_coordinate_from_norm
#print axioms GraverCompression.unconditional_gap_given_graver_bound
#print axioms GraverCompression.submove_conforms
#print axioms GraverCompression.submove_nonzero
#print axioms GraverCompression.proper_submove_ne
#print axioms GraverCompression.prefix_labels_injective
#print axioms GraverCompression.cube_count
#print axioms GraverCompression.normNat_sum_le
#print axioms GraverCompression.augmented_graver_bound
#print axioms GraverCompression.label_image_bound
#print axioms GraverCompression.full_augmented_bound
#print axioms GraverCompression.augmented_gap_window
