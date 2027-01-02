import FullGraphNonlocal
import RankOneProfile
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Tactic.FieldSimp
import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Algebra.Rat
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Data.Real.Sqrt
open scoped Matrix BigOperators
namespace CGraphAlgMult

noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
def kerDim (M : Matrix ι ι ℝ) := Module.finrank ℝ (LinearMap.ker M.mulVecLin)
omit [DecidableEq ι] in
theorem rank_add_ker (M : Matrix ι ι ℝ) : M.rank+kerDim M=Fintype.card ι := by
  simpa [Matrix.rank,kerDim,Module.finrank_fintype_fun_eq_card] using M.mulVecLin.finrank_range_add_finrank_ker
theorem intertwine_rank (D A B : Matrix (ι) (ι) ℝ)
    (hD : IsUnit D) (h : D*A=B*D) : A.rank=B.rank := by
  have hd := (Matrix.isUnit_iff_isUnit_det D).mp hD
  have hh := congrArg Matrix.rank h
  rwa [Matrix.rank_mul_eq_right_of_isUnit_det _ _ hd,Matrix.rank_mul_eq_left_of_isUnit_det _ _ hd] at hh
theorem intertwine_shift (D A B : Matrix (ι) (ι) ℝ)
    (h : D*A=B*D) (x : ℝ) : D*(A-x•1)=(B-x•1)*D := by
  simp [Matrix.mul_sub,Matrix.sub_mul,h]
theorem intertwine_kerDim (D A B : Matrix (ι) (ι) ℝ)
    (hD : IsUnit D) (h : D*A=B*D) (x : ℝ) : kerDim (A-x•1)=kerDim (B-x•1) := by
  have hr := intertwine_rank D _ _ hD (intertwine_shift D A B h x)
  have hA := rank_add_ker (A-x•1)
  have hB := rank_add_ker (B-x•1)
  omega
theorem intertwine_charpoly (D A B : Matrix (ι) (ι) ℝ)
    (hD : IsUnit D) (h : D*A=B*D) : A.charpoly=B.charpoly := by
  obtain ⟨U,rfl⟩ := hD
  have he : A=(↑U⁻¹ : Matrix (ι) (ι) ℝ)*B*(↑U : Matrix (ι) (ι) ℝ) := by
    calc
      A=(↑U⁻¹ : Matrix (ι) (ι) ℝ)*((↑U : Matrix (ι) (ι) ℝ)*A) := by
        rw [←mul_assoc,←Units.val_mul,inv_mul_cancel,Units.val_one,one_mul]
      _=_ := by rw [h,←mul_assoc]
  rw [he,Matrix.charpoly_mul_comm,←mul_assoc,←Units.val_mul,mul_inv_cancel,Units.val_one,one_mul]
