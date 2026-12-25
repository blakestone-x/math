module
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Topology.Order.Compact
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FieldSimp

@[expose] public section
namespace CIRFEA5

open scoped BigOperators
open Finset Matrix SimpleGraph
variable {ι ρ κ : Type*} [Fintype ι] [Fintype ρ] [Fintype κ]

/-- Edge weights over ordered pairs. To represent the usual unordered edge
energy, take half the positive symmetric weight for each orientation. -/
noncomputable def edgeEnergy (w : ι → ι → ℝ) (x : ι → ℝ) : ℝ :=
  ∑ i, ∑ j, w i j * (x i - x j)^2

/-- Whitened observation matrix, Euclidean quadratic form. -/
noncomputable def senseEnergy (H : Matrix ρ ι ℝ) (x : ι → ℝ) : ℝ :=
  ∑ r, (H.mulVec x r)^2

noncomputable def sqNorm (x : ι → ℝ) : ℝ := ∑ i, (x i)^2

noncomputable def totalEnergy (w : ι → ι → ℝ) (H : Matrix ρ ι ℝ) (x : ι → ℝ) : ℝ :=
  edgeEnergy w x + senseEnergy H x

theorem edgeEnergy_nonneg (w : ι → ι → ℝ) (hw : ∀ i j, 0 ≤ w i j) (x : ι → ℝ) :
    0 ≤ edgeEnergy w x := by
  unfold edgeEnergy
  exact sum_nonneg fun i _ => sum_nonneg fun j _ => mul_nonneg (hw i j) (sq_nonneg _)

theorem senseEnergy_nonneg (H : Matrix ρ ι ℝ) (x : ι → ℝ) :
    0 ≤ senseEnergy H x := by
  unfold senseEnergy
  exact sum_nonneg fun _ _ => sq_nonneg _

/-- Actual graph energy zero iff the vector is constant along every edge. -/
theorem edgeEnergy_zero_iff (G : SimpleGraph ι) (w : ι → ι → ℝ)
    (hw : ∀ i j, 0 ≤ w i j) (hedge : ∀ i j, G.Adj i j ↔ 0 < w i j)
    (x : ι → ℝ) :
    edgeEnergy w x = 0 ↔ ∀ i j, G.Adj i j → x i = x j := by
  unfold edgeEnergy
  constructor
  · intro h i j hij
    have hi := (sum_eq_zero_iff_of_nonneg
      (fun i _ => sum_nonneg fun j _ => mul_nonneg (hw i j) (sq_nonneg _))).mp h i (mem_univ i)
    have hj := (sum_eq_zero_iff_of_nonneg
      (fun j _ => mul_nonneg (hw i j) (sq_nonneg _))).mp hi j (mem_univ j)
    have hp := (hedge i j).mp hij
    rcases mul_eq_zero.mp hj with h0 | h0
    · exact False.elim ((ne_of_gt hp) h0)
    · have hz : x i - x j = 0 := by nlinarith
      exact sub_eq_zero.mp hz
  · intro h
    apply sum_eq_zero
    intro i _
    apply sum_eq_zero
    intro j _
    by_cases hj : G.Adj i j
    · rw [h i j hj,sub_self]; ring
    · have hz : w i j = 0 := le_antisymm (le_of_not_gt (fun hp => hj ((hedge i j).mpr hp))) (hw i j)
      rw [hz,zero_mul]

theorem edge_constant_walk (G : SimpleGraph ι) (x : ι → ℝ)
    (h : ∀ i j, G.Adj i j → x i = x j) {i j : ι} (p : G.Walk i j) :
    x i = x j := by
  induction p with
  | nil => rfl
  | cons h' p ih => exact (h _ _ h').trans ih

theorem edge_constant_reachable (G : SimpleGraph ι) (x : ι → ℝ)
    (h : ∀ i j, G.Adj i j → x i = x j) {i j : ι} (hp : G.Reachable i j) :
    x i = x j := by
  obtain ⟨p⟩ := hp
  exact edge_constant_walk G x h p

