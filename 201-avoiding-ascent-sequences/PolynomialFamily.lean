import MovingPoleDivision

/-! Closure of coefficientwise polynomial generating functions under the ring operations. -/
open Lean Grind
namespace A202062.PolynomialDivision
open A202062.GenericSeries A202062.FormalKernel

private def pAdd : P→P→P
  | [], q => q
  | p, [] => p
  | a::p,b::q => (a+b)::pAdd p q

private theorem eval_add (x:S) (p q:P) :
    horner A202062.GenericSeries.const x (pAdd p q) =
      horner A202062.GenericSeries.const x p+horner A202062.GenericSeries.const x q := by
  induction p generalizing q with
  | nil => simp only [pAdd,horner]; grind only
  | cons a p ih =>
    cases q with
    | nil => simp only [pAdd,horner]; grind only
    | cons b q =>
      simp only [pAdd,horner,A202062.GenericSeries.const_add,ih]
      grind only

private def pMul : P→P→P
  | [], _ => []
  | a::p, q => pAdd (q.map (a*·)) (0::pMul p q)

private theorem eval_scale (a:Rat) (x:S) (q:P) :
    horner const x (q.map (a*·)) = const a*horner const x q := by
  induction q with
  | nil => simp only [horner,List.map_nil]; grind only
  | cons b q ih =>
    simp only [horner,List.map_cons,const_mul,ih]
    grind only

private theorem eval_mul (x:S) (p q:P) :
    horner const x (pMul p q)=horner const x p*horner const x q := by
  induction p with
  | nil => simp only [pMul,horner]; grind only
  | cons a p ih =>
    simp only [pMul,horner,eval_add,eval_scale,ih,const_zero]
    grind only

private def accum {A:Type} (plus:A→A→A) (f:Nat→Nat→A) : Nat→A
  | 0 => f 0 0
  | n+1 => plus (f 0 (n+1)) (accum plus (fun i j=>f (i+1) j) n)

private theorem accum_eval (x:S) (f:Nat→Nat→P) (n:Nat) :
    horner const x (accum pAdd f n) =
      accum (·+·) (fun i j=>horner const x (f i j)) n := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih => rw [accum,accum,eval_add,ih]

private theorem diag_accum (f:Nat→Nat→S) :
    diagonal (fun i=>diagonal (f i)) = diagonal (accum (·+·) f) := by
  apply ext
  intro n
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    have e := ih (fun i j=>f (i+1) j)
    rw [diagonalS,diagonalS,diagonalS]
    change (f 0 0).cf (n+1)+(diagonal (fun j=>f 0 (j+1))).cf n+
        (diagonal (fun i=>diagonal (f (i+1)))).cf n =
        (f 0 0).cf (n+1)+(diagonal (fun j=>f 0 (j+1)+accum (·+·) (fun i j=>f (i+1) j) j)).cf n
    rw [diagonal_add,cf_add,e]
    grind only

private theorem diagonal_mul_comm (a:S) (f:Nat→S) :
    diagonal f*a=diagonal (fun n=>f n*a) := by
  rw [CommSemiring.mul_comm,←diagonal_mul]
  congr 1
  funext n
  exact CommSemiring.mul_comm ..

private theorem diag_cauchy (f g:Nat→S) :
    diagonal f*diagonal g=diagonal (accum (·+·) (fun i j=>f i*g j)) := by
  rw [diagonal_mul_comm (diagonal g)]
  have h : (fun n=>f n*diagonal g)=(fun n=>diagonal (fun j=>f n*g j)) :=
    funext (fun n=>(diagonal_mul (f n) g).symm)
  rw [h,diag_accum]

private theorem diag_const (a:S) : diagonal (fun i=>const (a.cf i))=a := by
  apply ext; intro n
  induction n generalizing a with
  | zero => rfl
  | succ n ih =>
    rw [diagonalS,show (const (a.cf 0)).cf (n+1)=0 by simp [const]]
    have h := ih (tail a)
    change (diagonal (fun i=>const (a.cf (i+1)))).cf n=a.cf (n+1) at h
    rw [h]; grind only

