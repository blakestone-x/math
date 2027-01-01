import Bounds
namespace Compact.Hidden
inductive Edit where
| fill (n : Nat)
| erase (n : Nat)

structure State where
  r : Nat
  w : Nat
  f : Nat
  p : Nat

def applyAt (i : Nat) (s : State) : Edit → State
| .fill n =>
  let m := min n s.w
  ⟨s.r+m,s.w-m,s.f+m,min (s.p+m) i⟩
| .erase n =>
  let m := min n s.r
  ⟨s.r-m,s.w+m,s.f,min s.p (s.r-m)⟩

def cost : Edit → Nat
| .fill n | .erase n => n

def budget (xs : List Edit) := (xs.map cost).sum
def exec (xs : List Edit) (i : Nat) (s : State) := xs.foldl (applyAt i) s

def exact (i old : Nat) (s : State) := s.p = pref old i s.f s.r

theorem trace (i old : Nat) (xs : List Edit) (s : State) (h : exact i old s) :
    exact i old (exec xs i s) ∧ (exec xs i s).r + (exec xs i s).w = s.r+s.w ∧
    s.f ≤ (exec xs i s).f ∧ (exec xs i s).f ≤ s.f + budget xs := by
  induction xs generalizing s with
  | nil => simp [exec,h,budget]
  | cons a xs ih =>
    have k : exact i old (applyAt i s a) := by
      cases a <;> simp only [exact,applyAt,pref] at * <;> omega
    obtain ⟨u,v,y,z⟩ := ih _ k
    simp only [exec,List.foldl_cons] at *
    refine ⟨u,?_,?_,?_⟩ <;>
      cases a <;> simp only [applyAt,budget,List.map_cons,List.sum_cons,cost] at * <;> omega

-- A reserve on every coordinate whose excess is frozen separately.
def Safe (s t : State) (er ew k : Nat) :=
  s.r = t.r+er ∧ s.w = t.w+ew ∧ s.f = t.f ∧
  (er=0 ∨ k ≤ t.r) ∧ (ew=0 ∨ k ≤ t.w)

theorem clip_run (xs : List Edit) (i : Nat) (s t : State) (er ew : Nat)
    (h : Safe s t er ew (budget xs)) :
    Safe (exec xs i s) (exec xs i t) er ew 0 := by
  induction xs generalizing s t with
  | nil =>
    simpa [exec,budget] using h
  | cons a xs ih =>
    simp only [exec,List.foldl_cons]
    apply ih
    cases a <;> simp only [Safe,applyAt,budget,List.map_cons,List.sum_cons,cost] at * <;> omega

/-- Prefix read after clipping counts, arbitrary bulk operations and restoring
the frozen excess. The clipped state's prefix is deliberately never used. -/
theorem recover (xs : List Edit) (i p r w k : Nat) (h : budget xs ≤ k)
    (hi : p ≤ i) (hr : p ≤ r) :
    let u := exec xs i ⟨r,w,0,p⟩
    let v := exec xs i ⟨min r k,min w k,0,0⟩
    u.r = v.r+(r-k) ∧ u.w = v.w+(w-k) ∧ u.f = v.f ∧
    u.p = pref p i v.f (v.r+(r-k)) := by
  obtain ⟨a,b,c,_⟩ := clip_run xs i ⟨r,w,0,p⟩ ⟨min r k,min w k,0,0⟩ (r-k) (w-k)
    (by simp [Safe]; omega)
  refine ⟨a,b,c,?_⟩
  have z := (trace i p xs ⟨r,w,0,p⟩ (start p i r hi hr).symm).1
  unfold exact at z
  rw [a,c] at z
  exact z
end Compact.Hidden
#print axioms Compact.Hidden.trace
#print axioms Compact.Hidden.recover