/-- The supplied component labels are exactly the connected components of G. -/
theorem edgeEnergy_zero_component_iff (G : SimpleGraph ι) (w : ι → ι → ℝ)
    (hw : ∀ i j, 0 ≤ w i j) (hedge : ∀ i j, G.Adj i j ↔ 0 < w i j)
    (c : ι → κ) (hsurj : Function.Surjective c)
    (hc : ∀ i j, c i = c j ↔ G.Reachable i j) (x : ι → ℝ) :
    edgeEnergy w x = 0 ↔ ∃ u : κ → ℝ, x = u ∘ c := by
  classical
  rw [edgeEnergy_zero_iff G w hw hedge]
  constructor
  · intro h
    let u : κ → ℝ := fun k => x (Classical.choose (hsurj k))
    refine ⟨u, ?_⟩
    funext i
    change x i = x (Classical.choose (hsurj (c i)))
    exact edge_constant_reachable G x h
      ((hc i _).mp (Classical.choose_spec (hsurj (c i))).symm)
  · rintro ⟨u,rfl⟩ i j h
    exact congrArg u ((hc i j).mpr h.reachable)

/-- Exact compressed observation matrix H Z, summing over slots in each
component. For the CIRFE block observation matrix only a single slot at
the observation's own agent can contribute to each coordinate component. -/
noncomputable def compress [DecidableEq κ] (H : Matrix ρ ι ℝ) (c : ι → κ) :
    Matrix ρ κ ℝ := fun r k => ∑ i, if c i = k then H r i else 0

theorem compress_mulVec [DecidableEq κ] (H : Matrix ρ ι ℝ) (c : ι → κ)
    (u : κ → ℝ) :
    (compress H c).mulVec u = H.mulVec (u ∘ c) := by
  funext r
  unfold Matrix.mulVec dotProduct compress
  simp_rw [Finset.sum_mul,ite_mul,zero_mul]
  rw [Finset.sum_comm]
  simp [Function.comp_apply]

theorem senseEnergy_zero_iff (H : Matrix ρ ι ℝ) (x : ι → ℝ) :
    senseEnergy H x = 0 ↔ H.mulVec x = 0 := by
  unfold senseEnergy
  constructor
  · intro h
    funext r
    have hz := (sum_eq_zero_iff_of_nonneg (fun _ _ => sq_nonneg _)).mp h r (mem_univ r)
    change H.mulVec x r = 0
    nlinarith
  · intro h
    simp [h]

/-- Actual kernel identity: the zero energy vectors are precisely lifts of
the kernel of the compressed finite sensing matrix. -/
theorem totalEnergy_zero_iff [DecidableEq κ] (G : SimpleGraph ι) (w : ι → ι → ℝ)
    (hw : ∀ i j, 0 ≤ w i j) (hedge : ∀ i j, G.Adj i j ↔ 0 < w i j)
    (H : Matrix ρ ι ℝ) (c : ι → κ) (hsurj : Function.Surjective c)
    (hc : ∀ i j, c i = c j ↔ G.Reachable i j) (x : ι → ℝ) :
    totalEnergy w H x = 0 ↔ ∃ u : κ → ℝ, x = u ∘ c ∧ (compress H c).mulVec u = 0 := by
  unfold totalEnergy
  constructor
  · intro h
    have he := edgeEnergy_nonneg w hw x
    have hs := senseEnergy_nonneg H x
    obtain ⟨u,hu⟩ := (edgeEnergy_zero_component_iff G w hw hedge c hsurj hc x).mp (by linarith)
    refine ⟨u,hu,?_⟩
    rw [compress_mulVec,← hu]
    exact (senseEnergy_zero_iff H x).mp (by linarith)
  · rintro ⟨u,hu,hm⟩
    have he := (edgeEnergy_zero_component_iff G w hw hedge c hsurj hc x).mpr ⟨u,hu⟩
    have hs := (senseEnergy_zero_iff H x).mpr (by rw [hu,← compress_mulVec]; exact hm)
    rw [he,hs,add_zero]

