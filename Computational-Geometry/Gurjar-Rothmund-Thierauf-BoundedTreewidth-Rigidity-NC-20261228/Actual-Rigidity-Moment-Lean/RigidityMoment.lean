import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Tactic
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Data.Real.StarOrdered
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basis
import Mathlib.Combinatorics.Nullstellensatz
open scoped BigOperators Matrix
open Finset Classical
noncomputable section
namespace RigidityMoment
set_option linter.unusedSectionVars false
def moment (d : ℕ) (x : ℝ) : Fin d → ℝ := fun j => x ^ (j.val+1)
theorem moment_difference_fin {k d : ℕ} (hkd : k ≤ d) (x : ℝ) (u : Fin k → ℝ)
    (hu : Function.Injective u) (hx : ∀ i, x ≠ u i) :
    LinearIndependent ℝ (fun i => moment d x - moment d (u i)) := by
  rw [linearIndependent_iff']
  intro t c hc i hi
  let a : Fin k → ℝ := fun j => if j ∈ t then c j else 0
  have ha (j : Fin d) : (∑ l : Fin k, a l * (x^(j.val+1) - (u l)^(j.val+1))) = 0 := by
    have hv := congrFun hc j
    simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.sub_apply,Pi.zero_apply,moment] at hv
    have he : (∑ l : Fin k, a l * (x^(j.val+1) - (u l)^(j.val+1))) =
      ∑ l ∈ t, c l * (x^(j.val+1) - (u l)^(j.val+1)) := by
      simp only [a,ite_mul,zero_mul,Finset.sum_ite_mem,Finset.univ_inter]
    rwa [he]
  let f : Fin (k+1) → ℝ := Fin.cons x u
  let b : Fin (k+1) → ℝ := Fin.cons (-∑ l : Fin k, a l) a
  have hf : Function.Injective f := by
    intro i j
    refine Fin.cases ?_ (fun i' => ?_) i <;> refine Fin.cases ?_ (fun j' => ?_) j
    · intro; rfl
    · intro hij; exact (hx j' (by simpa [f] using hij)).elim
    · intro hij; exact (hx i' (by simpa [f] using hij.symm)).elim
    · intro hij; exact congrArg Fin.succ (hu (by simpa [f] using hij))
  have hb : b = 0 := by
    apply Matrix.eq_zero_of_forall_pow_sum_mul_pow_eq_zero hf
    intro j
    refine Fin.cases ?_ (fun j' => ?_) j
    · rw [Fin.sum_univ_succ]
      simp [b,f]
    · rw [Fin.sum_univ_succ]
      simp only [b,f,Fin.cons_zero,Fin.cons_succ,Fin.val_succ]
      have hj : j'.val < d := lt_of_lt_of_le j'.isLt hkd
      have hh := ha ⟨j'.val,hj⟩
      simp only [mul_sub,Finset.sum_sub_distrib,← Finset.sum_mul] at hh
      linarith
  have hz := congrFun hb i.succ
  simpa [b,a,hi] using hz
theorem moment_difference {I : Type*} [Fintype I] (d : ℕ)
    (hd : Fintype.card I ≤ d) (x : ℝ) (u : I → ℝ)
    (hu : Function.Injective u) (hx : ∀ i, x ≠ u i) :
    LinearIndependent ℝ (fun i => moment d x - moment d (u i)) := by
  let e := Fintype.equivFin I
  have h := moment_difference_fin hd x (u ∘ e.symm) (hu.comp e.symm.injective) (fun i => hx _)
  convert h.comp e e.injective using 1
  ext i j
  simp

variable {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]
variable (low high : E → V) (label : V → ℝ) (depth : V → ℕ) (d : ℕ)
def rigidity : Matrix E (V × Fin d) ℝ := fun e vk =>
  if high e = vk.1 then moment d (label (high e)) vk.2 - moment d (label (low e)) vk.2
  else if low e = vk.1 then moment d (label (low e)) vk.2 - moment d (label (high e)) vk.2
  else 0
abbrev Incoming (v : V) := {e : E // high e = v}
theorem incoming_moment_independent (v : V) (hcard : Fintype.card (Incoming high v) ≤ d)
    (hlabel : Function.Injective label)
    (hsimple : Function.Injective (fun e => (low e, high e)))
    (horder : ∀ e, depth (low e) < depth (high e)) :
    LinearIndependent ℝ (fun e : Incoming high v =>
      moment d (label v) - moment d (label (low e.val))) := by
  apply moment_difference d hcard
  · intro a b hab
    apply Subtype.ext
    apply hsimple
    exact Prod.ext (hlabel hab) (a.property.trans b.property.symm)
  · intro e he
    have hl := hlabel he
    have hd := horder e.val
    rw [e.property,← hl] at hd
    omega
theorem rows_independent (hlabel : Function.Injective label)
    (hsimple : Function.Injective (fun e => (low e, high e)))
    (horder : ∀ e, depth (low e) < depth (high e))
    (hdeg : ∀ v, Fintype.card (Incoming high v) ≤ d) :
    LinearIndependent ℝ (rigidity low high label d).row := by
  rw [linearIndependent_iff']
  intro t c h i hi
  let a : E → ℝ := fun e => if e ∈ t then c e else 0
  have ha : (∑ e : E, a e • (rigidity low high label d).row e) = 0 := by
    simpa only [a,ite_smul,zero_smul,Finset.sum_ite_mem,Finset.univ_inter] using h
  by_contra hci
  have hne : a i ≠ 0 := by simpa [a,hi] using hci
  let S := Finset.univ.filter (fun e => a e ≠ 0)
  have hs : S.Nonempty := ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hne⟩⟩
  obtain ⟨e,he,hm⟩ := Finset.exists_max_image S (fun e => depth (high e)) hs
  let v := high e
  have hae : a e ≠ 0 := (Finset.mem_filter.mp he).2
  have hout (j : E) (hj : low j = v) : a j = 0 := by
    by_contra hn
    have hjS : j ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hn⟩
    have hmax := hm j hjS
    have hh := horder j
    rw [hj] at hh
    change depth (high e) < depth (high j) at hh
    omega
  have hsum : (∑ j : Incoming high v, a j.val •
    (moment d (label v) - moment d (label (low j.val)))) = 0 := by
    funext k
    simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.sub_apply,Pi.zero_apply]
    rw [← Finset.sum_subtype (Finset.univ.filter (fun j : E => high j = v))
      (by intro j; simp) (fun j => a j * (moment d (label v) k - moment d (label (low j)) k)),
      Finset.sum_filter]
    have hv := congrFun ha (v,k)
    simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply,Matrix.row_apply] at hv
    calc
      _ = ∑ j : E, a j * rigidity low high label d j (v,k) := by
        apply Finset.sum_congr rfl
        intro j _
        by_cases hj : high j = v
        · simp [rigidity,hj]
        · by_cases hl : low j = v
          · simp [rigidity,hj,hl,hout j hl]
          · simp [rigidity,hj,hl]
      _ = 0 := hv
  have hli := incoming_moment_independent low high label depth d v (hdeg v) hlabel hsimple horder
  have hk := (linearIndependent_iff'.mp hli) Finset.univ (fun j => a j.val) hsum
    ⟨e,rfl⟩ (Finset.mem_univ _)
  exact hae hk
theorem rigidity_full_row_rank (hlabel : Function.Injective label)
    (hsimple : Function.Injective (fun e => (low e, high e)))
    (horder : ∀ e, depth (low e) < depth (high e))
    (hdeg : ∀ v, Fintype.card (Incoming high v) ≤ d) :
    (rigidity low high label d).rank = Fintype.card E := by
  have hi := rows_independent low high label depth d hlabel hsimple horder hdeg
  have h := linearIndependent_iff_card_eq_finrank_span.mp hi
  rw [Set.finrank,← Matrix.rank_eq_finrank_span_row] at h
  exact h.symm

section Determinant
open Polynomial
variable {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n] [DecidableEq n]
def gramDet (R : Matrix m n ℝ) : ℝ[X] :=
  (1 + (X : ℝ[X]) • (Rᵀ * R).map C).det
def augmented (R : Matrix m n ℝ) : Matrix (m ⊕ n) (m ⊕ n) ℝ[X] :=
  Matrix.fromBlocks 1 (R.map C) (-(X : ℝ[X]) • Rᵀ.map C) 1
theorem augmented_det (R : Matrix m n ℝ) : (augmented R).det = gramDet R := by
  unfold augmented gramDet
  rw [Matrix.det_fromBlocks_one₁₁,Matrix.smul_mul,neg_smul,sub_neg_eq_add,Matrix.map_mul]
theorem gram_isHermitian (R : Matrix m n ℝ) : (Rᵀ * R).IsHermitian := by
  unfold Matrix.IsHermitian
  simp [Matrix.conjTranspose_eq_transpose_of_trivial]
theorem symmetric_det_factor {A : Matrix n n ℝ} (hA : A.IsHermitian) :
    (1 + (X : ℝ[X]) • A.map C : Matrix n n ℝ[X]).det =
      ∏ i : n, (1 + X * C (hA.eigenvalues i)) := by
  let U : Matrix n n ℝ := hA.eigenvectorUnitary
  let W : Matrix n n ℝ := star hA.eigenvectorUnitary
  have hu : U * W = 1 := Unitary.coe_mul_star_self hA.eigenvectorUnitary
  have hd : A = U * Matrix.diagonal hA.eigenvalues * W := by
    simpa [U,W,Unitary.conjStarAlgAut_apply] using hA.spectral_theorem
  have hu' : U.map C * W.map C = 1 := by
    rw [← Matrix.map_mul,hu]
    simp
  have hd' : (1 + (X : ℝ[X]) • A.map C : Matrix n n ℝ[X]) =
      U.map C * (1 + (X : ℝ[X]) • (Matrix.diagonal hA.eigenvalues).map C) * W.map C := by
    conv_lhs => rw [hd]
    simp only [Matrix.map_mul,Matrix.mul_add,Matrix.add_mul,Matrix.mul_one,hu',
      Matrix.mul_smul,Matrix.smul_mul]
  rw [hd',Matrix.det_mul,Matrix.det_mul]
  have hdet : (U.map C).det * (W.map C).det = 1 := by
    rw [← Matrix.det_mul,hu',Matrix.det_one]
  calc
    _ = (U.map C).det * (W.map C).det *
        (1 + (X : ℝ[X]) • (Matrix.diagonal hA.eigenvalues).map C).det := by ring
    _ = (1 + (X : ℝ[X]) • (Matrix.diagonal hA.eigenvalues).map C).det := by rw [hdet,one_mul]
    _ = _ := by
      rw [show (1 + (X : ℝ[X]) • (Matrix.diagonal hA.eigenvalues).map C) =
        Matrix.diagonal (fun i : n => 1 + X * C (hA.eigenvalues i)) from by
          ext i j
          by_cases h : i = j <;> simp [h,smul_eq_mul]]
      rw [Matrix.det_diagonal]
theorem factor_ne_zero (a : ℝ) : (1 + X * C a : ℝ[X]) ≠ 0 := by
  intro h
  have h0 := congrArg (Polynomial.eval 0) h
  simp at h0
theorem factor_degree (a : ℝ) : (1 + X * C a : ℝ[X]).natDegree = if a = 0 then 0 else 1 := by
  by_cases ha : a = 0
  · simp [ha]
  · rw [if_neg ha,mul_comm X]
    have hdeg : (C a * X : ℝ[X]).natDegree = 1 := Polynomial.natDegree_C_mul_X a ha
    exact (Polynomial.natDegree_add_eq_right_of_natDegree_lt (by rw [hdeg,Polynomial.natDegree_one]; decide)).trans hdeg
theorem gramDet_factor (R : Matrix m n ℝ) :
    gramDet R = ∏ i : n, (1 + X * C ((gram_isHermitian R).eigenvalues i)) :=
  symmetric_det_factor (gram_isHermitian R)
theorem gramDet_degree (R : Matrix m n ℝ) : (gramDet R).natDegree = R.rank := by
  rw [gramDet_factor,Polynomial.natDegree_prod Finset.univ (fun i => 1 + X * C ((gram_isHermitian R).eigenvalues i)) (fun _ _ => factor_ne_zero _)]
  simp only [factor_degree]
  rw [← Matrix.rank_transpose_mul_self R, (gram_isHermitian R).rank_eq_card_non_zero_eigs]
  simp [Fintype.card_subtype,Finset.sum_ite]
theorem augmented_det_degree (R : Matrix m n ℝ) :
    (augmented R).det.natDegree = R.rank := by rw [augmented_det,gramDet_degree]

theorem gram_eigen_nonnegative (R : Matrix m n ℝ) (i : n) :
    0 ≤ (gram_isHermitian R).eigenvalues i := by
  have h : (Rᵀ * R).PosSemidef := by
    simpa [Matrix.conjTranspose_eq_transpose_of_trivial] using Matrix.posSemidef_conjTranspose_mul_self R
  exact h.eigenvalues_nonneg i
theorem factor_coeff_nonnegative {a : ℝ} (ha : 0 ≤ a) (j : ℕ) :
    0 ≤ (1 + X * C a : ℝ[X]).coeff j := by
  rw [mul_comm X]
  simp only [Polynomial.coeff_add,Polynomial.coeff_one,Polynomial.coeff_C_mul_X]
  split <;> split <;> linarith
theorem coeff_mul_nonnegative (p q : ℝ[X])
    (hp : ∀ j, 0 ≤ p.coeff j) (hq : ∀ j, 0 ≤ q.coeff j) (j : ℕ) :
    0 ≤ (p*q).coeff j := by
  rw [Polynomial.coeff_mul]
  exact Finset.sum_nonneg (fun ij _ => mul_nonneg (hp _) (hq _))
theorem coeff_prod_nonnegative {I : Type*} (s : Finset I) (f : I → ℝ[X])
    (h : ∀ i ∈ s, ∀ j, 0 ≤ (f i).coeff j) (j : ℕ) :
    0 ≤ (∏ i ∈ s, f i).coeff j := by
  classical
  induction s using Finset.induction_on generalizing j with
  | empty => simp only [Finset.prod_empty,Polynomial.coeff_one]; split <;> norm_num
  | @insert i s hi ih =>
    rw [Finset.prod_insert hi]
    apply coeff_mul_nonnegative
    · exact h i (Finset.mem_insert_self _ _)
    · intro k
      exact ih (fun x hx => h x (Finset.mem_insert_of_mem hx)) k
theorem gramDet_coeff_nonnegative (R : Matrix m n ℝ) (j : ℕ) :
    0 ≤ (gramDet R).coeff j := by
  rw [gramDet_factor]
  exact coeff_prod_nonnegative _ _ (fun i _ => factor_coeff_nonnegative (gram_eigen_nonnegative R i)) j
theorem gramDet_constant (R : Matrix m n ℝ) : (gramDet R).coeff 0 = 1 := by
  rw [gramDet_factor,Polynomial.coeff_zero_eq_eval_zero,Polynomial.eval_prod]
  simp
end Determinant

section Span
variable {K A B C D : Type*} [Field K]
  [AddCommGroup A] [Module K A] [AddCommGroup B] [Module K B]
  [AddCommGroup C] [Module K C] [AddCommGroup D] [Module K D]
def outputs (f : A →ₗ[K] B →ₗ[K] C) (S : Set A) (T : Set B) : Set C :=
  {c | ∃ a ∈ S, ∃ b ∈ T, c = f a b}
theorem bilinear_mem_span (f : A →ₗ[K] B →ₗ[K] C) (S : Set A) (T : Set B)
    {a : A} {b : B} (ha : a ∈ Submodule.span K S) (hb : b ∈ Submodule.span K T) :
    f a b ∈ Submodule.span K (outputs f S T) := by
  let P := Submodule.span K (outputs f S T)
  have hfirst (x : A) (hx : x ∈ S) : f x b ∈ P := by
    have h : Submodule.span K T ≤ Submodule.comap (f x) P := by
      apply Submodule.span_le.mpr
      intro y hy
      exact Submodule.subset_span ⟨x,hx,y,hy,rfl⟩
    exact h hb
  have h : Submodule.span K S ≤ Submodule.comap (f.flip b) P := by
    apply Submodule.span_le.mpr
    exact hfirst
  exact h ha
theorem attainable_merge_span (f : A →ₗ[K] B →ₗ[K] C)
    (S S' : Set A) (T T' : Set B)
    (hs : S' ⊆ S) (ht : T' ⊆ T)
    (hS : Submodule.span K S' = Submodule.span K S)
    (hT : Submodule.span K T' = Submodule.span K T) :
    Submodule.span K (outputs f S' T') = Submodule.span K (outputs f S T) := by
  apply le_antisymm
  · apply Submodule.span_mono
    rintro z ⟨x,hx,y,hy,rfl⟩
    exact ⟨x,hs hx,y,ht hy,rfl⟩
  · apply Submodule.span_le.mpr
    rintro z ⟨x,hx,y,hy,rfl⟩
    exact bilinear_mem_span f S' T' (hS ▸ Submodule.subset_span hx) (hT ▸ Submodule.subset_span hy)
theorem linear_extract_span (g : C →ₗ[K] D) (S T : Set C)
    (h : Submodule.span K S = Submodule.span K T) :
    Submodule.span K (g '' S) = Submodule.span K (g '' T) := by
  rw [← Submodule.map_span,← Submodule.map_span,h]
theorem actual_basis_selection [Module.Finite K C] {I : Type*} (value : I → C) :
    ∃ S : Finset C, (↑S : Set C) ⊆ Set.range value ∧
      S.card = Module.finrank K (Submodule.span K (Set.range value)) ∧
      Submodule.span K (↑S : Set C) = Submodule.span K (Set.range value) ∧
      LinearIndepOn K id (↑S : Set C) ∧
      (∀ x ∈ S, ∃ i, value i = x) := by
  obtain ⟨S,hS,hcard,hspan,hli⟩ := Submodule.exists_finset_span_eq_linearIndepOn K (Set.range value)
  exact ⟨S,hS,hcard,hspan,hli,fun x hx => hS hx⟩
theorem nonzero_span_witness (g : C →ₗ[K] D) (S : Set C) {x : C}
    (hx : x ∈ Submodule.span K S) (hn : g x ≠ 0) :
    ∃ y ∈ S, g y ≠ 0 := by
  by_contra h
  push Not at h
  have hp : Submodule.span K S ≤ LinearMap.ker g := by
    exact Submodule.span_le.mpr (fun y hy => LinearMap.mem_ker.mpr (h y hy))
  exact hn (LinearMap.mem_ker.mp (hp hx))
theorem polynomial_degree_witness (S : Set (Polynomial K)) {p : Polynomial K}
    (hp : p ∈ Submodule.span K S) (hn : p ≠ 0) :
    ∃ q ∈ S, p.natDegree ≤ q.natDegree := by
  have h := nonzero_span_witness (Polynomial.lcoeff K p.natDegree) S hp
    (show p.coeff p.natDegree ≠ 0 from Polynomial.leadingCoeff_ne_zero.mpr hn)
  obtain ⟨q,hq,hne⟩ := h
  exact ⟨q,hq,Polynomial.le_natDegree_of_ne_zero hne⟩
end Span

section Exterior
universe u
variable {R M : Type u} [CommRing R] [AddCommGroup M] [Module R M]
open ExteriorAlgebra
theorem exterior_swap (a b : M) :
    ι R a * ι R b = -(ι R b * ι R a) :=
  eq_neg_of_add_eq_zero_left (ExteriorAlgebra.ι_add_mul_swap (R:=R) a b)
theorem exterior_even_commutes_single (a b c : M) :
    (ι R a * ι R b) * ι R c = ι R c * (ι R a * ι R b) := by
  rw [mul_assoc,exterior_swap b c,mul_neg,← mul_assoc,exterior_swap a c,neg_mul,
    neg_neg,mul_assoc]
theorem exterior_even_commutes_even (a b c d : M) :
    Commute (ι R a * ι R b) (ι R c * ι R d) := by
  change (ι R a * ι R b) * (ι R c * ι R d) =
    (ι R c * ι R d) * (ι R a * ι R b)
  rw [← mul_assoc,exterior_even_commutes_single a b c,mul_assoc,
    exterior_even_commutes_single a b d,← mul_assoc]
theorem exterior_local_factor_commutes (a b c d : M) (s t : R) :
    Commute (1 + s • (ι R a * ι R b)) (1 + t • (ι R c * ι R d)) := by
  have h := exterior_even_commutes_even (R:=R) a b c d
  exact (Commute.one_left _).add_left ((Commute.one_right _).add_right ((h.smul_left s).smul_right t))
theorem exterior_quadratic_square_zero (a b : M) :
    (ι R a * ι R b) * (ι R a * ι R b) = 0 := by
  rw [← mul_assoc,mul_assoc (ι R a),exterior_swap b a,mul_neg,← mul_assoc,
    ExteriorAlgebra.ι_sq_zero,zero_mul,neg_zero,zero_mul]

theorem exterior_shared_row_zero (a b c : M) :
    (ι R a * ι R b) * (ι R a * ι R c) = 0 := by
  rw [← mul_assoc,mul_assoc (ι R a),exterior_swap b a,mul_neg,← mul_assoc,
    ExteriorAlgebra.ι_sq_zero,zero_mul,neg_zero,zero_mul]
theorem exterior_row_factor_collapse (a : M) (bs : List M) :
    (bs.map (fun b => 1 + ι R a * ι R b)).prod = 1 + ι R a * ι R bs.sum := by
  induction bs with
  | nil => simp
  | cons b bs ih =>
    simp only [List.map_cons,List.prod_cons,List.sum_cons,ih,map_add,mul_add,add_mul,
      one_mul,mul_one,exterior_shared_row_zero,add_zero]
    abel
theorem exterior_weighted_row_collapse (a : M) (bs : List (R × M)) :
    (bs.map (fun b => 1 + b.1 • (ι R a * ι R b.2))).prod =
      1 + ι R a * ι R ((bs.map (fun b => b.1 • b.2)).sum) := by
  have h := exterior_row_factor_collapse (R:=R) a (bs.map (fun b => b.1 • b.2))
  simpa only [List.map_map,Function.comp_def,map_smul,Algebra.mul_smul_comm] using h
theorem actual_wedge_det {n : ℕ} (A : Matrix (Fin n) (Fin n) R) :
    ιMulti R n (fun i => A.row i) =
      A.det • ιMulti R n (Pi.basisFun R (Fin n)) := by
  classical
  let e := Pi.basisFun R (Fin n)
  have he : ιMulti R n (M := Fin n → R) =
      e.det.smulRight (ιMulti R n e) := by
    refine e.ext_alternating fun i hi => ?_
    let σ : Equiv.Perm (Fin n) := Equiv.ofBijective i (Finite.injective_iff_bijective.mp hi)
    change ιMulti R n (e ∘ σ) = e.det (e ∘ σ) • ιMulti R n e
    rw [AlternatingMap.map_perm,AlternatingMap.map_perm,Module.Basis.det_self]
    simp
  conv_lhs => rw [he]
  change e.det (fun i => A.row i) • ιMulti R n e = A.det • ιMulti R n e
  congr 1
  rw [Module.Basis.det_apply]
  have hm : e.toMatrix (fun i => A.row i) = Aᵀ := by
    ext i j
    simp [e,Module.Basis.toMatrix_apply]
  rw [hm,Matrix.det_transpose]
end Exterior

section Grid
open MvPolynomial
theorem integer_grid_witness {σ : Type*} [Finite σ] (P : MvPolynomial σ ℝ)
    (D : ℕ) (hP : P ≠ 0) (hdeg : ∀ i, P.degreeOf i ≤ D) :
    ∃ p : σ → ℕ, (∀ i, p i ≤ D) ∧ MvPolynomial.eval (fun i => (p i : ℝ)) P ≠ 0 := by
  classical
  let S : Finset ℝ := (Finset.range (D+1)).image (fun i : ℕ => (i : ℝ))
  have hc : S.card = D+1 := by
    unfold S
    rw [Finset.card_image_of_injective _ Nat.cast_injective,Finset.card_range]
  by_contra h
  push Not at h
  apply hP
  apply MvPolynomial.eq_zero_of_eval_zero_at_prod_finset P (fun _ => S)
  · intro i
    rw [hc]
    exact Nat.lt_succ_of_le (hdeg i)
  · intro x hx
    have hxi (i : σ) : ∃ p : ℕ, p ≤ D ∧ (p : ℝ) = x i := by
      obtain ⟨p,hp,hx'⟩ := Finset.mem_image.mp (hx i)
      exact ⟨p,by simpa using Nat.le_of_lt_succ (Finset.mem_range.mp hp),hx'⟩
    choose p hp hx' using hxi
    rw [← show (fun i => (p i : ℝ)) = x from funext hx']
    exact h p hp
end Grid

theorem moment_injective {d : ℕ} (hd : 0 < d) : Function.Injective (moment d) := by
  intro a b h
  have h0 := congrFun h (⟨0,hd⟩ : Fin d)
  simpa [moment] using h0
theorem integerLabel_injective (n : ℕ) :
    Function.Injective (fun v : Fin n => ((v.val+1 : ℕ) : ℝ)) := by
  intro a b h
  apply Fin.ext
  exact Nat.succ.inj (Nat.cast_injective h)
theorem integer_moment_realization {n d : ℕ} {E : Type*} [Fintype E] [DecidableEq E]
    (low high : E → Fin n) (depth : Fin n → ℕ) (hd : 0 < d)
    (hsimple : Function.Injective (fun e => (low e,high e)))
    (horder : ∀ e, depth (low e) < depth (high e))
    (hdeg : ∀ v, Fintype.card (Incoming high v) ≤ d) :
    Function.Injective (fun v : Fin n => moment d ((v.val+1 : ℕ) : ℝ)) ∧
      (∀ (v : Fin n) (j : Fin d), ∃ z : ℤ, (z : ℝ) = moment d ((v.val+1 : ℕ) : ℝ) j) ∧
      (rigidity low high (fun v => ((v.val+1 : ℕ) : ℝ)) d).rank = Fintype.card E := by
  refine ⟨(moment_injective hd).comp (integerLabel_injective n),?_ ,?_⟩
  · intro v j
    exact ⟨((v.val+1 : ℕ) : ℤ)^(j.val+1),by simp [moment]⟩
  · exact rigidity_full_row_rank low high _ depth d (integerLabel_injective n) hsimple horder hdeg
end RigidityMoment

#print axioms RigidityMoment.moment_difference_fin
#print axioms RigidityMoment.moment_difference
#print axioms RigidityMoment.incoming_moment_independent
#print axioms RigidityMoment.rows_independent
#print axioms RigidityMoment.rigidity_full_row_rank
#print axioms RigidityMoment.augmented_det
#print axioms RigidityMoment.gram_isHermitian
#print axioms RigidityMoment.symmetric_det_factor
#print axioms RigidityMoment.factor_ne_zero
#print axioms RigidityMoment.factor_degree
#print axioms RigidityMoment.gramDet_factor
#print axioms RigidityMoment.gramDet_degree
#print axioms RigidityMoment.augmented_det_degree
#print axioms RigidityMoment.gram_eigen_nonnegative
#print axioms RigidityMoment.factor_coeff_nonnegative
#print axioms RigidityMoment.coeff_mul_nonnegative
#print axioms RigidityMoment.coeff_prod_nonnegative
#print axioms RigidityMoment.gramDet_coeff_nonnegative
#print axioms RigidityMoment.gramDet_constant
#print axioms RigidityMoment.bilinear_mem_span
#print axioms RigidityMoment.attainable_merge_span
#print axioms RigidityMoment.linear_extract_span
#print axioms RigidityMoment.actual_basis_selection
#print axioms RigidityMoment.nonzero_span_witness
#print axioms RigidityMoment.polynomial_degree_witness
#print axioms RigidityMoment.exterior_swap
#print axioms RigidityMoment.exterior_even_commutes_single
#print axioms RigidityMoment.exterior_even_commutes_even
#print axioms RigidityMoment.exterior_local_factor_commutes
#print axioms RigidityMoment.exterior_quadratic_square_zero
#print axioms RigidityMoment.exterior_shared_row_zero
#print axioms RigidityMoment.exterior_row_factor_collapse
#print axioms RigidityMoment.exterior_weighted_row_collapse
#print axioms RigidityMoment.actual_wedge_det
#print axioms RigidityMoment.integer_grid_witness
#print axioms RigidityMoment.moment_injective
#print axioms RigidityMoment.integerLabel_injective
#print axioms RigidityMoment.integer_moment_realization
