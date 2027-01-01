import RootSupply
namespace Compact.Jump
open List Engine Machine

structure Tests where
  hh : Bool
  lh : Bool
  ll : Bool
def flags (c : Cuts) : Tests :=
  ⟨decide (c.h ≤ credit c),decide (c.l ≤ credit c),decide (c.l ≤ c.t-c.l)⟩
structure Flow where
  n : Nat
  good : Nat
  full : Bool
  go : Nat → Stop

def baseFlow (c : Cuts) (D : Bag) : Flow := ⟨D.length,avail c D,allFit c D,fun _ => .more⟩
def req (f : Tests) (u : Micro) :=
  u.size - (if (if u.join then f.hh else f.ll) then u.component else u.closed)

def addFlow (f : Tests) (u : Micro) (v : Flow) : Flow :=
  let ok := if u.join then f.hh else f.lh
  ⟨u.size+v.n,(if ok then u.size else 0)+v.good,ok && v.full,fun r =>
   if u.join then
     if req f u ≤ v.good+(if f.hh then r else 0) then .found else v.go (u.size+r)
   else
     if v.n+req f u ≤ r ∧ v.full=true ∧ (req f u=0 ∨ f.lh=true) then .found
     else if f.lh=true ∧ u.size≤r then v.go (r-u.size) else .failed⟩

def flow (f : Tests) (s : List Micro) (z : Flow) := s.foldr (addFlow f) z

def rest (c : Cuts) : Code → Nat → Code
| t@(.fork d (.slot a) r),b =>
  if a.n ≤ b then if a.cost=price c d then rest c r (b-a.n) else t else t
| t,_ => t

def plan (c : Cuts) (t : Code) (b : Nat) :=
  flow (flags c) (gather c t b).steps (baseFlow c (labels (view c.t (rest c t b))))

def Sound (s : Stop) (p : Prop) := (s=.found → p) ∧ (s=.failed → ¬p)
def Law (c : Cuts) (t : Code) (z : Flow) :=
  let D := labels (view c.t t)
  z.n=D.length ∧ z.good=avail c D ∧ z.full=allFit c D ∧
    ∀ r, Sound (z.go r) (someRoute c.t (view c.t t) 0 (replicate r (credit c)))

theorem terminalLaw (c : Cuts) (t : Code) : Law c t (baseFlow c (labels (view c.t t))) :=
  ⟨rfl,rfl,rfl,fun _ => ⟨by simp [baseFlow],by simp [baseFlow]⟩⟩

theorem req_ok (c : Cuts) (a : Slot) (d : Bool) (e : a.cost=price c d) :
    req (flags c) (micro d a)=need a c.t := by
  have := a.ok
  cases d <;> simp only [micro,req,flags,e,price,need,credit,Bool.false_eq_true,if_false,
    if_true,decide_eq_true_eq] <;> split <;> split <;> omega

theorem flow_step (c : Cuts) (t : Code) (z : Flow) (h : Law c t z)
    (a : Slot) (d : Bool) (e : a.cost=price c d) :
    Law c (.fork d (.slot a) t) (addFlow (flags c) (micro d a) z) := by
  obtain ⟨p,q,k,l⟩ := h
  have u : (if d then (flags c).hh else (flags c).lh) = decide (a.cost ≤ credit c) := by
    cases d <;> simp [e,price,flags]
  simp only [Law,view,labels,mass,length_append,length_replicate]
  refine ⟨by simp [addFlow,micro,p],?_,?_,?_⟩
  · change (if (if d then (flags c).hh else (flags c).lh) then a.n else 0)+z.good=_
    rw [u,q]
    unfold avail
    have := nonneg (offers c.t (labels (view c.t t))) c.h
    rw [show offers c.t (replicate a.n a.cost ++ labels (view c.t t)) =
      replicate a.n (c.t-a.cost) ++ offers c.t (labels (view c.t t)) by simp [offers],
      qplus,constant_qty]
    simp only [decide_eq_true_eq,credit]
    split <;> split <;> omega
  · change ((if d then (flags c).hh else (flags c).lh) && z.full) = _
    rw [u,k]
    have w := a.ok
    simp [allFit,Bool.eq_iff_iff,all_eq_true,mem_replicate,show a.n≠0 by omega]
  · intro r
    rw [fork_routes,exit_side _ _ _ _ _ _ e,advance _ _ _ _ _ _ e]
    have hh := l (if d then a.n+r else r-a.n)
    unfold addFlow
    simp only [req_ok c a d e]
    cases d <;> simp only [canExit,Sound,flags,micro,p,q,k,Bool.false_eq_true,if_false,
      if_true,false_or,true_or,true_and,decide_eq_true_eq,Bool.and_eq_true] at hh ⊢
    all_goals
      repeat' first | split
      all_goals simp_all only [reduceCtorEq,not_false_eq_true,true_and,false_and,true_or,
        false_or,implies_true,forall_const,and_self,not_true_eq_false]
      all_goals simp_all [and_assoc]


theorem whole (c : Cuts) (t : Code) (b : Nat) : Law c t (plan c t b) := by
  induction t generalizing b with
  | slot | terminal => exact terminalLaw _ _
  | fork d l r _ ih =>
    cases l with
    | slot a =>
      unfold plan
      rw [gather,rest]
      by_cases h : a.n ≤ b
      · rw [dif_pos h,if_pos h]
        by_cases e : a.cost=price c d
        · rw [if_pos e,if_pos (show a.cost = (if d then c.h else c.l) from e)]
          exact flow_step c _ _ (ih (b-a.n)) _ _ e
        · rw [if_neg e,if_neg (show a.cost ≠ (if d then c.h else c.l) from e)]
          exact terminalLaw _ _
      · rw [dif_neg h,if_neg h];exact terminalLaw _ _
    | terminal | fork => exact terminalLaw _ _

end Compact.Jump
#print axioms Compact.Jump.whole
#print axioms Compact.Jump.flow_step
