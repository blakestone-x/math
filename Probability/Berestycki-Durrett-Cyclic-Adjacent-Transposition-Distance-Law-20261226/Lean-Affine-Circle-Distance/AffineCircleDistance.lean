import Mathlib.Data.Int.Interval
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

open Finset
open scoped BigOperators

namespace AffineCircleDistance

noncomputable section

/-- An affine residue-pair inversion: initial ordered difference h+kn,
final one h+dj-di+kn. Every integer translate k is an orbit representative. -/
def crossing (n h di dj k : ℤ) : Prop :=
  (h+k*n<0) ≠ (h+dj-di+k*n<0)

def winding (n h di dj : ℤ) : ℤ := (h+dj-di)/n

theorem sign_reduce (n y k : ℤ) (hn : 0<n) :
    y+k*n<0 ↔ y/n+k<0 := by
  have h0 := Int.emod_nonneg y (ne_of_gt hn)
  have h1 := Int.emod_lt_of_pos y hn
  have h2 := Int.mul_ediv_add_emod y n
  have he : y+k*n = (y/n+k)*n+y%n := by nlinarith
  rw [he]
  constructor
  · intro hh
    by_contra! h
    nlinarith [mul_nonneg h hn.le]
  · intro hh
    have h : y/n+k≤-1 := by omega
    nlinarith [mul_nonneg (by omega : 0≤-(y/n+k)-1) hn.le]

theorem crossing_iff (n h di dj k : ℤ) (hn : 0<n) (hh0 : 0≤h) (hh1 : h<n) :
    crossing n h di dj k ↔
      k ∈ Ico (min 0 (-winding n h di dj)) (max 0 (-winding n h di dj)) := by
  have hz : h/n=0 := Int.ediv_eq_zero_of_lt_abs hh0 (by rwa [abs_of_pos hn])
  unfold crossing winding
  rw [sign_reduce n h k hn, hz, zero_add, sign_reduce n (h+dj-di) k hn]
  simp only [mem_Ico, min_le_iff, lt_max_iff]
  by_cases ha : k<0 <;> by_cases hb : (h+dj-di)/n+k<0 <;> simp [ha,hb] <;> omega

def crossOrbits (n h di dj : ℤ) : Finset ℤ :=
  Ico (min 0 (-winding n h di dj)) (max 0 (-winding n h di dj))

theorem crossOrbits_exact (n h di dj : ℤ) :
    (crossOrbits n h di dj).card = (winding n h di dj).natAbs := by
  unfold crossOrbits
  rw [Int.card_Ico]
  by_cases hs : 0≤winding n h di dj
  · rw [min_eq_right (by omega : -winding n h di dj ≤0), max_eq_left (by omega : -winding n h di dj ≤0)]
    omega
  · rw [min_eq_left (by omega : 0≤-winding n h di dj), max_eq_right (by omega : 0≤-winding n h di dj)]
    omega

/-- Net crossing count changes exactly by the shift difference when
changing affine displacement lifts by whole turns. -/
theorem winding_shift (n h di dj li lj : ℤ) (hn : 0<n) :
    winding n h (di+n*li) (dj+n*lj) = winding n h di dj + (lj-li) := by
  unfold winding
  rw [show h+(dj+n*lj)-(di+n*li) = n*(lj-li)+(h+dj-di) by ring,
    Int.add_ediv_of_dvd_left (by exact dvd_mul_right n (lj-li)),
    Int.mul_ediv_cancel_left _ (ne_of_gt hn)]
  ring

/-- Coordinate range at most one turn implies at most one inversion orbit
for that pair, as required in the Jerrum displacement criterion. -/
theorem winding_at_most_one (n h di dj : ℤ) (hn : 0<n)
    (hh0 : 0<h) (hh1 : h<n)
    (hlo : -n≤dj-di) (hhi : dj-di≤n) :
    (winding n h di dj).natAbs≤1 := by
  let y := h+dj-di
  have hlo' : -n<y := by dsimp [y]; omega
  have hhi' : y<2*n := by dsimp [y]; omega
  have he := Int.mul_ediv_add_emod y n
  have h0 := Int.emod_nonneg y (ne_of_gt hn)
  have h1 := Int.emod_lt_of_pos y hn
  have ha : -1≤y/n := by
    by_contra! hh
    have hh' : y/n≤-2 := by omega
    nlinarith [mul_nonneg (by omega : 0≤-(y/n)-2) hn.le]
  have hb : y/n≤1 := by
    by_contra! hh
    have hh' : 2≤y/n := by omega
    nlinarith [mul_nonneg (by omega : 0≤y/n-2) hn.le]
  change (y/n).natAbs≤1
  omega

