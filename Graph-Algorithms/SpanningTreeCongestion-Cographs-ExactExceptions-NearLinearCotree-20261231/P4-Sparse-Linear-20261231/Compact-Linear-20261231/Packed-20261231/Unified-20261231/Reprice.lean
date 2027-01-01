import JumpSearch
namespace Compact.Jump
open List Engine

def priced (p : Int → Int) (s : Slot) : Slot := {s with cost := p s.cost}

-- Interpretation for a future, possibly non-injective, repricing.
def change (p : Int → Int) : Code → Code
| .slot a => .slot (priced p a)
| .terminal d l e b h => .terminal (p d) (p l) e b (h.map p)
| .fork d a b => .fork d (change p a) (change p b)

theorem keep_side (p : Int → Int) (d : Bool) (s : Slot) (r : Code) (T : Int) :
    Same T (.fork d (model (priced p s) T) (view T (change p r)))
      (view T (change p (storeSide d s r))) := by
  unfold storeSide
  split
  · next t =>
    split
    · next h => exact fuse d (priced p s) (priced p t) (congrArg p h) T
    · exact sameTree _ _
  · next k t u =>
    split
    · next h =>
      obtain ⟨rfl,h⟩ := h
      exact (rotate k T _ _ _).trans
        (pair k (fuse k (priced p s) (priced p t) (congrArg p h) T) (sameTree _ _))
    · exact sameTree _ _
  · exact sameTree _ _

theorem keep_node (p : Int → Int) (d : Bool) (a b : Code) (T : Int) :
    Same T (.fork d (view T (change p a)) (view T (change p b)))
      (view T (change p (node d a b))) := by
  unfold node
  split
  · exact keep_side _ _ _ _ _
  · exact (swap _ _ _ _).trans (keep_side _ _ _ _ _)
  · exact sameTree _ _

theorem keep_spider (p : Int → Int) (d l : Int) (e : Nat) (b : Bool) (h : Bag) (T : Int) :
    Same T (view T (.terminal (p d) (p l) e b (h.map p)))
      (view T (change p (spider d l e b h))) := by
  unfold spider;split
  · next g =>
    obtain ⟨rfl,f⟩ := g
    have z : h.map p = replicate (h.map p).length (p d) := by
      rw [length_map];exact (congrArg (map p) f).trans map_replicate
    have w := spider_ok (p d) (p d) e b (h.map p) T
    rw [spider,if_pos (And.intro rfl z)] at w
    simp only [length_map] at w
    exact w
  · exact sameTree _ _

def half (x : Int) := x / 2
def coarsen : Code → Code
| .slot s => .slot (priced half s)
| .terminal d l e b h => spider (half d) (half l) e b (h.map half)
| .fork d a b => node d (coarsen a) (coarsen b)

theorem coarsen_ok (t : Code) (T : Int) (p : Int → Int) :
    Same T (view T (change (p ∘ half) t)) (view T (change p (coarsen t))) := by
  induction t with
  | slot => exact sameTree _ _
  | terminal d l e b h =>
    have u := keep_spider p (half d) (half l) e b (h.map half) T
    rw [map_map] at u
    exact u
  | fork d a b ia ib =>
    exact (pair d ia ib).trans (keep_node p d _ _ _)

def simple (p : Int → Int) : Rate := fun _ => p

theorem reprice (p : Int → Int) (x : Input) (a T : Int) :
    Same T (quoted (simple p) T x a)
      (view T (change p (build identityRate x a))) := by
  induction x generalizing a with
  | v =>
    rw [quoted,build,change,view]
    have k : need (priced p ⟨identityRate [] a,1,0,0,by decide⟩) T = 0 := by simp [need,priced]
    rw [model,k]
    exact sameTree _ _
  | spider thick e b x =>
    rw [quoted,build]
    simp only [simple,show identityRate [] = id from rfl,map_id,id_eq]
    exact keep_spider _ _ _ _ _ _ _
  | split d x y ix iy =>
    rw [quoted,branch,build]
    cases d <;> simp only [if_true,Bool.false_eq_true,if_false] <;> split
    all_goals first
      | exact (pair _ (ix _) (iy _)).trans (keep_node p _ _ _ _)
      | exact (swap _ _ _ _).trans ((pair _ (ix _) (iy _)).trans (keep_node p _ _ _ _))

def rounding : Nat → Int → Int
| 0 => id
| j+1 => rounding j ∘ half

def levels (x : Input) : Nat → Code
| 0 => build identityRate x 0
| j+1 => coarsen (levels x j)

theorem invariant (x : Input) (j : Nat) (p : Int → Int) (T : Int) :
    Same T (quoted (simple (p ∘ rounding j)) T x 0)
      (view T (change p (levels x j))) := by
  induction j generalizing p with
  | zero => exact reprice p x 0 T
  | succ j ih =>
    have eq : p ∘ rounding (j+1) = (p ∘ half) ∘ rounding j := by
      have h (i : Nat) : rounding (i+1) = half ∘ rounding i := by
        induction i with
        | zero => rfl
        | succ i g => exact congrArg (fun f => f ∘ half) g
      rw [h];rfl
    rw [eq];exact (ih (p ∘ half)).trans (coarsen_ok _ _ _)

theorem noop (t : Code) : change id t=t := by
  induction t <;> simp [change,priced, *]

def attainable (x : Input) (j k : Nat) := admitRate (simple (rounding j)) k x 0 []
theorem reuse (x : Input) (j k q : Nat) :
    (query (Machine.init q) q (levels x j) k).yes = true ↔ attainable x j k := by
  have u := invariant x j id k
  rw [noop] at u
  rw [top_ok,←u.ok 0,quote_sem];rfl
end Compact.Jump
#print axioms Compact.Jump.reuse
