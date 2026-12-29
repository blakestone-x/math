import FamilyConnected
import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Analysis.InnerProductSpace.PiL2
namespace WalkFiber
open scoped InnerProductSpace
open Module.End

section Generic
variable {E:Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

noncomputable def krylovSpan (T:E→ₗ[ℝ] E) (v:E):Submodule ℝ E:=
  Submodule.span ℝ (Set.range (fun n:ℕ=>(T^n) v))

omit [FiniteDimensional ℝ E] in theorem krylov_invariant (T:E→ₗ[ℝ] E) (v:E) :
    ∀ x∈krylovSpan T v,T x∈krylovSpan T v:=by
  intro x hx
  unfold krylovSpan at *
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨n,rfl⟩:=hx
    exact Submodule.subset_span ⟨n+1,by dsimp; rw [pow_succ',Module.End.mul_apply]⟩
  | zero => simp
  | add x y hx hy ihx ihy=>rw [map_add]; exact Submodule.add_mem _ ihx ihy
  | smul a x hx ih=>rw [map_smul]; exact Submodule.smul_mem _ _ ih

theorem symmetric_cyclic (T:E→ₗ[ℝ] E) (v:E) (hT:T.IsSymmetric)
    (h:∀ a:ℝ,∀ x:E,T x=a • x→⟪v,x⟫_ℝ=0→x=0):
    krylovSpan T v=⊤:=by
  let S:=krylovSpan T v
  have hi:∀ x∈Sᗮ,T x∈Sᗮ:=by
    intro x hx
    rw [Submodule.mem_orthogonal] at hx ⊢
    intro y hy
    rw [←hT y x]
    exact hx (T y) (krylov_invariant T v y hy)
  let R:=T.restrict hi
  have hR:R.IsSymmetric:=hT.restrict_invariant hi
  have hno:∀ a:ℝ,Module.End.eigenspace R a=⊥:=by
    intro a
    apply (Submodule.eq_bot_iff _).mpr
    intro y hy
    apply Subtype.ext
    have he: R y=a • y:=(Module.End.mem_eigenspace_iff.mp hy)
    have he':T y.val=a • y.val:=congrArg Subtype.val he
    have hv:v∈S:=Submodule.subset_span ⟨0,by simp⟩
    exact h a y.val he' (Submodule.inner_right_of_mem_orthogonal hv y.property)
  haveI:=hR.subsingleton_of_no_eigenvalue_finiteDimensional hno
  exact Submodule.orthogonal_eq_bot_iff.mp Submodule.eq_bot_of_subsingleton

end Generic
end WalkFiber

#print axioms WalkFiber.krylov_invariant
#print axioms WalkFiber.symmetric_cyclic
