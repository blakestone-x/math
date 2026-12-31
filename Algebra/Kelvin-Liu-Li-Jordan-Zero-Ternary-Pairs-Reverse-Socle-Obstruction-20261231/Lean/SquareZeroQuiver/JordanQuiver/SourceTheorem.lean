import JordanQuiver.Derivation
namespace JordanQuiver
noncomputable section
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {K V E : Type*} [Field K] {src dst : E→V}
local notation "R" => Q K src dst
variable [DecidableEq V] [DecidableEq E] [Fintype V] [Fintype E]

def normL (δ : Lin K R) : Lin K R := δ-LinearMap.mulLeft K (δ 1)

theorem norm_pair_eq (δ τ : Lin K R) (hz : JZero δ τ) (hl : ∀ e,src e≠dst e) (h2 : (2:K)≠0) :
    normL δ=normS δ τ+(2:K)⁻¹ • inner (τ 1) := by
  apply LinearMap.ext
  intro x
  have he := normalized_equal δ τ hz hl h2 x
  apply two_cancel h2
  simp only [normL,normS,LinearMap.sub_apply,LinearMap.add_apply,LinearMap.smul_apply,
    LinearMap.mulLeft_apply,inner_apply,Smap,smul_add,smul_sub,smul_smul,mul_inv_cancel₀ h2,
    one_smul,← smul_mul_assoc]
  apply extQ
  · intro v
    have hh := congrArg (fun z:R=>d z v) he
    simp at hh ⊢
    linear_combination hh
  · intro e
    have hh := congrArg (fun z:R=>a z e) he
    simp at hh ⊢
    linear_combination hh

def AssocExtension (δ τ : Lin K R) : Prop :=
  ∃ γ : Lin K R, ∀ x y : R,γ (x*y)=δ x*y+x*τ y

theorem assoc_extension_exists (δ τ : Lin K R) (hz : JZero δ τ)
    (hl : ∀ e,src e≠dst e) (h2 : (2:K)≠0) (hn : NoReverse src dst) :
    AssocExtension δ τ := by
  let L := normL δ
  have hS := jder_der_no_reverse (normS δ τ) (normS_JDer δ τ hz hl h2) h2 hl hn
  have hL : Der L := by
    dsimp [L]; rw [norm_pair_eq δ τ hz hl h2]
    exact Der_add _ _ hS (Der_smul _ (inner_der _) _)
  let γ := L+LinearMap.mulLeft K (δ 1)+LinearMap.mulRight K (τ 1)
  refine ⟨γ,?_⟩
  intro x y
  have hd : δ x=L x+δ 1*x := by simp [L,normL]
  have ht : τ y=L y+y*τ 1 := by
    have he := normalized_equal δ τ hz hl h2 y
    change L y=τ y-y*τ 1 at he
    rw [he]; abel
  change L (x*y)+δ 1*(x*y)+(x*y)*τ 1=δ x*y+x*τ y
  rw [hL x y,hd,ht]; noncomm_ring

/-- Map the coefficient on one arrow to its reverse arrow and kill all
other arrows and diagonal scalars. -/
def reverseMap (e f : E) : Lin K R where
  toFun x := a x e • arrow f
  map_add' := by intro x y; simp [add_smul]
  map_smul' := by intro c x; simp [smul_smul]

@[simp] theorem reverseMap_apply (e f : E) (x:R) :
    reverseMap e f x=a x e • arrow f := rfl

theorem reverseMap_anti (e f : E) (h1:src e=dst f) (h2:dst e=src f) (x y:R) :
    reverseMap e f (x*y)=reverseMap e f y*x+y*reverseMap e f x := by
  apply extQ
  · intro v; simp
  · intro g
    by_cases hg:g=f
    · subst g; simp [← h1,← h2]; ring
    · simp [hg]

theorem reverseMap_JZero (e f : E) (h1:src e=dst f) (h2:dst e=src f) :
    JZero (reverseMap (K:=K) (src:=src) (dst:=dst) e f) (reverseMap e f) := by
  intro x y hz
  have hJ : reverseMap e f (jord x y)=Bmap (reverseMap e f) (reverseMap e f) x y := by
    rw [Bmap_apply]
    unfold jord
    rw [map_add,reverseMap_anti e f h1 h2 x y,reverseMap_anti e f h1 h2 y x]
    abel
  rw [hz,map_zero] at hJ
  exact hJ.symm

