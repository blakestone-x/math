import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Algebra.Polynomial.BigOperators
import RankOne
open scoped BigOperators Matrix
open Unitary
namespace AKRankOne
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem unitary_column_norm (U : Matrix.unitaryGroup ι C) (k : ι) :
  ∑ i, (U : Matrix ι ι C) i k * star ((U : Matrix ι ι C) i k) = 1 := by
  have H := congrArg (fun A : Matrix ι ι C => A k k) (Unitary.coe_star_mul_self U)
  simp only [Matrix.star_eq_conjTranspose,Matrix.mul_apply,Matrix.conjTranspose_apply,Matrix.one_apply_eq] at H
  simpa only [mul_comm] using H
theorem unitary_conj_charpoly (U : Matrix.unitaryGroup ι C) (M : Matrix ι ι C) :
  (conjStarAlgAut C _ U M).charpoly = M.charpoly := by
  rw [conjStarAlgAut_apply,Matrix.charpoly_mul_comm,← Matrix.mul_assoc]
  simp
omit [Fintype ι] in
theorem exceptional_diagonal (beta b : ℝ) (k : ι) :
  Matrix.diagonal (fun i : ι => ((if i=k then beta+b else beta):ℝ) : ι → C) =
    (beta:C) • (1 : Matrix ι ι C) + (b:C) • Matrix.diagonal (fun i => if i=k then (1:C) else 0) := by
  ext i j
  simp only [Matrix.add_apply,Matrix.smul_apply]
  by_cases hij : i=j
  · subst j
    by_cases hik : i=k
    · simp [hik]
    · simp [hik]
  · simp [Matrix.diagonal_apply_ne _ hij,Matrix.one_apply_ne hij]
theorem conjugated_single_projector (U : Matrix.unitaryGroup ι C) (k : ι) :
  conjStarAlgAut C _ U (Matrix.diagonal (fun i => if i=k then (1:C) else 0)) =
    outer (fun i => (U : Matrix ι ι C) i k) (fun i => star ((U : Matrix ι ι C) i k)) := by
  rw [conjStarAlgAut_apply]
  ext i j
  rw [Matrix.mul_apply]
  simp only [Matrix.mul_diagonal,Matrix.star_eq_conjTranspose,Matrix.conjTranspose_apply,outer]
  simp [mul_ite]
theorem conjugated_exceptional (U : Matrix.unitaryGroup ι C) (beta b : ℝ) (k : ι) :
  conjStarAlgAut C _ U (Matrix.diagonal (fun i : ι => ((if i=k then beta+b else beta):ℝ) : ι → C)) =
    B (fun i => (U : Matrix ι ι C) i k) (fun i => star ((U : Matrix ι ι C) i k)) (beta:C) (b:C) := by
  rw [exceptional_diagonal,map_add,map_smul,map_smul,map_one,conjugated_single_projector]
  rfl
theorem arbitrary_pair_normal_form (A Bmat : Matrix ι ι C)
  (hA : A.IsHermitian) (hB : Bmat.IsHermitian) (beta b : ℝ) (k : ι)
  (hvals : ∀ i, hB.eigenvalues i = if i=k then beta+b else beta) :
  ∃ v : ι → C, (∑ i, v i*star (v i) = 1) ∧
    ((A + Complex.I • Bmat)ᴴ * (A + Complex.I • Bmat)).charpoly =
    ((actualM hA.eigenvalues v beta b)ᴴ * actualM hA.eigenvalues v beta b).charpoly := by
  let U := hA.eigenvectorUnitary
  let W := hB.eigenvectorUnitary
  let Z := star U * W
  let v : ι → C := fun i => (Z : Matrix ι ι C) i k
  have Hnorm : ∑ i, v i*star (v i) = 1 := unitary_column_norm Z k
  refine ⟨v,Hnorm,?_⟩
  let aut := conjStarAlgAut C _ (star U)
  have HA : aut A = diagA (fun i => (hA.eigenvalues i:C)) := hA.conjStarAlgAut_star_eigenvectorUnitary
  have HB : aut Bmat = B v (fun i => star (v i)) (beta:C) (b:C) := by
    change conjStarAlgAut C _ (star U) Bmat = _
    conv_lhs => rw [hB.spectral_theorem,← conjStarAlgAut_mul_apply]
    have Hdiag : Matrix.diagonal (RCLike.ofReal ∘ hB.eigenvalues : ι → C) =
        Matrix.diagonal (fun i : ι => ((if i=k then beta+b else beta):ℝ) : ι → C) := by
      congr
      funext i
      change (↑(hB.eigenvalues i):C) = _
      rw [hvals]
    rw [Hdiag]
    exact conjugated_exceptional Z beta b k
  have HM : aut (A + Complex.I • Bmat) = actualM hA.eigenvalues v beta b := by
    rw [map_add,map_smul,HA,HB]
    rfl
  rw [← HM]
  change (star (A + Complex.I • Bmat) * (A + Complex.I • Bmat)).charpoly =
    (star (aut (A + Complex.I • Bmat)) * aut (A + Complex.I • Bmat)).charpoly
  rw [← map_star,← map_mul]
  symm
  exact unitary_conj_charpoly (star U) _
