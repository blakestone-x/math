import Model

/-!
# Isometric inclusion of a separable real Hilbert space in an actual quotient

The compactum will be a subset of the countable product of real lines with
the subspace topology.  We transfer the quotient of a closed span to an
isometric subspace of the quotient of the entire function space.
-/

open Set Filter Topology Metric TopologicalSpace
noncomputable section
namespace Predictor
set_option maxHeartbeats 1200000

section Quotients

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (M : Submodule ℝ V) (N : Submodule ℝ M)

theorem kernelClosed (hM : IsClosed (M : Set V)) (hN : IsClosed (N : Set M)) :
    IsClosed (N.map M.subtype : Set V) :=
  hM.isClosedEmbedding_subtypeVal.isClosedMap _ hN

theorem ambientEmbedding : Nonempty ((M ⧸ N) →ₗᵢ[ℝ] (V ⧸ N.map M.subtype)) := by
  let K := N.map M.subtype
  let A := K.mkQ.comp M.subtype
  have hA : N ≤ A.ker := by
    intro v hv
    change Submodule.Quotient.mk (v : V) = (0 : V ⧸ K)
    exact (Submodule.Quotient.mk_eq_zero K).mpr (Submodule.mem_map_of_mem hv)
  let T := N.liftQ A hA
  have hT (v : M) : T (Submodule.Quotient.mk v) = K.mkQ (v : V) := rfl
  refine ⟨⟨T, ?_⟩⟩
  intro q
  apply le_antisymm
  · apply le_of_forall_pos_le_add
    intro ε hε
    obtain ⟨v, eq, hv⟩ := Submodule.Quotient.norm_mk_lt q hε
    have heq : T q = K.mkQ (v : V) := (congrArg T eq.symm).trans (hT v)
    change ‖T q‖ ≤ _
    rw [heq]
    exact (Submodule.Quotient.norm_mk_le K (v : V)).trans hv.le
  · apply le_of_forall_pos_le_add
    intro ε hε
    obtain ⟨x, eq, hx⟩ := Submodule.Quotient.norm_mk_lt (T q) hε
    obtain ⟨v, rfl⟩ := Submodule.Quotient.mk_surjective N q
    rw [hT, Submodule.mkQ_apply] at eq
    obtain ⟨w, hw, hw'⟩ := Submodule.mem_map.mp ((Submodule.Quotient.eq K).mp eq)
    have hrep : ((w + v : M) : V) = x := by
      change M.subtype w + (v : V) = x
      rw [hw', sub_add_cancel]
    have same : (Submodule.Quotient.mk (w + v) : M ⧸ N) = Submodule.Quotient.mk v :=
      (Submodule.Quotient.eq N).mpr (by simpa using hw)
    have le : ‖(Submodule.Quotient.mk v : M ⧸ N)‖ ≤ ‖x‖ := by
      rw [← same, ← hrep]
      exact Submodule.Quotient.norm_mk_le _ _
    exact le.trans hx.le

end Quotients

def Occurs (K : Set Seq) (H : Type*) [NormedAddCommGroup H] [NormedSpace ℝ H]
    [CompactSpace K] : Prop :=
  ∃ N : Submodule ℝ C(K,ℝ), IsClosed (N : Set C(K,ℝ)) ∧
    Nonempty (H →ₗᵢ[ℝ] (C(K,ℝ) ⧸ N))

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]

omit [CompleteSpace H] in
theorem directions [SeparableSpace H] :
    ∃ y : ℕ → H, (∀ n, ‖y n‖ < 1) ∧ Pairing.DenseSphere y := by
  let U := Metric.ball (0:H) 1
  have hU : Nonempty U := ⟨⟨0, Metric.mem_ball_self zero_lt_one⟩⟩
  let y : ℕ → H := fun n => (denseSeq U n : H)
  refine ⟨y, ?_, ?_⟩
  · intro n
    have hn : y n ∈ Metric.ball 0 1 := (denseSeq U n).property
    rw [Metric.mem_ball, dist_zero_right] at hn
    exact hn
  · intro x hx ε hε
    have hc : x ∈ closure U := by
      unfold U
      rw [closure_ball 0 one_ne_zero]
      simpa [Metric.mem_closedBall] using hx.le
    obtain ⟨z, hz, hnear⟩ := Metric.mem_closure_iff.mp hc (ε/2) (half_pos hε)
    obtain ⟨n, hn⟩ := (denseRange_denseSeq U).exists_dist_lt ⟨z,hz⟩ (half_pos hε)
    change dist z (y n) < ε/2 at hn
    refine ⟨n, ?_⟩
    rw [← dist_eq_norm]
    exact (dist_triangle _ z _).trans_lt (by linarith)

