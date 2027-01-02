import FinalGeneric
import Mathlib.Analysis.LocallyConvex.Separation
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Convex.Topology
noncomputable section

namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {V : Type*} [AddCommGroup V] [Module ℝ V]
variable {ι : Type*} [Fintype ι]

def zonotopeMap (a : ι→V) : (ι→ℝ)→ₗ[ℝ]V where
  toFun r:=∑ j,r j • a j
  map_add' r s:=by simp [add_smul,Finset.sum_add_distrib]
  map_smul' c r:=by simp [Finset.smul_sum,smul_smul]

def zonotope (a : ι→V) (w : ι→ℝ) : Set V :=
  zonotopeMap a '' Set.pi Set.univ (fun j=>Set.Icc (-w j) (w j))

theorem zonotope_mem_iff (a : ι→V) (w : ι→ℝ) (x : V) :
    x∈zonotope a w ↔ ∃ r : ι→ℝ,(∀ j,|r j|≤w j) ∧ ∑ j,r j • a j=x := by
  unfold zonotope
  constructor
  · rintro ⟨r,hr,hx⟩
    refine ⟨r,fun j=>?_,hx⟩
    exact abs_le.mpr (hr j (Set.mem_univ j))
  · rintro ⟨r,hr,hx⟩
    exact ⟨r,fun j _=>abs_le.mp (hr j),hx⟩

theorem zonotope_support_upper (a : ι→V) (w : ι→ℝ) (f : Module.Dual ℝ V)
    (x : V) (hx:x∈zonotope a w) : f x≤supportSum a w f := by
  obtain ⟨r,hr,rfl⟩:=(zonotope_mem_iff a w x).mp hx
  rw [map_sum, supportSum]
  apply Finset.sum_le_sum
  intro j _
  rw [LinearMap.map_smul,smul_eq_mul]
  calc
    r j*f (a j)≤|r j*f (a j)|:=le_abs_self _
    _ = |r j| * |f (a j)|:=abs_mul _ _
    _ ≤ _:=mul_le_mul_of_nonneg_right (hr j) (abs_nonneg _)

theorem zonotope_support_attained (a : ι→V) (w : ι→ℝ) (hw:∀j,0≤w j)
    (f : Module.Dual ℝ V) :
    ∃ x∈zonotope a w, f x=supportSum a w f := by
  let r : ι→ℝ:=fun j=>if 0≤f (a j) then w j else -w j
  have hr (j : ι) : |r j|≤w j := by
    unfold r
    split <;> simp [abs_of_nonneg (hw j)]
  refine ⟨∑ j,r j • a j,(zonotope_mem_iff _ _ _).mpr ⟨r,hr,rfl⟩,?_⟩
  rw [map_sum,supportSum]
  apply Finset.sum_congr rfl
  intro j _
  rw [LinearMap.map_smul,smul_eq_mul]
  unfold r
  split
  · rename_i h
    simp [abs_of_nonneg h]
  · rename_i h
    rw [abs_of_nonpos (le_of_not_ge h)]
    ring

theorem zonotope_convex (a : ι→V) (w : ι→ℝ) : Convex ℝ (zonotope a w) := by
  unfold zonotope
  exact (convex_pi (fun _ _=>convex_Icc _ _)).linear_image (zonotopeMap a)

theorem zonotope_linear_image {W : Type*} [AddCommGroup W] [Module ℝ W]
    (a : ι→V) (w : ι→ℝ) (p : V→ₗ[ℝ]W) :
    p '' zonotope a w=zonotope (fun j=>p (a j)) w := by
  ext y
  constructor
  · rintro ⟨x,hx,rfl⟩
    obtain ⟨r,hr,rfl⟩:=(zonotope_mem_iff _ _ _).mp hx
    refine (zonotope_mem_iff _ _ _).mpr ⟨r,hr,?_⟩
    simp [map_sum]
  · intro hy
    obtain ⟨r,hr,rfl⟩:=(zonotope_mem_iff _ _ _).mp hy
    refine ⟨∑ j,r j • a j,(zonotope_mem_iff _ _ _).mpr ⟨r,hr,rfl⟩,?_⟩
    simp [map_sum]

section Normed
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {κ : Type*} [Fintype κ]

theorem zonotope_compact (a : ι→E) (w : ι→ℝ) : IsCompact (zonotope a w) := by
  unfold zonotope
  exact (isCompact_univ_pi (fun _=>isCompact_Icc)).image (zonotopeMap a).continuous_of_finiteDimensional

