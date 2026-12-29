import IID
namespace Conformal
open Finset Set
open scoped BigOperators
variable {I A:Type*} [Fintype I] [DecidableEq I] [Fintype A] [DecidableEq A]

noncomputable def singleTime (P:LossPath) (d:ℝ):ℝ:=sInf {t:ℝ|t∈Icc (0:ℝ) 1 ∧ P.loss t≤d}
omit [Fintype I] [DecidableEq I] in theorem threshold_single (L:I→LossPath) (i:I) (d:ℝ):threshold L {i} d=singleTime (L i) d:=by
  unfold threshold singleTime
  congr 1
  ext t
  simp [feasible,singleton_loss]

noncomputable def pairDelta (P Q:LossPath) (d:ℝ):ℝ:=
  1+d-(P.loss (singleTime Q d)+Q.loss (singleTime P d))

omit [Fintype I] in theorem pair_deficit_eq (L:I→LossPath) (i j:I) (hij:i≠j) (d:ℝ):
    deficit L {i,j} d=pairDelta (L i) (L j) d:=by
  unfold deficit pairDelta
  rw [pair_holdout L i j hij d,threshold_single,threshold_single]

noncomputable def Δ (μ:A→ℝ) (P:A→LossPath) (s:Finset I) (d:ℝ):ℝ:=
  expected μ (fun x:I→A=>deficit (P ∘ x) s d)
noncomputable def Δpair (μ:A→ℝ) (P:A→LossPath) (d:ℝ):ℝ:=
  pairExpected μ (fun a b=>pairDelta (P a) (P b) d)

theorem iid_pair_deficit (μ:A→ℝ) (hμ:∑ a,μ a=1) (P:A→LossPath) (i j:I) (hij:i≠j) (d:ℝ):
    Δ μ P {i,j} d=Δpair μ P d:=by
  unfold Δ Δpair
  have he:(fun x:I→A=>deficit (P∘x) {i,j} d)=(fun x:I→A=>pairDelta (P (x i)) (P (x j)) d):=by
    funext x
    rw [pair_deficit_eq _ i j hij]
    rfl
  rw [he]
  exact iid_pair_expected μ hμ i j hij (fun a b=>pairDelta (P a) (P b) d)

theorem iid_pair_sum (μ:A→ℝ) (hμ:∑ a,μ a=1) (P:A→LossPath) (s:Finset I) (d:ℝ):
    expected μ (fun x:I→A=>pairDeficits (P∘x) s d)=((s.card.choose 2:ℕ):ℝ)*Δpair μ P d:=by
  classical
  unfold expected pairDeficits
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  have hT (T:Finset I) (hT:T∈s.powersetCard 2):
      (∑ x:I→A,weight μ x*deficit (P∘x) T d)=Δpair μ P d:=by
    have hc:T.card=2:=(mem_powersetCard.mp hT).2
    obtain ⟨i,j,hij,he⟩:=Finset.card_eq_two.mp hc
    rw [he]
    exact iid_pair_deficit μ hμ P i j hij d
  rw [Finset.sum_congr rfl hT,Finset.sum_const,card_powersetCard,nsmul_eq_mul]

omit [DecidableEq A] in theorem expected_deficit_nonneg (μ:A→ℝ) (hμ:∀ a,0≤μ a) (P:A→LossPath) (s:Finset I)
    (d:ℝ) (hd:0≤d):0≤Δ μ P s d:=by
  unfold Δ expected
  exact sum_nonneg (fun x hx=>mul_nonneg (weight_nonnegative μ hμ x) (deficit_nonneg (P∘x) s d hd))

theorem iid_expected_subset_deficit (μ:A→ℝ) (hμ:∑ a,μ a=1) (hn:∀ a,0≤μ a)
    (P:A→LossPath) (s:Finset I) (d:ℝ) (hd:0<d) (hd1:d<1) (hK:3≤s.card):
    Δ μ P s d/(1-d) + ((s.card.choose 2:ℕ):ℝ)*Δpair μ P d/(((s.card:ℝ)-2)*d)≥1:=by
  have h:=expected_mono μ hn (fun _ : I→A=>1)
    (fun x=>deficit (P∘x) s d/(1-d)+pairDeficits (P∘x) s d/(((s.card:ℝ)-2)*d))
    (fun x=>deterministic_subset_deficit (P∘x) s d hd hd1 hK)
  rw [expected_const μ hμ 1,expected_add,expected_div,expected_div,iid_pair_sum μ hμ] at h
  exact h

end Conformal

#print axioms Conformal.threshold_single
#print axioms Conformal.pair_deficit_eq
#print axioms Conformal.iid_pair_deficit
#print axioms Conformal.iid_pair_sum
#print axioms Conformal.expected_deficit_nonneg
#print axioms Conformal.iid_expected_subset_deficit