/-- Full column rank in the ordinary real matrix rank sense. -/
theorem fullRank_iff_trivial_mulVec [DecidableEq κ] (A : Matrix ρ κ ℝ) :
    A.rank = Fintype.card κ ↔ ∀ u : κ → ℝ, A.mulVec u = 0 → u = 0 := by
  classical
  let f := A.mulVecLin
  have hdim := f.finrank_range_add_finrank_ker
  rw [Module.finrank_pi] at hdim
  change Module.finrank ℝ (LinearMap.range f) = Fintype.card κ ↔ _
  constructor
  · intro hr
    have hk : Module.finrank ℝ (LinearMap.ker f) = 0 := by omega
    have hb := Submodule.finrank_eq_zero.mp hk
    intro u hu
    have hm : u ∈ LinearMap.ker f := hu
    rw [hb] at hm
    exact hm
  · intro h
    have hb : LinearMap.ker f = ⊥ := by
      apply le_antisymm _ bot_le
      intro u hu
      exact h u hu
    rw [hb,finrank_bot,add_zero] at hdim
    exact hdim

theorem totalEnergy_trivial_iff_rank [DecidableEq κ] (G : SimpleGraph ι) (w : ι → ι → ℝ)
    (hw : ∀ i j, 0 ≤ w i j) (hedge : ∀ i j, G.Adj i j ↔ 0 < w i j)
    (H : Matrix ρ ι ℝ) (c : ι → κ) (hsurj : Function.Surjective c)
    (hc : ∀ i j, c i = c j ↔ G.Reachable i j) :
    (∀ x : ι → ℝ, totalEnergy w H x = 0 → x = 0) ↔
    (compress H c).rank = Fintype.card κ := by
  rw [fullRank_iff_trivial_mulVec]
  constructor
  · intro h u hu
    have hz := h (u ∘ c) ((totalEnergy_zero_iff G w hw hedge H c hsurj hc _).mpr ⟨u,rfl,hu⟩)
    funext k
    obtain ⟨i,hi⟩ := hsurj k
    simpa [hi,Function.comp_apply] using congrFun hz i
  · intro h x hx
    obtain ⟨u,hu,hm⟩ := (totalEnergy_zero_iff G w hw hedge H c hsurj hc _).mp hx
    rw [hu,h u hm]
    rfl

theorem sqNorm_nonneg (x : ι → ℝ) : 0 ≤ sqNorm x := by
  unfold sqNorm
  exact sum_nonneg fun _ _ => sq_nonneg _

theorem sqNorm_eq_zero (x : ι → ℝ) : sqNorm x = 0 ↔ x = 0 := by
  unfold sqNorm
  constructor
  · intro h
    funext i
    have hh := (sum_eq_zero_iff_of_nonneg (fun _ _ => sq_nonneg _)).mp h i (mem_univ i)
    change x i = 0
    nlinarith
  · rintro rfl
    simp

theorem sqNorm_smul (a : ℝ) (x : ι → ℝ) :
    sqNorm (a • x) = a^2 * sqNorm x := by
  unfold sqNorm
  rw [Finset.mul_sum]
  apply sum_congr rfl
  intro i _
  change (a*x i)^2 = _
  ring

theorem energy_smul (w : ι → ι → ℝ) (H : Matrix ρ ι ℝ) (a : ℝ) (x : ι → ℝ) :
    totalEnergy w H (a • x) = a^2 * totalEnergy w H x := by
  have he : edgeEnergy w (a • x) = a^2 * edgeEnergy w x := by
    unfold edgeEnergy
    simp_rw [Finset.mul_sum]
    apply sum_congr rfl
    intro i _
    apply sum_congr rfl
    intro j _
    change w i j * (a*x i-a*x j)^2 = _
    ring
  have hs : senseEnergy H (a • x) = a^2 * senseEnergy H x := by
    unfold senseEnergy
    rw [Finset.mul_sum]
    apply sum_congr rfl
    intro r _
    change (H.mulVecLin (a • x) r)^2 = _
    rw [map_smul]
    change (a * (H.mulVec x r))^2 = _
    ring
  unfold totalEnergy
  rw [he,hs,mul_add]