theorem zonotope_eq_iff_support (a : ι→E) (b : κ→E) (w : ι→ℝ) (s : κ→ℝ)
    (hw:∀j,0≤w j) (hs:∀k,0≤s k) :
    zonotope a w=zonotope b s ↔ ∀f : Module.Dual ℝ E,supportSum a w f=supportSum b s f := by
  constructor
  · intro he f
    obtain ⟨x,hx,hfx⟩:=zonotope_support_attained a w hw f
    obtain ⟨y,hy,hfy⟩:=zonotope_support_attained b s hs f
    have h1:=zonotope_support_upper b s f x (he ▸ hx)
    have h2:=zonotope_support_upper a w f y (he.symm ▸ hy)
    linarith
  · intro he
    apply Set.Subset.antisymm
    · intro x hx
      by_contra hnot
      obtain ⟨f,t,hf,hfx⟩:=geometric_hahn_banach_closed_point (zonotope_convex b s) (zonotope_compact b s).isClosed hnot
      obtain ⟨y,hy,hfy⟩:=zonotope_support_attained b s hs f.toLinearMap
      have hbound:=zonotope_support_upper a w f.toLinearMap x hx
      have hh:=he f.toLinearMap
      change f x≤supportSum a w f.toLinearMap at hbound
      change f y=supportSum b s f.toLinearMap at hfy
      linarith [hf y hy]
    · intro x hx
      by_contra hnot
      obtain ⟨f,t,hf,hfx⟩:=geometric_hahn_banach_closed_point (zonotope_convex a w) (zonotope_compact a w).isClosed hnot
      obtain ⟨y,hy,hfy⟩:=zonotope_support_attained a w hw f.toLinearMap
      have hbound:=zonotope_support_upper b s f.toLinearMap x hx
      have hh:=he f.toLinearMap
      change f x≤supportSum b s f.toLinearMap at hbound
      change f y=supportSum a w f.toLinearMap at hfy
      linarith [hf y hy]

theorem projection_equality_iff {V : Type*} [AddCommGroup V] [Module ℝ V]
    (a : ι→V) (b : κ→V) (w : ι→ℝ) (s : κ→ℝ) (hw:∀j,0≤w j) (hs:∀k,0≤s k)
    (a₀ : V) (p : V→ₗ[ℝ]E) (hp:LinearMap.ker p=line a₀) :
    p '' zonotope a w=p '' zonotope b s ↔
    ∀f : Module.Dual ℝ V,f a₀=0→supportSum a w f=supportSum b s f := by
  constructor
  · intro he f hf
    obtain ⟨x,hx,hfx⟩:=zonotope_support_attained a w hw f
    obtain ⟨y,hy,hfy⟩:=zonotope_support_attained b s hs f
    have hfa (u v : V) (h:p u=p v) : f u=f v := by
      have hker : u-v∈LinearMap.ker p := by simp [h]
      rw [hp] at hker
      have hz:=annihilator_zero_on_line _ _ f hf hker
      rw [LinearMap.map_sub] at hz
      exact sub_eq_zero.mp hz
    have hx' : p x∈p '' zonotope b s:=he ▸ Set.mem_image_of_mem p hx
    obtain ⟨x',hx',hxx⟩:=hx'
    have hy' : p y∈p '' zonotope a w:=he.symm ▸ Set.mem_image_of_mem p hy
    obtain ⟨y',hy',hyy⟩:=hy'
    have h1:=zonotope_support_upper b s f x' hx'
    have h2:=zonotope_support_upper a w f y' hy'
    rw [hfa _ _ hxx] at h1
    rw [hfa _ _ hyy] at h2
    linarith
  · intro he
    rw [zonotope_linear_image,zonotope_linear_image]
    apply (zonotope_eq_iff_support _ _ w s hw hs).mpr
    intro f
    have hzero : p a₀=0 := by
      have hm : a₀∈LinearMap.ker p:=hp.symm ▸ Submodule.mem_span_singleton_self a₀
      exact hm
    exact he (f.comp p) (by simp [hzero])

end Normed
end ZCap

#print axioms ZCap.zonotopeMap
#print axioms ZCap.zonotope
#print axioms ZCap.zonotope_mem_iff
#print axioms ZCap.zonotope_support_upper
#print axioms ZCap.zonotope_support_attained
#print axioms ZCap.zonotope_convex
#print axioms ZCap.zonotope_linear_image
#print axioms ZCap.zonotope_compact
#print axioms ZCap.zonotope_eq_iff_support
#print axioms ZCap.projection_equality_iff
