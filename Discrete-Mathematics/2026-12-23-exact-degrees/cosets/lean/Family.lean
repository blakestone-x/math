import Coverage

/-! An unbounded progression of counterexamples. Keep one exceptional
layer and partition each remaining layer into 48 cosets. -/
namespace Packing49
open scoped Pointwise
noncomputable section
variable (L : Type) [Group L] [Finite L]

abbrev Labels := Fin 49 ⊕ ({x : L // x ≠ 1} × (G ⧸ subgroup 0))

private theorem count : Nat.card (Labels L) = 48*Nat.card L+1 := by
  classical
  have : Finite G := (Nat.card_pos_iff.mp (show 0 < Nat.card G by rw [order]; decide)).2
  let := Fintype.ofFinite L
  have left : Nat.card {x : L // x ≠ 1} = Nat.card L - 1 := by
    rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
    simp
  have right : Nat.card (G ⧸ subgroup 0) = 48 := by
    rw [← Subgroup.index_eq_card,actualIndex]
    decide
  unfold Labels
  rw [Nat.card_sum,Nat.card_prod,Nat.card_fin,left,right]
  have : 0 < Nat.card L := Nat.card_pos
  omega

private def rep : Labels L → G × L
  | .inl i => (base i,1)
  | .inr (a,c) => (Quotient.out c,a.val)

private def sub : Labels L → Subgroup G
  | .inl i => subgroup i
  | .inr _ => subgroup 0

private def U (i : Labels L) : Subgroup (G × L) := (sub L i).prod ⊥

omit [Finite L] in
private theorem layer (i : Labels L) (x : G × L) (h : x ∈ rep L i • (U L i : Set (G × L))) :
    x.1 ∈ (rep L i).1 • (sub L i : Set G) ∧ (rep L i).2 = x.2 := by
  obtain ⟨a,ha,rfl⟩ := Set.mem_smul_set.mp h
  change a ∈ U L i at ha
  obtain ⟨h1,h2⟩ := Subgroup.mem_prod.mp ha
  have e : a.2 = 1 := h2
  exact ⟨Set.mem_smul_set.mpr ⟨a.1,h1,rfl⟩,show (rep L i).2 = (rep L i).2 * a.2 by rw [e,mul_one]⟩

omit [Finite L] in
private theorem distinct (i j : Labels L) (h : i ≠ j) :
    Disjoint (rep L i • (U L i : Set (G × L))) (rep L j • (U L j : Set (G × L))) := by
  apply Set.disjoint_left.mpr
  intro x hi hj
  obtain ⟨si,li⟩ := layer L i x hi
  obtain ⟨sj,lj⟩ := layer L j x hj
  have eq := li.trans lj.symm
  apply h
  rcases i with i|⟨a,c⟩ <;> rcases j with j|⟨b,d⟩
  · exact congrArg Sum.inl (Fin.ext ((separated i _ si).symm.trans (separated j _ sj)))
  · exact (b.property eq.symm).elim
  · exact (a.property eq).elim
  · have same (c : G ⧸ subgroup 0) (h : x.1 ∈ Quotient.out c • (subgroup 0 : Set G)) :
        QuotientGroup.mk x.1 = c := by
      have h' : (Quotient.out c)⁻¹ * x.1 ∈ subgroup 0 :=
        Set.mem_smul_set_iff_inv_smul_mem.mp h
      exact (QuotientGroup.eq.mpr h').symm.trans (QuotientGroup.out_eq' c)
    exact congrArg Sum.inr (Prod.ext (Subtype.ext eq) ((same c si).symm.trans (same d sj)))

omit [Finite L] in
private theorem gcds (i j : Labels L) (h : i ≠ j) :
    Nat.gcd (U L i).index (U L j).index = 48*Nat.card L := by
  unfold U
  rw [Subgroup.index_prod,Subgroup.index_prod,Subgroup.index_bot,Nat.gcd_mul_right]
  apply congrArg (· * Nat.card L)
  have num : ∀ x y : Fin 49, x ≠ y → Nat.gcd (idx x) (idx y) = 48 := by decide +kernel
  have right : ∀ x : Fin 49, Nat.gcd (idx x) (idx 0) = 48 := by decide +kernel
  rcases i with i|i <;> rcases j with j|j <;> simp only [sub,actualIndex]
  · exact num i j (fun e => h (congrArg Sum.inl e))
  · exact right i
  · rw [Nat.gcd_comm];exact right j
  · exact right 0

theorem family :
    Nat.card (G × L) = 288*Nat.card L ∧
    ∃ (a : Fin (48*Nat.card L+1) → G × L)
      (H : Fin (48*Nat.card L+1) → Subgroup (G × L)),
      (∀ i, (H i).FiniteIndex) ∧
      (∀ i j, i ≠ j → Disjoint (a i • (H i : Set (G × L))) (a j • (H j : Set (G × L)))) ∧
      ∀ i j, i ≠ j → Nat.gcd (H i).index (H j).index = 48*Nat.card L := by
  have : Finite G := (Nat.card_pos_iff.mp (show 0 < Nat.card G by rw [order]; decide)).2
  have : Finite (Labels L) := (Nat.card_pos_iff.mp (show 0 < Nat.card (Labels L) by rw [count]; omega)).2
  let e := (Finite.equivFinOfCardEq (count L)).symm
  exact ⟨by rw [Nat.card_prod,order],fun i => rep L (e i),fun i => U L (e i),
    fun i => inferInstance,fun i j h => distinct L _ _ (e.injective.ne h),
    fun i j h => gcds L _ _ (e.injective.ne h)⟩
#print axioms family
end
end Packing49
