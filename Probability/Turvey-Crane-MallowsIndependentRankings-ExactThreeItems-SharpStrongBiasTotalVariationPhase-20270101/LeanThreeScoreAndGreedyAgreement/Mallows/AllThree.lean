import Mallows.Three
open scoped BigOperators
namespace Mallows
noncomputable def tilt (q : ℝ) := if q ≤ 1 then q else 1/q
noncomputable def allScore (q : ℝ) (i : Fin 2) (j : Fin 5) (k : Fin 2) (l : Fin 3) : ℤ :=
  if q ≤ 1 then score i j k l else -score i j k l
noncomputable def allEvent (q : ℝ) (a b c : Fin 3) :=
  ∑ i : Fin 2, ∑ j : Fin 5, ∑ k : Fin 2,
    if allScore q i j k a < allScore q i j k b ∧ allScore q i j k b < allScore q i j k c
    then mass1 (tilt q) i*mass2 (tilt q) j*mass3 (tilt q) k else 0
theorem allEvent_eq {q : ℝ} (a b c : Fin 3) :
    allEvent q a b c= if q ≤ 1 then event q a b c else event (1/q) c b a := by
  unfold allEvent tilt allScore event
  split
  · simp
  · simp [and_comm]
theorem Z_recip {q : ℝ} (hq : 0<q) : Z (1/q)=Z q/q^3 := by
  unfold Z
  field_simp
  ring
theorem exact_three_all_positive {q : ℝ} (hq : 0<q) :
    (∀ i, 0 ≤ mass1 (tilt q) i) ∧ (∀ i, 0 ≤ mass2 (tilt q) i) ∧
    (∀ i, 0 ≤ mass3 (tilt q) i) ∧
    (∑ i : Fin 2, mass1 (tilt q) i)=1 ∧ (∑ i : Fin 5, mass2 (tilt q) i)=1 ∧
    (∑ i : Fin 2, mass3 (tilt q) i)=1 ∧
    (∀ i j k, Function.Injective (allScore q i j k)) ∧
    allEvent q 0 1 2=1/Z q ∧ allEvent q 0 2 1=q/Z q ∧ allEvent q 1 0 2=q/Z q ∧
    allEvent q 1 2 0=q^2/Z q ∧ allEvent q 2 0 1=q^2/Z q ∧ allEvent q 2 1 0=q^3/Z q := by
  have ht : 0<tilt q := by unfold tilt; split <;> positivity
  have ht' : tilt q ≤ 1 := by
    unfold tilt
    split
    · assumption
    · rw [div_le_one hq]; linarith
  obtain ⟨h1,h2,h3,h4,h5,h6,hi,a,b,c,d,e,f⟩ := exact_three ht ht'
  refine ⟨h1,h2,h3,h4,h5,h6,?_,?_⟩
  · intro i j k l l' he
    unfold allScore at he
    split at he
    · exact tie_free i j k he
    · exact tie_free i j k (neg_injective he)
  simp only [allEvent_eq]
  by_cases H : q ≤ 1
  · simp [tilt,H] at a b c d e f
    simp [H,a,b,c,d,e,f]
  · simp [tilt,H] at a b c d e f
    have zr : Z q⁻¹=Z q/q^3 := by simpa [one_div] using Z_recip hq
    simp only [H,if_false,one_div,f,e,d,c,b,a,zr]
    have hZ := (Zpos hq).ne'
    repeat' constructor
    all_goals field_simp
end Mallows

#print axioms Mallows.allEvent_eq
#print axioms Mallows.Z_recip
#print axioms Mallows.exact_three_all_positive
