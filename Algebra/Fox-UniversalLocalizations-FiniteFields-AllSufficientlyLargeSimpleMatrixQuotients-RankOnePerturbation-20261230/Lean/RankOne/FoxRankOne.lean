import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace FoxRankOne
open LinearMap
variable {F E : Type*} [Field F] [Field E] [Algebra F E]
def rankOne (u : E) (φ : E →ₗ[F] F) : E →ₗ[F] E := φ.smulRight u

@[simp] theorem rankOne_apply (u : E) (φ : E →ₗ[F] F) (x : E) :
    rankOne u φ x = φ x • u := rfl

def dualTranslate (φ : E →ₗ[F] F) : E →ₗ[F] (E →ₗ[F] F) where
  toFun b := φ.comp (LinearMap.mulLeft F b)
  map_add' b c := by ext x; simp [add_mul]
  map_smul' r b := by ext x; simp

@[simp] theorem dualTranslate_apply (φ : E →ₗ[F] F) (b x : E) :
    dualTranslate φ b x = φ (b*x) := rfl

theorem dualTranslate_injective (φ : E →ₗ[F] F) (hφ : φ ≠ 0) :
    Function.Injective (dualTranslate φ) := by
  intro b c h
  by_contra hbc
  have hn : b-c ≠ 0 := sub_ne_zero.mpr hbc
  apply hφ
  ext x
  have he := congrArg (fun f : E →ₗ[F] F => f ((b-c)⁻¹*x)) h
  simp only [dualTranslate_apply] at he
  have hz : φ ((b-c)*((b-c)⁻¹*x)) = 0 := by
    rw [sub_mul,map_sub,he,sub_self]
  simpa [← mul_assoc,hn] using hz

variable [FiniteDimensional F E]
theorem dualTranslate_surjective (φ : E →ₗ[F] F) (hφ : φ ≠ 0) :
    Function.Surjective (dualTranslate φ) := by
  apply (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (by rw [Subspace.dual_finrank_eq])).mp
  exact dualTranslate_injective φ hφ

omit [FiniteDimensional F E] in
theorem rankOne_sandwich (a b u : E) (φ : E →ₗ[F] F) :
    (LinearMap.mulLeft F a : Module.End F E) * rankOne u φ * LinearMap.mulLeft F b =
      rankOne (a*u) (dualTranslate φ b) := by
  ext x
  simp [Module.End.mul_apply]

theorem full_endomorphisms (A : Subalgebra F (Module.End F E))
    (u : E) (φ : E →ₗ[F] F) (hu : u ≠ 0) (hφ : φ ≠ 0)
    (hM : ∀ a : E, LinearMap.mulLeft F a ∈ A)
    (hR : rankOne u φ ∈ A) : A = ⊤ := by
  apply top_unique
  intro T _
  have hRank : ∀ v : E, ∀ ψ : E →ₗ[F] F, rankOne v ψ ∈ A := by
    intro v ψ
    obtain ⟨b,hb⟩ := dualTranslate_surjective φ hφ ψ
    have ha : v/u*u = v := by field_simp
    rw [← ha,← hb,← rankOne_sandwich]
    exact A.mul_mem (A.mul_mem (hM _) hR) (hM _)
  let B := Module.finBasis F E
  have he : T = ∑ i, rankOne (T (B i)) (B.coord i) := by
    ext x
    simp only [LinearMap.sum_apply,rankOne_apply,B.coord_apply]
    calc
      T x = T (∑ i, B.repr x i • B i) := congrArg T (B.sum_repr x).symm
      _ = _ := by rw [map_sum]; simp only [map_smul]
  rw [he]
  exact A.sum_mem (fun i _ => hRank _ _)