private theorem diag_impulse (a:S) :
    diagonal (fun i=>match i with | 0=>a | _+1=>0)=a := by
  have hz : diagonal (fun _=>(0:S))=0 := by
    have h := diag_const 0
    have he : (fun i=>const ((0:S).cf i))=(fun _=>(0:S)) := by
      funext n
      change const ((const (0:Rat)).cf n)=0
      have hz : (const (0:Rat)).cf n=0 := by simp [const]
      rw [hz,const_zero]
    rw [he] at h
    exact h
  apply ext; intro n
  cases n with
  | zero => rfl
  | succ n =>
    rw [diagonalS]
    change a.cf (n+1)+(diagonal (fun _=>(0:S))).cf n=a.cf (n+1)
    rw [hz]
    have e : (0:S).cf n=0 := by change (const (0:Rat)).cf n=0; simp [const]
    rw [e,Semiring.add_zero]

/-- Representation by a rational polynomial at each coefficient of the length variable. -/
def Family (f:S→S) : Prop := ∃ p:Nat→P, ∀ x, f x=polynomialSeries p x

namespace Family
theorem scalar (a:S) : Family (fun _=>a) := by
  refine ⟨fun n=>[a.cf n],?_⟩
  intro x
  unfold polynomialSeries
  have e : (fun n=>horner const x [a.cf n])=(fun n=>const (a.cf n)) := by
    funext n
    simp only [horner]
    grind only
  rw [e,diag_const]

theorem catalytic : Family (fun x=>x) := by
  refine ⟨(fun n=>match n with | 0=>[0,1] | _+1=>[]),?_⟩
  intro x
  unfold polynomialSeries
  have e : (fun n=>horner const x (match n with | 0=>[0,1] | _+1=>[])) =
      (fun n=>match n with | 0=>x | _+1=>0) := by
    funext n
    cases n with
    | zero => simp only [horner,const_one,const_zero]; grind only
    | succ n => rfl
  rw [e,diag_impulse]

theorem polynomial (p:Nat→P) : Family (polynomialSeries p) := ⟨p,fun _=>rfl⟩

theorem add {f g:S→S} (hf:Family f) (hg:Family g) : Family (fun x=>f x+g x) := by
  obtain ⟨p,hp⟩ := hf; obtain ⟨q,hq⟩ := hg
  refine ⟨fun n=>pAdd (p n) (q n),?_⟩
  intro x
  dsimp only
  rw [hp x,hq x]
  unfold polynomialSeries
  simp only [eval_add,diagonal_add]

theorem mul {f g:S→S} (hf:Family f) (hg:Family g) : Family (fun x=>f x*g x) := by
  obtain ⟨p,hp⟩ := hf; obtain ⟨q,hq⟩ := hg
  refine ⟨accum pAdd (fun i j=>pMul (p i) (q j)),?_⟩
  intro x
  dsimp only
  rw [hp x,hq x]
  unfold polynomialSeries
  rw [diag_cauchy]
  congr 1
  funext n
  simpa only [eval_mul] using (accum_eval x (fun i j=>pMul (p i) (q j)) n).symm

theorem neg {f:S→S} (hf:Family f) : Family (fun x=>-f x) := by
  have h := mul (scalar (-1:S)) hf
  have e : (fun x=>(-1:S)*f x)=(fun x=>-f x) := by funext x; grind only
  rwa [e] at h

theorem sub {f g:S→S} (hf:Family f) (hg:Family g) : Family (fun x=>f x-g x) := by
  simpa only [Ring.sub_eq_add_neg] using add hf (neg hg)

theorem pow {f:S→S} (hf:Family f) (n:Nat) : Family (fun x=>f x^n) := by
  induction n with
  | zero => simpa only [Semiring.pow_zero] using scalar (1:S)
  | succ n ih => simpa only [Semiring.pow_succ] using mul ih hf
end Family

#print axioms Family.mul
end A202062.PolynomialDivision
