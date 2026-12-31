import MRD.Gain

namespace MRD
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {F V E : Type*} [Field F] [Fintype V]

noncomputable instance goodFintype (G : GainGraph V E F) : Fintype (Good G) := by
  haveI : Finite (Components G) := inferInstanceAs (Finite (Quotient (componentSetoid G)))
  haveI : Finite (Good G) := inferInstanceAs (Finite {C : Components G // Balanced G C ∧ Unpinned G C})
  exact Fintype.ofFinite _

theorem source_kernel_dimension (G : GainGraph V E F) :
    Module.finrank F (Sol G) = Fintype.card (Good G) := by
  rw [(componentEquiv G).finrank_eq,Module.finrank_fintype_fun_eq_card]

variable [DecidableEq V]

def delta (v : V) : V → F := fun w => if w=v then 1 else 0

def dotLin : (V → F) →ₗ[F] Module.Dual F (V → F) where
  toFun a := {
    toFun := dot a
    map_add' := by intro x y; simp [dot,mul_add,Finset.sum_add_distrib]
    map_smul' := by
      intro r x
      simp only [dot,Pi.smul_apply,smul_eq_mul,RingHom.id_apply,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      ring }
  map_add' := by
    intro x y
    ext a
    simp [dot,add_mul,Finset.sum_add_distrib]
  map_smul' := by
    intro r x
    ext a
    simp [dot,Finset.mul_sum,mul_assoc]

theorem dot_delta (a : V → F) (v : V) : dot a (delta v) = a v := by
  simp [dot,delta,mul_ite]

theorem delta_dot (a : V → F) (v : V) : dot (delta v) a = a v := by
  simp [dot,delta,ite_mul]

theorem dotLin_injective : Function.Injective (dotLin : (V → F) →ₗ[F] _) := by
  intro a b h
  funext v
  have hh := congrArg (fun f : Module.Dual F (V → F) => f (delta v)) h
  change dot a (delta v) = dot b (delta v) at hh
  simpa only [dot_delta] using hh

def rows (G : GainGraph V E F) : ({v : V // G.pinned v} ⊕ E) → V → F
  | .inl v => delta v.val
  | .inr e => delta (G.tail e) - (G.gain e : F)⁻¹ • delta (G.head e)

theorem row_dot_edge (G : GainGraph V E F) (e : E) (x : V → F) :
    dot (rows G (.inr e)) x = x (G.tail e) - (G.gain e : F)⁻¹ * x (G.head e) := by
  simp only [rows,dot,Pi.sub_apply,Pi.smul_apply,smul_eq_mul,sub_mul,
    Finset.sum_sub_distrib,mul_assoc,← Finset.mul_sum]
  rw [← dot,delta_dot,← dot,delta_dot]

def rowSpan (G : GainGraph V E F) : Submodule F (V → F) :=
  Submodule.span F (Set.range (rows G))

theorem sol_iff_rows (G : GainGraph V E F) (x : V → F) :
    x ∈ Sol G ↔ ∀ e, dot (rows G e) x = 0 := by
  constructor
  · intro hx e
    cases e with
    | inl v => simpa [rows,delta_dot] using hx.1 v.val v.property
    | inr e =>
      rw [row_dot_edge,hx.2 e,← mul_assoc]
      simp
  · intro h
    constructor
    · intro v hv
      simpa [rows,delta_dot] using h (.inl ⟨v,hv⟩)
    · intro e
      have hh := h (.inr e)
      rw [row_dot_edge,sub_eq_zero] at hh
      rw [hh,← mul_assoc]
      simp

theorem sol_coannihilator (G : GainGraph V E F) :
    Sol G = ((rowSpan G).map dotLin).dualCoannihilator := by
  ext x
  rw [sol_iff_rows,Submodule.mem_dualCoannihilator]
  constructor
  · intro h f hf
    obtain ⟨a,ha,rfl⟩ := Submodule.mem_map.mp hf
    have hh : a ∈ (LinearMap.ker ((Module.Dual.eval F (V → F) x).comp dotLin)) := by
      apply (Submodule.span_le.mpr ?_) ha
      rintro _ ⟨e,rfl⟩
      exact h e
    exact hh
  · intro h e
    change dotLin (rows G e) x = 0
    apply h
    exact Submodule.mem_map.mpr ⟨rows G e,Submodule.subset_span ⟨e,rfl⟩,rfl⟩

theorem source_gain_rank (G : GainGraph V E F) :
    Module.finrank F (rowSpan G) = Fintype.card V - Fintype.card (Good G) := by
  have hh := Subspace.finrank_add_finrank_dualCoannihilator_eq ((rowSpan G).map dotLin)
  rw [← sol_coannihilator G,source_kernel_dimension G,Module.finrank_fintype_fun_eq_card] at hh
  have he : Module.finrank F (rowSpan G) = Module.finrank F ((rowSpan G).map dotLin) :=
    (Submodule.equivMapOfInjective dotLin dotLin_injective (rowSpan G)).finrank_eq
  omega

end MRD
#print axioms MRD.source_kernel_dimension
#print axioms MRD.dot_delta
#print axioms MRD.delta_dot
#print axioms MRD.dotLin_injective
#print axioms MRD.row_dot_edge
#print axioms MRD.sol_iff_rows
#print axioms MRD.sol_coannihilator
#print axioms MRD.source_gain_rank
