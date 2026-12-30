import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace CubeGeometry
open Set
open scoped BigOperators
noncomputable section
def coord (j k : ℕ) : ℝ := (2*(k:ℝ)+1)/(2:ℝ)^(j+1)
def radius (j : ℕ) : ℝ := 1/(2:ℝ)^(j+1)

theorem center_gap_finer (j n k l : ℕ) (hn : j≤n) (h : l/2^(n-j)≠k) :
    radius j≤|coord n l-coord j k| := by
  let b : ℕ := 2^(n-j)
  have hb : 0<b := by dsimp [b]; positivity
  have hp : (2:ℝ)^(n+1)=(2:ℝ)^(j+1)*(b:ℝ) := by
    have he : n+1=j+1+(n-j) := by omega
    rw [he,pow_add]
    norm_cast
  have hprod : (0:ℝ)<2^(j+1)*(b:ℝ) := by positivity
  have hdiv : l/b ≠ k := h
  by_cases hh : l/b<k
  · have hlt : l<k*b := (Nat.div_lt_iff_lt_mul hb).mp hh
    have hr : (l:ℝ)+1≤(k:ℝ)*(b:ℝ) := by exact_mod_cast (show l+1≤k*b by omega)
    have hbl : (1:ℝ)≤b := by exact_mod_cast hb
    unfold radius coord
    rw [hp]
    apply le_abs.mpr
    right
    field_simp [show (2:ℝ)^(j+1)≠0 by positivity,show (b:ℝ)≠0 by positivity]
    nlinarith
  · have hlt : k<l/b := lt_of_le_of_ne (Nat.le_of_not_gt hh) (Ne.symm hdiv)
    have hr : (k+1)*b≤l := (Nat.le_div_iff_mul_le hb).mp (by omega)
    have hr' : ((k:ℝ)+1)*(b:ℝ)≤l := by exact_mod_cast hr
    have hbl : (1:ℝ)≤b := by exact_mod_cast hb
    unfold radius coord
    rw [hp]
    apply le_abs.mpr
    left
    field_simp [show (2:ℝ)^(j+1)≠0 by positivity,show (b:ℝ)≠0 by positivity]
    nlinarith

theorem center_gap_coarser (j n k l : ℕ) (hn : n<j) :
    radius j≤|coord n l-coord j k| := by
  let b : ℕ := 2^(j-n-1)
  have hp : (2:ℝ)^(j+1)=(2:ℝ)^(n+1)*2*(b:ℝ) := by
    have he : j+1=n+1+1+(j-n-1) := by omega
    rw [he,pow_add,pow_add,pow_one]
    norm_cast
  have hb : 0<b := by dsimp [b]; positivity
  let z : ℕ := (2*l+1)*b
  have hz : (z:ℝ)=(2*(l:ℝ)+1)*(b:ℝ) := by dsimp [z]; push_cast; ring
  unfold radius coord
  have he : (2*(l:ℝ)+1)/(2:ℝ)^(n+1)=(2*(z:ℝ))/(2:ℝ)^(j+1) := by
    rw [hp,hz]
    field_simp
  rw [he]
  by_cases h : z≤k
  · have h' : (z:ℝ)≤k := by exact_mod_cast h
    apply le_abs.mpr
    right
    field_simp
    linarith
  · have h' : (k:ℝ)+1≤z := by exact_mod_cast (show k+1≤z by omega)
    apply le_abs.mpr
    left
    field_simp
    linarith


abbrev Address (d j : ℕ) := Fin d → Fin (2^j)

def center {d j : ℕ} (a : Address d j) : EuclideanSpace ℝ (Fin d) :=
  WithLp.toLp 2 (fun i=>coord j (a i).val)

theorem center_apply {d j : ℕ} (a : Address d j) (i : Fin d) :
    center a i=coord j (a i).val := rfl

theorem coord_interval (j : ℕ) (k : Fin (2^j)) : coord j k.val∈Icc 0 1 := by
  unfold coord
  constructor
  · positivity
  · apply (div_le_one (by positivity)).2
    rw [pow_succ]
    have h : (k.val:ℝ)+1≤(2:ℝ)^j := by exact_mod_cast k.isLt
    linarith

theorem coordinate_dist_le {d : ℕ} (x y : EuclideanSpace ℝ (Fin d)) (i : Fin d) :
    |x i-y i|≤dist x y := by
  have h : dist (x i) (y i)^2≤∑ j,dist (x j) (y j)^2 :=
    Finset.single_le_sum (f:=fun j=>dist (x j) (y j)^2) (fun j _=>sq_nonneg _) (Finset.mem_univ i)
  rw [←EuclideanSpace.dist_sq_eq] at h
  rw [←Real.dist_eq]
  nlinarith [dist_nonneg (x:=x i) (y:=y i),dist_nonneg (x:=x) (y:=y)]

