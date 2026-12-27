import GaussianSkewBound
import Mathlib.LinearAlgebra.BilinearForm.Properties
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Matrix.Dual

noncomputable section
namespace GaussianProjection
open LinearMap Submodule Module
variable {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]

def Isotropic (b : LinearMap.BilinForm ℝ V) (W : Submodule ℝ V) : Prop :=
  ∀ x∈W, ∀ y∈W, b x y=0

def restrictionMap (b : LinearMap.BilinForm ℝ V) (W : Submodule ℝ V) :
    V →ₗ[ℝ] Module.Dual ℝ W where
  toFun x := (b x).domRestrict W
  map_add' x y := by ext z; simp
  map_smul' a x := by ext z; simp

theorem extend_one (b : LinearMap.BilinForm ℝ V) (hb : b.IsAlt)
    (W : Submodule ℝ V) (hW : Isotropic b W)
    (hd : 2 * finrank ℝ W < finrank ℝ V) :
    ∃ W' : Submodule ℝ V, W ≤ W' ∧ Isotropic b W' ∧
      finrank ℝ W'=finrank ℝ W+1 := by
  let F := restrictionMap b W
  have hR := LinearMap.finrank_range_add_finrank_ker F
  have hL := Submodule.finrank_le F.range
  rw [Subspace.dual_finrank_eq] at hL
  have hn : finrank ℝ W < finrank ℝ F.ker := by omega
  have hnot : ¬ F.ker ≤ W := fun h=> (not_le_of_gt hn) (Submodule.finrank_mono h)
  change ¬ (∀ x, x ∈ F.ker → x ∈ W) at hnot
  push Not at hnot
  obtain ⟨v,hv,hvW⟩ := hnot
  have hvzero (y : V) (hy : y∈W) : b v y=0 := by
    have h := LinearMap.mem_ker.mp hv
    exact LinearMap.congr_fun h ⟨y,hy⟩
  refine ⟨W ⊔ ℝ ∙ v,le_sup_left,?_,finrank_sup_span_singleton hvW⟩
  intro x hx y hy
  obtain ⟨x₀,hx₀,x₁,hx₁,rfl⟩ := Submodule.mem_sup.mp hx
  obtain ⟨y₀,hy₀,y₁,hy₁,rfl⟩ := Submodule.mem_sup.mp hy
  obtain ⟨a,rfl⟩ := Submodule.mem_span_singleton.mp hx₁
  obtain ⟨c,rfl⟩ := Submodule.mem_span_singleton.mp hy₁
  have hz : b x₀ v=0 := by
    rw [←hb.neg_eq v x₀,hvzero x₀ hx₀,neg_zero]
  simp [hW x₀ hx₀ y₀ hy₀,hz,hvzero y₀ hy₀,hb.self_eq_zero]

theorem isotropic_extension (b : LinearMap.BilinForm ℝ V) (hb : b.IsAlt)
    (e : V) (he : e≠0) (m : ℕ) (hm : 1≤m) (hd : 2*m≤finrank ℝ V+1) :
    ∃ W : Submodule ℝ V, e∈W ∧ Isotropic b W ∧ finrank ℝ W=m := by
  induction m with
  | zero => omega
  | succ k ih =>
    by_cases hk : k=0
    · subst k
      refine ⟨ℝ ∙ e,mem_span_singleton_self e,?_,finrank_span_singleton he⟩
      intro x hx y hy
      obtain ⟨a,rfl⟩ := Submodule.mem_span_singleton.mp hx
      obtain ⟨c,rfl⟩ := Submodule.mem_span_singleton.mp hy
      simp [hb.self_eq_zero]
    · obtain ⟨W,heW,hW,hdW⟩ := ih (by omega) (by omega)
      obtain ⟨W',hsub,hW',hdW'⟩ := extend_one b hb W hW (by omega)
      exact ⟨W',hsub heW,hW',by omega⟩
