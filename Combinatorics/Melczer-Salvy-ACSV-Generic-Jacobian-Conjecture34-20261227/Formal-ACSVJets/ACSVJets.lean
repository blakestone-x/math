import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.MvPolynomial.Degrees
import Mathlib.Tactic

noncomputable section
set_option linter.unusedSectionVars false
open Finset MvPolynomial
open scoped BigOperators
namespace ACSVJets

variable {K : Type*} [Field K] {σ τ : Type*}
  [Fintype σ] [DecidableEq σ] [Nonempty σ] [Fintype τ] [DecidableEq τ]

/-- Explicit affine separator based on a coordinate on which two points differ. -/
def coordinate (z : τ → σ → K) (hz : Function.Injective z) (i j : τ) : σ :=
  if h : i≠j then Classical.choose (show ∃ k,z i k≠z j k from by
    by_contra! hh
    exact h (hz (funext hh)))
  else Classical.choice inferInstance

theorem coordinate_separates (z : τ → σ → K) (hz : Function.Injective z)
    (i j : τ) (h : i≠j) : z i (coordinate z hz i j)≠z j (coordinate z hz i j) := by
  unfold coordinate
  rw [dif_pos h]
  exact Classical.choose_spec (show ∃ k,z i k≠z j k from by
    by_contra! hh
    exact h (hz (funext hh)))

def separator (z : τ → σ → K) (hz : Function.Injective z) (i j : τ) : MvPolynomial σ K :=
  X (coordinate z hz i j)-C (z j (coordinate z hz i j))

theorem separator_at_other (z : τ → σ → K) (hz : Function.Injective z) (i j : τ) :
    eval (z j) (separator z hz i j)=0 := by simp [separator]

theorem separator_at_self (z : τ → σ → K) (hz : Function.Injective z) (i j : τ) (h : i≠j) :
    eval (z i) (separator z hz i j)≠0 := by
  simpa [separator,sub_ne_zero] using coordinate_separates z hz i j h

theorem separator_degree (z : τ → σ → K) (hz : Function.Injective z) (i j : τ) :
    (separator z hz i j).totalDegree≤1 := by
  unfold separator
  rw [sub_eq_add_neg,←C_neg]
  exact (totalDegree_add _ _).trans (by simp)

def isolator (z : τ → σ → K) (hz : Function.Injective z) (i : τ) : MvPolynomial σ K :=
  ∏ j ∈ univ.erase i,(separator z hz i j)^2

theorem isolator_degree (z : τ → σ → K) (hz : Function.Injective z) (i : τ) :
    (isolator z hz i).totalDegree≤2*(Fintype.card τ-1) := by
  unfold isolator
  apply (totalDegree_finset_prod _ _).trans
  calc
    ∑ j ∈ univ.erase i, ((separator z hz i j)^2).totalDegree
      ≤ ∑ _j ∈ univ.erase i, 2 := by
        apply sum_le_sum
        intro j hj
        exact (totalDegree_pow _ _).trans (by linarith [separator_degree z hz i j])
    _ = _ := by simp [Finset.card_erase_of_mem,Nat.mul_comm]

theorem isolator_at_self (z : τ → σ → K) (hz : Function.Injective z) (i : τ) :
    eval (z i) (isolator z hz i)≠0 := by
  unfold isolator
  rw [map_prod]
  apply Finset.prod_ne_zero_iff.mpr
  intro j hj
  rw [map_pow]
  exact pow_ne_zero _ (separator_at_self z hz i j (ne_of_mem_erase hj).symm)

theorem isolator_other_jets (z : τ → σ → K) (hz : Function.Injective z)
    (i j : τ) (h : i≠j) (k : σ) :
    eval (z j) (isolator z hz i)=0 ∧ eval (z j) (pderiv k (isolator z hz i))=0 := by
  have hj : j∈univ.erase i := mem_erase.mpr ⟨h.symm,mem_univ _⟩
  have he : isolator z hz i=(separator z hz i j)^2 *
      ∏ b ∈ (univ.erase i).erase j,(separator z hz i b)^2 := by
    unfold isolator
    exact (mul_prod_erase _ _ hj).symm
  constructor
  · rw [he,map_mul,map_pow,separator_at_other]
    simp
  · rw [he,pderiv_mul,pderiv_pow]
    simp [separator_at_other]

/-- Affine polynomial with arbitrary value and gradient at a given point. -/
def affineJet (x : σ → K) (a : K) (g : σ → K) : MvPolynomial σ K :=
  C a+∑ k : σ,C (g k)*(X k-C (x k))

theorem affineJet_at (x : σ → K) (a : K) (g : σ → K) :
    eval x (affineJet x a g)=a := by simp [affineJet]

theorem affineJet_derivative (x : σ → K) (a : K) (g : σ → K) (k : σ) :
    eval x (pderiv k (affineJet x a g))=g k := by
  simp [affineJet,pderiv_X,Pi.single_apply,eq_comm,mul_ite]

theorem affineJet_degree (x : σ → K) (a : K) (g : σ → K) :
    (affineJet x a g).totalDegree≤1 := by
  unfold affineJet
  apply (totalDegree_add _ _).trans
  simp only [totalDegree_C,Nat.zero_max]
  apply totalDegree_finsetSum_le
  intro k hk
  apply (totalDegree_mul _ _).trans
  rw [totalDegree_C,zero_add,sub_eq_add_neg,←C_neg]
  exact (totalDegree_add _ _).trans (by simp)

