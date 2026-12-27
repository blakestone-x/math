import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
import Mathlib.Tactic

noncomputable section
open Finset
open scoped BigOperators
set_option linter.unnecessarySeqFocus false
namespace MoranLC

abbrev State := Fin 3

/-- i labels remain before replacement; count distinct sampled labels not
already among these remaining labels. State i corresponds to ancestral size i+1. -/
def occupancy {k : ℕ} (i : State) (draw : Fin k → Fin 3) : ℕ :=
  ((univ.image draw).filter (fun j=>i.val≤j.val)).card

def count (k : ℕ) (i j : State) : ℕ :=
  (univ.filter (fun draw : Fin k → Fin 3=>i.val+occupancy i draw=j.val+1)).card

/-- Actual mixed η=1 with weight99/100, η=3 with1/100 ancestral transition.
First term no replacement of ancestral label, second term uniform draws. -/
def transition (i j : State) : ℚ :=
  (if i=j then (2-(i.val:ℚ))/3 else 0) +
  ((i.val+1:ℕ):ℚ)/3*((99/100)*((count 1 i j:ℕ):ℚ)/3+(1/100)*((count 3 i j:ℕ):ℚ)/27)

def integerNumerator (i j : State) : ℕ :=
  (if i=j then (2-i.val)*2700 else 0)+(i.val+1)*(891*(count 1 i j)+count 3 i j)

theorem transition_exact (i j : State) : transition i j = integerNumerator i j / (8100:ℚ) := by
  have h : i.val≤2 := by omega
  unfold transition integerNumerator
  split <;> push_cast [Nat.cast_sub h] <;> ring

def sourceMatrix (i j : State) : ℕ :=
  match i.val,j.val with
  | 0,0 => 4038
  | 0,1 => 9
  | 0,_ => 3
  | 1,0 => 892
  | 1,1 => 3146
  | 1,_ => 12
  | _,0 => 0
  | _,1 => 2685
  | _,_ => 1365

set_option maxRecDepth 100000 in
theorem occupancy_counts_exact : ∀ i j : State,
    integerNumerator i j=2*sourceMatrix i j := by
  decide

theorem verified_source_matrix (i j : State) : transition i j=sourceMatrix i j/(4050:ℚ) := by
  rw [transition_exact,occupancy_counts_exact]
  push_cast
  ring

theorem nonnegative_transition (i j : State) : 0≤transition i j := by
  rw [verified_source_matrix]
  positivity

theorem row_sum_one (i : State) : ∑ j : State,transition i j=1 := by
  fin_cases i <;> simp [verified_source_matrix,sourceMatrix,Fin.sum_univ_three] <;> norm_num

def pi (i : State) : ℚ :=
  match i.val with
  | 0 => 39917/40501
  | 1 => 537/40501
  | _ => 47/40501

theorem pi_positive (i : State) : 0<pi i := by fin_cases i <;> norm_num [pi]
theorem pi_sum : ∑ i : State,pi i=1 := by
  rw [Fin.sum_univ_three]
  change (39917/40501:ℚ)+537/40501+47/40501=1
  norm_num

theorem pi_stationary (j : State) : ∑ i : State,pi i*transition i j=pi j := by
  fin_cases j <;> simp only [Fin.sum_univ_three,verified_source_matrix]
  · change (39917/40501:ℚ)*(4038/4050)+(537/40501)*(892/4050)+(47/40501)*(0/4050)=39917/40501
    norm_num
  · change (39917/40501:ℚ)*(9/4050)+(537/40501)*(3146/4050)+(47/40501)*(2685/4050)=537/40501
    norm_num
  · change (39917/40501:ℚ)*(3/4050)+(537/40501)*(12/4050)+(47/40501)*(1365/4050)=47/40501
    norm_num

