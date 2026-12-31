import Mathlib.LinearAlgebra.Finsupp.LSum
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Tactic
namespace Dowker
variable (F : Type*) [Field F]
abbrev Chain (V : Type*) := (V×V) →₀ F
abbrev Vertex (V : Type*) := V →₀ F
variable {F} {V W M : Type*} [AddCommGroup M] [Module F M]

noncomputable def vertex (v : V) : Vertex F V := Finsupp.single v 1
noncomputable def edge (u v : V) : Chain F V := Finsupp.single (u,v) 1

noncomputable def extend {α : Type*} (g : α→M) : (α→₀ F)→ₗ[F]M :=
  Finsupp.lsum F (fun a=>LinearMap.id.smulRight (g a))

theorem extend_single {α : Type*} (g : α→M) (a : α) :
    extend g (Finsupp.single a (1:F))=g a := by simp [extend,Finsupp.lsum_single]

noncomputable def boundary : Chain F V→ₗ[F]Vertex F V :=
  extend (fun p : V×V=>vertex p.2-vertex p.1)

@[simp] theorem boundary_edge (u v : V) : boundary (edge u v : Chain F V)=vertex v-vertex u :=
  extend_single _ _

noncomputable def spanEdges (E : V→V→Prop) : Submodule F (Chain F V) :=
  Submodule.span F {c | ∃ u v,E u v ∧ c=edge u v}

theorem edge_mem (E : V→V→Prop) {u v : V} (h : E u v) :
    (edge u v : Chain F V)∈spanEdges E :=
  Submodule.subset_span ⟨u,v,h,rfl⟩

theorem span_rule {E : V→V→Prop} (g : Chain F V→ₗ[F]M)
    (S : Submodule F M) (h : ∀ u v,E u v→g (edge u v)∈S) :
    ∀ c ∈ spanEdges E,g c∈S := by
  have hle : spanEdges E≤S.comap g := by
    apply Submodule.span_le.mpr
    rintro _ ⟨u,v,huv,rfl⟩
    exact h u v huv
  exact fun c hc=>hle hc

theorem span_congr {E : V→V→Prop} (g h : Chain F V→ₗ[F]M)
    (S : Submodule F M) (he : ∀ u v,E u v→g (edge u v)-h (edge u v)∈S) :
    ∀ c∈spanEdges E,g c-h c∈S :=
  span_rule (g-h) S he

theorem span_mono {E E' : V→V→Prop} (h : ∀ u v,E u v→E' u v) :
    (spanEdges E : Submodule F (Chain F V)) ≤ spanEdges E' :=
  Submodule.span_le.mpr (by rintro _ ⟨u,v,huv,rfl⟩; exact edge_mem _ (h u v huv))

noncomputable def cycles (E : V→V→Prop) : Submodule F (Chain F V) :=
  spanEdges E ⊓ LinearMap.ker boundary

theorem cycle_iff (E : V→V→Prop) (c : Chain F V) :
    c∈cycles E ↔ c∈spanEdges E ∧ boundary c=0 := Iff.rfl

theorem span_equal {E : V→V→Prop} (g h : Chain F V→ₗ[F]M)
    (he : ∀ u v,E u v→g (edge u v)=h (edge u v)) :
    ∀ c∈spanEdges E,g c=h c := by
  intro c hc
  have hh := span_congr g h ⊥ (fun u v hu=>by simp [he u v hu]) c hc
  exact sub_eq_zero.mp (by simpa using hh)

theorem diff_chain {E : V→V→Prop} (p q : Chain F V)
    (hp : p∈spanEdges E) (hq : q∈spanEdges E) (hb : boundary p=boundary q) :
    p-q∈cycles E := ⟨Submodule.sub_mem _ hp hq,by simp [map_sub,hb]⟩

end Dowker

#print axioms Dowker.Chain
#print axioms Dowker.Vertex
#print axioms Dowker.vertex
#print axioms Dowker.edge
#print axioms Dowker.extend
#print axioms Dowker.extend_single
#print axioms Dowker.boundary
#print axioms Dowker.boundary_edge
#print axioms Dowker.spanEdges
#print axioms Dowker.edge_mem
#print axioms Dowker.span_rule
#print axioms Dowker.span_congr
#print axioms Dowker.span_mono
#print axioms Dowker.cycles
#print axioms Dowker.cycle_iff
#print axioms Dowker.span_equal
#print axioms Dowker.diff_chain
