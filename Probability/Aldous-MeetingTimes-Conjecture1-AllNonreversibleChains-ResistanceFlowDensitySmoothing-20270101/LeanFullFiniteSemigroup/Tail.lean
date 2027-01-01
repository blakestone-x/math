import MatrixODE
namespace AldousMeeting
open scoped BigOperators
variable {V : Type*} [Fintype V] [DecidableEq V]

def pairExpectation (π f g : V→ℝ) (k : V→V→ℝ) : ℝ :=
  ∑ i,∑ j,π i*π j*(f i*g j)*k i j

omit [DecidableEq V] in
theorem productNorm_tensor (π f g : V→ℝ) :
    productNorm π (fun i j=>f i*g j)=normSq π f*normSq π g := by
  unfold productNorm normSq
  rw [Finset.sum_mul]
  simp_rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

omit [DecidableEq V] in
theorem weighted_pair_cauchy (π : V→ℝ) (f g : V→V→ℝ) (hπ : ∀i,0≤π i) :
    (∑ i,∑ j,π i*π j*f i j*g i j)^2≤productNorm π f*productNorm π g := by
  unfold productNorm
  rw [←Fintype.sum_prod_type (f:=fun x : V×V=>π x.1*π x.2*f x.1 x.2*g x.1 x.2)]
  rw [←Fintype.sum_prod_type (f:=fun x : V×V=>π x.1*π x.2*(f x.1 x.2)^2)]
  rw [←Fintype.sum_prod_type (f:=fun x : V×V=>π x.1*π x.2*(g x.1 x.2)^2)]
  apply Finset.sum_sq_le_sum_mul_sum_of_sq_eq_mul
  · intro x _; exact mul_nonneg (mul_nonneg (hπ x.1) (hπ x.2)) (sq_nonneg _)
  · intro x _; exact mul_nonneg (mul_nonneg (hπ x.1) (hπ x.2)) (sq_nonneg _)
  · intro x _; ring

omit [DecidableEq V] in
theorem pairExpectation_bound (π f g : V→ℝ) (k : V→V→ℝ) (R b s : ℝ)
    (hπ : ∀i,0≤π i) (hR : 0<R) (hb : 0<b)
    (hf : normSq π f≤1+R/(2*b)) (hg : normSq π g≤1+R/(2*b))
    (hk : productNorm π k≤Real.exp (-(4/R)*s)) :
    pairExpectation π f g k≤(1+R/(2*b))*Real.exp (-(2/R)*s) := by
  let B:=1+R/(2*b)
  have hB : 0≤B := by unfold B; positivity
  have hfn:=normSq_nonneg π f hπ
  have hgn:=normSq_nonneg π g hπ
  have hprod : normSq π f*normSq π g≤B^2 := by
    rw [sq]
    exact mul_le_mul hf hg hgn hB
  have hK : 0≤productNorm π k := by
    unfold productNorm
    exact Finset.sum_nonneg fun i _=>Finset.sum_nonneg fun j _=>
      mul_nonneg (mul_nonneg (hπ i) (hπ j)) (sq_nonneg _)
  have H:=weighted_pair_cauchy π (fun i j=>f i*g j) k hπ
  rw [productNorm_tensor] at H
  change (pairExpectation π f g k)^2≤_ at H
  have H' : (pairExpectation π f g k)^2≤B^2*Real.exp (-(4/R)*s) :=
    H.trans (mul_le_mul hprod hk hK (sq_nonneg _))
  have he : (Real.exp (-(2/R)*s))^2=Real.exp (-(4/R)*s) := by
    rw [sq,←Real.exp_add]
    congr 1
    ring
  have H'' : (pairExpectation π f g k)^2≤(B*Real.exp (-(2/R)*s))^2 := by
    rw [mul_pow,he]
    exact H'
  exact le_of_sq_le_sq H'' (mul_nonneg hB (Real.exp_nonneg _))

theorem killed_initial_norm (π : V→ℝ) (hπ : ∀i,0≤π i) (hπ1 : ∑ i,π i=1) :
    productNorm π (fun i j=>if i=j then 0 else 1)≤1 := by
  unfold productNorm
  calc
    _ ≤ ∑ i,∑ j,π i*π j := Finset.sum_le_sum fun i _=>Finset.sum_le_sum fun j _=>by
      change π i*π j*(if i=j then (0:ℝ) else 1)^2≤π i*π j
      split_ifs <;> simp [mul_nonneg (hπ i) (hπ j)]
    _ = _ := by rw [←Finset.sum_mul_sum,hπ1,one_mul]

theorem ODE_meeting_tail_transfer (q : V→V→ℝ) (π : V→ℝ)
    (g₁ g₂ : ℝ→V→ℝ) (surv : ℝ→V→V→ℝ) (tail : ℝ→ℝ) (x : V) (R b s : ℝ)
    (hstat : stationary q π) (hπ : ∀i,0<π i) (hπ1 : ∑ i,π i=1)
    (hR : ∀ (f : V→ℝ) (i j : V),(f i-f j)^2≤R*energy (conductance q π) f)
    (hRp : 0<R) (hb : 0<b) (hs : 0≤s)
    (hg₁ : ∀u≥0,∀i,0≤g₁ u i) (hg₂ : ∀u≥0,∀i,0≤g₂ u i)
    (hm₁ : ∀u≥0,mean π (g₁ u)=1) (hm₂ : ∀u≥0,mean π (g₂ u)=1)
    (hd₁ : ∀u≥0,∀i,HasDerivAt (fun v=>g₁ v i) (gen (adjointRates q π) (g₁ u) i) u)
    (hd₂ : ∀u≥0,∀i,HasDerivAt (fun v=>g₂ v i) (gen (adjointRates q π) (g₂ u) i) u)
    (hdiag : ∀u≥0,∀i,surv u i i=0)
    (hinit : ∀i j,surv 0 i j=if i=j then 0 else 1)
    (hds : ∀u≥0,∀i j,HasDerivAt (fun v=>surv v i j) (killedGenerator q (surv u) i j) u)
    (hMarkov : tail (b+s)≤pairExpectation π (g₁ b) (g₂ b) (surv s)) :
    tail (b+s)≤(1+R/(2*b))*Real.exp (-(2/R)*s) := by
  have H₁:=density_smoothing q π g₁ x R b hstat hπ hπ1 hR hRp hb hg₁ hm₁ hd₁
  have H₂:=density_smoothing q π g₂ x R b hstat hπ hπ1 hR hRp hb hg₂ hm₂ hd₂
  have Hs:=killed_ODE_decay q π surv R s hstat (fun i=>(hπ i).le) hπ1 hRp hs hdiag hR hds
  have Hinit : productNorm π (surv 0)≤1 := by
    have H : surv 0=fun i j=>if i=j then 0 else 1 := by funext i j; exact hinit i j
    rw [H]
    exact killed_initial_norm π (fun i=>(hπ i).le) hπ1
  have Hs' : productNorm π (surv s)≤Real.exp (-(4/R)*s) :=
    Hs.trans (by simpa using mul_le_mul_of_nonneg_left Hinit (Real.exp_nonneg (-(4/R)*s)))
  exact hMarkov.trans (pairExpectation_bound π (g₁ b) (g₂ b) (surv s) R b s
    (fun i=>(hπ i).le) hRp hb H₁ H₂ Hs')

end AldousMeeting

#print axioms AldousMeeting.productNorm_tensor
#print axioms AldousMeeting.weighted_pair_cauchy
#print axioms AldousMeeting.pairExpectation_bound
#print axioms AldousMeeting.killed_initial_norm
#print axioms AldousMeeting.ODE_meeting_tail_transfer
