import PairAverage
open scoped BigOperators
namespace CaputoPair
open CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A]
theorem pairSum_two {f : A→A→ℝ} (hf : Harmonic f) {x y : A} (hxy : x≠y) :
    pairSum f ({x,y}:Finset A)=2*f x y := by
  unfold pairSum
  simp [Finset.sum_insert, hxy,hf.1 y x,hf.2.1]
  ring
noncomputable def cliqueScore (f : A→A→ℝ) (S : Finset A) : ℝ :=
  |pairSum f S|/((S.card:ℝ)-1)
theorem cliqueScore_max (K : ℕ) (hK : 2≤K) {f : A→A→ℝ} (hf : Harmonic f)
    (hnonzero : ∃ x y,f x y≠0) :
    ∃ S : Finset A,2≤S.card ∧ S.card≤K ∧ 0<cliqueScore f S ∧
      (∀ B : Finset A,B.card≤K→|pairSum f B|≤cliqueScore f S*((B.card-1:ℕ):ℝ)) := by
  classical
  obtain ⟨x,y,hxy⟩ := hnonzero
  have hne : x≠y := by intro he; subst y; exact hxy (hf.2.1 x)
  let C := ((Finset.univ : Finset A).powerset.filter (fun S=>2≤S.card ∧ S.card≤K))
  have h2 : ({x,y}:Finset A)∈C := by simp [C,hne,hK]
  obtain ⟨S,hS,hmax⟩ := Finset.exists_max_image C (cliqueScore f) ⟨_,h2⟩
  have h2pos : 0<cliqueScore f ({x,y}:Finset A) := by
    unfold cliqueScore
    rw [pairSum_two hf hne]
    simp [hne,abs_mul,abs_pos.mpr hxy]
  have hSpos := h2pos.trans_le (hmax _ h2)
  have hSc := (Finset.mem_filter.mp hS).2
  refine ⟨S,hSc.1,hSc.2,hSpos,?_⟩
  intro B hBK
  by_cases hB : 2≤B.card
  · have hBC : B∈C := by simp [C,hB,hBK]
    have hle := hmax B hBC
    unfold cliqueScore at hle
    have hbpos : (0:ℝ)<(B.card:ℝ)-1 := by
      have h' : (1:ℝ)<B.card := by exact_mod_cast (show 1<B.card by omega)
      linarith
    have hl := (div_le_iff₀ hbpos).mp hle
    unfold cliqueScore
    rw [Nat.cast_sub (by omega)]
    simpa using hl
  · have hcard : B.card≤1 := by omega
    have hzero : pairSum f B=0 := by
      unfold pairSum
      apply Finset.sum_eq_zero
      intro i hi
      apply Finset.sum_eq_zero
      intro j hj
      have hij : j=i := by
        by_contra hne
        have h2' : ({i,j}:Finset A).card≤B.card := Finset.card_le_card (by intro k hk; simp at hk; rcases hk with rfl|rfl <;> assumption)
        simp [Ne.symm hne] at h2'
        omega
      subst j
      exact hf.2.1 i
    simp [hzero,show B.card-1=0 by omega]
end CaputoPair

#print axioms CaputoPair.pairSum_two
#print axioms CaputoPair.cliqueScore
#print axioms CaputoPair.cliqueScore_max
