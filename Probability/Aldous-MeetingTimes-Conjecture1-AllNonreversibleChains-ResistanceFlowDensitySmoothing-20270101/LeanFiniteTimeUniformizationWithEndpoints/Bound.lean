import ClockScale
import ActualBound
open Matrix
open scoped BigOperators ENNReal Matrix.Norms.Operator
namespace AldousUniform
open AldousSemigroup
open MeasureTheory Set
open scoped Matrix.Norms.Operator
variable {V : Type*} [Fintype V] [DecidableEq V]
noncomputable def singlePathSurv (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (y : V) (t : ℝ) (x : V) : ℝ :=
  finiteTimeSurv (rateMatrix q) (rateMatrix_metzler q hq) (rateMatrix_row_zero q) (singletonPred y) t x
noncomputable def pairPathSurv (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (t : ℝ) (x y : V) : ℝ :=
  finiteTimeSurv (productMatrix (rateMatrix q)) (productMatrix_metzler _ (rateMatrix_metzler q hq))
    (productMatrix_row_zero q) diagonal t (x,y)
theorem singlePathSurv_eq (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (y : V) (t : ℝ) (ht : 0≤t) (x : V) :
    singlePathSurv q hq y t x=singleSurvival q y t x := by
  unfold singlePathSurv
  rw [finiteTimeSurv_eq _ _ _ _ t ht]
  rfl
theorem pairPathSurv_eq (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (t : ℝ) (ht : 0≤t) (x y : V) :
    pairPathSurv q hq t x y=productSurvival q t x y := by
  unfold pairPathSurv
  rw [finiteTimeSurv_eq _ _ _ _ t ht]
  rfl
theorem actual_finite_time_path_probability_bound (q : V→V→ℝ) (π : V→ℝ)
    (hq : ∀i j,0≤q i j) (hc : irreducible q) (hπ : ∀i,0<π i) (hπ1 : ∑i,π i=1)
    (hstat : AldousMeeting.stationary q π) (hN : 2≤Fintype.card V) :
    ∃ H : ℝ,0<H ∧
      (∀x y,IntegrableOn (fun t=>singlePathSurv q hq y t x) (Ioi 0)) ∧
      (∀x y,(∫ t in Ioi 0,singlePathSurv q hq y t x)≤H) ∧
      (∃x y,(∫ t in Ioi 0,singlePathSurv q hq y t x)=H) ∧
      (∀x y,IntegrableOn (fun t=>pairPathSurv q hq t x y) (Ioi 0)) ∧
      (∀x y,(∫ t in Ioi 0,pairPathSurv q hq t x y)≤
        (3/2+Real.log 3)*((Fintype.card V-1:ℕ):ℝ)*H) := by
  obtain ⟨H,hH,h1,h2,h3,h4,h5⟩ := actual_integral_meeting_bound q π hq hc hπ hπ1 hstat hN
  have hs (x y:V) : EqOn (fun t=>singlePathSurv q hq y t x) (fun t=>singleSurvival q y t x) (Ioi 0) :=
    fun t ht=>singlePathSurv_eq q hq y t (le_of_lt ht) x
  have hp (x y:V) : EqOn (fun t=>pairPathSurv q hq t x y) (fun t=>productSurvival q t x y) (Ioi 0) :=
    fun t ht=>pairPathSurv_eq q hq t (le_of_lt ht) x y
  have hs' (x y:V) : (∫t in Ioi 0,singlePathSurv q hq y t x)=(∫t in Ioi 0,singleSurvival q y t x) :=
    setIntegral_congr_fun measurableSet_Ioi (hs x y)
  have hp' (x y:V) : (∫t in Ioi 0,pairPathSurv q hq t x y)=(∫t in Ioi 0,productSurvival q t x y) :=
    setIntegral_congr_fun measurableSet_Ioi (hp x y)
  refine ⟨H,hH,fun x y=>(h1 x y).congr_fun (hs x y).symm measurableSet_Ioi,
    fun x y=>(hs' x y).le.trans (h2 x y),?_,fun x y=>(h4 x y).congr_fun (hp x y).symm measurableSet_Ioi,
    fun x y=>(hp' x y).le.trans (h5 x y)⟩
  obtain ⟨x,y,hxy⟩ := h3
  exact ⟨x,y,(hs' x y).trans hxy⟩
end AldousUniform
#print axioms AldousUniform.singlePathSurv
#print axioms AldousUniform.pairPathSurv
#print axioms AldousUniform.singlePathSurv_eq
#print axioms AldousUniform.pairPathSurv_eq
#print axioms AldousUniform.actual_finite_time_path_probability_bound
