import BoundaryJetIntegration
import KernelRootBoundary
import CrossInvariant
import PolynomialFamily

/-! The actual normalized counting invariant, checked on both Hensel roots. -/
open Lean Grind
namespace A202062.NormalizedInvariant
open A202062.GenericSeries A202062.FormalKernel A202062.Counting
open A202062.PolynomialDivision A202062.CrossInvariant A202062.PoleReduction
abbrev S := Series Rat

private theorem cZero (n:Nat) : (0:S).cf n=0 := by
  change (const (0:Rat)).cf n=0
  simp [const]

private theorem rat_cancel {a b:Rat} (ha:a≠0) (hb:a*b=0) : b=0 := by
  have hi := Field.mul_inv_cancel ha
  calc
    b = a⁻¹*(a*b) := by clear hb; grind
    _ = 0 := by rw [hb,Semiring.mul_zero]

private theorem cancel_c0 {a b:S} (ha:a.cf 0≠0) (h:a*b=0) : b=0 := by
  apply ext; intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    have e := congrArg (fun v:S=>v.cf n) h
    change conv a b n=(0:S).cf n at e
    rw [cZero] at e ⊢
    apply rat_cancel ha
    cases n with
    | zero => exact e
    | succ n =>
      rw [cS,vanish (tail a) b n (by intro k hk; simpa only [cZero] using ih k (by omega)),
        Semiring.add_zero] at e
      exact e

private theorem series_cancel_at (n:Nat) (a b:S) (ha:a.cf n≠0) (h:a*b=0) : b=0 := by
  induction n generalizing a with
  | zero => exact cancel_c0 ha h
  | succ n ih =>
    by_cases he : a.cf 0=0
    · have eq := Xtail a
      rw [he,const_zero] at eq
      have er : a=X*tail a := by grind only
      have ef : X*(tail a*b)=0 := by
        rw [←Semiring.mul_assoc,←er,h]
      have e : tail a*b=0 := by
        apply ext; intro k
        have hh := congrArg (fun p:S=>p.cf (k+1)) ef
        simpa only [XmulS,cZero] using hh
      exact ih (tail a) ha e
    · exact cancel_c0 he h

theorem series_cancel : Cancel S := by
  intro a b ha h
  by_cases he : ∃ n, a.cf n≠0
  · obtain ⟨n,hn⟩ := he
    exact series_cancel_at n a b hn h
  · exfalso; apply ha; apply ext; intro n
    rw [cZero]
    by_cases hv : a.cf n=0
    · exact hv
    · exact False.elim (he ⟨n,hv⟩)

private theorem ne_of_cf (a:S) (n:Nat) (h:a.cf n≠0) : a≠0 := by
  intro e
  rw [e,cZero] at h
  exact h rfl

private theorem cOne0 : (1:S).cf 0=1 := rfl
private theorem cOne1 : (1:S).cf 1=0 := rfl
private theorem one_ne : (1:S)≠0 := ne_of_cf 1 0 (by rw [cOne0]; decide)
private theorem x_ne : (X:S)≠0 := ne_of_cf X 1 (by change (1:Rat)≠0; decide)
private theorem t_ne : t (X:S)≠0 := ne_of_cf (t X) 0 (by
  unfold t
  rw [cf_sub,cOne0,cf_X0]; grind)
private theorem k_ne (y:S) : k X y≠0 := ne_of_cf (k X y) 0 (by
  unfold k t
  rw [cf_add,cf_sub,cOne0,cf_X0,Xmul0]
  grind)

def rD (x:S) : S := reducedD X x (polynomialSeries (boundaryRemainder 0) x)
def rH (x:S) : S := reducedH X x boundaryAtOne boundaryFirstAtOne
  (polynomialSeries (boundaryRemainder 1) x)

/-- z(1−z)²·D·(J−aD−b) in its denominator-free representation. -/
def norm (x:S) : S := rD x*rH x

private def bT : S := regularValueScaled X boundaryAtOne

