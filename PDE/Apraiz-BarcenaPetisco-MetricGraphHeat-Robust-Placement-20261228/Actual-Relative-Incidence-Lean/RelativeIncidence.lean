import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import Mathlib.Combinatorics.Hall.Basic
open scoped BigOperators Matrix
open Finset Classical
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
noncomputable section
namespace RelativeIncidence
variable {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E]
variable (tail head : E → V)
variable (B : V → Prop) [DecidablePred B]
abbrev Interior := {v : V // ¬ B v}
def edgeRel (u v : V) : Prop := ∃ e : E, tail e = u ∧ head e = v
def compSetoid : Setoid V where
  r := Relation.EqvGen (edgeRel tail head)
  iseqv := ⟨fun x => Relation.EqvGen.refl x, fun h => Relation.EqvGen.symm _ _ h,
    fun h1 h2 => Relation.EqvGen.trans _ _ _ h1 h2⟩
abbrev Component := Quotient (compSetoid tail head)
def comp (v : V) : Component tail head := Quotient.mk _ v
theorem comp_edge (e : E) : comp tail head (tail e) = comp tail head (head e) :=
  Quotient.sound (Relation.EqvGen.rel _ _ ⟨e,rfl,rfl⟩)
def FreeComponent := {q : Component tail head // ∀ b, B b → comp tail head b ≠ q}
def extend (f : Interior B → ℝ) (v : V) : ℝ :=
  if h : ¬ B v then f ⟨v,h⟩ else 0
@[simp] theorem extend_interior (f : Interior B → ℝ) (v : Interior B) :
    extend B f v = f v := by simp [extend,v.property]
theorem extend_boundary (f : Interior B → ℝ) {v : V} (hv : B v) :
    extend B f v = 0 := by simp [extend,hv]
def gradient : (Interior B → ℝ) →ₗ[ℝ] (E → ℝ) where
  toFun f e := extend B f (head e) - extend B f (tail e)
  map_add' f g := by
    funext e
    change extend B (f+g) (head e) - extend B (f+g) (tail e) = _
    by_cases hh : B (head e) <;> by_cases ht : B (tail e) <;> simp [extend,hh,ht] <;> ring
  map_smul' a f := by
    funext e
    change extend B (a • f) (head e) - extend B (a • f) (tail e) = _
    by_cases hh : B (head e) <;> by_cases ht : B (tail e) <;> simp [extend,hh,ht] <;> ring
theorem gradient_apply (f : Interior B → ℝ) (e : E) :
    gradient tail head B f e = extend B f (head e) - extend B f (tail e) := rfl
theorem kernel_edge (f : LinearMap.ker (gradient tail head B)) (e : E) :
    extend B f.val (tail e) = extend B f.val (head e) := by
  have h := congrFun (LinearMap.mem_ker.mp f.property) e
  change extend B f.val (head e) - extend B f.val (tail e) = 0 at h
  exact (sub_eq_zero.mp h).symm
theorem kernel_constant (f : LinearMap.ker (gradient tail head B)) {u v : V}
    (h : Relation.EqvGen (edgeRel tail head) u v) :
    extend B f.val u = extend B f.val v := by
  induction h with
  | rel u v huv => obtain ⟨e,rfl,rfl⟩ := huv; exact kernel_edge tail head B f e
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ h1 h2 => exact h1.trans h2
def onComponent (f : LinearMap.ker (gradient tail head B)) : Component tail head → ℝ :=
  Quotient.lift (extend B f.val) (fun _ _ h => kernel_constant tail head B f h)
@[simp] theorem onComponent_comp (f : LinearMap.ker (gradient tail head B)) (v : V) :
    onComponent tail head B f (comp tail head v) = extend B f.val v := rfl
theorem onComponent_anchored (f : LinearMap.ker (gradient tail head B))
    {q : Component tail head} (hq : ¬ ∀ b, B b → comp tail head b ≠ q) :
    onComponent tail head B f q = 0 := by
  push Not at hq
  obtain ⟨b,hb,rfl⟩ := hq
  simp [extend_boundary B f.val hb]
def expand (a : FreeComponent tail head B → ℝ) (q : Component tail head) : ℝ :=
  if h : ∀ b, B b → comp tail head b ≠ q then a ⟨q,h⟩ else 0
theorem expand_boundary (a : FreeComponent tail head B → ℝ) {v : V} (hv : B v) :
    expand tail head B a (comp tail head v) = 0 := by
  unfold expand
  split
  next h => exact (h v hv rfl).elim
  next => rfl
def fromFree (a : FreeComponent tail head B → ℝ) : Interior B → ℝ :=
  fun v => expand tail head B a (comp tail head v)
theorem extend_fromFree (a : FreeComponent tail head B → ℝ) (v : V) :
    extend B (fromFree tail head B a) v = expand tail head B a (comp tail head v) := by
  by_cases hv : B v
  · rw [extend_boundary B _ hv, expand_boundary tail head B a hv]
  · simp [extend,hv,fromFree]
theorem fromFree_ker (a : FreeComponent tail head B → ℝ) :
    fromFree tail head B a ∈ LinearMap.ker (gradient tail head B) := by
  rw [LinearMap.mem_ker]
  ext e
  rw [gradient_apply, extend_fromFree, extend_fromFree, comp_edge]
  simp
def freeEquiv : LinearMap.ker (gradient tail head B) ≃ₗ[ℝ] (FreeComponent tail head B → ℝ) where
  toFun f q := onComponent tail head B f q.val
  invFun a := ⟨fromFree tail head B a,fromFree_ker tail head B a⟩
  left_inv f := by
    ext v
    change expand tail head B (fun q => onComponent tail head B f q.val) (comp tail head v.val) = f.val v
    unfold expand
    split
    next h => simp
    next h => rw [← extend_interior B f.val v, ← onComponent_comp tail head B f v.val,
        onComponent_anchored tail head B f h]
  right_inv a := by
    funext q
    obtain ⟨q,hq⟩ := q
    induction q using Quotient.inductionOn with
    | h v =>
      change extend B (fromFree tail head B a) v = a ⟨comp tail head v,hq⟩
      rw [extend_fromFree]
      change ∀ b, B b → comp tail head b ≠ comp tail head v at hq
      unfold expand
      rw [dif_pos hq]
  map_add' f g := by
    funext q
    obtain ⟨q,hq⟩ := q
    induction q using Quotient.inductionOn with
    | h v =>
      change extend B (f.val+g.val) v = extend B f.val v + extend B g.val v
      simp only [extend,Pi.add_apply]
      split <;> simp
  map_smul' a f := by
    funext q
    obtain ⟨q,hq⟩ := q
    induction q using Quotient.inductionOn with
    | h v =>
      change extend B (a • f.val) v = a * extend B f.val v
      simp only [extend,Pi.smul_apply,smul_eq_mul]
      split <;> simp

noncomputable instance componentFintype : Fintype (Component tail head) :=
  Fintype.ofFinite _
noncomputable instance freeFintype : Fintype (FreeComponent tail head B) := by
  unfold FreeComponent
  exact Fintype.ofFinite _
def incidence : Matrix (Interior B) E ℝ :=
  fun v e => (if head e = v.val then 1 else 0) - (if tail e = v.val then 1 else 0)
theorem sum_indicator (v : V) (f : Interior B → ℝ) :
    ∑ i : Interior B, (if v = i.val then (1:ℝ) else 0) * f i = extend B f v := by
  classical
  by_cases hv : B v
  · rw [extend_boundary B f hv]
    apply Finset.sum_eq_zero
    intro i _
    have hi : v ≠ i.val := fun h => i.property (h ▸ hv)
    simp [hi]
  · let j : Interior B := ⟨v,hv⟩
    rw [Finset.sum_eq_single j]
    · simp [extend,hv,j]
    · intro i _ hi
      have hne : v ≠ i.val := by
        intro h
        exact hi (Subtype.ext h.symm)
      simp [hne]
    · simp
theorem transpose_is_gradient :
    (incidence tail head B)ᵀ.mulVecLin = gradient tail head B := by
  apply LinearMap.ext
  intro f
  funext e
  change (∑ i : Interior B, (incidence tail head B i e) * f i) =
      extend B f (head e) - extend B f (tail e)
  simp only [incidence, sub_mul, Finset.sum_sub_distrib, sum_indicator]
theorem potential_nullity :
    Module.finrank ℝ (LinearMap.ker (gradient tail head B)) =
      Fintype.card (FreeComponent tail head B) := by
  rw [(freeEquiv tail head B).finrank_eq, Module.finrank_pi]
theorem incidence_rank_add_free :
    (incidence tail head B).rank + Fintype.card (FreeComponent tail head B) =
      Fintype.card (Interior B) := by
  rw [← Matrix.rank_transpose, Matrix.rank, transpose_is_gradient, ← potential_nullity,
    LinearMap.finrank_range_add_finrank_ker, Module.finrank_pi]
theorem flux_nullity_add_rank :
    Module.finrank ℝ (LinearMap.ker (incidence tail head B).mulVecLin) +
      (incidence tail head B).rank = Fintype.card E := by
  rw [Matrix.rank, add_comm, LinearMap.finrank_range_add_finrank_ker, Module.finrank_pi]
theorem relative_flux_dimension :
    Module.finrank ℝ (LinearMap.ker (incidence tail head B).mulVecLin) +
      Fintype.card (Interior B) = Fintype.card E + Fintype.card (FreeComponent tail head B) := by
  have h1 := incidence_rank_add_free tail head B
  have h2 := flux_nullity_add_rank tail head B
  omega

def Connected : Prop := ∀ u v : V, Relation.EqvGen (edgeRel tail head) u v
theorem comp_eq_of_connected (hc : Connected tail head) (u v : V) :
    comp tail head u = comp tail head v := Quotient.sound (hc u v)
theorem free_none_if_boundary (hc : Connected tail head) (hb : ∃ b, B b) :
    Fintype.card (FreeComponent tail head B) = 0 := by
  obtain ⟨b,hb⟩ := hb
  apply Fintype.card_eq_zero_iff.mpr
  constructor
  intro q
  obtain ⟨q,hq⟩ := q
  induction q using Quotient.inductionOn with
  | h v => exact hq b hb (comp_eq_of_connected tail head hc b v)
theorem free_one_if_no_boundary [Nonempty V] (hc : Connected tail head)
    (hb : ∀ b, ¬ B b) : Fintype.card (FreeComponent tail head B) = 1 := by
  let v : V := Classical.choice inferInstance
  let q : FreeComponent tail head B := ⟨comp tail head v,fun b h => (hb b h).elim⟩
  apply Fintype.card_eq_one_iff.mpr
  refine ⟨q,?_⟩
  intro x
  obtain ⟨x,hx⟩ := x
  apply Subtype.ext
  induction x using Quotient.inductionOn with
  | h u => exact comp_eq_of_connected tail head hc u v
theorem connected_flux_boundary (hc : Connected tail head) (hb : ∃ b, B b) :
    Module.finrank ℝ (LinearMap.ker (incidence tail head B).mulVecLin) =
      Fintype.card E - Fintype.card (Interior B) := by
  have h := relative_flux_dimension tail head B
  rw [free_none_if_boundary tail head B hc hb,add_zero] at h
  omega
theorem connected_flux_no_boundary [Nonempty V] (hc : Connected tail head)
    (hb : ∀ b, ¬ B b) :
    Module.finrank ℝ (LinearMap.ker (incidence tail head B).mulVecLin) =
      Fintype.card E + 1 - Fintype.card V := by
  have h := relative_flux_dimension tail head B
  rw [free_one_if_no_boundary tail head B hc hb] at h
  have he : Interior B ≃ V := ⟨Subtype.val,fun v=>⟨v,hb v⟩,fun v=>Subtype.ext rfl,fun _=>rfl⟩
  rw [Fintype.card_congr he] at h
  omega

variable [DecidableEq E]
def independent (U : Finset E) : Prop :=
  LinearIndependent ℝ (fun e : U => (incidence tail head B).col e.val)
def restricted (U : Finset E) : Matrix (Interior B) U ℝ :=
  incidence (fun e : U => tail e.val) (fun e : U => head e.val) B
theorem restricted_col (U : Finset E) (e : U) :
    (restricted tail head B U).col e = (incidence tail head B).col e.val := rfl
theorem independent_iff_no_flux (U : Finset E) :
    independent tail head B U ↔
      LinearMap.ker (restricted tail head B U).mulVecLin = ⊥ := by
  have h := flux_nullity_add_rank (fun e : U => tail e.val) (fun e : U => head e.val) B
  change Module.finrank ℝ (LinearMap.ker (restricted tail head B U).mulVecLin) +
    (restricted tail head B U).rank = Fintype.card U at h
  rw [← Submodule.finrank_eq_zero]
  unfold independent
  rw [← show (fun e : U => (restricted tail head B U).col e) =
    (fun e : U => (incidence tail head B).col e.val) from rfl,
    linearIndependent_iff_card_eq_finrank_span, Set.finrank,
    ← Matrix.rank_eq_finrank_span_cols]
  omega
theorem independent_card_le (U : Finset E) (h : independent tail head B U) :
    U.card ≤ (incidence tail head B).rank := by
  have hi := linearIndependent_iff_card_eq_finrank_span.mp h
  rw [Set.finrank,Fintype.card_coe] at hi
  rw [Matrix.rank_eq_finrank_span_cols,hi]
  apply Submodule.finrank_mono
  apply Submodule.span_mono
  rintro _ ⟨e,rfl⟩
  exact ⟨e.val,rfl⟩
theorem independent_extension (U : Finset E) (h : independent tail head B U) :
    ∃ W : Finset E, U ⊆ W ∧ independent tail head B W ∧
      W.card = (incidence tail head B).rank := by
  let v : E → (Interior B → ℝ) := (incidence tail head B).col
  have hi : LinearIndepOn ℝ v (U : Set E) := h
  obtain ⟨S,_,hUS,hspan,hS⟩ := exists_linearIndepOn_extension hi
    (Set.subset_univ (U : Set E))
  let W : Finset E := S.toFinset
  have hw : (W : Set E) = S := Set.coe_toFinset _
  have hwli : independent tail head B W := by
    change LinearIndepOn ℝ v (W : Set E)
    rw [hw]
    exact hS
  refine ⟨W,?_ ,hwli,?_⟩
  · intro e he
    change e ∈ (W : Set E)
    rw [hw]
    exact hUS he
  · have hr : Set.range (fun e : W => v e.val) = v '' S := by
      ext x
      constructor
      · rintro ⟨e,rfl⟩
        exact ⟨e.val,hw ▸ e.property,rfl⟩
      · rintro ⟨e,he,rfl⟩
        exact ⟨⟨e,by change e ∈ (W : Set E); rw [hw]; exact he⟩,rfl⟩
    have hsp : Submodule.span ℝ (v '' S) = Submodule.span ℝ (Set.range v) := by
      apply le_antisymm
      · apply Submodule.span_mono
        rintro _ ⟨e,_,rfl⟩
        exact ⟨e,rfl⟩
      · apply Submodule.span_le.mpr
        simpa only [Set.image_univ] using hspan
    have hcard := linearIndependent_iff_card_eq_finrank_span.mp hwli
    change Fintype.card W = Module.finrank ℝ
      (Submodule.span ℝ (Set.range (fun e : W => v e.val))) at hcard
    rw [Fintype.card_coe,hr,hsp] at hcard
    rw [Matrix.rank_eq_finrank_span_cols]
    exact hcard
theorem empty_independent : independent tail head B (∅ : Finset E) := by
  unfold independent
  exact linearIndependent_empty_type
theorem minimum_deleted :
    IsLeast {n : ℕ | ∃ U : Finset E, independent tail head B U ∧ n = Uᶜ.card}
      (Fintype.card E - (incidence tail head B).rank) := by
  obtain ⟨W,_,hW,hcard⟩ := independent_extension tail head B ∅
    (empty_independent tail head B)
  constructor
  · refine ⟨W,hW,?_⟩
    rw [Finset.card_compl,hcard]
  · intro n hn
    obtain ⟨U,hU,rfl⟩ := hn
    rw [Finset.card_compl]
    have h := independent_card_le tail head B U hU
    omega

theorem independent_component_count (U : Finset E) :
    independent tail head B U ↔
      U.card + Fintype.card (FreeComponent
        (fun e : U => tail e.val) (fun e : U => head e.val) B) =
        Fintype.card (Interior B) := by
  rw [independent_iff_no_flux,← Submodule.finrank_eq_zero]
  have h := relative_flux_dimension (fun e : U => tail e.val)
    (fun e : U => head e.val) B
  change Module.finrank ℝ (LinearMap.ker (restricted tail head B U).mulVecLin) +
      Fintype.card (Interior B) = Fintype.card U +
        Fintype.card (FreeComponent (fun e : U => tail e.val) (fun e : U => head e.val) B) at h
  rw [Fintype.card_coe] at h
  omega
theorem connected_optimum_flux [Nonempty V] (hc : Connected tail head) :
    IsLeast {n : ℕ | ∃ U : Finset E,
      LinearMap.ker (restricted tail head B U).mulVecLin = ⊥ ∧ n = Uᶜ.card}
      (Fintype.card E + max 1 (Fintype.card {v : V // B v}) - Fintype.card V) := by
  have h := minimum_deleted tail head B
  have heq : {n : ℕ | ∃ U : Finset E, independent tail head B U ∧ n = Uᶜ.card} =
      {n : ℕ | ∃ U : Finset E,
        LinearMap.ker (restricted tail head B U).mulVecLin = ⊥ ∧ n = Uᶜ.card} := by
    ext n
    simp only [Set.mem_setOf_eq, independent_iff_no_flux]
  rw [heq] at h
  have hr := incidence_rank_add_free tail head B
  by_cases hb : ∃ v, B v
  · rw [free_none_if_boundary tail head B hc hb,add_zero] at hr
    have hcard : 0 < Fintype.card {v : V // B v} := by
      obtain ⟨v,hv⟩ := hb
      exact Fintype.card_pos_iff.mpr ⟨⟨v,hv⟩⟩
    have hi : Fintype.card (Interior B) = Fintype.card V -
        Fintype.card {v : V // B v} := Fintype.card_subtype_compl B
    have hbnd : Fintype.card {v : V // B v} ≤ Fintype.card V :=
      Fintype.card_le_of_injective Subtype.val Subtype.val_injective
    rw [max_eq_right (by omega)]
    convert h using 1 <;> omega
  · have hn : ∀ v, ¬ B v := fun v hv => hb ⟨v,hv⟩
    rw [free_one_if_no_boundary tail head B hc hn] at hr
    have hz : Fintype.card {v : V // B v} = 0 := by
      apply Fintype.card_eq_zero_iff.mpr
      exact ⟨fun x => hn x.val x.property⟩
    have hi : Fintype.card (Interior B) = Fintype.card V -
        Fintype.card {v : V // B v} := Fintype.card_subtype_compl B
    rw [hz] at hi
    simp only [Nat.sub_zero] at hi
    rw [hz]
    convert h using 1 <;> omega

theorem independent_mono (U W : Finset E) (h : U ⊆ W)
    (hw : independent tail head B W) : independent tail head B U := by
  let f : U → W := fun x => ⟨x.val,h x.property⟩
  have hf : Function.Injective f := fun a b hab => Subtype.ext (congrArg (fun x : W => x.val) hab)
  exact hw.comp f hf
theorem forbidden_feasibility (F : Finset E) :
    (∃ U : Finset E, F ⊆ U ∧
      LinearMap.ker (restricted tail head B U).mulVecLin = ⊥) ↔
      LinearMap.ker (restricted tail head B F).mulVecLin = ⊥ := by
  simp only [← independent_iff_no_flux]
  exact ⟨fun ⟨U,hU,hi⟩ => independent_mono tail head B F U hU hi,
    fun h => ⟨F,Finset.Subset.refl _,h⟩⟩
theorem maximal_independent_card (U : Finset E) (h : independent tail head B U)
    (hmax : ∀ W : Finset E, U ⊆ W → independent tail head B W → W = U) :
    U.card = (incidence tail head B).rank := by
  obtain ⟨W,hUW,hi,hr⟩ := independent_extension tail head B U h
  rwa [hmax W hUW hi] at hr
theorem minimum_deleted_forbidden (F : Finset E)
    (hf : LinearMap.ker (restricted tail head B F).mulVecLin = ⊥) :
    IsLeast {n : ℕ | ∃ U : Finset E, F ⊆ U ∧
      LinearMap.ker (restricted tail head B U).mulVecLin = ⊥ ∧ n = Uᶜ.card}
      (Fintype.card E - (incidence tail head B).rank) := by
  obtain ⟨W,hFW,hW,hcard⟩ := independent_extension tail head B F
    ((independent_iff_no_flux tail head B F).mpr hf)
  constructor
  · exact ⟨W,hFW,(independent_iff_no_flux tail head B W).mp hW,
      by rw [Finset.card_compl,hcard]⟩
  · intro n hn
    obtain ⟨U,_,hU,rfl⟩ := hn
    rw [Finset.card_compl]
    have hu := independent_card_le tail head B U
      ((independent_iff_no_flux tail head B U).mpr hU)
    omega
theorem nonnegative_extension_saved_weight (w : E → ℝ) (hw : ∀ e, 0 ≤ w e)
    (U : Finset E) (hU : independent tail head B U) :
    ∃ W : Finset E, U ⊆ W ∧ independent tail head B W ∧
      W.card = (incidence tail head B).rank ∧
      (∑ e ∈ U, w e) ≤ ∑ e ∈ W, w e := by
  obtain ⟨W,hUW,hW,hcard⟩ := independent_extension tail head B U hU
  exact ⟨W,hUW,hW,hcard,Finset.sum_le_sum_of_subset_of_nonneg hUW (fun e _ _ => hw e)⟩

/-- An edge-distinct ordered trail in the underlying undirected labeled graph. -/
structure Trail (n : ℕ) where
  vertex : Fin (n+1) → V
  edge : Fin n → E
  injective : Function.Injective edge
  along : ∀ i, (tail (edge i) = vertex i.castSucc ∧ head (edge i) = vertex i.succ) ∨
    (head (edge i) = vertex i.castSucc ∧ tail (edge i) = vertex i.succ)
def Trail.sign {n : ℕ} (p : Trail tail head n) (i : Fin n) : ℝ :=
  if tail (p.edge i) = p.vertex i.castSucc ∧ head (p.edge i) = p.vertex i.succ
  then 1 else -1
theorem Trail.sign_ne_zero {n : ℕ} (p : Trail tail head n) (i : Fin n) :
    p.sign tail head i ≠ 0 := by unfold Trail.sign; split <;> norm_num
def Trail.flux {n : ℕ} (p : Trail tail head n) (e : E) : ℝ :=
  ∑ i : Fin n, if p.edge i = e then p.sign tail head i else 0
theorem Trail.flux_at {n : ℕ} (p : Trail tail head n) (i : Fin n) :
    p.flux tail head (p.edge i) = p.sign tail head i := by
  unfold Trail.flux
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hj
    have he : p.edge j ≠ p.edge i := fun h => hj (p.injective h)
    simp [he]
  · simp
theorem Trail.flux_ne_zero {n : ℕ} (p : Trail tail head (n+1)) :
    p.flux tail head ≠ 0 := by
  intro h
  have he := congrFun h (p.edge 0)
  rw [Trail.flux_at] at he
  exact p.sign_ne_zero tail head 0 he
theorem Trail.signed_column {n : ℕ} (p : Trail tail head n) (i : Fin n) (v : Interior B) :
    incidence tail head B v (p.edge i) * p.sign tail head i =
      (if p.vertex i.succ = v.val then (1:ℝ) else 0) -
      (if p.vertex i.castSucc = v.val then (1:ℝ) else 0) := by
  unfold Trail.sign
  split
  next h => simp [incidence,h.1,h.2]
  next h =>
    rcases p.along i with h' | h'
    · exact (h h').elim
    · simp [incidence,h'.1,h'.2]
theorem telescoping {n : ℕ} (f : Fin (n+1) → ℝ) :
    (∑ i : Fin n, (f i.succ - f i.castSucc)) = f (Fin.last n) - f 0 := by
  rw [Finset.sum_sub_distrib]
  have h1 := Fin.sum_univ_succ f
  have h2 := Fin.sum_univ_castSucc f
  linarith
theorem Trail.incidence_flux {n : ℕ} (p : Trail tail head n) (v : Interior B) :
    (incidence tail head B).mulVecLin (p.flux tail head) v =
      (if p.vertex (Fin.last n) = v.val then (1:ℝ) else 0) -
      (if p.vertex 0 = v.val then (1:ℝ) else 0) := by
  change (∑ e : E, incidence tail head B v e * p.flux tail head e) = _
  simp only [Trail.flux, Finset.mul_sum]
  rw [Finset.sum_comm]
  have hs (i : Fin n) :
      (∑ e : E, incidence tail head B v e *
        (if p.edge i = e then p.sign tail head i else 0)) =
        incidence tail head B v (p.edge i) * p.sign tail head i := by
    rw [Finset.sum_eq_single (p.edge i)]
    · simp
    · intro e _ he
      simp [Ne.symm he]
    · simp
  simp only [hs,Trail.signed_column]
  exact telescoping (fun i => if p.vertex i = v.val then 1 else 0)
theorem Trail.cycle_obstruction {n : ℕ} (p : Trail tail head (n+1))
    (hc : p.vertex (Fin.last (n+1)) = p.vertex 0) :
    ∃ f : E → ℝ, f ≠ 0 ∧ f ∈ LinearMap.ker (incidence tail head B).mulVecLin := by
  refine ⟨p.flux tail head,p.flux_ne_zero tail head,?_⟩
  rw [LinearMap.mem_ker]
  funext v
  rw [Trail.incidence_flux,hc,sub_self]
  rfl
theorem Trail.boundary_path_obstruction {n : ℕ} (p : Trail tail head (n+1))
    (h0 : B (p.vertex 0)) (hn : B (p.vertex (Fin.last (n+1)))) :
    ∃ f : E → ℝ, f ≠ 0 ∧ f ∈ LinearMap.ker (incidence tail head B).mulVecLin := by
  refine ⟨p.flux tail head,p.flux_ne_zero tail head,?_⟩
  rw [LinearMap.mem_ker]
  funext v
  rw [Trail.incidence_flux]
  have hi : p.vertex 0 ≠ v.val := fun h => v.property (h ▸ h0)
  have hj : p.vertex (Fin.last (n+1)) ≠ v.val := fun h => v.property (h ▸ hn)
  simp [hi,hj]

theorem independent_incident_index
    (h : LinearMap.ker (incidence tail head B).mulVecLin = ⊥) :
    ∃ f : E → Interior B, Function.Injective f ∧
      ∀ e, (f e).val = tail e ∨ (f e).val = head e := by
  classical
  let rel (e : E) (v : Interior B) : Prop := v.val = tail e ∨ v.val = head e
  apply (Fintype.all_card_le_filter_rel_iff_exists_injective rel).mp
  intro A
  let N : Finset (Interior B) := Finset.univ.filter (fun v => ∃ e ∈ A, rel e v)
  change A.card ≤ N.card
  have hA : LinearIndependent ℝ (fun e : A => (incidence tail head B).col e.val) := by
    have hr := flux_nullity_add_rank tail head B
    rw [h,finrank_bot,zero_add] at hr
    have hi : LinearIndependent ℝ (incidence tail head B).col := by
      apply linearIndependent_iff_card_eq_finrank_span.mpr
      rw [Set.finrank,← Matrix.rank_eq_finrank_span_cols,hr]
    exact hi.comp Subtype.val Subtype.val_injective
  let z : (N → ℝ) →ₗ[ℝ] (Interior B → ℝ) :=
    { toFun := fun x v => if hv : v ∈ N then x ⟨v,hv⟩ else 0
      map_add' := by
        intro x y
        funext v
        by_cases hv : v ∈ N <;> simp [hv]
      map_smul' := by
        intro a x
        funext v
        by_cases hv : v ∈ N <;> simp [hv] }
  let x : A → (N → ℝ) := fun e v => incidence tail head B v.val e.val
  have hz : z ∘ x = fun e : A => (incidence tail head B).col e.val := by
    funext e v
    change (if hv : v ∈ N then incidence tail head B v e.val else 0) =
      incidence tail head B v e.val
    split
    next => rfl
    next hv =>
      have hrel : ¬ rel e.val v := by
        intro hh
        apply hv
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,e.val,e.property,hh⟩
      have htail : tail e.val ≠ v.val := fun he => hrel (Or.inl he.symm)
      have hhead : head e.val ≠ v.val := fun he => hrel (Or.inr he.symm)
      simp [incidence,htail,hhead]
  have hi : LinearIndependent ℝ x := LinearIndependent.of_comp z (hz.symm ▸ hA)
  have hc := hi.fintype_card_le_finrank
  rw [Module.finrank_pi, Fintype.card_coe,Fintype.card_coe] at hc
  exact hc
theorem restricted_hypothesis_necessary (U : Finset E)
    (h : LinearMap.ker (restricted tail head B U).mulVecLin = ⊥) :
    (∃ f : U → Interior B, Function.Injective f ∧
      ∀ e, (f e).val = tail e.val ∨ (f e).val = head e.val) ∧
    (∀ n : ℕ, ∀ p : Trail (fun e : U => tail e.val) (fun e : U => head e.val) (n+1),
      p.vertex (Fin.last (n+1)) ≠ p.vertex 0) ∧
    (∀ n : ℕ, ∀ p : Trail (fun e : U => tail e.val) (fun e : U => head e.val) (n+1),
      ¬ (B (p.vertex 0) ∧ B (p.vertex (Fin.last (n+1))))) := by
  refine ⟨independent_incident_index _ _ B h,?_ ,?_⟩
  · intro n p hc
    obtain ⟨f,hf,hk⟩ := Trail.cycle_obstruction _ _ B p hc
    change f ∈ LinearMap.ker (restricted tail head B U).mulVecLin at hk
    rw [h,Submodule.mem_bot] at hk
    exact hf hk
  · intro n p hp
    obtain ⟨f,hf,hk⟩ := Trail.boundary_path_obstruction _ _ B p hp.1 hp.2
    change f ∈ LinearMap.ker (restricted tail head B U).mulVecLin at hk
    rw [h,Submodule.mem_bot] at hk
    exact hf hk

/-- A rooted forest certificate: each edge has an interior child and another endpoint
    at strictly smaller integer depth; distinct edges have distinct children. -/
structure RootedCertificate where
  child : E → Interior B
  parent : E → V
  depth : V → ℕ
  inj : Function.Injective child
  endpoints : ∀ e, (tail e = parent e ∧ head e = (child e).val) ∨
    (head e = parent e ∧ tail e = (child e).val)
  descent : ∀ e, depth (parent e) < depth (child e).val
theorem rooted_no_flux (p : RootedCertificate tail head B) :
    LinearMap.ker (incidence tail head B).mulVecLin = ⊥ := by
  apply le_antisymm _ bot_le
  intro f hf
  rw [Submodule.mem_bot]
  rw [LinearMap.mem_ker] at hf
  by_contra hn
  have hne : ∃ e, f e ≠ 0 := by
    by_contra h
    push Not at h
    apply hn
    funext e
    exact h e
  let S := Finset.univ.filter (fun e => f e ≠ 0)
  have hs : S.Nonempty := by
    obtain ⟨e,he⟩ := hne
    exact ⟨e,Finset.mem_filter.mpr ⟨Finset.mem_univ _,he⟩⟩
  obtain ⟨e,he,hm⟩ := Finset.exists_max_image S (fun e => p.depth (p.child e).val) hs
  have hfe : f e ≠ 0 := (Finset.mem_filter.mp he).2
  have hneq : p.parent e ≠ (p.child e).val := by
    intro hh
    have hd := p.descent e
    rw [hh] at hd
    omega
  have hcol : incidence tail head B (p.child e) e ≠ 0 := by
    rcases p.endpoints e with hh | hh
    · simp [incidence,hh.1,hh.2,hneq]
    · simp [incidence,hh.1,hh.2,hneq]
  have hv := congrFun hf (p.child e)
  change (∑ j : E, incidence tail head B (p.child e) j * f j) = 0 at hv
  rw [Finset.sum_eq_single e] at hv
  · exact (mul_ne_zero hcol hfe) hv
  · intro j _ hj
    by_cases hjf : f j = 0
    · simp [hjf]
    · have hc : (p.child j).val ≠ (p.child e).val := by
        intro h
        exact hj (p.inj (Subtype.ext h))
      have hp : p.parent j ≠ (p.child e).val := by
        intro h
        have hd := p.descent j
        rw [h] at hd
        have hjS : j ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hjf⟩
        have hmax := hm j hjS
        omega
      rcases p.endpoints j with hh | hh <;> simp [incidence,hh.1,hh.2,hc,hp]
  · simp
theorem rooted_hypothesis (p : RootedCertificate tail head B) :
    (∃ f : E → Interior B, Function.Injective f ∧
      ∀ e, (f e).val = tail e ∨ (f e).val = head e) :=
  ⟨p.child,p.inj,fun e => by rcases p.endpoints e with hh | hh
                             · exact Or.inr hh.2.symm
                             · exact Or.inl hh.2.symm⟩
end RelativeIncidence

#print axioms RelativeIncidence.comp_edge
#print axioms RelativeIncidence.extend_interior
#print axioms RelativeIncidence.extend_boundary
#print axioms RelativeIncidence.gradient_apply
#print axioms RelativeIncidence.kernel_edge
#print axioms RelativeIncidence.kernel_constant
#print axioms RelativeIncidence.onComponent_comp
#print axioms RelativeIncidence.onComponent_anchored
#print axioms RelativeIncidence.expand_boundary
#print axioms RelativeIncidence.extend_fromFree
#print axioms RelativeIncidence.fromFree_ker
#print axioms RelativeIncidence.sum_indicator
#print axioms RelativeIncidence.transpose_is_gradient
#print axioms RelativeIncidence.potential_nullity
#print axioms RelativeIncidence.incidence_rank_add_free
#print axioms RelativeIncidence.flux_nullity_add_rank
#print axioms RelativeIncidence.relative_flux_dimension
#print axioms RelativeIncidence.comp_eq_of_connected
#print axioms RelativeIncidence.free_none_if_boundary
#print axioms RelativeIncidence.free_one_if_no_boundary
#print axioms RelativeIncidence.connected_flux_boundary
#print axioms RelativeIncidence.connected_flux_no_boundary
#print axioms RelativeIncidence.restricted_col
#print axioms RelativeIncidence.independent_iff_no_flux
#print axioms RelativeIncidence.independent_card_le
#print axioms RelativeIncidence.independent_extension
#print axioms RelativeIncidence.empty_independent
#print axioms RelativeIncidence.minimum_deleted
#print axioms RelativeIncidence.independent_component_count
#print axioms RelativeIncidence.connected_optimum_flux
#print axioms RelativeIncidence.independent_mono
#print axioms RelativeIncidence.forbidden_feasibility
#print axioms RelativeIncidence.maximal_independent_card
#print axioms RelativeIncidence.minimum_deleted_forbidden
#print axioms RelativeIncidence.nonnegative_extension_saved_weight
#print axioms RelativeIncidence.Trail.sign_ne_zero
#print axioms RelativeIncidence.Trail.flux_at
#print axioms RelativeIncidence.Trail.flux_ne_zero
#print axioms RelativeIncidence.Trail.signed_column
#print axioms RelativeIncidence.telescoping
#print axioms RelativeIncidence.Trail.incidence_flux
#print axioms RelativeIncidence.Trail.cycle_obstruction
#print axioms RelativeIncidence.Trail.boundary_path_obstruction
#print axioms RelativeIncidence.independent_incident_index
#print axioms RelativeIncidence.restricted_hypothesis_necessary
#print axioms RelativeIncidence.rooted_no_flux
#print axioms RelativeIncidence.rooted_hypothesis
#print axioms RelativeIncidence.freeEquiv
