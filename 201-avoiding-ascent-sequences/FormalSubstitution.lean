import GenericSeries
import CountingKernel
import KernelBoundary

open Lean Grind
namespace A202062.FormalKernel
open A202062.GenericSeries
open A202062.Counting
variable {R : Type} [CommRing R]
local notation "S" => Series R

@[local simp] theorem cf_zero (n:Nat) : (0:S).cf n=0 := by change (const (0:R)).cf n=0; simp [const]

def diagonalCoeff (f : Nat → S) : Nat → R
  | 0 => (f 0).cf 0
  | n+1 => (f 0).cf (n+1)+diagonalCoeff (fun i => f (i+1)) n

/-- The locally finite sum ∑ Xⁿ f(n); each coefficient uses only finitely many inputs. -/
def diagonal (f : Nat → S) : S := ⟨diagonalCoeff f⟩
@[simp] theorem diagonal0 (f : Nat→S) : (diagonal f).cf 0=(f 0).cf 0 := rfl
@[simp] theorem diagonalS (f : Nat→S) (n:Nat) :
    (diagonal f).cf (n+1)=(f 0).cf (n+1)+(diagonal (fun i=>f (i+1))).cf n := rfl

theorem diagonal_add (f g : Nat→S) : diagonal (fun n=>f n+g n) = diagonal f+diagonal g := by
  apply ext
  intro n
  induction n generalizing f g with
  | zero => simp
  | succ n ih =>
    have e := ih (fun i=>f (i+1)) (fun i=>g (i+1))
    simp only [diagonalS,cf_add] at *
    grind