theorem vector_gap_finer {d j n : ℕ} (a : Address d j) (b : Address d n) (hn : j≤n)
    (h : ∃ i, (b i).val/2^(n-j)≠(a i).val) :
    radius j≤dist (center a) (center b) := by
  obtain ⟨i,hi⟩ := h
  have h1 := center_gap_finer j n (a i).val (b i).val hn hi
  rw [abs_sub_comm] at h1
  have h2 := coordinate_dist_le (center a) (center b) i
  rw [center_apply,center_apply] at h2
  exact h1.trans h2

theorem vector_gap_coarser {d j n : ℕ} (hd : 0<d) (a : Address d j) (b : Address d n) (hn : n<j) :
    radius j≤dist (center a) (center b) := by
  let i : Fin d := ⟨0,hd⟩
  have h1 := center_gap_coarser j n (a i).val (b i).val hn
  rw [abs_sub_comm] at h1
  have h2 := coordinate_dist_le (center a) (center b) i
  rw [center_apply,center_apply] at h2
  exact h1.trans h2

def centers {d : ℕ} (P : ∀ j, Set (Address d j)) : Set (EuclideanSpace ℝ (Fin d)) :=
  {x | ∃ j a, a∈P j ∧ x=center a}

def realization {d : ℕ} (P : ∀ j, Set (Address d j)) := closure (centers P)

def Nested {d : ℕ} (P : ∀ j, Set (Address d j)) : Prop :=
  ∀ j n, j≤n → ∀ (b : Address d n), b∈P n →
    ∃ a∈P j, ∀ i, (b i).val/2^(n-j)=(a i).val

theorem centers_nonempty {d : ℕ} (P : ∀ j, Set (Address d j)) (h : (P 0).Nonempty) :
    (centers P).Nonempty := by
  obtain ⟨a,ha⟩ := h
  exact ⟨center a,0,a,ha,rfl⟩

theorem centers_bounded {d : ℕ} (P : ∀ j, Set (Address d j)) :
    Bornology.IsBounded (centers P) := by
  apply (Metric.isBounded_closedBall (x:=0) (r:=Real.sqrt d)).subset
  rintro x ⟨j,a,ha,rfl⟩
  rw [Metric.mem_closedBall,dist_zero_right]
  have he : ‖center a‖^2≤(d:ℝ) := by
    rw [EuclideanSpace.real_norm_sq_eq]
    calc
      _≤∑ _i : Fin d, (1:ℝ) := Finset.sum_le_sum (fun i _=>by
        have hi := coord_interval j (a i)
        rw [center_apply]
        nlinarith [hi.1,hi.2])
      _=_ := by simp
  nlinarith [Real.sq_sqrt (show (0:ℝ)≤d by positivity),Real.sqrt_nonneg (d:ℝ),norm_nonneg (center a)]

theorem realization_compact {d : ℕ} (P : ∀ j, Set (Address d j)) :
    IsCompact (realization P) :=
  Metric.isCompact_of_isClosed_isBounded isClosed_closure (centers_bounded P).closure