theorem unique_stationary (v : State → ℚ)
    (hn : ∑ i : State,v i=1)
    (h : ∀ j : State,∑ i : State,v i*transition i j=v j) : v=pi := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  simp only [verified_source_matrix,Fin.sum_univ_three] at h0 h1 h2 hn
  change v 0*(4038/4050)+v 1*(892/4050)+v 2*(0/4050)=v 0 at h0
  change v 0*(9/4050)+v 1*(3146/4050)+v 2*(2685/4050)=v 1 at h1
  change v 0*(3/4050)+v 1*(12/4050)+v 2*(1365/4050)=v 2 at h2
  have hv0 : v 0=pi 0 := by change v 0=39917/40501; linarith
  have hv1 : v 1=pi 1 := by change v 1=537/40501; linarith
  have hv2 : v 2=pi 2 := by change v 2=47/40501; linarith
  funext i
  fin_cases i
  · exact hv0
  · exact hv1
  · exact hv2

theorem strict_logConcavity_failure : pi 1 ^ 2 < pi 0 * pi 2 := by
  change (537/40501:ℚ)^2 < (39917/40501)*(47/40501)
  norm_num

/-- Actual finite source stationary counterexample, not only a matrix test. -/
theorem actual_counterexample :
    (∀ i,0<pi i) ∧ (∑ i : State,pi i=1) ∧
    (∀ j,∑ i : State,pi i*transition i j=pi j) ∧
    pi 1 ^ 2 < pi 0 * pi 2 :=
  ⟨pi_positive,pi_sum,pi_stationary,strict_logConcavity_failure⟩

def selection (x : ℝ) : ℝ := 1-(99/100)*(1-x)-(1/100)*(1-x)^3
theorem selection_endpoints : selection 0=0 ∧ selection 1=1 := by norm_num [selection]
theorem selection_range (x : ℝ) (h0 : 0≤x) (h1 : x≤1) : 0≤selection x ∧ selection x≤1 := by
  have ha : 0≤1-x := sub_nonneg.mpr h1
  have hb : 1-x≤1 := by linarith
  have hc : (1-x)^3≤1 := by exact (pow_le_one₀ ha hb)
  constructor
  · unfold selection; nlinarith
  · unfold selection; nlinarith [pow_nonneg ha 3]

theorem selection_derivative (x : ℝ) :
    HasDerivAt selection ((99/100)+(3/100)*(1-x)^2) x := by
  unfold selection
  convert ((hasDerivAt_const x (1:ℝ)).sub (((hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x)).const_mul (99/100))).sub
    ((((hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x)).pow 3).const_mul (1/100)) using 1 <;> simp [id] <;> ring
theorem selection_first_at_zero : deriv selection 0=51/50 := by
  rw [(selection_derivative 0).deriv]; norm_num
theorem selection_second_at_zero : deriv (deriv selection) 0=-(3/50) := by
  have he : deriv selection = fun x=>(99/100)+(3/100)*(1-x)^2 := funext fun x=>(selection_derivative x).deriv
  rw [he]
  have hd := (hasDerivAt_const (0:ℝ) (99/100:ℝ)).add
    ((((hasDerivAt_const (0:ℝ) (1:ℝ)).sub (hasDerivAt_id 0)).pow 2).const_mul (3/100))
  have h : HasDerivAt (fun x : ℝ=>(99/100)+(3/100)*(1-x)^2) (-(3/50)) 0 := by
    convert hd using 1 <;> simp [id] <;> ring
  exact h.deriv

def complement (x : ℝ) := 1-selection x

theorem complement_deriv1 :
    deriv complement = fun x => -(99/100)-(3/100)*(1-x)^2 := by
  funext x
  have hd := (hasDerivAt_const x (1:ℝ)).sub (selection_derivative x)
  have hh : HasDerivAt complement (-(99/100)-(3/100)*(1-x)^2) x := by
    convert hd using 1 <;> ring
  exact hh.deriv

theorem complement_deriv2 :
    iteratedDeriv 2 complement = fun x=>(6/100)*(1-x) := by
  rw [show (2:ℕ)=1+1 by decide,iteratedDeriv_succ,show (1:ℕ)=0+1 by decide,
    iteratedDeriv_succ,iteratedDeriv_zero,complement_deriv1]
  funext x
  have hd := (hasDerivAt_const x (-(99/100):ℝ)).sub
    ((((hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x)).pow 2).const_mul (3/100))
  have hh : HasDerivAt (fun x : ℝ=>-(99/100)-(3/100)*(1-x)^2) ((6/100)*(1-x)) x := by
    convert hd using 1 <;> simp [id] <;> ring
  exact hh.deriv

