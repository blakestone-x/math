import Measured
namespace Compact.Engine
open List

/-- A specification on the original decomposition in its input order.
Partners are actual distinct list occurrences. Every eligible choice
is allowed. No packed words, orientation, plan or histograms are needed. -/
def useSide (T : Int) (d : Bool) (B R : Bag) (k : Bag → Prop) :=
  if d then k (offers T B ++ R) else ∃ S, Pay false B R S ∧ k S

def feasible (T : Int) : Input → Int → Bag → Prop
| .v,_,_ => True
| .split d a b,p,R =>
  let l := if d then p + vertices b else p
  let r := if d then p + vertices a else p
  useSide T d (degrees b r) R (feasible T a l) ∨
    useSide T d (degrees a l) R (feasible T b r)
| .spider thick e b a,p,R =>
  let k := e+2
  let head := if b then degrees a (p+k) else []
  let l := legs p k thick
  let D := bodies p k thick head
  D+l ≤ T ∨ (if thick then 1 else (e:Int)+1) ≤ qty R l

def someRoute (T : Int) (t : Tree) (base : Nat) (R : Bag) :=
  ∃ i p, RouteAt T t base i p ∧ Run false p.2 R

theorem enter (T : Int) (d : Bool) (t : Tree) (base : Nat) (R B : Bag) :
    (∃ i p, RouteAt T t base i p ∧ Run false (grow d T B p).2 R) ↔
    useSide T d B R (someRoute T t base) := by
  cases d with
  | true => rfl
  | false =>
    simp only [useSide,Bool.false_eq_true,if_false,grow,extend,Run,someRoute]
    constructor
    · rintro ⟨i,p,h,S,g,k⟩
      exact ⟨S,g,i,p,h,k⟩
    · rintro ⟨S,g,i,p,h,k⟩
      exact ⟨i,p,h,S,g,k⟩

theorem side_congr {B C : Bag} {t : Tree} {base : Nat} {T : Int} {k : Bag → Prop}
    (d : Bool) (R : Bag) (eq : B.Perm C) (ih : ∀ S, someRoute T t base S ↔ k S) :
    useSide T d B R (someRoute T t base) ↔ useSide T d C R k := by
  have v (p : Route) :
      Run false (grow d T B p).2 R ↔ Run false (grow d T C p).2 R := by
    obtain ⟨X,_,h⟩ := demand p.2
    cases d with
    | true =>
      simp only [grow,extend,if_true,Run,h]
      have w : qty (offers T B ++ R) = qty (offers T C ++ R) :=
        funext (qperm ((eq.map _).append_right _))
      rw [w]
    | false =>
      simp only [grow,extend,Bool.false_eq_true,if_false,Run,h,paid_then]
      rw [show qty (B++X)=qty (C++X) from funext (qperm (eq.append_right X))]
  have a : useSide T d B R (someRoute T t base) ↔ useSide T d C R (someRoute T t base) := by
    rw [←enter,←enter]
    exact exists_congr fun _ => exists_congr fun p => and_congr_right fun _ => v p
  rw [a]
  cases d <;> simp only [useSide,if_true,if_false,Bool.false_eq_true,ih]

theorem fork_routes (T : Int) (d : Bool) (x y : Tree) (base : Nat) (R : Bag) :
    someRoute T (.fork d x y) base R ↔
      useSide T d (labels y) R (someRoute T x base) ∨
      useSide T d (labels x) R (someRoute T y (base+size x)) := by
  rw [←enter,←enter]
  unfold someRoute
  simp only [RouteAt]
  constructor
  · rintro ⟨i,p,(⟨a,h,rfl⟩|⟨a,h,rfl⟩),k⟩
    · exact .inl ⟨i,a,h,k⟩
    · exact .inr ⟨i,a,h,k⟩
  · rintro (⟨i,p,h,k⟩|⟨i,p,h,k⟩)
    · exact ⟨i,_,.inl ⟨p,h,rfl⟩,k⟩
    · exact ⟨i,_,.inr ⟨p,h,rfl⟩,k⟩

theorem tip_routes (T : Int) (x : Bag) (c : Int) (s : Bag) (base : Nat) (R : Bag) :
    someRoute T (.tip x c s) base R ↔ Compact.Fits (qty x) (qty R) := by
  simp only [someRoute,RouteAt,and_assoc,exists_and_left,exists_eq_left,Run,pay_iff]

theorem semantic (T : Int) (x : Input) (p : Int) (base : Nat) (R : Bag) :
    someRoute T (compileTree T x p) base R ↔ feasible T x p R := by
  induction x generalizing base p R with
  | v =>
    rw [compileTree,tip_routes,feasible]
    exact iff_true_intro (fun i => nonneg R i)
  | split d a b ia ib =>
    let l := if d then p + vertices b else p
    let r := if d then p + vertices a else p
    have A (base : Nat) := side_congr d R (compile_perm T b r) (ia l base)
    have B (base : Nat) := side_congr d R (compile_perm T a l) (ib r base)
    rw [compileTree]
    change someRoute T (if size (compileTree T a l) ≤ size (compileTree T b r)
      then Tree.fork d (compileTree T a l) (compileTree T b r)
      else Tree.fork d (compileTree T b r) (compileTree T a l)) base R ↔ _
    generalize eq : compileTree T a l = u at *
    generalize eq' : compileTree T b r = v at *
    split
    · rw [fork_routes,A,B];rfl
    · rw [fork_routes,B,A,or_comm];rfl
  | spider thick e b a ih =>
    rw [compileTree,feasible]
    unfold terminal
    simp only [tip_routes,uniform_needs]
    have nn := nonneg R (legs p (e+2) thick)
    cases b <;> cases thick <;> simp only [if_true,if_false,Bool.false_eq_true] at * <;>
      split <;> omega

theorem input_correct (x : Input) (T : Int) :
    (checked x T).val.hits ≠ [] ↔ feasible T x 0 [] := by
  rw [←semantic T x 0 0]
  have law := (checked x T).property.1
  constructor
  · intro h
    obtain ⟨i,m⟩ := List.exists_mem_of_ne_nil _ h
    exact ⟨i,(law i).mp m⟩
  · rintro ⟨i,p⟩ e
    have h := (law i).mpr p
    rw [e] at h; exact List.not_mem_nil h
end Compact.Engine
#print axioms Compact.Engine.input_correct
