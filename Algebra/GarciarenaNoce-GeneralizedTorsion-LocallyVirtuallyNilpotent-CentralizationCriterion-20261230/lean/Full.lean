import Mathlib.Tactic
import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Operator.Basic
namespace RelativeTorsion
open scoped commutatorElement
variable {G : Type*} [Group G]

def normalOrbit (g : G) : Subgroup G := Subgroup.normalClosure {g}

instance orbitNormal (g : G) : (normalOrbit g).Normal := Subgroup.normalClosure_normal

def relative (g : G) : Subgroup G := ⁅normalOrbit g, ⊤⁆

instance relativeNormal (g : G) : (relative g).Normal := by unfold relative; infer_instance

theorem g_mem_orbit (g : G) : g ∈ normalOrbit g := Subgroup.subset_normalClosure rfl

theorem relative_le_orbit (g : G) : relative g ≤ normalOrbit g := by
  unfold relative
  exact Subgroup.commutator_le_left (H₁:=normalOrbit g) (H₂:=⊤)

theorem relative_quotient_central (g : G) :
    QuotientGroup.mk' (relative g) g ∈ Subgroup.center (G ⧸ relative g) := by
  rw [Subgroup.mem_center_iff]
  intro x
  obtain ⟨y,rfl⟩ := QuotientGroup.mk'_surjective (relative g) x
  have hg : ⁅g,y⁆ ∈ relative g := Subgroup.commutator_mem_commutator (g_mem_orbit g) (Subgroup.mem_top y)
  have he : (QuotientGroup.mk' (relative g)) ⁅g,y⁆=1 := (QuotientGroup.eq_one_iff _).mpr hg
  rw [map_commutatorElement] at he
  exact (commutatorElement_eq_one_iff_mul_comm.mp he).symm

theorem relative_le_iff_center (g : G) (K : Subgroup G) [K.Normal] :
    relative g ≤ K ↔ QuotientGroup.mk' K g ∈ Subgroup.center (G ⧸ K) := by
  constructor
  · intro h
    rw [Subgroup.mem_center_iff]
    intro x
    obtain ⟨y,rfl⟩ := QuotientGroup.mk'_surjective K x
    have hy := h (Subgroup.commutator_mem_commutator (g_mem_orbit g) (Subgroup.mem_top y))
    have he : QuotientGroup.mk' K ⁅g,y⁆=1 := (QuotientGroup.eq_one_iff _).mpr hy
    rw [map_commutatorElement] at he
    exact (commutatorElement_eq_one_iff_mul_comm.mp he).symm
  · intro hg
    let L : Subgroup G := (Subgroup.center (G ⧸ K)).comap (QuotientGroup.mk' K)
    have hL : L.Normal := Subgroup.Normal.comap (inferInstance : (Subgroup.center (G ⧸ K)).Normal) _
    have hN : normalOrbit g ≤ L := by
      unfold normalOrbit
      apply Subgroup.normalClosure_le_normal
      intro y hy
      have he : y=g := hy
      subst y
      exact hg
    apply Subgroup.commutator_le.mpr
    intro n hn x _
    have hz : QuotientGroup.mk' K n ∈ Subgroup.center (G ⧸ K) := hN hn
    have hcomm := (Subgroup.mem_center_iff.mp hz) (QuotientGroup.mk' K x)
    apply (QuotientGroup.eq_one_iff _).mp
    change QuotientGroup.mk' K ⁅n,x⁆ = 1
    rw [map_commutatorElement]
    exact commutatorElement_eq_one_iff_mul_comm.mpr hcomm.symm

def relators (g : G) (S : Set G) : Set G := {x | ∃ s ∈ S, x=⁅g,s⁆}

theorem relatorCentralization (g : G) (S : Set G) (hS : Subgroup.closure S=⊤) :
    Subgroup.normalClosure (relators g S) = relative g := by
  let K := Subgroup.normalClosure (relators g S)
  apply le_antisymm
  · apply Subgroup.normalClosure_le_normal
    rintro x ⟨s,hs,rfl⟩
    exact Subgroup.commutator_mem_commutator (g_mem_orbit g) (Subgroup.mem_top s)
  · apply (relative_le_iff_center g K).mpr
    let π := QuotientGroup.mk' K
    let L := (Subgroup.centralizer {π g}).comap π
    have hSL : S ⊆ L := by
      intro x hx
      have hm : ⁅g,x⁆ ∈ K := Subgroup.subset_normalClosure ⟨x,hx,rfl⟩
      have hq : π ⁅g,x⁆=1 := (QuotientGroup.eq_one_iff _).mpr hm
      rw [map_commutatorElement] at hq
      apply Subgroup.mem_centralizer_iff.mpr
      intro y hy
      have he : y=π g := hy
      subst y
      exact commutatorElement_eq_one_iff_mul_comm.mp hq
    have htop := (Subgroup.closure_le L).mpr hSL
    rw [hS] at htop
    apply Subgroup.mem_center_iff.mpr
    intro y
    obtain ⟨x,rfl⟩ := QuotientGroup.mk'_surjective K y
    have hx : π x ∈ Subgroup.centralizer {π g} := htop (Subgroup.mem_top x)
    exact ((Subgroup.mem_centralizer_iff.mp hx) (π g) (Set.mem_singleton _)).symm

theorem cyclicImage (g : G) :
    (normalOrbit g).map (QuotientGroup.mk' (relative g)) =
      Subgroup.zpowers (QuotientGroup.mk' (relative g) g) := by
  let π := QuotientGroup.mk' (relative g)
  unfold normalOrbit
  rw [Subgroup.map_normalClosure _ _ (QuotientGroup.mk'_surjective _),Set.image_singleton]
  let Z := Subgroup.zpowers (π g)
  have hc := relative_quotient_central g
  have hz : Z ≤ Subgroup.center (G ⧸ relative g) := Subgroup.zpowers_le.mpr hc
  have hzn : Z.Normal := by
    constructor
    intro n hn x
    have hcomm := Subgroup.mem_center_iff.mp (hz hn) x
    have he : x*n*x⁻¹=n := (show Commute x n from hcomm).mul_inv_cancel
    rwa [he]
  apply le_antisymm
  · exact Subgroup.normalClosure_le_normal (Set.singleton_subset_iff.mpr (Subgroup.mem_zpowers _))
  · exact Subgroup.zpowers_le.mpr (Subgroup.subset_normalClosure rfl)

def GT (g : G) : Prop := ∃ L : List G, L ≠ [] ∧ (L.map (fun x => x*g*x⁻¹)).prod=1

theorem gt_relative_torsion (g : G) (hg : GT g) :
    ∃ n : ℕ, 0<n ∧ (QuotientGroup.mk' (relative g) g)^n=1 := by
  obtain ⟨L,hL,hp⟩ := hg
  let π := QuotientGroup.mk' (relative g)
  have hc := relative_quotient_central g
  have hmap := congrArg π hp
  rw [map_list_prod,map_one,List.map_map] at hmap
  have he : (π ∘ fun x => x*g*x⁻¹) = fun _ => π g := by
    funext x
    change π (x*g*x⁻¹)=π g
    simp only [map_mul,map_inv]
    exact (show Commute (π x) (π g) from Subgroup.mem_center_iff.mp hc _).mul_inv_cancel
  rw [he] at hmap
  refine ⟨L.length,List.length_pos_iff.mpr hL,?_⟩
  simpa [List.map_const,List.prod_replicate,Function.const_def] using hmap

theorem quotient_torsion_iff_finite (g : G) :
    IsOfFinOrder (QuotientGroup.mk' (relative g) g) ↔
      ((normalOrbit g).map (QuotientGroup.mk' (relative g)) : Set (G ⧸ relative g)).Finite := by
  rw [cyclicImage]
  exact finite_zpowers.symm

def conjOrbit (g x : G) (n : normalOrbit g) : normalOrbit g :=
  ⟨x*n.val*x⁻¹, (orbitNormal g).conj_mem n.val n.property x⟩

def origin (g : G) : normalOrbit g := ⟨g,g_mem_orbit g⟩

def Invariant (g : G) (φ : normalOrbit g →* Multiplicative ℝ) : Prop :=
  ∀ x n, φ (conjOrbit g x n)=φ n

theorem invHom_relative_kernel (g : G) (φ : normalOrbit g →* Multiplicative ℝ)
    (hφ : Invariant g φ) : relative g ≤ φ.ker.map (normalOrbit g).subtype := by
  apply Subgroup.commutator_le.mpr
  intro n hn x _
  let a : normalOrbit g := ⟨n,hn⟩
  let b := a*conjOrbit g x a⁻¹
  have hb : φ b=1 := by
    dsimp [b]
    rw [map_mul,hφ,map_inv,mul_inv_cancel]
  refine ⟨b,hb,?_⟩
  change n*(x*n⁻¹*x⁻¹)=⁅n,x⁆
  rw [commutatorElement_def]
  group

theorem finiteOrder_forces_zero (g : G) (φ : normalOrbit g →* Multiplicative ℝ)
    (hφ : Invariant g φ) (hfin : IsOfFinOrder (QuotientGroup.mk' (relative g) g)) :
    φ (origin g)=1 := by
  obtain ⟨r,hr,hpow⟩ := isOfFinOrder_iff_pow_eq_one.mp hfin
  have hrK : g^r ∈ relative g := by
    apply (QuotientGroup.eq_one_iff _).mp
    change QuotientGroup.mk' (relative g) (g^r)=1
    rw [map_pow,hpow]
  obtain ⟨a,ha,he⟩ := invHom_relative_kernel g φ hφ hrK
  have he' : a=origin g ^ r := by
    apply Subtype.ext
    exact he
  have h : φ (origin g)^r=1 := by
    change φ a=1 at ha
    rw [he',map_pow] at ha
    exact ha
  have hh := congrArg Multiplicative.toAdd h
  change r • (Multiplicative.toAdd (φ (origin g)))=0 at hh
  rw [nsmul_eq_mul] at hh
  have hr' : (r:ℝ)≠0 := by exact_mod_cast hr.ne'
  have hz := (mul_eq_zero.mp hh).resolve_left hr'
  exact Multiplicative.toAdd.injective hz

theorem infiniteOrder_invariantHom (g : G)
    (hinf : ¬IsOfFinOrder (QuotientGroup.mk' (relative g) g)) :
    ∃ φ : normalOrbit g →* Multiplicative ℝ, Invariant g φ ∧ φ (origin g)≠1 := by
  let π := QuotientGroup.mk' (relative g)
  let Z := Subgroup.zpowers (π g)
  have hZ : Infinite Z := Set.infinite_coe_iff.mpr (fun h => hinf (finite_zpowers.mp h))
  letI : Infinite Z := hZ
  let z : Z := ⟨π g,Subgroup.mem_zpowers _⟩
  have hcyc : Subgroup.zpowers z = ⊤ := by
    apply eq_top_iff.mpr
    intro x _
    obtain ⟨k,hk⟩ := Subgroup.mem_zpowers_iff.mp x.property
    exact Subgroup.mem_zpowers_iff.mpr ⟨k,Subtype.ext hk⟩
  let e := intEquivOfZPowersEqTop z hcyc
  let η : normalOrbit g →* Z := (π.comp (normalOrbit g).subtype).codRestrict Z (by
    intro n
    have hn : π n.val ∈ (normalOrbit g).map π := ⟨n.val,n.property,rfl⟩
    change π n.val ∈ Z
    rw [cyclicImage g] at hn
    exact hn)
  let φ : normalOrbit g →* Multiplicative ℝ :=
    ((Int.castAddHom ℝ).toMultiplicative).comp (e.symm.toMonoidHom.comp η)
  refine ⟨φ,?_,?_⟩
  · intro x n
    have hη : η (conjOrbit g x n)=η n := by
      apply Subtype.ext
      change π (x*n.val*x⁻¹)=π n.val
      have hc := (relative_le_iff_center g (relative g)).mp le_rfl
      have hN : π n.val ∈ Z := (η n).property
      obtain ⟨k,hk⟩ := Subgroup.mem_zpowers_iff.mp hN
      simp only [map_mul,map_inv]
      rw [← hk]
      exact ((show Commute (π x) (π g) from Subgroup.mem_center_iff.mp hc _).zpow_right k).mul_inv_cancel
    change ((Int.castAddHom ℝ).toMultiplicative) (e.symm (η (conjOrbit g x n))) =
      ((Int.castAddHom ℝ).toMultiplicative) (e.symm (η n))
    rw [hη]
  · have hz : η (origin g)=z := rfl
    have he : e (Multiplicative.ofAdd (1:ℤ))=z := by
      change intEquivOfZPowersEqTop z hcyc (Multiplicative.ofAdd (1:ℤ))=z
      rw [intEquivOfZPowersEqTop_apply]
      exact zpow_one z
    change ((Int.castAddHom ℝ).toMultiplicative) (e.symm (η (origin g))) ≠ 1
    rw [hz,← he,e.symm_apply_apply]
    intro hh
    have hh' := congrArg Multiplicative.toAdd hh
    change ((1:ℤ):ℝ)=0 at hh'
    norm_num at hh'

theorem relativeTorsion_iff_noInvariant (g : G) :
    IsOfFinOrder (QuotientGroup.mk' (relative g) g) ↔
      ¬∃ φ : normalOrbit g →* Multiplicative ℝ, Invariant g φ ∧ φ (origin g)≠1 := by
  constructor
  · rintro h ⟨φ,hφ,hne⟩
    exact hne (finiteOrder_forces_zero g φ hφ h)
  · intro h
    by_contra hinf
    exact h (infiniteOrder_invariantHom g hinf)

section Filtration
variable {M : Type*} [AddCommGroup M] [Module ℝ M]

def commSeries (H : Subgroup G) : ℕ → Subgroup G
  | 0 => H
  | k+1 => ⁅commSeries H k,H⁆

def vec {g : G} (p : normalOrbit g →* Multiplicative M) (n : normalOrbit g) : M :=
  Multiplicative.toAdd (p n)

omit [Module ℝ M] in
theorem vec_mul {g : G} (p : normalOrbit g →* Multiplicative M) (a b : normalOrbit g) :
    vec p (a*b)=vec p a+vec p b := by
  exact congrArg Multiplicative.toAdd (map_mul p a b)

omit [Module ℝ M] in
theorem vec_inv {g : G} (p : normalOrbit g →* Multiplicative M) (a : normalOrbit g) :
    vec p a⁻¹ = -vec p a := by
  exact congrArg Multiplicative.toAdd (map_inv p a)

omit [Module ℝ M] in
theorem vec_one {g : G} (p : normalOrbit g →* Multiplicative M) : vec p 1=0 := by
  exact congrArg Multiplicative.toAdd (map_one p)

def commOrbit (g h : G) (n : normalOrbit g) : normalOrbit g := conjOrbit g h n * n⁻¹

theorem commOrbit_val (g h : G) (n : normalOrbit g) :
    (commOrbit g h n).val = ⁅h,n.val⁆ := by
  change h*n.val*h⁻¹*n.val⁻¹=_
  rw [commutatorElement_def]

theorem commOrbit_vec (g : G) (p : normalOrbit g →* Multiplicative M) (ρ : G →* Module.End ℝ M)
    (equivariance : ∀ h n, vec p (conjOrbit g h n)=ρ h (vec p n)) (h : G) (n : normalOrbit g) :
    vec p (commOrbit g h n)=(ρ h-1) (vec p n) := by
  rw [commOrbit,vec_mul,vec_inv,equivariance,LinearMap.sub_apply,Module.End.one_apply]
  exact (sub_eq_add_neg _ _).symm

def stage (g : G) (p : normalOrbit g →* Multiplicative M) (H : Subgroup G) : ℕ → Submodule ℝ M
  | 0 => ⊤
  | k+1 => Submodule.span ℝ {v | ∃ n : normalOrbit g, n.val∈commSeries H k ∧ vec p n=v}

theorem stageLower (g : G) (p : normalOrbit g →* Multiplicative M)
    (ρ : G →* Module.End ℝ M) (H : Subgroup G) [H.Normal]
    (equivariance : ∀ h n, vec p (conjOrbit g h n)=ρ h (vec p n))
    (spanAll : Submodule.span ℝ (Set.range (vec p))=⊤)
    (h : G) (hh : h∈H) (j : ℕ) (v : M) (hv : v∈stage g p H j) :
    (ρ h-1) v∈stage g p H (j+1) := by
  cases j with
  | zero =>
    have hspan : Submodule.span ℝ (Set.range (vec p)) ≤ (stage g p H 1).comap (ρ h-1) := by
      apply Submodule.span_le.mpr
      rintro _ ⟨n,rfl⟩
      change (ρ h-1) (vec p n)∈Submodule.span ℝ {v | ∃ n : normalOrbit g, n.val∈H ∧ vec p n=v}
      apply Submodule.subset_span
      refine ⟨commOrbit g h n,?_,commOrbit_vec g p ρ equivariance h n⟩
      rw [commOrbit_val]
      exact Subgroup.commutator_le_left H ⊤ (Subgroup.commutator_mem_commutator hh (Subgroup.mem_top n.val))
    rw [spanAll] at hspan
    exact hspan Submodule.mem_top
  | succ k =>
    have hspan : stage g p H (k+1) ≤ (stage g p H (k+2)).comap (ρ h-1) := by
      apply Submodule.span_le.mpr
      rintro _ ⟨n,hn,rfl⟩
      change (ρ h-1) (vec p n) ∈ Submodule.span ℝ {v | ∃ n : normalOrbit g, n.val∈commSeries H (k+1) ∧ vec p n=v}
      apply Submodule.subset_span
      refine ⟨commOrbit g h n,?_,commOrbit_vec g p ρ equivariance h n⟩
      rw [commOrbit_val,commSeries,Subgroup.commutator_comm]
      exact Subgroup.commutator_mem_commutator hh hn
    exact hspan hv

theorem stageZero (g : G) (p : normalOrbit g →* Multiplicative M) (H : Subgroup G)
    (d : ℕ) (h : commSeries H d=⊥) : stage g p H (d+1)=⊥ := by
  apply le_antisymm _ bot_le
  apply Submodule.span_le.mpr
  rintro _ ⟨n,hn,rfl⟩
  rw [h,Subgroup.mem_bot] at hn
  have he : n=1 := Subtype.ext hn
  rw [he,vec_one]
  exact Submodule.zero_mem _

def annihilator (S : Submodule ℝ M) : Submodule ℝ (M →ₗ[ℝ] ℝ) where
  carrier := {f | ∀ v∈S, f v=0}
  zero_mem' := by simp
  add_mem' := by intro a b ha hb v hv; simp [ha v hv,hb v hv]
  smul_mem' := by intro c a ha v hv; simp [ha v hv]

def dualAct (ρ : G →* Module.End ℝ M) (h : G) : Module.End ℝ (M →ₗ[ℝ] ℝ) where
  toFun f := f.comp (ρ h⁻¹)
  map_add' := by intro f g; ext v; rfl
  map_smul' := by intro c f; ext v; rfl

theorem annihilator_top : annihilator (⊤ : Submodule ℝ M) = ⊥ := by
  apply le_antisymm _ bot_le
  intro f hf
  rw [Submodule.mem_bot]
  ext v
  exact hf v Submodule.mem_top

theorem annihilator_bot : annihilator (⊥ : Submodule ℝ M) = ⊤ := by
  apply le_antisymm le_top
  intro f _ v hv
  rw [(Submodule.mem_bot ℝ).mp hv,map_zero]

theorem dualLower (ρ : G →* Module.End ℝ M) (h : G)
    (S T : Submodule ℝ M) (lower : ∀ v∈S, (ρ h⁻¹-1) v∈T)
    (f : M →ₗ[ℝ] ℝ) (hf : f∈annihilator T) :
    (dualAct ρ h-1) f∈annihilator S := by
  intro v hv
  have hm := hf _ (lower v hv)
  change f (ρ h⁻¹ v)-f v=0
  rw [← map_sub]
  exact hm

theorem actualDualFlag (g : G) (p : normalOrbit g →* Multiplicative M)
    (ρ : G →* Module.End ℝ M) (H : Subgroup G) [H.Normal]
    (equivariance : ∀ h n, vec p (conjOrbit g h n)=ρ h (vec p n))
    (spanAll : Submodule.span ℝ (Set.range (vec p))=⊤)
    (d : ℕ) (hterm : commSeries H d=⊥) :
    let W := fun j => annihilator (stage g p H j)
    W 0=⊥ ∧ W (d+1)=⊤ ∧
      ∀ (h : H) j f, f∈W (j+1) → (dualAct ρ h.val-1) f∈W j := by
  dsimp
  refine ⟨annihilator_top,?_,?_⟩
  · rw [stageZero g p H d hterm,annihilator_bot]
  · intro h j f hf
    exact dualLower ρ h.val _ _ (fun v hv => stageLower g p ρ H equivariance spanAll h.val⁻¹ (H.inv_mem h.property) j v hv) f hf

end Filtration
end RelativeTorsion

namespace RelativeCone
open Filter Topology Finset

theorem subRatio (k : ℕ) :
    Tendsto (fun n : ℕ => ((n-k : ℕ):ℝ)/(n:ℝ)) atTop (𝓝 1) := by
  have h : Tendsto (fun n : ℕ => (1:ℝ)-(k:ℝ)*(1/(n:ℝ))) atTop (𝓝 1) := by
    simpa using tendsto_const_nhds.sub ((tendsto_one_div_atTop_nhds_zero_nat (𝕜:=ℝ)).const_mul (k:ℝ))
  apply h.congr'
  filter_upwards [eventually_ge_atTop (max k 1)] with n hn
  have hk : k ≤ n := le_trans (le_max_left _ _) hn
  have h1 : 1 ≤ n := le_trans (le_max_right _ _) hn
  have hz : (n:ℝ)≠0 := by exact_mod_cast (by omega : n≠0)
  rw [Nat.cast_sub hk]
  field_simp

theorem descRatio (k : ℕ) :
    Tendsto (fun n : ℕ => (n.descFactorial k:ℝ)/(n:ℝ)^k) atTop (𝓝 1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h := (subRatio k).mul ih
    apply (show Tendsto (fun n : ℕ => ((n-k:ℕ):ℝ)/(n:ℝ) *
      ((n.descFactorial k:ℝ)/(n:ℝ)^k)) atTop (𝓝 (1:ℝ)) by simpa using h).congr'
    filter_upwards [eventually_ge_atTop 1] with n hn
    have hz : (n:ℝ)≠0 := by exact_mod_cast (by omega : n≠0)
    rw [Nat.descFactorial_succ,Nat.cast_mul,pow_succ]
    field_simp

theorem chooseRatio (k : ℕ) :
    Tendsto (fun n : ℕ => (n.choose k:ℝ)/(n:ℝ)^k) atTop (𝓝 (1/(k.factorial:ℝ))) := by
  have h := (descRatio k).div_const (k.factorial:ℝ)
  apply h.congr'
  filter_upwards [eventually_ge_atTop 1] with n hn
  rw [Nat.choose_eq_descFactorial_div_factorial,
    Nat.cast_div (n.factorial_dvd_descFactorial k) (by exact_mod_cast k.factorial_ne_zero)]
  ring

theorem scaledChoose (a k : ℕ) (hk : k ≤ a) :
    Tendsto (fun n : ℕ => (n.choose k:ℝ)/(n:ℝ)^a) atTop
      (𝓝 (if k=a then 1/(a.factorial:ℝ) else 0)) := by
  by_cases he : k=a
  · subst k
    simpa using chooseRatio a
  · have hp : 0 < a-k := by omega
    have h0 := (tendsto_one_div_atTop_nhds_zero_nat (𝕜:=ℝ)).pow (a-k)
    have h00 : Tendsto (fun n : ℕ => (1/(n:ℝ))^(a-k)) atTop (𝓝 0) := by
      simpa [zero_pow hp.ne'] using h0
    have h := (chooseRatio k).mul h00
    rw [if_neg he]
    apply (show Tendsto (fun n : ℕ => ((n.choose k:ℝ)/(n:ℝ)^k) * (1/(n:ℝ))^(a-k))
      atTop (𝓝 (0:ℝ)) by simpa using h).congr'
    filter_upwards [eventually_ge_atTop 1] with n hn
    have hz : (n:ℝ)≠0 := by exact_mod_cast (by omega : n≠0)
    have ha : a=k+(a-k) := by omega
    conv_rhs => rw [ha,pow_add]
    rw [div_pow,one_pow]
    ring

variable {M : Type*} [NormedAddCommGroup M] [NormedSpace ℝ M]

theorem binomial_apply (D : Module.End ℝ M) (v : M) (n : ℕ) :
    ((D+1)^n) v = ∑ k ∈ range (n+1), (n.choose k:ℝ) • (D^k) v := by
  rw [(Commute.one_right D).add_pow,LinearMap.sum_apply]
  apply sum_congr rfl
  intro k hk
  rw [one_pow,mul_one]
  simp [Module.End.mul_apply,Nat.cast_smul_eq_nsmul ℝ]

theorem pow_tail_zero (D : Module.End ℝ M) (v : M) (a : ℕ)
    (ha : (D^(a+1)) v=0) (k : ℕ) (hk : a < k) : (D^k) v=0 := by
  have he : k=(k-(a+1))+(a+1) := by omega
  conv_lhs => rw [he,pow_add,Module.End.mul_apply,ha,map_zero]

theorem scaledOrbit_limit (D : Module.End ℝ M) (v : M) (a : ℕ)
    (ha : (D^(a+1)) v=0) :
    Tendsto (fun n : ℕ => (1/(n:ℝ)^a) • (((D+1)^n) v)) atTop
      (𝓝 ((1/(a.factorial:ℝ)) • (D^a) v)) := by
  have hlimit : Tendsto (fun n : ℕ => ∑ k ∈ range (a+1),
      ((n.choose k:ℝ)/(n:ℝ)^a) • (D^k) v) atTop
      (𝓝 (∑ k ∈ range (a+1), (if k=a then 1/(a.factorial:ℝ) else 0) • (D^k) v)) := by
    apply tendsto_finset_sum
    intro k hk
    exact (scaledChoose a k (by simpa using hk)).smul tendsto_const_nhds
  have hsum : (∑ k ∈ range (a+1), (if k=a then 1/(a.factorial:ℝ) else 0) • (D^k) v) =
      (1/(a.factorial:ℝ)) • (D^a) v := by
    rw [sum_eq_single a]
    · simp
    · intro k _ hk
      simp [hk]
    · simp
  rw [hsum] at hlimit
  apply hlimit.congr'
  filter_upwards [eventually_ge_atTop a] with n hn
  rw [binomial_apply,Finset.smul_sum]
  have hsubset : range (a+1) ⊆ range (n+1) := range_mono (by omega)
  have hsum' : (∑ k ∈ range (a+1), (1/(n:ℝ)^a) • ((n.choose k:ℝ) • (D^k) v)) =
      ∑ k ∈ range (n+1), (1/(n:ℝ)^a) • ((n.choose k:ℝ) • (D^k) v) := by
    apply sum_subset hsubset
    intro k hk hkn
    have hlt : a < k := by simpa using hkn
    rw [pow_tail_zero D v a ha k hlt,smul_zero,smul_zero]
  rw [← hsum']
  apply sum_congr rfl
  intro k _
  simp [smul_smul,div_eq_mul_inv,mul_comm]

theorem lower_pow_mem (D : Module.End ℝ M) (W : ℕ → Submodule ℝ M)
    (hD : ∀ j v, v ∈ W (j+1) → D v ∈ W j)
    (v : M) (i k : ℕ) (hv : v∈W i) (hk : k ≤ i) : (D^k) v ∈ W (i-k) := by
  induction k with
  | zero => simpa using hv
  | succ k ih =>
    have hki : k ≤ i := by omega
    have hh := ih hki
    have he : i-k = (i-(k+1))+1 := by omega
    rw [he] at hh
    rw [pow_succ',Module.End.mul_apply]
    exact hD _ _ hh

/-- Closed-cone fixed vector for a whole family with one common lowering flag.
    No simultaneous eigenbasis or closure of an orbit cone is assumed. -/
theorem commonFlag_fixed {ι : Type*}
    (A : ι → Module.End ℝ M) (W : ℕ → Submodule ℝ M) (d : ℕ)
    (h0 : W 0=⊥) (hd : W d=⊤)
    (lower : ∀ a j v, v∈W (j+1) → (A a-1) v∈W j)
    (C : Set M) (hc : IsClosed C)
    (scale : ∀ r : ℝ, 0 ≤ r → ∀ v∈C, r • v∈C)
    (invariant : ∀ a v, v∈C → A a v∈C)
    (hC : ∃ v∈C, v≠0) :
    ∃ v∈C, v≠0 ∧ ∀ a, A a v=v := by
  classical
  let P : ℕ → Prop := fun i => ∃ v∈C, v∈W i ∧ v≠0
  have hex : ∃ i, P i := by
    obtain ⟨v,hv,hne⟩ := hC
    exact ⟨d,v,hv,by rw [hd]; trivial,hne⟩
  let i := Nat.find hex
  obtain ⟨v,hv,hvi,hv0⟩ := Nat.find_spec hex
  refine ⟨v,hv,hv0,?_⟩
  intro a
  let D := A a-1
  by_contra hne
  have hDv : D v≠0 := by
    intro hz
    exact hne (sub_eq_zero.mp (show A a v-v=0 from hz))
  have hzero : (D^i) v=0 := by
    have h := lower_pow_mem D W (lower a) v i i hvi le_rfl
    rw [Nat.sub_self,h0,Submodule.mem_bot] at h
    exact h
  let Pz : ℕ → Prop := fun k => (D^k) v=0
  have hX : ∃ k, Pz k := ⟨i,hzero⟩
  let j := Nat.find hX
  have hj : (D^j) v=0 := Nat.find_spec hX
  have hji : j ≤ i := Nat.find_min' hX hzero
  have h0j : 0 < j := by
    by_contra h
    have hh : j=0 := by omega
    rw [hh,pow_zero,Module.End.one_apply] at hj
    exact hv0 hj
  have h1j : 1 < j := by
    by_contra h
    have hh : j=1 := by omega
    rw [hh,pow_one] at hj
    exact hDv hj
  let k := j-1
  have hk1 : 1 ≤ k := by dsimp [k]; omega
  have hkj : k+1=j := by dsimp [k]; omega
  have hklt : k < j := by dsimp [k]; omega
  have hki : k ≤ i := by omega
  have hkn : (D^k) v≠0 := Nat.find_min hX hklt
  have hka : (D^(k+1)) v=0 := hkj ▸ hj
  have hDA : D+1=A a := by dsimp [D]; abel
  have hpowC : ∀ n : ℕ, ((D+1)^n) v∈C := by
    intro n
    rw [hDA]
    induction n with
    | zero => simpa using hv
    | succ n ih => rw [pow_succ',Module.End.mul_apply]; exact invariant a _ ih
  have hlim := scaledOrbit_limit D v k hka
  have hlimC : (1/(k.factorial:ℝ)) • (D^k) v ∈ C :=
    hc.mem_of_tendsto hlim (Eventually.of_forall (fun n => scale _ (by positivity) _ (hpowC n)))
  have hmem : (D^k) v∈W (i-k) := lower_pow_mem D W (lower a) v i k hvi hki
  have hsc : (1/(k.factorial:ℝ)) • (D^k) v∈W (i-k) := (W _).smul_mem _ hmem
  have hne' : (1/(k.factorial:ℝ)) • (D^k) v≠0 := smul_ne_zero (by positivity) hkn
  have hmin : i ≤ i-k := Nat.find_min' hex ⟨_,hlimC,hsc,hne'⟩
  omega

section Averaging
variable {G : Type*} [Group G]

omit [NormedSpace ℝ M] in
theorem cone_sum_mem {α : Type*} (C : Set M) (h0 : (0:M)∈C)
    (hadd : ∀ u∈C, ∀ v∈C, u+v∈C) (s : Finset α) (f : α → M)
    (hf : ∀ x∈s, f x∈C) : (∑ x∈s, f x)∈C := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using h0
  | insert a s ha ih =>
    rw [sum_insert ha]
    exact hadd _ (hf _ (mem_insert_self _ _)) _ (ih (fun x hx => hf _ (mem_insert_of_mem hx)))

theorem finiteQuotient_average (H : Subgroup G) [H.Normal] [Fintype (G ⧸ H)]
    (ρ : G →* Module.End ℝ M) (C : Set M)
    (h0 : (0:M)∈C) (hadd : ∀ u∈C, ∀ v∈C, u+v∈C)
    (pointed : ∀ u∈C, -u∈C → u=0)
    (inv : ∀ g v, v∈C → ρ g v∈C)
    (v : M) (hv : v∈C) (hv0 : v≠0) (hfix : ∀ h∈H, ρ h v=v) :
    ∃ w∈C, w≠0 ∧ ∀ g : G, ρ g w=w := by
  classical
  let π := QuotientGroup.mk' H
  have hes : ∀ q : G ⧸ H, ∃ g, π g=q := QuotientGroup.mk'_surjective H
  choose rep hre using hes
  let f : (G ⧸ H) → M := fun q => ρ (rep q) v
  let w := ∑ q : G ⧸ H, f q
  have hf : ∀ q, f q∈C := fun q => inv _ _ hv
  have hw : w∈C := cone_sum_mem C h0 hadd univ f (fun q _ => hf q)
  have hf1 : f 1=v := by
    have hmem : rep 1∈H := (QuotientGroup.eq_one_iff _).mp (hre 1)
    exact hfix _ hmem
  have hw0 : w≠0 := by
    intro he
    have hsum := sum_erase_add univ f (mem_univ (1:G ⧸ H))
    change (∑ x∈univ.erase (1:G ⧸ H), f x)+f 1=w at hsum
    rw [he,hf1] at hsum
    have hvneg : -v∈C := by
      have hh := cone_sum_mem C h0 hadd (univ.erase (1:G ⧸ H)) f (fun q _ => hf q)
      rwa [show (∑ x∈univ.erase (1:G ⧸ H), f x)=-v from eq_neg_of_add_eq_zero_left hsum] at hh
    exact hv0 (pointed v hv hvneg)
  refine ⟨w,hw,hw0,?_⟩
  intro g
  have he : ∀ q : G ⧸ H, ρ (g*rep q) v=ρ (rep (π g*q)) v := by
    intro q
    let h := (rep (π g*q))⁻¹*(g*rep q)
    have hmem : h∈H := by
      apply (QuotientGroup.eq_one_iff _).mp
      change π h=1
      simp [h,map_mul,map_inv,hre]
    have hfac : rep (π g*q)*h=g*rep q := by dsimp [h]; group
    rw [← hfac,map_mul,Module.End.mul_apply,hfix h hmem]
  change ρ g (∑ q : G ⧸ H, ρ (rep q) v)=∑ q : G ⧸ H, ρ (rep q) v
  rw [map_sum]
  calc
    _ = ∑ q : G ⧸ H, ρ (g*rep q) v := by
      apply sum_congr rfl
      intro q _
      rw [map_mul,Module.End.mul_apply]
    _ = ∑ q : G ⧸ H, ρ (rep (π g*q)) v := sum_congr rfl (fun q _ => he q)
    _ = _ := Equiv.sum_comp (Equiv.mulLeft (π g)) (fun q => ρ (rep q) v)

def OrbitCone (E : G → M →L[ℝ] ℝ) : Set M :=
  {v | ∀ x, 0≤E x v}

omit [Group G] in
theorem orbitCone_closed (E : G → M →L[ℝ] ℝ) : IsClosed (OrbitCone E) := by
  have he : OrbitCone E = ⋂ x, {v : M | 0≤E x v} := by
    ext v
    simp [OrbitCone]
  rw [he]
  exact isClosed_iInter (fun x => isClosed_le continuous_const (E x).continuous)

omit [Group G] in
theorem orbitCone_zero (E : G → M →L[ℝ] ℝ) : (0:M)∈OrbitCone E := by
  intro x
  simp

omit [Group G] in
theorem orbitCone_scale (E : G → M →L[ℝ] ℝ) (r : ℝ) (hr : 0≤r)
    (v : M) (hv : v∈OrbitCone E) : r • v∈OrbitCone E := by
  intro x
  rw [map_smul,smul_eq_mul]
  exact mul_nonneg hr (hv x)

omit [Group G] in
theorem orbitCone_add (E : G → M →L[ℝ] ℝ) (u : M) (hu : u∈OrbitCone E)
    (v : M) (hv : v∈OrbitCone E) : u+v∈OrbitCone E := by
  intro x
  rw [map_add]
  exact add_nonneg (hu x) (hv x)

omit [Group G] in
theorem orbitCone_pointed (E : G → M →L[ℝ] ℝ)
    (sep : ∀ v, (∀ x, E x v=0) → v=0) (v : M)
    (hv : v∈OrbitCone E) (hn : -v∈OrbitCone E) : v=0 := by
  apply sep
  intro x
  have h1 := hv x
  have h2 := hn x
  rw [map_neg] at h2
  linarith

theorem orbitCone_invariant (E : G → M →L[ℝ] ℝ) (ρ : G →* Module.End ℝ M)
    (he : ∀ g x v, E x (ρ g v) = E (g⁻¹*x) v)
    (g : G) (v : M) (hv : v∈OrbitCone E) : ρ g v∈OrbitCone E := by
  intro x
  rw [he]
  exact hv _

/-- Exact closed dual-cone positivity theorem under the source's
    finite quotient, common lowering flag and separating orbit hypotheses. -/
theorem invariantPositive (H : Subgroup G) [H.Normal] [Fintype (G ⧸ H)]
    (ρ : G →* Module.End ℝ M) (E : G → M →L[ℝ] ℝ)
    (he : ∀ g x v, E x (ρ g v) = E (g⁻¹*x) v)
    (sep : ∀ v, (∀ x, E x v=0) → v=0)
    (W : ℕ → Submodule ℝ M) (d : ℕ) (h0 : W 0=⊥) (hd : W d=⊤)
    (lower : ∀ (h : H) j v, v∈W (j+1) → (ρ h.val-1) v∈W j)
    (hC : ∃ v∈OrbitCone E, v≠0) :
    ∃ w : M, w∈OrbitCone E ∧ w≠0 ∧ (∀ g, ρ g w=w) ∧ 0<E 1 w := by
  obtain ⟨v,hv,hv0,hfix⟩ := commonFlag_fixed (fun h : H => ρ h.val) W d h0 hd lower
    (OrbitCone E) (orbitCone_closed E) (orbitCone_scale E)
    (fun h => orbitCone_invariant E ρ he h.val) hC
  obtain ⟨w,hw,hw0,hF⟩ := finiteQuotient_average H ρ (OrbitCone E)
    (orbitCone_zero E) (orbitCone_add E) (orbitCone_pointed E sep)
    (orbitCone_invariant E ρ he) v hv hv0 (fun g hg => hfix ⟨g,hg⟩)
  refine ⟨w,hw,hw0,hF,?_⟩
  have hnonneg := hw 1
  by_contra hn
  have hz : E 1 w=0 := by linarith
  apply hw0
  apply sep
  intro x
  have hh := he x x w
  rw [hF,inv_mul_cancel,hz] at hh
  exact hh

end Averaging
end RelativeCone

namespace RelativeTorsion
variable {G M : Type*} [Group G] [NormedAddCommGroup M] [NormedSpace ℝ M]

def forgetAction (ρ : G →* (M →L[ℝ] M)) : G →* Module.End ℝ M :=
  (ContinuousLinearMap.toLinearMapRingHom.toMonoidHom).comp ρ

def continuousDualAction (ρ : G →* (M →L[ℝ] M)) : G →* Module.End ℝ (M →L[ℝ] ℝ) where
  toFun h :=
    {toFun := fun f => f.comp (ρ h⁻¹)
     map_add' := by intro f d; ext v; rfl
     map_smul' := by intro c f; ext v; rfl}
  map_one' := by
    ext f v
    change f (ρ (1:G)⁻¹ v)=f v
    simp
  map_mul' := by
    intro g h
    ext f v
    change f (ρ (g*h)⁻¹ v)=f (ρ h⁻¹ (ρ g⁻¹ v))
    simp [mul_inv_rev,map_mul,ContinuousLinearMap.mul_apply]

def forgetDual : (M →L[ℝ] ℝ) →ₗ[ℝ] (M →ₗ[ℝ] ℝ) where
  toFun f := f.toLinearMap
  map_add' := by intro f g; rfl
  map_smul' := by intro c f; rfl

noncomputable def continuousFlag (g : G) (p : normalOrbit g →* Multiplicative M) (H : Subgroup G)
    (j : ℕ) : Submodule ℝ (M →L[ℝ] ℝ) :=
  (annihilator (stage g p H j)).comap forgetDual

theorem continuousFlag_lower (g : G) (p : normalOrbit g →* Multiplicative M)
    (ρ : G →* (M →L[ℝ] M)) (H : Subgroup G) [H.Normal]
    (equivariance : ∀ h n, vec p (conjOrbit g h n)=ρ h (vec p n))
    (spanAll : Submodule.span ℝ (Set.range (vec p))=⊤)
    (d : ℕ) (hterm : commSeries H d=⊥) :
    continuousFlag g p H 0=⊥ ∧ continuousFlag g p H (d+1)=⊤ ∧
      ∀ (h : H) j f, f∈continuousFlag g p H (j+1) →
        (continuousDualAction ρ h.val-1) f∈continuousFlag g p H j := by
  have hf := actualDualFlag g p (forgetAction ρ) H equivariance spanAll d hterm
  dsimp at hf
  refine ⟨?_,?_,?_⟩
  · unfold continuousFlag
    rw [hf.1]
    apply le_antisymm _ bot_le
    intro f h
    rw [Submodule.mem_bot]
    ext v
    have he : f.toLinearMap=0 := (Submodule.mem_bot ℝ).mp h
    exact congrFun (congrArg DFunLike.coe he) v
  · unfold continuousFlag
    rw [hf.2.1]
    rfl
  · intro h j f hm
    exact hf.2.2 h j f.toLinearMap hm

/-- Continuous dual realization of the relative torsion positivity argument.
    The amenable positive-functional input and finite-dimensional orbit realization
    are explicit hypotheses; the common lowering flag is derived from commSeries. -/
theorem continuousDual_invariantHom (g : G) (p : normalOrbit g →* Multiplicative M)
    (ρ : G →* (M →L[ℝ] M)) (H : Subgroup G) [H.Normal] [Fintype (G ⧸ H)]
    (equivariance : ∀ h n, vec p (conjOrbit g h n)=ρ h (vec p n))
    (spanOrbit : Submodule.span ℝ (Set.range (fun x : G => ρ x (vec p (origin g))))=⊤)
    (d : ℕ) (hterm : commSeries H d=⊥)
    (positive : ∃ f : M →L[ℝ] ℝ, f≠0 ∧ ∀ x : G, 0≤f (ρ x (vec p (origin g)))) :
    ∃ φ : normalOrbit g →* Multiplicative ℝ, Invariant g φ ∧ φ (origin g)≠1 := by
  let v := vec p (origin g)
  let E := fun x : G => ContinuousLinearMap.apply ℝ ℝ (ρ x v)
  have spanAll : Submodule.span ℝ (Set.range (vec p))=⊤ := by
    apply eq_top_iff.mpr
    rw [← spanOrbit]
    apply Submodule.span_mono
    rintro _ ⟨x,rfl⟩
    exact ⟨conjOrbit g x (origin g),equivariance x (origin g)⟩
  have he : ∀ (a x : G) (f : M →L[ℝ] ℝ),
      E x (continuousDualAction ρ a f)=E (a⁻¹*x) f := by
    intro a x f
    change f (ρ a⁻¹ (ρ x v)) = f (ρ (a⁻¹*x) v)
    rw [map_mul,ContinuousLinearMap.mul_apply]
  have sep : ∀ (f : M →L[ℝ] ℝ), (∀ x, E x f=0) → f=0 := by
    intro f hf
    have hs : Submodule.span ℝ (Set.range (fun x : G => ρ x v)) ≤ f.toLinearMap.ker := by
      apply Submodule.span_le.mpr
      rintro _ ⟨x,rfl⟩
      exact hf x
    change Submodule.span ℝ (Set.range (fun x : G => ρ x (vec p (origin g)))) ≤ _ at hs
    rw [spanOrbit] at hs
    ext y
    exact hs Submodule.mem_top
  obtain ⟨h0,hd,hLower⟩ := continuousFlag_lower g p ρ H equivariance spanAll d hterm
  obtain ⟨f,hf0,hf⟩ := positive
  have hC : ∃ f∈RelativeCone.OrbitCone E, f≠0 := ⟨f,hf,hf0⟩
  obtain ⟨w,_,hw0,hwfix,hwpos⟩ := RelativeCone.invariantPositive H
    (continuousDualAction ρ) E he sep (continuousFlag g p H) (d+1) h0 hd hLower hC
  let φ := (w.toLinearMap.toAddMonoidHom.toMultiplicative).comp p
  refine ⟨φ,?_,?_⟩
  · intro x n
    apply Multiplicative.toAdd.injective
    change w (vec p (conjOrbit g x n))=w (vec p n)
    rw [equivariance]
    have hh := congrFun (congrArg DFunLike.coe (hwfix x⁻¹)) (vec p n)
    change w (ρ (x⁻¹)⁻¹ (vec p n))=w (vec p n) at hh
    simpa using hh
  · intro hh
    have hzero := congrArg Multiplicative.toAdd hh
    change w v=0 at hzero
    change 0<w (ρ 1 v) at hwpos
    rw [map_one,ContinuousLinearMap.one_apply,hzero] at hwpos
    exact (lt_irrefl 0) hwpos


/-- Exact relative torsion equivalence after supplying the source's positive
    functional lemma and the equivariant orbit-spanning vector realization. -/
theorem relativeCriterion_of_model (g : G) (p : normalOrbit g →* Multiplicative M)
    (ρ : G →* (M →L[ℝ] M)) (H : Subgroup G) [H.Normal] [Fintype (G ⧸ H)]
    (equivariance : ∀ h n, vec p (conjOrbit g h n)=ρ h (vec p n))
    (spanOrbit : Submodule.span ℝ (Set.range (fun x : G => ρ x (vec p (origin g))))=⊤)
    (d : ℕ) (hterm : commSeries H d=⊥)
    (positiveOfNotGT : ¬ GT g → ∃ f : M →L[ℝ] ℝ, f≠0 ∧ ∀ x : G, 0≤f (ρ x (vec p (origin g)))) :
    GT g ↔ IsOfFinOrder (QuotientGroup.mk' (relative g) g) := by
  constructor
  · intro h
    exact isOfFinOrder_iff_pow_eq_one.mpr (gt_relative_torsion g h)
  · intro hf
    by_contra h
    exact (relativeTorsion_iff_noInvariant g).mp hf
      (continuousDual_invariantHom g p ρ H equivariance spanOrbit d hterm (positiveOfNotGT h))

end RelativeTorsion

#print axioms RelativeTorsion.g_mem_orbit
#print axioms RelativeTorsion.relative_le_orbit
#print axioms RelativeTorsion.relative_quotient_central
#print axioms RelativeTorsion.relative_le_iff_center
#print axioms RelativeTorsion.relatorCentralization
#print axioms RelativeTorsion.cyclicImage
#print axioms RelativeTorsion.gt_relative_torsion
#print axioms RelativeTorsion.quotient_torsion_iff_finite
#print axioms RelativeTorsion.invHom_relative_kernel
#print axioms RelativeTorsion.finiteOrder_forces_zero
#print axioms RelativeTorsion.infiniteOrder_invariantHom
#print axioms RelativeTorsion.relativeTorsion_iff_noInvariant
#print axioms RelativeTorsion.vec_mul
#print axioms RelativeTorsion.vec_inv
#print axioms RelativeTorsion.vec_one
#print axioms RelativeTorsion.commOrbit_val
#print axioms RelativeTorsion.commOrbit_vec
#print axioms RelativeTorsion.stageLower
#print axioms RelativeTorsion.stageZero
#print axioms RelativeTorsion.annihilator_top
#print axioms RelativeTorsion.annihilator_bot
#print axioms RelativeTorsion.dualLower
#print axioms RelativeTorsion.actualDualFlag
#print axioms RelativeCone.subRatio
#print axioms RelativeCone.descRatio
#print axioms RelativeCone.chooseRatio
#print axioms RelativeCone.scaledChoose
#print axioms RelativeCone.binomial_apply
#print axioms RelativeCone.pow_tail_zero
#print axioms RelativeCone.scaledOrbit_limit
#print axioms RelativeCone.lower_pow_mem
#print axioms RelativeCone.commonFlag_fixed
#print axioms RelativeCone.cone_sum_mem
#print axioms RelativeCone.finiteQuotient_average
#print axioms RelativeCone.orbitCone_closed
#print axioms RelativeCone.orbitCone_zero
#print axioms RelativeCone.orbitCone_scale
#print axioms RelativeCone.orbitCone_add
#print axioms RelativeCone.orbitCone_pointed
#print axioms RelativeCone.orbitCone_invariant
#print axioms RelativeCone.invariantPositive
#print axioms RelativeTorsion.continuousFlag_lower
#print axioms RelativeTorsion.continuousDual_invariantHom
#print axioms RelativeTorsion.relativeCriterion_of_model