theorem reverseMap_not_extension (e f : E) (hl : ∀ e,src e≠dst e)
    (_h1:src e=dst f) (h2:dst e=src f) :
    ¬AssocExtension (reverseMap (K:=K) (src:=src) (dst:=dst) e f) (reverseMap e f) := by
  rintro ⟨γ,hγ⟩
  have hunit : reverseMap e f (1:R)=0 := by simp
  have hG : γ=reverseMap e f := by
    apply LinearMap.ext
    intro x
    simpa [hunit] using hγ x 1
  have he := hγ (idemp (src e)) (arrow e)
  rw [hG,idemp_arrow,if_pos rfl] at he
  have hne : src f≠src e := by rw [← h2]; exact Ne.symm (hl e)
  simp [idemp_arrow,hne] at he
  have hh := congrArg (fun z:R=>a z f) he
  simp at hh

/-- Exact source radical-square-zero quiver corollary, all finite vertex and
arrow types, all fields of characteristic unequal to two.
Both directions concern actual linear Jordan-zero pairs and associative
ternary extension maps on the genuine unital square-zero quiver algebra. -/
theorem universal_extension_iff_no_reverse (hl : ∀ e:E,src e≠dst e) (h2 : (2:K)≠0) :
    (∀ δ τ : Lin K R,JZero δ τ → AssocExtension δ τ) ↔ NoReverse src dst := by
  constructor
  · intro H e f h
    exact reverseMap_not_extension (K:=K) e f hl h.1 h.2
      (H (reverseMap e f) (reverseMap e f) (reverseMap_JZero e f h.1 h.2))
  · intro hn δ τ hz
    exact assoc_extension_exists δ τ hz hl h2 hn

/-- Source normalized Jordan product, equivalent to the unnormalized one in
characteristic not two. -/
def star (x y : R) : R := (2:K)⁻¹ • jord x y

def SourceZero (δ τ : Lin K R) : Prop :=
  ∀ x y : R, star x y=0 → star (δ x) y+star x (τ y)=0

def SourceExtension (δ τ : Lin K R) : Prop :=
  ∃ γ : R→R, ∀ x y : R, γ (x*y)=δ x*y+x*τ y

theorem star_zero_iff (h2 : (2:K)≠0) (x y : R) : star x y=0 ↔ jord x y=0 := by
  unfold star
  rw [smul_eq_zero_iff_right (inv_ne_zero h2)]

theorem sourceZero_iff (δ τ : Lin K R) (h2 : (2:K)≠0) :
    SourceZero δ τ ↔ JZero δ τ := by
  constructor
  · intro h x y hz
    have h' := h x y ((star_zero_iff h2 _ _).mpr hz)
    unfold star at h'
    rw [← smul_add,smul_eq_zero_iff_right (inv_ne_zero h2)] at h'
    exact h'
  · intro h x y hz
    have hh := h x y ((star_zero_iff h2 _ _).mp hz)
    unfold star
    rw [← smul_add]
    change (2:K)⁻¹ • Bmap δ τ x y=0
    rw [hh,smul_zero]

theorem sourceExtension_iff (δ τ : Lin K R) : SourceExtension δ τ ↔ AssocExtension δ τ := by
  constructor
  · rintro ⟨γ,hγ⟩
    let γL := δ+LinearMap.mulRight K (τ 1)
    have he (a : R) : γ a=γL a := by simpa [γL] using hγ a 1
    exact ⟨γL,fun x y => (he (x*y)).symm.trans (hγ x y)⟩
  · rintro ⟨γ,hγ⟩; exact ⟨γ,hγ⟩

theorem source_universal_extension_iff (hl : ∀ e:E,src e≠dst e) (h2 : (2:K)≠0) :
    (∀ δ τ : Lin K R,SourceZero δ τ → SourceExtension δ τ) ↔ NoReverse src dst := by
  rw [← universal_extension_iff_no_reverse hl h2]
  constructor
  · intro H δ τ hz
    exact (sourceExtension_iff δ τ).mp (H δ τ ((sourceZero_iff δ τ h2).mpr hz))
  · intro H δ τ hz
    exact (sourceExtension_iff δ τ).mpr (H δ τ ((sourceZero_iff δ τ h2).mp hz))


end
end JordanQuiver

#print axioms JordanQuiver.norm_pair_eq
#print axioms JordanQuiver.assoc_extension_exists
#print axioms JordanQuiver.reverseMap_apply
#print axioms JordanQuiver.reverseMap_anti
#print axioms JordanQuiver.reverseMap_JZero
#print axioms JordanQuiver.reverseMap_not_extension
#print axioms JordanQuiver.universal_extension_iff_no_reverse
#print axioms JordanQuiver.star_zero_iff
#print axioms JordanQuiver.sourceZero_iff
#print axioms JordanQuiver.sourceExtension_iff
#print axioms JordanQuiver.source_universal_extension_iff
