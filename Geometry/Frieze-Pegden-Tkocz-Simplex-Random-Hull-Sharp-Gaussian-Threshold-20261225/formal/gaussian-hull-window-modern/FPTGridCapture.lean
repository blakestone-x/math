module

public import FPTStripAndMargin
public import Mathlib.Analysis.NormedSpace.HahnBanach.Separation
public import Mathlib.Analysis.Convex.Topology
public import Mathlib.Algebra.Order.Floor.Semiring

@[expose] public section

open MeasureTheory ProbabilityTheory Set Finset
open scoped ENNReal BigOperators

namespace FPT

noncomputable def rawGrid {m K : ℕ} (g : Fin m→Fin (2*K+1)) (i : Fin m) : ℝ :=
  (g i).val / (K:ℝ)-1

noncomputable def centeredGrid {m K : ℕ} (x : Fin m→ℝ) (g : Fin m→Fin (2*K+1)) (i : Fin m) : ℝ :=
  rawGrid g i-(∑ j,rawGrid g j*x j)

theorem finite_grid_approx {m K : ℕ} (hK : 0<K) (b : Fin m→ℝ)
    (hb : ∀ i,|b i|≤1) :
    ∃ g : Fin m→Fin (2*K+1), ∀ i,|rawGrid g i-b i|≤1/(K:ℝ) := by
  have hKR : 0<(K:ℝ) := by exact_mod_cast hK
  let t : Fin m→ℝ := fun i=>(K:ℝ)*(b i+1)
  have ht (i : Fin m) : 0≤t i ∧ t i≤(2*K:ℕ) := by
    have hi := abs_le.mp (hb i)
    unfold t
    push_cast
    constructor <;> nlinarith
  let g : Fin m→Fin (2*K+1) := fun i=>⟨⌊t i⌋₊,by
    have h := Nat.floor_le_of_le (ht i).2
    omega⟩
  refine ⟨g,?_⟩
  intro i
  have hl := Nat.floor_le (ht i).1
  have hu := Nat.lt_floor_add_one (t i)
  change |((⌊t i⌋₊:ℕ):ℝ)/(K:ℝ)-1-b i|≤1/(K:ℝ)
  rw [abs_le]
  constructor
  · have h : b i+1 < (((⌊t i⌋₊:ℕ):ℝ)+1)/(K:ℝ) := (lt_div_iff₀ hKR).mpr (by simpa [t,mul_comm] using hu)
    rw [add_div] at h
    linarith
  · have h : ((⌊t i⌋₊:ℕ):ℝ)/(K:ℝ)≤b i+1 := (div_le_iff₀ hKR).mpr (by simpa [t,mul_comm] using hl)
    linarith [show 0≤1/(K:ℝ) by positivity]

theorem centeredGrid_dot_zero {m K : ℕ} (x : Fin m→ℝ) (g : Fin m→Fin (2*K+1))
    (hx : ∑ i,x i=1) :
    ∑ i,centeredGrid x g i*x i=0 := recentered_direction_dot_zero x (rawGrid g) hx

theorem recentered_grid_approx {m K : ℕ} (hK : 0<K) (x b : Fin m→ℝ)
    (hx : ∀ i,0≤x i) (hxsum : ∑ i,x i=1) (hbx : ∑ i,b i*x i=0)
    (hb : ∀ i,|b i|≤1) :
    ∃ g : Fin m→Fin (2*K+1), ∀ i,|centeredGrid x g i-b i|≤2/(K:ℝ) := by
  obtain ⟨g,hg⟩ := finite_grid_approx hK b hb
  have hsum : |∑ i,rawGrid g i*x i|≤1/(K:ℝ) := by
    calc
      _ = |∑ i,(rawGrid g i-b i)*x i| := by
        congr 1
        simp only [sub_mul,Finset.sum_sub_distrib,hbx,sub_zero]
      _ ≤ ∑ i,|(rawGrid g i-b i)*x i| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ i,(1/(K:ℝ))*x i := by
        apply Finset.sum_le_sum
        intro i hi
        rw [abs_mul,abs_of_nonneg (hx i)]
        exact mul_le_mul_of_nonneg_right (hg i) (hx i)
      _ = _ := by rw [←Finset.mul_sum,hxsum,mul_one]
  refine ⟨g,?_⟩
  intro i
  unfold centeredGrid
  rw [show rawGrid g i-(∑ j,rawGrid g j*x j)-b i=
    (rawGrid g i-b i)-(∑ j,rawGrid g j*x j) by ring]
  calc
    _≤|rawGrid g i-b i|+|∑ j,rawGrid g j*x j| := by simpa [sub_eq_add_neg] using abs_add_le (rawGrid g i-b i) (-(∑ j,rawGrid g j*x j))
    _≤1/(K:ℝ)+1/(K:ℝ) := add_le_add (hg i) hsum
    _=_ := by ring

