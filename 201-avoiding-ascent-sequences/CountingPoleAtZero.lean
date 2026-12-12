import FormalSubstitution

/-! Exact counting data at x=0 for the numerator normalization of the 201
kernel invariant. The length and local catalytic variables are distinct. -/
open Lean Grind
namespace A202062.Counting
open A202062.GenericSeries

private def atAZero (q:Label) : Bool := decide (q.1=0)

private theorem positive_slack_step {q r:Label} (hq:0<q.2.1) (hr:r∈step q) : 0<r.2.1 := by
  obtain ⟨a,s,h⟩ := q
  simp only [step,List.mem_append,List.mem_map,List.mem_cons] at hr
  rcases hr with ⟨i,hi,rfl⟩ | (rfl | ⟨j,hj,rfl⟩)
  · exact hq
  · change 0<s at hq
    change 0<s+(if h then 0 else 1)
    omega
  · have := List.mem_range.mp hj
    change 0<s+1-(j+1)
    omega

theorem levels_positive_slack (n:Nat) (q:Label) (hq:q∈levels n) : 0<q.2.1 := by
  induction n generalizing q with
  | zero => have h' : q=(0,1,true) := by simpa [levels] using hq
            subst q
            decide
  | succ n ih =>
    rw [levels,List.mem_flatMap] at hq
    obtain ⟨parent,hp,hpq⟩ := hq
    exact positive_slack_step (ih parent hp) hpq

private theorem zero_children (q:Label) :
    (step q).filter atAZero = if atAZero q
      then [(q.1,q.2.1+(if q.2.2 then 0 else 1),true)] else [] := by
  obtain ⟨a,s,h⟩ := q
  have h₁ : ((List.range a).map (fun i=>(i+1,s,false))).filter atAZero=[] := by
    apply List.filter_eq_nil_iff.mpr
    intro y hy
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hy
    simp [atAZero]
  have h₂ : ((List.range s).map (fun j=>(a+(j+1),s+1-(j+1),true))).filter atAZero=[] := by
    apply List.filter_eq_nil_iff.mpr
    intro y hy
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hy
    simp [atAZero]
  simp only [step,List.filter_append,List.filter_cons,h₁,h₂,List.nil_append]
  rfl

private theorem zero_generation (l:List Label) :
    (l.flatMap step).filter atAZero =
      (l.filter atAZero).map (fun q => (q.1,q.2.1+(if q.2.2 then 0 else 1),true)) := by
  induction l with
  | nil => rfl
  | cons q l ih =>
    rw [List.flatMap_cons,List.filter_append,zero_children,ih,List.filter_cons]
    cases atAZero q <;> simp

/-- Exactly one state with a=0 occurs at every nonempty length (the all-zero word). -/
theorem levels_zero_a (n:Nat) : (levels n).filter atAZero=[(0,1,true)] := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [levels,zero_generation,ih]
    rfl

private theorem cfzero (n:Nat) : (0:Series Rat).cf n=0 := by
  change (const (0:Rat)).cf n=0
  simp [const]

private theorem xp0 (n:Nat) : ((X:Series Rat)^n).cf 0=if n=0 then (1:Rat) else 0 := by
  cases n with
  | zero => rfl
  | succ n => rw [Semiring.pow_succ,cf_mul0,cf_X0,Semiring.mul_zero,if_neg (by omega)]

private theorem xp1 (n:Nat) : ((X:Series Rat)^n).cf 1=if n=1 then (1:Rat) else 0 := by
  cases n with
  | zero => rfl
  | succ n =>
    rw [Semiring.pow_succ,CommSemiring.mul_comm,XmulS,xp0]
    have he : n+1=1 ↔ n=0 := by omega
    simp only [he]

private theorem evalF_cons (q:Label) (l:List Label) (x y:Series Rat) :
    evalF (q::l) x y=wt x y q+evalF l x y := rfl

private theorem wt_diag (q:Label) :
    wt (X:Series Rat) X q=(X:Series Rat)^(q.1+q.2.1) := by
  unfold wt
  rw [Semiring.pow_add]

