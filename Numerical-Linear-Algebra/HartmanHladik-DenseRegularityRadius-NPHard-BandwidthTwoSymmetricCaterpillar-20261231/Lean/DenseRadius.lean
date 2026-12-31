import Mathlib.Tactic
open scoped BigOperators
namespace DenseRadius
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
def Signs (z : ι → ℝ) : Prop := ∀ i, z i=1 ∨ z i= -1
def bilinear (A : Matrix ι ι ℝ) (y z : ι → ℝ) : ℝ :=
  ∑ i, y i * ∑ j, A i j*z j
omit [Fintype ι] [DecidableEq ι] in
theorem sign_abs (z : ι → ℝ) (hz : Signs z) (i : ι) : |z i|=1 := by
  rcases hz i with h|h <;> simp [h]
omit [Fintype ι] [DecidableEq ι] in
theorem sign_square (z : ι → ℝ) (hz : Signs z) (i : ι) : z i*z i=1 := by
  rcases hz i with h|h <;> simp [h]
omit [Fintype ι] [DecidableEq ι] in
theorem sign_le (z : ι → ℝ) (hz : Signs z) (i : ι) : -1≤z i ∧ z i≤1 := by
  rcases hz i with h|h <;> simp [h]
theorem row_dominance (A : Matrix ι ι ℝ) (z : ι → ℝ) (hz : Signs z) (i : ι)
    (h : ∑ j ∈ Finset.univ.erase i, |A i j| < A i i) :
    0<z i*(∑ j, A i j*z j) := by
  have ha : ∀ j, |A i j*z j|=|A i j| := by
    intro j
    simp [abs_mul,sign_abs z hz j]
  have hb : |∑ j ∈ Finset.univ.erase i, A i j*z j| ≤ ∑ j ∈ Finset.univ.erase i, |A i j| := by
    simpa only [ha] using (Finset.abs_sum_le_sum_abs (fun j => A i j*z j) (Finset.univ.erase i))
  rw [←Finset.sum_erase_add _ _ (Finset.mem_univ i)]
  rw [mul_add,show z i*(A i i*z i)=A i i by calc
    _=A i i*(z i*z i) := by ring
    _=_ := by rw [sign_square z hz i,mul_one]]
  have hc : |z i*(∑ j ∈ Finset.univ.erase i, A i j*z j)| ≤ ∑ j ∈ Finset.univ.erase i, |A i j| := by
    simpa [abs_mul,sign_abs z hz i] using hb
  linarith [(abs_le.mp hc).1]
theorem aligned_increases (c y z : ι → ℝ) (hy : Signs y) (hz : Signs z)
    (S : Finset ι) (h : ∀ i ∈ S, 0≤z i*c i) :
    ∑ i, y i*c i ≤ ∑ i, (if i∈S then z i else y i)*c i := by
  apply Finset.sum_le_sum
  intro i _
  by_cases hi : i∈S
  · simp only [hi,if_true]
    have hc := h i hi
    rcases hy i with hyi|hyi <;> rcases hz i with hzi|hzi <;>
      rw [hyi,hzi] <;> rw [hzi] at hc <;> linarith
  · simp [hi]

section Block
variable {m : ℕ}
abbrev Index (m : ℕ) := Fin m ⊕ Fin m
def W (a : Fin m → ℝ) : ℝ := ∑ i, a i
def weight (a : Fin m → ℝ) (z : Index m → ℝ) : ℝ := ∑ i, a i*z (Sum.inr i)
def spine (z : Index m → ℝ) : ℝ := ∑ i : Fin m, z (Sum.inl i)
def K (a : Fin m → ℝ) : ℝ := 2*(W a+1)^2
noncomputable def eta (m : ℕ) : ℝ := 1/(4*(m:ℝ))
noncomputable def limMatrix (a : Fin m → ℝ) : Matrix (Index m) (Index m) ℝ :=
  Matrix.fromBlocks
    (fun _ _ => -(eta m)^2) (fun _ j => eta m*a j)
    (fun i _ => eta m*a i) (fun i j => (if i=j then K a else 0)-a i*a j)
theorem weight_bound (a : Fin m → ℝ) (ha : ∀ i, 0≤a i) (z : Index m → ℝ) (hz : Signs z) :
    |weight a z|≤W a := by
  unfold weight W
  have h := Finset.abs_sum_le_sum_abs (fun i : Fin m => a i*z (Sum.inr i)) Finset.univ
  simpa [abs_mul,sign_abs z hz,abs_of_nonneg (ha _)] using h
theorem spine_bound (z : Index m → ℝ) (hz : Signs z) : |spine z|≤(m:ℝ) := by
  unfold spine
  simpa [sign_abs z hz] using Finset.abs_sum_le_sum_abs (fun i : Fin m => z (Sum.inl i)) Finset.univ
theorem eta_mul_card (hm : 0<m) : eta m*(m:ℝ)=1/4 := by
  unfold eta
  field_simp