theorem arbitrary_pair_criterion (A Bmat : Matrix ι ι C)
  (hA : A.IsHermitian) (hB : Bmat.IsHermitian) (beta b : ℝ) (k : ι)
  (hvals : ∀ i, hB.eigenvalues i = if i=k then beta+b else beta) :
  ∃ weights : ι → ℝ, (∀ i, 0 ≤ weights i) ∧ (∑ i, weights i = 1) ∧
    spectralD hA.eigenvalues beta ((A + Complex.I • Bmat)ᴴ * (A + Complex.I • Bmat)).charpoly =
      weightT hA.eigenvalues weights beta b * (weightT hA.eigenvalues weights beta b).comp (-Polynomial.X) := by
  obtain ⟨v,hv,H⟩ := arbitrary_pair_normal_form A Bmat hA hB beta b k hvals
  exact (exact_weighted_factor_criterion hA.eigenvalues beta b _).mp ⟨v,hv,H.symm⟩
theorem eigenvalues_exceptional_of_charpoly [Nonempty ι] (Bmat : Matrix ι ι C)
  (hB : Bmat.IsHermitian) (beta b : ℝ)
  (hchar : Bmat.charpoly = (Polynomial.X-Polynomial.C (beta:C))^(Fintype.card ι-1) *
    (Polynomial.X-Polynomial.C ((beta+b:ℝ):C))) :
  ∃ k : ι, ∀ i, hB.eigenvalues i = if i=k then beta+b else beta := by
  classical
  have H := hB.roots_charpoly_eq_eigenvalues
  rw [hchar,Polynomial.roots_mul (mul_ne_zero (pow_ne_zero _ (Polynomial.X_sub_C_ne_zero _))
      (Polynomial.X_sub_C_ne_zero _)),Polynomial.roots_pow,Polynomial.roots_X_sub_C,Polynomial.roots_X_sub_C] at H
  have HR : ∀ i, hB.eigenvalues i = beta ∨ hB.eigenvalues i = beta+b := by
    intro i
    have hi : (RCLike.ofReal (hB.eigenvalues i):C) ∈ (Finset.univ.val.map (RCLike.ofReal ∘ hB.eigenvalues)) :=
      Multiset.mem_map.mpr ⟨i,by simp,rfl⟩
    rw [← H] at hi
    rcases Multiset.mem_add.mp hi with h|h
    · left
      have h' := Multiset.mem_of_mem_nsmul h
      have hh := Multiset.mem_singleton.mp h'
      change (↑(hB.eigenvalues i):C) = ↑beta at hh
      exact Complex.ofReal_inj.mp hh
    · right
      have hh := Multiset.mem_singleton.mp h
      change (↑(hB.eigenvalues i):C) = ↑(beta+b) at hh
      exact Complex.ofReal_inj.mp hh
  by_cases hb : b = 0
  · let k : ι := Classical.choice inferInstance
    refine ⟨k,fun i => ?_⟩
    have hi : hB.eigenvalues i = beta := by rcases HR i with h|h <;> simpa [hb] using h
    simp [hb,hi]
  · have hcnt := congrArg (Multiset.count (((beta+b:ℝ):C))) H
    simp [Multiset.nsmul_singleton,Multiset.count_add,Multiset.count_replicate,hb] at hcnt
    have hcard : (Finset.univ.filter fun i => hB.eigenvalues i = beta+b).card = 1 := by
      rw [Multiset.count_map] at hcnt
      simpa [Multiset.countP_eq_card_filter,← Finset.filter_val,← Complex.ofReal_add,eq_comm,Complex.ofReal_inj] using hcnt.symm
    obtain ⟨k,hk⟩ := Finset.card_eq_one.mp hcard
    refine ⟨k,fun i => ?_⟩
    by_cases hi : i=k
    · subst i
      have hm : k ∈ Finset.univ.filter (fun i => hB.eigenvalues i = beta+b) := by rw [hk]; simp
      simp [(Finset.mem_filter.mp hm).2]
    · rw [if_neg hi]
      rcases HR i with h|h
      · exact h
      · have hm : i ∈ Finset.univ.filter (fun i => hB.eigenvalues i = beta+b) := by simp [h]
        rw [hk] at hm
        exact (hi (Finset.mem_singleton.mp hm)).elim