open Matrix GaussianCayley
open scoped Matrix.Norms.L2Operator

variable (n : ℕ)

def noiseFree : Submodule ℝ (Fin n→ℝ) :=
  (dotProductEquiv ℝ (Fin n) (noiseVector n)).ker

theorem noiseFree_mem_iff (w : Fin n→ℝ) :
    w∈noiseFree n ↔ (cayleyDrift n+(cayleyDrift n)ᵀ)*ᵥw=0 := by
  change noiseVector n ⬝ᵥ w=0 ↔ _
  rw [cayley_noise_rank_one_identity,Matrix.smul_mulVec,Matrix.vecMulVec_mulVec]
  constructor
  · intro h
    simp [h]
  · intro h
    by_contra hn
    have hz : (2:ℝ) • ((MulOpposite.op (noiseVector n ⬝ᵥ w)) • noiseVector n)=0 := h
    have hz' : noiseVector n=0 := by
      rcases smul_eq_zero.mp hz with h2|h2
      · norm_num at h2
      · exact (smul_eq_zero.mp h2).resolve_left (fun h => hn (congrArg MulOpposite.unop h))
    simp [hz'] at hn

theorem noiseFree_dim_lower : n≤finrank ℝ (noiseFree n)+1 := by
  have h := LinearMap.finrank_range_add_finrank_ker (dotProductEquiv ℝ (Fin n) (noiseVector n))
  have h' := Submodule.finrank_le (LinearMap.range (dotProductEquiv ℝ (Fin n) (noiseVector n)))
  rw [Module.finrank_self] at h'
  rw [Module.finrank_fintype_fun_eq_card,Fintype.card_fin] at h
  change _ + finrank ℝ (noiseFree n)=n at h
  omega

theorem bilin_mulVec (B : Matrix (Fin n) (Fin n) ℝ) (x y : Fin n→ℝ) :
    Matrix.toBilin' B x y=x ⬝ᵥ (B*ᵥy) := by
  rw [Matrix.toBilin'_apply]
  simp [dotProduct,Matrix.mulVec,Finset.mul_sum,mul_assoc]

def noiseBilin : LinearMap.BilinForm ℝ (noiseFree n) :=
  (Matrix.toBilin' (cayleyDrift n)).restrict (noiseFree n)

theorem noiseBilin_apply (x y : noiseFree n) :
    noiseBilin n x y=(x:Fin n→ℝ) ⬝ᵥ (cayleyDrift n*ᵥ(y:Fin n→ℝ)) := by
  change Matrix.toBilin' (cayleyDrift n) (x:Fin n→ℝ) (y:Fin n→ℝ) = _
  exact bilin_mulVec n _ _ _

theorem noiseBilin_alt : (noiseBilin n).IsAlt := by
  intro x
  rw [noiseBilin_apply]
  have hx := (noiseFree_mem_iff n x).mp x.property
  rw [Matrix.add_mulVec] at hx
  have h := congrArg (fun y : Fin n→ℝ => (x:Fin n→ℝ) ⬝ᵥ y) hx
  change (x:Fin n→ℝ) ⬝ᵥ (cayleyDrift n*ᵥ(x:Fin n→ℝ)+(cayleyDrift n)ᵀ*ᵥ(x:Fin n→ℝ)) = (x:Fin n→ℝ) ⬝ᵥ 0 at h
  rw [dotProduct_add,dotProduct_zero] at h
  have he : (x:Fin n→ℝ) ⬝ᵥ ((cayleyDrift n)ᵀ*ᵥ(x:Fin n→ℝ)) =
      (x:Fin n→ℝ) ⬝ᵥ (cayleyDrift n*ᵥ(x:Fin n→ℝ)) := by
    rw [Matrix.mulVec_transpose,dotProduct_comm (x:Fin n→ℝ),←Matrix.dotProduct_mulVec]
  rw [he] at h
  linarith

theorem projection_space_exists (m : ℕ) (hm : 1≤m) (hd : 2*m≤n) :
    ∃ W : Submodule ℝ (Fin n→ℝ), finrank ℝ W=m ∧
      normalizedProjection n∈W ∧ W≤noiseFree n ∧
      ∀ x∈W, ∀ y∈W, x ⬝ᵥ (cayleyDrift n*ᵥy)=0 := by
  have hn : 2≤n := by omega
  let e : noiseFree n := ⟨normalizedProjection n,
    (noiseFree_mem_iff n _).mpr (normalized_projection_kernel n hn)⟩
  have he : e≠0 := by
    intro hz
    have hz' : normalizedProjection n=0 := congrArg Subtype.val hz
    have hh := normalized_projection_norm n hn
    rw [hz'] at hh
    simp [euclid] at hh
  obtain ⟨W,heW,hW,hdW⟩ := isotropic_extension (noiseBilin n) (noiseBilin_alt n) e he m hm
    (hd.trans (noiseFree_dim_lower n))
  refine ⟨W.map (noiseFree n).subtype,?_,?_,Submodule.map_subtype_le _ _,?_⟩
  · rwa [Submodule.finrank_map_subtype_eq]
  · exact Submodule.mem_map.mpr ⟨e,heW,rfl⟩
  · intro x hx y hy
    obtain ⟨x',hx',rfl⟩ := Submodule.mem_map.mp hx
    obtain ⟨y',hy',rfl⟩ := Submodule.mem_map.mp hy
    change (x':Fin n→ℝ) ⬝ᵥ (cayleyDrift n*ᵥ(y':Fin n→ℝ))=0
    rw [←noiseBilin_apply]
    exact hW x' hx' y' hy'
theorem dimension_necessary (B T : Matrix (Fin n) (Fin n) ℝ) (hTB : T*B=1)
    (W : Submodule ℝ (Fin n→ℝ))
    (hW : ∀ x∈W, ∀ y∈W, x ⬝ᵥ (B*ᵥy)=0) :
    2*finrank ℝ W≤n := by
  let L : W →ₗ[ℝ] Module.Dual ℝ (Fin n→ℝ) :=
    (dotProductEquiv ℝ (Fin n)).toLinearMap.comp ((B.mulVecLin).comp W.subtype)
  have hinj : Function.Injective L := by
    intro x y hxy
    have he : B*ᵥ(x:Fin n→ℝ)=B*ᵥ(y:Fin n→ℝ) :=
      (dotProductEquiv ℝ (Fin n)).injective hxy
    have hh := congrArg (fun v=>T*ᵥv) he
    simp only [Matrix.mulVec_mulVec,hTB,Matrix.one_mulVec] at hh
    exact Subtype.ext hh
  have hsub : L.range≤W.dualAnnihilator := by
    intro f hf
    obtain ⟨x,rfl⟩ := LinearMap.mem_range.mp hf
    apply (Submodule.mem_dualAnnihilator _).mpr
    intro y hy
    change (B*ᵥ(x:Fin n→ℝ)) ⬝ᵥ y=0
    rw [dotProduct_comm]
    exact hW y hy x x.property
  have h1 := Submodule.finrank_mono hsub
  rw [LinearMap.finrank_range_of_inj hinj] at h1
  have h2 := Subspace.finrank_add_finrank_dualAnnihilator_eq W
  rw [Module.finrank_fintype_fun_eq_card,Fintype.card_fin] at h2
  omega

theorem scaled_noise_free_lower (hn : 2≤n) (w : Fin n→ℝ) (hw : w∈noiseFree n) :
    ‖euclid n w‖≤‖euclid n (scaledDrift n*ᵥw)‖ := by
  have h := constrained_norm (cayleyDrift n) (triangularInverse n) (cayley_inverse_right n)
    (cayley_inverse_left n) (euclid n w) ((noiseFree_mem_iff n w).mp hw)
  change ‖euclid n w‖≤‖skewPart (triangularInverse n)‖*‖euclid n (cayleyDrift n*ᵥw)‖ at h
  rw [inverse_skew_transitive,transitive_norm_exact n hn] at h
  rw [scaledDrift,Matrix.smul_mulVec,euclid_smul,norm_smul,Real.norm_eq_abs,abs_of_nonneg (cot_nonneg n hn)]
  exact h

theorem scaled_projection_space_exact (m : ℕ) (hm : 1≤m) (hd : 2*m≤n) :
    ∃ W : Submodule ℝ (Fin n→ℝ), finrank ℝ W=m ∧
      (∀ w∈W, (scaledDrift n+(scaledDrift n)ᵀ)*ᵥw=0) ∧
      (∀ x∈W, ∀ y∈W, x ⬝ᵥ (scaledDrift n*ᵥy)=0) ∧
      (∀ w∈W, ‖euclid n w‖≤‖euclid n (scaledDrift n*ᵥw)‖) ∧
      (∃ e∈W, ‖euclid n e‖=1 ∧ ‖euclid n (scaledDrift n*ᵥe)‖=1) := by
  have hn : 2≤n := by omega
  obtain ⟨W,hW,he,hE,hB⟩ := projection_space_exists n m hm hd
  refine ⟨W,hW,?_,?_,fun w hw =>scaled_noise_free_lower n hn w (hE hw),
    normalizedProjection n,he,normalized_projection_norm n hn,scaled_projection_drift n hn⟩
  · intro w hw
    rw [scaledDrift,Matrix.transpose_smul,←smul_add,Matrix.smul_mulVec,
      (noiseFree_mem_iff n w).mp (hE hw),smul_zero]
  · intro x hx y hy
    rw [scaledDrift,Matrix.smul_mulVec,dotProduct_smul,hB x hx y hy,smul_zero]

theorem orthonormal_rows_of_space (W : Submodule ℝ (Fin n→ℝ)) (m : ℕ) (hm : finrank ℝ W=m) :
    ∃ U : Matrix (Fin m) (Fin n) ℝ, U*Uᵀ=1 ∧
      (∀ a : Fin m→ℝ, Uᵀ*ᵥa∈W) ∧
      (∀ w∈W, ∃ a : Fin m→ℝ, Uᵀ*ᵥa=w) := by
  classical
  let E := W.map (EuclideanSpace.equiv (Fin n) ℝ).symm.toLinearEquiv.toLinearMap
  have hE : finrank ℝ E=m := by
    rw [LinearEquiv.finrank_map_eq,hm]
  let b : OrthonormalBasis (Fin m) ℝ E :=
    (stdOrthonormalBasis ℝ E).reindex (finCongr hE)
  let U : Matrix (Fin m) (Fin n) ℝ := fun i j => ((b i:E):EuclideanSpace ℝ (Fin n)).ofLp j
  have hrow (i : Fin m) : U i∈W := by
    obtain ⟨w,hw,he⟩ := Submodule.mem_map.mp (b i).property
    have he' : w=U i := congrArg (EuclideanSpace.equiv (Fin n) ℝ) he
    rwa [←he']
  refine ⟨U,?_,?_,?_⟩
  · ext i j
    have h := (orthonormal_iff_ite.mp b.orthonormal) i j
    change inner ℝ ((b i:E):EuclideanSpace ℝ (Fin n)) ((b j:E):EuclideanSpace ℝ (Fin n)) = _ at h
    have he := EuclideanSpace.inner_eq_star_dotProduct ((b i:E):EuclideanSpace ℝ (Fin n)) ((b j:E):EuclideanSpace ℝ (Fin n))
    have he' : inner ℝ ((b i:E):EuclideanSpace ℝ (Fin n)) ((b j:E):EuclideanSpace ℝ (Fin n)) = if i=j then 1 else 0 := h
    have h2 := he.symm.trans he'
    simp only [star_trivial] at h2
    rw [dotProduct_comm] at h2
    simpa [U,Matrix.mul_apply,Matrix.one_apply,dotProduct] using h2
  · intro a
    have he : Uᵀ*ᵥa=∑ i, a i • U i := by
      ext j
      simp [Matrix.mulVec,dotProduct,Matrix.transpose_apply,mul_comm]
    rw [he]
    exact Submodule.sum_mem W (fun i _=>W.smul_mem (a i) (hrow i))
  · intro w hw
    let z : E := ⟨euclid n w,Submodule.mem_map.mpr ⟨w,hw,rfl⟩⟩
    let a : Fin m→ℝ := (b.repr z).ofLp
    refine ⟨a,?_⟩
    have hh := b.sum_repr z
    have he := congrArg (fun v : E => (EuclideanSpace.equiv (Fin n) ℝ) v.val) hh
    change (EuclideanSpace.equiv (Fin n) ℝ) ((∑ i, a i • b i : E).val)=w at he
    ext j
    have hj := congrFun he j
    simpa [U,Matrix.mulVec,dotProduct,Matrix.transpose_apply,mul_comm] using hj
theorem transpose_isometry {m : ℕ} (U : Matrix (Fin m) (Fin n) ℝ) (hU : U*Uᵀ=1)
    (a : Fin m→ℝ) : ‖euclid n (Uᵀ*ᵥa)‖=‖euclid m a‖ := by
  have he : ∀ {d : ℕ} (x : Fin d→ℝ), ‖euclid d x‖^2=x⬝ᵥx := by
    intro d x
    rw [EuclideanSpace.norm_sq_eq]
    simp [euclid,dotProduct,Real.norm_eq_abs,pow_two]
  have hh : (Uᵀ*ᵥa)⬝ᵥ(Uᵀ*ᵥa)=a⬝ᵥa := by
    rw [Matrix.dotProduct_mulVec,Matrix.vecMul_mulVec,Matrix.transpose_transpose,
      hU,Matrix.vecMul_one]
  have hs : ‖euclid n (Uᵀ*ᵥa)‖^2=‖euclid m a‖^2 := by rw [he,he,hh]
  nlinarith [norm_nonneg (euclid n (Uᵀ*ᵥa)),norm_nonneg (euclid m a)]

theorem exact_matrix_attainment (m : ℕ) (hm : 1≤m) (hd : 2*m≤n) :
    ∃ U : Matrix (Fin m) (Fin n) ℝ,
      U*Uᵀ=1 ∧ (scaledDrift n+(scaledDrift n)ᵀ)*Uᵀ=0 ∧
      U*scaledDrift n*Uᵀ=0 ∧
      (∀ a : Fin m→ℝ, ‖euclid m a‖≤‖euclid n ((scaledDrift n)ᵀ*ᵥ(Uᵀ*ᵥa))‖) ∧
      (∃ a : Fin m→ℝ, ‖euclid m a‖=1 ∧ ‖euclid n ((scaledDrift n)ᵀ*ᵥ(Uᵀ*ᵥa))‖=1) := by
  obtain ⟨W,hW,hQ,hB,hL,e,he,he1,he2⟩ := scaled_projection_space_exact n m hm hd
  obtain ⟨U,hU,hR,hS⟩ := orthonormal_rows_of_space n W m hW
  have hQv (a : Fin m→ℝ) := hQ (Uᵀ*ᵥa) (hR a)
  have htranspose (a : Fin m→ℝ) :
      (scaledDrift n)ᵀ*ᵥ(Uᵀ*ᵥa)= -(scaledDrift n*ᵥ(Uᵀ*ᵥa)) := by
    exact eq_neg_of_add_eq_zero_right (by simpa only [Matrix.add_mulVec] using hQv a)
  have hrow (i : Fin m) : U i∈W := by
    have h := hR (Pi.single i 1)
    rwa [Matrix.mulVec_single_one] at h
  refine ⟨U,hU,?_,?_,?_,?_⟩
  · apply Matrix.mulVec_injective
    funext a
    rw [←Matrix.mulVec_mulVec,hQv,Matrix.zero_mulVec]
  · ext i j
    have hij := hB (U i) (hrow i) (U j) (hrow j)
    rw [Matrix.mul_assoc,Matrix.mul_apply,Matrix.zero_apply]
    change ∑ k, U i k * (scaledDrift n*Uᵀ) k j=0
    simpa [Matrix.mul_apply,Matrix.transpose_apply,dotProduct,Matrix.mulVec] using hij
  · intro a
    rw [htranspose,←neg_one_smul ℝ,euclid_smul,norm_smul]
    simp only [Real.norm_eq_abs,abs_neg,abs_one,one_mul]
    rw [←transpose_isometry n U hU a]
    exact hL _ (hR a)
  · obtain ⟨a,ha⟩ := hS e he
    refine ⟨a,?_,?_⟩
    · rw [←transpose_isometry n U hU a,ha,he1]
    · rw [htranspose,ha,←neg_one_smul ℝ,euclid_smul,norm_smul]
      simp [he2]
theorem matrix_dimension_necessary (m : ℕ) (B T : Matrix (Fin n) (Fin n) ℝ)
    (hTB : T*B=1) (U : Matrix (Fin m) (Fin n) ℝ) (hU : U*Uᵀ=1)
    (hB : U*B*Uᵀ=0) : 2*m≤n := by
  let L := (Uᵀ).mulVecLin
  have hinj : Function.Injective L := by
    intro a b hab
    change Uᵀ*ᵥa=Uᵀ*ᵥb at hab
    have hh := congrArg (fun v=>U*ᵥv) hab
    simpa only [Matrix.mulVec_mulVec,hU,Matrix.one_mulVec] using hh
  have hw : finrank ℝ L.range=m := by
    rw [LinearMap.finrank_range_of_inj hinj,Module.finrank_fintype_fun_eq_card,Fintype.card_fin]
  have h := dimension_necessary n B T hTB L.range
    (by
      intro x hx y hy
      obtain ⟨a,rfl⟩ := LinearMap.mem_range.mp hx
      obtain ⟨b,rfl⟩ := LinearMap.mem_range.mp hy
      change (Uᵀ*ᵥa) ⬝ᵥ (B*ᵥ(Uᵀ*ᵥb))=0
      rw [Matrix.dotProduct_mulVec,Matrix.vecMul_mulVec,Matrix.transpose_transpose,
        ←Matrix.dotProduct_mulVec,Matrix.mulVec_mulVec,hB,Matrix.zero_mulVec,dotProduct_zero])
  simpa [hw] using h

def inducedCovariance {m : ℕ} (U : Matrix (Fin m) (Fin n) ℝ) : Matrix (Fin m) (Fin m) ℝ :=
  U*scaledDrift n*(scaledDrift n)ᵀ*Uᵀ

theorem inducedCovariance_quadratic {m : ℕ} (U : Matrix (Fin m) (Fin n) ℝ) (a : Fin m→ℝ) :
    a ⬝ᵥ (inducedCovariance n U*ᵥa)=‖euclid n ((scaledDrift n)ᵀ*ᵥ(Uᵀ*ᵥa))‖^2 := by
  rw [EuclideanSpace.norm_sq_eq]
  let v := (scaledDrift n)ᵀ*ᵥ(Uᵀ*ᵥa)
  have hh : ‖euclid n v‖^2=v⬝ᵥv := by
    rw [EuclideanSpace.norm_sq_eq]
    simp [euclid,dotProduct,Real.norm_eq_abs,pow_two]
  have he : (∑ i, ‖(euclid n v).ofLp i‖^2)=v⬝ᵥv := by
    rwa [←EuclideanSpace.norm_sq_eq]
  change _=∑ i, ‖(euclid n v).ofLp i‖^2
  rw [he]
  unfold inducedCovariance
  rw [←Matrix.mulVec_mulVec,←Matrix.mulVec_mulVec,←Matrix.mulVec_mulVec,
    Matrix.dotProduct_mulVec,←Matrix.mulVec_transpose,Matrix.dotProduct_mulVec,
    ←Matrix.mulVec_transpose]

theorem exact_induced_covariance (m : ℕ) (hm : 1≤m) (hd : 2*m≤n) :
    ∃ U : Matrix (Fin m) (Fin n) ℝ,
      U*Uᵀ=1 ∧ (scaledDrift n+(scaledDrift n)ᵀ)*Uᵀ=0 ∧
      U*scaledDrift n*Uᵀ=0 ∧
      (∀ a : Fin m→ℝ, ‖euclid m a‖^2≤a⬝ᵥ(inducedCovariance n U*ᵥa)) ∧
      (∃ a : Fin m→ℝ, ‖euclid m a‖=1 ∧ a⬝ᵥ(inducedCovariance n U*ᵥa)=1) := by
  obtain ⟨U,hU,hQ,hB,hL,a,ha,hav⟩ := exact_matrix_attainment n m hm hd
  refine ⟨U,hU,hQ,hB,?_,a,ha,?_⟩
  · intro a'
    rw [inducedCovariance_quadratic]
    exact pow_le_pow_left₀ (norm_nonneg _) (hL a') 2
  · rw [inducedCovariance_quadratic,hav]
    norm_num
theorem scaled_matrix_feasibility_iff (hn : 2≤n) (m : ℕ) (hm : 1≤m) :
    (∃ U : Matrix (Fin m) (Fin n) ℝ, U*Uᵀ=1 ∧
      (scaledDrift n+(scaledDrift n)ᵀ)*Uᵀ=0 ∧ U*scaledDrift n*Uᵀ=0) ↔ 2*m≤n := by
  constructor
  · rintro ⟨U,hU,_,hB⟩
    have hc : Real.cot (theta n/2)≠0 := by
      intro h
      have hh := cot_tan n hn
      rw [h,zero_mul] at hh
      norm_num at hh
    have hInv : ((Real.cot (theta n/2))⁻¹ • triangularInverse n)*scaledDrift n=1 := by
      rw [scaledDrift,Matrix.smul_mul,Matrix.mul_smul,smul_smul,inv_mul_cancel₀ hc,
        one_smul,cayley_inverse_left]
    exact matrix_dimension_necessary n m _ _ hInv U hU hB
  · intro hd
    obtain ⟨U,hU,hQ,hB,_,_⟩ := exact_matrix_attainment n m hm hd
    exact ⟨U,hU,hQ,hB⟩
end GaussianProjection

#print axioms GaussianProjection.extend_one
#print axioms GaussianProjection.isotropic_extension
#print axioms GaussianProjection.noiseFree_mem_iff
#print axioms GaussianProjection.noiseFree_dim_lower
#print axioms GaussianProjection.bilin_mulVec
#print axioms GaussianProjection.noiseBilin_apply
#print axioms GaussianProjection.noiseBilin_alt
#print axioms GaussianProjection.projection_space_exists
#print axioms GaussianProjection.dimension_necessary
#print axioms GaussianProjection.scaled_noise_free_lower
#print axioms GaussianProjection.scaled_projection_space_exact
#print axioms GaussianProjection.orthonormal_rows_of_space
#print axioms GaussianProjection.transpose_isometry
#print axioms GaussianProjection.exact_matrix_attainment
#print axioms GaussianProjection.matrix_dimension_necessary
#print axioms GaussianProjection.inducedCovariance_quadratic
#print axioms GaussianProjection.exact_induced_covariance
#print axioms GaussianProjection.scaled_matrix_feasibility_iff
