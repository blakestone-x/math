import Std
namespace Compact.Sizes
open List
-- An oriented binary decomposition with weighted terminals. Its
-- constructor requires the light child to have no greater order.
inductive Tree : Nat → Type
| tip (s : Nat) : Tree s
| branch {l r} : l ≤ r → Tree l → Tree r → Tree (l+r)

-- Keep a current run on the heavy path. A large fork separates two
-- subtrees. A small light side contributes only its order.
structure Parts where
  openRun : List Nat
  rest : List (List Nat)
  forks : Nat

def cut (g : Nat) : {n : Nat} → Tree n → Parts
| _,.tip _ => ⟨[],[],0⟩
| _,@Tree.branch l _ _ x y =>
  let b := cut g y
  if g < l then
    let a := cut g x
    ⟨[],(a.openRun::a.rest)++(b.openRun::b.rest),a.forks+b.forks+1⟩
  else ⟨l::b.openRun,b.rest,b.forks⟩

theorem sum_append (a b : List Nat) : (a++b).sum = a.sum+b.sum := by
  induction a with
  | nil => simp
  | cons x a ih => simp [ih,Nat.add_assoc]

def mass (p : Parts) := p.openRun.sum + p.rest.flatten.sum
def runs (p : Parts) := p.openRun::p.rest

theorem sizes {n : Nat} (t : Tree n) (g : Nat) :
    let p := cut g t
    mass p ≤ n ∧ p.rest.length = 2*p.forks ∧
    (p.forks+1)*g ≤ max n g := by
  induction t with
  | tip => simp [cut,mass];omega
  | @branch l r lr x y ix iy =>
    simp only [cut]
    split
    · simp only [mass,sum_nil,Nat.zero_add,flatten_append,sum_append,flatten_cons,
        length_append,length_cons,Nat.succ_mul,Nat.add_mul] at *
      omega
    · simp only [mass,sum_cons] at *
      omega

-- The argument permits any unsplit pieces from the preceding scale.
-- Packets are greedily coalesced in the input order.
def push (g : Nat) (s : List Nat) (x : Nat) :=
  match s with
  | [] => [x]
  | y::ys => if y+x ≤ g then (y+x)::ys else x::y::ys
def separated (g : Nat) : List Nat → Prop
| [] | [_] => True
| x::y::s => g < x+y ∧ separated g (y::s)

theorem greedy (g : Nat) (s t : List Nat) (h : separated g s) :
    separated g (t.foldl (push g) s) ∧ (t.foldl (push g) s).sum = s.sum+t.sum := by
  induction t generalizing s with
  | nil => simp [h]
  | cons x t ih =>
    have a : separated g (push g s x) ∧ (push g s x).sum = s.sum+x := by
      cases s with
      | nil => simp [push,separated]
      | cons y ys =>
        rw [push]
        split
        · refine ⟨?_,by simp only [sum_cons];omega⟩
          cases ys with
          | nil => trivial
          | cons z zs =>
            rw [separated] at h ⊢
            exact ⟨by omega,h.2⟩
        · rw [separated]
          exact ⟨⟨by omega,h⟩,by simp only [sum_cons];omega⟩
    obtain ⟨z,k⟩ := ih _ a.1
    rw [foldl_cons,sum_cons]
    exact ⟨z,by rw [k,a.2,Nat.add_assoc]⟩

theorem pairs (g : Nat) (s : List Nat) (h : separated g s) :
    s.length*g ≤ 2*s.sum + g := by
  match s with
  | [] => simp
  | [x] => simp
  | x::y::t =>
    rw [separated] at h
    have a : separated g t := by
      cases t with
      | nil => trivial
      | cons z u => rw [separated] at h;exact h.2.2
    have := pairs g t a
    simp only [length_cons,Nat.succ_mul,sum_cons];omega

def packets (g : Nat) (rs : List (List Nat)) :=
  (rs.flatMap (fun xs => xs.foldl (push g) [])).length
theorem aggregate (g : Nat) (rs : List (List Nat)) :
    packets g rs*g ≤ 2*rs.flatten.sum+rs.length*g := by
  induction rs with
  | nil => simp [packets]
  | cons x xs ih =>
    obtain ⟨u,e⟩ := greedy g [] x (by trivial)
    have z := pairs g _ u
    simp only [packets,flatMap_cons,length_append,flatten_cons,length_cons,
      sum_append,sum_nil,Nat.add_mul,Nat.succ_mul] at *
    omega

theorem records {n : Nat} (t : Tree n) (g : Nat)
    (pieces : List (List Nat))
    (conserve : pieces.flatten.sum ≤ mass (cut g t))
    (arity : pieces.length ≤ (runs (cut g t)).length) :
    let f := (cut g t).forks
    (packets g pieces + f + (f+1))*g ≤ 6*max n g := by
  have p := sizes t g
  have k := aggregate g pieces
  have a := Nat.mul_le_mul_right g arity
  simp only [runs,length_cons,Nat.succ_mul,Nat.add_mul] at *
  have z := congrArg (fun i => i*g) p.2.1
  simp only [Nat.zero_mul,Nat.zero_add,Nat.add_mul] at z
  omega
end Compact.Sizes
#print axioms Compact.Sizes.sizes
#print axioms Compact.Sizes.records