theorem fixed_hermitian_inverse [Nonempty ι] (A : Matrix ι ι C) (hA : A.IsHermitian)
  (beta b : ℝ) (S : Polynomial C) :
  (∃ Bmat : Matrix ι ι C, Bmat.IsHermitian ∧
    Bmat.charpoly = (Polynomial.X-Polynomial.C (beta:C))^(Fintype.card ι-1) *
      (Polynomial.X-Polynomial.C ((beta+b:ℝ):C)) ∧
    ((A + Complex.I • Bmat)ᴴ * (A + Complex.I • Bmat)).charpoly = S) ↔
  (∃ weights : ι → ℝ, (∀ i, 0 ≤ weights i) ∧ (∑ i, weights i = 1) ∧
    spectralD hA.eigenvalues beta S = weightT hA.eigenvalues weights beta b *
      (weightT hA.eigenvalues weights beta b).comp (-Polynomial.X)) := by
  constructor
  · rintro ⟨Bmat,hB,hchar,hS⟩
    obtain ⟨k,hk⟩ := eigenvalues_exceptional_of_charpoly Bmat hB beta b hchar
    rw [← hS]
    exact arbitrary_pair_criterion A Bmat hA hB beta b k hk
  · intro H
    obtain ⟨v,hv,hS⟩ := (exact_weighted_factor_criterion hA.eigenvalues beta b S).mpr H
    let U := hA.eigenvectorUnitary
    let aut := conjStarAlgAut C _ U
    let B0 := B v (fun i => star (v i)) (beta:C) (b:C)
    let Bmat := aut B0
    have hB0 : B0ᴴ = B0 := B_hermitian v beta b
    have hB : Bmat.IsHermitian := by
      change (aut B0)ᴴ = aut B0
      change star (aut B0) = aut B0
      rw [← map_star,Matrix.star_eq_conjTranspose,hB0]
    refine ⟨Bmat,hB,?_,?_⟩
    · change (aut B0).charpoly = _
      rw [unitary_conj_charpoly U B0]
      simpa using B_charpoly v (fun i => star (v i)) (beta:C) (b:C) hv
    · have HA : A = aut (diagA (fun i => (hA.eigenvalues i:C))) := hA.spectral_theorem
      have HM : A + Complex.I • Bmat = aut (actualM hA.eigenvalues v beta b) := by
        conv_lhs => rw [HA]
        change aut _ + Complex.I • aut B0 = aut _
        rw [← map_smul,← map_add]
        rfl
      rw [HM]
      change (star (aut (actualM hA.eigenvalues v beta b)) * aut (actualM hA.eigenvalues v beta b)).charpoly = S
      rw [← map_star,← map_mul,unitary_conj_charpoly U]
      exact hS
theorem diagonal_A_arbitrary_B_inverse [Nonempty ι] (a : ι → ℝ) (beta b : ℝ) (S : Polynomial C) :
  (∃ Bmat : Matrix ι ι C, Bmat.IsHermitian ∧
    Bmat.charpoly = (Polynomial.X-Polynomial.C (beta:C))^(Fintype.card ι-1) *
      (Polynomial.X-Polynomial.C ((beta+b:ℝ):C)) ∧
    ((diagA (fun i => (a i:C)) + Complex.I • Bmat)ᴴ *
      (diagA (fun i => (a i:C)) + Complex.I • Bmat)).charpoly = S) ↔
  (∃ weights : ι → ℝ, (∀ i, 0 ≤ weights i) ∧ (∑ i, weights i = 1) ∧
    spectralD a beta S = weightT a weights beta b *
      (weightT a weights beta b).comp (-Polynomial.X)) := by
  constructor
  · rintro ⟨Bmat,hB,hchar,hS⟩
    obtain ⟨k,hvals⟩ := eigenvalues_exceptional_of_charpoly Bmat hB beta b hchar
    let W := hB.eigenvectorUnitary
    let v : ι → C := fun i => (W : Matrix ι ι C) i k
    have HB : Bmat = B v (fun i => star (v i)) (beta:C) (b:C) := by
      conv_lhs => rw [hB.spectral_theorem]
      have Hdiag : Matrix.diagonal (RCLike.ofReal ∘ hB.eigenvalues : ι → C) =
        Matrix.diagonal (fun i : ι => ((if i=k then beta+b else beta):ℝ) : ι → C) := by
        congr
        funext i
        change (↑(hB.eigenvalues i):C) = _
        rw [hvals]
      rw [Hdiag]
      exact conjugated_exceptional W beta b k
    rw [HB] at hS
    exact (exact_weighted_factor_criterion a beta b S).mp ⟨v,unitary_column_norm W k,hS⟩
  · intro H
    obtain ⟨v,hv,hS⟩ := (exact_weighted_factor_criterion a beta b S).mpr H
    exact ⟨B v (fun i => star (v i)) (beta:C) (b:C),
      B_hermitian v beta b, by simpa using B_charpoly v (fun i => star (v i)) (beta:C) (b:C) hv,hS⟩
