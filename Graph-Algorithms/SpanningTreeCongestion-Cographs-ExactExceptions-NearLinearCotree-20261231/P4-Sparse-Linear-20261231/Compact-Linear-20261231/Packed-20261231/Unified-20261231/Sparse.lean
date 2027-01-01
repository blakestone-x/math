import Envelope
namespace Compact.Engine
open List Packed
abbrev Bag := List Int
def flip (a : Tail) : Tail := fun t => -a (-t)
def turn (d : Bool) (a : Tail) : Tail := if d then a else flip a
def sites (d : Bool) (s : Bag) := if d then s else s.map (fun x => -x-1)
def bound (s : Bag) (h : Int) := ∀ x ∈ s, -h ≤ x ∧ x < h

def wall : Bag → Int
| [] => 1
| x::xs => max (max (-x) (x+1)) (wall xs)

theorem wall_ok (s : Bag) : bound s (wall s) := by
  induction s with
  | nil => simp [bound]
  | cons x xs ih =>
    intro v m
    rw [wall]
    rcases mem_cons.mp m with rfl|m
    · omega
    · have := ih v m;omega

theorem bound_cat (a b : Bag) (h : Int) :
    bound (a++b) h ↔ bound a h ∧ bound b h := by simp [bound,or_imp,forall_and,and_assoc,and_left_comm,and_comm]

theorem jumps (s : Bag) : Jumps (qty s) s := by
  intro i j ij
  induction s with
  | nil => simp [qty]
  | cons x xs ih =>
    intro k
    have := k x (by simp)
    rw [qty,qty,ih (fun y hy => k _ (mem_cons_of_mem _ hy))]
    split <;> split <;> omega

theorem turn_jumps (s : Bag) (d : Bool) :
    Jumps (turn d (qty s)) (sites d s) := by
  cases d with
  | true => exact jumps s
  | false =>
    intro i j ij k
    apply congrArg Neg.neg
    symm
    apply jumps s _ _ (by omega)
    intro x m
    have := k (-x-1) (mem_map.mpr ⟨x,m,rfl⟩)
    omega

theorem turn_down (s : Bag) (d : Bool) : Down (turn d (qty s)) := by
  intro i j ij
  cases d with
  | true => exact anti s i j ij
  | false => exact Int.neg_le_neg (anti s (-j) (-i) (by omega))

theorem turn_flat {s : Bag} {h : Int} (p : bound s h) (d : Bool) :
    Flat (turn d (qty s)) h := by
  intro t le
  cases d with
  | true => exact (jumps s h t le (fun x m => .inl (p x m).2)).symm
  | false =>
    apply congrArg Neg.neg
    exact jumps s (-t) (-h) (by omega) (fun x m => .inr (p x m).1)

theorem turn_bound {s : Bag} {h : Int} (p : bound s h) (d : Bool) :
    ∀ x ∈ sites d s, x < h := by
  cases d with
  | true => exact fun x m => (p x m).2
  | false =>
    intro y m
    obtain ⟨x,u,rfl⟩ := mem_map.mp m
    have := p x u;omega

def sparse (d left : Bool) (s : Bag) (a b : Tail) (h : Int) : Job :=
  ⟨turn d a,turn d b,h,if left then sites d s else (sites d s).map (·+1)⟩

theorem legal {a b s : Bag} {h : Int} (d left : Bool) (ha : bound a h) (hb : bound b h)
    (hs : s = if left then a else b) :
    Legal (sparse d left s (qty a) (qty b) h) := by
  have da := turn_down a d
  have db := turn_down b d
  have fa := turn_flat ha d
  have fb := turn_flat hb d
  subst s
  refine ⟨da,db,fa,fb,?_,?_⟩
  · cases left with
    | true => exact fun z m => Int.le_of_lt (turn_bound ha d z m)
    | false =>
      intro z m
      obtain ⟨x,u,rfl⟩ := mem_map.mp m
      have := turn_bound hb d x u; change x+1 ≤ h; omega
  · cases left with
    | true => exact left_cover db fa fb (turn_jumps a d)
    | false => exact right_cover da (turn_jumps b d)