theorem diagonal_nullity_count (ev : ι→ℝ) (x : ℝ) :
    kerDim (Matrix.diagonal ev-x•1)=Fintype.card {i // ev i=x} := by
  have he : Matrix.diagonal ev-x•1=Matrix.diagonal (fun i => ev i-x) := by
    ext i j
    by_cases h : i=j
    · subst j; simp
    · simp [h]
  rw [he]
  have hr := rank_add_ker (Matrix.diagonal (fun i=>ev i-x))
  rw [Matrix.rank_diagonal] at hr
  have hcard : Fintype.card {i // (ev i-x)≠0}=Fintype.card {i // ¬ (ev i=x)} := by
    exact Fintype.card_congr (Equiv.subtypeEquivRight (fun i => sub_ne_zero))
  rw [hcard,Fintype.card_subtype_compl] at hr
  have hle : Fintype.card {i // ev i=x}≤Fintype.card ι := by
    simpa using Fintype.card_le_of_injective (Subtype.val : {i // ev i=x}→ι) Subtype.val_injective
  omega
theorem diagonal_charpoly_count (ev : ι→ℝ) (x : ℝ) :
    (Matrix.diagonal ev).charpoly.rootMultiplicity x=Fintype.card {i // ev i=x} := by
  rw [←Polynomial.count_roots,Matrix.charpoly_diagonal,Polynomial.roots_prod]
  · simp [Fintype.card_subtype,Multiset.count_map,←Finset.filter_val,eq_comm]
  · simp [Finset.prod_ne_zero_iff,Polynomial.X_sub_C_ne_zero]
theorem hermitian_nullity_mult (A : Matrix (ι) (ι) ℝ)
    (hA : A.IsHermitian) (x : ℝ) :
    kerDim (A-x•1)=A.charpoly.rootMultiplicity x := by
  let U := hA.eigenvectorUnitary
  let D : Matrix (ι) (ι) ℝ := ↑(star U)
  let E : Matrix (ι) (ι) ℝ := Matrix.diagonal hA.eigenvalues
  have hD : IsUnit D := Unitary.isUnit_coe
  have hde : D*A=E*D := by
    have he : D*A*(↑U : Matrix ι ι ℝ)=E := by
      simpa [D,U,E,Unitary.conjStarAlgAut_star_apply,RCLike.ofReal_real_eq_id] using hA.conjStarAlgAut_star_eigenvectorUnitary
    rw [←he,mul_assoc,Unitary.coe_mul_star_self,mul_one]
  rw [intertwine_kerDim D A E hD hde x,intertwine_charpoly D A E hD hde]
  exact (diagonal_nullity_count hA.eigenvalues x).trans (diagonal_charpoly_count hA.eigenvalues x).symm
end
end CGraphAlgMult

namespace CGraphSpectral
open CGraphSeq CGraphTrace CGraphQuotient
noncomputable section
def rootScale (k : ℕ) (a b : ℕ→ℕ) : Matrix (Fin (2*k)) (Fin (2*k)) ℝ :=
  Matrix.diagonal (fun i => Real.sqrt (α a b i.val:ℝ))
def symmetricQ (k : ℕ) (a b : ℕ→ℕ) (s : ℝ) : Matrix (Fin (2*k)) (Fin (2*k)) ℝ :=
  rootScale k a b * semi (d k a b 0 s) (g s) * rootScale k a b
theorem rootScale_sq (k : ℕ) (a b : ℕ→ℕ) : rootScale k a b * rootScale k a b = scaling k a b := by
  rw [rootScale, Matrix.diagonal_mul_diagonal]
  congr 1
  funext i
  exact Real.mul_self_sqrt (by exact_mod_cast Nat.zero_le (α a b i.val))
theorem rootScale_unit (k : ℕ) (a b : ℕ→ℕ)
    (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p) : IsUnit (rootScale k a b) := by
  rw [Matrix.isUnit_iff_isUnit_det,rootScale,Matrix.det_diagonal]
  apply isUnit_iff_ne_zero.mpr
  apply Finset.prod_ne_zero_iff.mpr
  intro i hi
  exact (Real.sqrt_pos.2 (by exact_mod_cast α_pos k a b ha hb i.val i.isLt)).ne'
theorem symmetricQ_sym (k : ℕ) (a b : ℕ→ℕ) (s : ℝ) : (symmetricQ k a b s)ᵀ=symmetricQ k a b s := by
  have hU : (semi (m:=2*k) (d k a b 0 s) (g s))ᵀ=semi (d k a b 0 s) (g s) := by
    ext i j
    by_cases he : i=j
    · subst j; rfl
    · simp [semi,he,Ne.symm he,max_comm]
  simp [symmetricQ,Matrix.transpose_mul,rootScale,hU,←mul_assoc]
theorem quotient_intertwine (k : ℕ) (a b : ℕ→ℕ)
    (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p) (s : ℝ) :
    rootScale k a b * quotient k a b s = symmetricQ k a b s * rootScale k a b := by
  have hq := scaled_identity k a b ha hb 0 s
  simp at hq
  rw [hq,←rootScale_sq,symmetricQ]
  simp [mul_assoc]
theorem quotient_symmetrizable (k : ℕ) (a b : ℕ→ℕ)
    (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p) (s : ℝ) :
    ∃ D S : Matrix (Fin (2*k)) (Fin (2*k)) ℝ, IsUnit D ∧ Sᵀ=S ∧ D*quotient k a b s=S*D :=
  ⟨rootScale k a b,symmetricQ k a b s,rootScale_unit k a b ha hb,symmetricQ_sym k a b s,
    quotient_intertwine k a b ha hb s⟩
end
end CGraphSpectral

namespace CGraphFinalSpectrum
open CGraphSeq CGraphTrace CGraphBound CGraphQuotient CGraphHalf CGraphActual CGraphFull CGraphDistance CGraphAlgMult CGraphSpectral
noncomputable section
theorem symm_hermitian {ι : Type*} {A : Matrix ι ι ℝ} (h : Aᵀ=A) : A.IsHermitian := by
  unfold Matrix.IsHermitian
  ext i j
  simpa [Matrix.conjTranspose_apply] using congrArg (fun M : Matrix ι ι ℝ=>M i j) h
theorem quotient_multiplicity_eq_nullity (k : ℕ) (a b : ℕ→ℕ)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p) (x s : ℝ) :
    (quotient k a b s).charpoly.rootMultiplicity x=nullity (quotient k a b s-x•1) := by
  obtain ⟨D,S,hD,hS,h⟩ := quotient_symmetrizable k a b ha hb s
  rw [intertwine_charpoly D _ _ hD h,←hermitian_nullity_mult S (symm_hermitian hS) x]
  exact (intertwine_kerDim D _ _ hD h x).symm
theorem quotient_algebraic_sharp (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀p<k,0 < a p) (hb : ∀p<k,0 < b p) (x s : ℝ) :
    (quotient k a b s).charpoly.rootMultiplicity x≤(largeSet k a b).card+2 := by
  rw [quotient_multiplicity_eq_nullity k a b ha hb]
  exact quotient_sharp_bound k a b hk ha hb x s
theorem quotient_algebraic_half (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀p<k,0 < a p) (hb : ∀p<k,0 < b p) (x s : ℝ) (hs : s≠-1) :
    (quotient k a b s).charpoly.rootMultiplicity x≤k := by
  rw [quotient_multiplicity_eq_nullity k a b ha hb]
  exact quotient_half k a b hk ha hb x s hs
theorem quotient_algebraic_integer (k : ℕ) (a b : ℕ→ℕ)
    (ha : ∀p<k,0 < a p) (hb : ∀p<k,0 < b p) (x s : ℝ)
    (hx : ∀ i : Fin (2*k), 0 < i.val → (z k a b i.val:ℝ)≠x) :
    (quotient k a b s).charpoly.rootMultiplicity x≤1 := by
  rw [quotient_multiplicity_eq_nullity k a b ha hb]
  exact quotient_simple_outside_candidate k a b ha hb x s hx
theorem DQ_hermitian (k : ℕ) (a b : ℕ→ℕ) : (DQ k a b).IsHermitian := by
  apply symm_hermitian
  ext i j
  by_cases he : i=j
  · subst j; rfl
  · simp [DQ,CGraphDistance.Dist,Matrix.transpose_apply,he,Ne.symm he,SimpleGraph.dist_comm]
theorem shifted_hermitian (k : ℕ) (a b : ℕ→ℕ) (s : ℝ) : (shiftedGraph k a b s).IsHermitian := by
  apply symm_hermitian
  ext i j
  by_cases he : i=j
  · subst j; rfl
  · simp [shiftedGraph,Matrix.transpose_apply,SimpleGraph.degMatrix,he,Ne.symm he,
      SimpleGraph.adjMatrix_apply,(graph k a b).adj_comm j i]
theorem DQ_algebraic_nonlocal_bound (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p) (θ : ℝ)
    (hθ : ∀ u : V k a b, 2 ≤ α a b u.1.val → Transmission k a b u-2+δ u.1.val≠θ) :
    (DQ k a b).charpoly.rootMultiplicity θ ≤ min k ((largeSet k a b).card+2) := by
  rw [←hermitian_nullity_mult _ (DQ_hermitian k a b)]
  exact DQ_nonlocal_bound k a b hk ha hb θ hθ
theorem shifted_algebraic_noninteger_simple (k : ℕ) (a b : ℕ→ℕ)
    (ha : ∀p<k,0 < a p) (hb : ∀p<k,0 < b p) (x s : ℝ) (hx : ∀n : ℤ, (n:ℝ)≠x) :
    (shiftedGraph k a b s).charpoly.rootMultiplicity x≤1 := by
  rw [←hermitian_nullity_mult _ (shifted_hermitian k a b s)]
  exact full_noninteger_simple k a b ha hb x s hx
theorem DQ_algebraic_noninteger_simple (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p) (θ : ℝ) (hθ : ∀n : ℤ, (n:ℝ)≠θ) :
    (DQ k a b).charpoly.rootMultiplicity θ≤1 := by
  rw [←hermitian_nullity_mult _ (DQ_hermitian k a b)]
  unfold kerDim
  rw [DQ_ker_reflect k a b hk ha hb θ]
  apply full_noninteger_simple k a b ha hb
  intro n h
  have hc := hθ (2*((Fintype.card (V k a b):ℤ)-2)-n)
  apply hc
  push_cast
  linarith
theorem quotient_algebraic_profile (k : ℕ) (a b : ℕ→ℕ)
    (ha : ∀p<k,0 < a p) (hb : ∀p<k,0 < b p) (x : ℤ) :
    ∃ r : ℕ, (∀ s : ℝ, (quotient k a b s).charpoly.rootMultiplicity (x:ℝ)=r) ∨
      ∃ t : ℚ, ∀ s : ℝ, (quotient k a b s).charpoly.rootMultiplicity (x:ℝ)=r+(if s=(t:ℝ) then 1 else 0) := by
  obtain ⟨r,hr⟩ := CGraphProfile.profile_quotient k a b ha hb x
  refine ⟨r,?_⟩
  rcases hr with hr|⟨t,hr⟩
  · exact Or.inl fun s=>(quotient_multiplicity_eq_nullity k a b ha hb (x:ℝ) s).trans (hr s)
  · exact Or.inr ⟨t,fun s=>(quotient_multiplicity_eq_nullity k a b ha hb (x:ℝ) s).trans (hr s)⟩
theorem graph_connected (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀p<k,0 < a p) (hb : ∀p<k,0 < b p) : (graph k a b).Connected := by
  let i : Fin (2*k) := ⟨0,by omega⟩
  haveI : Nonempty (V k a b) := ⟨rep k a b ha hb i⟩
  refine ⟨?_⟩
  intro u v
  by_cases h : u=v
  · subst v; rfl
  · by_cases ha' : (graph k a b).Adj u v
    · exact ha'.reachable
    · obtain ⟨w,huw,hvw⟩ := nonedge_common k a b hk ha hb u v h ha'
      exact huw.reachable.trans hvw.symm.reachable
theorem DQ_algebraic_with_width (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀p<k,0 < a p) (hb : ∀p<k,0 < b p) :
    ∃ S : Finset (V k a b), antichain k a b S ∧
      (∀ T : Finset (V k a b), antichain k a b T → T.card≤S.card) ∧
      ∀ θ : ℝ, (∀ u : V k a b, 2 ≤ α a b u.1.val → Transmission k a b u-2+δ u.1.val≠θ) →
        (DQ k a b).charpoly.rootMultiplicity θ ≤ min k (S.card+1) := by
  obtain ⟨S,hS,hmax,hcard⟩ := width_exact k a b hk ha hb
  refine ⟨S,hS,hmax,?_⟩
  intro θ hθ
  rw [hcard]
  exact DQ_algebraic_nonlocal_bound k a b hk ha hb θ hθ
end
end CGraphFinalSpectrum

namespace CGraphSharp
open CGraphSeq CGraphTrace CGraphQuotient CGraphBound CGraphActual CGraphFull CGraphDistance CGraphAlgMult CGraphFinalSpectrum
noncomputable section
def v1Z (i : Fin 8) : ℤ := if i.val<2 then 1 else if i.val<4 then -1 else 0
def v2Z (i : Fin 8) : ℤ :=
  if i.val=3 then 2 else if i.val=4 ∨ i.val=6 then -1 else if i.val=5 ∨ i.val=7 then 1 else 0
def v1 (i : Fin 8) : ℝ := v1Z i
def v2 (i : Fin 8) : ℝ := v2Z i
def qZ : Matrix (Fin 8) (Fin 8) ℤ := fun i j =>
  if i=j then z 4 (fun _=>1) (fun _=>1) i.val+(if i.val%2=0 then -2 else -1)-4
  else if (max i.val j.val)%2=0 then -2 else -1
theorem qZ_eq : quotient 4 (fun _=>1) (fun _=>1) (-2)-(4:ℝ)•1 =
    (fun i j : Fin 8 => (qZ i j:ℝ)) := by
  ext i j
  by_cases he : i=j
  · subst j
    by_cases hp : i.val%2=0 <;> simp [qZ,quotient,α,g,h,hp]
    all_goals ring
  · by_cases hp : (max i.val j.val)%2=0 <;> simp [qZ,quotient,α,g,h,he,hp]
    all_goals norm_num
theorem sharp_v1Z : qZ*ᵥv1Z=0 := by decide
theorem sharp_v2Z : qZ*ᵥv2Z=0 := by decide
theorem sharp_v1 : (quotient 4 (fun _=>1) (fun _=>1) (-2)- (4:ℝ)•1) *ᵥ v1=0 := by
  rw [qZ_eq]
  funext i
  have hh := congrFun sharp_v1Z i
  change (∑ j : Fin 8, (qZ i j:ℝ)*(v1Z j:ℝ))=0
  change (∑ j : Fin 8, qZ i j*v1Z j)=0 at hh
  exact_mod_cast hh
theorem sharp_v2 : (quotient 4 (fun _=>1) (fun _=>1) (-2)- (4:ℝ)•1) *ᵥ v2=0 := by
  rw [qZ_eq]
  funext i
  have hh := congrFun sharp_v2Z i
  change (∑ j : Fin 8, (qZ i j:ℝ)*(v2Z j:ℝ))=0
  change (∑ j : Fin 8, qZ i j*v2Z j)=0 at hh
  exact_mod_cast hh
def sharpK := LinearMap.ker (quotient 4 (fun _=>1) (fun _=>1) (-2)-(4:ℝ)•1).mulVecLin
def witnessMap : (Fin 2→ℝ) →ₗ[ℝ] sharpK where
  toFun v := ⟨v 0 • v1+v 1 • v2,by
    change (quotient 4 (fun _=>1) (fun _=>1) (-2)-(4:ℝ)•1)*ᵥ(v 0 • v1+v 1 • v2)=0
    rw [Matrix.mulVec_add,Matrix.mulVec_smul,Matrix.mulVec_smul,sharp_v1,sharp_v2]
    simp⟩
  map_add' v w := by ext i; simp [add_mul]; ring
  map_smul' r v := by ext i; simp [mul_left_comm, mul_comm]
theorem witness_injective : Function.Injective witnessMap := by
  intro v w h
  have he := congrArg Subtype.val h
  have h0 := congrFun he (0:Fin 8)
  have h7 := congrFun he (7:Fin 8)
  change v 0*v1 0+v 1*v2 0=w 0*v1 0+w 1*v2 0 at h0
  change v 0*v1 7+v 1*v2 7=w 0*v1 7+w 1*v2 7 at h7
  norm_num [v1,v2,v1Z,v2Z] at h0 h7
  funext i
  fin_cases i <;> assumption
theorem sharp_example : nullity (quotient 4 (fun _=>1) (fun _=>1) (-2)-(4:ℝ)•1)=2 := by
  have hl := LinearMap.finrank_le_finrank_of_injective (f:=witnessMap) witness_injective
  have hlow : 2≤nullity (quotient 4 (fun _=>1) (fun _=>1) (-2)-(4:ℝ)•1) := by
    simpa [nullity,sharpK,Module.finrank_fintype_fun_eq_card] using hl
  have hhi := quotient_sharp_bound 4 (fun _=>1) (fun _=>1) (by decide)
    (fun p _=>by norm_num) (fun p _=>by norm_num) 4 (-2)
  have hzero : (largeSet 4 (fun _=>1) (fun _=>1)).card=0 := by
    classical
    have he : largeSet 4 (fun _=>1) (fun _=>1)=∅ := by
      ext i
      simp only [Finset.notMem_empty, iff_false]
      intro hi
      have hh := (CGraphBound.mem_large.mp hi).2
      simp [α] at hh
    simp [he]
  rw [hzero] at hhi
  omega
theorem singleton_DQ_sharp : (DQ 4 (fun _=>1) (fun _=>1)).charpoly.rootMultiplicity 8=2 := by
  have hc : Fintype.card (V 4 (fun _=>1) (fun _=>1))=8 := by simp [V,α]
  rw [←hermitian_nullity_mult _ (DQ_hermitian 4 _ _)]
  unfold kerDim
  rw [DQ_ker_reflect 4 _ _ (by decide) (fun p _=>by norm_num) (fun p _=>by norm_num)]
  have he : (2*((Fintype.card (V 4 (fun _=>1) (fun _=>1)):ℝ)-2)-8)=4 := by norm_num [hc]
  rw [he]
  have hx : ∀ u : V 4 (fun _=>1) (fun _=>1), 2 ≤ α (fun _=>1) (fun _=>1) u.1.val →
      localValue 4 (fun _=>1) (fun _=>1) u≠4 := by
    intro u hu
    simp [α] at hu
  rw [(graphKernelEquiv 4 _ _ (fun p _=>by norm_num) (fun p _=>by norm_num) 4 (-2) hx).finrank_eq]
  exact sharp_example
end
end CGraphSharp

#print axioms CGraphAlgMult.rank_add_ker
#print axioms CGraphAlgMult.intertwine_rank
#print axioms CGraphAlgMult.intertwine_shift
#print axioms CGraphAlgMult.intertwine_kerDim
#print axioms CGraphAlgMult.intertwine_charpoly
#print axioms CGraphAlgMult.diagonal_nullity_count
#print axioms CGraphAlgMult.diagonal_charpoly_count
#print axioms CGraphAlgMult.hermitian_nullity_mult
#print axioms CGraphSpectral.rootScale_sq
#print axioms CGraphSpectral.rootScale_unit
#print axioms CGraphSpectral.symmetricQ_sym
#print axioms CGraphSpectral.quotient_intertwine
#print axioms CGraphSpectral.quotient_symmetrizable
#print axioms CGraphFinalSpectrum.symm_hermitian
#print axioms CGraphFinalSpectrum.quotient_multiplicity_eq_nullity
#print axioms CGraphFinalSpectrum.quotient_algebraic_sharp
#print axioms CGraphFinalSpectrum.quotient_algebraic_half
#print axioms CGraphFinalSpectrum.quotient_algebraic_integer
#print axioms CGraphFinalSpectrum.DQ_hermitian
#print axioms CGraphFinalSpectrum.shifted_hermitian
#print axioms CGraphFinalSpectrum.DQ_algebraic_nonlocal_bound
#print axioms CGraphFinalSpectrum.shifted_algebraic_noninteger_simple
#print axioms CGraphFinalSpectrum.DQ_algebraic_noninteger_simple
#print axioms CGraphFinalSpectrum.quotient_algebraic_profile
#print axioms CGraphFinalSpectrum.graph_connected
#print axioms CGraphFinalSpectrum.DQ_algebraic_with_width
#print axioms CGraphSharp.qZ_eq
#print axioms CGraphSharp.sharp_v1Z
#print axioms CGraphSharp.sharp_v2Z
#print axioms CGraphSharp.sharp_v1
#print axioms CGraphSharp.sharp_v2
#print axioms CGraphSharp.witness_injective
#print axioms CGraphSharp.sharp_example
#print axioms CGraphSharp.singleton_DQ_sharp
