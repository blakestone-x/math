import PolynomialJets

/-! Hensel lifting directly for polynomial-coefficient generating functions. -/
open Lean Grind
namespace A202062.FamilyHensel
open A202062.GenericSeries A202062.FormalKernel A202062.PolynomialDivision
open A202062.NormalizedInvariant A202062.PolynomialJets
local notation "A" => Series Rat

private theorem diag_peel (f:Nat→A) :
    diagonal f=f 0+X*diagonal (fun i=>f (i+1)) := by
  apply ext; intro n
  cases n with
  | zero => rw [diagonal0,cf_add,Xmul0,Semiring.add_zero]
  | succ n => rw [diagonalS,cf_add,XmulS]

theorem Family.factor_X {f:A→A} (hf:Family f) (h:∀ x,(f x).cf 0=0) :
    ∃ g:A→A, Family g ∧ ∀ x, f x=X*g x := by
  obtain ⟨p,hp⟩ := hf
  have e : ∀ x:A, horner const x (p 0)=0 := by
    apply rat_horner_zero
    intro y _ _
    have h' := h (const y)
    rw [hp] at h'
    unfold polynomialSeries at h'
    rwa [diagonal0,horner_cf_zero,cf_const0] at h'
  refine ⟨polynomialSeries (fun n=>p (n+1)),Family.polynomial _,?_⟩
  intro x
  rw [hp x]
  unfold polynomialSeries
  rw [diag_peel,e]
  grind only

private theorem horner_agree (p:P) {x y:A} {n:Nat} (h:Agree n x y) :
    Agree n (horner const x p) (horner const y p) := by
  induction p with
  | nil => exact agree_refl _ _
  | cons a p ih =>
    exact agree_add (agree_refl _ _) (agree_mul h ih)

private theorem diagonal_agree (f g:Nat→A) (n:Nat) (h:∀ i, Agree n (f i) (g i)) :
    Agree n (diagonal f) (diagonal g) := by
  intro k hk
  induction k generalizing f g with
  | zero => rw [diagonal0,diagonal0,h 0 0 hk]
  | succ k ih =>
    rw [diagonalS,diagonalS,h 0 _ hk,ih _ _ (fun i=>h (i+1)) (by omega)]

theorem Family.agrees {f:A→A} (hf:Family f) (n:Nat) (x y:A) (h:Agree n x y) :
    Agree n (f x) (f y) := by
  obtain ⟨p,hp⟩ := hf
  rw [hp x,hp y]
  exact diagonal_agree _ _ n (fun i=>horner_agree (p i) h)

theorem Family.jet {f:A→A} (hf:Family f) (h:A) : ∃ d, Jet f h (f h) d := by
  obtain ⟨p,hp⟩ := hf
  have he : f=polynomialSeries p := funext hp
  rw [he]
  exact jet_any p h

/-- Taking the leading length coefficient commutes with differentiation at a
formal catalytic argument. -/
theorem jet_residue {f g:A→A} {h f0 g0 f' g':A}
    (hf:Family f) (hg:Family g) (jf:Jet f h f0 f') (jg:Jet g h g0 g')
    (he:∀ x,(f x).cf 0=(g x).cf 0) : f'.cf 0=g'.cf 0 := by
  obtain ⟨Q,hQ,eQ⟩ := Family.factor_X (Family.sub hf hg) (by
    intro x; rw [cf_sub,he]; grind only)
  obtain ⟨d,hd⟩ := Family.jet hQ h
  have js := Jet.sub jf jg
  have hM := Jet.mul (Jet.scalar (X:A) h) hd
  have hm : (fun x=>(X:A)*Q x)=(fun x=>f x-g x) := funext (fun x=>(eQ x).symm)
  have hV : f0-g0=X*Q h := by
    have e := eQ h
    rwa [jf.value,jg.value] at e
  have hD : (0:A)*Q h+X*d=X*d := by grind only
  rw [hm,←hV,hD] at hM
  have hh := Jet.unique js hM
  have hd0 := congrArg (fun x:A=>x.cf 0) hh
  dsimp only at hd0
  rw [cf_sub,Xmul0] at hd0
  grind only

private theorem Xcancel (a:A) (h:X*a=0) : a=0 := by
  exact series_cancel _ _ (by intro h0; have e := congrArg (fun p:A=>p.cf 1) h0; change (1:Rat)=0 at e; contradiction) h

/-- A simple zero of the leading catalytic polynomial lifts to a unique zero. -/
theorem family_simple_root (f g:A→A) (hf:Family f) (hg:Family g)
    (a d:Rat) (hd:d≠0)
    (hEq:∀ x,(f x).cf 0=(g x).cf 0)
    (hJet:Jet g (const a) 0 (const d)) :
    ∃ x:A, x.cf 0=a ∧ f x=0 ∧ ∀ y:A,y.cf 0=a → f y=0 → y=x := by
  obtain ⟨Q,hQ,eQ⟩ := Family.factor_X (Family.sub hf hg) (by
    intro x; rw [cf_sub,hEq]; grind only)
  obtain ⟨W,hW,eW⟩ := hJet
  let x (v:A) := const a+X*v
  let P (v:A) := X*v^2*W (x v)+Q (x v)
  let step (v:A) := -(const d⁻¹)*P v
  have hi : const d*(const d⁻¹:A)=1 := by rw [←const_mul,Field.mul_inv_cancel hd,const_one]
  have hguard (n:Nat) (v w:A) (h:Agree n v w) : Agree (n+1) (step v) (step w) := by
    have h₁ : Agree (n+1) (x v) (x w) :=
      agree_add (agree_refl _ _) (agree_step_of_mulX h)
    exact agree_mul (agree_refl _ _) (agree_add
      (agree_mul (agree_step_of_mulX (agree_pow h 2)) (Family.agrees hW _ _ _ h₁))
      (Family.agrees hQ _ _ _ h₁))
  have hnorm (v:A) : f (x v)=X*(const d*v+P v) := by
    have e₁ := eQ (x v)
    have e₂ := eW (x v)
    have h : x v-const a=X*v := by unfold x; grind only
    rw [h] at e₂
    unfold P
    grind only
  have hiff (v:A) : f (x v)=0 ↔ v=step v := by
    rw [hnorm]
    unfold step
    constructor
    · intro hv
      have h := Xcancel _ hv
      grind only
    · intro hv
      grind only
  obtain ⟨v,hv,huni⟩ := fixed_point step hguard
  refine ⟨x v,?_,(hiff v).2 hv,?_⟩
  · unfold x; rw [cf_add,cf_const0,Xmul0,Semiring.add_zero]
  · intro y hy h
    have he : y=x (tail y) := by unfold x; rw [←hy]; exact Xtail y
    rw [he] at h
    rw [he,huni _ ((hiff _).1 h)]

#print axioms family_simple_root
#print axioms jet_residue
end A202062.FamilyHensel
