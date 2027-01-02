import QuotientBound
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
open scoped Matrix BigOperators
namespace CGraphRankOne
noncomputable section
variable {ι : Type*} [Fintype ι]
def sumLin : (ι→ℝ) →ₗ[ℝ] ℝ where
  toFun v := ∑ i, v i
  map_add' v w := by simp [Finset.sum_add_distrib]
  map_smul' s v := by simp [Finset.mul_sum]
def J : Matrix ι ι ℝ := fun _ _ => 1
def shift (A : Matrix ι ι ℝ) (s : ℝ) := A+s•J
theorem shift_apply (A : Matrix ι ι ℝ) (s : ℝ) (v : ι→ℝ) (i : ι) :
    (shift A s *ᵥ v) i = (A*ᵥv) i + s*sumLin v := by
  unfold shift J sumLin Matrix.mulVec dotProduct
  simp [add_mul,Finset.sum_add_distrib,Finset.mul_sum]
def K (A : Matrix ι ι ℝ) (s : ℝ) : Submodule ℝ (ι→ℝ) :=
  LinearMap.ker (shift A s).mulVecLin
def C (A : Matrix ι ι ℝ) : Submodule ℝ (ι→ℝ) :=
  LinearMap.ker A.mulVecLin ⊓ LinearMap.ker sumLin
def restrictSum (A : Matrix ι ι ℝ) (s : ℝ) : K A s →ₗ[ℝ] ℝ :=
  sumLin.comp (K A s).subtype
theorem common_iff (A : Matrix ι ι ℝ) (s : ℝ) (v : ι→ℝ) :
    v∈C A ↔ v∈K A s ∧ sumLin v=0 := by
  change A*ᵥv=0 ∧ sumLin v=0 ↔ shift A s*ᵥv=0 ∧ sumLin v=0
  constructor
  · rintro ⟨hA,hs⟩
    refine ⟨?_,hs⟩
    funext i
    rw [shift_apply,hA,hs]
    simp
  · rintro ⟨hA,hs⟩
    refine ⟨?_,hs⟩
    funext i
    have h := congrFun hA i
    rw [shift_apply,hs] at h
    simpa using h
noncomputable def commonEquiv (A : Matrix ι ι ℝ) (s : ℝ) :
    LinearMap.ker (restrictSum A s) ≃ₗ[ℝ] C A where
  toFun v := ⟨v.val.val, (common_iff A s _).mpr ⟨v.val.property,v.property⟩⟩
  invFun v := ⟨⟨v.val,((common_iff A s _).mp v.property).1⟩,
    ((common_iff A s _).mp v.property).2⟩
  left_inv v := by ext; rfl
  right_inv v := by ext; rfl
  map_add' v w := rfl
  map_smul' r v := rfl
def solution (A : Matrix ι ι ℝ) (s : ℝ) (v : ι→ℝ) : Prop :=
  A*ᵥv=(fun _=> -s) ∧ sumLin v=1
def exceptional (A : Matrix ι ι ℝ) (s : ℝ) : Prop := ∃ v, solution A s v
theorem solution_iff_kernel_one (A : Matrix ι ι ℝ) (s : ℝ) (v : ι→ℝ) :
    solution A s v ↔ v∈K A s ∧ sumLin v=1 := by
  unfold solution
  change A*ᵥv=(fun _=> -s) ∧ sumLin v=1 ↔ shift A s*ᵥv=0 ∧ sumLin v=1
  constructor
  · rintro ⟨hA,hs⟩
    refine ⟨?_,hs⟩
    funext i
    rw [shift_apply,hA,hs]
    simp
  · rintro ⟨hA,hs⟩
    refine ⟨?_,hs⟩
    funext i
    have h := congrFun hA i
    rw [shift_apply,hs] at h
    simp at h
    linarith
