import Counterexample
import Registers

/-!
# Hilbert space inside a quotient of C[0, ω^ω]

Finite records cover all coherent outputs at each scale. At a fixed input,
replace each value incompatible with any coherent output by zero. This
operation preserves visibility, so it can precede ordinal parameterization.
It ensures uniform decay at late levels on the entire ordinal interval.
-/

open Set Filter Topology TopologicalSpace
noncomputable section
namespace Predictor
set_option maxHeartbeats 1400000

theorem secureRecord {B : Set Seq} (h : Recorded B) :
    ∃ m, ∃ f : O → Seq, Continuous f ∧
      (∀ z ∈ B, ∃ u ≤ height m, f u = z) ∧
      (∀ u k, f u k = 0 ∨ ∃ z ∈ B, f u k = z k) := by
  classical
  obtain ⟨m,G,hG,hg⟩ := h
  let keep (k : ℕ) (t : ℝ) := if (∃ z ∈ B, t = z k) then t else 0
  let H (S : Finset ℕ) (k : ℕ) := keep k (G S k)
  have hh : Visible H := by
    intro k
    obtain ⟨N,hN⟩ := hG k
    exact ⟨N,fun S T hst => congrArg (keep k) (hN S T hst)⟩
  obtain ⟨f,hf,hcover,hrange⟩ := readOrdinal m H hh
  refine ⟨m,f,hf,?_,?_⟩
  · intro z hz
    obtain ⟨S,hs,hs'⟩ := hg z hz
    obtain ⟨u,hu,hu'⟩ := hcover S hs
    refine ⟨u,hu,?_⟩
    rw [hu']
    funext k
    unfold H keep
    rw [hs',ite_eq_left (show ∃ v ∈ B, z k = v k from ⟨z,hz,rfl⟩)]
  · intro u k
    obtain ⟨S,hs⟩ := hrange u
    rw [hs]
    unfold H keep
    by_cases he : ∃ z ∈ B, G S k = z k
    · rw [ite_eq_left he]
      exact Or.inr he
    · rw [ite_eq_right he]
      exact Or.inl rfl

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (y : ℕ → H)

theorem codeModel [CompleteSpace H] (hy : ∀ i, ‖y i‖ ≤ 1) {δ : ℝ} (hd : 0 < δ) :
    ∃ A : Set Seq, Recorded A ∧ ∀ b : H →L[ℝ] ℝ, ‖b‖ = 1 →
      ∃ f ∈ A, ∀ i, |b (y i) - f i| ≤ δ := by
  obtain ⟨m, hm⟩ := exists_nat_gt (1/δ^2)
  rw [div_lt_iff₀ (sq_pos_of_pos hd)] at hm
  refine ⟨codes y δ m, codesRecorded y δ m, ?_⟩
  intro b hb
  obtain ⟨x, rfl⟩ := (InnerProductSpace.toDual ℝ H).surjective b
  have hx : ‖x‖ = 1 := ((InnerProductSpace.toDual ℝ H).norm_map x).symm.trans hb
  obtain ⟨f, hf, -, he⟩ := greedy y hy hd m x 0 (by rw [hx, one_pow]; exact hm)
  exact ⟨f,hf,fun i => he i (Nat.zero_le i)⟩

theorem ordinalRows (hy : ∀ k, ‖y k‖ < 1) {A : ℕ → Set Seq}
    (hA : ∀ n, Recorded (A n)) :
    ∃ F : Stage → Seq, Continuous F ∧ (∀ x k, |F x k| ≤ 1) ∧
      ∀ n, ∀ z ∈ coherent y A n, ∃ x, F x = z := by
  have hb (n : ℕ) : Recorded (coherent y A n) := by
    apply subRecord (rowsRecorded hA n)
    rintro _ ⟨b,f,ht,rfl⟩
    exact outputMem (fun i => (ht.2 i).1) _
  choose m f hf hc hr using fun n => secureRecord (hb n)
  obtain ⟨a,ha⟩ := limitBlocks m
  have ht : ∀ k, ∀ ε : ℝ, 0 < ε → ∃ N, ∀ n ≥ N, ∀ u ≤ height (m n),
      |f n u k - (0:Seq) k| < ε := by
    intro k ε hε
    obtain ⟨N,hN⟩ := uniformTail hy A k hε
    refine ⟨N,?_⟩
    intro n hn u _
    rcases hr n u k with h|⟨z,hz,h⟩
    · simpa [h] using hε
    · simpa [h] using hN n hn z hz
  obtain ⟨F,hF,_,hfull,hrange⟩ := assemble ha _ f hf ht
  refine ⟨fun x => F x.val,hF.comp continuous_subtypeVal,?_,?_⟩
  · intro x k
    change |F x.val k| ≤ 1
    rcases hrange x.val with h|⟨n,u,_,h⟩
    · simp [h]
    · rw [h]
      rcases hr n u k with hz|⟨z,hz,he⟩
      · simp [hz]
      · rw [he]
        obtain ⟨b,g,_,rfl⟩ := hz
        exact Clipping.unitClip _
  · intro n z hz
    obtain ⟨u,hu,he⟩ := hc n z hz
    obtain ⟨v,hv,hv'⟩ := hfull n u hu
    exact ⟨⟨v,hv⟩,hv'.trans he⟩

theorem ordinalOccurrence [CompleteSpace H]
    (hy : ∀ k, ‖y k‖ < 1) (hd : Pairing.DenseSphere y) :
    ∃ N : Submodule ℝ C(Stage,ℝ), IsClosed (N : Set C(Stage,ℝ)) ∧
      Nonempty (H →ₗᵢ[ℝ] (C(Stage,ℝ) ⧸ N)) := by
  choose A hA hmodel using fun n => codeModel y (fun k => (hy k).le)
    (show 0 < scale n by unfold scale; positivity)
  obtain ⟨F,hF,hunit,hcover⟩ := ordinalRows y hy hA
  let e (k : ℕ) : C(Stage,ℝ) := ⟨fun x => F x k, (continuous_apply k).comp hF⟩
  have he (k : ℕ) : ‖e k‖ ≤ 1 := by
    rw [ContinuousMap.norm_le _ zero_le_one]
    intro x
    rw [Real.norm_eq_abs]
    exact hunit x k
  suffices hp : Pairing.Exact e y by
    obtain ⟨M,hM,Q,-,-,-,-,hN,⟨J⟩⟩ := Pairing.subquotient he hd hp
    obtain ⟨I⟩ := ambientEmbedding M Q.ker
    exact ⟨Q.ker.map M.subtype, kernelClosed M Q.ker hM hN,
      ⟨I.comp J.symm.toLinearIsometry⟩⟩
  intro b hb
  choose f hf herr using fun i => hmodel i b hb
  have ht : tracks y A b f := ⟨hb, fun i => ⟨hf i,herr i⟩⟩
  choose x hx using fun i => hcover i (output f i) ⟨b,f,ht,rfl⟩
  let eval (i : ℕ) : C(Stage,ℝ) →L[ℝ] ℝ := ContinuousMap.evalCLM ℝ (x i)
  refine Clipping.average e (fun k => b (y k)) eval ?_ ?_
  · intro i
    refine (eval i).opNorm_le_bound zero_le_one ?_
    intro g
    rw [one_mul]
    exact ContinuousMap.norm_coe_le_norm g (x i)
  · intro k
    obtain ⟨r,a,h,h0,hsig⟩ := fitsOutput (fun i => herr i k)
    refine ⟨r,a,h,h0,?_,fun i => (congrFun (hx i) k).trans (hsig i)⟩
    rw [h0, ← Real.norm_eq_abs]
    have hle := b.le_opNorm (y k)
    rw [hb, one_mul] at hle
    exact hle.trans (hy k).le

theorem ordinalHilbert (X : Type*) [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    [CompleteSpace X] [SeparableSpace X] :
    ∃ N : Submodule ℝ C(Stage,ℝ), IsClosed (N : Set C(Stage,ℝ)) ∧
      Nonempty (X →ₗᵢ[ℝ] (C(Stage,ℝ) ⧸ N)) := by
  obtain ⟨v,hv,hd⟩ := directions (H := X)
  exact ordinalOccurrence v hv hd

/-- A quotient of C[0, ω^ω] containing ℓ² isometrically and failing
c₀-saturation. Stage is the closed initial segment of Ordinal.{0} through
ω^ω, equipped with the subspace topology from ordinal order topology. -/
theorem odellOrdinal :
    ∃ N : Submodule ℝ C(Stage,ℝ), ∃ _ : IsClosed (N : Set C(Stage,ℝ)),
      Nonempty (Square →ₗᵢ[ℝ] (C(Stage,ℝ) ⧸ N)) ∧ ¬ Saturated (C(Stage,ℝ) ⧸ N) := by
  have hs : SeparableSpace Square := squareSeparable
  obtain ⟨N,hN,⟨J⟩⟩ := ordinalHilbert Square
  exact ⟨N,hN,⟨J⟩,notSaturated J⟩

end Predictor

#print axioms Predictor.secureRecord
#print axioms Predictor.codeModel
#print axioms Predictor.ordinalRows
#print axioms Predictor.ordinalOccurrence
#print axioms Predictor.ordinalHilbert
#print axioms Predictor.odellOrdinal
