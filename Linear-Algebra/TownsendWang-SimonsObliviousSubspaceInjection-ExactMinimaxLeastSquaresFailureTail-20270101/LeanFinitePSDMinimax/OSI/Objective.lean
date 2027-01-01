import OSI.Minimizer
open scoped BigOperators Matrix
namespace OSI
noncomputable def residual {d : ℕ} (v f : Fin d→ℝ) (i : Idx d) : ℝ :=
  match i with
  | none => -1
  | some j => f j-v j
noncomputable def sketchError {d : ℕ} (S : Matrix (Idx d) (Idx d) ℝ) (v f : Fin d→ℝ) : ℝ :=
  ∑ l,(∑ i,residual v f i*S i l)^2

theorem squared_sketch_gram {d : ℕ} (S G : Matrix (Idx d) (Idx d) ℝ)
    (hG : ∀ i k,(∑ l,S i l*S k l)=G i k) (r : Idx d→ℝ) :
    (∑ l,(∑ i,r i*S i l)^2)=∑ i,∑ k,r i*G i k*r k := by
  classical
  calc
    _ = ∑ l,∑ i,∑ k,r i*(S i l*S k l)*r k := by
      apply Finset.sum_congr rfl; intro l _
      rw [pow_two,Finset.sum_mul]
      apply Finset.sum_congr rfl; intro i _
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl; intro k _; ring
    _ = ∑ i,∑ k,∑ l,r i*(S i l*S k l)*r k := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl; intro i _
      rw [Finset.sum_comm]
    _ = _ := by
      apply Finset.sum_congr rfl; intro i _
      apply Finset.sum_congr rfl; intro k _
      rw [←Finset.sum_mul,←Finset.mul_sum,hG]

theorem sketchError_eq_gramError {d : ℕ} (S G : Matrix (Idx d) (Idx d) ℝ)
    (hG : ∀ i k,(∑ l,S i l*S k l)=G i k) (v f : Fin d→ℝ) :
    sketchError S v f=gramError G v f := by
  rw [sketchError,squared_sketch_gram S G hG]
  unfold gramError
  rw [Fintype.sum_option]
  simp only [residual,Fintype.sum_option,neg_mul,one_mul,mul_neg,neg_neg,mul_one]
  have hsym (i : Fin d) : G none (some i)=G (some i) none := by
    rw [←hG,←hG]
    apply Finset.sum_congr rfl; intro l _; ring
  simp only [hsym,Finset.sum_add_distrib,Finset.sum_neg_distrib]
  have hcomm : (∑ i : Fin d,G (some i) none*(f i-v i))=∑ i,(f i-v i)*G (some i) none := by
    apply Finset.sum_congr rfl; intro i _; ring
  rw [hcomm]
  ring

theorem fitted_minimizes_actual_sketch {d : ℕ} (hd : 0<d) {α δ p : ℝ}
    (ha : 0<α) (hb : 0<beta α δ) (hp : 0<p) (h : p<1-δ)
    (bad : ℝ) (j0 : Fin d) (a : Atom d) (f' : Fin d→ℝ) :
    sketchError (sketchLaw α δ p a) (trueFit j0 bad) (fitted α δ p bad j0 a)  ≤ 
    sketchError (sketchLaw α δ p a) (trueFit j0 bad) f' := by
  by_cases hne : a=none
  · subst a; simp [sketchError,sketchLaw]
  · rw [sketchError_eq_gramError _ _ (law_gram hd ha hb hp h a),
      sketchError_eq_gramError _ _ (law_gram hd ha hb hp h a)]
    exact fitted_minimizes_good hd ha hb hp h bad j0 a hne f'
end OSI

#print axioms OSI.squared_sketch_gram
#print axioms OSI.sketchError_eq_gramError
#print axioms OSI.fitted_minimizes_actual_sketch