private theorem D_actual (x:S) :
    normalizedD X x (GF x x) = mDen X x*rD x := by
  rw [(concrete_boundary_jets x).1]
  exact factor_normalizedD X x (diagonalCatalytic 1) _
    (by simpa only [t] using diagonal_boundary_linear)

private theorem H_actual (x:S) :
    normalizedH X x (GF x x) bT = sq1 x*rH x := by
  rw [(concrete_boundary_jets x).2]
  exact normalizedH_double_zero X x boundaryAtOne boundaryFirstAtOne _ boundary_first_at_one

/-- The actual normalized counting invariant, not an independent assumed
boundary function, agrees at both x-roots. -/
theorem norm_root_equality (y:Rat) (p q:S) (hy0:y≠0) (hy1:y≠1)
    (hp0:p.cf 0=y) (hq0:q.cf 0=1)
    (hp:A202062.KernelBoundary.K X p (const y)=0)
    (hq:A202062.KernelBoundary.K X q (const y)=0) :
    norm p=norm q := by
  have hq1 := unit_branch_linear y hy1 q hq0 hq
  have hdiff : q-p≠0 := ne_of_cf _ 0 (by
    rw [cf_sub,hp0,hq0]; grind only)
  have hp0' : p≠0 := ne_of_cf _ 0 (hp0 ▸ hy0)
  have hq0' : q≠0 := ne_of_cf _ 0 (by rw [hq0]; decide)
  have hy0' : (const y:S)≠0 := ne_of_cf _ 0 (by rwa [cf_const0])
  have hpm : p-1≠0 := ne_of_cf _ 0 (by rw [cf_sub,cOne0,hp0]; grind only)
  have hqm : q-1≠0 := ne_of_cf _ 1 (by rw [cf_sub,cOne1,hq1]; grind)
  have hp1 : 1-p≠0 := by intro h; apply hpm; grind only
  have hq1' : 1-q≠0 := by intro h; apply hqm; grind only
  have hps : sq1 p≠0 := by unfold sq1; rw [Semiring.pow_succ,Semiring.pow_one]; exact mul_ne series_cancel hpm hpm
  have hqs : sq1 q≠0 := by unfold sq1; rw [Semiring.pow_succ,Semiring.pow_one]; exact mul_ne series_cancel hqm hqm
  have hE := (vieta series_cancel X p q (const y) t_ne (k_ne _) hdiff hp hq).2.2.2
  have hEn : disc X p*disc X q≠0 := by
    intro he
    rw [he,Semiring.mul_zero] at hE
    apply mul_ne series_cancel _ _ hE.symm
    · rw [Semiring.pow_succ,Semiring.pow_one]; exact mul_ne series_cancel x_ne x_ne
    · rw [Semiring.pow_succ,Semiring.pow_one]; exact mul_ne series_cancel hy0' hy0'
  have hpd : mDen X p≠0 := by
    unfold mDen
    rw [Semiring.pow_succ,Semiring.pow_one]
    exact mul_ne series_cancel (mul_ne series_cancel hp0' hp0') (fun h=>hEn (by rw [h,Semiring.zero_mul]))
  have hqd : mDen X q≠0 := by
    unfold mDen
    rw [Semiring.pow_succ,Semiring.pow_one]
    exact mul_ne series_cancel (mul_ne series_cancel hq0' hq0') (fun h=>hEn (by rw [h,Semiring.mul_zero]))
  have hJ := jNum_agrees series_cancel X p q (const y) one_ne t_ne (k_ne _) hdiff hp hq
  have hpB := counting_boundary p (const y) hp0' hy0' hp1 hp
  have hqB := counting_boundary q (const y) hq0' hy0' hq1' hq
  have hB : t X*disc X p*GF p p+X*t X*p*const y =
      t X*disc X q*GF q q+X*t X*q*const y := hpB.trans hqB.symm
  have hD := dNum_agrees series_cancel X p q (const y) (GF p p) (GF q q)
    one_ne t_ne (k_ne _) hdiff hp hq hB
  have hH := hNum_agrees series_cancel X p q (GF p p) (GF q q) bT t_ne hps hqs hJ hD
  exact reduced_product_agrees series_cancel X p q _ _ _ _ _ _ _ _ hpd hqd hps hqs hD hH
    (D_actual p) (D_actual q) (H_actual p) (H_actual q)