theorem complement_deriv3 :
    iteratedDeriv 3 complement = fun _=>-(6/100) := by
  rw [show (3:ℕ)=2+1 by decide,iteratedDeriv_succ,complement_deriv2]
  funext x
  have hd := ((hasDerivAt_const x (1:ℝ)).sub (hasDerivAt_id x)).const_mul (6/100)
  have hh : HasDerivAt (fun x : ℝ=>(6/100)*(1-x)) (-(6/100)) x := by
    convert hd using 1 <;> simp
  exact hh.deriv

theorem complement_deriv_fourplus (n : ℕ) :
    iteratedDeriv (n+4) complement = fun _=>0 := by
  induction n with
  | zero =>
    rw [show 0+4=3+1 by decide,iteratedDeriv_succ,complement_deriv3]
    simp
  | succ n ih =>
    rw [show n+1+4=(n+4)+1 by omega,iteratedDeriv_succ,ih]
    simp

theorem source_complete_monotonicity (n : ℕ) (x : ℝ) (hx0 : 0≤x) (hx1 : x≤1) :
    0≤(-1:ℝ)^n * iteratedDeriv n complement x := by
  rcases n with _|_|_|_|n
  · simp only [pow_zero,iteratedDeriv_zero,one_mul,complement]
    linarith [(selection_range x hx0 hx1).2]
  · rw [show (1:ℕ)=0+1 by decide,iteratedDeriv_succ,iteratedDeriv_zero,complement_deriv1]
    norm_num
    nlinarith
  · rw [complement_deriv2]
    norm_num
    linarith
  · rw [complement_deriv3]
    norm_num
  · rw [show n+1+1+1+1=n+4 by omega,complement_deriv_fourplus]
    simp

theorem unique_real_stationary (v : State → ℝ)
    (hn : ∑ i : State,v i=1)
    (h : ∀ j : State,∑ i : State,v i*(transition i j:ℝ)=v j) :
    v=fun i=>(pi i:ℝ) := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  simp only [verified_source_matrix,Rat.cast_div,Rat.cast_natCast,Rat.cast_ofNat,Fin.sum_univ_three] at h0 h1 h2 hn
  norm_num [sourceMatrix] at h0 h1 h2
  have hv0 : v 0=39917/40501 := by linarith
  have hv1 : v 1=537/40501 := by linarith
  have hv2 : v 2=47/40501 := by linarith
  have hpi0 : (pi 0:ℝ)=39917/40501 := by rw [show pi 0=39917/40501 by rfl]; norm_num
  have hpi1 : (pi 1:ℝ)=537/40501 := by rw [show pi 1=537/40501 by rfl]; norm_num
  have hpi2 : (pi 2:ℝ)=47/40501 := by rw [show pi 2=47/40501 by rfl]; norm_num
  funext i
  fin_cases i
  · exact hv0.trans hpi0.symm
  · exact hv1.trans hpi1.symm
  · exact hv2.trans hpi2.symm

#print axioms transition_exact
#print axioms occupancy_counts_exact
#print axioms verified_source_matrix
#print axioms nonnegative_transition
#print axioms row_sum_one
#print axioms pi_positive
#print axioms pi_sum
#print axioms pi_stationary
#print axioms unique_stationary
#print axioms strict_logConcavity_failure
#print axioms actual_counterexample
#print axioms selection_endpoints
#print axioms selection_range
#print axioms selection_derivative
#print axioms selection_first_at_zero
#print axioms selection_second_at_zero
#print axioms complement_deriv1
#print axioms complement_deriv2
#print axioms complement_deriv3
#print axioms complement_deriv_fourplus
#print axioms source_complete_monotonicity
#print axioms unique_real_stationary

end MoranLC


