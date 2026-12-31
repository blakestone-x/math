import BHT.Permutation
namespace BHT
noncomputable section

def kParam (t : ℝ) : ℤ := ⌈t+1/2⌉
def mParam (t : ℝ) : ℤ := 2*kParam t+1
def hParam (t : ℝ) : ℤ := round (Real.sqrt 3*(mParam t:ℝ)/2)
def detParam (t : ℝ) : ℤ := mParam t*hParam t-kParam t
def sizeParam (t : ℝ) : ℕ := (detParam t).toNat

theorem sqrt3_bounds : (1:ℝ) ≤ Real.sqrt 3 ∧ Real.sqrt 3 ≤ 2 := by
  have hs := Real.sq_sqrt (show (0:ℝ)≤3 by norm_num)
  have hp := Real.sqrt_nonneg 3
  constructor <;> nlinarith

theorem m_bounds (t : ℝ) : 2*t+2 ≤ (mParam t:ℝ) ∧ (mParam t:ℝ) < 2*t+4 := by
  have h1 := Int.le_ceil (t+1/2)
  have h2 := Int.ceil_lt_add_one (t+1/2)
  unfold mParam kParam; push_cast
  constructor <;> linarith

theorem h_error (t : ℝ) :
    |(hParam t:ℝ)-Real.sqrt 3*(mParam t:ℝ)/2| ≤ 1/2 := by
  rw [abs_sub_comm]; exact abs_sub_round _

theorem det_ge_two (t : ℝ) (ht : 1 ≤ t) : 2 ≤ detParam t := by
  have hm := (m_bounds t).1
  have hm4 : 4 ≤ (mParam t:ℝ) := by linarith
  have hh := abs_le.mp (h_error t)
  have hs := sqrt3_bounds
  have hhr : 3/2 ≤ (hParam t:ℝ) := by
    nlinarith [mul_nonneg (show 0 ≤ Real.sqrt 3-1 by linarith [hs.1])
      (show 0 ≤ (mParam t:ℝ) by linarith)]
  have hh2 : 2 ≤ hParam t := by
    have hi : 1 < hParam t := by exact_mod_cast (show (1:ℝ)<(hParam t:ℝ) by linarith)
    omega
  have hm4i : 4 ≤ mParam t := by exact_mod_cast hm4
  have hki : 0 ≤ kParam t := by unfold mParam at hm4i; omega
  have he : mParam t = 2*kParam t+1 := rfl
  unfold detParam
  nlinarith [mul_nonneg (show 0 ≤ mParam t by omega) (show 0 ≤ hParam t-1 by omega)]

theorem size_cast (t : ℝ) (ht : 1 ≤ t) : (sizeParam t:ℤ)=detParam t :=
  Int.toNat_of_nonneg (le_trans (by norm_num) (det_ge_two t ht))

theorem size_ge_two (t : ℝ) (ht : 1 ≤ t) : 2 ≤ sizeParam t := by
  have hh := det_ge_two t ht
  rw [← size_cast t ht] at hh
  exact_mod_cast hh

theorem size_bound (t : ℝ) (ht : 1 ≤ t) :
    (sizeParam t:ℝ) ≤ 2*Real.sqrt 3*t^2+16*t+17 := by
  let m : ℝ := (mParam t:ℝ)
  let k : ℝ := (kParam t:ℝ)
  let h : ℝ := (hParam t:ℝ)
  let s : ℝ := Real.sqrt 3
  have hmk : m=2*k+1 := by dsimp [m,k,mParam]; push_cast; ring
  have hm1 : 2*t+2 ≤ m := (m_bounds t).1
  have hm2 : m ≤ 2*t+4 := (m_bounds t).2.le
  have hs1 : 1 ≤ s := sqrt3_bounds.1
  have hs2 : s ≤ 2 := sqrt3_bounds.2
  have hh : h ≤ s*m/2+1/2 := by
    have hh := (abs_le.mp (h_error t)).2
    dsimp [m,h,s]; linarith
  have hN : (sizeParam t:ℝ) = m*h-k := by
    have hn := size_cast t ht
    unfold detParam at hn
    dsimp [m,k,h]
    exact_mod_cast hn
  have hfirst : m*h-k ≤ s*m^2/2+1/2 := by
    nlinarith [mul_nonneg (show 0≤m by linarith) (show 0≤s*m/2+1/2-h by linarith)]
  have hmsq : m^2 ≤ (2*t+4)^2 := by
    nlinarith [mul_nonneg (show 0≤2*t+4-m by linarith) (show 0≤2*t+4+m by linarith)]
  have hsecond : s*m^2/2 ≤ s*(2*t+4)^2/2 := by
    nlinarith [mul_nonneg (show 0≤s by linarith) (show 0≤(2*t+4)^2-m^2 by linarith)]
  have hthird : s*(2*t+4)^2/2+1/2 ≤ 2*s*t^2+16*t+17 := by
    nlinarith [mul_nonneg (show 0≤2-s by linarith) (show 0≤t by linarith)]
  rw [hN]
  linarith

