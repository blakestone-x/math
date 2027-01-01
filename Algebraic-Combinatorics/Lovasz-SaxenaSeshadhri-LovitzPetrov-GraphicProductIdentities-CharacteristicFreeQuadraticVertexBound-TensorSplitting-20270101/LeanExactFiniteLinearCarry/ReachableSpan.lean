import BoundedDP

namespace GraphicCarry
open Classical
variable {K W Z:Type*} [Field K] [AddCommGroup W] [Module K W]
def reachable (M:ℕ→Z→W→ₗ[K] W) (u:W) : ℕ→Set W
  | 0=>{u}
  | n+1=>⋃ z, M n z '' reachable M u n
def reachableSpan (M:ℕ→Z→W→ₗ[K] W) (u:W) : ℕ→Submodule K W
  | 0=>Submodule.span K {u}
  | n+1=>⨆ z, (reachableSpan M u n).map (M n z)
theorem reachableSpan_exact (M:ℕ→Z→W→ₗ[K] W) (u:W) (n:ℕ) :
    reachableSpan M u n=Submodule.span K (reachable M u n) := by
  induction n with
  | zero=>rfl
  | succ n ih=>
    simp only [reachableSpan,reachable,ih,Submodule.map_span,Submodule.span_iUnion]
theorem all_reachable_zero_iff (M:ℕ→Z→W→ₗ[K] W) (u:W) (n:ℕ) (v:W→ₗ[K] K) :
    (∀ w∈reachable M u n,v w=0) ↔ reachableSpan M u n≤LinearMap.ker v := by
  rw [reachableSpan_exact,Submodule.span_le]
  rfl
theorem reachableSpan_step_from_generators (M:ℕ→Z→W→ₗ[K] W) (u:W) (n:ℕ) (B:Set W)
    (hB:Submodule.span K B=reachableSpan M u n) :
    reachableSpan M u (n+1)=Submodule.span K (⋃ z, M n z '' B) := by
  rw [reachableSpan,←hB,Submodule.span_iUnion]
  simp_rw [Submodule.map_span]
end GraphicCarry

#print axioms GraphicCarry.reachable
#print axioms GraphicCarry.reachableSpan
#print axioms GraphicCarry.reachableSpan_exact
#print axioms GraphicCarry.all_reachable_zero_iff
#print axioms GraphicCarry.reachableSpan_step_from_generators
