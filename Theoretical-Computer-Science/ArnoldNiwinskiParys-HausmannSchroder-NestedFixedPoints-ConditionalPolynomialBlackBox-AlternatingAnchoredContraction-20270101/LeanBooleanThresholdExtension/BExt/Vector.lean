import BExt.Finite
namespace BExt
noncomputable section
open Classical
variable {I J : Type*} [Fintype I]
def extVec (f : Finset I→J→Bool) (x : I→ℝ) (j : J) : ℝ := extension (fun S=>f S j) x
def VecMonotone (f : Finset I→J→Bool) : Prop := ∀ j,IsMonotone (fun S=>f S j)
theorem extVec_box (f : Finset I→J→Bool) {x : I→ℝ} (hx : Box x) : Box (extVec f x) :=
  fun j=>extension_bounds (fun S=>f S j) hx
theorem extVec_mono {f : Finset I→J→Bool} (hf : VecMonotone f) {x y : I→ℝ}
    (hx : Box x) (hy : Box y) (h : ∀ i,x i≤y i) : ∀ j,extVec f x j≤extVec f y j :=
  fun j=>extension_mono (hf j) hx hy h
theorem extVec_nonexpansive {f : Finset I→J→Bool} (hf : VecMonotone f) {x y : I→ℝ}
    (hx : Box x) (hy : Box y) {e : ℝ} (he : 0≤e) (h : ∀ i,|x i-y i|≤e) :
    ∀ j,|extVec f x j-extVec f y j|≤e := fun j=>extension_nonexpansive (hf j) hx hy he h
theorem extVec_boolean (f : Finset I→J→Bool) (S : Finset I) :
    ∀ j,extVec f (indicator S) j=(if f S j then 1 else 0) := fun j=>extension_boolean (f:=fun S=>f S j) S
theorem extVec_grid (f : Finset I→J→Bool) {x : I→ℝ} {Q : ℕ}
    (hx : ∀ i,∃ z : ℤ,(Q:ℝ)*x i=z) : ∀ j,∃ z : ℤ,(Q:ℝ)*extVec f x j=z :=
  fun j=>extension_grid (f:=fun S=>f S j) hx
theorem extVec_same_queries {f g : Finset I→J→Bool} (x : I→ℝ)
    (h : ∀ S∈masks x,f S=g S) : extVec f x=extVec g x := by
  funext j
  exact extension_query_congr x (fun S hS=>congrFun (h S hS) j)
/-- A single chain of at most N+1 queried Boolean states determines every output coordinate. -/
theorem extVec_query_certificate (f : Finset I→J→Bool) (x : I→ℝ) :
    ∃ C : Finset (Finset I),C.card≤Fintype.card I+1 ∧
      (∀ S∈C,∀ T∈C,S⊆T∨T⊆S) ∧
      (∀ g : Finset I→J→Bool,(∀ S∈C,f S=g S)→extVec f x=extVec g x) :=
  ⟨masks x,mask_count x,fun _ hS _ hT=>masks_chain x hS hT,fun _ h=>extVec_same_queries x h⟩
end
end BExt

#print axioms BExt.extVec
#print axioms BExt.VecMonotone
#print axioms BExt.extVec_box
#print axioms BExt.extVec_mono
#print axioms BExt.extVec_nonexpansive
#print axioms BExt.extVec_boolean
#print axioms BExt.extVec_grid
#print axioms BExt.extVec_same_queries
#print axioms BExt.extVec_query_certificate
