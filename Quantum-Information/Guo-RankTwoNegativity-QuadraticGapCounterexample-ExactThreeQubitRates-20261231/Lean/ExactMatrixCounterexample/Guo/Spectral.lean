import Guo.Bounds
namespace Guo
open scoped BigOperators
variable {n : ℕ}

structure SpectralData (M : Mat n) where
  eigenvalues : Fin n→ℝ
  basis : Fin n→Vec n
  unit : ∀ i,dot (basis i) (basis i)=1
  orth : ∀ i j,i≠j→dot (basis i) (basis j)=0
  eigen : ∀ i,M.mulVec (basis i)=eigenvalues i • basis i
  expand : ∀ u : Vec n,u=∑ i,dot u (basis i) • basis i

noncomputable def negWeight {M : Mat n} (S : SpectralData M) : ℝ :=
  ∑ i,max (-S.eigenvalues i) 0

theorem dot_add_right (u v w : Vec n) : dot u (v+w)=dot u v+dot u w := by
  unfold dot
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  simp [Pi.add_apply]; ring

theorem dot_sum_right {m : Type*} (s : Finset m) (u : Vec n) (f : m→Vec n) :
    dot u (∑ i∈s,f i)=∑ i∈s,dot u (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [dot]
  | insert i s hi ih => rw [Finset.sum_insert hi,Finset.sum_insert hi,dot_add_right,ih]

theorem bilinear_add_right (M : Mat n) (u v w : Vec n) :
    bilinear M u (v+w)=bilinear M u v+bilinear M u w := by
  unfold bilinear
  rw [Matrix.mulVec_add,dot_add_right]

theorem bilinear_sum_right {m : Type*} (s : Finset m) (M : Mat n) (u : Vec n) (f : m→Vec n) :
    bilinear M u (∑ i∈s,f i)=∑ i∈s,bilinear M u (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [bilinear,dot]
  | insert i s hi ih => rw [Finset.sum_insert hi,Finset.sum_insert hi,bilinear_add_right,ih]

theorem source_spectral_norm {M : Mat n} (S : SpectralData M) (u : Vec n) :
    normSq u=∑ i,(dot u (S.basis i))^2 := by
  change dot u u=_
  conv_lhs => arg 2; rw [S.expand u]
  rw [dot_sum_right]
  apply Finset.sum_congr rfl
  intro i hi
  rw [dot_smul_right,pow_two]

theorem source_spectral_quadratic {M : Mat n} (S : SpectralData M) (u : Vec n) :
    quadratic M u=∑ i,S.eigenvalues i*(dot u (S.basis i))^2 := by
  change bilinear M u u=_
  conv_lhs => arg 3; rw [S.expand u]
  rw [bilinear_sum_right]
  apply Finset.sum_congr rfl
  intro i hi
  rw [bilinear_smul_right]
  unfold bilinear
  rw [S.eigen,dot_smul_right]
  ring

theorem source_spectral_basis_quadratic {M : Mat n} (S : SpectralData M) (i : Fin n) :
    quadratic M (S.basis i)=S.eigenvalues i := by
  unfold quadratic
  rw [S.eigen,dot_smul_right,S.unit,mul_one]

theorem coefficient_bound {M : Mat n} (S : SpectralData M) (u : Vec n) (i : Fin n) :
    (dot u (S.basis i))^2≤normSq u := by
  rw [source_spectral_norm S]
  exact Finset.single_le_sum (f:=fun j : Fin n=>(dot u (S.basis j))^2) (fun j _=>sq_nonneg _) (Finset.mem_univ i)

theorem source_negWeight_rayleigh {M : Mat n} (S : SpectralData M) (u : Vec n) :
    -quadratic M u≤negWeight S*normSq u := by
  rw [source_spectral_quadratic S,negWeight,Finset.sum_mul,←Finset.sum_neg_distrib]
  apply Finset.sum_le_sum
  intro i hi
  by_cases h : 0≤S.eigenvalues i
  · rw [max_eq_right (neg_nonpos.mpr h),zero_mul]
    have hh := mul_nonneg h (sq_nonneg (dot u (S.basis i)))
    linarith
  · rw [max_eq_left (neg_nonneg.mpr (le_of_not_ge h)),neg_mul]
    simpa only [neg_mul] using mul_le_mul_of_nonneg_left (coefficient_bound S u i) (neg_nonneg.mpr (le_of_not_ge h))

theorem source_negWeight_one_upper {M : Mat n} (hM : symmetric M) (S : SpectralData M)
    (ell : Vec n→ₗ[ℝ] ℝ) (hneg : ∀ u,0≤2*quadratic M u+(ell u)^2)
    (B : ℝ) (hB : 0≤B) (hmin : ∀ u,-B*normSq u≤quadratic M u) :
    negWeight S≤B := by
  classical
  by_cases h : ∃ i,S.eigenvalues i<0
  · obtain ⟨i,hi⟩ := h
    have hj (j : Fin n) (hne : j≠i) : 0≤S.eigenvalues j := by
      have hp := source_complement_psd M hM (S.basis i) (-S.eigenvalues i)
        (neg_pos.mpr hi) (by unfold normSq; rw [S.unit]; norm_num)
        (by simpa using S.eigen i) ell hneg (S.basis j) (S.orth j i hne)
      rwa [source_spectral_basis_quadratic] at hp
    unfold negWeight
    rw [Finset.sum_eq_single i]
    · rw [max_eq_left (neg_nonneg.mpr hi.le)]
      have hh := hmin (S.basis i)
      rw [source_spectral_basis_quadratic, normSq,S.unit,mul_one] at hh
      linarith
    · intro j hm hne
      rw [max_eq_right (neg_nonpos.mpr (hj j hne))]
    · simp
  · unfold negWeight
    rw [Finset.sum_eq_zero]
    · exact hB
    · intro i hi
      exact max_eq_right (neg_nonpos.mpr (le_of_not_gt (fun hh=>h ⟨i,hh⟩)))

theorem source_even_min_bound (L : ℝ) (hL : 0<L) (u : Vec 4) :
    -q1 L*normSq u≤quadratic (evenBlock (amp L)) u := by
  let W := w (r L)
  let D := 1+(r L)^2
  let a := dot u W/D
  let z := u-a • W
  have hD : 0<D := by dsimp [D]; positivity
  have hW : normSq W=D := norm_w _
  have ha : dot u W=a*D := by dsimp [a]; field_simp
  have horth : dot z W=0 := by dsimp [z]; rw [dot_sub_left,dot_smul_left,←normSq,hW,ha,sub_self]
  have hpos := source_even_complement L hL z horth
  have hcross := bilinear_eigen (evenBlock (amp L)) W u (q1 L) (source_even_eigen L hL)
  have hww : quadratic (evenBlock (amp L)) W=(-q1 L)*D := quad_w_eigen (source_even_eigen L hL)
  have hzQ : quadratic (evenBlock (amp L)) z=quadratic (evenBlock (amp L)) u+q1 L*a^2*D := by
    dsimp [z]; rw [quadratic_sub_scale _ (source_even_symmetric _),hcross,ha,hww]; ring
  have hnorm : normSq u=normSq z+a^2*D := by dsimp [z]; rw [normSq_sub_scale,ha,hW]; ring
  rw [hnorm]
  rw [hzQ] at hpos
  have hh := mul_nonneg (source_q_positive L hL).2.1.le (normSq_nonneg z)
  nlinarith

theorem source_odd_symmetric (p : Amp) : symmetric (oddBlock p) := by
  intro i j
  fin_cases i <;> fin_cases j <;> norm_num [oddBlock]

theorem source_odd_one_upper (L : ℝ) (hL : 0<L) (htq : t L<q0 L)
    (S : SpectralData (oddBlock (amp L))) :
    negWeight S≤q0 L+t L/(1+(r L)^2)+(t L)^2/(q0 L-t L) := by
  have ht := (source_q_positive L hL).2.2
  have hq := (source_q_positive L hL).1
  have hd := sub_pos.mpr htq
  apply source_negWeight_one_upper (source_odd_symmetric _) S (oddLinear _)
  · intro u
    have h := source_odd_one_negative_square (amp L) 0 (by norm_num) u
    have he : yOdd (amp L) 0=oddBlock (amp L) := by simp [yOdd]
    rw [he] at h
    exact h
  · positivity
  · exact source_rankone_quadratic_bound L hL htq

theorem source_even_one_upper (L : ℝ) (hL : 0<L)
    (S : SpectralData (evenBlock (amp L))) :
    negWeight S≤q1 L :=
  source_negWeight_one_upper (source_even_symmetric _) S (evenLinear _)
    (source_even_one_negative_square _) _ (source_q_positive L hL).2.1.le
    (source_even_min_bound L hL)

end Guo

#print axioms Guo.dot_add_right
#print axioms Guo.dot_sum_right
#print axioms Guo.bilinear_add_right
#print axioms Guo.bilinear_sum_right
#print axioms Guo.source_spectral_norm
#print axioms Guo.source_spectral_quadratic
#print axioms Guo.source_spectral_basis_quadratic
#print axioms Guo.coefficient_bound
#print axioms Guo.source_negWeight_rayleigh
#print axioms Guo.source_negWeight_one_upper
#print axioms Guo.source_even_min_bound
#print axioms Guo.source_odd_symmetric
#print axioms Guo.source_odd_one_upper
#print axioms Guo.source_even_one_upper