def chosenPerm (t : ℝ) (ht : 1 ≤ t) : Equiv.Perm (Fin (sizeParam t)) :=
  letI : NeZero (sizeParam t) := ⟨by have := size_ge_two t ht; omega⟩
  permutation (sizeParam t) (mParam t) (kParam t) (hParam t) rfl (size_cast t ht)

theorem chosen_distance (t : ℝ) (ht : 1≤t) {i j : Fin (sizeParam t)} (hi : i≠j) :
    2*t ≤ dist (plot (chosenPerm t ht) i) (plot (chosenPerm t ht) j) := by
  letI : NeZero (sizeParam t) := ⟨by have := size_ge_two t ht; omega⟩
  have hm2 : 2≤mParam t := by
    exact_mod_cast (show (2:ℝ)≤(mParam t:ℝ) by linarith [(m_bounds t).1])
  have hd := plot_min_dist (sizeParam t) (mParam t) (kParam t) (hParam t) rfl
    (size_cast t ht) hm2 (h_error t) hi
  change (mParam t:ℝ)-2 ≤ dist (plot (chosenPerm t ht) i) (plot (chosenPerm t ht) j) at hd
  linarith [(m_bounds t).1]

theorem chosen_disjoint (t : ℝ) (ht : 1≤t) :
    Pairwise (fun i j : Fin (sizeParam t) =>
      Disjoint (Metric.ball (plot (chosenPerm t ht) i) t)
        (Metric.ball (plot (chosenPerm t ht) j) t)) := by
  intro i j hij
  apply Metric.ball_disjoint_ball
  linarith [chosen_distance t ht hij]

def HasPacking (t : ℝ) (n : ℕ) : Prop :=
    2≤n ∧ ∃ σ : Equiv.Perm (Fin n), ∀ i j : Fin n, i≠j →
      2*t ≤ dist (plot σ i) (plot σ j)

theorem chosen_packing (t : ℝ) (ht : 1≤t) : HasPacking t (sizeParam t) :=
  ⟨size_ge_two t ht,chosenPerm t ht,fun _ _ hij => chosen_distance t ht hij⟩

theorem circle_upper (t : ℝ) (ht : 1≤t) :
    ∃ n : ℕ, 2≤n ∧ (n:ℝ) ≤ 2*Real.sqrt 3*t^2+16*t+17 ∧
    ∃ σ : Equiv.Perm (Fin n),
      (∀ i : Fin n, 1≤(plot σ i).fst ∧ (plot σ i).fst≤n ∧
        1≤(plot σ i).snd ∧ (plot σ i).snd≤n) ∧
      (∀ i j : Fin n, i≠j → 2*t ≤ dist (plot σ i) (plot σ j)) ∧
      Pairwise (fun i j : Fin n =>
        Disjoint (Metric.ball (plot σ i) t) (Metric.ball (plot σ j) t)) := by
  exact ⟨sizeParam t,size_ge_two t ht,size_bound t ht,chosenPerm t ht,
    plot_bounds _,fun _ _ hij => chosen_distance t ht hij,chosen_disjoint t ht⟩

def minimumSize (t : ℝ) (ht : 1≤t) : ℕ := by
  classical
  exact Nat.find (show ∃ n, HasPacking t n from ⟨sizeParam t,chosen_packing t ht⟩)

theorem minimumSize_spec (t : ℝ) (ht : 1≤t) : HasPacking t (minimumSize t ht) := by
  classical
  exact Nat.find_spec _

theorem minimumSize_upper (t : ℝ) (ht : 1≤t) :
    (minimumSize t ht:ℝ) ≤ 2*Real.sqrt 3*t^2+16*t+17 := by
  classical
  have h : minimumSize t ht ≤ sizeParam t := Nat.find_min' _ (chosen_packing t ht)
  exact le_trans (by exact_mod_cast h) (size_bound t ht)

end
end BHT

#print axioms BHT.sqrt3_bounds
#print axioms BHT.m_bounds
#print axioms BHT.h_error
#print axioms BHT.det_ge_two
#print axioms BHT.size_cast
#print axioms BHT.size_ge_two
#print axioms BHT.size_bound
#print axioms BHT.chosen_distance
#print axioms BHT.chosen_disjoint
#print axioms BHT.chosen_packing
#print axioms BHT.circle_upper
#print axioms BHT.minimumSize_spec
#print axioms BHT.minimumSize_upper