theorem energy_continuous (w : ι → ι → ℝ) (H : Matrix ρ ι ℝ) :
    Continuous (totalEnergy w H) := by
  unfold totalEnergy edgeEnergy senseEnergy Matrix.mulVec dotProduct
  fun_prop

theorem sqNorm_continuous : Continuous (sqNorm (ι := ι)) := by
  unfold sqNorm
  fun_prop

/-- The unit Euclidean quadratic sphere is compact, using a finite product
cube and the closed norm equality. -/
theorem compact_sqNorm_sphere : IsCompact {x : ι → ℝ | sqNorm x = 1} := by
  have hcl : IsClosed {x : ι → ℝ | sqNorm x = 1} :=
    isClosed_eq sqNorm_continuous continuous_const
  have hcube : IsCompact (Set.Icc (fun _ : ι => (-1 : ℝ)) (fun _ => 1)) := isCompact_Icc
  apply IsCompact.of_isClosed_subset hcube hcl
  intro x hx
  change sqNorm x = 1 at hx
  constructor
  · intro i
    have hh : (x i)^2 ≤ sqNorm x := by
      unfold sqNorm
      exact single_le_sum (fun _ _ => sq_nonneg _) (mem_univ i)
    change -1 ≤ x i
    rw [hx] at hh
    nlinarith
  · intro i
    have hh : (x i)^2 ≤ sqNorm x := by
      unfold sqNorm
      exact single_le_sum (fun _ _ => sq_nonneg _) (mem_univ i)
    change x i ≤ 1
    rw [hx] at hh
    nlinarith

/-- No hidden compactness assumption: the actual finite-dimensional weighted
energy is uniformly coercive in sum-of-squares norm iff its kernel is zero. -/
theorem coercive_iff_trivial (w : ι → ι → ℝ) (hw : ∀ i j, 0 ≤ w i j)
    (H : Matrix ρ ι ℝ) :
    (∃ a : ℝ, 0 < a ∧ ∀ x : ι → ℝ, a * sqNorm x ≤ totalEnergy w H x) ↔
    (∀ x : ι → ℝ, totalEnergy w H x = 0 → x = 0) := by
  constructor
  · rintro ⟨a,ha,h⟩ x hx
    have hh := h x
    rw [hx] at hh
    exact (sqNorm_eq_zero x).mp (le_antisymm (nonpos_of_mul_nonpos_right hh ha) (sqNorm_nonneg x))
  · intro h
    have hn (x : ι → ℝ) : 0 ≤ totalEnergy w H x :=
      add_nonneg (edgeEnergy_nonneg w hw x) (senseEnergy_nonneg H x)
    have hp (x : ι → ℝ) (hx : sqNorm x = 1) : 0 < totalEnergy w H x := by
      by_contra! hnon
      have hz := h x (le_antisymm hnon (hn x))
      have hs := (sqNorm_eq_zero x).mpr hz
      linarith
    obtain ⟨a,ha,hlower⟩ := compact_sqNorm_sphere.exists_forall_le'
      (energy_continuous w H).continuousOn hp
    refine ⟨a,ha,?_⟩
    intro x
    by_cases hz : x = 0
    · rw [(sqNorm_eq_zero x).mpr hz,mul_zero]
      exact hn x
    · have hs : 0 < sqNorm x := lt_of_le_of_ne (sqNorm_nonneg x)
          (Ne.symm (fun hh => hz ((sqNorm_eq_zero x).mp hh)))
      let b := (Real.sqrt (sqNorm x))⁻¹
      have hb : b^2 * sqNorm x = 1 := by
        dsimp [b]
        have hsq := Real.sq_sqrt (le_of_lt hs)
        have hne : Real.sqrt (sqNorm x) ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hs)
        field_simp [hne]
        nlinarith
      have hunit : sqNorm (b • x) = 1 := (sqNorm_smul b x).trans hb
      have hm := hlower (b • x) hunit
      rw [energy_smul] at hm
      have hmul := mul_le_mul_of_nonneg_right hm (le_of_lt hs)
      rw [mul_assoc,mul_comm (totalEnergy w H x),← mul_assoc, hb, one_mul] at hmul
      exact hmul

