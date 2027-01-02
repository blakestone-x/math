import GraphAssembly
import Mathlib.Topology.Sequences
import Mathlib.Topology.Algebra.Group.Matrix
import Mathlib.Analysis.Complex.Polynomial.Basic
open scoped BigOperators Matrix ComplexOrder Topology
open Filter

namespace HornPatterns
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
def eigenBound (A : Matrix ι ι C) : ℝ := ∑ i : ι, ∑ j : ι, ‖A i j‖
omit [DecidableEq ι] in theorem eigen_norm_le_bound (A : Matrix ι ι C) (z : C) (h : Eigen ι A z) :
  ‖z‖ ≤ eigenBound A := by
  classical
  obtain ⟨v,hv,H⟩ := h
  obtain ⟨k,hk,hmax⟩ := Finset.exists_max_image (Finset.univ : Finset ι) (fun i => ‖v i‖) Finset.univ_nonempty
  have hp : 0<‖v k‖ := by
    by_contra! hh
    apply hv
    funext i
    exact norm_le_zero_iff.mp ((hmax i (Finset.mem_univ i)).trans hh)
  apply le_of_mul_le_mul_right _ hp
  calc
    _ = ‖z*v k‖ := (norm_mul _ _).symm
    _ = ‖∑ j, A k j*v j‖ := by rw [show z*v k = ∑ j, A k j*v j from (congrFun H k).symm]
    _ ≤ ∑ j, ‖A k j*v j‖ := norm_sum_le _ _
    _ = ∑ j, ‖A k j‖*‖v j‖ := by simp
    _ ≤ ∑ j, ‖A k j‖*‖v k‖ := by
      apply Finset.sum_le_sum
      intro j hj
      exact mul_le_mul_of_nonneg_left (hmax j hj) (norm_nonneg _)
    _ = (∑ j, ‖A k j‖)*‖v k‖ := by rw [Finset.sum_mul]
    _ ≤ _ := by
      apply mul_le_mul_of_nonneg_right _ (norm_nonneg _)
      exact Finset.single_le_sum (fun i hi => Finset.sum_nonneg (fun j hj => norm_nonneg _)) hk
omit [DecidableEq ι] [Nonempty ι] in theorem eigenBound_continuous : Continuous (eigenBound (ι:=ι)) := by
  unfold eigenBound
  fun_prop
def detAt (A : Matrix ι ι C) (z : C) : C := Matrix.det (z • (1 : Matrix ι ι C)-A)
omit [Nonempty ι] in theorem detAt_eval (A : Matrix ι ι C) (z : C) : detAt A z = A.charpoly.eval z := by
  rw [Matrix.eval_charpoly,detAt]
  congr 1
  ext i j
  by_cases h : i=j
  · subst j
    simp [Matrix.scalar]
  · simp [Matrix.scalar,Matrix.one_apply_ne h,Matrix.diagonal_apply_ne _ h]
omit [Nonempty ι] in theorem detAt_continuous : Continuous (fun p : Matrix ι ι C × C => detAt p.1 p.2) := by
  unfold detAt
  fun_prop
theorem prod_root_lower (roots : Multiset C) (z : C) (d : ℝ) (hd : 0≤d)
  (H : ∀ w∈roots, d≤‖z-w‖) : d^roots.card≤‖(roots.map (fun w => z-w)).prod‖ := by
  induction roots using Multiset.induction_on with
  | empty => simp
  | cons w roots ih =>
    rw [Multiset.card_cons,pow_succ,Multiset.map_cons,Multiset.prod_cons,norm_mul]
    have h1 : d≤‖z-w‖ := H w (by simp)
    have h2 := ih (fun v hv => H v (by simp [hv]))
    rw [mul_comm]
    exact mul_le_mul h1 h2 (pow_nonneg hd _) (norm_nonneg _)
