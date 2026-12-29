import Mathlib.Tactic
namespace RadiusGrid
theorem even_grid_exists (r : ℝ) (hr : 0<r) (hr' : r<1/2) :
    ∃ k : ℕ, Even k ∧ 0<k ∧ r<1/(k:ℝ) ∧ 1/(k:ℝ)≤2*r := by
  let t : ℝ := 1/(2*r)
  have ht : 1<t := (lt_div_iff₀ (by positivity)).2 (by linarith)
  have hform : t*(2*r)=1 := by unfold t; field_simp
  have hex : ∃ k : ℕ, Even k ∧ 0<k ∧ t≤k ∧ (k:ℝ)<2*t := by
    by_cases h : t≤2
    · refine ⟨2,by decide,by decide,?_,?_⟩ <;> push_cast <;> linarith
    · let k : ℕ := 2*⌈t/2⌉₊
      have hceil := Nat.le_ceil (t/2)
      have hceil' := Nat.ceil_lt_add_one (show 0≤t/2 by linarith)
      have hk1 : t≤(k:ℝ) := by unfold k; push_cast; linarith
      have hk2 : (k:ℝ)<2*t := by unfold k; push_cast; linarith
      have hkpos : 0<k := by exact_mod_cast (show (0:ℝ)<k by linarith)
      exact ⟨k,even_iff_two_dvd.mpr (by unfold k; exact dvd_mul_right _ _),hkpos,hk1,hk2⟩
  obtain ⟨k,hk,hkpos,hk1,hk2⟩ := hex
  have hk' : (0:ℝ)<k := by exact_mod_cast hkpos
  refine ⟨k,hk,hkpos,(lt_div_iff₀ hk').2 ?_,(div_le_iff₀ hk').2 ?_⟩
  · nlinarith [mul_lt_mul_of_pos_right hk2 hr]
  · nlinarith [mul_le_mul_of_nonneg_right hk1 (show 0≤2*r by positivity)]
theorem real_grid_cover (k : ℕ) (hk : 0<k) (r x : ℝ)
    (hr : 0≤r) (hgap : 1/(k:ℝ)≤2*r) (hx : 0≤x) (hx1 : x≤1) :
    ∃ j : ℕ, j≤k ∧ |x-(j:ℝ)/k|≤r := by
  have hk' : (0:ℝ)<k := by exact_mod_cast hk
  let j := ⌊x*(k:ℝ)⌋₊
  have hj : (j:ℝ)≤x*k := Nat.floor_le (by positivity)
  have hj' : x*k<(j:ℝ)+1 := Nat.lt_floor_add_one _
  have hjk : j≤k := by exact_mod_cast (show (j:ℝ)≤k by nlinarith)
  have hjx : (j:ℝ)/k≤x := (div_le_iff₀ hk').2 hj
  by_cases h : x-(j:ℝ)/k≤r
  · exact ⟨j,hjk,by rwa [abs_of_nonneg (sub_nonneg.mpr hjx)]⟩
  · have hne : j≠k := by
      intro he
      apply h
      rw [he,div_self hk'.ne']
      linarith
    have hsucc : j+1≤k := by omega
    refine ⟨j+1,hsucc,?_⟩
    have h2 : x≤((j:ℝ)+1)/k := (le_div_iff₀ hk').2 hj'.le
    have h3 : ((j:ℝ)+1)/k - (j:ℝ)/k=1/k := by field_simp; ring
    rw [Nat.cast_add,Nat.cast_one,abs_of_nonpos (sub_nonpos.mpr h2),neg_sub]
    linarith
theorem same_parity_same_grid_edge (k i j : ℕ) (hk : 0<k)
    (hij : i≠j) (hpar : i%2=j%2) (r : ℝ) (hr : r<1/(k:ℝ)) :
    2*r < |(i:ℝ)/k-(j:ℝ)/k| := by
  have hk' : (0:ℝ)<k := by exact_mod_cast hk
  rcases lt_or_gt_of_ne hij with h|h
  · have hh : i+2≤ j := by omega
    have hh' : (i:ℝ)+2≤ j := by exact_mod_cast hh
    rw [abs_of_nonpos (sub_nonpos.mpr (div_le_div_of_nonneg_right (by linarith) hk'.le)),neg_sub,← sub_div]
    have h1 : 2/(k:ℝ)≤((j:ℝ)-i)/k := div_le_div_of_nonneg_right (by linarith) hk'.le
    exact lt_of_lt_of_le (by rw [show (2:ℝ)/k=2*(1/k) by ring]; linarith) h1
  · have hh : j+2≤ i := by omega
    have hh' : (j:ℝ)+2≤ i := by exact_mod_cast hh
    rw [abs_of_nonneg (sub_nonneg.mpr (div_le_div_of_nonneg_right (by linarith) hk'.le)),← sub_div]
    have h1 : 2/(k:ℝ)≤((i:ℝ)-j)/k := div_le_div_of_nonneg_right (by linarith) hk'.le
    exact lt_of_lt_of_le (by rw [show (2:ℝ)/k=2*(1/k) by ring]; linarith) h1
theorem endpoint_parity (k j : ℕ) (hk : Even k) (hj : j≤k) :
    (k-j)%2=j%2 := by
  rw [Nat.even_iff] at hk
  omega
theorem common_endpoint_separation (k i j : ℕ) (hk : 0<k) (hpar : i%2=j%2)
    (hne : 0 < i+j) (r : ℝ) (hr : r<1/(k:ℝ)) :
    2*r < (i:ℝ)/k+(j:ℝ)/k := by
  have h : 2≤ i+j := by omega
  have h' : (2:ℝ)≤(i:ℝ)+j := by exact_mod_cast h
  have hk' : (0:ℝ)<k := by exact_mod_cast hk
  rw [← add_div]
  have hh := div_le_div_of_nonneg_right h' hk'.le
  exact lt_of_lt_of_le (by rw [show (2:ℝ)/k=2*(1/k) by ring]; linarith) hh
theorem distinct_endpoint_separation (r x y : ℝ) (hr : r<1/2) (hx : 0≤x) (hy : 0≤y) :
    2*r < 1+x+y := by linarith
theorem subdivision_radius (r : ℝ) (hr : 1≤r) :
    ∃ L : ℕ, 2≤L ∧ r<(L:ℝ) ∧ (L:ℝ)≤2*r ∧ 1/2≤r/L ∧ r/L<1 := by
  let L := ⌊r⌋₊+1
  have h1 : r<(L:ℝ) := by unfold L; push_cast; exact Nat.lt_floor_add_one _
  have h2 : (L:ℝ)≤2*r := by
    have hh := Nat.floor_le (show 0≤r by linarith)
    unfold L
    push_cast
    linarith
  have hL : 2≤L := by
    by_contra! h
    have h' : (L:ℝ)≤1 := by exact_mod_cast (show L≤1 by omega)
    linarith
  have hLp : (0:ℝ)<L := by exact_mod_cast (show 0<L by omega)
  refine ⟨L,hL,h1,h2,(le_div_iff₀ hLp).2 ?_,(div_lt_iff₀ hLp).2 ?_⟩ <;> linarith
end RadiusGrid
#print axioms RadiusGrid.even_grid_exists
#print axioms RadiusGrid.real_grid_cover
#print axioms RadiusGrid.same_parity_same_grid_edge
#print axioms RadiusGrid.endpoint_parity
#print axioms RadiusGrid.common_endpoint_separation
#print axioms RadiusGrid.distinct_endpoint_separation
#print axioms RadiusGrid.subdivision_radius