theorem diagonal_mul (a:S) (f:Nat→S) : diagonal (fun n=>a*f n) = a*diagonal f := by
  apply ext
  intro n
  induction n generalizing a f with
  | zero => simp
  | succ n ih =>
    have e := ih a (fun i=>f (i+1))
    simp only [diagonalS] at *
    change (a*f 0).cf (n+1) +(diagonal (fun i=>a*f (i+1))).cf n =
      a.cf 0 * ((f 0).cf (n+1) + (diagonal (fun i=> f (i+1))).cf n) + conv (tail a) (diagonal f) n
    change (diagonal (fun i => a*f (i+1))).cf n = conv a (diagonal (fun i=>f (i+1))) n at e
    rw [e]
    change a.cf 0*(f 0).cf (n+1) + conv (tail a) (f 0) n +
        conv a (diagonal (fun i=>f (i+1))) n = _
    suffices h : conv (tail a) (diagonal f) n = conv (tail a) (f 0) n +
        conv a (diagonal (fun i=>f (i+1))) n -
        a.cf 0*(diagonal (fun i=>f (i+1))).cf n by rw [h]; grind
    -- Peeling the diagonal is easier via its associated formal series identity.
    have hdecomp : diagonal f = f 0 + X*diagonal (fun i=>f (i+1)) := by
      apply ext; intro i
      cases i <;> simp [Semiring.add_zero,Semiring.zero_mul]
    have hp : (tail a * diagonal f).cf n =
        (tail a * f 0).cf n + (X * (tail a * diagonal (fun i=>f (i+1)))).cf n := by
      conv => lhs; rw [hdecomp]
      have hp' : tail a * (f 0 + X*diagonal (fun i=>f (i+1))) =
          tail a*f 0 + X*(tail a * diagonal (fun i=>f (i+1))) := by grind
      rw [hp',cf_add]
    change (tail a * diagonal f).cf n = (tail a * f 0).cf n +
      (a * diagonal (fun i=>f (i+1))).cf n -
      a.cf 0*(diagonal (fun i=>f (i+1))).cf n
    rw [hp]
    cases n with
    | zero => simp [Semiring.zero_mul]; grind
    | succ n =>
      rw [XmulS]
      change _ = _ + (a.cf 0 * (diagonal (fun i=>f (i+1))).cf (n+1) +
          conv (tail a) (diagonal (fun i=>f (i+1))) n) -
        a.cf 0*(diagonal (fun i=>f (i+1))).cf (n+1)
      change _ + conv (tail a) (diagonal (fun i=>f (i+1))) n = _
      grind

theorem diagonal_delay (f : Nat→S) :
    diagonal (fun n => match n with | 0 => 0 | i+1 => f i) = X*diagonal f := by
  apply ext; intro n
  cases n with
  | zero => rw [diagonal0, Xmul0]; exact cf_zero 0
  | succ n => rw [diagonalS,XmulS]; change (0:S).cf (n+1) + _ = _; rw [cf_zero]; grind

theorem diagonal_neg (f : Nat→S) : diagonal (fun n=>-f n) = -diagonal f := by
  have h := diagonal_mul (-1:S) f
  have e (a:S) : (-1:S)*a = -a := by grind
  simp only [e] at h
  exact h

theorem diagonal_sub (f g : Nat→S) : diagonal (fun n=>f n-g n) = diagonal f-diagonal g := by
  simp only [Ring.sub_eq_add_neg, diagonal_add, diagonal_neg]

/-- Evaluating the catalytic variables at series is legitimate, including nonzero constant terms. -/
def GF (x y:S) : S := diagonal (fun i => FC (i:Int) x y)

private theorem diag_shift1 (x y:S) :
    diagonal (fun i:Nat=>FC ((i:Int)-1) x y) = X*GF x y := by
  unfold GF
  rw [←diagonal_delay]
  congr 1
  funext n
  cases n
  · rfl
  · congr 1
    omega

private theorem diag_shift2 (x y:S) :
    diagonal (fun i:Nat=>FC ((i:Int)-2) x y) = X*(X*GF x y) := by
  rw [←diag_shift1, ←diagonal_delay]
  congr 1
  funext n
  cases n
  · rfl
  · congr 1
    omega

private theorem diag_seed (y:S) : diagonal (fun i:Nat=>seed (i:Int) y) = X*y := by
  let impulse (n:Nat) := if n=0 then y else 0
  have hdelay := diagonal_delay impulse
  have hzero : diagonal (fun _ => (0:S))=0 := by
    apply ext; intro n
    induction n with
    | zero => rfl
    | succ n ih => rw [diagonalS,ih]; simp; grind
  have hsingle : diagonal impulse = y := by
    apply ext; intro n
    cases n with
    | zero => rfl
    | succ n =>
      rw [diagonalS]
      change y.cf (n+1) + (diagonal (fun i => if i+1=0 then y else 0)).cf n = _
      simp only [Nat.add_one_ne_zero, if_false, hzero, cf_zero, Semiring.add_zero]
  rw [hsingle] at hdelay
  rw [← hdelay]
  congr 1
  funext n
  cases n with
  | zero => rfl
  | succ n =>
    change seed (((n+1:Nat):Int)) y = impulse n
    by_cases h : n=0
    · subst n; rfl
    · have h₁ : (n:Int)+1 ≠ 1 := by omega
      simp [seed, h₁, h, impulse]

/-- Fully substituted kernel, for arbitrary power series x(z), y(z). -/
theorem evaluated_kernel (x y:S) :
    A202062.KernelBoundary.K X x y * GF x y =
      X*y*(1-x)*(y-x)+(1-X+X*y)*X*x*(y-x)*GF 1 y-X*x*y*(1-x)*GF x x := by
  have h := congrArg diagonal (funext (fun n:Nat => counting_kernel (n:Int) x y))
  simp only [diagonal_add, diagonal_sub, diagonal_mul, diag_shift1, diag_shift2, diag_seed] at h
  have hGF : diagonal (fun n:Nat => FC (n:Int) x y) = GF x y := rfl
  rw [hGF] at h
  unfold A202062.KernelBoundary.K
  rw [←kernel_expansion]
  grind only

#print axioms evaluated_kernel

end A202062.FormalKernel
