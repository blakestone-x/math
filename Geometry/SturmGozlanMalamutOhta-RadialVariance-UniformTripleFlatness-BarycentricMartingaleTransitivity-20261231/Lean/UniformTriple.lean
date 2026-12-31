import Mathlib.Tactic
open scoped BigOperators
namespace UniformTriple
section Metric
variable {X : Type*} [MetricSpace X]
def CNMidpoint (u v m : X) : Prop :=
  dist u m=dist u v/2 ∧ dist v m=dist u v/2 ∧
  ∀ z : X, dist z m^2 ≤ (dist z u^2+dist z v^2)/2-dist u v^2/4
def MedianCenter (x m g : X) : Prop :=
  dist g m=dist x m/3 ∧ dist g x=2*dist x m/3
noncomputable def defect (x u v m : X) : ℝ :=
  (dist x u^2+dist x v^2)/2-dist u v^2/4-dist x m^2
theorem cn_defect_nonneg (x u v m : X) (h : CNMidpoint u v m) : 0≤defect x u v m := by
  unfold defect
  linarith [h.2.2 x]
theorem cn_midpoint_distance_bound (x u v m : X) (h : CNMidpoint u v m) (L : ℝ)
    (hL : 0≤L) (hu : dist x u≤L) (hv : dist x v≤L) :
    dist x m≤L := by
  have hcn := h.2.2 x
  have h1 : dist x u^2≤L^2 := by nlinarith [dist_nonneg (x:=x) (y:=u)]
  have h2 : dist x v^2≤L^2 := by nlinarith [dist_nonneg (x:=x) (y:=v)]
  nlinarith [dist_nonneg (x:=x) (y:=m),sq_nonneg (dist u v)]