theorem prescribed_hermitian_spectra_inverse [Nonempty ι] (a : ι → ℝ) (beta b : ℝ) (S : Polynomial C) :
  (∃ A Bmat : Matrix ι ι C, A.IsHermitian ∧ Bmat.IsHermitian ∧
    A.charpoly = Ppoly (fun i => (a i:C)) ∧
    Bmat.charpoly = (Polynomial.X-Polynomial.C (beta:C))^(Fintype.card ι-1) *
      (Polynomial.X-Polynomial.C ((beta+b:ℝ):C)) ∧
    ((A + Complex.I • Bmat)ᴴ * (A + Complex.I • Bmat)).charpoly = S) ↔
  (∃ weights : ι → ℝ, (∀ i, 0 ≤ weights i) ∧ (∑ i, weights i = 1) ∧
    spectralD a beta S = weightT a weights beta b *
      (weightT a weights beta b).comp (-Polynomial.X)) := by
  let D := diagA (fun i => (a i:C))
  have hD : D.IsHermitian := diag_hermitian a
  have HD : D.charpoly = Ppoly (fun i => (a i:C)) := Matrix.charpoly_diagonal _
  constructor
  · rintro ⟨A,Bmat,hA,hB,hAchar,hBchar,hS⟩
    have heig : hA.eigenvalues = hD.eigenvalues :=
      (hA.eigenvalues_eq_eigenvalues_iff hD).mpr (hAchar.trans HD.symm)
    have H := (fixed_hermitian_inverse A hA beta b S).mp ⟨Bmat,hB,hBchar,hS⟩
    rw [heig] at H
    have H' := (fixed_hermitian_inverse D hD beta b S).mpr H
    exact (diagonal_A_arbitrary_B_inverse a beta b S).mp H'
  · intro H
    obtain ⟨Bmat,hB,hBchar,hS⟩ := (diagonal_A_arbitrary_B_inverse a beta b S).mpr H
    exact ⟨D,Bmat,hD,hB,HD,hBchar,hS⟩
theorem real_symmetric_pair_witness [Nonempty ι] (a : ι → ℝ) (beta b : ℝ) (S : Polynomial C)
  (H : ∃ weights : ι → ℝ, (∀ i, 0 ≤ weights i) ∧ (∑ i, weights i = 1) ∧
    spectralD a beta S = weightT a weights beta b *
      (weightT a weights beta b).comp (-Polynomial.X)) :
  ∃ A Bmat : Matrix ι ι C, A.IsHermitian ∧ Bmat.IsHermitian ∧
    (∀ i j, (A i j).im = 0 ∧ (Bmat i j).im = 0) ∧
    A.charpoly = Ppoly (fun i => (a i:C)) ∧
    Bmat.charpoly = (Polynomial.X-Polynomial.C (beta:C))^(Fintype.card ι-1) *
      (Polynomial.X-Polynomial.C ((beta+b:ℝ):C)) ∧
    ((A + Complex.I • Bmat)ᴴ * (A + Complex.I • Bmat)).charpoly = S := by
  obtain ⟨v,hreal,hv,hS⟩ := real_witness a beta b S ((exact_weighted_factor_criterion a beta b S).mpr H)
  refine ⟨diagA (fun i => (a i:C)), B v (fun i => star (v i)) (beta:C) (b:C),
    diag_hermitian a,B_hermitian v beta b,?_,Matrix.charpoly_diagonal _,?_,hS⟩
  · intro i j
    constructor
    · by_cases hij : i=j
      · subst j
        simp [diagA]
      · simp [diagA,Matrix.diagonal_apply_ne _ hij]
    · simp only [B,Matrix.add_apply,Matrix.smul_apply,outer,smul_eq_mul,Complex.add_im,Complex.mul_im,
        Complex.ofReal_re,Complex.ofReal_im,Complex.star_def,Complex.conj_im,hreal,zero_mul,add_zero]
      by_cases hij : i=j <;> simp [Matrix.one_apply,hij]
  · simpa using B_charpoly v (fun i => star (v i)) (beta:C) (b:C) hv