omit [FiniteDimensional F E] in
theorem annihilator_exists {ι : Type*} [Fintype ι] (v : ι → E)
    (h : Fintype.card ι < Module.finrank F E) :
    ∃ φ : E →ₗ[F] F, φ ≠ 0 ∧ ∀ i, φ (v i) = 0 := by
  let W := Submodule.span F (Set.range v)
  have hW : W ≠ ⊤ := fun he =>
    (not_le_of_gt h) (finrank_le_of_span_eq_top he)
  have hz : W.dualAnnihilator ≠ ⊥ := fun he => hW (Submodule.dualAnnihilator_eq_bot_iff.mp he)
  obtain ⟨φ,hφ,hφ0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hz
  refine ⟨φ,hφ0,fun i => ?_⟩
  exact (Submodule.mem_dualAnnihilator _).mp hφ (v i) (Submodule.subset_span ⟨i,rfl⟩)

omit [FiniteDimensional F E] in
theorem product_zero (u : E) (φ : E →ₗ[F] F) (b c : E) (hc : φ (c*u)=0) :
    ((LinearMap.mulLeft F b : Module.End F E)*rankOne u φ)*
      (LinearMap.mulLeft F c *rankOne u φ) = 0 := by
  ext x
  simp [Module.End.mul_apply,hc]

omit [FiniteDimensional F E] in
def U {κ : Type*} (B : Matrix κ κ E) (u : E) (φ : E →ₗ[F] F) :
    Matrix κ κ (Module.End F E) := fun i j => LinearMap.mulLeft F (B i j) * rankOne u φ

omit [FiniteDimensional F E] in
theorem U_sq {κ : Type*} [Fintype κ] (B : Matrix κ κ E) (u : E) (φ : E →ₗ[F] F)
    (h : ∀ i j, φ (B i j*u)=0) :
    U B u φ * U B u φ = 0 := by
  ext i j x
  simp only [Matrix.mul_apply, U, LinearMap.sum_apply, Matrix.zero_apply, LinearMap.zero_apply]
  apply Finset.sum_eq_zero
  intro k hk
  rw [product_zero u φ _ _ (h k j),LinearMap.zero_apply]

theorem one_add_unit {R : Type*} [Ring R] (u : R) (h : u*u=0) : IsUnit (1+u) := by
  refine ⟨⟨1+u,1-u,?_,?_⟩,rfl⟩
  · simp only [add_mul,mul_sub,one_mul,mul_one,h]
    abel
  · simp only [sub_mul,mul_add,one_mul,mul_one,h]
    abel

omit [FiniteDimensional F E] in
theorem perturbed_unit {κ : Type*} [Fintype κ] [DecidableEq κ]
    (L : Matrix κ κ (Module.End F E)) (hL : IsUnit L)
    (B : Matrix κ κ E) (u : E) (φ : E →ₗ[F] F) (h : ∀ i j, φ (B i j*u)=0) :
    IsUnit (L*(1+U B u φ)) :=
  hL.mul (one_add_unit _ (U_sq B u φ h))

omit [FiniteDimensional F E] in
def mulAlg : E →ₐ[F] Module.End F E where
  toFun := LinearMap.mulLeft F
  map_one' := by ext x; simp
  map_mul' a b := by ext x; simp [Module.End.mul_apply]
  map_zero' := by ext x; simp
  map_add' a b := by ext x; simp [add_mul]
  commutes' r := by ext x; simp [Algebra.smul_def]

omit [FiniteDimensional F E] in
theorem generator_contains_field (A : Subalgebra F (Module.End F E)) (c : E)
    (hc : Algebra.adjoin F ({c} : Set E) = ⊤) (hM : LinearMap.mulLeft F c ∈ A) :
    ∀ a : E, LinearMap.mulLeft F a ∈ A := by
  have h : Algebra.adjoin F ({c} : Set E) ≤ A.comap (mulAlg (F:=F)) := by
    apply Algebra.adjoin_le_iff.mpr
    intro x hx
    have he := Set.mem_singleton_iff.mp hx
    subst x
    exact hM
  rw [hc] at h
  intro a
  exact h (by simp : a ∈ (⊤ : Subalgebra F E))