omit [Nonempty ι] in theorem perron_det_lower (A : Matrix ι ι C) (r d : ℝ) (z : C) (hd : 0≤d)
  (hr : r+d≤‖z‖) (H : ∀ w, Eigen ι A w → ‖w‖≤r) :
  d^Fintype.card ι ≤ ‖detAt A z‖ := by
  have hs := IsAlgClosed.splits A.charpoly
  rw [detAt_eval,hs.eval_eq_prod_roots_of_monic A.charpoly_monic]
  have hc := (Polynomial.splits_iff_card_roots.mp hs)
  rw [Matrix.charpoly_natDegree_eq_dim] at hc
  rw [← hc]
  apply prod_root_lower _ z d hd
  intro w hw
  have he := (eigen_iff_charpoly A w).mpr ((Polynomial.mem_roots A.charpoly_monic.ne_zero).mp hw)
  have hh := H w he
  have hnorm : ‖z‖ ≤ ‖z-w‖ + ‖w‖ := by
    simpa using norm_add_le (z-w) w
  linarith
local instance : FirstCountableTopology (Matrix ι ι C) := inferInstanceAs (FirstCountableTopology (ι → ι → C))
theorem perron_closed : IsClosed {A : Matrix ι ι C | Perron ι A} := by
  classical
  apply isSeqClosed_iff_isClosed.mp
  intro seq A hseq hlim
  choose r hr hEr hmax using hseq
  have hrbound : ∀ k, r k ≤ eigenBound (seq k) := by
    intro k
    simpa [Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (hr k)] using eigen_norm_le_bound (seq k) (r k:C) (hEr k)
  have hB := eigenBound_continuous.continuousAt.tendsto.comp hlim
  have hBE : ∀ᶠ k in atTop, eigenBound (seq k) < eigenBound A+1 :=
    (tendsto_order.mp hB).2 _ (by linarith)
  have hR : ∃ᶠ k in atTop, r k ∈ Set.Icc 0 (eigenBound A+1) :=
    hBE.frequently.mono (fun k hk => ⟨hr k,(hrbound k).trans (le_of_lt hk)⟩)
  obtain ⟨r0,hr0,φ,hφ,hlimr⟩ := isCompact_Icc.tendsto_subseq' hR
  have hlimA := hlim.comp hφ.tendsto_atTop
  have hlimrC : Tendsto (fun k => (r (φ k):C)) atTop (𝓝 (r0:C)) := Complex.continuous_ofReal.continuousAt.tendsto.comp hlimr
  have hlimD := detAt_continuous.continuousAt.tendsto.comp (hlimA.prodMk_nhds hlimrC)
  have HD0 : ∀ k, detAt (seq (φ k)) (r (φ k):C)=0 := fun k => (detAt_eval _ _).trans ((eigen_iff_charpoly _ _).mp (hEr (φ k)))
  have HE : Eigen ι A (r0:C) := by
    apply (eigen_iff_charpoly _ _).mpr
    rw [← detAt_eval]
    exact tendsto_nhds_unique hlimD (by simp [Function.comp_def,HD0])
  refine ⟨r0,hr0.1,HE,?_⟩
  intro z hz
  by_contra! hh
  let d : ℝ := (‖z‖-r0)/2
  have hd : 0<d := by dsimp [d]; linarith
  have hth : r0<‖z‖-d := by dsimp [d]; linarith
  have hE : ∀ᶠ k in atTop, r (φ k)<‖z‖-d := (tendsto_order.mp hlimr).2 _ hth
  have hD : Tendsto (fun k => ‖detAt (seq (φ k)) z‖) atTop (𝓝 0) := by
    have hC := detAt_continuous.continuousAt.tendsto.comp (hlimA.prodMk_nhds (tendsto_const_nhds : Tendsto (fun _ : ℕ => z) atTop (𝓝 z)))
    have h0 : detAt A z=0 := (detAt_eval A z).trans ((eigen_iff_charpoly A z).mp hz)
    simpa [Function.comp_def,h0] using hC.norm
  have hlow : ∀ᶠ k in atTop, d^Fintype.card ι ≤ ‖detAt (seq (φ k)) z‖ :=
    hE.mono (fun k hk => perron_det_lower _ _ _ z hd.le (by linarith) (hmax (φ k)))
  have hh0 : d^Fintype.card ι≤0 := le_of_tendsto_of_tendsto tendsto_const_nhds hD hlow
  exact (not_le_of_gt (pow_pos hd _)) hh0
