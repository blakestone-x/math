import Generator
namespace AldousMeeting
open scoped BigOperators
variable {V : Type*} [Fintype V] [DecidableEq V]

noncomputable def avgFlow (q : V→V→ℝ) (Gxy Gyx : V→ℝ) (i j : V) : ℝ :=
  (passage q Gxy i j-passage q Gxy j i-passage q Gyx i j+passage q Gyx j i)/2

omit [Fintype V] [DecidableEq V] in
theorem avgFlow_antisymm (q : V→V→ℝ) (Gxy Gyx : V→ℝ) (i j : V) :
    avgFlow q Gxy Gyx j i= -avgFlow q Gxy Gyx i j := by
  unfold avgFlow
  ring

theorem avgFlow_divergence (q : V→V→ℝ) (Gxy Gyx : V→ℝ) (x y i : V)
    (hdxy : divFlow (passage q Gxy) i=source x y i)
    (hdyx : divFlow (passage q Gyx) i=source y x i) :
    ∑ j,avgFlow q Gxy Gyx i j=source x y i := by
  unfold avgFlow
  rw [←Finset.sum_div]
  simp_rw [Finset.sum_add_distrib,Finset.sum_sub_distrib]
  unfold divFlow at hdxy hdyx
  simp only [Finset.sum_sub_distrib,source] at hdxy hdyx ⊢
  linarith

omit [Fintype V] [DecidableEq V] in
theorem avgFlow_capacity (q : V→V→ℝ) (π Gxy Gyx : V→ℝ) (C : ℝ)
    (hq : ∀ i j,0≤q i j) (hGxy : ∀ i,0≤Gxy i) (hGyx : ∀ i,0≤Gyx i)
    (hcommute : ∀ i,Gxy i+Gyx i=π i*C) (i j : V) :
    |avgFlow q Gxy Gyx i j|≤C*conductance q π i j := by
  have h1:=mul_nonneg (hGxy i) (hq i j)
  have h2:=mul_nonneg (hGxy j) (hq j i)
  have h3:=mul_nonneg (hGyx i) (hq i j)
  have h4:=mul_nonneg (hGyx j) (hq j i)
  have H1:=congrArg (fun z=>z*q i j) (hcommute i)
  have H2:=congrArg (fun z=>z*q j i) (hcommute j)
  unfold avgFlow passage conductance
  rw [abs_le]
  constructor <;> linarith

noncomputable def energy (c : V→V→ℝ) (f : V→ℝ) : ℝ :=
  (∑ i,∑ j,c i j*(f i-f j)^2)/2

theorem flow_pairing (J : V→V→ℝ) (x y : V) (f : V→ℝ)
    (hanti : ∀ i j,J j i= -J i j)
    (hdiv : ∀ i,∑ j,J i j=source x y i) :
    ∑ i,∑ j,J i j*(f i-f j)=2*(f x-f y) := by
  simp_rw [mul_sub,Finset.sum_sub_distrib]
  have h₁ : (∑ i,∑ j,J i j*f i)=f x-f y := by
    simp_rw [←Finset.sum_mul,hdiv]
    exact source_pairing x y f
  have h₂ : (∑ i,∑ j,J i j*f j)= -(f x-f y) := by
    rw [Finset.sum_comm]
    have H : (∑ i,∑ j,J j i*f i)=∑ i,∑ j,-J i j*f i := by
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro j _
      rw [hanti i j]
    rw [H]
    simp_rw [neg_mul,Finset.sum_neg_distrib,←Finset.sum_mul,hdiv]
    rw [source_pairing]
  rw [h₁,h₂]
  ring

theorem cut_capacity (J c : V→V→ℝ) (C : ℝ) (x y : V) (χ : V→ℝ)
    (hanti : ∀ i j,J j i= -J i j) (hdiv : ∀ i,∑ j,J i j=source x y i)
    (hcap : ∀ i j,|J i j|≤C*c i j)
    (hχ : ∀ i,χ i=0∨χ i=1) (hx : χ x=1) (hy : χ y=0) :
    1≤C*energy c χ := by
  have hp:=flow_pairing J x y χ hanti hdiv
  rw [hx,hy] at hp
  have hpoint (i j : V) : J i j*(χ i-χ j)≤C*c i j*(χ i-χ j)^2 := by
    have hi:=hχ i
    have hj:=hχ j
    have hc:=hcap i j
    rw [abs_le] at hc
    rcases hi with hi|hi <;> rcases hj with hj|hj <;> rw [hi,hj] <;> norm_num <;> linarith
  have H : (∑ i,∑ j,J i j*(χ i-χ j))≤∑ i,∑ j,C*c i j*(χ i-χ j)^2 :=
    Finset.sum_le_sum (fun i _=>Finset.sum_le_sum (fun j _=>hpoint i j))
  simp_rw [mul_assoc,←Finset.mul_sum] at H
  unfold energy
  linarith

end AldousMeeting

#print axioms AldousMeeting.avgFlow_antisymm
#print axioms AldousMeeting.avgFlow_divergence
#print axioms AldousMeeting.avgFlow_capacity
#print axioms AldousMeeting.flow_pairing
#print axioms AldousMeeting.cut_capacity
