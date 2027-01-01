import Cache
namespace Compact.Engine
open List
abbrev Rate := List Bool → Int → Int
def sub (f : Rate) (b : Bool) : Rate := fun s => f (b::s)
def identityRate : Rate := fun _ x => x

def bill (f : Rate) : Input → Int → Bag
| .v,p => [f [] p]
| .split j a b,p =>
  bill (sub f false) a (if j then p + vertices b else p) ++
  bill (sub f true) b (if j then p + vertices a else p)
| .spider thick e b a,p =>
  (degrees (.spider thick e b a) p).map (f [])

theorem bill_len (f : Rate) (x : Input) (p : Int) :
    (bill f x p).length = vertices x := by
  induction x generalizing f p with
  | v => rfl
  | split d a b ia ib => rw [bill,length_append,ia,ib,vertices]
  | spider => rw [bill,length_map,degree_count]

def quoted (f : Rate) (T : Int) : Input → Int → Tree
| .v,p => .tip [] (f [] p) []
| .split j a b,p =>
  branch j (quoted (sub f false) T a (if j then p+vertices b else p))
    (quoted (sub f true) T b (if j then p+vertices a else p))
| .spider thick e b a,p =>
  let k := e+2
  let head := if b then degrees a (p+k) else []
  let D := f [] (bodies p k thick head)
  let l := f [] (legs p k thick)
  let m := if D+l ≤ T then 0 else if thick then 1 else e+1
  .tip (replicate m l) D (replicate (e+1) D ++ replicate (k-m) l ++ head.map (f []))

theorem quote_perm (f : Rate) (T : Int) (x : Input) (p : Int) :
    (labels (quoted f T x p)).Perm (bill f x p) := by
  induction x generalizing f p with
  | v => exact .refl _
  | split j a b ia ib =>
    cases j <;> simp only [quoted,branch,bill,if_true,if_false,Bool.false_eq_true] <;> split <;> rw [labels] <;> first | exact (ia _ _).append (ib _ _) | exact perm_append_comm.trans ((ia _ _).append (ib _ _))
  | spider thick e b a ih =>
    simp only [quoted,bill,degrees,labels,map_append,map_replicate]
    apply terminal_perm
    repeat' first | split | omega

theorem quote_size (f : Rate) (T : Int) (x : Input) (p : Int) :
    size (quoted f T x p) = vertices x :=
  (quote_perm f T x p).length_eq.trans (bill_len f x p)

theorem quote_order (f : Rate) (T : Int) (x : Input) (p : Int) :
    Oriented (quoted f T x p) := by
  induction x generalizing f p with
  | v | spider => trivial
  | split j a b ia ib =>
    cases j <;> simp only [quoted,branch,if_true,if_false,Bool.false_eq_true] <;> split <;> rw [Oriented] <;> exact ⟨by omega,by first | apply ia | apply ib,by first | apply ia | apply ib⟩

def admitRate (f : Rate) (T : Int) : Input → Int → Bag → Prop
| .v,_,_ => True
| .split d a b,p,R =>
  let l := if d then p + vertices b else p
  let r := if d then p + vertices a else p
  useSide T d (bill (sub f true) b r) R (admitRate (sub f false) T a l) ∨
    useSide T d (bill (sub f false) a l) R (admitRate (sub f true) T b r)
| .spider thick e b a,p,R =>
  let k := e+2
  let head := if b then degrees a (p+k) else []
  let l := f [] (legs p k thick)
  let D := f [] (bodies p k thick head)
  D+l ≤ T ∨ (if thick then 1 else (e:Int)+1) ≤ qty R l

theorem quote_sem (f : Rate) (T : Int) (x : Input) (p : Int) (base : Nat) (R : Bag) :
    someRoute T (quoted f T x p) base R ↔ admitRate f T x p R := by
  induction x generalizing f base p R with
  | v =>
    rw [quoted,tip_routes,admitRate]
    exact iff_true_intro (fun i => nonneg R i)
  | split d a b ia ib =>
    let l := if d then p + vertices b else p
    let r := if d then p + vertices a else p
    have A (base : Nat) := side_congr d R (quote_perm (sub f true) T b r) (ia (sub f false) l base)
    have B (base : Nat) := side_congr d R (quote_perm (sub f false) T a l) (ib (sub f true) r base)
    rw [quoted,branch]
    generalize eq : quoted (sub f false) T a l = u at *
    generalize eq' : quoted (sub f true) T b r = v at *
    split
    · rw [fork_routes,A,B];rfl
    · rw [fork_routes,B,A,or_comm];rfl
  | spider thick e b a ih =>
    rw [quoted,admitRate]
    simp only [tip_routes,uniform_needs]
    have nn := nonneg R (f [] (legs p (e+2) thick))
    cases b <;> cases thick <;> simp only [if_true,Bool.false_eq_true,if_false] at * <;>
      split <;> omega

theorem bill_id (x : Input) (p : Int) : bill identityRate x p = degrees x p := by
  induction x generalizing p with
  | v => rfl
  | split j a b ia ib =>
    rw [bill,show sub identityRate false=identityRate from rfl,
      show sub identityRate true=identityRate from rfl,ia,ib];rfl
  | spider => rw [bill];exact map_id _

theorem exact_rate (x : Input) (p T : Int) :
    admitRate identityRate T x p = feasible T x p := by
  induction x generalizing p with
  | v | spider => rfl
  | split d a b ia ib =>
    funext R
    rw [admitRate,show sub identityRate false=identityRate from rfl,
      show sub identityRate true=identityRate from rfl,ia,ib,bill_id,bill_id]
    rfl
end Compact.Engine
#print axioms Compact.Engine.quote_sem
