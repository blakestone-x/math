import NormalizedInvariant

/-! First-order polynomial expansion without analytic or Laurent differentiation. -/
open Lean Grind
namespace A202062.PolynomialJets
open A202062.GenericSeries A202062.PolynomialDivision A202062.FormalKernel
open A202062.NormalizedInvariant
local notation "A" => Series Rat

/-- A first-order jet with a remainder that is an actual series of polynomials. -/
def Jet (f:A→A) (h v d:A) : Prop :=
  ∃ g:A→A, Family g ∧ ∀ x, f x=v+(x-h)*d+(x-h)^2*g x

theorem jet_any (p:Nat→P) (h:A) : ∃ d:A, Jet (polynomialSeries p) h (polynomialSeries p h) d := by
  obtain ⟨q,hq⟩ := moving_division p h
  obtain ⟨r,hr⟩ := moving_division q h
  refine ⟨polynomialSeries q h,polynomialSeries r,Family.polynomial r,?_⟩
  intro x
  rw [hq x,hr x]
  grind only

theorem Jet.value {f:A→A} {h v d:A} (j:Jet f h v d) : f h=v := by
  obtain ⟨g,_,hg⟩ := j
  rw [hg h]
  grind only

theorem Jet.scalar (a h:A) : Jet (fun _=>a) h a 0 := by
  refine ⟨fun _=>0,Family.scalar 0,?_⟩
  intro x
  grind only

theorem Jet.var (h:A) : Jet (fun x=>x) h h 1 := by
  refine ⟨fun _=>0,Family.scalar 0,?_⟩
  intro x
  grind only

theorem Jet.add {f g:A→A} {h v w d e:A} (fJ:Jet f h v d) (gJ:Jet g h w e) :
    Jet (fun x=>f x+g x) h (v+w) (d+e) := by
  obtain ⟨p,hp,ep⟩ := fJ; obtain ⟨q,hq,eq⟩ := gJ
  refine ⟨fun x=>p x+q x,Family.add hp hq,?_⟩
  intro x
  dsimp only
  rw [ep,eq]
  grind only

theorem Jet.sub {f g:A→A} {h v w d e:A} (fJ:Jet f h v d) (gJ:Jet g h w e) :
    Jet (fun x=>f x-g x) h (v-w) (d-e) := by
  obtain ⟨p,hp,ep⟩ := fJ; obtain ⟨q,hq,eq⟩ := gJ
  refine ⟨fun x=>p x-q x,Family.sub hp hq,?_⟩
  intro x
  dsimp only
  rw [ep,eq]
  grind only

theorem Jet.mul {f g:A→A} {h v w d e:A} (fJ:Jet f h v d) (gJ:Jet g h w e) :
    Jet (fun x=>f x*g x) h (v*w) (d*w+v*e) := by
  obtain ⟨p,hp,ep⟩ := fJ; obtain ⟨q,hq,eq⟩ := gJ
  let rem (x:A) := v*q x+w*p x+d*e+(x-h)*(d*q x+e*p x)+(x-h)^2*p x*q x
  have hrem : Family rem := by
    unfold rem
    repeat' first | exact hp | exact hq | apply Family.scalar | apply Family.catalytic |
      apply Family.add | apply Family.sub | apply Family.mul | apply Family.pow
  refine ⟨rem,hrem,?_⟩
  intro x
  dsimp only [rem]
  rw [ep,eq]
  grind only

theorem Jet.square {f:A→A} {h v d:A} (j:Jet f h v d) :
    Jet (fun x=>f x^2) h (v^2) (2*v*d) := by
  have hj := Jet.mul j j
  have he : (fun x=>f x*f x)=(fun x=>f x^2) := by funext x; grind only
  rw [he,show v*v=v^2 by grind only,show d*v+v*d=2*v*d by grind only] at hj
  exact hj

private theorem zero_cf (k:Nat) : (0:A).cf k=0 := by
  change (const (0:Rat)).cf k=0
  simp [const]

private theorem xPow_mul_low (a:A) (n k:Nat) (hk:k<n) : ((X:A)^n*a).cf k=0 := by
  induction n generalizing k with
  | zero => omega
  | succ n ih =>
    rw [Semiring.pow_succ,CommSemiring.mul_comm (X^n) X,Semiring.mul_assoc]
    cases k with
    | zero => exact Xmul0 _
    | succ k => rw [XmulS]; exact ih k (by omega)

private theorem xPow_ne (n:Nat) : (X:A)^n≠0 := by
  induction n with
  | zero =>
    rw [Semiring.pow_zero]
    intro e
    have h := congrArg (fun p:A=>p.cf 0) e
    change (1:Rat)=0 at h
    contradiction
  | succ n ih =>
    rw [Semiring.pow_succ]
    apply A202062.CrossInvariant.mul_ne series_cancel ih
    intro e
    have h := congrArg (fun p:A=>p.cf 1) e
    change (1:Rat)=0 at h
    contradiction

/-- Uniqueness of the jet uses h+rⁿ for arbitrarily large n; it does not
depend on how a polynomial-family representation was chosen. -/
theorem Jet.unique {f:A→A} {h v d e:A} (fJ:Jet f h v d) (gJ:Jet f h v e) : d=e := by
  obtain ⟨p,_,hp⟩ := fJ; obtain ⟨q,_,hq⟩ := gJ
  apply ext; intro n
  let x := h+(X:A)^(n+1)
  have hu : x-h = (X:A)^(n+1) := by unfold x; grind only
  have e1 := (hp x).symm.trans (hq x)
  rw [hu] at e1
  have e2 : (X:A)^(n+1)*(d-e+(X:A)^(n+1)*(p x-q x))=0 := by
    clear hp hq hu
    grind only
  have e3 := series_cancel _ _ (xPow_ne (n+1)) e2
  have e4 := congrArg (fun s:A=>s.cf n) e3
  dsimp only at e4
  rw [cf_add,cf_sub,xPow_mul_low _ _ _ (by omega),zero_cf] at e4
  grind only

/-- A square identity may now be differentiated algebraically from actual
first-order expansions, rather than accepting the derivative relation as a hypothesis. -/
theorem square_jet_derivative {Q J C:A→A} {h v w c d e:A}
    (hQ:Jet Q h v d) (hJ:Jet J h w e) (hC:Jet C h c 0)
    (hEq:∀ x,(Q x)^2=(J x)^2+C x) :
    2*v*d=2*w*e := by
  have j₀ := (Jet.square hJ).add hC
  have hf : (fun x=>(J x)^2+C x)=(fun x=>(Q x)^2) := funext (fun x=>(hEq x).symm)
  rw [hf,show 2*w*e+0=2*w*e by grind only] at j₀
  have hv : v^2=w^2+c := by
    have h := hEq h
    rw [hQ.value,hJ.value,hC.value] at h
    exact h
  rw [←hv] at j₀
  exact Jet.unique (Jet.square hQ) j₀

#print axioms Jet.unique
#print axioms square_jet_derivative
end A202062.PolynomialJets