def jetTerm (z : τ → σ → K) (hz : Function.Injective z)
    (a : τ → K) (g : τ → σ → K) (i : τ) : MvPolynomial σ K :=
  let B := isolator z hz i
  let b := eval (z i) B
  B * affineJet (z i) (a i/b) (fun k=>(g i k-eval (z i) (pderiv k B)*(a i/b))/b)

theorem jetTerm_at_self (z : τ → σ → K) (hz : Function.Injective z)
    (a : τ → K) (g : τ → σ → K) (i : τ) (k : σ) :
    eval (z i) (jetTerm z hz a g i)=a i ∧
    eval (z i) (pderiv k (jetTerm z hz a g i))=g i k := by
  have hb := isolator_at_self z hz i
  constructor
  · simp only [jetTerm,map_mul,affineJet_at]
    field_simp
  · simp only [jetTerm,pderiv_mul,map_add,map_mul,affineJet_at,affineJet_derivative]
    field_simp
    ring

theorem jetTerm_other (z : τ → σ → K) (hz : Function.Injective z)
    (a : τ → K) (g : τ → σ → K) (i j : τ) (h : i≠j) (k : σ) :
    eval (z j) (jetTerm z hz a g i)=0 ∧
    eval (z j) (pderiv k (jetTerm z hz a g i))=0 := by
  have he := isolator_other_jets z hz i j h k
  simp [jetTerm,he.1,he.2]

theorem jetTerm_degree (z : τ → σ → K) (hz : Function.Injective z)
    (a : τ → K) (g : τ → σ → K) (i : τ) :
    (jetTerm z hz a g i).totalDegree≤2*Fintype.card τ-1 := by
  unfold jetTerm
  apply (totalDegree_mul _ _).trans
  have hb := isolator_degree z hz i
  have ha := affineJet_degree (z i) (a i / eval (z i) (isolator z hz i))
    (fun k=>(g i k-eval (z i) (pderiv k (isolator z hz i))*(a i/eval (z i) (isolator z hz i)))/eval (z i) (isolator z hz i))
  have hc : 1≤Fintype.card τ := Fintype.card_pos_iff.mpr ⟨i⟩
  omega

/-- Arbitrary values and first partial derivatives at distinct points are
realized by one actual polynomial of total degree at most 2s−1. -/
theorem interpolate_first_jets (z : τ → σ → K) (hz : Function.Injective z)
    (a : τ → K) (g : τ → σ → K) :
    ∃ H : MvPolynomial σ K, H.totalDegree≤2*Fintype.card τ-1 ∧
      (∀ i,eval (z i) H=a i) ∧
      ∀ i k,eval (z i) (pderiv k H)=g i k := by
  refine ⟨∑ i : τ,jetTerm z hz a g i,?_,?_,?_⟩
  · exact totalDegree_finsetSum_le (fun i _=>jetTerm_degree z hz a g i)
  · intro i
    rw [map_sum,Finset.sum_eq_single i]
    · exact (jetTerm_at_self z hz a g i (Classical.choice inferInstance)).1
    · intro j _ hj
      exact (jetTerm_other z hz a g j i hj (Classical.choice inferInstance)).1
    · simp
  · intro i k
    rw [map_sum,map_sum,Finset.sum_eq_single i]
    · exact (jetTerm_at_self z hz a g i k).2
    · intro j _ hj
      exact (jetTerm_other z hz a g j i hj k).2
    · simp

/-- The log gradients used in ACSV have independently assignable first jets
at all distinct torus points (not merely generic point positions). -/
theorem interpolate_log_jets (z : τ → σ → K) (hz : Function.Injective z)
    (hn : ∀ i k,z i k≠0) (a : τ → K) (g : τ → σ → K) :
    ∃ H : MvPolynomial σ K, H.totalDegree≤2*Fintype.card τ-1 ∧
      (∀ i,eval (z i) H=a i) ∧
      ∀ i k,z i k*eval (z i) (pderiv k H)=g i k := by
  obtain ⟨H,hd,ha,hg⟩ := interpolate_first_jets z hz a (fun i k=>g i k/z i k)
  refine ⟨H,hd,ha,?_⟩
  intro i k
  rw [hg]
  field_simp [hn i k]

theorem four_torus_jets_degree_seven (z : τ → σ → K) (hz : Function.Injective z)
    (hn : ∀ i k,z i k≠0) (a : τ → K) (g : τ → σ → K)
    (hc : Fintype.card τ≤4) :
    ∃ H : MvPolynomial σ K, H.totalDegree≤7 ∧
      (∀ i,eval (z i) H=a i) ∧
      ∀ i k,z i k*eval (z i) (pderiv k H)=g i k := by
  obtain ⟨H,hd,ha,hg⟩ := interpolate_log_jets z hz hn a g
  exact ⟨H,by omega,ha,hg⟩

#print axioms coordinate_separates
#print axioms separator_at_other
#print axioms separator_at_self
#print axioms separator_degree
#print axioms isolator_degree
#print axioms isolator_at_self
#print axioms isolator_other_jets
#print axioms affineJet_at
#print axioms affineJet_derivative
#print axioms affineJet_degree
#print axioms jetTerm_at_self
#print axioms jetTerm_other
#print axioms jetTerm_degree
#print axioms interpolate_first_jets
#print axioms interpolate_log_jets
#print axioms four_torus_jets_degree_seven

end ACSVJets