/-- The candidate is constant after showing that its normalized polynomial expression
lies in the rational-polynomial coefficient model. -/
theorem norm_constant_of_polynomial
    (hp:∃ a:Nat→List Rat, ∀ x:S, norm x=polynomialSeries a x) :
    ∀ x:S, norm x=norm 0 := by
  obtain ⟨a,ha⟩ := hp
  have i := kernel_pair_polynomial_constancy a (by
    intro y p q hy0 hy1 hp0 hq0 hp hq
    change polynomialSeries a p=polynomialSeries a q
    rw [←ha p,←ha q]
    exact norm_root_equality y p q hy0 hy1 hp0 hq0 hp hq)
  intro x
  rw [ha x,ha 0]
  exact (i x).trans (i 0).symm


theorem rD_polynomial : Family rD := by
  unfold rD reducedD
  repeat' first | apply Family.polynomial | apply Family.catalytic | apply Family.scalar |
    apply Family.add | apply Family.sub | apply Family.mul | apply Family.pow | apply Family.neg

theorem rH_polynomial : Family rH := by
  unfold rH reducedH
  repeat' first | apply Family.polynomial | apply Family.catalytic | apply Family.scalar |
    apply Family.add | apply Family.sub | apply Family.mul | apply Family.pow | apply Family.neg

theorem norm_polynomial : Family norm := Family.mul rD_polynomial rH_polynomial

/-- Exact constancy of the denominator-free counting invariant at all formal
catalytic arguments, with no hypothesis beyond the counting definitions. -/
theorem norm_constant (x:S) : norm x=norm 0 :=
  norm_constant_of_polynomial norm_polynomial x

theorem rH_at_zero : rH (0:S)=4*(1-X) := by
  have h := H_actual 0
  simp only [normalizedH,sq1] at h
  grind only

theorem norm_value_at_zero :
    norm (0:S)=4*(1-X)*(X*(1-X)*polynomialSeries (boundaryRemainder 0) 0-1-X) := by
  unfold norm
  rw [rH_at_zero]
  unfold rD reducedD
  grind only

theorem norm_constant_cf0 (x:S) : (norm x).cf 0 = -4 := by
  rw [norm_constant,norm_value_at_zero]
  simp only [cf_mul0,cf_sub,cf_X0,cOne0]
  have e : (4:S).cf 0=(4:Rat) := rfl
  rw [e]
  grind only


/-- Numerator of J−b over t²*x²*(1−tx)*(x−1)². -/
def clearedJ (x:S) : S := t X*(sq1 x)^2*rH x-4*X*(mDen X x)^2*rD x

/-- Numerator of J−b−2aD over the same denominator. -/
def clearedQ (x:S) : S := t X*(sq1 x)^2*rH x+4*X*(mDen X x)^2*rD x

/-- Identification of the cleared J−b expression with the explicit J numerator. -/
theorem clearedJ_actual (x:S) :
    clearedJ x=4*jNum X x-bT*t X*sq1 x*mDen X x := by
  have e := hNum_certificate X x (GF x x) bT
  rw [D_actual x,H_actual x] at e
  unfold clearedJ
  grind only

/-- The full quadratic counting identity with no formal Laurent division.
Its right-hand scalar is the actual normalized counting boundary. -/
theorem cleared_square_identity (x:S) :
    (clearedQ x)^2=(clearedJ x)^2+
      16*X*t X*(sq1 x)^2*(mDen X x)^2*norm 0 := by
  rw [←norm_constant x]
  unfold clearedQ clearedJ norm
  grind only

#print axioms clearedJ_actual
#print axioms cleared_square_identity
#print axioms norm_constant
#print axioms norm_constant_cf0
#print axioms norm_root_equality
#print axioms norm_constant_of_polynomial
end A202062.NormalizedInvariant