open Classical in
theorem rank_profile (A : Matrix ι ι ℝ) (s : ℝ) :
    Module.finrank ℝ (K A s) = Module.finrank ℝ (C A) + if exceptional A s then 1 else 0 := by
  classical
  have hr := (restrictSum A s).finrank_range_add_finrank_ker
  rw [(commonEquiv A s).finrank_eq] at hr
  by_cases hs : exceptional A s
  · obtain ⟨v,hv⟩ := hs
    obtain ⟨hk,h1⟩ := (solution_iff_kernel_one A s v).mp hv
    have hsurj : Function.Surjective (restrictSum A s) := by
      intro r
      refine ⟨r • (⟨v,hk⟩ : K A s), ?_⟩
      rw [map_smul]
      change r*sumLin v=r
      rw [h1,mul_one]
    rw [LinearMap.range_eq_top.mpr hsurj,finrank_top,Module.finrank_self] at hr
    have hs' : exceptional A s := ⟨v,hv⟩
    rw [if_pos hs']
    omega
  · have hz : restrictSum A s=0 := by
      ext v
      change sumLin v.val=0
      by_contra hn
      have hker : (sumLin v.val)⁻¹ • v.val∈K A s := (K A s).smul_mem _ v.property
      have hsum : sumLin ((sumLin v.val)⁻¹ • v.val)=1 := by
        rw [map_smul,smul_eq_mul,inv_mul_cancel₀ hn]
      exact hs ⟨_,(solution_iff_kernel_one A s _).mpr ⟨hker,hsum⟩⟩
    rw [hz,LinearMap.range_zero,finrank_bot,zero_add] at hr
    simpa [hs] using hr.symm
theorem symmetric_pair (A : Matrix ι ι ℝ) (hsym : Aᵀ=A) (v w : ι→ℝ) :
    dotProduct v (A*ᵥw)=dotProduct w (A*ᵥv) := by
  rw [Matrix.dotProduct_mulVec]
  have he : v ᵥ* A=A*ᵥv := by
    funext i
    unfold Matrix.vecMul Matrix.mulVec dotProduct
    apply Finset.sum_congr rfl
    intro j hj
    have hh : A j i=A i j := congrArg (fun M : Matrix ι ι ℝ => M i j) hsym
    change v j * A j i = A i j * v j
    rw [hh,mul_comm]
  rw [he,dotProduct_comm]
theorem solution_unique (A : Matrix ι ι ℝ) (hsym : Aᵀ=A) (s t : ℝ) (v w : ι→ℝ)
    (hv : solution A s v) (hw : solution A t w) : s=t := by
  have h := symmetric_pair A hsym v w
  rw [hv.1,hw.1] at h
  simp only [dotProduct,←Finset.sum_mul] at h
  change sumLin v * (-t) = sumLin w * (-s) at h
  rw [hv.2,hw.2] at h
  linarith
theorem ratRetract : ∃ f : ℝ →ₗ[ℚ] ℚ, f 1=1 := by
  obtain ⟨f,_,hf⟩ := LinearMap.exists_extend_of_notMem (0 : (⊥ : Submodule ℚ ℝ) →ₗ[ℚ] ℚ)
    (show (1:ℝ) ∉ (⊥ : Submodule ℚ ℝ) by simp) (1:ℚ)
  exact ⟨f,hf⟩
def realA (A : Matrix ι ι ℚ) : Matrix ι ι ℝ := fun i j => (A i j:ℝ)
theorem rational_solution (A : Matrix ι ι ℚ) (s : ℝ) (v : ι→ℝ)
    (hv : solution (realA A) s v) :
    ∃ t : ℚ, ∃ w : ι→ℝ, solution (realA A) (t:ℝ) w := by
  obtain ⟨f,hf⟩ := ratRetract
  let t : ℚ := f s
  let w : ι→ℝ := fun i => (f (v i):ℝ)
  refine ⟨t,w,?_,?_⟩
  · funext i
    have h := congrArg f (congrFun hv.1 i)
    change f (∑ j, (A i j:ℝ)*v j)=f (-s) at h
    simp_rw [←Rat.smul_def] at h
    rw [map_sum,map_neg] at h
    simp_rw [map_smul,Rat.smul_def] at h
    change (∑ j, (A i j:ℝ)*(f (v j):ℝ))=-(f s:ℝ)
    exact_mod_cast h
  · have h := congrArg f hv.2
    change f (∑ i,v i)=f 1 at h
    rw [map_sum,hf] at h
    change ∑ i,(f (v i):ℝ)=1
    exact_mod_cast h
open Classical in
theorem rational_profile (A : Matrix ι ι ℚ) (hsym : (realA A)ᵀ=realA A) :
    ∃ r : ℕ, (∀ s : ℝ, Module.finrank ℝ (K (realA A) s)=r) ∨
      ∃ t : ℚ, ∀ s : ℝ, Module.finrank ℝ (K (realA A) s)=r+(if s=(t:ℝ) then 1 else 0) := by
  classical
  refine ⟨Module.finrank ℝ (C (realA A)),?_⟩
  by_cases h : ∃ s : ℝ, exceptional (realA A) s
  · obtain ⟨s,v,hv⟩ := h
    obtain ⟨t,w,hw⟩ := rational_solution A s v hv
    refine Or.inr ⟨t,?_⟩
    intro u
    rw [rank_profile]
    have he : exceptional (realA A) u ↔ u=(t:ℝ) := by
      constructor
      · rintro ⟨z,hz⟩
        exact solution_unique _ hsym _ _ z w hz hw
      · intro h'; subst u; exact ⟨w,hw⟩
    simp [he]
  · refine Or.inl fun s => ?_
    rw [rank_profile]
    simp [show ¬exceptional (realA A) s from fun hs => h ⟨s,hs⟩]
end
end CGraphRankOne

namespace CGraphProfile
open CGraphSeq CGraphTrace CGraphQuotient CGraphRankOne
noncomputable section
def rh (i : ℕ) : ℚ := if i%2=0 then 0 else 1
def rbase (k : ℕ) (a b : ℕ→ℕ) (x : ℤ) : Matrix (Fin (2*k)) (Fin (2*k)) ℚ :=
  fun i j => if i=j then rh i.val+((z k a b i.val:ℚ)-(x:ℚ))/(α a b i.val:ℚ)
    else rh (max i.val j.val)
theorem real_rbase_shift (k : ℕ) (a b : ℕ→ℕ) (x : ℤ) (s : ℝ) :
    shift (realA (rbase k a b x)) s = semi (d k a b (x:ℝ) s) (g s) := by
  ext i j
  by_cases he : i=j
  · subst j
    simp [shift,realA,rbase,rh,J,semi,d,g,h]
    split <;> simp <;> ring
  · simp [shift,realA,rbase,rh,J,semi,g,h,he]
    split <;> simp
theorem real_rbase_sym (k : ℕ) (a b : ℕ→ℕ) (x : ℤ) :
    (realA (rbase k a b x))ᵀ=realA (rbase k a b x) := by
  ext i j
  by_cases he : i=j
  · subst j; simp [realA,rbase]
  · simp [realA,rbase,Matrix.transpose_apply,he,Ne.symm he,max_comm]
theorem profile_quotient (k : ℕ) (a b : ℕ→ℕ)
    (ha : ∀ p<k,0<a p) (hb : ∀ p<k,0<b p) (x : ℤ) :
    ∃ r : ℕ, (∀ s : ℝ, nullity (quotient k a b s-(x:ℝ)•1)=r) ∨
      ∃ t : ℚ, ∀ s : ℝ, nullity (quotient k a b s-(x:ℝ)•1)=r+(if s=(t:ℝ) then 1 else 0) := by
  obtain ⟨r,hr⟩ := rational_profile (rbase k a b x) (real_rbase_sym k a b x)
  refine ⟨r,?_⟩
  have he (s : ℝ) : nullity (quotient k a b s-(x:ℝ)•1)=Module.finrank ℝ (K (realA (rbase k a b x)) s) := by
    rw [quotient_nullity_eq k a b ha hb (x:ℝ) s,←real_rbase_shift]
    rfl
  rcases hr with hr|⟨t,hr⟩
  · exact Or.inl fun s => (he s).trans (hr s)
  · exact Or.inr ⟨t,fun s=>(he s).trans (hr s)⟩
end
end CGraphProfile

#print axioms CGraphRankOne.shift_apply
#print axioms CGraphRankOne.common_iff
#print axioms CGraphRankOne.solution_iff_kernel_one
#print axioms CGraphRankOne.rank_profile
#print axioms CGraphRankOne.symmetric_pair
#print axioms CGraphRankOne.solution_unique
#print axioms CGraphRankOne.ratRetract
#print axioms CGraphRankOne.rational_solution
#print axioms CGraphRankOne.rational_profile
#print axioms CGraphProfile.real_rbase_shift
#print axioms CGraphProfile.real_rbase_sym
#print axioms CGraphProfile.profile_quotient