/-- Exact reverse oriented-pair winding when final residues are distinct.
No cancellation may be assumed in the excluded integral case. -/
theorem reverse_winding (n h di dj : ℤ) (hn : 0<n)
    (hntie : (h+dj-di)%n ≠ 0) :
    winding n (n-h) dj di = -winding n h di dj := by
  let y := h+dj-di
  have h0 := Int.emod_nonneg y (ne_of_gt hn)
  have h1 := Int.emod_lt_of_pos y hn
  have hp : 0<y%n := by exact lt_of_le_of_ne h0 (Ne.symm hntie)
  have he := Int.mul_ediv_add_emod y n
  have hmod : 0≤n-y%n ∧ n-y%n<n := by omega
  have hz : (n-y%n)/n=0 := Int.ediv_eq_zero_of_lt_abs hmod.1 (by rw [abs_of_pos hn]; exact hmod.2)
  unfold winding
  change (n-h+di-dj)/n = -((h+dj-di)/n)
  have he' : n-h+di-dj = n*(-(y/n))+(n-y%n) := by dsimp [y] at *; nlinarith
  rw [he', Int.add_ediv_of_dvd_left (dvd_mul_right n _), Int.mul_ediv_cancel_left _ (ne_of_gt hn), hz, add_zero]


/-- Actual cyclic gap cost from the affine crossing formula. -/
def gapCost (n h : ℕ) (delta : ℤ) : ℕ :=
  (winding n h 0 delta).natAbs

theorem positive_gap (n h m : ℕ) (hn : 0<n) (hh : h<n) (hm : m<n) :
    gapCost n h m = if n≤h+m then 1 else 0 := by
  unfold gapCost winding
  simp only [sub_zero]
  by_cases he : n≤h+m
  · rw [if_pos he]
    have h0 : 0≤(h:ℤ)+m-n := by omega
    have h1 : (h:ℤ)+m-n<n := by omega
    have hz : ((h:ℤ)+m-n)/n=0 := Int.ediv_eq_zero_of_lt_abs h0 (by rwa [abs_of_pos (by omega : 0<(n:ℤ))])
    rw [show (h:ℤ)+m=n+((h:ℤ)+m-n) by ring,
      Int.add_ediv_of_dvd_left (dvd_refl (n:ℤ)),
      Int.ediv_self (by omega : (n:ℤ)≠0), hz, add_zero]
    rfl
  · rw [if_neg he]
    have h0 : 0≤(h:ℤ)+m := by omega
    have h1 : (h:ℤ)+m<n := by omega
    rw [Int.ediv_eq_zero_of_lt_abs h0 (by rwa [abs_of_pos (by omega : 0<(n:ℤ))])]
    rfl

theorem negative_gap (n h m : ℕ) (hn : 0<n) (hh : h<n) (hm : m<n) :
    gapCost n h (-(m:ℤ)) = if h<m then 1 else 0 := by
  unfold gapCost winding
  simp only [sub_zero]
  by_cases he : h<m
  · rw [if_pos he]
    have h0 : 0≤(h:ℤ)-m+n := by omega
    have h1 : (h:ℤ)-m+n<n := by omega
    have hz : ((h:ℤ)-m+n)/n=0 := Int.ediv_eq_zero_of_lt_abs h0 (by rwa [abs_of_pos (by omega : 0<(n:ℤ))])
    rw [show (h:ℤ)+ -(m:ℤ)=(-n)+((h:ℤ)-m+n) by ring,
      Int.add_ediv_of_dvd_left (by exact dvd_neg.mpr (dvd_refl (n:ℤ)))]
    have hd : (-(n:ℤ))/n = -1 := by
      rw [show -(n:ℤ)=(n:ℤ)*(-1) by ring, Int.mul_ediv_cancel_left _ (by omega)]
    rw [hd,hz,add_zero]
    rfl
  · rw [if_neg he]
    have h0 : 0≤(h:ℤ)+ -(m:ℤ) := by omega
    rw [Int.ediv_eq_zero_of_lt_abs h0 (by
      rw [abs_of_pos (by omega : 0<(n:ℤ))]
      omega)]
    rfl


theorem sum_index_real (n : ℕ) :
    (∑ j ∈ range n, (j:ℝ)) = (n:ℝ)*((n:ℝ)-1)/2 := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ,ih]; push_cast; ring

