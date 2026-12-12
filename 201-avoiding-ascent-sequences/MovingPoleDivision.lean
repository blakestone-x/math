import InvariantPeeling

/-! Moving-pole division for formal series with polynomial coefficients.
This packages coefficientwise cancellation of x−1/(1−z), not merely the fixed x−1 case. -/
open Lean Grind
namespace A202062.PolynomialDivision
open A202062.GenericSeries A202062.FormalKernel
abbrev S := Series Rat
abbrev P := List Rat

def polynomialSeries (p : Nat→P) (x:S) : S :=
  diagonal (fun n => horner const x (p n))

private def addP : P → P → P
  | [], q => q
  | p, [] => p
  | a::p,b::q => (a+b)::addP p q

private theorem horner_addP (x:S) (p q:P) :
    horner const x (addP p q) = horner const x p + horner const x q := by
  induction p generalizing q with
  | nil => simp only [addP,horner]; grind only
  | cons a p ih =>
    cases q with
    | nil => simp only [addP,horner]; grind only
    | cons b q =>
      simp only [addP,horner,const_add,ih]
      grind only

private theorem diag_constants (f:Nat→Rat) : diagonal (fun i=>const (f i)) = (⟨f⟩:S) := by
  apply ext; intro n
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    rw [diagonalS, show (const (f 0)).cf (n+1)=0 by simp [const]]
    have h := ih (fun i=>f (i+1))
    change (diagonal (fun i=>const (f (i+1)))).cf n=f (n+1) at h
    rw [h, Semiring.add_comm, Semiring.add_zero]

private theorem horner_series_coeff (x:S) (p:List S) :
    horner id x p = diagonal (fun n=>horner const x (p.map (fun a=>a.cf n))) := by
  induction p with
  | nil =>
    symm
    change diagonal (fun _=>(0:S))=0
    apply ext; intro n
    rw [show diagonal (fun _=>(0:S)) = (⟨fun _=>0⟩:S) from diag_constants _]
    change (0:Rat)=(const (0:Rat)).cf n
    simp [const]
  | cons a p ih =>
    simp only [horner,List.map_cons,id_eq,diagonal_add,diagonal_mul]
    rw [diag_constants,←ih]

private def triangle (f : Nat→Nat→S) : Nat→S
  | 0 => f 0 0
  | n+1 => f 0 (n+1)+triangle (fun i j=>f (i+1) j) n

private theorem diagonal_triangle (f:Nat→Nat→S) :
    diagonal (fun i=>diagonal (f i)) = diagonal (triangle f) := by
  apply ext
  intro n
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    have e := ih (fun i j=>f (i+1) j)
    rw [diagonalS,diagonalS,diagonalS]
    change (f 0 0).cf (n+1)+(diagonal (fun j=>f 0 (j+1))).cf n+
        (diagonal (fun i=>diagonal (f (i+1)))).cf n =
        (f 0 0).cf (n+1)+(diagonal (fun j=>f 0 (j+1)+triangle (fun i j=>f (i+1) j) j)).cf n
    rw [diagonal_add,cf_add,e]
    grind only

private def triangleP (f : Nat→Nat→P) : Nat→P
  | 0 => f 0 0
  | n+1 => addP (f 0 (n+1)) (triangleP (fun i j=>f (i+1) j) n)

private theorem horner_triangle (x:S) (f:Nat→Nat→P) (n:Nat) :
    horner const x (triangleP f n) =
      triangle (fun i j=>horner const x (f i j)) n := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    rw [triangleP,triangle,horner_addP,ih]

/-- Any locally finite sum of polynomials with series coefficients can be
regrouped as a series with polynomial coefficients over the base field. -/
theorem flatten (f:Nat→List S) :
    ∃ q:Nat→P, ∀ x:S, diagonal (fun i=>horner id x (f i))=polynomialSeries q x := by
  let g (i j:Nat) : P := (f i).map (fun a=>a.cf j)
  refine ⟨triangleP g,?_⟩
  intro x
  unfold polynomialSeries
  have e : (fun i=>horner id x (f i))=(fun i=>diagonal (fun n=>horner const x (g i n))) :=
    funext (fun i=>horner_series_coeff x (f i))
  rw [e,diagonal_triangle]
  congr 1
  funext n
  exact (horner_triangle x g n).symm

private def quotient (a:S) : List S→List S
  | [] => []
  | [_] => []
  | _::b::p => horner id a (b::p) :: quotient a (b::p)