theorem perturbed_generators (c d u : E) (φ : E →ₗ[F] F) (hu : u ≠ 0) (hφ : φ ≠ 0)
    (hc : Algebra.adjoin F ({c} : Set E) = ⊤) :
    Algebra.adjoin F ({LinearMap.mulLeft F c, LinearMap.mulLeft F d+rankOne u φ} :
      Set (Module.End F E)) = ⊤ := by
  let A := Algebra.adjoin F ({LinearMap.mulLeft F c, LinearMap.mulLeft F d+rankOne u φ} :
    Set (Module.End F E))
  have hMc : LinearMap.mulLeft F c ∈ A := Algebra.subset_adjoin (by simp)
  have hMd : ∀ a, LinearMap.mulLeft F a ∈ A := generator_contains_field A c hc hMc
  have hR : rankOne u φ ∈ A := by
    have h := A.sub_mem (Algebra.subset_adjoin (by simp :
      LinearMap.mulLeft F d+rankOne u φ ∈ ({LinearMap.mulLeft F c, LinearMap.mulLeft F d+rankOne u φ} : Set (Module.End F E))))
      (hMd d)
    simpa using h
  exact full_endomorphisms A u φ hu hφ hMd hR

omit [FiniteDimensional F E] in
def liftMat {κ : Type*} (L : Matrix κ κ E) : Matrix κ κ (Module.End F E) :=
  L.map (mulAlg (F:=F))

omit [FiniteDimensional F E] in
theorem liftMat_mul {κ : Type*} [Fintype κ] (L M : Matrix κ κ E) :
    liftMat (F:=F) (L*M) = liftMat L * liftMat M := Matrix.map_mul

omit [FiniteDimensional F E] in
theorem liftMat_one {κ : Type*} [DecidableEq κ] :
    liftMat (F:=F) (1 : Matrix κ κ E) = 1 := by
  unfold liftMat
  exact Matrix.map_one _ (map_zero _) (map_one _)

omit [FiniteDimensional F E] in
theorem liftMat_unit {κ : Type*} [Fintype κ] [DecidableEq κ] (L : Matrix κ κ E) (hL : IsUnit L) :
    IsUnit (liftMat (F:=F) L) := by
  obtain ⟨v,rfl⟩ := hL
  refine ⟨⟨liftMat (v : Matrix κ κ E),liftMat ((v⁻¹ : Units (Matrix κ κ E)) : Matrix κ κ E),?_,?_⟩,rfl⟩
  · rw [← liftMat_mul,Units.mul_inv,liftMat_one]
  · rw [← liftMat_mul,Units.inv_mul,liftMat_one]