variable {V W : Type*} [Fintype V] [DecidableEq V] [Nonempty V] [Fintype W] [DecidableEq W] [Nonempty W]
def ExactPDFamily (R : V→V→Prop) (A : Matrix (V×W) (V×W) C) : Prop :=
  (∀ i j, R i j → (blockAt A i j).PosDef) ∧ (∀ i j, ¬R i j → blockAt A i j=0)
def perturbMask (R : V→V→Prop) [DecidableRel R] : Matrix (V×W) (V×W) C :=
  fun u v => if R u.1 v.1 then if u.2=v.2 then 1 else 0 else 0
def perturb (R : V→V→Prop) [DecidableRel R] (A : Matrix (V×W) (V×W) C) (eps : ℝ) :=
  A + (eps:C) • perturbMask R
omit [Fintype V] [DecidableEq V] [Nonempty V] [Fintype W] [Nonempty W] in theorem perturb_exactPD (R : V→V→Prop) [DecidableRel R] (A : Matrix (V×W) (V×W) C)
  (hA : BlockFamily R A) (eps : ℝ) (he : 0<eps) : ExactPDFamily R (perturb R A eps) := by
  constructor
  · intro i j hij
    have H : blockAt (perturb R A eps) i j = blockAt A i j + (eps:C) • (1 : Matrix W W C) := by
      ext p q
      simp only [blockAt,perturb,perturbMask,Matrix.add_apply,Matrix.smul_apply,if_pos hij]
      by_cases h : p=q <;> simp [h,Matrix.one_apply]
    rw [H]
    have hPD : ((eps:C) • (1 : Matrix W W C)).PosDef := by
      have Pe : 0 < (eps:C) := by exact_mod_cast he
      exact Matrix.PosDef.one.smul Pe
    exact Matrix.PosDef.posSemidef_add (hA.1 i j) hPD
  · intro i j hij
    have H : blockAt (perturb R A eps) i j = blockAt A i j := by
      ext p q
      simp only [blockAt,perturb,perturbMask,Matrix.add_apply,Matrix.smul_apply,if_neg hij,smul_zero,add_zero]
    rw [H]
    exact hA.2 i j hij
omit [Fintype V] [Nonempty V] [Fintype W] [Nonempty W] in theorem perturb_hermitian (R : V→V→Prop) [DecidableRel R] (A : Matrix (V×W) (V×W) C)
  (hA : A.IsHermitian) (hsym : ∀ i j, i≠j → (R i j ↔ R j i)) (eps : ℝ) :
  (perturb R A eps).IsHermitian := by
  have hMask : (perturbMask (W:=W) R).IsHermitian := by
    change (perturbMask R)ᴴ = perturbMask R
    ext u v
    have hR : R u.1 v.1 ↔ R v.1 u.1 := by
      by_cases he : u.1=v.1
      · rw [he]
      · exact hsym _ _ he
    simp only [Matrix.conjTranspose_apply,perturbMask]
    by_cases h1 : R u.1 v.1
    · rw [if_pos h1,if_pos (hR.mp h1)]
      by_cases h2 : u.2=v.2
      · rw [h2]; simp
      · rw [if_neg h2,if_neg (Ne.symm h2)]; simp
    · rw [if_neg h1,if_neg (fun h => h1 (hR.mpr h))]
      simp
  exact hA.add (hMask.smul (by exact Complex.conj_ofReal eps))