theorem occurrence (y : ℕ → H) (hy : ∀ k, ‖y k‖ < 1) (hd : Pairing.DenseSphere y) :
    ∃ K : Set Seq, ∃ _ : CompactSpace K, K.Countable ∧ Occurs K H := by
  choose A hA hmodel using fun n => model y (fun k => (hy k).le)
    (show 0 < scale n by unfold scale; positivity)
  let K := space y A
  have hK : CompactSpace K := isCompact_iff_compactSpace.mp (spaceCompact y A)
  refine ⟨K,hK,spaceCountable hy hA,?_⟩
  let e (k : ℕ) : C(K,ℝ) :=
    ⟨fun z => z.val k, (continuous_apply k).comp continuous_subtypeVal⟩
  have he (k : ℕ) : ‖e k‖ ≤ 1 := by
    rw [ContinuousMap.norm_le _ zero_le_one]
    intro z
    rw [Real.norm_eq_abs]
    exact spaceBound z.property _
  suffices hp : Pairing.Exact e y by
    obtain ⟨M,hM,Q,-,-,-,-,hN,⟨J⟩⟩ := Pairing.subquotient he hd hp
    obtain ⟨I⟩ := ambientEmbedding M Q.ker
    exact ⟨Q.ker.map M.subtype, kernelClosed M Q.ker hM hN,
      ⟨I.comp J.symm.toLinearIsometry⟩⟩
  intro b hb
  choose f hf herr using fun i => hmodel i b hb
  have ht : tracks y A b f := ⟨hb, fun i => ⟨hf i,herr i⟩⟩
  have hmem (i : ℕ) : output f i ∈ K := by
    apply subset_closure
    exact Set.mem_iUnion.mpr ⟨i,b,f,ht,rfl⟩
  let eval (i : ℕ) : C(K,ℝ) →L[ℝ] ℝ := ContinuousMap.evalCLM ℝ ⟨output f i,hmem i⟩
  refine Clipping.average e (fun k => b (y k)) eval ?_ ?_
  · intro i
    refine (eval i).opNorm_le_bound zero_le_one ?_
    intro g
    rw [one_mul]
    exact ContinuousMap.norm_coe_le_norm g ⟨output f i,hmem i⟩
  · intro k
    obtain ⟨r,a,h,h0,hsig⟩ := fitsOutput (fun i => herr i k)
    refine ⟨r,a,h,h0,?_,hsig⟩
    rw [h0, ← Real.norm_eq_abs]
    have hle := b.le_opNorm (y k)
    rw [hb, one_mul] at hle
    exact hle.trans (hy k).le

theorem hilbert (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] [SeparableSpace H] :
    ∃ K : Set Seq, ∃ _ : CompactSpace K, K.Countable ∧
      MetrizableSpace K ∧ T2Space K ∧ Occurs K H := by
  obtain ⟨y,hy,hd⟩ := directions (H := H)
  obtain ⟨K, hK, hc, ho⟩ := occurrence y hy hd
  exact ⟨K,hK,hc,inferInstance,inferInstance,ho⟩

abbrev Square := lp (fun _ : ℕ => ℝ) 2

theorem squareSeparable : SeparableSpace Square := by
  let B : HilbertBasis ℕ ℝ Square := .ofRepr (.refl ℝ Square)
  have h := ((Set.countable_range B).isSeparable.span (R := ℝ)).closure
  rw [← Submodule.topologicalClosure_coe, B.dense_span] at h
  exact isSeparable_univ_iff.mp h

theorem squareInfinite : ¬ FiniteDimensional ℝ Square := by
  intro hf
  let B : HilbertBasis ℕ ℝ Square := .ofRepr (.refl ℝ Square)
  exact (Infinite.not_finite B.orthonormal.linearIndependent.finite)

theorem squareInQuotient :
    ∃ K : Set Seq, ∃ _ : CompactSpace K, K.Countable ∧
      MetrizableSpace K ∧ T2Space K ∧ Occurs K Square := by
  have hs : SeparableSpace Square := squareSeparable
  exact hilbert Square

end Predictor

#print axioms Predictor.kernelClosed
#print axioms Predictor.ambientEmbedding
#print axioms Predictor.directions
#print axioms Predictor.occurrence
#print axioms Predictor.hilbert
#print axioms Predictor.squareSeparable
#print axioms Predictor.squareInfinite
#print axioms Predictor.squareInQuotient