omit [FiniteDimensional F E] in
theorem liftMat_U {κ : Type*} [Fintype κ] (L B : Matrix κ κ E) (u : E) (φ : E →ₗ[F] F) :
    liftMat L * U B u φ = U (L*B) u φ := by
  apply Matrix.ext
  intro i j
  change (∑ k, mulAlg (F:=F) (L i k) * (mulAlg (F:=F) (B k j) * rankOne u φ)) =
      mulAlg (F:=F) (∑ k, L i k * B k j) * rankOne u φ
  rw [map_sum,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro k hk
  rw [map_mul,mul_assoc]

omit [FiniteDimensional F E] in
theorem pencil_perturbation_unit {κ : Type*} [Fintype κ] [DecidableEq κ]
    (L A B : Matrix κ κ E) (hL : IsUnit L) (hAB : L*B=A) (u : E) (φ : E →ₗ[F] F)
    (h : ∀ i j, φ (B i j*u)=0) :
    IsUnit (liftMat L + U A u φ) := by
  have hh := perturbed_unit (liftMat L) (liftMat_unit L hL) B u φ h
  rwa [mul_add,mul_one,liftMat_U,hAB] at hh

theorem simultaneous_pencil_perturbation {ι : Type*} [Fintype ι]
    {κ : ι → Type*} [∀ i,Fintype (κ i)] [∀ i,DecidableEq (κ i)]
    (L A : ∀ i, Matrix (κ i) (κ i) E)
    (hL : ∀ i, IsUnit (L i))
    (hcount : Fintype.card (Σ i, κ i × κ i) < Module.finrank F E)
    (c d : E) (hc : Algebra.adjoin F ({c} : Set E) = ⊤) :
    ∃ (φ : E →ₗ[F] F), φ ≠ 0 ∧
      (∀ i, IsUnit (liftMat (L i) + U (A i) 1 φ)) ∧
      Algebra.adjoin F ({LinearMap.mulLeft F c, LinearMap.mulLeft F d+rankOne 1 φ} :
        Set (Module.End F E)) = ⊤ := by
  classical
  have hB : ∀ i, ∃ B : Matrix (κ i) (κ i) E, L i*B=A i := by
    intro i
    obtain ⟨v,hv⟩ := hL i
    refine ⟨((v⁻¹ : Units (Matrix (κ i) (κ i) E)) : Matrix (κ i) (κ i) E) * A i,?_⟩
    rw [← hv,← mul_assoc,Units.mul_inv,one_mul]
  choose B hAB using hB
  obtain ⟨φ,hφ,hann⟩ := annihilator_exists (fun (p : Σ i, κ i × κ i) => B p.1 p.2.1 p.2.2) hcount
  refine ⟨φ,hφ,?_,perturbed_generators c d 1 φ one_ne_zero hφ hc⟩
  intro i
  apply pencil_perturbation_unit (L i) (A i) (B i) (hL i) (hAB i)
  intro j k
  simpa using hann ⟨i,j,k⟩

section Pencil
variable {κ ρ : Type*} [Fintype ρ] [DecidableEq ρ]
omit [FiniteDimensional F E] in
def scalarPencil (A0 : Matrix κ κ F) (A : ρ → Matrix κ κ F) (c : ρ → E) : Matrix κ κ E :=
  fun i j => algebraMap F E (A0 i j) + ∑ t, algebraMap F E (A t i j)*c t
omit [FiniteDimensional F E] in
def evalPencil (A0 : Matrix κ κ F) (A : ρ → Matrix κ κ F) (X : ρ → Module.End F E) :
    Matrix κ κ (Module.End F E) :=
  fun i j => algebraMap F (Module.End F E) (A0 i j) + ∑ t, A t i j • X t

omit [FiniteDimensional F E] [DecidableEq ρ] in
theorem eval_scalar (A0 : Matrix κ κ F) (A : ρ → Matrix κ κ F) (c : ρ → E) :
    evalPencil A0 A (fun t => LinearMap.mulLeft F (c t)) = liftMat (scalarPencil A0 A c) := by
  apply Matrix.ext
  intro i j
  change algebraMap F (Module.End F E) (A0 i j) +
      (∑ t, A t i j • mulAlg (F:=F) (c t)) =
      mulAlg (algebraMap F E (A0 i j) + ∑ t, algebraMap F E (A t i j)*c t)
  rw [map_add,map_sum,AlgHom.commutes]
  congr 1
  apply Finset.sum_congr rfl
  intro t ht
  rw [map_mul,AlgHom.commutes,Algebra.smul_def]

omit [FiniteDimensional F E] in
theorem eval_perturbation (A0 : Matrix κ κ F) (A : ρ → Matrix κ κ F) (c : ρ → E)
    (s : ρ) (u : E) (φ : E →ₗ[F] F) :
    evalPencil A0 A (fun t => LinearMap.mulLeft F (c t) + if t=s then rankOne u φ else 0) =
      liftMat (scalarPencil A0 A c) + U ((A s).map (algebraMap F E)) u φ := by
  rw [← eval_scalar]
  apply Matrix.ext
  intro i j
  unfold evalPencil
  simp only [Matrix.add_apply,U,Matrix.map_apply,smul_add,Finset.sum_add_distrib]
  have hh : (∑ t, A t i j • (if t=s then rankOne u φ else 0)) = A s i j • rankOne u φ := by
    rw [Finset.sum_eq_single s]
    · simp
    · intro t ht hne; simp [hne]
    · simp
  rw [hh]
  change _ + (_ + A s i j • rankOne u φ) =
    _ + _ + mulAlg (F:=F) (algebraMap F E (A s i j)) * rankOne u φ
  rw [AlgHom.commutes,← Algebra.smul_def,add_assoc]

theorem affine_family_simultaneous {ι : Type*} [Fintype ι] {K : ι → Type*}
    [∀ i,Fintype (K i)] [∀ i,DecidableEq (K i)]
    (A0 : ∀ i, Matrix (K i) (K i) F) (A : ∀ i, ρ → Matrix (K i) (K i) F)
    (c : ρ → E) (s t : ρ) (hst : t ≠ s)
    (hc : Algebra.adjoin F ({c t} : Set E) = ⊤)
    (hL : ∀ i, IsUnit (scalarPencil (A0 i) (A i) c))
    (hcount : Fintype.card (Σ i, K i × K i) < Module.finrank F E) :
    ∃ X : ρ → Module.End F E,
      (∀ i, IsUnit (evalPencil (A0 i) (A i) X)) ∧ Algebra.adjoin F (Set.range X) = ⊤ := by
  obtain ⟨φ,hφ,hU,hgen⟩ := simultaneous_pencil_perturbation
    (fun i => scalarPencil (A0 i) (A i) c)
    (fun i => (A i s).map (algebraMap F E)) hL hcount (c t) (c s) hc
  let X : ρ → Module.End F E := fun j => LinearMap.mulLeft F (c j) + if j=s then rankOne 1 φ else 0
  refine ⟨X,?_,?_⟩
  · intro i
    simpa only [X,eval_perturbation] using hU i
  · have hsub : ({LinearMap.mulLeft F (c t), LinearMap.mulLeft F (c s)+rankOne 1 φ} :
        Set (Module.End F E)) ⊆ Set.range X := by
      intro y hy
      rcases Set.mem_insert_iff.mp hy with rfl | hy
      · exact ⟨t,by simp [X,hst]⟩
      · rw [Set.mem_singleton_iff] at hy
        subst y
        exact ⟨s,by simp [X]⟩
    have hh := Algebra.adjoin_mono (R:=F) hsub
    rw [hgen] at hh
    exact top_unique hh
end Pencil
end FoxRankOne




#print axioms FoxRankOne.rankOne_apply
#print axioms FoxRankOne.dualTranslate_apply
#print axioms FoxRankOne.dualTranslate_injective
#print axioms FoxRankOne.dualTranslate_surjective
#print axioms FoxRankOne.rankOne_sandwich
#print axioms FoxRankOne.full_endomorphisms
#print axioms FoxRankOne.annihilator_exists
#print axioms FoxRankOne.product_zero
#print axioms FoxRankOne.U_sq
#print axioms FoxRankOne.one_add_unit
#print axioms FoxRankOne.perturbed_unit
#print axioms FoxRankOne.generator_contains_field
#print axioms FoxRankOne.perturbed_generators
#print axioms FoxRankOne.liftMat_mul
#print axioms FoxRankOne.liftMat_one
#print axioms FoxRankOne.liftMat_unit
#print axioms FoxRankOne.liftMat_U
#print axioms FoxRankOne.pencil_perturbation_unit
#print axioms FoxRankOne.simultaneous_pencil_perturbation
#print axioms FoxRankOne.eval_scalar
#print axioms FoxRankOne.eval_perturbation
#print axioms FoxRankOne.affine_family_simultaneous