/-- Exact uniform A5 criterion for weighted graph energy and arbitrary real
observation matrix, with graph connected-component labels. -/
theorem a5_iff_full_component_rank [DecidableEq κ] (G : SimpleGraph ι)
    (w : ι → ι → ℝ) (hw : ∀ i j, 0 ≤ w i j)
    (hedge : ∀ i j, G.Adj i j ↔ 0 < w i j)
    (H : Matrix ρ ι ℝ) (c : ι → κ) (hsurj : Function.Surjective c)
    (hc : ∀ i j, c i = c j ↔ G.Reachable i j) :
    (∃ a : ℝ, 0 < a ∧ ∀ x : ι → ℝ, a * sqNorm x ≤ totalEnergy w H x) ↔
    (compress H c).rank = Fintype.card κ := by
  rw [coercive_iff_trivial w hw]
  exact totalEnergy_trivial_iff_rank G w hw hedge H c hsurj hc

/-- Same criterion with actual graph connected components as columns. No
component labeling, rank-deficit, connectivity hypothesis is supplied. -/
theorem a5_iff_graph_component_rank (G : SimpleGraph ι) (w : ι → ι → ℝ)
    (hw : ∀ i j, 0 ≤ w i j) (hedge : ∀ i j, G.Adj i j ↔ 0 < w i j)
    (H : Matrix ρ ι ℝ) :
    letI : Fintype G.ConnectedComponent := Fintype.ofFinite _
    letI : DecidableEq G.ConnectedComponent := Classical.decEq _
    (∃ a : ℝ, 0 < a ∧ ∀ x : ι → ℝ, a * sqNorm x ≤ totalEnergy w H x) ↔
    (compress H G.connectedComponentMk).rank = Fintype.card G.ConnectedComponent := by
  classical
  letI : Fintype G.ConnectedComponent := Fintype.ofFinite _
  exact a5_iff_full_component_rank G w hw hedge H G.connectedComponentMk
    (fun k => SimpleGraph.ConnectedComponent.ind (β := fun k => ∃ i, G.connectedComponentMk i = k) (fun i => ⟨i,rfl⟩) k)
    (fun _ _ => SimpleGraph.ConnectedComponent.eq)

variable {A R : Type*}

/-- Actual active-slot graph: a network edge is retained for a coordinate only
when both slots have the same coordinate label. -/
def maskedGraph (G : SimpleGraph A) (agent : ι → A) (coord : ι → R) : SimpleGraph ι where
  Adj i j := G.Adj (agent i) (agent j) ∧ coord i = coord j
  symm := fun i j h => ⟨h.1.symm,h.2.symm⟩
  loopless := ⟨fun i h => G.loopless.irrefl (agent i) h.1⟩

noncomputable def maskedWeight [DecidableEq R] (w : A → A → ℝ) (b : ℝ)
    (agent : ι → A) (coord : ι → R) (i j : ι) : ℝ :=
  if coord i = coord j then b*w (agent i) (agent j) else 0

/-- A graph component contains only a single coordinate, by induction over
actual masked communication walks. -/
theorem masked_reachable_same_coord (G : SimpleGraph A) (agent : ι → A)
    (coord : ι → R) {i j : ι} (h : (maskedGraph G agent coord).Reachable i j) :
    coord i = coord j := by
  obtain ⟨p⟩ := h
  induction p with
  | nil => rfl
  | cons h' _ ih => exact h'.2.trans ih

