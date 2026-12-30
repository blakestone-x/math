import Mathlib.Tactic
namespace SimplexHilbert
open Real
variable {ι : Type*} [Fintype ι] [Nonempty ι]
noncomputable def hi (x : ι → ℝ) : ℝ :=
  (Finset.univ.image x).max' (Finset.univ_nonempty.image x)
noncomputable def lo (x : ι → ℝ) : ℝ :=
  (Finset.univ.image x).min' (Finset.univ_nonempty.image x)
noncomputable def osc (x : ι → ℝ) : ℝ := hi x - lo x
noncomputable def dist (p q : ι → ℝ) : ℝ := osc (fun i => q i - p i)
theorem le_hi (x : ι → ℝ) (i : ι) : x i ≤ hi x :=
  Finset.le_max' _ _ (Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩)
theorem lo_le (x : ι → ℝ) (i : ι) : lo x ≤ x i :=
  Finset.min'_le _ _ (Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩)
theorem hi_attain (x : ι → ℝ) : ∃ i, x i = hi x := by
  obtain ⟨i, _, hi⟩ := Finset.mem_image.mp (Finset.max'_mem (Finset.univ.image x) (Finset.univ_nonempty.image x))
  exact ⟨i, hi⟩
theorem lo_attain (x : ι → ℝ) : ∃ i, x i = lo x := by
  obtain ⟨i, _, hi⟩ := Finset.mem_image.mp (Finset.min'_mem (Finset.univ.image x) (Finset.univ_nonempty.image x))
  exact ⟨i, hi⟩
theorem osc_nonneg (x : ι → ℝ) : 0 ≤ osc x := by
  obtain ⟨i, h⟩ := hi_attain x
  have := lo_le x i
  unfold osc
  linarith
theorem osc_pair (x : ι → ℝ) (i j : ι) : x i - x j ≤ osc x := by
  have := le_hi x i
  have := lo_le x j
  unfold osc
  linarith
theorem osc_le_iff (x : ι → ℝ) (r : ℝ) : osc x ≤ r ↔ ∀ i j, x i - x j ≤ r := by
  constructor
  · intro h i j
    exact (osc_pair x i j).trans h
  · intro h
    obtain ⟨i, hi⟩ := hi_attain x
    obtain ⟨j, hj⟩ := lo_attain x
    have := h i j
    unfold osc
    linarith
theorem osc_translate (x : ι → ℝ) (c : ℝ) : osc (fun i => x i + c) = osc x := by
  apply le_antisymm
  · apply (osc_le_iff _ _).mpr
    intro i j
    have := osc_pair x i j
    linarith
  · apply (osc_le_iff _ _).mpr
    intro i j
    have := osc_pair (fun i => x i + c) i j
    simp only at this
    linarith
theorem osc_neg (x : ι → ℝ) : osc (fun i => -x i) = osc x := by
  apply le_antisymm
  · apply (osc_le_iff _ _).mpr
    intro i j
    have := osc_pair x j i
    linarith
  · apply (osc_le_iff _ _).mpr
    intro i j
    have := osc_pair (fun i => -x i) j i
    simp only at this
    linarith
theorem dist_symm (p q : ι → ℝ) : dist p q = dist q p := by
  unfold dist
  rw [← osc_neg (fun i => p i - q i)]
  congr 1
  funext i
  ring
theorem dist_triangle (p q r : ι → ℝ) : dist p r ≤ dist p q + dist q r := by
  unfold dist
  apply (osc_le_iff _ _).mpr
  intro i j
  have := osc_pair (fun i => q i - p i) i j
  have := osc_pair (fun i => r i - q i) i j
  simp only at *
  linarith
theorem dist_translate (p q : ι → ℝ) (a b : ℝ) :
    dist (fun i => p i + a) (fun i => q i + b) = dist p q := by
  unfold dist
  rw [← osc_translate (fun i => q i - p i) (b-a)]
  congr 1
  funext i
  ring
noncomputable def midShift (p q : ι → ℝ) : ℝ :=
  (hi (fun i => q i-p i) + lo (fun i => q i-p i))/2
noncomputable def mid (p q : ι → ℝ) : ι → ℝ :=
  fun i => Real.log (Real.exp (p i) + Real.exp (q i-midShift p q))
noncomputable def soft (t : ℝ) := Real.log (1 + Real.exp t)
theorem soft_mono : Monotone soft := by
  intro a b h
  unfold soft
  apply Real.log_le_log (by positivity)
  have := Real.exp_le_exp.mpr h
  linarith
theorem soft_strict : StrictMono soft := by
  intro a b h
  unfold soft
  apply Real.log_lt_log (by positivity)
  have := Real.exp_lt_exp.mpr h
  linarith
theorem soft_neg (t : ℝ) : soft t - soft (-t) = t := by
  unfold soft
  have h : (1 + Real.exp t) = Real.exp t * (1 + Real.exp (-t)) := by
    rw [Real.exp_neg]
    field_simp [ne_of_gt (Real.exp_pos t)]
    ring
  rw [h,Real.log_mul (ne_of_gt (Real.exp_pos t)) (by positivity),Real.log_exp]
  ring
theorem mid_sub_left (p q : ι → ℝ) (i : ι) :
    mid p q i - p i = soft (q i-p i-midShift p q) := by
  unfold mid soft
  have h : Real.exp (p i) + Real.exp (q i-midShift p q) =
    Real.exp (p i) * (1+Real.exp (q i-p i-midShift p q)) := by
    have he : p i + (q i-p i-midShift p q) = q i-midShift p q := by ring
    rw [mul_add,mul_one,← Real.exp_add, he]
  rw [h,Real.log_mul (ne_of_gt (Real.exp_pos _)) (by positivity),Real.log_exp]
  ring
theorem mid_sub_right (p q : ι → ℝ) (i : ι) :
    mid p q i - q i = soft (p i-q i+midShift p q) - midShift p q := by
  rw [show mid p q i - q i = (mid p q i - p i) - (q i-p i) by ring, mid_sub_left]
  have h := soft_neg (q i-p i-midShift p q)
  rw [show -(q i-p i-midShift p q)=p i-q i+midShift p q by ring] at h
  linarith
theorem osc_soft (x : ι → ℝ) : osc (fun i => soft (x i)) = soft (hi x) - soft (lo x) := by
  obtain ⟨i,hi⟩ := hi_attain x
  obtain ⟨j,hj⟩ := lo_attain x
  apply le_antisymm
  · apply (osc_le_iff _ _).mpr
    intro k l
    have := soft_mono (le_hi x k)
    have := soft_mono (lo_le x l)
    linarith
  · have := osc_pair (fun k => soft (x k)) i j
    simpa only [hi,hj] using this
theorem centered_hi_lo (p q : ι → ℝ) :
    hi (fun i => q i-p i-midShift p q) = dist p q/2 ∧
    lo (fun i => q i-p i-midShift p q) = -(dist p q/2) := by
  obtain ⟨i,hai⟩ := hi_attain (fun i => q i-p i)
  obtain ⟨j,hj⟩ := lo_attain (fun i => q i-p i)
  constructor
  · apply le_antisymm
    · obtain ⟨k,hk⟩ := hi_attain (fun i => q i-p i-midShift p q)
      have := le_hi (fun i => q i-p i) k
      unfold dist osc
      have hc : midShift p q = (hi (fun i => q i-p i) + lo (fun i => q i-p i))/2 := rfl
      linarith
    · have := le_hi (fun i => q i-p i-midShift p q) i
      simp only at this
      unfold dist osc
      have hc : midShift p q = (hi (fun i => q i-p i) + lo (fun i => q i-p i))/2 := rfl
      linarith
  · apply le_antisymm
    · have := lo_le (fun i => q i-p i-midShift p q) j
      simp only at this
      unfold dist osc
      have hc : midShift p q = (hi (fun i => q i-p i) + lo (fun i => q i-p i))/2 := rfl
      linarith
    · obtain ⟨k,hk⟩ := lo_attain (fun i => q i-p i-midShift p q)
      have := lo_le (fun i => q i-p i) k
      unfold dist osc
      have hc : midShift p q = (hi (fun i => q i-p i) + lo (fun i => q i-p i))/2 := rfl
      linarith
theorem centered_soft_osc (p q : ι → ℝ) :
    osc (fun i => soft (q i-p i-midShift p q)) = dist p q/2 := by
  rw [osc_soft, (centered_hi_lo p q).1, (centered_hi_lo p q).2, soft_neg]
theorem mid_exact (p q : ι → ℝ) :
    dist p (mid p q) = dist p q/2 ∧ dist (mid p q) q = dist p q/2 := by
  constructor
  · unfold dist
    rw [show (fun i => mid p q i-p i) = (fun i => soft (q i-p i-midShift p q)) by
      funext i; exact mid_sub_left p q i]
    exact centered_soft_osc p q
  · rw [dist_symm (mid p q) q]
    unfold dist
    rw [show (fun i => mid p q i-q i) = (fun i => soft (p i-q i+midShift p q)-midShift p q) by
      funext i; exact mid_sub_right p q i]
    rw [show (fun i => soft (p i-q i+midShift p q)-midShift p q) =
       (fun i => soft (p i-q i+midShift p q)+(-midShift p q)) by funext i; ring,
       osc_translate, osc_soft]
    have hh := (centered_hi_lo p q).1
    have hl := (centered_hi_lo p q).2
    obtain ⟨i, hii⟩ := hi_attain (fun i => q i-p i-midShift p q)
    obtain ⟨j, hj⟩ := lo_attain (fun i => q i-p i-midShift p q)
    have hu : hi (fun i => p i-q i+midShift p q) = dist p q/2 := by
      apply le_antisymm
      · obtain ⟨k,hk⟩ := hi_attain (fun i => p i-q i+midShift p q)
        have := lo_le (fun i => q i-p i-midShift p q) k
        linarith
      · have := le_hi (fun i => p i-q i+midShift p q) j
        linarith
    have hv : lo (fun i => p i-q i+midShift p q) = -(dist p q/2) := by
      apply le_antisymm
      · have := lo_le (fun i => p i-q i+midShift p q) i
        linarith
      · obtain ⟨k,hk⟩ := lo_attain (fun i => p i-q i+midShift p q)
        have := le_hi (fun i => q i-p i-midShift p q) k
        linarith
    rw [hu,hv,soft_neg]
    rfl
theorem hi_eq_of_max (x : ι → ℝ) (a : ι) (h : ∀ i, x i ≤ x a) : hi x = x a := by
  obtain ⟨k,hk⟩ := hi_attain x
  exact le_antisymm (hk ▸ h k) (le_hi x a)
theorem lo_eq_of_min (x : ι → ℝ) (a : ι) (h : ∀ i, x a ≤ x i) : lo x = x a := by
  obtain ⟨k,hk⟩ := lo_attain x
  exact le_antisymm (lo_le x a) (hk ▸ h k)
theorem mid_translate (p q h : ι → ℝ) :
    mid (fun i => p i+h i) (fun i => q i+h i) = fun i => mid p q i+h i := by
  have hs : midShift (fun i => p i+h i) (fun i => q i+h i) = midShift p q := by
    unfold midShift
    rw [show (fun i => q i+h i-(p i+h i)) = (fun i => q i-p i) by funext i; ring]
  funext i
  unfold mid
  rw [hs]
  have hr : q i+h i-midShift p q = (q i-midShift p q)+h i := by ring
  rw [hr, Real.exp_add, Real.exp_add, ← add_mul, Real.log_mul (by positivity) (by positivity), Real.log_exp]
theorem soft_increment_strict (r x y : ℝ) (hr : 0 < r) (hxy : x < y) :
    soft (x+r) - soft x < soft (y+r) - soft y := by
  have hx := Real.exp_lt_exp.mpr hxy
  have ht := Real.exp_lt_exp.mpr hr
  rw [Real.exp_zero] at ht
  have hproduct : 0 < (Real.exp y-Real.exp x)*(Real.exp r-1) :=
    mul_pos (sub_pos.mpr hx) (sub_pos.mpr ht)
  have hcross : (1+Real.exp x * Real.exp r)*(1+Real.exp y) <
    (1+Real.exp y*Real.exp r)*(1+Real.exp x) := by nlinarith
  have hh := Real.log_lt_log (show 0 < (1+Real.exp x * Real.exp r)*(1+Real.exp y) by positivity) hcross
  rw [Real.log_mul (by positivity) (by positivity),Real.log_mul (by positivity) (by positivity),
    ← Real.exp_add,← Real.exp_add] at hh
  unfold soft
  linarith
noncomputable def pushX [DecidableEq ι] (a c : ι) (r : ℝ) : ι → ℝ :=
  fun i => if i=a ∨ i=c then r else 0
noncomputable def pushY [DecidableEq ι] (a : ι) (r : ℝ) : ι → ℝ :=
  fun i => if i=a then r else 0
theorem push_osc [DecidableEq ι] (a b c : ι) (hba : b≠a) (hbc : b≠c)
    (r : ℝ) (hr : 0 ≤ r) :
    osc (pushX a c r) = r ∧ osc (pushY a r) = r := by
  constructor
  · unfold osc
    rw [hi_eq_of_max _ a (by intro i; simp [pushX]; split_ifs <;> linarith),
      lo_eq_of_min _ b (by intro i; simp [pushX,hba,hbc]; split_ifs <;> linarith)]
    simp [pushX,hba,hbc]
  · unfold osc
    rw [hi_eq_of_max _ a (by intro i; simp [pushY]; split_ifs <;> linarith),
      lo_eq_of_min _ b (by intro i; simp [pushY,hba]; split_ifs <;> linarith)]
    simp [pushY,hba]
theorem push_center [DecidableEq ι] (q : ι → ℝ) (a c : ι) (hac : a≠c)
    (s r : ℝ) (hr : 0 ≤ r) (ha : q a = s) (hc : q c = -s)
    (hb : ∀ i, -s ≤ q i ∧ q i ≤ s) :
    midShift (pushX a c r) (fun i => q i+pushY a r i) = -r/2 := by
  have hfun : (fun i => q i+pushY a r i-pushX a c r i) =
    fun i => if i=c then q i-r else q i := by
      funext i
      unfold pushX pushY
      split_ifs <;> simp_all
  unfold midShift
  rw [hfun,hi_eq_of_max _ a (by intro i; simp only [if_neg hac,ha]; split_ifs <;> linarith [(hb i).2]),
    lo_eq_of_min _ c (by intro i; simp [hc]; split_ifs <;> linarith [(hb i).1])]
  simp [hac, ha,hc]
  ring
theorem center_zero (q : ι → ℝ) (a c : ι) (s : ℝ)
    (ha : q a=s) (hc : q c= -s) (hb : ∀ i, -s≤q i ∧ q i≤s) :
    midShift (fun _ => 0) q = 0 := by
  unfold midShift
  simp only [sub_zero]
  rw [hi_eq_of_max q a (by intro i; linarith [(hb i).2]),
    lo_eq_of_min q c (by intro i; linarith [(hb i).1]),ha,hc]
  ring
theorem push_support [DecidableEq ι] (q : ι → ℝ) (a b c : ι)
    (hac : a≠c) (hba : b≠a) (hbc : b≠c)
    (s r : ℝ) (hr : 0 ≤ r) (ha : q a=s) (hc : q c= -s)
    (hb : ∀ i, -s≤q i ∧ q i≤s) :
    let m := mid (fun _ => 0) q
    let v := mid (pushX a c r) (fun i => q i+pushY a r i)
    (v a-m a)-(v b-m b) =
      r + (soft (s+r/2)-soft s) - (soft (q b+r/2)-soft (q b)) := by
  dsimp
  have h1 := mid_sub_left (pushX a c r) (fun i => q i+pushY a r i) a
  have h2 := mid_sub_left (pushX a c r) (fun i => q i+pushY a r i) b
  have h3 := mid_sub_left (fun _ => 0) q a
  have h4 := mid_sub_left (fun _ => 0) q b
  rw [push_center q a c hac s r hr ha hc hb] at h1 h2
  rw [center_zero q a c s ha hc hb] at h3 h4
  have ea : pushX a c r a = r := by simp [pushX]
  have eb : pushX a c r b = 0 := by simp [pushX,hba,hbc]
  have fa : pushY a r a = r := by simp [pushY]
  have fb : pushY a r b = 0 := by simp [pushY,hba]
  simp only [ea,fa,ha] at h1
  simp only [eb,fb,add_zero,sub_zero] at h2
  simp only [ha,sub_zero] at h3
  simp only [sub_zero] at h4
  rw [show s+r-r-(-r/2)=s+r/2 by ring] at h1
  rw [show q b-(-r/2)=q b+r/2 by ring] at h2
  linarith
theorem strict_boundary [DecidableEq ι] (q : ι → ℝ) (a b c : ι)
    (hac : a≠c) (hba : b≠a) (hbc : b≠c)
    (s r : ℝ) (hr : 0 < r) (ha : q a=s) (hc : q c= -s)
    (hb : ∀ i, -s≤q i ∧ q i≤s) (hsmall : q b<s) :
    r < dist (mid (fun _ => 0) q) (mid (pushX a c r) (fun i => q i+pushY a r i)) := by
  have hp := push_support q a b c hac hba hbc s r hr.le ha hc hb
  have hs := soft_increment_strict (r/2) (q b) s (by positivity) hsmall
  have ho := osc_pair (fun i => mid (pushX a c r) (fun i => q i+pushY a r i) i -
    mid (fun _ => 0) q i) a b
  unfold dist
  dsimp at hp ho
  linarith
@[fun_prop] theorem soft_continuous : Continuous soft := by
  unfold soft
  apply Continuous.log (by fun_prop)
  intro x; positivity
theorem strict_interior [DecidableEq ι] (q : ι → ℝ) (a b c : ι)
    (hac : a≠c) (hba : b≠a) (hbc : b≠c)
    (s R : ℝ) (hr : 0 < R) (ha : q a=s) (hc : q c= -s)
    (hb : ∀ i, -s≤q i ∧ q i≤s) (hsmall : q b<s) :
    ∃ r, 0<r ∧ r<R ∧
      osc (pushX a c r)=r ∧ osc (pushY a r)=r ∧
      R < dist (mid (fun _ => 0) q) (mid (pushX a c r) (fun i => q i+pushY a r i)) := by
  let f : ℝ → ℝ := fun r => r + (soft (s+r/2)-soft s) - (soft (q b+r/2)-soft (q b))
  have hf : Continuous f := by unfold f; fun_prop
  have hfR : R < f R := by
    have := soft_increment_strict (R/2) (q b) s (by positivity) hsmall
    dsimp [f]; linarith
  have he := ContinuousAt.eventually_lt (continuousAt_const (x:=R) (y:=R)) hf.continuousAt hfR
  obtain ⟨ε,hε,hball⟩ := Metric.mem_nhds_iff.mp he
  let δ := min (R/2) (ε/2)
  let r := R-δ
  have hd : 0<δ := lt_min (by positivity) (by positivity)
  have hdR : δ ≤ R/2 := min_le_left _ _
  have hdε : δ ≤ ε/2 := min_le_right _ _
  have hrr : 0<r := by dsimp [r]; linarith
  have hlt : r<R := by dsimp [r]; linarith
  have hmem : r ∈ Metric.ball R ε := by
    rw [Metric.mem_ball,Real.dist_eq]
    rw [abs_of_neg (sub_neg.mpr hlt)]
    dsimp [r]; linarith
  have hfr : R < f r := hball hmem
  obtain ⟨hx,hy⟩ := push_osc a b c hba hbc r hrr.le
  refine ⟨r,hrr,hlt,hx,hy,?_⟩
  have hp := push_support q a b c hac hba hbc s r hrr.le ha hc hb
  have ho := osc_pair (fun i => mid (pushX a c r) (fun i => q i+pushY a r i) i -
    mid (fun _ => 0) q i) a b
  unfold dist
  dsimp [f] at hfr
  dsimp at hp ho
  linarith
theorem hi_translate (x : ι → ℝ) (c : ℝ) :
    hi (fun i => x i+c)=hi x+c := by
  obtain ⟨a,ha⟩ := hi_attain x
  rw [hi_eq_of_max _ a (by intro i; linarith [le_hi x i])]
  linarith
theorem lo_translate (x : ι → ℝ) (c : ℝ) :
    lo (fun i => x i+c)=lo x+c := by
  obtain ⟨a,ha⟩ := lo_attain x
  rw [lo_eq_of_min _ a (by intro i; linarith [lo_le x i])]
  linarith
theorem midShift_translate (p q : ι → ℝ) (a b : ℝ) :
    midShift (fun i => p i+a) (fun i => q i+b) = midShift p q+b-a := by
  unfold midShift
  rw [show (fun i => q i+b-(p i+a)) = (fun i => (q i-p i)+(b-a)) by funext i; ring,
    hi_translate,lo_translate]
  ring
theorem mid_constants (p q : ι → ℝ) (a b : ℝ) :
    mid (fun i => p i+a) (fun i => q i+b) = fun i => mid p q i+a := by
  funext i
  unfold mid
  rw [midShift_translate]
  rw [show q i+b-(midShift p q+b-a)=q i-midShift p q+a by ring]
  rw [Real.exp_add,Real.exp_add,← add_mul,Real.log_mul (by positivity) (by positivity),Real.log_exp]
theorem midShift_swap (p q : ι → ℝ) : midShift q p = -midShift p q := by
  obtain ⟨a,ha⟩ := hi_attain (fun i => q i-p i)
  obtain ⟨c,hc⟩ := lo_attain (fun i => q i-p i)
  have hhi : hi (fun i => p i-q i) = -(lo (fun i => q i-p i)) := by
    rw [hi_eq_of_max _ c (by intro i; have := lo_le (fun i => q i-p i) i; linarith)]
    linarith
  have hlo : lo (fun i => p i-q i) = -(hi (fun i => q i-p i)) := by
    rw [lo_eq_of_min _ a (by intro i; have := le_hi (fun i => q i-p i) i; linarith)]
    linarith
  unfold midShift
  rw [hhi,hlo]
  ring
theorem mid_swap (p q : ι → ℝ) :
    mid q p = fun i => mid p q i+midShift p q := by
  funext i
  unfold mid
  rw [midShift_swap, sub_neg_eq_add]
  have h : Real.exp (q i)+Real.exp (p i+midShift p q) =
    (Real.exp (p i)+Real.exp (q i-midShift p q))*Real.exp (midShift p q) := by
    rw [add_mul,← Real.exp_add,← Real.exp_add]
    rw [show q i-midShift p q+midShift p q=q i by ring]
    ring
  rw [h,Real.log_mul (by positivity) (by positivity),Real.log_exp]
theorem dist_mid_swap (p q u v : ι → ℝ) :
    dist (mid p q) (mid u v) = dist (mid q p) (mid v u) := by
  rw [mid_swap p q,mid_swap u v,dist_translate]
theorem center_pair (p q : ι → ℝ) :
    let t := fun i => q i-p i-midShift p q
    let s := dist p q/2
    hi t=s ∧ lo t= -s :=
  centered_hi_lo p q
theorem normalize_dist (p q u v : ι → ℝ) :
    let c := midShift p q
    let t := fun i => q i-p i-c
    dist (mid p q) (mid (fun i => p i+u i) (fun i => q i+v i)) =
      dist (mid (fun _ => 0) t) (mid u (fun i => t i+v i)) := by
  dsimp
  let c := midShift p q
  let t := fun i => q i-p i-c
  have hp : p = (fun i => 0+p i) := by funext i; ring
  have hq : q = fun i => t i+p i+c := by funext i; dsimp [t]; ring
  have h1 : mid p q = fun i => mid (fun _ => 0) t i+p i := by
    conv_lhs => rw [hp,hq]
    have hq' : (fun i => t i+(0+p i)+c) = (fun i => t i+p i+c) := by funext i; ring
    rw [← hq']
    simpa only [add_zero,zero_add] using (mid_constants (fun i => (0:ℝ)+p i) (fun i => t i+p i) 0 c).trans
      (by simpa only [zero_add,add_zero] using congrArg (fun f : ι → ℝ => fun i => f i+0) (mid_translate (fun _ => 0) t p))
  -- simpler translation identity below
  have h2 : mid (fun i => p i+u i) (fun i => q i+v i) =
      fun i => mid u (fun i => t i+v i) i+p i := by
    rw [show (fun i => p i+u i) = (fun i => (u i+p i)+0) by funext i; ring,
      show (fun i => q i+v i) = (fun i => (t i+v i+p i)+c) by funext i; dsimp [t]; ring,
      mid_constants,mid_translate]
    simp
  rw [h1,h2]
  unfold dist
  congr 1
  funext i
  ring
theorem dist_add (p u : ι → ℝ) : dist p (fun i => p i+u i) = osc u := by
  unfold dist
  congr 1
  funext i
  ring
theorem strict_normalized_pair [DecidableEq ι] (q : ι → ℝ) (s R : ℝ)
    (hs : 0<s) (hr : 0<R) (hhi : hi q=s) (hlo : lo q= -s)
    (hdim : 2 < Fintype.card ι) :
    (∃ u v, osc u<R ∧ osc v<R ∧
      R < dist (mid (fun _ => 0) q) (mid u (fun i => q i+v i))) ∨
    (∃ u v, osc u<R ∧ osc v<R ∧
      R < dist (mid (fun _ => 0) (fun i => -q i)) (mid u (fun i => -q i+v i))) := by
  obtain ⟨a,ha⟩ := hi_attain q
  obtain ⟨c,hc⟩ := lo_attain q
  have hac : a≠c := by intro h; rw [h] at ha; linarith
  obtain ⟨b,_,hb⟩ := Finset.exists_mem_notMem_of_card_lt_card
    (s:=({a,c}:Finset ι)) (t:=Finset.univ) (by simpa [hac] using hdim)
  have hba : b≠a := by intro h; apply hb; simp [h]
  have hbc : b≠c := by intro h; apply hb; simp [h]
  have hbnd : ∀ i, -s≤ q i ∧ q i≤s := by intro i; exact ⟨hlo ▸ lo_le q i,hhi ▸ le_hi q i⟩
  have hqa : q a=s := ha.trans hhi
  have hqc : q c= -s := hc.trans hlo
  by_cases h : q b<s
  · left
    obtain ⟨r,_,hlt,hx,hy,hout⟩ := strict_interior q a b c hac hba hbc s R hr hqa hqc hbnd h
    exact ⟨pushX a c r,pushY a r,by rwa [hx],by rwa [hy],hout⟩
  · right
    have hqb : q b=s := le_antisymm (hbnd b).2 (le_of_not_gt h)
    have hbnd' : ∀ i, -s≤ -q i ∧ -q i≤s := by intro i; obtain ⟨hl,hu⟩ := hbnd i; constructor <;> linarith
    obtain ⟨r,_,hlt,hx,hy,hout⟩ := strict_interior (fun i => -q i) c b a hac.symm hbc hba s R hr
      (by linarith) (by linarith) hbnd' (by linarith)
    exact ⟨pushX c a r,pushY c r,by rwa [hx],by rwa [hy],hout⟩
theorem strict_all_centers [DecidableEq ι] (p q : ι → ℝ) (R : ℝ)
    (hpq : 0 < dist p q) (hR : 0<R) (hdim : 2 < Fintype.card ι) :
    ∃ x y, dist p x < R ∧ dist q y < R ∧ R < dist (mid p q) (mid x y) := by
  let t := fun i => q i-p i-midShift p q
  let s := dist p q/2
  obtain ⟨hh,hl⟩ := centered_hi_lo p q
  rcases strict_normalized_pair t s R (by dsimp [s]; positivity) hR hh hl hdim with
    ⟨u,v,hu,hv,hout⟩ | ⟨u,v,hu,hv,hout⟩
  · refine ⟨fun i => p i+u i,fun i => q i+v i, ?_,?_,?_⟩
    · rwa [dist_add]
    · rwa [dist_add]
    · rwa [normalize_dist]
  · refine ⟨fun i => p i+v i,fun i => q i+u i,?_,?_,?_⟩
    · rwa [dist_add]
    · rwa [dist_add]
    · rw [dist_mid_swap,normalize_dist,midShift_swap]
      have ht : (fun i => p i-q i-(-midShift p q)) = fun i => -t i := by funext i; dsimp [t]; ring
      rwa [ht]
theorem central_ball_in_mid_image (p q z : ι → ℝ) (R : ℝ)
    (h : dist (mid p q) z < R) :
    ∃ x y, dist p x<R ∧ dist q y<R ∧ mid x y=z := by
  let u := fun i => z i-mid p q i
  refine ⟨fun i => p i+u i,fun i => q i+u i,?_,?_,?_⟩
  · rw [dist_add]; exact h
  · rw [dist_add]; exact h
  · rw [mid_translate]
    funext i
    dsimp [u]
    ring
theorem dist_zero_iff (p q : ι → ℝ) :
    dist p q=0 ↔ ∃ a, q=fun i => p i+a := by
  constructor
  · intro h
    refine ⟨hi (fun i => q i-p i),?_⟩
    funext i
    have h1 := le_hi (fun i => q i-p i) i
    have h2 := lo_le (fun i => q i-p i) i
    unfold dist osc at h
    linarith
  · rintro ⟨a,rfl⟩
    rw [dist_add]
    apply le_antisymm _ (osc_nonneg _)
    apply (osc_le_iff _ _).mpr
    intro i j
    simp
theorem mid_same (p : ι → ℝ) : mid p p=fun i => p i+Real.log 2 := by
  have h : midShift p p=0 := by
    unfold midShift
    rw [show (fun i => p i-p i) = (fun _ : ι => (0:ℝ)) by funext i; ring]
    obtain ⟨i,hi⟩ := hi_attain (fun _ : ι => (0:ℝ))
    obtain ⟨j,hj⟩ := lo_attain (fun _ : ι => (0:ℝ))
    linarith
  funext i
  unfold mid
  rw [h,sub_zero,show Real.exp (p i)+Real.exp (p i)=Real.exp (p i)*2 by ring,
      Real.log_mul (by positivity) (by norm_num),Real.log_exp]
theorem mid_same_ball (p x y : ι → ℝ) (R : ℝ)
    (hx : dist p x ≤ R) (hy : dist p y ≤ R) :
    dist p (mid x y) ≤ R := by
  unfold dist at *
  apply (osc_le_iff _ _).mpr
  intro i j
  have hxij := (osc_le_iff _ _).mp hx i j
  have hyij := (osc_le_iff _ _).mp hy i j
  have ex : Real.exp (x i) ≤ Real.exp (R+p i-p j)*Real.exp (x j) := by
    rw [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    linarith
  have ey : Real.exp (y i-midShift x y) ≤ Real.exp (R+p i-p j)*Real.exp (y j-midShift x y) := by
    rw [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    linarith
  have es : Real.exp (x i)+Real.exp (y i-midShift x y) ≤
    Real.exp (R+p i-p j)*(Real.exp (x j)+Real.exp (y j-midShift x y)) := by
    rw [mul_add]
    linarith
  have hl := Real.log_le_log (show 0<Real.exp (x i)+Real.exp (y i-midShift x y) by positivity) es
  rw [Real.log_mul (by positivity) (by positivity),Real.log_exp] at hl
  unfold mid
  linarith
theorem same_center_open_ball (p q x y : ι → ℝ) (R : ℝ)
    (hpq : dist p q=0) (hx : dist p x<R) (hy : dist q y<R) :
    dist (mid p q) (mid x y)<R := by
  obtain ⟨a,ha⟩ := (dist_zero_iff p q).mp hpq
  subst q
  have hm := mid_constants p p 0 a
  simp only [add_zero] at hm
  rw [hm,mid_same]
  rw [show mid x y = (fun i => mid x y i+0) by funext i; ring,dist_translate]
  rw [show y = (fun i => y i+0) by funext i; ring,dist_translate] at hy
  exact (mid_same_ball p x y (max (dist p x) (dist p y)) (le_max_left _ _) (le_max_right _ _)).trans_lt
    (max_lt hx hy)
theorem open_patch [DecidableEq ι] (p q : ι → ℝ) (R : ℝ)
    (hpq : 0<dist p q) (hR : 0<R) (hdim : 2<Fintype.card ι) :
    ∃ (z : ι → ℝ) (ε : ℝ), 0<ε ∧ ∀ h : ι → ℝ, osc h<ε →
      R < dist (mid p q) (fun i => z i+h i) ∧
      ∃ x y, dist p x<R ∧ dist q y<R ∧ mid x y=(fun i => z i+h i) := by
  obtain ⟨x,y,hx,hy,hout⟩ := strict_all_centers p q R hpq hR hdim
  let ε := min (R-dist p x) (min (R-dist q y) (dist (mid p q) (mid x y)-R))
  have he : 0<ε := lt_min (sub_pos.mpr hx) (lt_min (sub_pos.mpr hy) (sub_pos.mpr hout))
  refine ⟨mid x y,ε,he,?_⟩
  intro h hh
  have h1 : ε≤R-dist p x := min_le_left _ _
  have h2 : ε≤R-dist q y := (min_le_right _ _).trans (min_le_left _ _)
  have h3 : ε≤dist (mid p q) (mid x y)-R := (min_le_right _ _).trans (min_le_right _ _)
  have htri := dist_triangle (mid p q) (fun i => mid x y i+h i) (mid x y)
  rw [dist_symm (fun i => mid x y i+h i) (mid x y),dist_add] at htri
  constructor
  · linarith
  · refine ⟨fun i => x i+h i,fun i => y i+h i,?_,?_,mid_translate x y h⟩
    · have ht := dist_triangle p x (fun i => x i+h i)
      rw [dist_add] at ht
      linarith
    · have ht := dist_triangle q y (fun i => y i+h i)
      rw [dist_add] at ht
      linarith
end SimplexHilbert

#print axioms SimplexHilbert.le_hi
#print axioms SimplexHilbert.lo_le
#print axioms SimplexHilbert.hi_attain
#print axioms SimplexHilbert.lo_attain
#print axioms SimplexHilbert.osc_nonneg
#print axioms SimplexHilbert.osc_pair
#print axioms SimplexHilbert.osc_le_iff
#print axioms SimplexHilbert.osc_translate
#print axioms SimplexHilbert.osc_neg
#print axioms SimplexHilbert.dist_symm
#print axioms SimplexHilbert.dist_triangle
#print axioms SimplexHilbert.dist_translate
#print axioms SimplexHilbert.soft_mono
#print axioms SimplexHilbert.soft_strict
#print axioms SimplexHilbert.soft_neg
#print axioms SimplexHilbert.mid_sub_left
#print axioms SimplexHilbert.mid_sub_right
#print axioms SimplexHilbert.osc_soft
#print axioms SimplexHilbert.centered_hi_lo
#print axioms SimplexHilbert.centered_soft_osc
#print axioms SimplexHilbert.mid_exact
#print axioms SimplexHilbert.hi_eq_of_max
#print axioms SimplexHilbert.lo_eq_of_min
#print axioms SimplexHilbert.mid_translate
#print axioms SimplexHilbert.soft_increment_strict
#print axioms SimplexHilbert.push_osc
#print axioms SimplexHilbert.push_center
#print axioms SimplexHilbert.center_zero
#print axioms SimplexHilbert.push_support
#print axioms SimplexHilbert.strict_boundary
#print axioms SimplexHilbert.soft_continuous
#print axioms SimplexHilbert.strict_interior
#print axioms SimplexHilbert.hi_translate
#print axioms SimplexHilbert.lo_translate
#print axioms SimplexHilbert.midShift_translate
#print axioms SimplexHilbert.mid_constants
#print axioms SimplexHilbert.midShift_swap
#print axioms SimplexHilbert.mid_swap
#print axioms SimplexHilbert.dist_mid_swap
#print axioms SimplexHilbert.center_pair
#print axioms SimplexHilbert.normalize_dist
#print axioms SimplexHilbert.dist_add
#print axioms SimplexHilbert.strict_normalized_pair
#print axioms SimplexHilbert.strict_all_centers
#print axioms SimplexHilbert.central_ball_in_mid_image
#print axioms SimplexHilbert.dist_zero_iff
#print axioms SimplexHilbert.mid_same
#print axioms SimplexHilbert.mid_same_ball
#print axioms SimplexHilbert.same_center_open_ball
#print axioms SimplexHilbert.open_patch