theorem interval_gap_weights (n a b : ℕ) (hab : a≤b) :
    (∑ h ∈ Ico a b, ((n:ℝ)-h)) =
      ((b:ℝ)-a)*n - ((b:ℝ)*((b:ℝ)-1)-(a:ℝ)*((a:ℝ)-1))/2 := by
  rw [sum_sub_distrib, sum_const, nsmul_eq_mul, Nat.card_Ico, Nat.cast_sub hab,
    sum_Ico_eq_sub _ hab, sum_index_real, sum_index_real]
  ring

/-- Finite-grid exact ordered-pair weight: gap h occurs n-h times. This is
the actual affine winding kernel before integration. Includes discrete ties. -/
def weightedGap (n m : ℕ) : ℝ :=
  ∑ h ∈ Ico 1 n, ((n:ℝ)-h) *
    ((gapCost n h m : ℝ)+(gapCost n h (-(m:ℤ)) : ℝ))

theorem weightedGap_exact (n m : ℕ) (hm0 : 0<m) (hm1 : m<n) :
    weightedGap n m = ((m:ℝ)-1)*n+m := by
  have hn : 0<n := by omega
  unfold weightedGap
  have he : (∑ h ∈ Ico 1 n, ((n:ℝ)-h) *
      ((gapCost n h m : ℝ)+(gapCost n h (-(m:ℤ)) : ℝ))) =
      (∑ h ∈ Ico 1 n, if n≤h+m then (n:ℝ)-h else 0) +
      (∑ h ∈ Ico 1 n, if h<m then (n:ℝ)-h else 0) := by
    rw [← sum_add_distrib]
    apply sum_congr rfl
    intro h hh
    rw [positive_gap n h m hn (mem_Ico.mp hh).2 hm1,
      negative_gap n h m hn (mem_Ico.mp hh).2 hm1]
    split_ifs <;> simp [mul_add]
  rw [he, ← sum_filter, ← sum_filter]
  have hf1 : (Ico 1 n).filter (fun h => n≤h+m) = Ico (n-m) n := by
    ext h
    simp
    omega
  have hf2 : (Ico 1 n).filter (fun h => h<m) = Ico 1 m := by
    ext h
    simp
    omega
  rw [hf1,hf2,interval_gap_weights n (n-m) n (by omega),
    interval_gap_weights n 1 m (by omega), Nat.cast_sub (by omega : m≤n)]
  norm_num
  ring

theorem weightedGap_zero (n : ℕ) (hn : 0<n) : weightedGap n 0 = 0 := by
  unfold weightedGap
  apply sum_eq_zero
  intro h hh
  have hlt := (mem_Ico.mp hh).2
  rw [positive_gap n h 0 hn hlt hn, negative_gap n h 0 hn hlt hn]
  simp [not_le_of_gt hlt]

/-- The discrete weighted symmetrized winding kernel differs from the
continuum half-absolute displacement by at most 1/(2n); the exact
finite formula tracks lattice ties instead of dropping them. -/
theorem normalized_weightedGap (n m : ℕ) (hn : 0<n) (hm : m<n) :
    |weightedGap n m / (2*(n:ℝ)^2) - (m:ℝ)/(2*(n:ℝ))| ≤ 1/(2*(n:ℝ)) := by
  have hnR : 0<(n:ℝ) := by exact_mod_cast hn
  by_cases hz : m=0
  · subst m
    rw [weightedGap_zero n hn]
    simp
  · rw [weightedGap_exact n m (Nat.pos_of_ne_zero hz) hm]
    have hh : 0≤(m:ℝ) := by positivity
    have hmR : (m:ℝ)<n := by exact_mod_cast hm
    have he : ((m:ℝ)-1)*n+m = (m:ℝ)*n - ((n:ℝ)-m) := by ring
    rw [he]
    have hnorm : ((m:ℝ)*n-((n:ℝ)-m))/(2*(n:ℝ)^2) - (m:ℝ)/(2*(n:ℝ)) =
        -((n:ℝ)-m)/(2*(n:ℝ)^2) := by
      field_simp
      ring
    have hp : 0≤((n:ℝ)-m)/(2*(n:ℝ)^2) := div_nonneg (sub_nonneg.mpr hmR.le) (by positivity)
    rw [hnorm, neg_div, abs_neg, abs_of_nonneg hp]
    apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
    nlinarith [mul_nonneg hh hnR.le]