/-- For one agent's observation row, at most one active slot in a component
can have a nonzero contribution. The compressed coefficient is that exact
slot coefficient whenever the slot exists. -/
theorem masked_compress_entry (G : SimpleGraph A) (agent : ι → A) (coord : ι → R)
    (rowAgent : ρ → A) (hinj : Function.Injective (fun i => (agent i,coord i)))
    (H : Matrix ρ ι ℝ) (hlocal : ∀ r i, rowAgent r ≠ agent i → H r i = 0)
    (r : ρ) (i : ι) (hi : rowAgent r = agent i) :
    letI : Fintype (maskedGraph G agent coord).ConnectedComponent := Fintype.ofFinite _
    letI : DecidableEq (maskedGraph G agent coord).ConnectedComponent := Classical.decEq _
    compress H (maskedGraph G agent coord).connectedComponentMk r
      ((maskedGraph G agent coord).connectedComponentMk i) = H r i := by
  classical
  let K := maskedGraph G agent coord
  change (∑ j, if K.connectedComponentMk j = K.connectedComponentMk i then H r j else 0) = H r i
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hji
    by_cases hcomp : K.connectedComponentMk j = K.connectedComponentMk i
    · have hcoord := masked_reachable_same_coord G agent coord
          (SimpleGraph.ConnectedComponent.exact hcomp)
      have hneq : rowAgent r ≠ agent j := by
        intro he
        exact hji (hinj (Prod.ext (he.symm.trans hi) hcoord))
      simp [hcomp,hlocal r j hneq]
    · simp [hcomp]
  · simp

/-- CIRFE Eq(14) after deleting inactive padded slots and whitening positive
definite local observation weights. The graph uses the actual coordinate mask,
and b>0 absorbs any strictly positive consensus/innovation coefficient ratio.
No connectedness assumption on the ordinary or masked graph is required. -/
theorem masked_cirfe_a5_iff [DecidableEq R]
    (G : SimpleGraph A) (w : A → A → ℝ)
    (hw : ∀ i j, 0 ≤ w i j) (hedge : ∀ i j, G.Adj i j ↔ 0 < w i j)
    (b : ℝ) (hb : 0 < b) (agent : ι → A) (coord : ι → R)
    (H : Matrix ρ ι ℝ) :
    letI : Fintype (maskedGraph G agent coord).ConnectedComponent := Fintype.ofFinite _
    letI : DecidableEq (maskedGraph G agent coord).ConnectedComponent := Classical.decEq _
    (∃ a : ℝ, 0 < a ∧ ∀ x : ι → ℝ, a * sqNorm x ≤
      totalEnergy (maskedWeight w b agent coord) H x) ↔
    (compress H (maskedGraph G agent coord).connectedComponentMk).rank =
      Fintype.card (maskedGraph G agent coord).ConnectedComponent := by
  classical
  apply a5_iff_graph_component_rank
  · intro i j
    unfold maskedWeight
    split
    · exact mul_nonneg hb.le (hw _ _)
    · exact le_rfl
  · intro i j
    change (G.Adj (agent i) (agent j) ∧ coord i = coord j) ↔
      0 < maskedWeight w b agent coord i j
    by_cases h : coord i = coord j
    · simp [maskedWeight,h,hedge,mul_pos_iff_of_pos_left hb]
    · simp [maskedWeight,h]