private theorem evalF0 (l:List Label) (h:∀ q∈l,0<q.2.1) :
    (evalF l (X:Series Rat) X).cf 0=0 := by
  induction l with
  | nil => rfl
  | cons q l ih =>
    rw [evalF_cons,cf_add,wt_diag,xp0,if_neg _, ih]
    · exact Rat.add_zero 0
    · intro r hr; exact h r (List.mem_cons_of_mem _ hr)
    · have := h q (List.mem_cons_self ..)
      omega

private theorem evalF1 (l:List Label)
    (h:∀ q∈l,q.1+q.2.1=1 ↔ atAZero q=true) :
    (evalF l (X:Series Rat) X).cf 1=((l.filter atAZero).length:Rat) := by
  induction l with
  | nil => rfl
  | cons q l ih =>
    have e : q.1+q.2.1=1 ↔ atAZero q=true := h q (List.mem_cons_self ..)
    have hl : ∀ r∈l,r.1+r.2.1=1 ↔ atAZero r=true := by
      intro r hr; exact h r (List.mem_cons_of_mem _ hr)
    rw [evalF_cons,cf_add,wt_diag,xp1,ih hl,List.filter_cons]
    by_cases hh : atAZero q=true
    · simp only [if_pos hh, if_pos (e.mpr hh),List.length_cons]
      grind
    · simp only [if_neg hh, if_neg (fun x=>hh (e.mp x))]
      grind

private theorem levels_exp_one (n:Nat) (q:Label) (hq:q∈levels n) :
    q.1+q.2.1=1 ↔ atAZero q=true := by
  constructor
  · intro hs
    have hp := levels_positive_slack n q hq
    exact decide_eq_true (by omega)
  · intro h
    have h' : q∈(levels n).filter atAZero := (List.mem_filter).mpr ⟨hq,h⟩
    rw [levels_zero_a] at h'
    have he : q=(0,1,true) := by simpa using h'
    subst q
    decide

/-- The coefficient of x⁰ at every nonempty length is zero. -/
theorem diagonal_boundary_x0 (n:Nat) :
    (evalF (levels n) (X:Series Rat) X).cf 0=0 :=
  evalF0 _ (levels_positive_slack n)

/-- The coefficient of x¹ at every nonempty length is one. -/
theorem diagonal_boundary_x1 (n:Nat) :
    (evalF (levels n) (X:Series Rat) X).cf 1=1 := by
  rw [evalF1 _ (levels_exp_one n),levels_zero_a]
  rfl

/-- For each catalytic power j, collect the coefficient across all word lengths. -/
def diagonalCatalytic (j:Nat) : Series Rat :=
  ⟨fun n=>match n with | 0=>0 | k+1=>(evalF (levels k) (X:Series Rat) X).cf j⟩

/-- Coefficientwise precise meaning of B(0)=0. Here X now marks length. -/
theorem diagonal_boundary_at_zero : diagonalCatalytic 0=0 := by
  apply ext
  intro n
  cases n with
  | zero => rfl
  | succ n => exact (diagonal_boundary_x0 n).trans (cfzero _).symm

/-- Denominator-cleared form of B'(0)=z/(1−z), with no use of analytic convergence. -/
theorem diagonal_boundary_linear : (1-X)*diagonalCatalytic 1=X := by
  have he : (1-X)*diagonalCatalytic 1 = diagonalCatalytic 1-X*diagonalCatalytic 1 := by grind only
  rw [he]
  apply ext
  intro n
  cases n with
  | zero => rw [cf_sub,Xmul0,cf_X0]; change (0:Rat)-0=0; grind
  | succ n =>
    rw [cf_sub,XmulS]
    cases n with
    | zero =>
      change (evalF (levels 0) (X:Series Rat) X).cf 1-0=1
      rw [diagonal_boundary_x1]
      grind
    | succ n =>
      change (evalF (levels (n+1)) (X:Series Rat) X).cf 1 -
        (evalF (levels n) (X:Series Rat) X).cf 1=0
      rw [diagonal_boundary_x1,diagonal_boundary_x1]
      grind

#print axioms diagonal_boundary_at_zero
#print axioms diagonal_boundary_linear
end A202062.Counting
