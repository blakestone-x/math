import FormalSubstitution

/-! Exact diagonal boundary derivative at x=1 from the branching count. -/
namespace A202062.Counting
open Lean Grind
open A202062.GenericSeries
local notation "S" => Series Rat

private def xOne : S := 1+X

private theorem xOne0 : xOne.cf 0=1 := by
  rw [show xOne.cf 0 = (1:S).cf 0+(X:S).cf 0 from rfl,cf_X0]
  change (1:Rat)+0=1
  grind

private theorem xOne1 : xOne.cf 1=1 := by
  change (0:Rat)+1=1
  grind

private theorem mul1 (a b:S) :
    (a*b).cf 1=a.cf 0*b.cf 1+a.cf 1*b.cf 0 := rfl

private theorem onePowRat (n:Nat) : (1:Rat)^n=1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Semiring.pow_succ,ih]; grind

private theorem xOnePow1 (n:Nat) : (xOne^n).cf 1 = (n:Rat) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Semiring.pow_succ,mul1,cf_pow0,xOne0,xOne1,ih]
    rw [onePowRat]
    grind

private theorem step_len (q:Label) : (step q).length=q.1+q.2.1+1 := by
  obtain ⟨a,s,h⟩ := q
  simp [step]
  omega

private theorem xOne_weight (q:Label) :
    (wt xOne xOne q).cf 1 = ((q.1+q.2.1:Nat):Rat) := by
  unfold wt
  rw [←Semiring.pow_add,xOnePow1]

private theorem evalF_cons (q:Label) (l:List Label) (x y:S) :
    evalF (q::l) x y=wt x y q+evalF l x y := rfl

/-- At each nonempty length, the total diagonal exponent equals
(next-length count) minus (current-length count). -/
theorem diagonal_degree_by_children (l:List Label) :
    (evalF l xOne xOne).cf 1+(l.length:Rat) = ((l.flatMap step).length:Rat) := by
  induction l with
  | nil => change (0:Rat)+0=0; grind
  | cons q l ih =>
    simp only [evalF_cons,cf_add,xOne_weight,List.length_cons,List.flatMap_cons,List.length_append,step_len]
    grind

def boundaryAtOne : S :=
  ⟨fun n=>match n with | 0=>0 | k+1=>((levels k).length:Rat)⟩

def boundaryFirstAtOne : S :=
  ⟨fun n=>match n with | 0=>0 | k+1=>(evalF (levels k) xOne xOne).cf 1⟩

/-- The counting generating function satisfies z(B′(1)+1)=(1−z)B(1).
Here the prime means the first Taylor coefficient in the diagonal catalytic
variable, and X in the displayed identity is the length variable. -/
theorem boundary_first_at_one : X*(boundaryFirstAtOne+1)=(1-X)*boundaryAtOne := by
  have he : (1-X)*boundaryAtOne=boundaryAtOne-X*boundaryAtOne := by grind only
  rw [he]
  apply ext; intro n
  cases n with
  | zero =>
    rw [Xmul0,cf_sub,Xmul0]
    change (0:Rat)=0-0
    grind
  | succ n =>
    rw [XmulS,cf_sub,XmulS,cf_add]
    cases n with
    | zero => change (0:Rat)+1=1-0; grind
    | succ n =>
      have h := diagonal_degree_by_children (levels n)
      have h' : (levels n).flatMap step=levels (n+1) := rfl
      rw [h'] at h
      change (evalF (levels n) xOne xOne).cf 1+(const (1:Rat)).cf (n+1) =
        ((levels (n+1)).length:Rat)-((levels n).length:Rat)
      simp [const]
      grind

#print axioms boundary_first_at_one
end A202062.Counting