theorem turn_law {a b u : Tail} {d : Bool} (r : Red (turn d a) (turn d b) u) :
    Law d a b (turn d u) := by
  cases d with
  | true => exact r
  | false =>
    change Remainder a b (flip u)
    simp only [Red,turn,Bool.false_eq_true,if_false,flip] at r
    intro t
    constructor
    · intro i it
      have v := (r (-t)).1 (-i) (by omega)
      simp only [Int.neg_neg] at v
      unfold flip;omega
    · obtain ⟨i,le,e⟩ := (r (-t)).2
      exact ⟨-i,by omega,by unfold flip;omega⟩

theorem valid_test {a b u : Tail} {h : Int}
    (fa : Flat a h) (fb : Flat b h) (e : Remainder a b u) :
    0 ≤ u h ↔ Compact.Fits b a := by
  constructor
  · intro k i
    by_cases ih : i ≤ h
    · have := (e h).1 i ih;omega
    rw [fa i (by omega),fb i (by omega)]
    have := (e h).1 h (by omega);omega
  · intro ok
    obtain ⟨i,_,k⟩ := (e h).2
    have := ok i;omega

theorem unique_rem {a b u v : Tail} (p : Remainder a b u) (k : Remainder a b v) :
    u=v := by
  funext t
  obtain ⟨i,hi,x⟩ := (p t).2
  obtain ⟨j,hj,y⟩ := (k t).2
  have := (k t).1 i hi
  have := (p t).1 j hj
  omega

theorem bin_length (a : Tail) (s : Bag) (h : Int) : (bins a h s).length = s.length := by
  induction s generalizing h with
  | nil => rfl
  | cons x s ih => simp [bins,ih]

theorem bin_mass {a : Tail} (da : Down a) (m : Int) (hi : ∀ i, a i ≤ m)
    (s : Bag) (h : Int) (ord : (h::s).Pairwise (fun x y => y ≤ x)) :
    ((bins a h s).sum : Int) ≤ m-a h := by
  induction s generalizing h with
  | nil => simp [bins];have := hi h;omega
  | cons x s ih =>
    have := da x h ((pairwise_cons.mp ord).1 x (by simp))
    have k := ih x (pairwise_cons.mp ord).2
    simp only [bins,sum_cons,Int.natCast_add]
    omega

theorem turn_mass (s : Bag) (d : Bool) (xs : Bag) (h : Int)
    (ord : (h::xs).Pairwise (fun x y => y ≤ x)) :
    (bins (turn d (qty s)) h xs).sum ≤ s.length := by
  cases d with
  | true =>
    have v := bin_mass (turn_down s true) s.length (count_bound s) xs h ord
    have k : 0 ≤ turn true (qty s) h := nonneg s h
    omega
  | false =>
    have v := bin_mass (turn_down s false) 0
      (fun i => show -qty s (-i) ≤ 0 by have := nonneg s (-i);omega) xs h ord
    have k : -(s.length:Int) ≤ turn false (qty s) h := Int.neg_le_neg (count_bound _ _)
    omega

theorem sparse_cost {a b s : Bag} {h : Int} (d left : Bool)
    (e : Legal (sparse d left s (qty a) (qty b) h)) :
    let j := sparse d left s (qty a) (qty b) h
    j.x.length+j.y.length = 2*s.length ∧ j.x.sum+j.y.sum ≤ a.length+b.length := by
  intro j
  have k := Job.chain e
  constructor
  · unfold j Job.x Job.y
    simp only [bin_length,order,length_mergeSort,sparse,sites]
    cases left <;> cases d <;> simp <;> omega
  · exact Nat.add_le_add (turn_mass a d _ _ k) (turn_mass b d _ _ k)
end Compact.Engine
#print axioms Compact.Engine.turn_law
#print axioms Compact.Engine.sparse_cost