theorem center_distance_square (g g' x m : X) (h : MedianCenter x m g') (L e : ℝ)
    (hL : 0≤L) (he : 0≤e) (hD : dist x m≤L) (hg : dist g g'≤e*L) :
    dist g x^2 ≤ (4/9)*dist x m^2+((4/3)*e+e^2)*L^2 := by
  have htri := dist_triangle g g' x
  rw [h.2] at htri
  have hbound : dist g x≤2*dist x m/3+e*L := by linarith
  have hnon : 0≤dist g x := dist_nonneg
  have hnon' : 0≤2*dist x m/3+e*L := by positivity
  have hsq : dist g x^2≤(2*dist x m/3+e*L)^2 := by nlinarith
  have hmul : e*L*dist x m≤e*L*L := mul_le_mul_of_nonneg_left hD (mul_nonneg he hL)
  nlinarith
theorem single_median_lower (x u v m mU mV g gU gV : X)
    (hmid : CNMidpoint u v m) (hg : MedianCenter x m g)
    (hgU : MedianCenter u mU gU) (hgV : MedianCenter v mV gV)
    (L e : ℝ) (hL : 0≤L) (he : 0≤e)
    (hDU : dist u mU≤L) (hDV : dist v mV≤L)
    (hgu : dist g gU≤e*L) (hgv : dist g gV≤e*L) :
    dist x m^2≤2*(dist u mU^2+dist v mV^2)-9*dist u v^2/4+(12*e+9*e^2)*L^2 := by
  have hcn := hmid.2.2 g
  rw [hg.1] at hcn
  have h1 := center_distance_square g gU u mU hgU L e hL he hDU hgu
  have h2 := center_distance_square g gV v mV hgV L e hL he hDV hgv
  linarith
theorem three_defect_sum (x y z mx my mz gx gy gz : X)
    (hmx : CNMidpoint y z mx) (hmy : CNMidpoint z x my) (hmz : CNMidpoint x y mz)
    (hgx : MedianCenter x mx gx) (hgy : MedianCenter y my gy) (hgz : MedianCenter z mz gz)
    (L e : ℝ) (hL : 0≤L) (he : 0≤e)
    (hxy : dist x y≤L) (hyz : dist y z≤L) (hzx : dist z x≤L)
    (hgxy : dist gx gy≤e*L) (hgyz : dist gy gz≤e*L) (hgzx : dist gz gx≤e*L) :
    defect x y z mx+defect y z x my+defect z x y mz≤(12*e+9*e^2)*L^2 := by
  have hDx := cn_midpoint_distance_bound x y z mx hmx L hL hxy (by simpa [dist_comm] using hzx)
  have hDy := cn_midpoint_distance_bound y z x my hmy L hL hyz (by simpa [dist_comm] using hxy)
  have hDz := cn_midpoint_distance_bound z x y mz hmz L hL hzx (by simpa [dist_comm] using hyz)
  have h1 := single_median_lower x y z mx my mz gx gy gz hmx hgx hgy hgz L e hL he hDy hDz hgxy (by simpa [dist_comm] using hgzx)
  have h2 := single_median_lower y z x my mz mx gy gz gx hmy hgy hgz hgx L e hL he hDz hDx hgyz (by simpa [dist_comm] using hgxy)
  have h3 := single_median_lower z x y mz mx my gz gx gy hmz hgz hgx hgy L e hL he hDx hDy hgzx (by simpa [dist_comm] using hgyz)
  unfold defect
  rw [dist_comm x z,dist_comm y x,dist_comm z y]
  linarith
theorem three_defect_linear (x y z mx my mz gx gy gz : X)
    (hmx : CNMidpoint y z mx) (hmy : CNMidpoint z x my) (hmz : CNMidpoint x y mz)
    (hgx : MedianCenter x mx gx) (hgy : MedianCenter y my gy) (hgz : MedianCenter z mz gz)
    (L e : ℝ) (hL : 0≤L) (he : 0≤e) (he1 : e≤1)
    (hxy : dist x y≤L) (hyz : dist y z≤L) (hzx : dist z x≤L)
    (hgxy : dist gx gy≤e*L) (hgyz : dist gy gz≤e*L) (hgzx : dist gz gx≤e*L) :
    defect x y z mx+defect y z x my+defect z x y mz≤21*e*L^2 := by
  apply le_trans (three_defect_sum x y z mx my mz gx gy gz hmx hmy hmz hgx hgy hgz
    L e hL he hxy hyz hzx hgxy hgyz hgzx)
  apply mul_le_mul_of_nonneg_right _ (sq_nonneg L)
  nlinarith
theorem triple_equal_centers (x y z mx my mz gx gy gz : X)
    (hmx : CNMidpoint y z mx) (hmy : CNMidpoint z x my) (hmz : CNMidpoint x y mz)
    (hgx : MedianCenter x mx gx) (hgy : MedianCenter y my gy) (hgz : MedianCenter z mz gz)
    (h1 : gx=gy) (h2 : gy=gz) :
    defect x y z mx=0 ∧ defect y z x my=0 ∧ defect z x y mz=0 := by
  let L := max (dist x y) (max (dist y z) (dist z x))
  have hL : 0≤L := le_trans dist_nonneg (le_max_left _ _)
  have hxy : dist x y≤L := le_max_left _ _
  have hyz : dist y z≤L := le_trans (le_max_left _ _) (le_max_right _ _)
  have hzx : dist z x≤L := le_trans (le_max_right _ _) (le_max_right _ _)
  have h := three_defect_sum x y z mx my mz gx gy gz hmx hmy hmz hgx hgy hgz
    L 0 hL (by norm_num) hxy hyz hzx (by simp [h1]) (by simp [h2]) (by simp [h1,h2])
  have hmx' := cn_defect_nonneg x y z mx hmx
  have hmy' := cn_defect_nonneg y z x my hmy
  have hmz' := cn_defect_nonneg z x y mz hmz
  simp at h
  exact ⟨by linarith,by linarith,by linarith⟩

theorem each_defect_bound (x y z mx my mz gx gy gz : X)
    (hmx : CNMidpoint y z mx) (hmy : CNMidpoint z x my) (hmz : CNMidpoint x y mz)
    (hgx : MedianCenter x mx gx) (hgy : MedianCenter y my gy) (hgz : MedianCenter z mz gz)
    (L e : ℝ) (hL : 0≤L) (he : 0≤e)
    (hxy : dist x y≤L) (hyz : dist y z≤L) (hzx : dist z x≤L)
    (hgxy : dist gx gy≤e*L) (hgyz : dist gy gz≤e*L) (hgzx : dist gz gx≤e*L) :
    defect x y z mx≤(12*e+9*e^2)*L^2 ∧ defect y z x my≤(12*e+9*e^2)*L^2 ∧
      defect z x y mz≤(12*e+9*e^2)*L^2 := by
  have h := three_defect_sum x y z mx my mz gx gy gz hmx hmy hmz hgx hgy hgz L e hL he hxy hyz hzx hgxy hgyz hgzx
  have h1 := cn_defect_nonneg x y z mx hmx
  have h2 := cn_defect_nonneg y z x my hmy
  have h3 := cn_defect_nonneg z x y mz hmz
  exact ⟨by linarith,by linarith,by linarith⟩
def RadialVariance (x : X) (phi : X→ℝ) (b : ℝ → X) : Prop :=
  ∀ t, 0<t → t≤1 → ∀ z,
    (1-t)*dist x (b t)^2+t*phi (b t)+dist z (b t)^2 ≤
      (1-t)*dist x z^2+t*phi z
theorem radial_two_time (x : X) (phi : X→ℝ) (b : ℝ→X)
    (hvar : RadialVariance x phi b) (t s : ℝ) (ht : 0<t) (hts : t<s) (hs1 : s≤1) :
    (s-t)*(dist x (b s)^2-dist x (b t)^2)≥(s+t)*dist (b s) (b t)^2 := by
  have hs : 0<s := by linarith
  have ht1 : t≤1 := by linarith
  have h1 := hvar t ht ht1 (b s)
  have h2 := hvar s hs hs1 (b t)
  rw [dist_comm (b t) (b s)] at h2
  have h1' := mul_le_mul_of_nonneg_left h1 hs.le
  have h2' := mul_le_mul_of_nonneg_left h2 ht.le
  linarith
theorem radial_monotonicity (x : X) (phi : X→ℝ) (b : ℝ→X)
    (hvar : RadialVariance x phi b) (t s : ℝ) (ht : 0<t) (hts : t<s) (hs1 : s≤1) :
    dist x (b t)≤dist x (b s) ∧ dist x (b s)/s≤dist x (b t)/t := by
  have hs : 0<s := by linarith
  have hh := radial_two_time x phi b hvar t s ht hts hs1
  have hdiff : 0≤dist x (b s)^2-dist x (b t)^2 :=
    nonneg_of_mul_nonneg_right (le_trans (mul_nonneg (by linarith) (sq_nonneg _)) hh) (sub_pos.mpr hts)
  have ha : dist x (b t)≤dist x (b s) := by nlinarith [dist_nonneg (x:=x) (y:=b t),dist_nonneg (x:=x) (y:=b s)]
  refine ⟨ha,?_⟩
  rw [div_le_div_iff₀ hs ht]
  rcases lt_or_eq_of_le ha with hlt|heq
  · have htri := dist_triangle x (b t) (b s)
    rw [dist_comm (b t) (b s)] at htri
    have hab : (dist x (b s)-dist x (b t))^2≤dist (b s) (b t)^2 := by nlinarith [dist_nonneg (x:=b s) (y:=b t)]
    have hbound := le_trans (mul_le_mul_of_nonneg_left hab (by linarith : 0≤s+t)) hh
    have he : (s+t)*(dist x (b s)-dist x (b t))^2 ≤
      (s-t)*(dist x (b s)-dist x (b t))*(dist x (b s)+dist x (b t)) := by
      calc
        _ ≤ _ := hbound
        _ = _ := by ring
    have hh' : ((s+t)*(dist x (b s)-dist x (b t)))*(dist x (b s)-dist x (b t))≤
      ((s-t)*(dist x (b s)+dist x (b t)))*(dist x (b s)-dist x (b t)) := by
      nlinarith
    have hk := le_of_mul_le_mul_right hh' (sub_pos.mpr hlt)
    linarith
  · rw [heq]
    exact mul_le_mul_of_nonneg_left (le_of_lt hts) dist_nonneg
theorem radial_variance_deviation (x b c bt : X) (phi : X→ℝ) (t : ℝ)
    (ht : 0≤t) (_ht1 : t≤1)
    (hc : dist x c=t*dist x b)
    (hconv : phi c≤(1-t)*phi x-t*(1-t)*dist x b^2)
    (hlow : t*(1-t)*dist x b^2≤(1-t)*dist x bt^2+t*phi bt)
    (hvar : (1-t)*dist x bt^2+t*phi bt+dist c bt^2≤(1-t)*dist x c^2+t*phi c) :
    dist c bt^2≤t*(1-t)*(phi x-dist x b^2) := by
  rw [hc] at hvar
  have hh := mul_le_mul_of_nonneg_left hconv ht
  linarith [show (1-t)*(t*dist x b)^2+t*((1-t)*phi x-t*(1-t)*dist x b^2)=t*(1-t)*phi x by ring]
end Metric

section FiniteMetric
variable {I : Type*} [Fintype I] {X : Type*} [MetricSpace X]
def mass (w : I→ℝ) : ℝ := ∑ i,w i
def Prob (w : I→ℝ) : Prop := (∀ i,0≤w i) ∧ mass w=1
def energy (x : I→X) (w : I→ℝ) (z : X) : ℝ := ∑ i,w i*dist z (x i)^2
def pairEnergy (x : I→X) (w v : I→ℝ) : ℝ :=
  ∑ i, ∑ j,w i*v j*dist (x i) (x j)^2
def VarianceApprox (x : I→X) (w : I→ℝ) (V : ℝ) (c : X) (H : ℝ) : Prop :=
    ∀ z : X, 0≤energy x w z-V-dist z c^2 ∧ energy x w z-V-dist z c^2≤H
theorem pair_repr (x : I→X) (w v : I→ℝ) :
    pairEnergy x w v = ∑ i,w i*energy x v (x i) := by
  unfold pairEnergy energy
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring
theorem pair_symm (x : I→X) (w v : I→ℝ) :
    pairEnergy x w v=pairEnergy x v w := by
  unfold pairEnergy
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [dist_comm (x j) (x i),mul_comm (w j)]
theorem pair_self_upper (x : I→X) (w : I→ℝ) (hw : Prob w)
    (V : ℝ) (c : X) (H : ℝ) (h : VarianceApprox x w V c H) :
    pairEnergy x w w≤2*V+2*H := by
  rw [pair_repr]
  calc
    _ ≤ ∑ i,w i*(V+dist (x i) c^2+H) := by
      apply Finset.sum_le_sum
      intro i _
      apply mul_le_mul_of_nonneg_left _ (hw.1 i)
      linarith [(h (x i)).2]
    _ = V+energy x w c+H := by
      simp only [energy,mul_add,Finset.sum_add_distrib,←Finset.sum_mul] at *
      have hmass := hw.2
      rw [mass] at hmass
      rw [hmass,one_mul,one_mul]
      congr 2
      apply Finset.sum_congr rfl
      intro i _
      rw [dist_comm]
    _ ≤ _ := by
      have hh := (h c).2
      simp at hh
      linarith
theorem pair_cross_lower (x : I→X) (w v : I→ℝ) (_hw : Prob w) (hv : Prob v)
    (V W : ℝ) (c d : X) (H : ℝ) (hp : VarianceApprox x w V c H)
    (hq : VarianceApprox x v W d H) :
    V+W+dist c d^2≤pairEnergy x w v := by
  rw [pair_symm,pair_repr]
  calc
    _ ≤ V+energy x v c := by linarith [(hq c).1]
    _ = ∑ i,v i*(V+dist (x i) c^2) := by
      simp only [energy,mul_add,Finset.sum_add_distrib,←Finset.sum_mul]
      have hmass := hv.2
      rw [mass] at hmass
      rw [hmass,one_mul]
      congr 1
      apply Finset.sum_congr rfl
      intro i _
      rw [dist_comm]
    _ ≤ _ := by
      apply Finset.sum_le_sum
      intro i _
      apply mul_le_mul_of_nonneg_left _ (hv.1 i)
      linarith [(hp (x i)).1]
def positive (a : I→ℝ) (i : I) := max 0 (a i)
def negative (a : I→ℝ) (i : I) := max 0 (-a i)
omit [Fintype I] in
theorem signed_parts (a : I→ℝ) (i : I) :
    0≤positive a i ∧ 0≤negative a i ∧
    a i=positive a i-negative a i ∧ |a i|=positive a i+negative a i := by
  unfold positive negative
  rcases le_total 0 (a i) with h|h
  · rw [max_eq_right h,max_eq_left (by linarith : -a i≤0),abs_of_nonneg h]
    exact ⟨h,le_rfl,by ring,by ring⟩
  · rw [max_eq_left h,max_eq_right (by linarith : 0≤ -a i),abs_of_nonpos h]
    exact ⟨le_rfl,by linarith,by ring,by ring⟩
theorem signed_mass (a : I→ℝ) (ha : mass a=0) :
    mass (positive a)=mass (negative a) ∧ ∑ i,|a i|=2*mass (positive a) := by
  have hsub : (∑ i,a i)=∑ i,(positive a i-negative a i) := Finset.sum_congr rfl (fun i _ => (signed_parts a i).2.2.1)
  have hadd : (∑ i,|a i|)=∑ i,(positive a i+negative a i) := Finset.sum_congr rfl (fun i _ => (signed_parts a i).2.2.2)
  unfold mass at *
  rw [Finset.sum_sub_distrib,ha] at hsub
  rw [Finset.sum_add_distrib] at hadd
  exact ⟨by linarith,by linarith⟩
theorem signed_energy_expand (x : I→X) (a w v : I→ℝ) (M : ℝ)
    (ha : ∀ i,a i=M*(w i-v i)) :
    pairEnergy x a a=M^2*(pairEnergy x w w+pairEnergy x v v-2*pairEnergy x w v) := by
  have h0 : pairEnergy x a a=M^2*(pairEnergy x w w+pairEnergy x v v-pairEnergy x w v-pairEnergy x v w) := by
    unfold pairEnergy
    have hh : (∑ i, ∑ j,a i*a j*dist (x i) (x j)^2)=
      ∑ i,∑ j,M^2*(w i*w j*dist (x i) (x j)^2+v i*v j*dist (x i) (x j)^2-
        w i*v j*dist (x i) (x j)^2-v i*w j*dist (x i) (x j)^2) := by
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro j _
      rw [ha i,ha j]
      ring
    rw [hh]
    simp only [←Finset.mul_sum,Finset.sum_sub_distrib,Finset.sum_add_distrib]
  rw [h0,pair_symm x v w]
  ring
theorem signed_negative_approx (x : I→X) (a : I→ℝ) (ha : mass a=0)
    (H : ℝ) (_hH : 0≤H)
    (hvar : ∀ w : I→ℝ, Prob w→∃ V c, VarianceApprox x w V c H) :
    pairEnergy x a a≤H*(∑ i,|a i|)^2 := by
  let M := mass (positive a)
  obtain ⟨hm,hl⟩ := signed_mass a ha
  have hM : 0≤M := Finset.sum_nonneg (fun i _ => (signed_parts a i).1)
  by_cases hz : M=0
  · have hL : ∑ i,|a i|=0 := by change _=2*M at hl; rw [hl,hz,mul_zero]
    have hzero : ∀ i,a i=0 := by
      intro i
      have hh : |a i|≤∑ j,|a j| := Finset.single_le_sum (f:=fun j : I=>|a j|) (fun j _ => abs_nonneg _) (Finset.mem_univ i)
      exact abs_eq_zero.mp (le_antisymm (hL ▸ hh) (abs_nonneg _))
    simp [pairEnergy,hzero]
  · have hpM : 0<M := lt_of_le_of_ne hM (Ne.symm hz)
    let w : I→ℝ := fun i=>positive a i/M
    let v : I→ℝ := fun i=>negative a i/M
    have hw : Prob w := by
      refine ⟨fun i=>div_nonneg (signed_parts a i).1 hM,?_⟩
      unfold mass
      dsimp [w]
      rw [←Finset.sum_div]
      change M/M=1
      rw [div_self hz]
    have hv : Prob v := by
      refine ⟨fun i=>div_nonneg (signed_parts a i).2.1 hM,?_⟩
      unfold mass
      dsimp [v]
      rw [←Finset.sum_div]
      change mass (negative a)/M=1
      rw [←hm]
      exact div_self hz
    obtain ⟨V,c,hp⟩ := hvar w hw
    obtain ⟨W,d,hq⟩ := hvar v hv
    have h1 := pair_self_upper x w hw V c H hp
    have h2 := pair_self_upper x v hv W d H hq
    have h3 := pair_cross_lower x w v hw hv V W c d H hp hq
    have he : ∀ i,a i=M*(w i-v i) := by
      intro i
      dsimp [w,v]
      rw [(signed_parts a i).2.2.1]
      field_simp
    rw [signed_energy_expand x a w v M he,hl]
    have hh : pairEnergy x w w+pairEnergy x v v-2*pairEnergy x w v≤4*H := by
      linarith [sq_nonneg (dist c d)]
    change _≤H*(2*M)^2
    calc
      _ ≤ M^2*(4*H) := mul_le_mul_of_nonneg_left hh (sq_nonneg M)
      _ = _ := by ring
theorem signed_negative_card (x : I→X) (a : I→ℝ) (ha : mass a=0)
    (H : ℝ) (hH : 0≤H)
    (hvar : ∀ w : I→ℝ, Prob w→∃ V c, VarianceApprox x w V c H) :
    pairEnergy x a a≤(Fintype.card I:ℝ)*H*(∑ i,a i^2) := by
  have h := signed_negative_approx x a ha H hH hvar
  have hc := Finset.sum_mul_sq_le_sq_mul_sq (Finset.univ : Finset I) (fun _=> (1:ℝ)) (fun i=>|a i|)
  simp only [one_mul,one_pow,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,mul_one,sq_abs] at hc
  exact le_trans h (by rw [show (Fintype.card I:ℝ)*H*(∑ i,a i^2)=H*((Fintype.card I:ℝ)*(∑ i,a i^2)) by ring]; exact mul_le_mul_of_nonneg_left hc hH)
end FiniteMetric

section Correction
variable {I : Type*} [Fintype I] [DecidableEq I] {X : Type*} [MetricSpace X]
def CND (d : I→I→ℝ) : Prop :=
  ∀ a : I→ℝ, (∑ i,a i)=0 → ∑ i,∑ j,a i*a j*d i j≤0
def corrected (x : I→X) (lam : ℝ) (i j : I) : ℝ :=
  dist (x i) (x j)^2+if i=j then 0 else lam
omit [Fintype I] in
theorem corrected_diagonal (x : I→X) (lam : ℝ) (i : I) : corrected x lam i i=0 := by
  simp [corrected]
omit [Fintype I] in
theorem corrected_symm (x : I→X) (lam : ℝ) (i j : I) :
    corrected x lam i j=corrected x lam j i := by
  unfold corrected
  rw [dist_comm]
  by_cases h : i=j
  · subst j; rfl
  · simp [h,Ne.symm h]
omit [Fintype I] in
theorem corrected_nonneg (x : I→X) (lam : ℝ) (hl : 0≤lam) (i j : I) : 0≤corrected x lam i j := by
  unfold corrected
  have hn : 0≤(if i=j then 0 else lam) := by split <;> simp [hl]
  positivity
theorem correction_form (x : I→X) (lam : ℝ) (a : I→ℝ) (ha : mass a=0) :
    (∑ i,∑ j,a i*a j*corrected x lam i j)=pairEnergy x a a-lam*(∑ i,a i^2) := by
  have hinner : ∀ i, (∑ j,a i*a j*(if i=j then 0 else lam))= -lam*(a i)^2 := by
    intro i
    have he : ∀ j, a i*a j*(if i=j then 0 else lam)=a i*a j*lam-(if i=j then a i*a i*lam else 0) := by
      intro j
      by_cases h : i=j <;> simp [h]
    rw [Finset.sum_congr rfl (fun j _=>he j),Finset.sum_sub_distrib,Finset.sum_ite_eq,
      if_pos (Finset.mem_univ i)]
    have hsum : (∑ j,a i*a j*lam)=a i*lam*mass a := by
      simp only [mass,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _
      ring
    rw [hsum,ha]
    ring
  simp only [corrected,mul_add,Finset.sum_add_distrib,pairEnergy,hinner,←Finset.mul_sum]
  ring
theorem corrected_CND (x : I→X) (H : ℝ) (hH : 0≤H)
    (hvar : ∀ w : I→ℝ, Prob w→∃ V c, VarianceApprox x w V c H) :
    CND (corrected x ((Fintype.card I:ℝ)*H)) := by
  intro a ha
  rw [correction_form x _ a ha]
  have h := signed_negative_card x a ha H hH hvar
  linarith
omit [Fintype I] in
theorem corrected_sqrt_bound (x : I→X) (lam : ℝ) (h : 0≤lam) (i j : I) :
    dist (x i) (x j)≤Real.sqrt (corrected x lam i j) ∧
    Real.sqrt (corrected x lam i j)≤dist (x i) (x j)+Real.sqrt lam := by
  have hn := corrected_nonneg x lam h i j
  have hs := Real.sq_sqrt hn
  have hl := Real.sq_sqrt h
  have hd : 0≤dist (x i) (x j) := dist_nonneg
  unfold corrected at *
  have h0 : 0≤(if i=j then 0 else lam) := by split <;> simp [h]
  have h1 : (if i=j then 0 else lam)≤lam := by split <;> simp [h]
  have hsq : dist (x i) (x j)^2≤(Real.sqrt (dist (x i) (x j)^2+(if i=j then 0 else lam)))^2 := by linarith
  have hsq2 : (Real.sqrt (dist (x i) (x j)^2+(if i=j then 0 else lam)))^2≤
      (dist (x i) (x j)+Real.sqrt lam)^2 := by
    nlinarith [mul_nonneg hd (Real.sqrt_nonneg lam)]
  exact ⟨by nlinarith [Real.sqrt_nonneg (dist (x i) (x j)^2+(if i=j then 0 else lam))],
    by nlinarith [Real.sqrt_nonneg lam,Real.sqrt_nonneg (dist (x i) (x j)^2+(if i=j then 0 else lam))]⟩
end Correction

section Gram
variable {I : Type*} [Fintype I] [DecidableEq I]
def bil (G : I→I→ℝ) (a b : I→ℝ) : ℝ :=
  ∑ i, ∑ j,a i*b j*G i j
def PSD (G : I→I→ℝ) : Prop := ∀ a : I→ℝ, 0≤bil G a a
def Symmetric (G : I→I→ℝ) : Prop := ∀ i j,G i j=G j i
noncomputable def gram (d : I→I→ℝ) (o : I) (i j : I) : ℝ :=
  (d i o+d j o-d i j)/2
omit [DecidableEq I] in
theorem bil_add_left (G : I→I→ℝ) (a b c : I→ℝ) :
    bil G (a+b) c=bil G a c+bil G b c := by
  simp only [bil,Pi.add_apply,add_mul,Finset.sum_add_distrib]
omit [DecidableEq I] in
theorem bil_add_right (G : I→I→ℝ) (a b c : I→ℝ) :
    bil G a (b+c)=bil G a b+bil G a c := by
  simp only [bil,Pi.add_apply,mul_add,add_mul,Finset.sum_add_distrib]
omit [DecidableEq I] in
theorem bil_sub_left (G : I→I→ℝ) (a b c : I→ℝ) :
    bil G (a-b) c=bil G a c-bil G b c := by
  simp only [bil,Pi.sub_apply,sub_mul,Finset.sum_sub_distrib]
omit [DecidableEq I] in
theorem bil_sub_right (G : I→I→ℝ) (a b c : I→ℝ) :
    bil G a (b-c)=bil G a b-bil G a c := by
  simp only [bil,Pi.sub_apply,mul_sub,sub_mul,Finset.sum_sub_distrib]
omit [DecidableEq I] in
theorem bil_symm (G : I→I→ℝ) (hG : Symmetric G) (a b : I→ℝ) :
    bil G a b=bil G b a := by
  unfold bil
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [hG j i,mul_comm (a j)]
def spike (o : I) (r : ℝ) (i : I) := if i=o then r else 0
theorem spike_sum (o : I) (r : ℝ) : (∑ i,spike o r i)=r := by simp [spike]
theorem bil_spike_right (G : I→I→ℝ) (a : I→ℝ) (o : I) (r : ℝ) :
    bil G a (spike o r)=r*(∑ i,a i*G i o) := by
  unfold bil
  simp only [spike,mul_ite,ite_mul,mul_zero,zero_mul,Finset.sum_ite_eq',Finset.mem_univ,if_true]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring
theorem bil_spike_both (G : I→I→ℝ) (o : I) (r : ℝ) :
    bil G (spike o r) (spike o r)=r^2*G o o := by
  rw [bil_spike_right]
  simp [spike,pow_two,mul_assoc]
omit [Fintype I] [DecidableEq I] in
theorem gram_symm (d : I→I→ℝ) (o : I) (h : Symmetric d) : Symmetric (gram d o) := by
  intro i j
  unfold gram
  rw [h i j,add_comm (d i o)]
theorem gram_form_identity (d : I→I→ℝ) (o : I) (h : Symmetric d)
    (h0 : d o o=0) (a : I→ℝ) :
    bil (gram d o) a a= -bil d (a-spike o (mass a)) (a-spike o (mass a))/2 := by
  rw [bil_sub_left,bil_sub_right,bil_sub_right,bil_symm d h (spike o (mass a)) a,
    bil_spike_right,bil_spike_both,h0,mul_zero,sub_zero]
  have hG : bil (gram d o) a a=
    ((mass a)*(∑ i,a i*d i o))*2/2-bil d a a/2 := by
    unfold bil gram
    calc
      _ = (∑ i,∑ j,(a i*a j*d i o+a i*a j*d j o-a i*a j*d i j))/2 := by
        rw [Finset.sum_div]
        apply Finset.sum_congr rfl
        intro i _
        rw [Finset.sum_div]
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ = _ := by
        simp only [Finset.sum_sub_distrib,Finset.sum_add_distrib]
        have h1 : (∑ i,∑ j,a i*a j*d i o)=mass a*(∑ i,a i*d i o) := by
          unfold mass
          rw [Finset.sum_mul]
          conv_lhs => rw [Finset.sum_comm]
          apply Finset.sum_congr rfl
          intro j _
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro i _
          ring
        have h2 : (∑ i,∑ j,a i*a j*d j o)=mass a*(∑ i,a i*d i o) := by
          unfold mass
          rw [Finset.sum_mul]
          apply Finset.sum_congr rfl
          intro i _
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro j _
          ring
        rw [h1,h2]
        ring
  rw [hG]
  ring
theorem gram_psd (d : I→I→ℝ) (o : I) (h : Symmetric d)
    (h0 : ∀ i,d i i=0) (hc : CND d) :
    PSD (gram d o) := by
  intro a
  rw [gram_form_identity d o h (h0 o)]
  have hb : (∑ i,(a-spike o (mass a)) i)=0 := by
    simp only [Pi.sub_apply,Finset.sum_sub_distrib,spike_sum,mass,sub_self]
  have hh := hc (a-spike o (mass a)) hb
  change bil d (a-spike o (mass a)) (a-spike o (mass a))≤0 at hh
  linarith
end Gram

section Cholesky
variable {n : ℕ}
def rest (G : Fin (n+1)→Fin (n+1)→ℝ) (i j : Fin n) := G i.succ j.succ
theorem bil_block (G : Fin (n+1)→Fin (n+1)→ℝ) (hG : Symmetric G)
    (t : ℝ) (v : Fin n→ℝ) :
    bil G (Fin.cons t v) (Fin.cons t v)=
      G 0 0*t^2+2*t*(∑ i,G 0 i.succ*v i)+bil (rest G) v v := by
  unfold bil
  simp only [Fin.sum_univ_succ,Fin.cons_zero,Fin.cons_succ,Finset.sum_add_distrib,rest]
  have h1 : (∑ i : Fin n,t*v i*G 0 i.succ)=t*(∑ i,G 0 i.succ*v i) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ring
  have h2 : (∑ i : Fin n,v i*t*G i.succ 0)=t*(∑ i,G 0 i.succ*v i) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [hG i.succ 0]
    ring
  rw [h1,h2]
  ring
theorem psd_diagonal {I : Type*} [Fintype I] [DecidableEq I] (G : I→I→ℝ) (h : PSD G) (i : I) :
    0≤G i i := by
  have hh := h (spike i 1)
  simpa [bil_spike_both] using hh
theorem psd_zero_pivot (G : Fin (n+1)→Fin (n+1)→ℝ) (hG : Symmetric G) (hP : PSD G)
    (h0 : G 0 0=0) : ∀ i : Fin n, G 0 i.succ=0 := by
  intro i
  by_contra hn
  let t : ℝ := -(G i.succ i.succ+1)/(2*G 0 i.succ)
  have hh := hP (Fin.cons t (spike i 1))
  rw [bil_block G hG t (spike i 1),h0,zero_mul,zero_add,bil_spike_both] at hh
  have hs : ∑ j : Fin n,G 0 j.succ*spike i 1 j=G 0 i.succ := by simp [spike,mul_ite]
  rw [hs] at hh
  simp only [one_pow,one_mul,rest] at hh
  have he : 2*t*G 0 i.succ= -(G i.succ i.succ+1) := by
    dsimp [t]
    field_simp
  rw [he] at hh
  linarith
theorem psd_rest (G : Fin (n+1)→Fin (n+1)→ℝ) (hG : Symmetric G) (hP : PSD G) : PSD (rest G) := by
  intro v
  have hh := hP (Fin.cons 0 v)
  rw [bil_block G hG] at hh
  simpa using hh
noncomputable def schur (G : Fin (n+1)→Fin (n+1)→ℝ) (i j : Fin n) : ℝ :=
  rest G i j-G 0 i.succ*G 0 j.succ/G 0 0
theorem schur_form (G : Fin (n+1)→Fin (n+1)→ℝ) (v : Fin n→ℝ) :
    bil (schur G) v v=bil (rest G) v v-(∑ i,G 0 i.succ*v i)^2/G 0 0 := by
  unfold bil schur
  simp only [mul_sub,Finset.sum_sub_distrib]
  congr 1
  have h : (∑ i : Fin n,∑ j : Fin n,v i*v j*(G 0 i.succ*G 0 j.succ/G 0 0))=
      ∑ i : Fin n,∑ j : Fin n,(G 0 i.succ*v i)*(G 0 j.succ*v j)/G 0 0 := by
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [h]
  simp only [←Finset.sum_div,←Finset.mul_sum,←Finset.sum_mul,pow_two]
theorem schur_psd (G : Fin (n+1)→Fin (n+1)→ℝ) (hG : Symmetric G) (hP : PSD G)
    (h0 : 0<G 0 0) : PSD (schur G) := by
  intro v
  let R := ∑ i : Fin n,G 0 i.succ*v i
  let t := -R/G 0 0
  have hh := hP (Fin.cons t v)
  rw [bil_block G hG,schur_form]
    at *
  change 0≤G 0 0*t^2+2*t*R+bil (rest G) v v at hh
  change 0≤bil (rest G) v v-R^2/G 0 0
  have he : G 0 0*t^2+2*t*R= -R^2/G 0 0 := by
    dsimp [t]
    field_simp
    ring
  rw [he] at hh
  simpa [sub_eq_add_neg,add_comm,neg_div] using hh
theorem gram_realization (n : ℕ) (G : Fin n→Fin n→ℝ) (hG : Symmetric G) (hP : PSD G) :
    ∃ v : Fin n→Fin n→ℝ, ∀ i j, (∑ k,v i k*v j k)=G i j := by
  induction n with
  | zero =>
    exact ⟨fun i=>Fin.elim0 i,fun i=>Fin.elim0 i⟩
  | succ n ih =>
    have h0 := psd_diagonal G hP 0
    by_cases hz : G 0 0=0
    · have hrow := psd_zero_pivot G hG hP hz
      have hrest : Symmetric (rest G) := fun i j=>hG i.succ j.succ
      obtain ⟨v,hv⟩ := ih (rest G) hrest (psd_rest G hG hP)
      refine ⟨Fin.cons 0 (fun i=>Fin.cons 0 (v i)),?_⟩
      intro i j
      refine Fin.cases ?_ (fun i=>?_) i
      · refine Fin.cases ?_ (fun j=>?_) j
        · simp [hz]
        · simp [hrow]
      · refine Fin.cases ?_ (fun j=>?_) j
        · simp [hG i.succ 0,hrow]
        · simp [Fin.sum_univ_succ,hv,rest]
    · have hp : 0<G 0 0 := lt_of_le_of_ne h0 (Ne.symm hz)
      have hsch : Symmetric (schur G) := by
        intro i j
        unfold schur rest
        rw [hG i.succ j.succ,mul_comm]
      obtain ⟨v,hv⟩ := ih (schur G) hsch (schur_psd G hG hP hp)
      let R := Real.sqrt (G 0 0)
      have hR : 0<R := Real.sqrt_pos.mpr hp
      have hR2 : R^2=G 0 0 := Real.sq_sqrt h0
      let w : Fin (n+1)→Fin (n+1)→ℝ :=
        Fin.cons (Fin.cons R 0) (fun i=>Fin.cons (G 0 i.succ/R) (v i))
      refine ⟨w,?_⟩
      intro i j
      refine Fin.cases ?_ (fun i=>?_) i
      · refine Fin.cases ?_ (fun j=>?_) j
        · simp [w,Fin.sum_univ_succ,←pow_two,hR2]
        · simp [w,Fin.sum_univ_succ,div_eq_mul_inv]
          field_simp
      · refine Fin.cases ?_ (fun j=>?_) j
        · simp [w,Fin.sum_univ_succ,div_eq_mul_inv,hG i.succ 0]
          field_simp
        · simp only [w,Fin.sum_univ_succ,Fin.cons_succ,Fin.cons_zero,hv,schur,rest]
          rw [←hR2]
          field_simp
          ring
end Cholesky

theorem finite_Hilbert_realization (n : ℕ) (hn : 0<n)
    (d : Fin n→Fin n→ℝ) (hs : Symmetric d) (h0 : ∀ i,d i i=0) (hC : CND d) :
    ∃ u : Fin n→EuclideanSpace ℝ (Fin n), ∀ i j, (dist (u i) (u j))^2=d i j := by
  let o : Fin n := ⟨0,hn⟩
  obtain ⟨v,hv⟩ := gram_realization n (gram d o) (gram_symm d o hs) (gram_psd d o hs h0 hC)
  let u : Fin n→EuclideanSpace ℝ (Fin n) := fun i => (WithLp.equiv 2 (Fin n→ℝ)).symm (v i)
  refine ⟨u,?_⟩
  intro i j
  have he : (∑ k:Fin n,(v i k-v j k)^2)=d i j := by
    calc
      _ = ∑ k:Fin n,(v i k*v i k+v j k*v j k-2*(v i k*v j k)) := by
        apply Finset.sum_congr rfl
        intro k _
        ring
      _ = gram d o i i+gram d o j j-2*gram d o i j := by
        simp only [Finset.sum_sub_distrib,Finset.sum_add_distrib,←Finset.mul_sum,hv]
      _ = _ := by unfold gram; rw [h0 i,h0 j]; ring
  have hdist : dist (u i) (u j)=Real.sqrt (∑ k:Fin n,(v i k-v j k)^2) := by
    rw [EuclideanSpace.dist_eq]
    congr 1
    apply Finset.sum_congr rfl
    intro k _
    change dist (v i k) (v j k)^2=(v i k-v j k)^2
    rw [Real.dist_eq,sq_abs]
  rw [hdist,Real.sq_sqrt (Finset.sum_nonneg (fun k _=>sq_nonneg _)),he]
theorem finite_Hilbert_approx {X : Type*} [MetricSpace X] (n : ℕ) (hn : 0<n)
    (x : Fin n→X) (H : ℝ) (hH : 0≤H)
    (hvar : ∀ w : Fin n→ℝ, Prob w→∃ V c, VarianceApprox x w V c H) :
    ∃ u : Fin n→EuclideanSpace ℝ (Fin n), ∀ i j,
      dist (x i) (x j)≤dist (u i) (u j) ∧ dist (u i) (u j)≤dist (x i) (x j)+Real.sqrt ((n:ℝ)*H) := by
  let lam := (n:ℝ)*H
  have hlam : 0≤lam := by positivity
  have hC : CND (corrected x lam) := by simpa [lam] using corrected_CND x H hH hvar
  have hs : Symmetric (corrected x lam) := corrected_symm x lam
  obtain ⟨u,hu⟩ := finite_Hilbert_realization n hn (corrected x lam) hs (corrected_diagonal x lam) hC
  refine ⟨u,?_⟩
  intro i j
  have hh : dist (u i) (u j)=Real.sqrt (corrected x lam i j) := by
    rw [←hu i j,Real.sqrt_sq dist_nonneg]
  rw [hh]
  exact corrected_sqrt_bound x lam hlam i j

section Doubling
noncomputable def doubled (t : ℝ) : ℝ := if t≤1/2 then 2*t else 2*t-1
theorem doubled_unit (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1) : 0≤doubled t ∧ doubled t≤1 := by
  unfold doubled
  split <;> constructor <;> linarith
theorem doubling_iterate (e : ℝ→ℝ) (B K : ℝ) (_hB : 0≤B) (hK : 0≤K)
    (hb : ∀ t,0≤t→t≤1→ -B≤e t ∧ e t≤B)
    (hr : ∀ t,0≤t→t≤1→ e (doubled t)/2≤e t ∧ e t≤e (doubled t)/2+K)
    (n : ℕ) (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1) :
    -B*(1/2:ℝ)^n≤e t ∧ e t≤2*K+B*(1/2:ℝ)^n := by
  induction n generalizing t with
  | zero =>
    have hh := hb t ht0 ht1
    simp
    exact ⟨hh.1,by linarith [hh.2]⟩
  | succ n ih =>
    obtain ⟨hd0,hd1⟩ := doubled_unit t ht0 ht1
    obtain ⟨hl,hu⟩ := ih (doubled t) hd0 hd1
    obtain ⟨h1,h2⟩ := hr t ht0 ht1
    rw [pow_succ]
    constructor <;> linarith
theorem doubling_limit (e : ℝ→ℝ) (B K : ℝ) (hB : 0≤B) (hK : 0≤K)
    (hb : ∀ t,0≤t→t≤1→ -B≤e t ∧ e t≤B)
    (hr : ∀ t,0≤t→t≤1→ e (doubled t)/2≤e t ∧ e t≤e (doubled t)/2+K)
    (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1) :
    0≤e t ∧ e t≤2*K := by
  have hpow := tendsto_pow_atTop_nhds_zero_of_lt_one (r:=(1/2:ℝ)) (by norm_num) (by norm_num)
  have hlow := hpow.const_mul (-B)
  have hcst : Filter.Tendsto (fun _ : ℕ => 2*K) Filter.atTop (nhds (2*K)) := tendsto_const_nhds
  have hhigh := hcst.add (hpow.const_mul B)
  simp only [mul_zero,add_zero] at hlow hhigh
  constructor
  · exact le_of_tendsto' hlow (fun n => (doubling_iterate e B K hB hK hb hr n t ht0 ht1).1)
  · exact le_of_tendsto_of_tendsto tendsto_const_nhds hhigh (Filter.Eventually.of_forall
      (fun n => (doubling_iterate e B K hB hK hb hr n t ht0 ht1).2))
end Doubling
section Pair
variable {X : Type*} [MetricSpace X]
def Segment (a b : X) (γ : ℝ→X) : Prop :=
  γ 0=a ∧ γ 1=b ∧
  ∀ s t,0≤s→s≤1→0≤t→t≤1→dist (γ s) (γ t)=|s-t| * dist a b
noncomputable def pairGap (x a b : X) (γ : ℝ→X) (t : ℝ) : ℝ :=
  (1-t)*dist x a^2+t*dist x b^2-t*(1-t)*dist a b^2-dist x (γ t)^2
theorem segment_midpoint_eq (a b : X) (γ : ℝ→X) (hγ : Segment a b γ)
    (s t : ℝ) (hs0 : 0≤s) (hs1 : s≤1) (ht0 : 0≤t) (ht1 : t≤1) (m : X)
    (hm : CNMidpoint (γ s) (γ t) m) : m=γ ((s+t)/2) := by
  have h0 : 0≤(s+t)/2 := by linarith
  have h1 : (s+t)/2≤1 := by linarith
  have hcn := hm.2.2 (γ ((s+t)/2))
  rw [hγ.2.2 _ _ h0 h1 hs0 hs1,hγ.2.2 _ _ h0 h1 ht0 ht1,hγ.2.2 _ _ hs0 hs1 ht0 ht1] at hcn
  simp only [mul_pow,sq_abs] at hcn
  have hh : (((s+t)/2-s)^2*dist a b^2+((s+t)/2-t)^2*dist a b^2)/2-(s-t)^2*dist a b^2/4=0 := by ring
  rw [hh] at hcn
  have hzero : dist (γ ((s+t)/2)) m=0 := by nlinarith
  exact (dist_eq_zero.mp hzero).symm
theorem pairGap_mid_defect (x a b : X) (γ : ℝ→X) (hγ : Segment a b γ)
    (s t : ℝ) (hs0 : 0≤s) (hs1 : s≤1) (ht0 : 0≤t) (ht1 : t≤1) :
    pairGap x a b γ ((s+t)/2)-(pairGap x a b γ s+pairGap x a b γ t)/2 =
      defect x (γ s) (γ t) (γ ((s+t)/2)) := by
  unfold pairGap defect
  rw [hγ.2.2 s t hs0 hs1 ht0 ht1]
  simp only [mul_pow,sq_abs]
  ring
theorem pair_gap_bound_local (x a b : X) (γ : ℝ→X) (hγ : Segment a b γ)
    (m : X→X→X) (hm : ∀ u v,CNMidpoint u v (m u v))
    (D K : ℝ) (hD : 0≤D) (hK : 0≤K)
    (hxa : dist x a≤D) (hxb : dist x b≤D) (hab : dist a b≤D)
    (hxγ : ∀ s,0≤s→s≤1→dist x (γ s)≤D)
    (hdef : ∀ z u v : X, defect z u v (m u v)≤K)
    (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1) :
    0≤pairGap x a b γ t ∧ pairGap x a b γ t≤2*K := by
  let e := pairGap x a b γ
  have hb : ∀ s,0≤s→s≤1→ -(2*D^2)≤e s ∧ e s≤2*D^2 := by
    intro s hs0 hs1
    have hA : dist x a^2≤D^2 := by nlinarith [hxa,dist_nonneg (x:=x) (y:=a)]
    have hB : dist x b^2≤D^2 := by nlinarith [hxb,dist_nonneg (x:=x) (y:=b)]
    have hAB : dist a b^2≤D^2 := by nlinarith [hab,dist_nonneg (x:=a) (y:=b)]
    have hX : dist x (γ s)^2≤D^2 := by nlinarith [hxγ s hs0 hs1,dist_nonneg (x:=x) (y:=γ s)]
    have hnon : 0≤1-s := by linarith
    have hmul : 0≤s*(1-s) := mul_nonneg hs0 hnon
    have hmul1 : s*(1-s)≤1 := by nlinarith
    have h12 := mul_le_mul_of_nonneg_left hA hnon
    have h13 := mul_le_mul_of_nonneg_left hB hs0
    have h14 := mul_le_mul hmul1 hAB (sq_nonneg _) zero_le_one
    dsimp [e,pairGap]
    constructor <;> nlinarith [mul_nonneg hnon (sq_nonneg (dist x a)),mul_nonneg hs0 (sq_nonneg (dist x b)),
      mul_nonneg hmul (sq_nonneg (dist a b)),sq_nonneg (dist x (γ s))]
  have he0 : e 0=0 := by simp [e,pairGap,hγ.1]
  have he1 : e 1=0 := by simp [e,pairGap,hγ.2.1]
  have hr : ∀ s,0≤s→s≤1→ e (doubled s)/2≤e s ∧ e s≤e (doubled s)/2+K := by
    intro s hs0 hs1
    have hd := doubled_unit s hs0 hs1
    by_cases h : s≤1/2
    · have hd' : doubled s=2*s := by unfold doubled; rw [if_pos h]
      have hj : (0+doubled s)/2=s := by rw [hd']; ring
      have heq := segment_midpoint_eq a b γ hγ 0 (doubled s) (by norm_num) (by norm_num) hd.1 hd.2 _ (hm _ _)
      rw [hj] at heq
      have h0 := cn_defect_nonneg x (γ 0) (γ (doubled s)) (m (γ 0) (γ (doubled s))) (hm _ _)
      have h1 := hdef x (γ 0) (γ (doubled s))
      rw [heq] at h0 h1
      have hh := pairGap_mid_defect x a b γ hγ 0 (doubled s) (by norm_num) (by norm_num) hd.1 hd.2
      rw [hj] at hh
      change e s-(e 0+e (doubled s))/2=_ at hh
      rw [he0] at hh
      exact ⟨by linarith,by linarith⟩
    · have hd' : doubled s=2*s-1 := by unfold doubled; rw [if_neg h]
      have hj : (1+doubled s)/2=s := by rw [hd']; ring
      have heq := segment_midpoint_eq a b γ hγ 1 (doubled s) (by norm_num) (by norm_num) hd.1 hd.2 _ (hm _ _)
      rw [hj] at heq
      have h0 := cn_defect_nonneg x (γ 1) (γ (doubled s)) (m (γ 1) (γ (doubled s))) (hm _ _)
      have h1 := hdef x (γ 1) (γ (doubled s))
      rw [heq] at h0 h1
      have hh := pairGap_mid_defect x a b γ hγ 1 (doubled s) (by norm_num) (by norm_num) hd.1 hd.2
      rw [hj] at hh
      change e s-(e 1+e (doubled s))/2=_ at hh
      rw [he1] at hh
      exact ⟨by linarith,by linarith⟩
  exact doubling_limit e (2*D^2) K (by positivity) hK hb hr t ht0 ht1
theorem pair_gap_bound (x a b : X) (γ : ℝ→X) (hγ : Segment a b γ)
    (m : X→X→X) (hm : ∀ u v,CNMidpoint u v (m u v))
    (D K : ℝ) (hD : 0≤D) (hK : 0≤K)
    (hdiam : ∀ u v : X, dist u v≤D)
    (hdef : ∀ z u v : X, defect z u v (m u v)≤K)
    (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1) :
    0≤pairGap x a b γ t ∧ pairGap x a b γ t≤2*K :=
  pair_gap_bound_local x a b γ hγ m hm D K hD hK (hdiam _ _) (hdiam _ _) (hdiam _ _)
    (fun _ _ _ => hdiam _ _) hdef t ht0 ht1
theorem pair_gap_exact (x a b : X) (γ : ℝ→X) (hγ : Segment a b γ)
    (m : X→X→X) (hm : ∀ u v,CNMidpoint u v (m u v))
    (hdef : ∀ z u v : X, defect z u v (m u v)=0)
    (t : ℝ) (ht0 : 0≤t) (ht1 : t≤1) :
    pairGap x a b γ t=0 := by
  let D := dist x a+dist x b+dist a b
  have hD : 0≤D := by positivity
  have hxa : dist x a≤D := by dsimp [D]; linarith [dist_nonneg (x:=x) (y:=b),dist_nonneg (x:=a) (y:=b)]
  have hxb : dist x b≤D := by dsimp [D]; linarith [dist_nonneg (x:=x) (y:=a),dist_nonneg (x:=a) (y:=b)]
  have hab : dist a b≤D := by dsimp [D]; linarith [dist_nonneg (x:=x) (y:=a),dist_nonneg (x:=x) (y:=b)]
  have hxγ : ∀ s,0≤s→s≤1→dist x (γ s)≤D := by
    intro s hs0 hs1
    have hh := dist_triangle x a (γ s)
    have he : dist a (γ s)=s*dist a b := by
      calc
        _ = dist (γ 0) (γ s) := by rw [hγ.1]
        _ = _ := by rw [hγ.2.2 0 s (by norm_num) (by norm_num) hs0 hs1,zero_sub,abs_neg,abs_of_nonneg hs0]
    rw [he] at hh
    dsimp [D]
    nlinarith [mul_nonneg (sub_nonneg.mpr hs1) (dist_nonneg (x:=a) (y:=b)),dist_nonneg (x:=x) (y:=b)]
  obtain ⟨h0,h1⟩ := pair_gap_bound_local x a b γ hγ m hm D 0 hD (by norm_num)
    hxa hxb hab hxγ (fun z u v=>(hdef z u v).le) t ht0 ht1
  linarith
end Pair

section Balanced
variable {I : Type*} [Fintype I] [DecidableEq I] {X : Type*} [MetricSpace X]
def GoodSupport (w : I→ℝ) (s : Finset I) : Prop :=
  (∀ i∈s,0<w i) ∧ (∀ i∉s,w i=0)
def localMass (w : I→ℝ) (s : Finset I) : ℝ := ∑ i∈s,w i
noncomputable def normalized (w : I→ℝ) (s : Finset I) (i : I) : ℝ :=
  if i∈s then w i/localMass w s else 0
omit [DecidableEq I] in
theorem support_mass (w : I→ℝ) (s : Finset I) (h : GoodSupport w s) :
    localMass w s=mass w := by
  exact Finset.sum_subset (Finset.subset_univ _) (fun i _ hi=>h.2 i hi)
theorem normalize_mass (w : I→ℝ) (s : Finset I) (hm : localMass w s≠0) :
    mass (normalized w s)=1 := by
  unfold mass normalized
  rw [Finset.sum_ite_mem,Finset.univ_inter,←Finset.sum_div]
  exact div_self hm
theorem normalize_support (w : I→ℝ) (s t : Finset I) (h : GoodSupport w s)
    (ht : t⊆s) (hn : t.Nonempty) :
    Prob (normalized w t) ∧ GoodSupport (normalized w t) t := by
  have hm : 0<localMass w t := by
    exact Finset.sum_pos (fun i hi=>h.1 i (ht hi)) hn
  have hpos : ∀ i∈t, 0<normalized w t i := by
    intro i hi
    simp only [normalized,hi,if_true]
    exact div_pos (h.1 i (ht hi)) hm
  have hzero : ∀ i∉t, normalized w t i=0 := by intro i hi; simp [normalized,hi]
  refine ⟨⟨?_,normalize_mass w t hm.ne'⟩,hpos,hzero⟩
  intro i
  by_cases hi : i∈t
  · exact (hpos i hi).le
  · simp [hzero i hi]
theorem split_weight_identity (w : I→ℝ) (s t : Finset I) (hw : Prob w)
    (h : GoodSupport w s) (ht : t⊆s) (hn : t.Nonempty) (hn' : (s\t).Nonempty) :
    let l := localMass w t
    let r := localMass w (s\t)
    0<l ∧ 0<r ∧ l+r=1 ∧ ∀ i,w i=l*normalized w t i+r*normalized w (s\t) i := by
  dsimp only
  have hl : 0<localMass w t := Finset.sum_pos (fun i hi => h.1 i (ht hi)) hn
  have hr : 0<localMass w (s\t) := Finset.sum_pos (fun i hi=>h.1 i (Finset.mem_sdiff.mp hi).1) hn'
  have hsum := Finset.sum_sdiff (f:=w) ht
  rw [←localMass,←localMass,←localMass,support_mass w s h,hw.2] at hsum
  refine ⟨hl,hr,by linarith,?_⟩
  intro i
  by_cases hi : i∈t
  · have hn : i∉s\t := fun hh=>(Finset.mem_sdiff.mp hh).2 hi
    simp only [normalized,hi,if_true,hn,if_false,mul_zero,add_zero]
    field_simp
  · by_cases hs : i∈s
    · have hh : i∈s\t := Finset.mem_sdiff.mpr ⟨hs,hi⟩
      simp only [normalized,hi,if_false,mul_zero,zero_add,hh,if_true]
      field_simp
    · have hh : i∉s\t := fun hh=>hs (Finset.mem_sdiff.mp hh).1
      simp [normalized,hi,hh,h.2 i hs]
omit [DecidableEq I] in
theorem energy_split (x : I→X) (w wl wr : I→ℝ) (l r : ℝ)
    (h : ∀ i,w i=l*wl i+r*wr i) (z : X) :
    energy x w z=l*energy x wl z+r*energy x wr z := by
  unfold energy
  simp only [h,add_mul,Finset.sum_add_distrib,Finset.mul_sum]
  congr 1 <;> apply Finset.sum_congr rfl <;> intro i _ <;> ring
theorem balanced_variance (x : I→X) (K : ℝ) (hK : 0≤K)
    (mean : X→X→ℝ→X)
    (hpair : ∀ z a b t,0≤t→t≤1→
      0≤(1-t)*dist z a^2+t*dist z b^2-t*(1-t)*dist a b^2-dist z (mean a b t)^2 ∧
      (1-t)*dist z a^2+t*dist z b^2-t*(1-t)*dist a b^2-dist z (mean a b t)^2≤K)
    (h : ℕ) (s : Finset I) (w : I→ℝ) (hw : Prob w) (hs : GoodSupport w s)
    (hsize : s.card≤2^h) :
    ∃ V c, VarianceApprox x w V c ((h:ℝ)*K) := by
  induction h generalizing s w with
  | zero =>
    have hms := support_mass w s hs
    rw [hw.2] at hms
    have hn : s.Nonempty := by
      by_contra h
      rw [Finset.not_nonempty_iff_eq_empty.mp h] at hms
      simp [localMass] at hms
    have hc : s.card=1 := by
      have h0 := Finset.card_pos.mpr hn
      simp at hsize
      omega
    obtain ⟨i,rfl⟩ := Finset.card_eq_one.mp hc
    have hi : w i=1 := by simpa [localMass] using hms
    refine ⟨0,x i,?_⟩
    intro z
    have hw' : ∀ j, w j=if j=i then 1 else 0 := by
      intro j
      by_cases h : j=i
      · simpa [h] using hi
      · rw [if_neg h]
        exact hs.2 j (by simpa using h)
    have he : energy x w z=dist z (x i)^2 := by simp [energy,hw',ite_mul]
    simp [he]
  | succ h ih =>
    by_cases hsmall : s.card≤2^h
    · obtain ⟨V,c,hv⟩ := ih s w hw hs hsmall
      refine ⟨V,c,fun z=>⟨(hv z).1,?_⟩⟩
      have hh := (hv z).2
      push_cast
      linarith
    · obtain ⟨t,ht,hct⟩ := Finset.exists_subset_card_eq (show 2^h≤s.card by omega)
      let u := s\t
      have hcu : u.card≤2^h := by
        have hh := Finset.card_sdiff_add_card_eq_card ht
        rw [pow_succ] at hsize
        change u.card+t.card=s.card at hh
        omega
      have hnt : t.Nonempty := Finset.card_pos.mp (by rw [hct]; positivity)
      have hnu : u.Nonempty := by
        apply Finset.card_pos.mp
        have hh := Finset.card_sdiff_add_card_eq_card ht
        change u.card+t.card=s.card at hh
        omega
      obtain ⟨hwL,hsL⟩ := normalize_support w s t hs ht hnt
      obtain ⟨hwR,hsR⟩ := normalize_support w s u hs Finset.sdiff_subset hnu
      obtain ⟨VL,cL,hL⟩ := ih t (normalized w t) hwL hsL (by omega)
      obtain ⟨VR,cR,hR⟩ := ih u (normalized w u) hwR hsR hcu
      let l := localMass w t
      let r := localMass w u
      obtain ⟨hl,hr,hsum,hdecomp⟩ := split_weight_identity w s t hw hs ht hnt hnu
      change 0<l at hl
      change 0<r at hr
      change l+r=1 at hsum
      change ∀ i,w i=l*normalized w t i+r*normalized w u i at hdecomp
      let c := mean cL cR r
      let V := l*VL+r*VR+l*r*dist cL cR^2
      refine ⟨V,c,?_⟩
      intro z
      have hE := energy_split x w _ _ l r hdecomp z
      have hp := hpair z cL cR r hr.le (by linarith)
      have hlr : 1-r=l := by linarith
      rw [hlr] at hp
      change 0≤l*dist z cL^2+r*dist z cR^2-r*l*dist cL cR^2-dist z c^2 ∧ _ at hp
      have ha : 0≤l*(energy x (normalized w t) z-VL-dist z cL^2) :=
        mul_nonneg hl.le (hL z).1
      have hb : 0≤r*(energy x (normalized w u) z-VR-dist z cR^2) :=
        mul_nonneg hr.le (hR z).1
      have ha' := mul_le_mul_of_nonneg_left (hL z).2 hl.le
      have hb' := mul_le_mul_of_nonneg_left (hR z).2 hr.le
      rw [hE]
      dsimp [V]
      constructor
      · linarith [hp.1]
      · push_cast
        nlinarith [hp.2,show l*((h:ℝ)*K)+r*((h:ℝ)*K)=(h:ℝ)*K by rw [←add_mul,hsum,one_mul]]
end Balanced

section Full
variable {X : Type*} [MetricSpace X]
theorem probability_support {I : Type*} [Fintype I] [DecidableEq I] (w : I→ℝ) (hw : Prob w) :
    GoodSupport w (Finset.univ.filter (fun i=>0<w i)) := by
  classical
  constructor
  · intro i hi
    exact (Finset.mem_filter.mp hi).2
  · intro i hi
    have hn : ¬0<w i := fun h=>hi (Finset.mem_filter.mpr ⟨Finset.mem_univ i,h⟩)
    exact le_antisymm (le_of_not_gt hn) (hw.1 i)
theorem finite_variance_from_midpoints (n : ℕ) (x : Fin n→X)
    (γ : X→X→ℝ→X) (hγ : ∀ a b,Segment a b (γ a b))
    (m : X→X→X) (hm : ∀ u v,CNMidpoint u v (m u v))
    (D K : ℝ) (hD : 0≤D) (hK : 0≤K)
    (hdiam : ∀ u v : X,dist u v≤D)
    (hdef : ∀ z u v : X,defect z u v (m u v)≤K)
    (w : Fin n→ℝ) (hw : Prob w) :
    ∃ V c, VarianceApprox x w V c ((Nat.clog 2 n:ℝ)*(2*K)) := by
  classical
  let s := Finset.univ.filter (fun i=>0<w i)
  have hs := probability_support w hw
  have hc : s.card≤n := by simpa using Finset.card_le_card (Finset.filter_subset (fun i : Fin n=>0<w i) Finset.univ)
  apply balanced_variance x (2*K) (by positivity) γ _ (Nat.clog 2 n) s w hw hs
  · exact le_trans hc (Nat.le_pow_clog (by decide : 1<2) n)
  · intro z a b t ht0 ht1
    exact pair_gap_bound z a b (γ a b) (hγ a b) m hm D K hD hK hdiam hdef t ht0 ht1
theorem finite_Hilbert_midpoint_defect (n : ℕ) (hn : 0<n) (x : Fin n→X)
    (γ : X→X→ℝ→X) (hγ : ∀ a b,Segment a b (γ a b))
    (m : X→X→X) (hm : ∀ u v,CNMidpoint u v (m u v))
    (D κ : ℝ) (hD : 0≤D) (hκ : 0≤κ)
    (hdiam : ∀ u v : X,dist u v≤D)
    (hdef : ∀ z u v : X,defect z u v (m u v)≤κ*D^2) :
    ∃ u : Fin n→EuclideanSpace ℝ (Fin n), ∀ i j,
      dist (x i) (x j)≤dist (u i) (u j) ∧
      dist (u i) (u j)≤dist (x i) (x j)+D*Real.sqrt (2*κ*(n:ℝ)*(Nat.clog 2 n:ℝ)) := by
  let H := (Nat.clog 2 n:ℝ)*(2*(κ*D^2))
  have hH : 0≤H := by dsimp [H]; positivity
  obtain ⟨u,hu⟩ := finite_Hilbert_approx n hn x H hH
    (finite_variance_from_midpoints n x γ hγ m hm D (κ*D^2) hD (by positivity) hdiam hdef)
  refine ⟨u,?_⟩
  intro i j
  have he : Real.sqrt ((n:ℝ)*H)=D*Real.sqrt (2*κ*(n:ℝ)*(Nat.clog 2 n:ℝ)) := by
    rw [show (n:ℝ)*H=D^2*(2*κ*(n:ℝ)*(Nat.clog 2 n:ℝ)) by dsimp [H]; ring,
      Real.sqrt_mul (sq_nonneg D),Real.sqrt_sq hD]
  rw [←he]
  exact hu i j
theorem segment_center (x m : X) (γ : ℝ→X) (h : Segment x m γ) :
    MedianCenter x m (γ (2/3)) := by
  constructor
  · calc
      _ = dist (γ (2/3)) (γ 1) := by rw [h.2.1]
      _ = _ := by rw [h.2.2 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)]; norm_num; ring
  · calc
      _ = dist (γ (2/3)) (γ 0) := by rw [h.1]
      _ = _ := by rw [h.2.2 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)]; norm_num; ring
noncomputable def uniformCenter (γ : X→X→ℝ→X) (m : X→X→X) (x y z : X) := γ x (m y z) (2/3)
theorem uniform_triple_global_defect
    (γ : X→X→ℝ→X) (hγ : ∀ a b,Segment a b (γ a b))
    (m : X→X→X) (hm : ∀ u v,CNMidpoint u v (m u v))
    (D e : ℝ) (hD : 0≤D) (he : 0≤e) (hdiam : ∀ u v : X,dist u v≤D)
    (hcenter : ∀ x y z, dist (uniformCenter γ m x y z) (uniformCenter γ m y z x)≤e*D) :
    ∀ x y z : X, defect x y z (m y z)≤(12*e+9*e^2)*D^2 := by
  intro x y z
  exact (each_defect_bound x y z (m y z) (m z x) (m x y)
    (uniformCenter γ m x y z) (uniformCenter γ m y z x) (uniformCenter γ m z x y)
    (hm _ _) (hm _ _) (hm _ _) (segment_center _ _ _ (hγ _ _)) (segment_center _ _ _ (hγ _ _))
    (segment_center _ _ _ (hγ _ _)) D e hD he (hdiam _ _) (hdiam _ _) (hdiam _ _)
    (hcenter _ _ _) (hcenter _ _ _) (hcenter _ _ _)).1
theorem finite_uniform_triple_Hilbert (n : ℕ) (hn : 0<n) (x : Fin n→X)
    (γ : X→X→ℝ→X) (hγ : ∀ a b,Segment a b (γ a b))
    (m : X→X→X) (hm : ∀ u v,CNMidpoint u v (m u v))
    (D e : ℝ) (hD : 0≤D) (he : 0≤e) (_he1 : e≤1) (hdiam : ∀ u v : X,dist u v≤D)
    (hcenter : ∀ x y z, dist (uniformCenter γ m x y z) (uniformCenter γ m y z x)≤e*D) :
    ∃ u : Fin n→EuclideanSpace ℝ (Fin n), ∀ i j,
      dist (x i) (x j)≤dist (u i) (u j) ∧
      dist (u i) (u j)≤dist (x i) (x j)+D*Real.sqrt (2*(12*e+9*e^2)*(n:ℝ)*(Nat.clog 2 n:ℝ)) := by
  exact finite_Hilbert_midpoint_defect n hn x γ hγ m hm D (12*e+9*e^2) hD
    (by positivity) hdiam (uniform_triple_global_defect γ hγ m hm D e hD he hdiam hcenter)

theorem finite_uniform_triple_Hilbert_linear (n : ℕ) (hn : 0<n) (x : Fin n→X)
    (γ : X→X→ℝ→X) (hγ : ∀ a b,Segment a b (γ a b))
    (m : X→X→X) (hm : ∀ u v,CNMidpoint u v (m u v))
    (D e : ℝ) (hD : 0≤D) (he : 0≤e) (he1 : e≤1) (hdiam : ∀ u v : X,dist u v≤D)
    (hcenter : ∀ x y z,dist (uniformCenter γ m x y z) (uniformCenter γ m y z x)≤e*D) :
    ∃ u : Fin n→EuclideanSpace ℝ (Fin n), ∀ i j,
      dist (x i) (x j)≤dist (u i) (u j) ∧
      dist (u i) (u j)≤dist (x i) (x j)+D*Real.sqrt (42*e*(n:ℝ)*(Nat.clog 2 n:ℝ)) := by
  obtain ⟨u,hu⟩ := finite_uniform_triple_Hilbert n hn x γ hγ m hm D e hD he he1 hdiam hcenter
  refine ⟨u,fun i j=>⟨(hu i j).1,le_trans (hu i j).2 ?_⟩⟩
  have hcoeff : 12*e+9*e^2≤21*e := by nlinarith [mul_nonneg he (sub_nonneg.mpr he1)]
  have harg : 2*(12*e+9*e^2)*(n:ℝ)*(Nat.clog 2 n:ℝ)≤42*e*(n:ℝ)*(Nat.clog 2 n:ℝ) := by
    have hh := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hcoeff (by norm_num : (0:ℝ)≤2)) (Nat.cast_nonneg n)) (Nat.cast_nonneg (Nat.clog 2 n))
    linarith only [hh]
  exact add_le_add_right (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt harg) hD) _
theorem exact_CN_from_uniform_centers
    (γ : X→X→ℝ→X) (hγ : ∀ a b,Segment a b (γ a b))
    (m : X→X→X) (hm : ∀ u v,CNMidpoint u v (m u v))
    (he : ∀ x y z,uniformCenter γ m x y z=uniformCenter γ m y z x) :
    ∀ x y z : X, dist x (m y z)^2=(dist x y^2+dist x z^2)/2-dist y z^2/4 := by
  intro x y z
  have hh := (triple_equal_centers x y z (m y z) (m z x) (m x y)
    (uniformCenter γ m x y z) (uniformCenter γ m y z x) (uniformCenter γ m z x y)
    (hm _ _) (hm _ _) (hm _ _) (segment_center _ _ _ (hγ _ _)) (segment_center _ _ _ (hγ _ _))
    (segment_center _ _ _ (hγ _ _)) (he _ _ _) (he _ _ _)).1
  unfold defect at hh
  linarith

theorem exact_finite_Hilbert_from_uniform_centers (n : ℕ) (hn : 0<n) (x : Fin n→X)
    (γ : X→X→ℝ→X) (hγ : ∀ a b,Segment a b (γ a b))
    (m : X→X→X) (hm : ∀ u v,CNMidpoint u v (m u v))
    (he : ∀ x y z, uniformCenter γ m x y z=uniformCenter γ m y z x) :
    ∃ u : Fin n→EuclideanSpace ℝ (Fin n), ∀ i j,dist (u i) (u j)=dist (x i) (x j) := by
  classical
  have hdef : ∀ z u v : X,defect z u v (m u v)=0 := by
    intro z u v
    unfold defect
    rw [exact_CN_from_uniform_centers γ hγ m hm he]
    ring
  have hvar : ∀ w : Fin n→ℝ, Prob w→∃ V c, VarianceApprox x w V c 0 := by
    intro w hw
    let s := Finset.univ.filter (fun i=>0<w i)
    have hs := probability_support w hw
    have hc : s.card≤n := by simpa using Finset.card_le_card (Finset.filter_subset (fun i : Fin n=>0<w i) Finset.univ)
    have hh := balanced_variance x 0 (by norm_num) γ (by
      intro z a b t ht0 ht1
      have hh := pair_gap_exact z a b (γ a b) (hγ a b) m hm hdef t ht0 ht1
      change _=0 at hh
      exact ⟨hh.ge,hh.le⟩) (Nat.clog 2 n) s w hw hs (le_trans hc (Nat.le_pow_clog (by decide : 1<2) n))
    simpa only [mul_zero] using hh
  obtain ⟨u,hu⟩ := finite_Hilbert_approx n hn x 0 (by norm_num) hvar
  refine ⟨u,?_⟩
  intro i j
  obtain ⟨h1,h2⟩ := hu i j
  simp at h2
  exact le_antisymm h2 h1
end Full
end UniformTriple

#print axioms UniformTriple.cn_defect_nonneg
#print axioms UniformTriple.cn_midpoint_distance_bound
#print axioms UniformTriple.center_distance_square
#print axioms UniformTriple.single_median_lower
#print axioms UniformTriple.three_defect_sum
#print axioms UniformTriple.three_defect_linear
#print axioms UniformTriple.triple_equal_centers
#print axioms UniformTriple.each_defect_bound
#print axioms UniformTriple.radial_two_time
#print axioms UniformTriple.radial_monotonicity
#print axioms UniformTriple.radial_variance_deviation
#print axioms UniformTriple.pair_repr
#print axioms UniformTriple.pair_symm
#print axioms UniformTriple.pair_self_upper
#print axioms UniformTriple.pair_cross_lower
#print axioms UniformTriple.signed_parts
#print axioms UniformTriple.signed_mass
#print axioms UniformTriple.signed_energy_expand
#print axioms UniformTriple.signed_negative_approx
#print axioms UniformTriple.signed_negative_card
#print axioms UniformTriple.corrected_diagonal
#print axioms UniformTriple.corrected_symm
#print axioms UniformTriple.corrected_nonneg
#print axioms UniformTriple.correction_form
#print axioms UniformTriple.corrected_CND
#print axioms UniformTriple.corrected_sqrt_bound
#print axioms UniformTriple.bil_add_left
#print axioms UniformTriple.bil_add_right
#print axioms UniformTriple.bil_sub_left
#print axioms UniformTriple.bil_sub_right
#print axioms UniformTriple.bil_symm
#print axioms UniformTriple.spike_sum
#print axioms UniformTriple.bil_spike_right
#print axioms UniformTriple.bil_spike_both
#print axioms UniformTriple.gram_symm
#print axioms UniformTriple.gram_form_identity
#print axioms UniformTriple.gram_psd
#print axioms UniformTriple.bil_block
#print axioms UniformTriple.psd_diagonal
#print axioms UniformTriple.psd_zero_pivot
#print axioms UniformTriple.psd_rest
#print axioms UniformTriple.schur_form
#print axioms UniformTriple.schur_psd
#print axioms UniformTriple.gram_realization
#print axioms UniformTriple.finite_Hilbert_realization
#print axioms UniformTriple.finite_Hilbert_approx
#print axioms UniformTriple.doubled_unit
#print axioms UniformTriple.doubling_iterate
#print axioms UniformTriple.doubling_limit
#print axioms UniformTriple.segment_midpoint_eq
#print axioms UniformTriple.pairGap_mid_defect
#print axioms UniformTriple.pair_gap_bound_local
#print axioms UniformTriple.pair_gap_bound
#print axioms UniformTriple.pair_gap_exact
#print axioms UniformTriple.support_mass
#print axioms UniformTriple.normalize_mass
#print axioms UniformTriple.normalize_support
#print axioms UniformTriple.split_weight_identity
#print axioms UniformTriple.energy_split
#print axioms UniformTriple.balanced_variance
#print axioms UniformTriple.probability_support
#print axioms UniformTriple.finite_variance_from_midpoints
#print axioms UniformTriple.finite_Hilbert_midpoint_defect
#print axioms UniformTriple.segment_center
#print axioms UniformTriple.uniform_triple_global_defect
#print axioms UniformTriple.finite_uniform_triple_Hilbert
#print axioms UniformTriple.finite_uniform_triple_Hilbert_linear
#print axioms UniformTriple.exact_CN_from_uniform_centers
#print axioms UniformTriple.exact_finite_Hilbert_from_uniform_centers