/-- Zero compressed coefficient when no active slot of this observation's
own agent lies in the component. -/
theorem masked_compress_entry_zero (G : SimpleGraph A) (agent : ι → A)
    (coord : ι → R) (rowAgent : ρ → A)
    (H : Matrix ρ ι ℝ) (hlocal : ∀ r i, rowAgent r ≠ agent i → H r i = 0)
    (r : ρ) (i : ι)
    (hnone : ∀ j, (maskedGraph G agent coord).connectedComponentMk j =
      (maskedGraph G agent coord).connectedComponentMk i → rowAgent r ≠ agent j) :
    letI : Fintype (maskedGraph G agent coord).ConnectedComponent := Fintype.ofFinite _
    letI : DecidableEq (maskedGraph G agent coord).ConnectedComponent := Classical.decEq _
    compress H (maskedGraph G agent coord).connectedComponentMk r
      ((maskedGraph G agent coord).connectedComponentMk i) = 0 := by
  classical
  unfold compress
  apply sum_eq_zero
  intro j _
  by_cases hj : (maskedGraph G agent coord).connectedComponentMk j =
      (maskedGraph G agent coord).connectedComponentMk i
  · simp [hj,hlocal r j (hnone j hj)]
  · simp [hj]

/-- Exact component indicator matrix and compression factorization. -/
noncomputable def indicator [DecidableEq κ] (c : ι → κ) : Matrix ι κ ℝ :=
  fun i k => if c i = k then 1 else 0

theorem compress_eq_mul_indicator [DecidableEq κ] (H : Matrix ρ ι ℝ) (c : ι → κ) :
    compress H c = H * indicator c := by
  ext r k
  simp [compress,indicator,Matrix.mul_apply,mul_ite]

/-- Left-multiplication by any invertible whitening matrix leaves the
compressed ordinary rank exactly unchanged. -/
theorem compress_whitening_rank [DecidableEq κ] [DecidableEq ρ]
    (T : Matrix ρ ρ ℝ) (hT : IsUnit T.det) (H : Matrix ρ ι ℝ) (c : ι → κ) :
    (compress (T*H) c).rank = (compress H c).rank := by
  simp only [compress_eq_mul_indicator,Matrix.mul_assoc]
  exact Matrix.rank_mul_eq_right_of_isUnit_det T (H*indicator c) hT

/-- Final exact CIRFE rank criterion with an arbitrary invertible whitening
factor, so the tested compressed matrix is the original unwhitened H. -/
theorem masked_cirfe_a5_whitening_iff [DecidableEq R] [DecidableEq ρ]
    (G : SimpleGraph A) (w : A → A → ℝ)
    (hw : ∀ i j, 0 ≤ w i j) (hedge : ∀ i j, G.Adj i j ↔ 0 < w i j)
    (b : ℝ) (hb : 0 < b) (agent : ι → A) (coord : ι → R)
    (T : Matrix ρ ρ ℝ) (hT : IsUnit T.det) (H : Matrix ρ ι ℝ) :
    letI : Fintype (maskedGraph G agent coord).ConnectedComponent := Fintype.ofFinite _
    letI : DecidableEq (maskedGraph G agent coord).ConnectedComponent := Classical.decEq _
    (∃ a : ℝ, 0 < a ∧ ∀ x : ι → ℝ, a * sqNorm x ≤
      totalEnergy (maskedWeight w b agent coord) (T*H) x) ↔
    (compress H (maskedGraph G agent coord).connectedComponentMk).rank =
      Fintype.card (maskedGraph G agent coord).ConnectedComponent := by
  classical
  letI : Fintype (maskedGraph G agent coord).ConnectedComponent := Fintype.ofFinite _
  rw [← compress_whitening_rank T hT H (maskedGraph G agent coord).connectedComponentMk]
  exact masked_cirfe_a5_iff G w hw hedge b hb agent coord (T*H)

#print axioms masked_cirfe_a5_whitening_iff
#print axioms compress_whitening_rank
#print axioms masked_compress_entry_zero
#print axioms masked_cirfe_a5_iff
#print axioms masked_compress_entry
#print axioms coercive_iff_trivial
#print axioms a5_iff_full_component_rank
#print axioms a5_iff_graph_component_rank

#print axioms edgeEnergy_zero_iff
#print axioms edgeEnergy_zero_component_iff
#print axioms compress_mulVec
#print axioms totalEnergy_zero_iff
#print axioms fullRank_iff_trivial_mulVec
#print axioms totalEnergy_trivial_iff_rank
end CIRFEA5