theorem weightT_partial_fraction (a weights : ι → ℝ) (beta b : ℝ) (x : C)
  (hb : b ≠ 0) (hx : x ≠ 0) (hp : ∀ i, x-(a i:C) ≠ 0) :
  ((weightT a weights beta b).eval x-(beta:C)*P (fun i => (a i:C)) x) /
    ((b:C)*x*P (fun i => (a i:C)) x) =
      ∑ i, (weights i:C)/(x-(a i:C)) := by
  rw [weightT,eval_Tpoly _ _ _ _ _ x hp,T,F]
  simp only [mul_one]
  have hP : P (fun i => (a i:C)) x ≠ 0 := by
    unfold P
    exact Finset.prod_ne_zero_iff.mpr (fun i hi => hp i)
  have hb' : (b:C) ≠ 0 := by exact_mod_cast hb
  field_simp [hb',hx,hP]
  ring
omit [DecidableEq ι] in
theorem Ppoly_degree (a : ι → C) : (Ppoly a).natDegree = Fintype.card ι := by
  unfold Ppoly
  rw [Polynomial.natDegree_prod_of_monic]
  · simp
  · intro i hi
    exact Polynomial.monic_X_sub_C _
theorem Qpoly_degree (a v w : ι → C) :
  (Qpoly a v w).natDegree ≤ Fintype.card ι-1 := by
  unfold Qpoly
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro i hi
  apply (Polynomial.natDegree_C_mul_le _ _).trans
  rw [Polynomial.natDegree_prod_of_monic]
  · simp [Finset.card_erase_of_mem hi]
  · intro j hj
    exact Polynomial.monic_X_sub_C _
theorem weightT_degree [Nonempty ι] (a weights : ι → ℝ) (beta b : ℝ) :
  (weightT a weights beta b).natDegree ≤ Fintype.card ι := by
  unfold weightT Tpoly
  apply Polynomial.natDegree_add_le_of_degree_le
  · exact (Polynomial.natDegree_C_mul_le _ _).trans (by rw [Ppoly_degree])
  · have hd := Qpoly_degree (fun i => (a i:C)) (fun i => (weights i:C)) (fun _ => 1)
    apply (Polynomial.natDegree_mul_le).trans
    have h1 := Polynomial.natDegree_mul_le (p:=Polynomial.C (b:C)) (q:=Polynomial.X)
    simp at h1
    have hc : 0 < Fintype.card ι := Fintype.card_pos
    omega
def realWeightT (a weights : ι → ℝ) (beta b : ℝ) : Polynomial ℝ :=
  Polynomial.C beta * (∏ i, (Polynomial.X-Polynomial.C (a i))) +
    Polynomial.C b * Polynomial.X * ∑ i, Polynomial.C (weights i) *
      ∏ j ∈ Finset.univ.erase i, (Polynomial.X-Polynomial.C (a j))
theorem weightT_real_polynomial (a weights : ι → ℝ) (beta b : ℝ) :
  (realWeightT a weights beta b).map Complex.ofRealHom = weightT a weights beta b := by
  simp [realWeightT,weightT,Tpoly,Ppoly,Qpoly,Polynomial.map_prod,Polynomial.map_sum]
theorem partial_fraction_unique (a weights : ι → ℝ) (beta b : ℝ) (T0 : Polynomial C) (hb : b ≠ 0)
  (H : ∀ x : C, x ≠ 0 → (∀ i, x-(a i:C) ≠ 0) →
    (T0.eval x-(beta:C)*P (fun i => (a i:C)) x) / ((b:C)*x*P (fun i => (a i:C)) x) =
      ∑ i, (weights i:C)/(x-(a i:C))) : T0 = weightT a weights beta b := by
  apply Polynomial.eq_of_infinite_eval_eq
  have Hinf : (Set.univ \ ({0} ∪ Set.range (fun i => (a i:C)))).Infinite :=
    Set.infinite_univ.diff ((Set.finite_singleton 0).union (Set.finite_range _))
  apply Hinf.mono
  intro x hx
  have hx0 : x ≠ 0 := by
    intro he
    exact hx.2 (Or.inl he)
  have hp : ∀ i, x-(a i:C) ≠ 0 := by
    intro i h
    exact hx.2 (Or.inr ⟨i,(sub_eq_zero.mp h).symm⟩)
  have hP : P (fun i => (a i:C)) x ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun i hi => hp i)
  have hb' : (b:C) ≠ 0 := by exact_mod_cast hb
  have hd := mul_ne_zero (mul_ne_zero hb' hx0) hP
  have HE := (H x hx0 hp).trans (weightT_partial_fraction a weights beta b x hb hx0 hp).symm
  exact sub_left_inj.mp ((div_left_inj' hd).mp HE)
theorem actual_real_factor_criterion [Nonempty ι] (a : ι → ℝ) (beta b : ℝ) (S : Polynomial C) (hb : b ≠ 0) :
  (∃ A Bmat : Matrix ι ι C, A.IsHermitian ∧ Bmat.IsHermitian ∧
    A.charpoly = Ppoly (fun i => (a i:C)) ∧
    Bmat.charpoly = (Polynomial.X-Polynomial.C (beta:C))^(Fintype.card ι-1) *
      (Polynomial.X-Polynomial.C ((beta+b:ℝ):C)) ∧
    ((A + Complex.I • Bmat)ᴴ * (A + Complex.I • Bmat)).charpoly = S) ↔
  (∃ T0 : Polynomial ℝ, T0.natDegree ≤ Fintype.card ι ∧
    spectralD a beta S = T0.map Complex.ofRealHom * (T0.map Complex.ofRealHom).comp (-Polynomial.X) ∧
    ∃ weights : ι → ℝ, (∀ i, 0 ≤ weights i) ∧ (∑ i, weights i = 1) ∧
      ∀ x : C, x ≠ 0 → (∀ i, x-(a i:C) ≠ 0) →
      ((T0.map Complex.ofRealHom).eval x-(beta:C)*P (fun i => (a i:C)) x) /
        ((b:C)*x*P (fun i => (a i:C)) x) = ∑ i, (weights i:C)/(x-(a i:C))) := by
  rw [prescribed_hermitian_spectra_inverse a beta b S]
  constructor
  · rintro ⟨weights,hpos,hsum,H⟩
    refine ⟨realWeightT a weights beta b,?_,?_,weights,hpos,hsum,?_⟩
    · have Hdeg := weightT_degree a weights beta b
      rw [← weightT_real_polynomial,Polynomial.natDegree_map_eq_of_injective (f:=Complex.ofRealHom) Complex.ofReal_injective] at Hdeg
      exact Hdeg
    · rw [weightT_real_polynomial]
      exact H
    · intro x hx hp
      rw [weightT_real_polynomial]
      exact weightT_partial_fraction a weights beta b x hb hx hp
  · rintro ⟨T0,hdeg,H,weights,hpos,hsum,hF⟩
    have Hunique := partial_fraction_unique a weights beta b (T0.map Complex.ofRealHom) hb hF
    rw [Hunique] at H
    exact ⟨weights,hpos,hsum,H⟩
end
end AKRankOne








#print axioms AKRankOne.unitary_column_norm
#print axioms AKRankOne.unitary_conj_charpoly
#print axioms AKRankOne.exceptional_diagonal
#print axioms AKRankOne.conjugated_single_projector
#print axioms AKRankOne.conjugated_exceptional
#print axioms AKRankOne.arbitrary_pair_normal_form
#print axioms AKRankOne.arbitrary_pair_criterion
#print axioms AKRankOne.eigenvalues_exceptional_of_charpoly
#print axioms AKRankOne.fixed_hermitian_inverse
#print axioms AKRankOne.diagonal_A_arbitrary_B_inverse
#print axioms AKRankOne.prescribed_hermitian_spectra_inverse
#print axioms AKRankOne.real_symmetric_pair_witness
#print axioms AKRankOne.weightT_partial_fraction
#print axioms AKRankOne.Ppoly_degree
#print axioms AKRankOne.Qpoly_degree
#print axioms AKRankOne.weightT_degree
#print axioms AKRankOne.realWeightT
#print axioms AKRankOne.weightT_real_polynomial
#print axioms AKRankOne.partial_fraction_unique
#print axioms AKRankOne.actual_real_factor_criterion
