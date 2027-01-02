import Complement
open scoped BigOperators
namespace BapatFischer
open BapatWedge
variable {I B : Type*} [Fintype I] [LinearOrder I] [Fintype B] [LinearOrder B]
theorem rest_card_le (p : I×I) : Fintype.card (Rest p)≤Fintype.card I :=
  Fintype.card_le_of_injective Subtype.val Subtype.val_injective
noncomputable def fullCoefficient (v : I→B→ℝ) (c : B→Fin (Fintype.card I+1)) : ℝ :=
  coefficient (Fintype.card I) le_rfl v c
noncomputable def restCoefficient (v : I→B→ℝ) (p : I×I) (c : B→Fin (Fintype.card I+1)) : ℝ :=
  coefficient (Fintype.card I) (rest_card_le p) (fun i : Rest p=>v i.1) c
noncomputable def fischerNorm (v : I→B→ℝ) : ℝ :=
  ∑ c : B→Fin (Fintype.card I+1),(factorialCode c:ℝ)*(fullCoefficient v c)^2
noncomputable def wedgeCoefficient (v : I→B→ℝ) (ab : B×B) (c : B→Fin (Fintype.card I+1)) : ℝ :=
  ∑ p∈(orderedPairs : Finset (I×I)),wedgeComp (v p.1) (v p.2) ab.1 ab.2*restCoefficient v p c
noncomputable def fischerWedgeNorm (v : I→B→ℝ) : ℝ :=
  ∑ ab∈(orderedPairs : Finset (B×B)),∑ c : B→Fin (Fintype.card I+1),
    (factorialCode c:ℝ)*(wedgeCoefficient v ab c)^2
omit [LinearOrder B] in
theorem gram_permanent_pairing (v : I→B→ℝ) : pairPermanent v v=(gram v).permanent := by
  calc
    _ = qPermanent (gram v) 1 := by simp [pairPermanent,qPermanent,weight,gram,dot]
    _ = _ := qPermanent_one _
theorem fischerNorm_eq_permanent (v : I→B→ℝ) : fischerNorm v=(gram v).permanent := by
  unfold fischerNorm
  rw [←gram_permanent_pairing,←fischer_coefficient_pairing (Fintype.card I) (le_rfl : Fintype.card I≤Fintype.card I) (le_rfl : Fintype.card I≤Fintype.card I) v v]
  unfold fischerCoefficientInner fullCoefficient
  apply Finset.sum_congr rfl
  intro c hc
  ring
theorem rest_coefficient_pairing (v : I→B→ℝ) (p q : I×I) :
    (∑ c : B→Fin (Fintype.card I+1),(factorialCode c:ℝ)*restCoefficient v p c*restCoefficient v q c)=
    pairPermanent (fun u : Rest p=>v u.1) (fun u : Rest q=>v u.1) :=
  fischer_coefficient_pairing (Fintype.card I) (rest_card_le p) (rest_card_le q) _ _
theorem weighted_square_expand {K : Type*} (s : Finset K) (h : ℝ) (f g : K→ℝ) :
  h*(∑ x∈s,f x*g x)^2=
    ∑ x∈s,∑ y∈s,(f x*f y)*(h*g x*g y) := by
  simp only [pow_two,Finset.mul_sum,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro x hx
  apply Finset.sum_congr rfl
  intro y hy
  ring
theorem fischerWedgeNorm_eq_gramWedge (v : I→B→ℝ) : fischerWedgeNorm v=gramWedgeSum v := by
  classical
  let f (ab : B×B) (p : I×I) := wedgeComp (v p.1) (v p.2) ab.1 ab.2
  let g (c : B→Fin (Fintype.card I+1)) (p : I×I) := restCoefficient v p c
  let A := (orderedPairs : Finset (B×B))
  let P := (orderedPairs : Finset (I×I))
  let h (ab : B×B) (p q : I×I) (c : B→Fin (Fintype.card I+1)) :=
      (f ab p*f ab q)*((factorialCode c:ℝ)*g c p*g c q)
  calc
    _ = ∑ ab∈A,∑ c : B→Fin (Fintype.card I+1),∑ p∈P,∑ q∈P,h ab p q c := by
      unfold fischerWedgeNorm wedgeCoefficient
      apply Finset.sum_congr rfl
      intro ab hab
      apply Finset.sum_congr rfl
      intro c hc
      exact weighted_square_expand P _ (f ab) (g c)
    _ = ∑ ab∈A,∑ p∈P,∑ c : B→Fin (Fintype.card I+1),∑ q∈P,h ab p q c := by
      exact Finset.sum_congr rfl (fun ab hab=>Finset.sum_comm)
    _ = ∑ ab∈A,∑ p∈P,∑ q∈P,∑ c : B→Fin (Fintype.card I+1),h ab p q c := by
      apply Finset.sum_congr rfl
      intro ab hab
      exact Finset.sum_congr rfl (fun p hp=>Finset.sum_comm)
    _ = ∑ p∈P,∑ ab∈A,∑ q∈P,∑ c : B→Fin (Fintype.card I+1),h ab p q c := Finset.sum_comm
    _ = ∑ p∈P,∑ q∈P,∑ ab∈A,∑ c : B→Fin (Fintype.card I+1),h ab p q c := by
      exact Finset.sum_congr rfl (fun p hp=>Finset.sum_comm)
    _ = ∑ p∈P,∑ q∈P,wedgePairScalar v p q*
        pairPermanent (fun u : Rest p=>v u.1) (fun u : Rest q=>v u.1) := by
      apply Finset.sum_congr rfl
      intro p hp
      apply Finset.sum_congr rfl
      intro q hq
      change _ = (∑ ab∈A,f ab p*f ab q)*pairPermanent (fun u : Rest p=>v u.1) (fun u : Rest q=>v u.1)
      dsimp only [h,g]
      simp_rw [←Finset.mul_sum,rest_coefficient_pairing,←Finset.sum_mul]
    _ = _ := (gram_wedge_grouped v).symm
theorem full_endpoint_fischer_identity (v : I→B→ℝ) :
  2*deriv (qPermanent (gram v)) 1=((Fintype.card I).choose 2:ℝ)*fischerNorm v-fischerWedgeNorm v := by
  rw [endpoint_gram_wedge_derivative,fischerNorm_eq_permanent,fischerWedgeNorm_eq_gramWedge]
end BapatFischer

#print axioms BapatFischer.rest_card_le
#print axioms BapatFischer.fullCoefficient
#print axioms BapatFischer.restCoefficient
#print axioms BapatFischer.fischerNorm
#print axioms BapatFischer.wedgeCoefficient
#print axioms BapatFischer.fischerWedgeNorm
#print axioms BapatFischer.gram_permanent_pairing
#print axioms BapatFischer.fischerNorm_eq_permanent
#print axioms BapatFischer.rest_coefficient_pairing
#print axioms BapatFischer.weighted_square_expand
#print axioms BapatFischer.fischerWedgeNorm_eq_gramWedge
#print axioms BapatFischer.full_endpoint_fischer_identity