/-- Exact crossing-orbit length on one fundamental residue interval. -/
def affineLength (k : ℕ) (d : ℕ → ℤ) : ℝ :=
  ∑ i ∈ range (k+1), ∑ j ∈ range (k+1),
    if i<j then ((winding (k+1) ((j:ℤ)-i) (d i) (d j)).natAbs:ℝ) else 0

theorem winding_shift_bound (n h di dj li lj : ℤ) (hn : 0<n) :
    ((winding n h (di+n*li) (dj+n*lj)).natAbs:ℝ) ≤
      ((winding n h di dj).natAbs:ℝ)+(li.natAbs:ℝ)+lj.natAbs := by
  rw [winding_shift n h di dj li lj hn]
  have h1 := Int.natAbs_add_le (winding n h di dj) (lj-li)
  have h2 := Int.natAbs_sub_le lj li
  exact_mod_cast (by omega : (winding n h di dj+(lj-li)).natAbs ≤ (winding n h di dj).natAbs+li.natAbs+lj.natAbs)

theorem pair_weight_sum (k : ℕ) (A : ℕ → ℝ) :
    (∑ i ∈ range (k+1), ∑ j ∈ range (k+1), if i<j then A i + A j else 0) =
      (k:ℝ)*∑ i ∈ range (k+1), A i := by
  classical
  have hsplit : ∀ i j : ℕ, (if i<j then A i+A j else 0) =
      (if i<j then A i else 0)+(if i<j then A j else 0) := by
    intro i j
    split_ifs <;> simp
  have hl : ∀ i ∈ range (k+1), (∑ j ∈ range (k+1), if i<j then A i else 0) =
      ((k:ℝ)-i)*A i := by
    intro i hi
    have hi' : i≤k := by simpa using hi
    rw [← sum_filter]
    have hf : (range (k+1)).filter (fun j => i<j) = Ico (i+1) (k+1) := by
      ext j
      simp
      omega
    rw [hf]
    simp only [sum_const,nsmul_eq_mul,Nat.card_Ico]
    rw [show k+1-(i+1)=k-i by omega,Nat.cast_sub hi']
  have hr : ∀ j ∈ range (k+1), (∑ i ∈ range (k+1), if i<j then A j else 0) =
      (j:ℝ)*A j := by
    intro j hj
    have hj' : j≤k := by simpa using hj
    rw [← sum_filter]
    have hf : (range (k+1)).filter (fun i => i<j) = range j := by
      ext i
      simp
      omega
    rw [hf]
    simp
  simp_rw [hsplit,sum_add_distrib]
  rw [sum_comm (s:=range (k+1)) (t:=range (k+1)) (f:=fun i j=>if i<j then A j else 0)]
  rw [← sum_add_distrib,mul_sum]
  apply sum_congr rfl
  intro j hj
  rw [hl j hj,hr j hj]
  ring

theorem affineLength_shift_one_sided (k : ℕ) (d l : ℕ → ℤ) :
    affineLength k (fun i=>d i+(k+1:ℕ)*l i) ≤
    affineLength k d + (k:ℝ)*∑ i ∈ range (k+1), ((l i).natAbs:ℝ) := by
  rw [← pair_weight_sum k (fun i => ((l i).natAbs:ℝ))]
  unfold affineLength
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro i hi
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro j hj
  split_ifs with hij
  · exact (winding_shift_bound (k+1) ((j:ℤ)-i) (d i) (d j) (l i) (l j) (by positivity)).trans_eq (by ring)
  · simp

theorem affineLength_shift_bound (k : ℕ) (d l : ℕ → ℤ) :
    |affineLength k (fun i=>d i+(k+1:ℕ)*l i)-affineLength k d| ≤
    (k:ℝ)*∑ i ∈ range (k+1), ((l i).natAbs:ℝ) := by
  rw [abs_le]
  have h1 := affineLength_shift_one_sided k d l
  have h2 := affineLength_shift_one_sided k (fun i=>d i+(k+1:ℕ)*l i) (fun i=>-l i)
  have he : (fun i=>d i+(k+1:ℕ)*l i+(k+1:ℕ)* -l i) = d := by
    funext i
    ring
  rw [he] at h2
  simp only [Int.natAbs_neg] at h2
  constructor <;> linarith


/-- Raw ordered-anchor pair kernel. The gap h has exactly n-h ordered
anchor pairs in one fundamental cut. -/
def orderedKernel (n : ℕ) (delta : ℤ) : ℝ :=
  (∑ h ∈ Ico 1 n, ((n:ℝ)-h)*(gapCost n h delta : ℝ))/(n:ℝ)^2

theorem orderedKernel_sym (n m : ℕ) (_hn : 0<n) :
    (orderedKernel n m+orderedKernel n (-(m:ℤ)))/2 =
      weightedGap n m/(2*(n:ℝ)^2) := by
  unfold orderedKernel weightedGap
  simp_rw [mul_add]
  rw [sum_add_distrib]
  ring

theorem orderedKernel_sym_bound (n : ℕ) (delta : ℤ) (hn : 0<n)
    (hd : delta.natAbs<n) :
    |(orderedKernel n delta+orderedKernel n (-delta))/2-
      (delta.natAbs:ℝ)/(2*(n:ℝ))| ≤ 1/(2*(n:ℝ)) := by
  have he : orderedKernel n delta + orderedKernel n (-delta) =
      orderedKernel n (delta.natAbs : ℤ) + orderedKernel n (-(delta.natAbs:ℤ)) := by
    obtain h|h := Int.natAbs_eq_iff.mp (rfl : delta.natAbs=delta.natAbs)
    · exact congrArg₂ (·+·) (congrArg (orderedKernel n) h)
        (congrArg (fun x => orderedKernel n (-x)) h)
    · calc
        _ = orderedKernel n (-delta)+orderedKernel n delta := add_comm _ _
        _ = _ := by
          have hh : -delta=(delta.natAbs:ℤ) := by omega
          exact congrArg₂ (·+·) (congrArg (orderedKernel n) hh) (congrArg (orderedKernel n) h)
  rw [he, orderedKernel_sym _ _ hn]
  exact normalized_weightedGap _ _ hn hd

/-- Finite actual iid representative law. Two independent marks from
weights p are combined with the actual integer winding over anchor gaps. -/
def finiteDistanceLaw {ι : Type*} [Fintype ι] (n : ℕ) (p : ι → ℝ) (u : ι → ℤ) : ℝ :=
  ∑ i : ι, ∑ j : ι, p i*p j*orderedKernel n (u j-u i)

def halfAbsLaw {ι : Type*} [Fintype ι] (n : ℕ) (p : ι → ℝ) (u : ι → ℤ) : ℝ :=
  ∑ i : ι, ∑ j : ι, p i*p j*((u j-u i).natAbs:ℝ)/(2*(n:ℝ))

theorem finiteDistanceLaw_sym {ι : Type*} [Fintype ι] (n : ℕ) (p : ι → ℝ) (u : ι → ℤ) :
    finiteDistanceLaw n p u =
    ∑ i : ι, ∑ j : ι, p i*p j*
      ((orderedKernel n (u j-u i)+orderedKernel n (-(u j-u i)))/2) := by
  let f := fun i j : ι => p i*p j*orderedKernel n (u j-u i)
  have hswap : (∑ i : ι, ∑ j : ι, p i*p j*orderedKernel n (-(u j-u i))) =
      ∑ i : ι, ∑ j : ι, f i j := by
    rw [sum_comm]
    apply sum_congr rfl
    intro i hi
    apply sum_congr rfl
    intro j hj
    dsimp [f]
    rw [neg_sub, mul_comm (p j) (p i)]
  unfold finiteDistanceLaw
  change (∑ i : ι, ∑ j : ι, f i j) = _
  have he : (∑ i : ι, ∑ j : ι, p i*p j*
      ((orderedKernel n (u j-u i)+orderedKernel n (-(u j-u i)))/2)) =
      (∑ i : ι, ∑ j : ι, f i j)/2+
      (∑ i : ι, ∑ j : ι, p i*p j*orderedKernel n (-(u j-u i)))/2 := by
    rw [sum_div, sum_div, ← sum_add_distrib]
    apply sum_congr rfl
    intro i hi
    rw [sum_div, sum_div, ← sum_add_distrib]
    apply sum_congr rfl
    intro j hj
    dsimp [f]
    ring
  rw [he, hswap]
  ring

theorem finiteDistanceLaw_error {ι : Type*} [Fintype ι] (n : ℕ) (p : ι → ℝ) (u : ι → ℤ)
    (hn : 0<n) (hp : ∀ i, 0≤p i) (ht : ∑ i, p i=1)
    (hu : ∀ i j, (u j-u i).natAbs<n) :
    |finiteDistanceLaw n p u-halfAbsLaw n p u| ≤ 1/(2*(n:ℝ)) := by
  rw [finiteDistanceLaw_sym]
  unfold halfAbsLaw
  rw [← sum_sub_distrib]
  simp_rw [← sum_sub_distrib]
  let err := fun i j : ι => (orderedKernel n (u j-u i)+orderedKernel n (-(u j-u i)))/2-
      ((u j-u i).natAbs:ℝ)/(2*(n:ℝ))
  have he : (∑ i : ι, ∑ j : ι,
    (p i*p j*((orderedKernel n (u j-u i)+orderedKernel n (-(u j-u i)))/2) -
      p i*p j*((u j-u i).natAbs:ℝ)/(2*(n:ℝ)))) =
      ∑ i : ι, ∑ j : ι, p i*p j*err i j := by
    apply sum_congr rfl
    intro i hi
    apply sum_congr rfl
    intro j hj
    dsimp [err]
    ring
  rw [he]
  have hm : ∀ i j, |p i*p j*err i j|≤p i*p j*(1/(2*(n:ℝ))) := by
    intro i j
    rw [abs_mul,abs_of_nonneg (mul_nonneg (hp i) (hp j))]
    exact mul_le_mul_of_nonneg_left (orderedKernel_sym_bound n _ hn (hu i j)) (mul_nonneg (hp i) (hp j))
  calc
    |(∑ i : ι, ∑ j : ι, p i*p j*err i j)| ≤ ∑ i : ι, |∑ j : ι, p i*p j*err i j| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ i : ι, ∑ j : ι, |p i*p j*err i j| := sum_le_sum (fun i hi => abs_sum_le_sum_abs _ _)
    _ ≤ ∑ i : ι, ∑ j : ι, p i*p j*(1/(2*(n:ℝ))) :=
      sum_le_sum (fun i hi => sum_le_sum (fun j hj => hm i j))
    _ = 1/(2*(n:ℝ)) := by
      have he : ∀ i : ι, (∑ j : ι, p i*p j*(1/(2*(n:ℝ)))) =
          p i*(1/(2*(n:ℝ))) := by
        intro i
        rw [← sum_mul, ← mul_sum, ht, mul_one]
      simp_rw [he]
      rw [← sum_mul, ht, one_mul]

end
end AffineCircleDistance

#print axioms AffineCircleDistance.sign_reduce
#print axioms AffineCircleDistance.crossing_iff
#print axioms AffineCircleDistance.crossOrbits_exact
#print axioms AffineCircleDistance.winding_shift
#print axioms AffineCircleDistance.winding_at_most_one
#print axioms AffineCircleDistance.reverse_winding
#print axioms AffineCircleDistance.positive_gap
#print axioms AffineCircleDistance.negative_gap
#print axioms AffineCircleDistance.sum_index_real
#print axioms AffineCircleDistance.interval_gap_weights
#print axioms AffineCircleDistance.weightedGap_exact
#print axioms AffineCircleDistance.weightedGap_zero
#print axioms AffineCircleDistance.normalized_weightedGap
#print axioms AffineCircleDistance.winding_shift_bound
#print axioms AffineCircleDistance.pair_weight_sum
#print axioms AffineCircleDistance.affineLength_shift_one_sided
#print axioms AffineCircleDistance.affineLength_shift_bound
#print axioms AffineCircleDistance.orderedKernel_sym
#print axioms AffineCircleDistance.orderedKernel_sym_bound
#print axioms AffineCircleDistance.finiteDistanceLaw_sym
#print axioms AffineCircleDistance.finiteDistanceLaw_error