theorem exactPD_perturbation_exists (R : V→V→Prop) [DecidableRel R] (A : Matrix (V×W) (V×W) C)
  (hA : BlockFamily R A) (hbad : ¬Perron _ A) :
  ∃ eps : ℚ, 0<eps ∧ ExactPDFamily R (perturb R A eps) ∧ ¬Perron _ (perturb R A eps) := by
  have hcont : Continuous (perturb R A) := by unfold perturb; fun_prop
  have hop : IsOpen ((perturb R A) ⁻¹' {M : Matrix (V×W) (V×W) C | ¬Perron _ M}) :=
    perron_closed.isOpen_compl.preimage hcont
  have hzero : (0:ℝ) ∈ (perturb R A) ⁻¹' {M : Matrix (V×W) (V×W) C | ¬Perron _ M} := by
    simpa [perturb] using hbad
  obtain ⟨delta,hd,hsub⟩ := Metric.isOpen_iff.mp hop 0 hzero
  obtain ⟨eps,h0,hdel⟩ := exists_rat_btwn hd
  have he : (0:ℚ)<eps := by exact_mod_cast h0
  have hmem := hsub (show (eps:ℝ) ∈ Metric.ball 0 delta by
    rw [Metric.mem_ball,Real.dist_eq,sub_zero,abs_of_nonneg h0.le]; exact hdel)
  exact ⟨eps,he,perturb_exactPD R A hA _ h0,hmem⟩
omit [Fintype V] [DecidableEq V] [Nonempty V] [Fintype W] [DecidableEq W] [Nonempty W] in theorem exactPD_to_blockFamily (R : V→V→Prop) (A : Matrix (V×W) (V×W) C)
  (hA : ExactPDFamily R A) : BlockFamily R A := by
  refine ⟨?_,hA.2⟩
  intro i j
  by_cases h : R i j
  · exact (hA.1 i j h).posSemidef
  · rw [hA.2 i j h]
    exact Matrix.PosSemidef.zero
def UniversalExactPD (R : V→V→Prop) : Prop :=
  ∀ A : Matrix (V×W) (V×W) C, ExactPDFamily R A→Perron _ A
def UniversalHermitianExactPD (R : V→V→Prop) : Prop :=
  ∀ A : Matrix (V×W) (V×W) C, A.IsHermitian→ExactPDFamily R A→Perron _ A
theorem exactPD_relaxed_iff (R : V→V→Prop) : UniversalExactPD (W:=W) R ↔ UniversalPSD (W:=W) R := by
  classical
  constructor
  · intro H A hA
    by_contra hbad
    obtain ⟨eps,he,hPD,hno⟩ := exactPD_perturbation_exists R A hA hbad
    exact hno (H _ hPD)
  · intro H A hA
    exact H A (exactPD_to_blockFamily R A hA)
theorem hermitian_exactPD_relaxed_iff (R : V→V→Prop) (hsym : ∀ i j, i≠j → (R i j ↔ R j i)) :
  UniversalHermitianExactPD (W:=W) R ↔ UniversalHermitianPSD (W:=W) R := by
  classical
  constructor
  · intro H A hH hA
    by_contra hbad
    obtain ⟨eps,he,hPD,hno⟩ := exactPD_perturbation_exists R A hA hbad
    exact hno (H _ (perturb_hermitian R A hH hsym eps) hPD)
  · intro H A hH hA
    exact H A hH (exactPD_to_blockFamily R A hA)
theorem full_exactPD_directed (R : V→V→Prop) (f : Two ↪ W) :
  UniversalExactPD (W:=W) R ↔ HornSCC.SafeComponents R :=
  (exactPD_relaxed_iff R).trans (full_relaxed_directed R f)
theorem full_exactPD_hermitian (R : V→V→Prop) (hsym : ∀ i j, i≠j→(R i j ↔ R j i)) (f : Two ↪ W) :
  UniversalHermitianExactPD (W:=W) R ↔ OffBipartite R :=
  (hermitian_exactPD_relaxed_iff R hsym).trans (full_relaxed_hermitian R hsym f)
end
end HornPatterns

#print axioms HornPatterns.eigenBound
#print axioms HornPatterns.eigen_norm_le_bound
#print axioms HornPatterns.eigenBound_continuous
#print axioms HornPatterns.detAt
#print axioms HornPatterns.detAt_eval
#print axioms HornPatterns.detAt_continuous
#print axioms HornPatterns.prod_root_lower
#print axioms HornPatterns.perron_det_lower
#print axioms HornPatterns.perron_closed
#print axioms HornPatterns.ExactPDFamily
#print axioms HornPatterns.perturbMask
#print axioms HornPatterns.perturb
#print axioms HornPatterns.perturb_exactPD
#print axioms HornPatterns.perturb_hermitian
#print axioms HornPatterns.exactPD_perturbation_exists
#print axioms HornPatterns.exactPD_to_blockFamily
#print axioms HornPatterns.UniversalExactPD
#print axioms HornPatterns.UniversalHermitianExactPD
#print axioms HornPatterns.exactPD_relaxed_iff
#print axioms HornPatterns.hermitian_exactPD_relaxed_iff
#print axioms HornPatterns.full_exactPD_directed
#print axioms HornPatterns.full_exactPD_hermitian