private theorem quotient_identity (a x:S) (p:List S) :
    horner id x p=horner id a p + (x-a)*horner id x (quotient a p) := by
  induction p with
  | nil => simp [horner,quotient]; grind
  | cons b p ih =>
    cases p with
    | nil => simp [horner,quotient]; grind
    | cons c p =>
      rw [quotient]
      change b + x*horner id x (c::p) = b + a*horner id a (c::p) +
        (x-a)*(horner id a (c::p)+x*horner id x (quotient a (c::p)))
      grind only

private theorem horner_lift (x:S) (p:P) : horner id x (p.map const)=horner const x p := by
  induction p with
  | nil => rfl
  | cons a p ih => simp [horner,ih]

/-- Synthetic division at a moving series root, with a genuine rational
polynomial in x at each degree of z in the resulting quotient. -/
theorem moving_division (p:Nat→P) (a:S) :
    ∃ q:Nat→P, ∀ x:S,
      polynomialSeries p x = polynomialSeries p a+(x-a)*polynomialSeries q x := by
  let f (n:Nat) := quotient a ((p n).map const)
  obtain ⟨q,hq⟩ := flatten f
  refine ⟨q,?_⟩
  intro x
  unfold polynomialSeries
  have he : (fun n=>horner const x (p n)) =
      (fun n=>horner const a (p n)+(x-a)*horner id x (f n)) := by
    funext n
    have h := quotient_identity a x ((p n).map const)
    rw [horner_lift,horner_lift] at h
    exact h
  rw [he,diagonal_add,diagonal_mul,hq x]
  rfl

/-- Cancellation at any moving series root. In the manuscript this removes
the factor 1−(1−z)x after setting a=1/(1−z) and rescaling by the unit −(1−z). -/
theorem moving_pole_cancellation (p:Nat→P) (a:S) (ha:polynomialSeries p a=0) :
    ∃ q:Nat→P, ∀ x:S, polynomialSeries p x=(x-a)*polynomialSeries q x := by
  obtain ⟨q,h⟩ := moving_division p a
  refine ⟨q,fun x=>?_⟩
  rw [h,ha]
  grind only


private theorem horner_scale (a x:S) (p:P) :
    horner id x (p.map (fun c=>a*const c)) = a*horner const x p := by
  induction p with
  | nil => change (0:S)=a*0; grind only
  | cons c p ih =>
    simp only [List.map_cons,horner,id_eq,ih]
    grind only

/-- A scalar formal-series multiple still has polynomial coefficients. -/
theorem polynomialSeries_scale (a:S) (p:Nat→P) :
    ∃ q:Nat→P, ∀ x:S, a*polynomialSeries p x=polynomialSeries q x := by
  obtain ⟨q,hq⟩ := flatten (fun n=>(p n).map (fun c=>a*const c))
  refine ⟨q,?_⟩
  intro x
  rw [←hq x]
  unfold polynomialSeries
  simp only [horner_scale,diagonal_mul]

/-- The regular geometric series a=1/(1−z). -/
def geometric : S := ⟨fun _=>1⟩

theorem geometric_inverse : (1-X)*geometric = 1 := by
  have e : (1-X)*geometric=geometric-X*geometric := by grind only
  rw [e]
  apply ext; intro n
  cases n with
  | zero => rw [cf_sub,Xmul0]; change (1:Rat)-0=1; grind
  | succ n =>
    rw [cf_sub,XmulS]
    change (1:Rat)-1=(const (1:Rat)).cf (n+1)
    simp [const]
    grind

/-- Exact removal of the manuscript's moving denominator 1−(1−z)x. -/
theorem one_sub_t_x_cancellation (p:Nat→P) (hp:polynomialSeries p geometric=0) :
    ∃ q:Nat→P, ∀ x:S, polynomialSeries p x=(1-(1-X)*x)*polynomialSeries q x := by
  obtain ⟨q,hq⟩ := moving_pole_cancellation p geometric hp
  obtain ⟨r,hr⟩ := polynomialSeries_scale (-geometric) q
  refine ⟨r,?_⟩
  intro x
  rw [hq x,←hr x]
  have he := geometric_inverse
  clear hq hr hp
  grind only

#print axioms moving_pole_cancellation
#print axioms one_sub_t_x_cancellation
end A202062.PolynomialDivision