/-- Difference between any two dot products under coordinatewise error. -/
theorem dot_approx_nonnegative {m : ℕ} (c b y : Fin m→ℝ) (δ : ℝ)
    (hy : ∀ i,0≤y i) (hcb : ∀ i,|c i-b i|≤δ) :
    |(∑ i,c i*y i)-(∑ i,b i*y i)|≤δ*(∑ i,y i) := by
  rw [←Finset.sum_sub_distrib]
  calc
    _ = |∑ i,(c i-b i)*y i| := by simp only [sub_mul]
    _ ≤ ∑ i,|(c i-b i)*y i| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i,δ*y i := by
      apply Finset.sum_le_sum
      intro i hi
      rw [abs_mul,abs_of_nonneg (hy i)]
      exact mul_le_mul_of_nonneg_right (hcb i) (hy i)
    _ = _ := (Finset.mul_sum _ _ _).symm

/-- The exact finite normalized point set has a separating vector if it
misses x. Normalize that vector in the max norm and recenter at x. -/
theorem normalized_separating_direction {m N : ℕ} (hm : 0<m) (hN : 0<N)
    (x : Fin m→ℝ) (Y : Fin N→Fin m→ℝ) (hxsum : ∑ i,x i=1)
    (hY : ∀ n i,0<Y n i)
    (hmiss : x∉convexHull ℝ (Set.range (fun n=>simplexNormalize (Y n)))) :
    ∃ b : Fin m→ℝ, (∑ i,b i*x i=0) ∧ (∀ i,|b i|≤1) ∧
      (∃ j,|b j|=1) ∧ (∀ n,∑ i,b i*Y n i<0) := by
  classical
  let A := Set.range (fun n=>simplexNormalize (Y n))
  have hA : A.Finite := Set.finite_range _
  obtain ⟨f,u,hfu,hux⟩ := geometric_hahn_banach_closed_point
    (convex_convexHull ℝ A) (hA.isCompact_convexHull ℝ).isClosed hmiss
  let θ : Fin m→ℝ := fun i=>f (Pi.single i 1)
  have hf (z : Fin m→ℝ) : f z=∑ i,θ i*z i := by
    have hz : z=∑ i,z i • (Pi.single i (1:ℝ) : Fin m→ℝ) := by
      funext j
      rw [Finset.sum_apply]
      simp [Pi.single_apply]
    nth_rw 1 [hz]
    rw [map_sum]
    apply Finset.sum_congr rfl
    intro i hi
    rw [map_smul]
    simp [θ,mul_comm]
  let a : Fin m→ℝ := fun i=>θ i-f x
  have hax : ∑ i,a i*x i=0 := by
    unfold a
    rw [hf x]
    exact recentered_direction_dot_zero x θ hxsum
  have haNeg (n : Fin N) : ∑ i,a i*Y n i<0 := by
    have hmem : simplexNormalize (Y n) ∈ convexHull ℝ A := subset_convexHull ℝ A ⟨n,rfl⟩
    have hn := (hfu (simplexNormalize (Y n)) hmem).trans hux
    rw [hf (simplexNormalize (Y n))] at hn
    have hs : 0<∑ i,Y n i := Finset.sum_pos (fun i _=>hY n i) ⟨⟨0,hm⟩,Finset.mem_univ _⟩
    have hs' : (∑ i,θ i*Y n i)/(∑ i,Y n i) < f x := by
      simpa only [simplexNormalize,←mul_div_assoc,Finset.sum_div] using hn
    have h := (div_lt_iff₀ hs).mp hs'
    unfold a
    simp only [sub_mul,Finset.sum_sub_distrib,←Finset.mul_sum]
    linarith
  have hnzero : ∃ i,a i≠0 := by
    by_contra hz
    push_neg at hz
    have h := haNeg ⟨0,hN⟩
    simp [hz] at h
  obtain ⟨j,hj,hmax⟩ := Finset.exists_max_image (Finset.univ : Finset (Fin m))
    (fun i=>|a i|) ⟨⟨0,hm⟩,Finset.mem_univ _⟩
  have hmax' (i : Fin m) : |a i|≤|a j| := hmax i (Finset.mem_univ i)
  have hj0 : 0< |a j| := by
    obtain ⟨i,hi⟩ := hnzero
    exact (abs_pos.mpr hi).trans_le (hmax' i)
  let b : Fin m→ℝ := fun i=>a i / |a j|
  refine ⟨b,?_,?_,⟨j,?_⟩,?_⟩
  · unfold b
    simp_rw [div_mul_eq_mul_div]
    rw [←Finset.sum_div,hax,zero_div]
  · intro i
    unfold b
    rw [abs_div,abs_abs,div_le_one hj0]
    exact hmax' i
  · unfold b
    rw [abs_div,abs_abs,div_self hj0.ne']
  · intro n
    unfold b
    simp_rw [div_mul_eq_mul_div]
    rw [←Finset.sum_div]
    exact div_neg_of_neg_of_pos (haNeg n) hj0

/-- All finite grid witnesses imply actual convex-hull capture; no geometric
sampling theorem is assumed. -/
theorem finite_grid_witness_capture {m N K : ℕ} (hm : 0<m) (hN : 0<N)
    (hK : 4≤K) (x : Fin m→ℝ) (hx : ∀ i,0≤x i) (hxsum : ∑ i,x i=1)
    (Y : Fin N→Fin m→ℝ) (hY : ∀ n i,0<Y n i)
    (q : ℝ) (hq : 0<q) (hKq : 2/(K:ℝ)*(4*(m:ℝ)/q)≤q/8)
    (hW : ∀ g : Fin m→Fin (2*K+1), (∃ j,1/2≤|centeredGrid x g j|) →
      ∃ n, q/8<∑ i,centeredGrid x g i*Y n i ∧ ∑ i,Y n i≤4*(m:ℝ)/q) :
    x∈convexHull ℝ (Set.range (fun n=>simplexNormalize (Y n))) := by
  by_contra hmiss
  obtain ⟨b,hbx,hb,⟨j,hj⟩,hsep⟩ := normalized_separating_direction hm hN x Y hxsum hY hmiss
  obtain ⟨g,hg⟩ := recentered_grid_approx (by omega : 0<K) x b hx hxsum hbx hb
  have hKR : (4:ℝ)≤K := by exact_mod_cast hK
  have hKpos : 0<(K:ℝ) := by linarith
  have hjg : 1/2≤|centeredGrid x g j| := by
    have htri : |b j|≤|centeredGrid x g j|+|centeredGrid x g j-b j| := by
      calc
        _=|centeredGrid x g j+(b j-centeredGrid x g j)| := by congr 1; ring
        _≤_ := by simpa only [abs_sub_comm] using abs_add_le (centeredGrid x g j) (b j-centeredGrid x g j)
    have hhalf : 2/(K:ℝ)≤1/2 := (div_le_iff₀ hKpos).mpr (by linarith)
    linarith [htri,hg j,hj]
  obtain ⟨n,hn,hS⟩ := hW g ⟨j,hjg⟩
  have hd := dot_approx_nonnegative (centeredGrid x g) b (Y n) (2/(K:ℝ)) (fun i=>(hY n i).le) hg
  have he : 2/(K:ℝ)*(∑ i,Y n i)≤q/8 :=
    (mul_le_mul_of_nonneg_left hS (by positivity)).trans hKq
  have hdiff := (abs_le.mp (hd.trans he)).2
  linarith [hsep n]

#print axioms FPT.finite_grid_witness_capture
end FPT