theorem lim_row_spine (a : Fin m → ℝ) (z : Index m → ℝ) (i : Fin m) :
    (∑ j, limMatrix a (Sum.inl i) j*z j)= -(eta m)^2*spine z+eta m*weight a z := by
  rw [Fintype.sum_sum_type]
  simp only [limMatrix,Matrix.fromBlocks_apply₁₁,Matrix.fromBlocks_apply₁₂,spine,weight,Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  ring
theorem lim_row_leaf (a : Fin m → ℝ) (z : Index m → ℝ) (i : Fin m) :
    (∑ j, limMatrix a (Sum.inr i) j*z j)=eta m*a i*spine z+K a*z (Sum.inr i)-a i*weight a z := by
  rw [Fintype.sum_sum_type]
  simp only [limMatrix,Matrix.fromBlocks_apply₂₁,Matrix.fromBlocks_apply₂₂,sub_mul,Finset.sum_sub_distrib,
    spine,weight,Finset.mul_sum]
  have hs : (∑ j : Fin m, (if i=j then K a else 0)*z (Sum.inr j))=K a*z (Sum.inr i) := by
    simp only [ite_mul,zero_mul,Finset.sum_ite_eq,Finset.mem_univ,if_true]
  rw [hs]
  have he : (∑ j : Fin m, a i*a j*z (Sum.inr j))=(∑ j : Fin m,a i*(a j*z (Sum.inr j))) := by
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [he]
  ring
theorem leaf_row_aligned (a : Fin m → ℝ) (ha : ∀ i, 0≤a i) (hm : 0<m)
    (z : Index m → ℝ) (hz : Signs z) (i : Fin m) :
    0<z (Sum.inr i)*(∑ j, limMatrix a (Sum.inr i) j*z j) := by
  rw [lim_row_leaf]
  have hW : 0≤W a := Finset.sum_nonneg (fun i _ => ha i)
  have hi : a i≤W a := Finset.single_le_sum (fun i _ => ha i) (Finset.mem_univ i)
  have heta : 0≤eta m := by unfold eta; positivity
  have het := eta_mul_card hm
  have hZ := spine_bound z hz
  have hU := weight_bound a ha z hz
  have hb : |eta m*spine z-weight a z|≤W a+1/4 := by
    calc
      _ ≤ |eta m*spine z|+|weight a z| := abs_sub _ _
      _ ≤ eta m*(m:ℝ)+W a := by rw [abs_mul,abs_of_nonneg heta]; gcongr
      _ = _ := by rw [het]; ring
  have hprod : |z (Sum.inr i)*a i*(eta m*spine z-weight a z)|≤W a*(W a+1/4) := by
    calc
      _ = a i*|eta m*spine z-weight a z| := by rw [abs_mul,abs_mul,sign_abs z hz,abs_of_nonneg (ha i),one_mul]
      _ ≤ _ := by gcongr
  have hid : z (Sum.inr i)*(eta m*a i*spine z+K a*z (Sum.inr i)-a i*weight a z)=
    K a+z (Sum.inr i)*a i*(eta m*spine z-weight a z) := by
    calc
      _ = K a*(z (Sum.inr i)*z (Sum.inr i))+z (Sum.inr i)*a i*(eta m*spine z-weight a z) := by ring
      _ = _ := by rw [sign_square z hz,mul_one]
  rw [hid]
  have hlow := (abs_le.mp hprod).1
  unfold K
  nlinarith
def align (y z : Index m → ℝ) : Index m → ℝ := Sum.elim (fun i => y (Sum.inl i)) (fun i => z (Sum.inr i))
theorem align_signs (y z : Index m → ℝ) (hy : Signs y) (hz : Signs z) : Signs (align y z) := by
  intro i
  cases i with
  | inl i => exact hy _
  | inr i => exact hz _
theorem align_bilinear (a : Fin m → ℝ) (ha : ∀ i, 0≤a i) (hm : 0<m)
    (y z : Index m → ℝ) (hy : Signs y) (hz : Signs z) :
    bilinear (limMatrix a) y z≤bilinear (limMatrix a) (align y z) z := by
  unfold bilinear
  apply Finset.sum_le_sum
  intro i _
  cases i with
  | inl i => rfl
  | inr i =>
    change y (Sum.inr i)*_≤z (Sum.inr i)*_
    have hh := leaf_row_aligned a ha hm z hz i
    rcases hy (Sum.inr i) with hyi|hyi <;> rcases hz (Sum.inr i) with hzi|hzi <;>
      rw [hyi,hzi] <;> rw [hzi] at hh <;> linarith
theorem aligned_value (a : Fin m → ℝ) (y z : Index m → ℝ) (hz : Signs z) :
    bilinear (limMatrix a) (align y z) z=(m:ℝ)*K a-(weight a z)^2+
      eta m*(spine y+spine z)*weight a z-(eta m)^2*spine y*spine z := by
  unfold bilinear
  rw [Fintype.sum_sum_type]
  simp only [align,Sum.elim_inl,Sum.elim_inr,lim_row_spine,lim_row_leaf]
  have hs1 : (∑ i : Fin m, y (Sum.inl i)*(-(eta m)^2*spine z+eta m*weight a z))=
    spine y*(-(eta m)^2*spine z+eta m*weight a z) := by unfold spine; rw [Finset.sum_mul]
  have hs2 : (∑ i : Fin m, z (Sum.inr i)*(eta m*a i*spine z+K a*z (Sum.inr i)-a i*weight a z))=
    eta m*spine z*weight a z+(m:ℝ)*K a-(weight a z)^2 := by
    calc
      _ = ∑ i : Fin m, (eta m*spine z*(a i*z (Sum.inr i))+K a*(z (Sum.inr i)*z (Sum.inr i))-
        weight a z*(a i*z (Sum.inr i))) := by apply Finset.sum_congr rfl; intro i _; ring
      _ = _ := by
        simp only [sign_square z hz,mul_one,Finset.sum_sub_distrib,Finset.sum_add_distrib,
          ←Finset.mul_sum,Finset.sum_const,Finset.card_univ,Fintype.card_fin, nsmul_eq_mul,weight]
        ring
  rw [hs1,hs2]
  ring

theorem scaled_spine_bound (hm : 0<m) (z : Index m → ℝ) (hz : Signs z) :
    |eta m*spine z|≤1/4 := by
  have hn : 0≤eta m := by unfold eta; positivity
  rw [abs_mul,abs_of_nonneg hn,←eta_mul_card hm]
  exact mul_le_mul_of_nonneg_left (spine_bound z hz) hn
theorem weighted_integer (a : Fin m → ℤ) (z : Index m → ℝ) (hz : Signs z) :
    ∃ k : ℤ, (k:ℝ)=weight (fun i => a i) z := by
  classical
  let s : Fin m → ℤ := fun i => if z (Sum.inr i)=1 then 1 else -1
  have hs : ∀ i, (s i:ℝ)=z (Sum.inr i) := by
    intro i
    rcases hz (Sum.inr i) with h|h <;> norm_num [s,h]
  refine ⟨∑ i,a i*s i,?_⟩
  push_cast
  simp [weight,hs]
theorem aligned_gap (a : Fin m → ℤ) (hm : 0<m) (y z : Index m → ℝ)
    (hy : Signs y) (hz : Signs z) (hu : weight (fun i => a i) z≠0) :
    bilinear (limMatrix (fun i => a i)) (align y z) z ≤
      (m:ℝ)*K (fun i => a i)+1/16-1/2 := by
  rw [aligned_value _ _ _ hz]
  let U := weight (fun i => a i) z
  let Y := eta m*spine y
  let Z := eta m*spine z
  have hY : |Y|≤1/4 := scaled_spine_bound hm y hy
  have hZ : |Z|≤1/4 := scaled_spine_bound hm z hz
  obtain ⟨k,hk⟩ := weighted_integer a z hz
  have hk0 : k≠0 := by intro h; simp [h] at hk; exact hu hk.symm
  have hk1 : 1≤|k| := by
    rcases le_total 0 k with h|h
    · rw [abs_of_nonneg h]; omega
    · rw [abs_of_nonpos h]; omega
  have hU : 1≤|U| := by
    dsimp [U]
    rw [←hk,←Int.cast_abs]
    exact_mod_cast hk1
  have hYZ : |Y*Z|≤1/16 := by rw [abs_mul]; nlinarith [abs_nonneg Y,abs_nonneg Z,mul_nonneg (sub_nonneg.mpr hY) (sub_nonneg.mpr hZ)]
  have hcross : |(Y+Z)*U|≤(1/2)*|U| := by
    rw [abs_mul]
    apply mul_le_mul_of_nonneg_right _ (abs_nonneg U)
    linarith [abs_add_le Y Z]
  have hsq : U^2=|U|^2 := (sq_abs U).symm
  have hbound : -U^2+(Y+Z)*U-Y*Z≤1/16-1/2 := by
    have hc := (abs_le.mp hcross).2
    have hp := (abs_le.mp hYZ).1
    nlinarith [mul_nonneg (sub_nonneg.mpr hU) (by linarith : 0≤|U|+1/2)]
  change _≤_
  calc
    _ = (m:ℝ)*K (fun i => a i)+(-U^2+(Y+Z)*U-Y*Z) := by dsimp [U,Y,Z]; ring
    _ ≤ _ := by linarith
theorem limit_no_partition (a : Fin m → ℤ) (ha : ∀ i, 0≤a i) (hm : 0<m)
    (hn : ∀ s : Fin m → ℝ, Signs s → ∑ i, (a i:ℝ)*s i≠0)
    (y z : Index m → ℝ) (hy : Signs y) (hz : Signs z) :
    bilinear (limMatrix (fun i => a i)) y z ≤ (m:ℝ)*K (fun i => a i)+1/16-1/2 := by
  apply le_trans (align_bilinear _ (fun i => by exact_mod_cast ha i) hm y z hy hz)
  apply aligned_gap a hm y z hy hz
  exact hn (fun i => z (Sum.inr i)) (fun i => hz _)
theorem limit_yes_partition (a : Fin m → ℤ) (hm : 0<m)
    (s : Fin m → ℝ) (hs : Signs s) (hzero : ∑ i,(a i:ℝ)*s i=0) :
    ∃ y z : Index m → ℝ, Signs y ∧ Signs z ∧
      bilinear (limMatrix (fun i => a i)) y z=(m:ℝ)*K (fun i => a i)+1/16 := by
  let y : Index m → ℝ := Sum.elim (fun _ => 1) s
  let z : Index m → ℝ := Sum.elim (fun _ => -1) s
  have hy : Signs y := by intro i; cases i with | inl i => exact Or.inl rfl | inr i => exact hs i
  have hz : Signs z := by intro i; cases i with | inl i => exact Or.inr rfl | inr i => exact hs i
  have he : align y z=y := by funext i; cases i <;> rfl
  refine ⟨y,z,hy,hz,?_⟩
  rw [←he,aligned_value _ _ _ hz]
  have hW : weight (fun i => (a i:ℝ)) z=0 := hzero
  have hY : spine y=(m:ℝ) := by simp [spine,y]
  have hZ : spine z= -(m:ℝ) := by simp [spine,z]
  rw [hW,hY,hZ]
  have hh := eta_mul_card hm
  nlinarith
end Block

section Path
def energy (m : ℕ) (v : ℕ → ℝ) : ℝ :=
  ∑ i ∈ Finset.range (m-1), (v (i+1)-v i)^2
theorem energy_nonneg (m : ℕ) (v : ℕ → ℝ) : 0≤energy m v := by
  exact Finset.sum_nonneg fun _ _ => sq_nonneg _
theorem telescoping_segment (v : ℕ → ℝ) (i j : ℕ) (hij : i≤j) :
    ∑ k ∈ Finset.Ico i j, (v (k+1)-v k)=v j-v i := by
  rw [Finset.sum_Ico_eq_sub _ hij,Finset.sum_range_sub,Finset.sum_range_sub]
  ring
theorem gap_segment (m : ℕ) (v : ℕ → ℝ) (i j : ℕ) (hi : i<m) (hj : j<m) :
    (v i-v j)^2≤(m:ℝ)*energy m v := by
  have aux : ∀ x y : ℕ, x≤y → y<m → (v y-v x)^2≤(m:ℝ)*energy m v := by
    intro x y hxy hy
    have hs : Finset.Ico x y ⊆ Finset.range (m-1) := by
      intro k hk
      simp only [Finset.mem_Ico] at hk
      exact Finset.mem_range.mpr (by omega)
    have hc : ((Finset.Ico x y).card:ℝ)≤(m:ℝ) := by
      have hh := Finset.card_le_card hs
      simp only [Finset.card_range] at hh
      exact_mod_cast (show (Finset.Ico x y).card≤m by omega)
    have he : (∑ k ∈ Finset.Ico x y, (v (k+1)-v k)^2)≤energy m v :=
      Finset.sum_le_sum_of_subset_of_nonneg hs (fun k _ _ => sq_nonneg _)
    have hn : 0≤∑ k ∈ Finset.Ico x y, (v (k+1)-v k)^2 := Finset.sum_nonneg (fun k _ => sq_nonneg _)
    have h := Finset.sum_mul_sq_le_sq_mul_sq (Finset.Ico x y) (fun _ => (1:ℝ)) (fun k => v (k+1)-v k)
    simp only [one_mul,one_pow,Finset.sum_const, nsmul_eq_mul,mul_one,telescoping_segment v x y hxy] at h
    exact le_trans h (mul_le_mul hc he hn (by positivity))
  rcases le_total j i with h|h
  · exact aux j i h hi
  · have hh := aux i j h hj
    nlinarith
theorem pair_variance (m : ℕ) (v : ℕ → ℝ) :
    ∑ i ∈ Finset.range m, ∑ j ∈ Finset.range m, (v i-v j)^2 =
      2*(m:ℝ)*(∑ i ∈ Finset.range m, v i^2)-2*(∑ i ∈ Finset.range m,v i)^2 := by
  have hinner : ∀ i : ℕ, (∑ j ∈ Finset.range m,(v i-v j)^2)=
      (m:ℝ)*v i^2-2*v i*(∑ j ∈ Finset.range m,v j)+(∑ j ∈ Finset.range m,v j^2) := by
    intro i
    calc
      _ = ∑ j ∈ Finset.range m, (v i^2-2*v i*v j+v j^2) := by apply Finset.sum_congr rfl; intro j _; ring
      _ = _ := by simp [Finset.sum_add_distrib,Finset.sum_sub_distrib,←Finset.mul_sum]
  simp only [hinner,Finset.sum_add_distrib,Finset.sum_sub_distrib,←Finset.mul_sum,
    ←Finset.sum_mul,Finset.sum_const,Finset.card_range,nsmul_eq_mul]
  ring
theorem path_poincare (m : ℕ) (v : ℕ → ℝ) (hm : 0<m)
    (hzero : ∑ i ∈ Finset.range m,v i=0) :
    (∑ i ∈ Finset.range m,v i^2)≤(m:ℝ)^2*energy m v := by
  have hh : (∑ i ∈ Finset.range m, ∑ j ∈ Finset.range m,(v i-v j)^2) ≤
      ∑ i ∈ Finset.range m, ∑ j ∈ Finset.range m,(m:ℝ)*energy m v := by
    apply Finset.sum_le_sum
    intro i hi
    apply Finset.sum_le_sum
    intro j hj
    exact gap_segment m v i j (Finset.mem_range.mp hi) (Finset.mem_range.mp hj)
  rw [pair_variance,hzero] at hh
  simp only [Finset.sum_const,Finset.card_range,nsmul_eq_mul] at hh
  have hmpos : 0<(m:ℝ) := by exact_mod_cast hm
  have hin : (m:ℝ)*(∑ i ∈ Finset.range m,v i^2) ≤ (m:ℝ)*((m:ℝ)^2*energy m v) := by
    nlinarith [mul_nonneg (by positivity : 0≤(m:ℝ)^3) (energy_nonneg m v)]
  exact le_of_mul_le_mul_left hin hmpos
end Path

section Radius
variable {J : Type*} [Fintype J] [DecidableEq J]
def normOne (x : J → ℝ) : ℝ := ∑ i, |x i|
noncomputable def sgn (x : ℝ) : ℝ := if 0≤x then 1 else -1
theorem sgn_sign (x : ℝ) : sgn x=1 ∨ sgn x= -1 := by unfold sgn; split <;> simp
theorem sgn_mul (x : ℝ) : sgn x*x=|x| := by
  unfold sgn
  split
  · simp [abs_of_nonneg ‹0≤x›]
  · simp [abs_of_neg (lt_of_not_ge ‹¬0≤x›)]
omit [DecidableEq J] in
theorem bilinear_transpose_sum (A : Matrix J J ℝ) (y z : J → ℝ) :
    bilinear A y z = ∑ j, (∑ i, y i*A i j)*z j := by
  unfold bilinear
  simp only [Finset.mul_sum,Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring
omit [DecidableEq J] in
theorem dot_sign_bound (x y : J → ℝ) (hy : Signs y) : ∑ i, y i*x i≤normOne x := by
  unfold normOne
  apply Finset.sum_le_sum
  intro i _
  rcases hy i with h|h
  · rw [h,one_mul]; exact le_abs_self _
  · rw [h,neg_one_mul]; exact neg_le_abs _
omit [DecidableEq J] in
theorem dot_sgn (x : J → ℝ) : ∑ i, sgn (x i)*x i=normOne x := by
  simp [normOne,sgn_mul]
omit [DecidableEq J] in
theorem one_norm_pos (x : J → ℝ) (hx : x≠0) : 0<normOne x := by
  classical
  have he : ∃ i, x i≠0 := by
    by_contra! h
    exact hx (funext h)
  obtain ⟨i,hi⟩ := he
  have hb : |x i|≤normOne x := Finset.single_le_sum (fun j _ => abs_nonneg (x j)) (Finset.mem_univ i)
  exact lt_of_lt_of_le (abs_pos.mpr hi) hb
omit [DecidableEq J] in
theorem box_upper (B : Matrix J J ℝ) (b : J → ℝ) (r L : ℝ)
    (hr : 0≤r) (hb : ∀ i, |b i|≤r)
    (hB : ∀ y z : J → ℝ, Signs y → Signs z → bilinear B y z≤L) :
    normOne (B.mulVec b)≤r*L := by
  let y : J → ℝ := fun i => sgn ((B.mulVec b) i)
  let c : J → ℝ := fun j => ∑ i, y i*B i j
  let z : J → ℝ := fun j => sgn (c j)
  have hy : Signs y := fun i => sgn_sign _
  have hz : Signs z := fun i => sgn_sign _
  have he : normOne (B.mulVec b)=bilinear B y b := by
    unfold bilinear
    rw [←dot_sgn]
    rfl
  rw [he,bilinear_transpose_sum]
  change (∑ j, c j*b j)≤r*L
  calc
    _ ≤ ∑ j, r*(c j*z j) := by
      apply Finset.sum_le_sum
      intro j _
      have hc : c j*z j=|c j| := by dsimp [z]; rw [mul_comm]; exact sgn_mul _
      rw [hc]
      calc
        _ ≤ |c j*b j| := le_abs_self _
        _ = |c j| * |b j| := abs_mul _ _
        _ ≤ r * |c j| := by rw [mul_comm r]; exact mul_le_mul_of_nonneg_left (hb j) (abs_nonneg _)
    _ = r*bilinear B y z := by rw [←Finset.mul_sum,bilinear_transpose_sum]
    _ ≤ _ := mul_le_mul_of_nonneg_left (hB y z hy hz) hr
def EntryBound (E : Matrix J J ℝ) (r : ℝ) : Prop := ∀ i j, |E i j|≤r
omit [DecidableEq J] in
theorem perturbation_bound (E : Matrix J J ℝ) (x : J → ℝ) (r : ℝ) (_hr : 0≤r)
    (hE : EntryBound E r) (i : J) :
    |(E.mulVec x) i|≤r*normOne x := by
  unfold Matrix.mulVec dotProduct normOne
  calc
    _ ≤ ∑ j, |E i j*x j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j, r * |x j| := by
      apply Finset.sum_le_sum
      intro j _
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_right (hE i j) (abs_nonneg _)
    _ = _ := by rw [Finset.mul_sum]
theorem no_singular_perturbation (A B : Matrix J J ℝ) (hBA : B*A=1)
    (r L : ℝ) (hr : 0≤r) (hcut : r*L<1)
    (hB : ∀ y z : J → ℝ, Signs y → Signs z → bilinear B y z≤L)
    (E : Matrix J J ℝ) (hE : EntryBound E r) :
    ∀ x : J → ℝ, A.mulVec x=E.mulVec x → x=0 := by
  intro x hx
  by_contra hzero
  have hp := one_norm_pos x hzero
  have hnorm : x=B.mulVec (E.mulVec x) := by
    rw [←hx,Matrix.mulVec_mulVec,hBA,Matrix.one_mulVec]
  have hbox := box_upper B (E.mulVec x) (r*normOne x) L (by positivity)
    (fun i => perturbation_bound E x r hr hE i) hB
  rw [←hnorm] at hbox
  have hh : 0 < normOne x*(1-r*L) := mul_pos hp (by linarith)
  nlinarith
theorem singular_perturbation (A B : Matrix J J ℝ) (hAB : A*B=1)
    (r : ℝ) (hr : 0<r) (y z : J → ℝ) (hy : Signs y) (hz : Signs z)
    (h : 1/r < bilinear B y z) :
    ∃ E : Matrix J J ℝ, (∀ i j, |E i j|<r) ∧
      ∃ x : J → ℝ, x≠0 ∧ A.mulVec x=E.mulVec x := by
  let x := B.mulVec z
  have hL : bilinear B y z≤normOne x := dot_sign_bound x y hy
  have hp : 0<normOne x := lt_of_lt_of_le (by positivity : 0<1/r) (le_trans (le_of_lt h) hL)
  have hx : x≠0 := by intro he; simp [he,normOne] at hp
  let E : Matrix J J ℝ := fun i j => z i*sgn (x j)/normOne x
  have hE : ∀ i j, |E i j|<r := by
    intro i j
    change |z i*sgn (x j)/normOne x|<r
    rw [abs_div,abs_mul,sign_abs z hz,abs_of_nonneg hp.le]
    have hsign : |sgn (x j)|=1 := by rcases sgn_sign (x j) with h|h <;> simp [h]
    rw [hsign,one_mul,div_lt_iff₀ hp]
    have h' := (div_lt_iff₀ hr).mp (lt_of_lt_of_le h hL)
    nlinarith
  refine ⟨E,hE,x,hx,?_⟩
  have hAx : A.mulVec x=z := by simp [x,Matrix.mulVec_mulVec,hAB]
  rw [hAx]
  funext i
  change z i=∑ j, (z i*sgn (x j)/normOne x)*x j
  calc
    _ = (z i/normOne x)*normOne x := by field_simp
    _ = ∑ j, (z i/normOne x)*(sgn (x j)*x j) := by rw [←dot_sgn,Finset.mul_sum]
    _ = _ := by apply Finset.sum_congr rfl; intro j _; ring
end Radius

section Laplacian
variable {m : ℕ}
def prev (i : Fin (m-1)) : Fin m := ⟨i.val,by omega⟩
def next (i : Fin (m-1)) : Fin m := ⟨i.val+1,by omega⟩
def incidence (m : ℕ) : Matrix (Fin (m-1)) (Fin m) ℝ :=
  fun i j => (if next i=j then 1 else 0)-(if prev i=j then 1 else 0)
def pathLap (m : ℕ) : Matrix (Fin m) (Fin m) ℝ := (incidence m).transpose*incidence m
def extend (v : Fin m → ℝ) (i : ℕ) : ℝ := if h : i<m then v ⟨i,h⟩ else 0
theorem incidence_action (v : Fin m → ℝ) (i : Fin (m-1)) :
    (incidence m).mulVec v i=v (next i)-v (prev i) := by
  unfold Matrix.mulVec dotProduct incidence
  simp only [sub_mul,Finset.sum_sub_distrib,ite_mul,one_mul,zero_mul,Finset.sum_ite_eq,Finset.mem_univ,if_true]
theorem incidence_one (m : ℕ) : (incidence m).mulVec (fun _ => 1)=0 := by
  funext i
  rw [incidence_action]
  simp
theorem lap_one (m : ℕ) : (pathLap m).mulVec (fun _ => 1)=0 := by
  rw [pathLap,←Matrix.mulVec_mulVec,incidence_one,Matrix.mulVec_zero]
theorem lap_energy (v : Fin m → ℝ) :
    v ⬝ᵥ (pathLap m).mulVec v= ∑ i : Fin (m-1), (v (next i)-v (prev i))^2 := by
  rw [pathLap,←Matrix.mulVec_mulVec,Matrix.dotProduct_mulVec]
  have he : Matrix.vecMul v (incidence m).transpose=(incidence m).mulVec v := by
    funext i
    unfold Matrix.vecMul Matrix.mulVec dotProduct
    simp only [Matrix.transpose_apply]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [he]
  simp [dotProduct,incidence_action,pow_two]
theorem lap_symmetric (m : ℕ) : (pathLap m).transpose=pathLap m := by
  simp [pathLap,Matrix.transpose_mul]
theorem lap_sum_zero (v : Fin m → ℝ) : ∑ i, (pathLap m).mulVec v i=0 := by
  have he : ((fun _ => (1:ℝ)) : Fin m → ℝ) ⬝ᵥ (pathLap m).mulVec v=0 := by
    rw [Matrix.dotProduct_mulVec]
    have h : Matrix.vecMul (fun _ => 1) (pathLap m)=0 := by
      have hh := lap_one m
      funext i
      change (∑ j, 1 * pathLap m j i)=0
      have hpoint : ∑ j, pathLap m i j*1=0 := congrFun hh i
      have hs : ∀ j, pathLap m j i=pathLap m i j := by
        intro j
        exact congrFun (congrFun (lap_symmetric m) i) j
      simpa [hs] using hpoint
    rw [h]
    simp [dotProduct]
  simpa [dotProduct] using he
theorem lap_poincare (v : Fin m → ℝ) (hm : 0<m) (hz : ∑ i,v i=0) :
    (∑ i,v i^2)≤(m:ℝ)^2*(v ⬝ᵥ (pathLap m).mulVec v) := by
  have he : ∀ i : Fin m, extend v i=v i := by intro i; simp [extend,i.isLt]
  have hb := path_poincare m (extend v) hm (by rw [←Fin.sum_univ_eq_sum_range]; simpa [he] using hz)
  rw [←Fin.sum_univ_eq_sum_range] at hb
  have hd : energy m (extend v)=∑ i : Fin (m-1),(v (next i)-v (prev i))^2 := by
    unfold energy
    rw [←Fin.sum_univ_eq_sum_range]
    apply Finset.sum_congr rfl
    intro i _
    simp [extend,prev,next,show i.val<m by omega,show i.val+1<m by omega]
  rw [hd] at hb
  simpa [he,lap_energy] using hb

theorem incidence_apply_zero (r : Fin (m-1)) (i : Fin m)
    (h1 : prev r≠i) (h2 : next r≠i) : incidence m r i=0 := by simp [incidence,h1,h2]
theorem lap_offdiag_zero (i j : Fin m) (hne : i≠j)
    (h1 : i.val+1≠j.val) (h2 : j.val+1≠i.val) : pathLap m i j=0 := by
  unfold pathLap
  rw [Matrix.mul_apply]
  apply Finset.sum_eq_zero
  intro r _
  simp only [Matrix.transpose_apply]
  by_cases hi : prev r=i ∨ next r=i
  · have hj1 : prev r≠j := by
      intro hh
      rcases hi with hi|hi
      · exact hne (hi.symm.trans hh)
      · have hval := congrArg Fin.val hi
        have hval' := congrArg Fin.val hh
        simp [prev,next] at *
        omega
    have hj2 : next r≠j := by
      intro hh
      rcases hi with hi|hi
      · have hval := congrArg Fin.val hi
        have hval' := congrArg Fin.val hh
        simp [prev,next] at *
        omega
      · exact hne (hi.symm.trans hh)
    rw [incidence_apply_zero r j hj1 hj2,mul_zero]
  · rw [incidence_apply_zero r i (fun h=>hi (Or.inl h)) (fun h=>hi (Or.inr h)),zero_mul]
theorem lap_offdiag_next (i j : Fin m) (h : i.val+1=j.val) : pathLap m i j= -1 := by
  let r : Fin (m-1) := ⟨i.val,by omega⟩
  have hprev : prev r=i := Fin.ext rfl
  have hnext : next r=j := Fin.ext h
  have hn : i≠j := by intro he; have := congrArg Fin.val he; omega
  unfold pathLap
  rw [Matrix.mul_apply,Finset.sum_eq_single r]
  · simp [Matrix.transpose_apply,incidence,hprev,hnext,hn,Ne.symm hn]
  · intro s _ hsr
    simp only [Matrix.transpose_apply]
    by_cases hs : prev s=i
    · exfalso
      apply hsr
      apply Fin.ext
      have hh := congrArg Fin.val hs
      exact hh
    · by_cases ht : next s=i
      · have hsj1 : prev s≠j := by
          intro hh
          have hh1 := congrArg Fin.val ht
          have hh2 := congrArg Fin.val hh
          simp [prev,next] at *
          omega
        have hsj2 : next s≠j := fun hh => hn (ht.symm.trans hh)
        rw [incidence_apply_zero s j hsj1 hsj2,mul_zero]
      · rw [incidence_apply_zero s i hs ht,zero_mul]
  · simp
theorem lap_offdiag (i j : Fin m) (hne : i≠j) :
    pathLap m i j=if i.val+1=j.val ∨ j.val+1=i.val then -1 else 0 := by
  by_cases h1 : i.val+1=j.val
  · rw [lap_offdiag_next i j h1]; simp [h1]
  · by_cases h2 : j.val+1=i.val
    · have hsym : pathLap m i j=pathLap m j i := congrFun (congrFun (lap_symmetric m) j) i
      rw [hsym,lap_offdiag_next j i h2]
      simp [h2]
    · rw [lap_offdiag_zero i j hne h1 h2]
      simp [h1,h2]
end Laplacian

section Shift
variable {m : ℕ}
noncomputable def shift (m : ℕ) (T : ℝ) : Matrix (Fin m) (Fin m) ℝ :=
  T • pathLap m-(1/(m:ℝ)) • (1 : Matrix (Fin m) (Fin m) ℝ)
def sqnorm (v : Fin m → ℝ) : ℝ := ∑ i,v i^2
theorem sqnorm_nonneg (v : Fin m → ℝ) : 0≤sqnorm v := Finset.sum_nonneg fun _ _ => sq_nonneg _
theorem sqnorm_eq_zero (v : Fin m → ℝ) (h : sqnorm v=0) : v=0 := by
  funext i
  have hi : v i^2≤sqnorm v := Finset.single_le_sum (fun j _ => sq_nonneg (v j)) (Finset.mem_univ i)
  rw [h] at hi
  have hv : v i=0 := by nlinarith
  exact hv
theorem dot_self (v : Fin m → ℝ) : v ⬝ᵥ v=sqnorm v := by simp [dotProduct,sqnorm,pow_two]
theorem shift_sum (v : Fin m → ℝ) (T : ℝ) :
    ∑ i, (shift m T).mulVec v i= -(1/(m:ℝ))*(∑ i,v i) := by
  rw [shift,Matrix.sub_mulVec,Matrix.smul_mulVec,Matrix.smul_mulVec,Matrix.one_mulVec]
  simp [Pi.sub_apply,Finset.sum_sub_distrib,←Finset.mul_sum,lap_sum_zero]
theorem shift_dot (v : Fin m → ℝ) (T : ℝ) :
    v ⬝ᵥ (shift m T).mulVec v=T*(v ⬝ᵥ (pathLap m).mulVec v)-(1/(m:ℝ))*sqnorm v := by
  rw [shift,Matrix.sub_mulVec,Matrix.smul_mulVec,Matrix.smul_mulVec,Matrix.one_mulVec,
    dotProduct_sub,dotProduct_smul,dotProduct_smul,dot_self]
  rfl
theorem shift_coercive (v : Fin m → ℝ) (T : ℝ) (hm : 0<m) (hT : 0≤T)
    (hz : ∑ i,v i=0) :
    (T/(m:ℝ)^2-1/(m:ℝ))*sqnorm v≤v ⬝ᵥ (shift m T).mulVec v := by
  have hp : 0<(m:ℝ)^2 := by positivity
  have h := lap_poincare v hm hz
  change sqnorm v≤_ at h
  have h' : sqnorm v/(m:ℝ)^2 ≤ v ⬝ᵥ (pathLap m).mulVec v := (div_le_iff₀ hp).mpr (by simpa [mul_comm] using h)
  rw [shift_dot]
  have hh := mul_le_mul_of_nonneg_left h' hT
  calc
    _ = T*(sqnorm v/(m:ℝ)^2)-(1/(m:ℝ))*sqnorm v := by ring
    _ ≤ _ := by linarith
theorem shift_unit (m : ℕ) (T : ℝ) (hm : 0<m) (hT : 0≤T)
    (hc : 0<T/(m:ℝ)^2-1/(m:ℝ)) : IsUnit (shift m T) := by
  apply Matrix.mulVec_injective_iff_isUnit.mp
  intro x y hxy
  have hh : (shift m T).mulVec (x-y)=0 := by rw [Matrix.mulVec_sub,hxy]; simp
  have hs := shift_sum (x-y) T
  rw [hh] at hs
  have hmR : (m:ℝ)≠0 := by positivity
  have hmean : ∑ i,(x-y) i=0 := by
    simp only [Pi.zero_apply,Finset.sum_const_zero,zero_eq_neg,neg_mul] at hs
    rcases mul_eq_zero.mp hs with h|h
    · exact False.elim ((div_ne_zero one_ne_zero hmR) h)
    · exact h
  have hco := shift_coercive (x-y) T hm hT hmean
  rw [hh] at hco
  simp only [dotProduct_zero] at hco
  have hn : sqnorm (x-y)=0 := by
    have h0 := sqnorm_nonneg (x-y)
    exact le_antisymm (nonpos_of_mul_nonpos_right hco hc) h0
  exact sub_eq_zero.mp (sqnorm_eq_zero _ hn)
noncomputable def correction (m : ℕ) (T : ℝ) : Matrix (Fin m) (Fin m) ℝ :=
  (shift m T)⁻¹ + Matrix.of (fun _ _ => (1:ℝ))
theorem correction_action (m : ℕ) (T : ℝ) (hm : 0<m) (hT : 0≤T)
    (hc : 0<T/(m:ℝ)^2-1/(m:ℝ)) (v : Fin m → ℝ) :
    (shift m T).mulVec ((correction m T).mulVec v)=
      v-(fun _ => (∑ i,v i)/(m:ℝ)) := by
  have hu := (Matrix.isUnit_iff_isUnit_det _).mp (shift_unit m T hm hT hc)
  rw [correction,Matrix.add_mulVec,Matrix.mulVec_add,Matrix.mulVec_mulVec,Matrix.mul_nonsing_inv _ hu,Matrix.one_mulVec]
  have h1 : (Matrix.of (fun _ _ => (1:ℝ)) : Matrix (Fin m) (Fin m) ℝ).mulVec v =
      (∑ i,v i) • (fun _ => (1:ℝ)) := by
    funext i
    simp [Matrix.mulVec,dotProduct]
  -- the constant subspace has eigenvalue -1/m
  rw [h1,Matrix.mulVec_smul,shift,Matrix.sub_mulVec,Matrix.smul_mulVec,Matrix.smul_mulVec,lap_one,Matrix.one_mulVec]
  funext i
  simp [div_eq_mul_inv]
  ring
theorem correction_mean_zero (m : ℕ) (T : ℝ) (hm : 0<m) (hT : 0≤T)
    (hc : 0<T/(m:ℝ)^2-1/(m:ℝ)) (v : Fin m → ℝ) :
    ∑ i, (correction m T).mulVec v i=0 := by
  have hs := shift_sum ((correction m T).mulVec v) T
  rw [correction_action m T hm hT hc v] at hs
  simp only [Pi.sub_apply,Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at hs
  have hmR : (m:ℝ)≠0 := by positivity
  have h0 : (∑ i,v i)-(m:ℝ)*((∑ i,v i)/(m:ℝ))=0 := by field_simp; ring
  rw [h0] at hs
  have hh := (mul_eq_zero.mp hs.symm)
  rcases hh with hh|hh
  · exact False.elim ((neg_ne_zero.mpr (div_ne_zero one_ne_zero hmR)) hh)
  · exact hh
theorem correction_quadratic (m : ℕ) (T : ℝ) (hm : 0<m) (hT : 0≤T)
    (hc : 0<T/(m:ℝ)^2-1/(m:ℝ)) (v : Fin m → ℝ) :
    (T/(m:ℝ)^2-1/(m:ℝ))*sqnorm ((correction m T).mulVec v)≤
      ((correction m T).mulVec v) ⬝ᵥ v := by
  have hg := correction_mean_zero m T hm hT hc v
  have hh := shift_coercive ((correction m T).mulVec v) T hm hT hg
  rw [correction_action m T hm hT hc v,dotProduct_sub] at hh
  have h0 : ((correction m T).mulVec v) ⬝ᵥ (fun _ => (∑ i,v i)/(m:ℝ))=0 := by
    simp [dotProduct,←Finset.sum_mul,hg]
  rw [h0,sub_zero] at hh
  exact hh
end Shift

section Caterpillar
variable {m : ℕ}
abbrev Mat (m : ℕ) := Matrix (Fin m) (Fin m) ℝ
noncomputable def catCenter (S D : Mat m) (k e : ℝ) : Matrix (Index m) (Index m) ℝ :=
  Matrix.fromBlocks
    ((e⁻¹)^2 • (S+k⁻¹ • (D*D))) ((e⁻¹*k⁻¹) • D)
    ((e⁻¹*k⁻¹) • D) (k⁻¹ • (1:Mat m))
noncomputable def catInverse (S D : Mat m) (k e : ℝ) : Matrix (Index m) (Index m) ℝ :=
  Matrix.fromBlocks
    (e^2 • S) ((-e) • (S*D))
    ((-e) • (D*S)) (k • (1:Mat m)+D*S*D)
theorem cat_left_inverse (S R D : Mat m) (k e : ℝ)
    (hk : k≠0) (he : e≠0) (hSR : S*R=1) :
    catCenter S D k e * catInverse R D k e=1 := by
  unfold catCenter catInverse
  rw [Matrix.fromBlocks_multiply,←Matrix.fromBlocks_one,Matrix.fromBlocks_inj]
  simp only [Matrix.smul_mul,Matrix.mul_smul,smul_smul,mul_one,one_mul,mul_add,add_mul,smul_add,
    Matrix.mul_smul,Matrix.smul_mul,hSR]
  have h1 : e^2*e⁻¹^2=1 := by field_simp
  have h2 : e^2*(e⁻¹^2*k⁻¹)=k⁻¹ := by field_simp
  have h3 : -e*(e⁻¹*k⁻¹)= -k⁻¹ := by field_simp
  have h4 : -e*e⁻¹^2= -e⁻¹ := by field_simp
  have h5 : -e*(e⁻¹^2*k⁻¹)= -(e⁻¹*k⁻¹) := by field_simp
  have h6 : k*(e⁻¹*k⁻¹)=e⁻¹ := by field_simp
  have h7 : e^2*(e⁻¹*k⁻¹)=e*k⁻¹ := by field_simp
  have h8 : -e*k⁻¹= -(e*k⁻¹) := by ring
  have h9 : k*k⁻¹=1 := mul_inv_cancel₀ hk
  rw [h1,h2,h3,h4,h5,h6,h7,h8,h9]
  have hh : S*(R*D)=D := by rw [←Matrix.mul_assoc,hSR,one_mul]
  simp only [hh,Matrix.mul_assoc,one_smul,neg_smul]
  exact ⟨by abel,by abel,by abel,by abel⟩

theorem cat_right_inverse (S R D : Mat m) (k e : ℝ)
    (hk : k≠0) (he : e≠0) (hSR : S*R=1) :
    catInverse R D k e * catCenter S D k e=1 :=
  mul_eq_one_comm.mp (cat_left_inverse S R D k e hk he hSR)
noncomputable def liftVec (a : Fin m → ℝ) (z : Index m → ℝ) : Fin m → ℝ :=
    fun i => eta m*z (Sum.inl i)-a i*z (Sum.inr i)
theorem correction_sqnorm (m : ℕ) (T : ℝ) (hm : 0<m) (hT : 0≤T)
    (hc : 0<T/(m:ℝ)^2-1/(m:ℝ)) (v : Fin m → ℝ) :
    (T/(m:ℝ)^2-1/(m:ℝ))^2*sqnorm ((correction m T).mulVec v)≤sqnorm v := by
  let c := T/(m:ℝ)^2-1/(m:ℝ)
  let u := (correction m T).mulVec v
  have hco : c*sqnorm u≤u ⬝ᵥ v := correction_quadratic m T hm hT hc v
  have hu := sqnorm_nonneg u
  have hv := sqnorm_nonneg v
  have hCS : (u ⬝ᵥ v)^2≤sqnorm u*sqnorm v :=
    Finset.sum_mul_sq_le_sq_mul_sq Finset.univ u v
  by_cases h0 : sqnorm u=0
  · simp [u] at h0
    simp [h0,hv]
  · have hpos : 0<sqnorm u := lt_of_le_of_ne hu (Ne.symm h0)
    have hsq : (c*sqnorm u)^2≤(u ⬝ᵥ v)^2 := by
      gcongr
    have hh := le_trans hsq hCS
    have hfin : (c^2*sqnorm u)*sqnorm u≤sqnorm v*sqnorm u := by nlinarith
    exact le_of_mul_le_mul_right hfin hpos
theorem correction_cross (m : ℕ) (T : ℝ) (hm : 0<m) (hT : 0≤T)
    (hc : 0<T/(m:ℝ)^2-1/(m:ℝ)) (u v : Fin m → ℝ) (B : ℝ)
    (hB : 0≤B) (hu : sqnorm u≤B) (hv : sqnorm v≤B) :
    |u ⬝ᵥ (correction m T).mulVec v|≤B/(T/(m:ℝ)^2-1/(m:ℝ)) := by
  let c := T/(m:ℝ)^2-1/(m:ℝ)
  let z := (correction m T).mulVec v
  have hC : c^2*sqnorm z≤sqnorm v := correction_sqnorm m T hm hT hc v
  have hCS : (u ⬝ᵥ z)^2≤sqnorm u*sqnorm z :=
    Finset.sum_mul_sq_le_sq_mul_sq Finset.univ u z
  have hsq : (c*(u ⬝ᵥ z))^2≤B^2 := calc
    _ = c^2*(u ⬝ᵥ z)^2 := by ring
    _ ≤ c^2*(sqnorm u*sqnorm z) := mul_le_mul_of_nonneg_left hCS (sq_nonneg c)
    _ = sqnorm u*(c^2*sqnorm z) := by ring
    _ ≤ B*B := mul_le_mul hu (le_trans hC hv) (mul_nonneg (sq_nonneg c) (sqnorm_nonneg z)) hB
    _ = _ := by ring
  have hle : |c*(u ⬝ᵥ z)|≤B := by
    rw [←sq_abs (c*(u ⬝ᵥ z))] at hsq
    nlinarith [abs_nonneg (c*(u ⬝ᵥ z))]
  rw [abs_mul,abs_of_nonneg hc.le] at hle
  exact (le_div_iff₀ hc).mpr (by simpa [mul_comm] using hle)
theorem liftVec_bound (a : Fin m → ℝ) (ha : ∀ i, 0≤a i) (hm : 0<m)
    (z : Index m → ℝ) (hz : Signs z) :
    sqnorm (liftVec a z)≤(W a+1/4)^2 := by
  have heta : 0≤eta m := by unfold eta; positivity
  have hs : ∀ i, |liftVec a z i|≤eta m+a i := by
    intro i
    calc
      _ ≤ |eta m*z (Sum.inl i)|+|a i*z (Sum.inr i)| := abs_sub _ _
      _ = _ := by rw [abs_mul,abs_mul,abs_of_nonneg heta,abs_of_nonneg (ha i),sign_abs z hz,sign_abs z hz]; ring
  have hsum : ∑ i, |liftVec a z i|≤W a+1/4 := calc
    _ ≤ ∑ i, (eta m+a i) := Finset.sum_le_sum (fun i _ => hs i)
    _ = _ := by
      simp only [Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,W]
      rw [mul_comm (m:ℝ),eta_mul_card hm]
      ring
  have hW : 0≤W a := Finset.sum_nonneg (fun i _ => ha i)
  have hsquare : ∀ i, (liftVec a z i)^2≤|liftVec a z i| * (∑ j, |liftVec a z j|) := by
    intro i
    rw [←sq_abs]
    have hb : |liftVec a z i|≤∑ j, |liftVec a z j| :=
      Finset.single_le_sum (f:=fun j : Fin m => |liftVec a z j|) (fun j _ => abs_nonneg _) (Finset.mem_univ i)
    simpa [pow_two] using mul_le_mul_of_nonneg_left hb (abs_nonneg (liftVec a z i))
  unfold sqnorm
  calc
    _ ≤ ∑ i, |liftVec a z i| * (∑ j, |liftVec a z j|) := Finset.sum_le_sum (fun i _ => hsquare i)
    _ = (∑ i, |liftVec a z i|)^2 := by rw [←Finset.sum_mul,pow_two]
    _ ≤ _ := by
      have h0 : 0≤∑ i, |liftVec a z i| := Finset.sum_nonneg (fun i _ => abs_nonneg _)
      nlinarith

theorem cat_bilinear (a : Fin m → ℝ) (R : Mat m) (y z : Index m → ℝ) :
    bilinear (catInverse R (Matrix.diagonal a) (K a) (eta m)) y z =
      (liftVec a y) ⬝ᵥ R.mulVec (liftVec a z) + K a*(∑ i : Fin m, y (Sum.inr i)*z (Sum.inr i)) := by
  let D := Matrix.diagonal a
  let e := eta m
  let yl : Fin m → ℝ := y ∘ Sum.inl
  let yr : Fin m → ℝ := y ∘ Sum.inr
  let zl : Fin m → ℝ := z ∘ Sum.inl
  let zr : Fin m → ℝ := z ∘ Sum.inr
  have hv (x : Index m → ℝ) : liftVec a x=e • (x ∘ Sum.inl)-D.mulVec (x ∘ Sum.inr) := by
    funext i
    simp [liftVec,e,D,Matrix.mulVec_diagonal]
  have hD (x v : Fin m → ℝ) : x ⬝ᵥ D.mulVec v = D.mulVec x ⬝ᵥ v := by
    unfold dotProduct
    apply Finset.sum_congr rfl
    intro i _
    simp only [D,Matrix.mulVec_diagonal]
    ring
  change y ⬝ᵥ (catInverse R D (K a) e).mulVec z=_
  rw [catInverse,Matrix.fromBlocks_mulVec]
  unfold dotProduct
  rw [Fintype.sum_sum_type]
  change (∑ i, yl i * ((e^2 • R).mulVec zl+((-e) • (R*D)).mulVec zr) i)+
    (∑ i, yr i * (((-e) • (D*R)).mulVec zl+(K a • (1:Mat m)+D*R*D).mulVec zr) i)=_
  change (yl ⬝ᵥ ((e^2 • R).mulVec zl+((-e) • (R*D)).mulVec zr))+
    (yr ⬝ᵥ (((-e) • (D*R)).mulVec zl+(K a • (1:Mat m)+D*R*D).mulVec zr))=
    (liftVec a y) ⬝ᵥ R.mulVec (liftVec a z)+K a*(yr ⬝ᵥ zr)
  simp only [hv,Matrix.smul_mulVec,←Matrix.mulVec_mulVec,Matrix.add_mulVec,Matrix.one_mulVec,
    Matrix.mulVec_sub,Matrix.mulVec_smul,dotProduct_add,dotProduct_sub,dotProduct_smul,
    sub_dotProduct,smul_dotProduct,hD]
  dsimp only [yl,yr,zl,zr]
  simp only [smul_eq_mul]
  ring
theorem lim_inverse_eq (a : Fin m → ℝ) :
    limMatrix a=catInverse (-(Matrix.of (fun _ _ => (1:ℝ)))) (Matrix.diagonal a) (K a) (eta m) := by
  unfold limMatrix catInverse
  rw [Matrix.fromBlocks_inj]
  refine ⟨?_,?_,?_,?_⟩
  · ext i j
    simp [Matrix.smul_apply]
  · ext i j
    simp [Matrix.smul_apply,Matrix.mul_diagonal]
  · ext i j
    simp [Matrix.smul_apply,Matrix.diagonal_mul]
  · ext i j
    simp [Matrix.add_apply,Matrix.smul_apply,Matrix.one_apply,
      Matrix.diagonal_mul,Matrix.mul_diagonal]
    split <;> ring
theorem cat_correction_identity (a : Fin m → ℝ) (T : ℝ) (y z : Index m → ℝ) :
    bilinear (catInverse (shift m T)⁻¹ (Matrix.diagonal a) (K a) (eta m)) y z -
      bilinear (limMatrix a) y z =
      (liftVec a y) ⬝ᵥ (correction m T).mulVec (liftVec a z) := by
  rw [lim_inverse_eq,cat_bilinear,cat_bilinear,correction,Matrix.add_mulVec,
    dotProduct_add,Matrix.neg_mulVec,dotProduct_neg]
  ring

noncomputable def Tval (a : Fin m → ℝ) : ℝ := 16*(m:ℝ)^2*(W a+1)^2
noncomputable def beta (a : Fin m → ℝ) : ℝ := (m:ℝ)*K a+1/16-1/4
theorem scalar_parameters (a : Fin m → ℝ) (ha : ∀ i, 0≤a i) (hm : 2≤m) :
    0<K a ∧ 0<eta m ∧ 0<Tval a ∧ 0<beta a ∧
    0<Tval a/(m:ℝ)^2-1/(m:ℝ) ∧
    (W a+1/4)^2/(Tval a/(m:ℝ)^2-1/(m:ℝ))<1/8 := by
  have hW : 0≤W a := Finset.sum_nonneg (fun i _ => ha i)
  have hmR : (2:ℝ)≤(m:ℝ) := by exact_mod_cast hm
  have hmpos : 0<(m:ℝ) := by linarith
  have hm2 : 0<(m:ℝ)^2 := by positivity
  have hK : 0<K a := by unfold K; positivity
  have he : 0<eta m := by unfold eta; positivity
  have hT : 0<Tval a := by unfold Tval; positivity
  have hbeta : 0<beta a := by
    unfold beta K
    have hh : 1≤(W a+1)^2 := by nlinarith
    have hp : 4≤(m:ℝ)*(2*(W a+1)^2) := by nlinarith [mul_nonneg (sub_nonneg.mpr hmR) (by linarith : 0≤2*(W a+1)^2-2)]
    linarith
  have hT' : Tval a/(m:ℝ)^2=16*(W a+1)^2 := by unfold Tval; field_simp
  have hinv : 1/(m:ℝ)≤1/2 := by rw [div_le_div_iff₀ hmpos (by norm_num)]; linarith
  have hc : 0<Tval a/(m:ℝ)^2-1/(m:ℝ) := by rw [hT']; nlinarith
  refine ⟨hK,he,hT,hbeta,hc,?_⟩
  rw [div_lt_iff₀ hc,hT']
  nlinarith
noncomputable def outputCenter (a : Fin m → ℝ) : Matrix (Index m) (Index m) ℝ :=
  beta a • catCenter (shift m (Tval a)) (Matrix.diagonal a) (K a) (eta m)
noncomputable def outputInverse (a : Fin m → ℝ) : Matrix (Index m) (Index m) ℝ :=
  (beta a)⁻¹ • catInverse (shift m (Tval a))⁻¹ (Matrix.diagonal a) (K a) (eta m)
theorem output_inverse (a : Fin m → ℝ) (ha : ∀ i, 0≤a i) (hm : 2≤m) :
    outputCenter a*outputInverse a=1 ∧ outputInverse a*outputCenter a=1 := by
  obtain ⟨hK,he,hT,hbeta,hc,_⟩ := scalar_parameters a ha hm
  have hu := (Matrix.isUnit_iff_isUnit_det _).mp (shift_unit m (Tval a) (by omega) hT.le hc)
  have hSI := Matrix.mul_nonsing_inv (shift m (Tval a)) hu
  have h := cat_left_inverse _ _ (Matrix.diagonal a) _ _ hK.ne' he.ne' hSI
  have h' : outputCenter a*outputInverse a=1 := by
    unfold outputCenter outputInverse
    rw [Matrix.smul_mul,Matrix.mul_smul,smul_smul,mul_inv_cancel₀ hbeta.ne',one_smul,h]
  exact ⟨h',mul_eq_one_comm.mp h'⟩
theorem cat_error (a : Fin m → ℝ) (ha : ∀ i, 0≤a i) (hm : 2≤m) (y z : Index m → ℝ)
    (hy : Signs y) (hz : Signs z) :
    |bilinear (catInverse (shift m (Tval a))⁻¹ (Matrix.diagonal a) (K a) (eta m)) y z -
      bilinear (limMatrix a) y z|<1/8 := by
  obtain ⟨_,_,hT,_,hc,he⟩ := scalar_parameters a ha hm
  rw [cat_correction_identity]
  exact lt_of_le_of_lt (correction_cross m (Tval a) (by omega) hT.le hc _ _
    ((W a+1/4)^2) (sq_nonneg _) (liftVec_bound a ha (by omega) y hy)
    (liftVec_bound a ha (by omega) z hz)) he
theorem bilinear_smul {J : Type*} [Fintype J] (A : Matrix J J ℝ) (r : ℝ) (y z : J → ℝ) :
    bilinear (r • A) y z=r*bilinear A y z := by
  unfold bilinear
  simp only [Matrix.smul_apply,smul_eq_mul]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  have h : (∑ j, r*A i j*z j)=r*(∑ j,A i j*z j) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [h]
  ring
theorem output_yes (a : Fin m → ℤ) (ha : ∀ i, 0≤a i) (hm : 2≤m)
    (s : Fin m → ℝ) (hs : Signs s) (hzero : ∑ i,(a i:ℝ)*s i=0) :
    ∃ E : Matrix (Index m) (Index m) ℝ, (∀ i j, |E i j|<1) ∧
      ∃ x : Index m → ℝ, x≠0 ∧ (outputCenter (fun i => a i)).mulVec x=E.mulVec x := by
  let A : Fin m → ℝ := fun i => a i
  have ha' : ∀ i, 0≤A i := fun i => by dsimp [A]; exact_mod_cast ha i
  obtain ⟨_,_,_,hb,_,_⟩ := scalar_parameters A ha' hm
  obtain ⟨y,z,hy,hz,hval⟩ := limit_yes_partition a (by omega) s hs hzero
  have herr := cat_error A ha' hm y z hy hz
  change |bilinear (catInverse (shift m (Tval A))⁻¹ (Matrix.diagonal A) (K A) (eta m)) y z -
    bilinear (limMatrix A) y z|<1/8 at herr
  have hval' : bilinear (limMatrix A) y z=(m:ℝ)*K A+1/16 := hval
  have hbig : beta A < bilinear (catInverse (shift m (Tval A))⁻¹ (Matrix.diagonal A) (K A) (eta m)) y z := by
    have hh := (abs_lt.mp herr).1
    rw [hval'] at hh
    unfold beta
    linarith
  have hbgt : 1<bilinear (outputInverse A) y z := by
    rw [outputInverse,bilinear_smul,inv_mul_eq_div]
    exact (lt_div_iff₀ hb).mpr (by simpa using hbig)
  exact singular_perturbation (outputCenter A) (outputInverse A) (output_inverse A ha' hm).1
    1 (by norm_num) y z hy hz (by simpa using hbgt)
theorem output_no (a : Fin m → ℤ) (ha : ∀ i, 0≤a i) (hm : 2≤m)
    (hn : ∀ s : Fin m → ℝ, Signs s → ∑ i,(a i:ℝ)*s i≠0)
    (E : Matrix (Index m) (Index m) ℝ) (hE : EntryBound E 1) :
    ∀ x : Index m → ℝ, (outputCenter (fun i => a i)).mulVec x=E.mulVec x → x=0 := by
  let A : Fin m → ℝ := fun i => a i
  have ha' : ∀ i, 0≤A i := fun i => by dsimp [A]; exact_mod_cast ha i
  obtain ⟨_,_,_,hb,_,_⟩ := scalar_parameters A ha' hm
  let L := (beta A-1/8)/beta A
  have hL : L<1 := by dsimp [L]; rw [div_lt_iff₀ hb]; linarith
  refine no_singular_perturbation (outputCenter A) (outputInverse A) (output_inverse A ha' hm).2
    1 L (by norm_num) (by simpa using hL) ?_ E hE
  intro y z hy hz
  have herr := cat_error A ha' hm y z hy hz
  have hv := limit_no_partition a ha (by omega) hn y z hy hz
  have hval : bilinear (limMatrix A) y z≤(m:ℝ)*K A+1/16-1/2 := hv
  have hsmall : bilinear (catInverse (shift m (Tval A))⁻¹ (Matrix.diagonal A) (K A) (eta m)) y z≤beta A-1/8 := by
    have hh := (abs_lt.mp herr).2
    unfold beta
    linarith
  rw [outputInverse,bilinear_smul,inv_mul_eq_div]
  exact div_le_div_of_nonneg_right hsmall hb.le

theorem output_symmetric (a : Fin m → ℝ) :
    (outputCenter a).transpose=outputCenter a := by
  simp [outputCenter,catCenter,Matrix.transpose_smul,Matrix.fromBlocks_transpose,
    Matrix.transpose_add,shift,Matrix.transpose_sub,lap_symmetric]
theorem output_spine_support (a : Fin m → ℝ) (ha : ∀ i, 0≤a i) (hm : 2≤m)
    (i j : Fin m) (hne : i≠j) :
    outputCenter a (Sum.inl i) (Sum.inl j)≠0 ↔ i.val+1=j.val ∨ j.val+1=i.val := by
  obtain ⟨_,he,hT,hb,_,_⟩ := scalar_parameters a ha hm
  simp only [outputCenter,catCenter,Matrix.smul_apply,Matrix.fromBlocks_apply₁₁,smul_eq_mul,
    Matrix.add_apply,shift,Matrix.sub_apply,Matrix.one_apply,Matrix.diagonal_mul_diagonal,
    Matrix.diagonal_apply,if_neg hne,mul_zero,sub_zero,add_zero,lap_offdiag i j hne]
  by_cases h : i.val+1=j.val ∨ j.val+1=i.val
  · simp [h,hT.ne',he.ne',hb.ne']
  · simp [h]
theorem output_leaf_support (a : Fin m → ℝ) (ha : ∀ i, 0<a i) (hm : 2≤m)
    (i j : Fin m) :
    outputCenter a (Sum.inl i) (Sum.inr j)≠0 ↔ i=j := by
  obtain ⟨hk,he,_,hb,_,_⟩ := scalar_parameters a (fun i => (ha i).le) hm
  simp only [outputCenter,catCenter,Matrix.smul_apply,Matrix.fromBlocks_apply₁₂,Matrix.diagonal_apply,smul_eq_mul]
  by_cases h : i=j
  · subst j
    simp [hk.ne',he.ne',hb.ne',(ha i).ne']
  · simp [h]
theorem output_leaf_independent (a : Fin m → ℝ) (i j : Fin m) (hne : i≠j) :
    outputCenter a (Sum.inr i) (Sum.inr j)=0 := by
  simp [outputCenter,catCenter,hne]
theorem output_exact_perturbation (a : Fin m → ℤ) (ha : ∀ i, 0≤a i) (hm : 2≤m) :
    (∃ s : Fin m → ℝ, Signs s ∧ ∑ i,(a i:ℝ)*s i=0) ↔
      ∃ E : Matrix (Index m) (Index m) ℝ, (∀ i j, |E i j|<1) ∧
        ∃ x : Index m → ℝ, x≠0 ∧ (outputCenter (fun i => a i)).mulVec x=E.mulVec x := by
  constructor
  · rintro ⟨s,hs,hz⟩
    exact output_yes a ha hm s hs hz
  · intro ⟨E,hE,x,hx,hAx⟩
    by_contra! hn
    exact hx (output_no a ha hm hn E (fun i j => (hE i j).le) x hAx)

theorem center_quadratic (S : Mat m) (a : Fin m → ℝ) (k e : ℝ) (x : Index m → ℝ) :
    bilinear (catCenter S (Matrix.diagonal a) k e) x x =
      (e⁻¹ • (x ∘ Sum.inl)) ⬝ᵥ S.mulVec (e⁻¹ • (x ∘ Sum.inl))+
      k⁻¹*sqnorm ((x ∘ Sum.inr)+(Matrix.diagonal a).mulVec (e⁻¹ • (x ∘ Sum.inl))) := by
  let D := Matrix.diagonal a
  let u : Fin m → ℝ := x ∘ Sum.inl
  let v : Fin m → ℝ := x ∘ Sum.inr
  have hD (x y : Fin m → ℝ) : x ⬝ᵥ D.mulVec y = D.mulVec x ⬝ᵥ y := by
    unfold dotProduct
    apply Finset.sum_congr rfl
    intro i _
    simp only [D,Matrix.mulVec_diagonal]
    ring
  change x ⬝ᵥ (catCenter S D k e).mulVec x=_
  rw [catCenter,Matrix.fromBlocks_mulVec]
  unfold dotProduct
  rw [Fintype.sum_sum_type]
  change (∑ i, u i * (((e⁻¹)^2 • (S+k⁻¹ • (D*D))).mulVec u+((e⁻¹*k⁻¹) • D).mulVec v) i)+
    (∑ i, v i * (((e⁻¹*k⁻¹) • D).mulVec u+(k⁻¹ • (1:Mat m)).mulVec v) i)=_
  change (u ⬝ᵥ (((e⁻¹)^2 • (S+k⁻¹ • (D*D))).mulVec u+((e⁻¹*k⁻¹) • D).mulVec v))+
    (v ⬝ᵥ (((e⁻¹*k⁻¹) • D).mulVec u+(k⁻¹ • (1:Mat m)).mulVec v))=
    (e⁻¹ • u) ⬝ᵥ S.mulVec (e⁻¹ • u)+k⁻¹*sqnorm (v+D.mulVec (e⁻¹ • u))
  rw [←dot_self]
  simp only [Matrix.smul_mulVec,Matrix.mulVec_smul,Matrix.add_mulVec,Matrix.one_mulVec,
    ←Matrix.mulVec_mulVec,dotProduct_add,dotProduct_smul,add_dotProduct,smul_dotProduct,hD,smul_eq_mul]
  rw [dotProduct_comm (D.mulVec u) v]
  simp only [Matrix.mulVec_add,Matrix.mulVec_smul,add_dotProduct,smul_dotProduct,smul_eq_mul]
  ring
theorem output_nonnegative_hyperplane (a : Fin m → ℝ) (ha : ∀ i, 0≤a i) (hm : 2≤m)
    (x : Index m → ℝ) (hx : ∑ i : Fin m,x (Sum.inl i)=0) :
    0≤bilinear (outputCenter a) x x := by
  obtain ⟨hk,he,hT,hb,hc,_⟩ := scalar_parameters a ha hm
  rw [outputCenter,bilinear_smul,center_quadratic]
  have hzero : ∑ i : Fin m,(eta m)⁻¹*(x (Sum.inl i))=0 := by rw [←Finset.mul_sum,hx,mul_zero]
  have hco := shift_coercive ((eta m)⁻¹ • (x ∘ Sum.inl)) (Tval a) (by omega) hT.le hzero
  have h1 : 0≤((eta m)⁻¹ • (x ∘ Sum.inl)) ⬝ᵥ
    (shift m (Tval a)).mulVec ((eta m)⁻¹ • (x ∘ Sum.inl)) :=
      le_trans (mul_nonneg hc.le (sqnorm_nonneg _)) hco
  exact mul_nonneg hb.le (add_nonneg h1 (mul_nonneg (inv_nonneg.mpr hk.le) (sqnorm_nonneg _)))
theorem output_negative_vector (a : Fin m → ℝ) (ha : ∀ i, 0≤a i) (hm : 2≤m) :
    ∃ x : Index m → ℝ, bilinear (outputCenter a) x x<0 := by
  obtain ⟨hk,he,hT,hb,hc,_⟩ := scalar_parameters a ha hm
  let x : Index m → ℝ := Sum.elim (fun _ => eta m) (fun i => -a i)
  refine ⟨x,?_⟩
  rw [outputCenter,bilinear_smul,center_quadratic]
  have hx1 : (eta m)⁻¹ • (x ∘ Sum.inl)=(fun _ => (1:ℝ)) := by
    funext i
    change (eta m)⁻¹*eta m=1
    exact inv_mul_cancel₀ he.ne'
  have hx2 : (x ∘ Sum.inr)+ (Matrix.diagonal a).mulVec (fun _ => (1:ℝ))=0 := by
    funext i
    simp [x,Matrix.mulVec_diagonal]
  rw [hx1,hx2,shift_dot,lap_one,dotProduct_zero]
  have hv : sqnorm (fun _ : Fin m => (1:ℝ))=m := by simp [sqnorm]
  have h0 : sqnorm (0 : Fin m → ℝ)=0 := by simp [sqnorm]
  rw [hv,h0]
  have hmR : (m:ℝ)≠0 := by positivity
  have he' : (1/(m:ℝ))*(m:ℝ)=1 := by field_simp
  rw [he']
  simp
  linarith
end Caterpillar
end DenseRadius

#print axioms DenseRadius.sign_abs
#print axioms DenseRadius.sign_square
#print axioms DenseRadius.sign_le
#print axioms DenseRadius.row_dominance
#print axioms DenseRadius.aligned_increases
#print axioms DenseRadius.weight_bound
#print axioms DenseRadius.spine_bound
#print axioms DenseRadius.eta_mul_card
#print axioms DenseRadius.lim_row_spine
#print axioms DenseRadius.lim_row_leaf
#print axioms DenseRadius.leaf_row_aligned
#print axioms DenseRadius.align_signs
#print axioms DenseRadius.align_bilinear
#print axioms DenseRadius.aligned_value
#print axioms DenseRadius.scaled_spine_bound
#print axioms DenseRadius.weighted_integer
#print axioms DenseRadius.aligned_gap
#print axioms DenseRadius.limit_no_partition
#print axioms DenseRadius.limit_yes_partition
#print axioms DenseRadius.energy_nonneg
#print axioms DenseRadius.telescoping_segment
#print axioms DenseRadius.gap_segment
#print axioms DenseRadius.pair_variance
#print axioms DenseRadius.path_poincare
#print axioms DenseRadius.sgn_sign
#print axioms DenseRadius.sgn_mul
#print axioms DenseRadius.bilinear_transpose_sum
#print axioms DenseRadius.dot_sign_bound
#print axioms DenseRadius.dot_sgn
#print axioms DenseRadius.one_norm_pos
#print axioms DenseRadius.box_upper
#print axioms DenseRadius.perturbation_bound
#print axioms DenseRadius.no_singular_perturbation
#print axioms DenseRadius.singular_perturbation
#print axioms DenseRadius.incidence_action
#print axioms DenseRadius.incidence_one
#print axioms DenseRadius.lap_one
#print axioms DenseRadius.lap_energy
#print axioms DenseRadius.lap_symmetric
#print axioms DenseRadius.lap_sum_zero
#print axioms DenseRadius.lap_poincare
#print axioms DenseRadius.incidence_apply_zero
#print axioms DenseRadius.lap_offdiag_zero
#print axioms DenseRadius.lap_offdiag_next
#print axioms DenseRadius.lap_offdiag
#print axioms DenseRadius.sqnorm_nonneg
#print axioms DenseRadius.sqnorm_eq_zero
#print axioms DenseRadius.dot_self
#print axioms DenseRadius.shift_sum
#print axioms DenseRadius.shift_dot
#print axioms DenseRadius.shift_coercive
#print axioms DenseRadius.shift_unit
#print axioms DenseRadius.correction_action
#print axioms DenseRadius.correction_mean_zero
#print axioms DenseRadius.correction_quadratic
#print axioms DenseRadius.cat_left_inverse
#print axioms DenseRadius.cat_right_inverse
#print axioms DenseRadius.correction_sqnorm
#print axioms DenseRadius.correction_cross
#print axioms DenseRadius.liftVec_bound
#print axioms DenseRadius.cat_bilinear
#print axioms DenseRadius.lim_inverse_eq
#print axioms DenseRadius.cat_correction_identity
#print axioms DenseRadius.scalar_parameters
#print axioms DenseRadius.output_inverse
#print axioms DenseRadius.cat_error
#print axioms DenseRadius.bilinear_smul
#print axioms DenseRadius.output_yes
#print axioms DenseRadius.output_no
#print axioms DenseRadius.output_symmetric
#print axioms DenseRadius.output_spine_support
#print axioms DenseRadius.output_leaf_support
#print axioms DenseRadius.output_leaf_independent
#print axioms DenseRadius.output_exact_perturbation
#print axioms DenseRadius.center_quadratic
#print axioms DenseRadius.output_nonnegative_hyperplane
#print axioms DenseRadius.output_negative_vector
