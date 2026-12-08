import FamilyHensel

/-! Derivatives of coefficientwise polynomial functions, constructed by synthetic division. -/
open Lean Grind
namespace A202062.FamilyHensel
open A202062.GenericSeries A202062.FormalKernel A202062.PolynomialDivision
open A202062.PolynomialJets
local notation "A" => Series Rat

private def pad : P→P→P
  | [], q => q
  | p, [] => p
  | a::p,b::q => (a+b)::pad p q

private theorem eval_pad (x:A) (p q:P) :
    horner const x (pad p q)=horner const x p+horner const x q := by
  induction p generalizing q with
  | nil => simp only [pad,horner]; grind only
  | cons a p ih =>
    cases q with
    | nil => simp only [pad,horner]; grind only
    | cons b q => simp only [pad,horner,const_add,ih]; grind only

private def deriveCoeffs : P→P
  | [] => []
  | _::p => pad p (0::deriveCoeffs p)

private theorem derive_evaluate (h:A) (a:Rat) (p:P) :
    horner const h (deriveCoeffs (a::p)) =
      horner const h p+h*horner const h (deriveCoeffs p) := by
  simp only [deriveCoeffs,eval_pad,horner,const_zero]
  grind only

private def syn (h:A) : P→List A
  | [] => []
  | [_] => []
  | _::b::p => horner const h (b::p) :: syn h (b::p)

private theorem syn_eval (h x:A) (p:P) :
    horner const x p = horner const h p+(x-h)*horner id x (syn h p) := by
  induction p with
  | nil => simp only [syn,horner]; grind only
  | cons a p ih =>
    cases p with
    | nil => simp only [syn,horner]; grind only
    | cons b p =>
      change const a+x*horner const x (b::p)=const a+h*horner const h (b::p)+
        (x-h)*(horner const h (b::p)+x*horner id x (syn h (b::p)))
      grind only

private theorem syn_der (h:A) (p:P) :
    horner id h (syn h p)=horner const h (deriveCoeffs p) := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    rw [derive_evaluate]
    cases p with
    | nil => simp only [syn,horner,deriveCoeffs]; grind only
    | cons b p =>
      change horner const h (b::p)+h*horner id h (syn h (b::p))=_
      rw [ih]

theorem jet_of_derivation (p:Nat→P) (h:A) :
    Jet (polynomialSeries p) h (polynomialSeries p h)
      (polynomialSeries (fun n=>deriveCoeffs (p n)) h) := by
  obtain ⟨q,hq⟩ := flatten (fun n=>syn h (p n))
  obtain ⟨rem,hr⟩ := moving_division q h
  have e (x:A) : polynomialSeries p x=polynomialSeries p h+(x-h)*polynomialSeries q x := by
    rw [←hq x]
    unfold polynomialSeries
    have hF := funext (fun n=>syn_eval h x (p n))
    rw [hF,diagonal_add,diagonal_mul]
  have he : polynomialSeries q h=polynomialSeries (fun n=>deriveCoeffs (p n)) h := by
    rw [←hq h]
    unfold polynomialSeries
    congr 1
    funext n
    exact syn_der h (p n)
  refine ⟨polynomialSeries rem,Family.polynomial _,?_⟩
  intro x
  rw [e x,hr x,he]
  grind only

/-- Every polynomial family has a derivative that is itself a polynomial family,
and gives an exact first-order jet at every argument. -/
theorem polynomial_derivative {f:A→A} (hf:Family f) :
    ∃ d:A→A, Family d ∧ ∀ h, Jet f h (f h) (d h) := by
  obtain ⟨p,hp⟩ := hf
  have he : f=polynomialSeries p := funext hp
  rw [he]
  exact ⟨_,Family.polynomial _,jet_of_derivation p⟩


private def addA : List A→List A→List A
  | [], q => q
  | p, [] => p
  | a::p,b::q => (a+b)::addA p q

private theorem horner_addA (x:A) (p q:List A) :
    horner id x (addA p q)=horner id x p+horner id x q := by
  induction p generalizing q with
  | nil => simp only [addA,horner]; grind only
  | cons a p ih =>
    cases q with
    | nil => simp only [addA,horner]; grind only
    | cons b q => simp only [addA,horner,id_eq,ih]; grind only

private theorem horner_scaleA (a x:A) (p:List A) :
    horner id x (p.map (a*·))=a*horner id x p := by
  induction p with
  | nil => simp only [horner,List.map_nil]; grind only
  | cons b p ih => simp only [horner,id_eq,List.map_cons,ih]; grind only

private def affineA (a b:A) : P→List A
  | [] => []
  | c::p =>
    addA [const c] (addA ((affineA a b p).map (a*·)) (0::(affineA a b p).map (b*·)))

private theorem affine_horner (a b x:A) (p:P) :
    horner id x (affineA a b p)=horner const (a+b*x) p := by
  induction p with
  | nil => rfl
  | cons c p ih =>
    simp only [affineA,horner_addA,horner,id_eq,horner_scaleA,ih]
    grind only

theorem Family.affine {f:A→A} (hf:Family f) (a b:A) :
    Family (fun x=>f (a+b*x)) := by
  obtain ⟨p,hp⟩ := hf
  obtain ⟨q,hq⟩ := flatten (fun i=>affineA a b (p i))
  refine ⟨q,?_⟩
  intro x
  change f (a+b*x)=polynomialSeries q x
  rw [hp,←hq]
  unfold polynomialSeries
  congr 1
  funext n
  exact (affine_horner a b x (p n)).symm


noncomputable def derivative (f:A→A) (hf:Family f) : A→A :=
  Classical.choose (polynomial_derivative hf)

theorem derivative_family (f:A→A) (hf:Family f) : Family (derivative f hf) :=
  (Classical.choose_spec (polynomial_derivative hf)).1

theorem derivative_jet (f:A→A) (hf:Family f) (h:A) : Jet f h (f h) (derivative f hf h) :=
  (Classical.choose_spec (polynomial_derivative hf)).2 h

#print axioms Family.affine
#print axioms polynomial_derivative
end A202062.FamilyHensel
