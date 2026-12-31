import HoroEmbedding
noncomputable section
namespace MegreCounterexample
open Topology Filter Set
open scoped BigOperators

def evalPair (v:M→ℝ) (p:Two) : ℝ := v (some (twoWord p))
def L (v:M→ℝ) : ℝ := signedSum (evalPair v)

def C : Set (M→ℝ) := closure (convexHull ℝ (Set.range horo))

lemma L_add (u v:M→ℝ) : L (u+v)=L u+L v := by
  unfold L signedSum evalPair
  simp only [Pi.add_apply,Finset.sum_add_distrib]
  ring
lemma L_smul (a:ℝ) (v:M→ℝ) : L (a•v)=a*L v := by
  unfold L signedSum evalPair
  simp only [Pi.smul_apply,smul_eq_mul,←Finset.mul_sum]
  ring
lemma L_combo (a b:ℝ) (u v:M→ℝ) : L (a•u+b•v)=a*L u+b*L v := by rw [L_add,L_smul,L_smul]
lemma L_continuous : Continuous L := by
  unfold L signedSum evalPair
  have hA : Continuous (fun v:M→ℝ=>∑ i:Fin 6,v (some (twoWord (A i)))) := continuous_finset_sum _ (fun i _=>continuous_apply (some (twoWord (A i))))
  have hB : Continuous (fun v:M→ℝ=>∑ i:Fin 6,v (some (twoWord (B i)))) := continuous_finset_sum _ (fun i _=>continuous_apply (some (twoWord (B i))))
  exact hA.sub hB
#print axioms L_continuous

lemma L_horo_none : L (horo none)=0 := by
  simp [L,signedSum,evalPair,horo_none_some]
lemma L_horo_some (g:G) : L (horo (some g))=signedDist g := by
  unfold L signedSum evalPair horo signedDist
  change (∑ i:Fin 6,(groupDist g (twoWord (A i))-2))-(∑ i:Fin 6,(groupDist g (twoWord (B i))-2))=_
  unfold signedSum
  simp [Finset.sum_sub_distrib]
lemma L_horo_some_positive (g:G) : 1≤L (horo (some g)) := by rw [L_horo_some]; exact signedDist_positive g
#print axioms L_horo_some_positive

lemma horo_coordinate_range (x y:M) : -2≤horo x y ∧ horo x y≤2 := by
  have hh:=horo_abs_bound x y
  rw [abs_le] at hh
  have hb:dist y none≤2:=(metric_bounds _ _).2
  constructor <;> linarith

-- Closed convex set encoding a uniform finite functional gap.
def S : Set (M→ℝ) := {v | ∀ y:M, v y-horo none y≤4*L v ∧ horo none y-v y≤4*L v}

lemma horo_mem_S (x:M) : horo x∈S := by
  intro y
  cases x with
  | none => rw [L_horo_none]; constructor <;> linarith
  | some g =>
    have h1:=horo_coordinate_range (some g) y
    have h2:=horo_coordinate_range none y
    have hL:=L_horo_some_positive g
    constructor <;> linarith

lemma S_closed : IsClosed S := by
  have h:S = (⋂ y:M, {v:M→ℝ | v y-horo none y≤4*L v} ∩ {v:M→ℝ | horo none y-v y≤4*L v}) := by
    ext v; simp [S]
  rw [h]
  apply isClosed_iInter
  intro y
  exact (isClosed_le ((continuous_apply y).sub continuous_const) (continuous_const.mul L_continuous)).inter
    (isClosed_le (continuous_const.sub (continuous_apply y)) (continuous_const.mul L_continuous))
#print axioms S_closed

lemma S_convex : Convex ℝ S := by
  intro u hu v hv a b ha hb hab y
  have h1:=hu y
  have h2:=hv y
  rw [L_combo]
  change a*u y+b*v y-horo none y≤4*(a*L u+b*L v) ∧ horo none y-(a*u y+b*v y)≤4*(a*L u+b*L v)
  have hxy1:=mul_le_mul_of_nonneg_left h1.1 ha
  have hxy2:=mul_le_mul_of_nonneg_left h2.1 hb
  have hxy3:=mul_le_mul_of_nonneg_left h1.2 ha
  have hxy4:=mul_le_mul_of_nonneg_left h2.2 hb
  have he:=congrArg (fun t:ℝ=>t*horo none y) hab
  constructor <;> nlinarith
#print axioms S_convex

theorem C_subset_S : C⊆S := closure_minimal (convexHull_min (by rintro _ ⟨x,rfl⟩; exact horo_mem_S x) S_convex) S_closed
#print axioms C_subset_S

-- Actual induced action on the coordinate function space (contragredient).
instance : MulAction G (M→ℝ) where
  smul g v := fun x=>v (g⁻¹•x)
  one_smul v := by ext x; change v ((1:G)⁻¹•x)=v x; simp
  mul_smul g h v := by ext x; change v ((g*h)⁻¹•x)=v (h⁻¹•(g⁻¹•x)); simp [mul_smul]
lemma func_smul_apply (g:G) (v:M→ℝ) (x:M) : (g•v) x=v (g⁻¹•x) := rfl

def Fixed (v:M→ℝ) : Prop := ∀ g:G,g•v=v
lemma fixed_constant_group (v:M→ℝ) (hv:Fixed v) (a b:G) : v (some a)=v (some b) := by
  have h:=congrFun (hv (a*b⁻¹)) (some a:M)
  change v ((a*b⁻¹)⁻¹•(some a:M))=v (some a) at h
  rw [smul_some,show (a*b⁻¹)⁻¹*a=b by simp [mul_assoc]] at h
  exact h.symm
lemma fixed_L_zero (v:M→ℝ) (hv:Fixed v) : L v=0 := by
  have hconst:∀ x:G,v (some x)=v (some (1:G)) := fun x=>fixed_constant_group v hv x 1
  simp [L,signedSum,evalPair,hconst]
#print axioms fixed_L_zero

lemma horo_none_fixed : Fixed (horo none) := by
  intro g
  funext x
  rw [func_smul_apply]
  cases x with
  | none => rw [smul_none]
  | some h => rw [smul_some,horo_none_some,horo_none_some]
lemma horo_none_mem_C : horo none∈C := subset_closure (subset_convexHull ℝ _ ⟨none,rfl⟩)

theorem fixed_locus_exact : {v | v∈C ∧ Fixed v}={horo none} := by
  ext v
  constructor
  · rintro ⟨hv,hf⟩
    have hL:=fixed_L_zero v hf
    have hS:=C_subset_S hv
    apply Set.mem_singleton_iff.mpr
    funext y
    have hh:=hS y
    rw [hL] at hh
    linarith
  · intro h
    rw [Set.mem_singleton_iff] at h
    subst v
    exact ⟨horo_none_mem_C,horo_none_fixed⟩
#print axioms fixed_locus_exact

theorem no_boundary_fixed : ¬∃ v:M→ℝ,v∈C\Set.range horo ∧ Fixed v := by
  rintro ⟨v,hv,hf⟩
  have hm:v∈({v|v∈C ∧ Fixed v}:Set (M→ℝ)):=⟨hv.1,hf⟩
  rw [fixed_locus_exact,Set.mem_singleton_iff] at hm
  exact hv.2 ⟨none,hm.symm⟩
#print axioms no_boundary_fixed
end MegreCounterexample