theorem absent_cell_gap {d j : ℕ} (hd : 0<d) (P : ∀ n, Set (Address d n)) (hP : Nested P)
    (a : Address d j) (ha : a∉P j) (y : EuclideanSpace ℝ (Fin d)) (hy : y∈centers P) :
    radius j≤dist (center a) y := by
  obtain ⟨n,b,hb,rfl⟩ := hy
  by_cases h : j≤n
  · obtain ⟨c,hc,he⟩ := hP j n h b hb
    apply vector_gap_finer a b h
    by_contra! hno
    have hc' : c=a := by
      funext i
      apply Fin.ext
      exact (he i).symm.trans (hno i)
    exact ha (hc' ▸ hc)
  · exact vector_gap_coarser hd a b (by omega)

theorem absent_cell_gap_closure {d j : ℕ} (hd : 0<d) (P : ∀ n, Set (Address d n)) (hP : Nested P)
    (a : Address d j) (ha : a∉P j) (y : EuclideanSpace ℝ (Fin d)) (hy : y∈realization P) :
    radius j≤dist (center a) y := by
  have hclosed : IsClosed {x : EuclideanSpace ℝ (Fin d) | radius j≤dist (center a) x} :=
    isClosed_le continuous_const (continuous_const.dist continuous_id)
  exact closure_minimal (fun z hz=>absent_cell_gap hd P hP a ha z hz) hclosed hy

theorem hausdorff_separation {d j : ℕ} (hd : 0<d) (P Q : ∀ n, Set (Address d n))
    (hQ : Nested Q) (hQ0 : (Q 0).Nonempty) (a : Address d j) (ha : a∈P j) (hb : a∉Q j) :
    radius j≤Metric.hausdorffDist (realization P) (realization Q) := by
  have hPa : center a∈realization P := subset_closure ⟨j,a,ha,rfl⟩
  have hne : (realization Q).Nonempty := (centers_nonempty Q hQ0).closure
  have hInf : radius j≤Metric.infDist (center a) (realization Q) :=
    (Metric.le_infDist hne).2 (fun y hy=>absent_cell_gap_closure hd Q hQ a hb y hy)
  exact hInf.trans (Metric.infDist_le_hausdorffDist_of_mem hPa
    (Metric.hausdorffEDist_ne_top_of_nonempty_of_bounded ⟨_,hPa⟩ hne
      (realization_compact P).isBounded (realization_compact Q).isBounded))


theorem center_gap_upper (j n k l : ℕ) (hn : j≤n) (h : l/2^(n-j)=k) :
    |coord n l-coord j k|≤radius j := by
  let b : ℕ := 2^(n-j)
  have hb : 0<b := by dsimp [b]; positivity
  have hp : (2:ℝ)^(n+1)=(2:ℝ)^(j+1)*(b:ℝ) := by
    have he : n+1=j+1+(n-j) := by omega
    rw [he,pow_add]
    norm_cast
  have hdiv : l/b=k := h
  have hl : k*b≤l := (Nat.le_div_iff_mul_le hb).mp (by omega)
  have hu : l<(k+1)*b := (Nat.div_lt_iff_lt_mul hb).mp (by omega)
  have hl' : (k:ℝ)*(b:ℝ)≤l := by exact_mod_cast hl
  have hu' : (l:ℝ)+1≤((k:ℝ)+1)*(b:ℝ) := by exact_mod_cast (show l+1≤(k+1)*b by omega)
  have hbl : (1:ℝ)≤b := by exact_mod_cast hb
  unfold radius coord
  rw [hp]
  apply abs_le.mpr
  constructor <;> field_simp [show (2:ℝ)^(j+1)≠0 by positivity,show (b:ℝ)≠0 by positivity] <;> nlinarith

theorem radius_pos (j : ℕ) : 0<radius j := by unfold radius; positivity

theorem vector_gap_upper {d j n : ℕ} (a : Address d j) (b : Address d n) (hn : j≤n)
    (h : ∀ i, (b i).val/2^(n-j)=(a i).val) :
    dist (center a) (center b)≤Real.sqrt d*radius j := by
  have hdist : dist (center a) (center b)^2≤(d:ℝ)*(radius j)^2 := by
    rw [EuclideanSpace.dist_sq_eq]
    calc
      _≤∑ _i : Fin d, (radius j)^2 := Finset.sum_le_sum (fun i _=>by
        rw [Real.dist_eq,center_apply,center_apply,abs_sub_comm]
        have hi := center_gap_upper j n (a i).val (b i).val hn (h i)
        nlinarith [abs_nonneg (coord n (b i).val-coord j (a i).val),radius_pos j])
      _=_ := by simp
  have hh : (Real.sqrt (d:ℝ)*radius j)^2=(d:ℝ)*radius j^2 := by
    rw [mul_pow,Real.sq_sqrt (by positivity)]
  rw [←hh] at hdist
  nlinarith [dist_nonneg (x:=center a) (y:=center b),mul_nonneg (Real.sqrt_nonneg (d:ℝ)) (radius_pos j).le]

theorem centers_close {d j : ℕ} (P Q : ∀ n, Set (Address d n)) (hP : Nested P)
    (hEq : ∀ n≤j,P n=Q n) (x : EuclideanSpace ℝ (Fin d)) (hx : x∈centers P) :
    ∃ y∈centers Q, dist x y≤Real.sqrt d*radius j := by
  obtain ⟨n,b,hb,rfl⟩ := hx
  by_cases hn : n≤j
  · refine ⟨center b,⟨n,b,?_,rfl⟩,?_⟩
    · rw [←hEq n hn]; exact hb
    · rw [dist_self]; exact mul_nonneg (Real.sqrt_nonneg (d:ℝ)) (radius_pos j).le
  · obtain ⟨a,ha,he⟩ := hP j n (by omega) b hb
    refine ⟨center a,⟨j,a,?_,rfl⟩,?_⟩
    · rw [←hEq j le_rfl]; exact ha
    · rw [dist_comm]; exact vector_gap_upper a b (by omega) he

theorem hausdorff_close {d j : ℕ} (P Q : ∀ n, Set (Address d n)) (hP : Nested P) (hQ : Nested Q)
    (hEq : ∀ n≤j,P n=Q n) :
    Metric.hausdorffDist (realization P) (realization Q)≤Real.sqrt d*radius j := by
  rw [realization,realization,Metric.hausdorffDist_closure]
  apply Metric.hausdorffDist_le_of_mem_dist (mul_nonneg (Real.sqrt_nonneg (d:ℝ)) (radius_pos j).le)
  · exact centers_close P Q hP hEq
  · exact centers_close Q P hQ (fun n hn=>(hEq n hn).symm)


def unitCube (d : ℕ) : Set (EuclideanSpace ℝ (Fin d)) :=
  {x | ∀ i, x i∈Icc 0 1}

theorem cube_closed (d : ℕ) : IsClosed (unitCube d) := by
  have hc (i : Fin d) : Continuous (fun x : EuclideanSpace ℝ (Fin d)=>x i) :=
    PiLp.continuous_apply 2 _ i
  have he : unitCube d=⋂ i : Fin d, (fun x : EuclideanSpace ℝ (Fin d)=>x i) ⁻¹' Icc 0 1 := by
    ext x; simp [unitCube]
  rw [he]
  exact isClosed_iInter (fun i=>isClosed_Icc.preimage (hc i))

theorem realization_in_cube {d : ℕ} (P : ∀ n, Set (Address d n)) :
    realization P⊆unitCube d := by
  apply closure_minimal _ (cube_closed d)
  rintro x ⟨j,a,ha,rfl⟩ i
  rw [center_apply]
  exact coord_interval j (a i)

theorem realization_nonempty {d : ℕ} (P : ∀ n, Set (Address d n)) (h : (P 0).Nonempty) :
    (realization P).Nonempty := (centers_nonempty P h).closure

theorem hausdorff_separation_neq {d j : ℕ} (hd : 0<d) (P Q : ∀ n, Set (Address d n))
    (hP : Nested P) (hQ : Nested Q) (hP0 : (P 0).Nonempty) (hQ0 : (Q 0).Nonempty)
    (h : P j≠Q j) : radius j≤Metric.hausdorffDist (realization P) (realization Q) := by
  classical
  by_cases hp : P j⊆Q j
  · have hq : ¬Q j⊆P j := fun hh=>h (Subset.antisymm hp hh)
    obtain ⟨a,ha,hb⟩ := not_subset.mp hq
    rw [Metric.hausdorffDist_comm]
    exact hausdorff_separation hd Q P hP hP0 a ha hb
  · obtain ⟨a,ha,hb⟩ := not_subset.mp hp
    exact hausdorff_separation hd P Q hQ hQ0 a ha hb

theorem realization_injective {d : ℕ} (hd : 0<d) (P Q : ∀ n, Set (Address d n))
    (hP : Nested P) (hQ : Nested Q) (hP0 : (P 0).Nonempty) (hQ0 : (Q 0).Nonempty)
    (hEq : realization P=realization Q) : P=Q := by
  funext j
  by_contra h
  have hc := hausdorff_separation_neq (j:=j) hd P Q hP hQ hP0 hQ0 h
  rw [hEq,Metric.hausdorffDist_self_zero] at hc
  exact (not_le_of_gt (radius_pos j)) hc

end
end CubeGeometry
#print axioms CubeGeometry.center_gap_finer
#print axioms CubeGeometry.center_gap_coarser
#print axioms CubeGeometry.center_apply
#print axioms CubeGeometry.coord_interval
#print axioms CubeGeometry.coordinate_dist_le
#print axioms CubeGeometry.vector_gap_finer
#print axioms CubeGeometry.vector_gap_coarser
#print axioms CubeGeometry.centers_nonempty
#print axioms CubeGeometry.centers_bounded
#print axioms CubeGeometry.realization_compact
#print axioms CubeGeometry.absent_cell_gap
#print axioms CubeGeometry.absent_cell_gap_closure
#print axioms CubeGeometry.hausdorff_separation
#print axioms CubeGeometry.center_gap_upper
#print axioms CubeGeometry.radius_pos
#print axioms CubeGeometry.vector_gap_upper
#print axioms CubeGeometry.centers_close
#print axioms CubeGeometry.hausdorff_close
#print axioms CubeGeometry.cube_closed
#print axioms CubeGeometry.realization_in_cube
#print axioms CubeGeometry.realization_nonempty
#print axioms CubeGeometry.hausdorff_separation_neq
#print axioms CubeGeometry.realization_injective
