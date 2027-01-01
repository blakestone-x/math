import RootPacket
namespace Compact.Jump
open List Engine Machine

theorem pay_same (m r : Nat) (l v : Int) (s : Bag) :
    Pay false (replicate m l) (replicate r v) s ↔
      m ≤ r ∧ (m=0 ∨ l≤v) ∧ s=replicate (r-m) v := by
  induction m generalizing r with
  | zero =>
    simp
    constructor
    · intro h;cases h;rfl
    · rintro rfl;constructor
  | succ m ih =>
    rw [replicate_succ]
    constructor
    · intro h
      cases h with
      | @use _ y _ _ u _ p q _ a =>
        have w : y::u = replicate r v := eq_replicate_iff.mpr
          ⟨by rw [←p.length_eq,length_replicate],fun i z => (mem_replicate.mp (p.mem_iff.mpr z)).2⟩
        cases r with
        | zero => contradiction
        | succ r =>
          rw [replicate_succ] at w
          obtain ⟨rfl,rfl⟩ := cons.inj w
          obtain ⟨d,_,e⟩ := (ih _).mp a
          exact ⟨by omega,.inr q,by simpa using e⟩
    · rintro ⟨h,j,rfl⟩
      cases r with
      | zero => omega
      | succ r =>
        rw [replicate_succ]
        refine .use (.refl _) (by omega) (by simp) ((ih _).mpr ⟨by omega,by omega,?_⟩)
        simp

def credit (c : Cuts) := c.t-c.h
def avail (c : Cuts) (s : Bag) := (qty (offers c.t s) c.h).toNat
def allFit (c : Cuts) (s : Bag) := s.all fun x => decide (x ≤ credit c)
def price (c : Cuts) (d : Bool) := if d then c.h else c.l

theorem advance (c : Cuts) (d : Bool) (s : Slot) (r : Nat) (t : Code) (i : Nat)
    (e : s.cost=price c d) :
    useSide c.t d (labels (model s c.t)) (replicate r (credit c)) (someRoute c.t (view c.t t) i) ↔
      (d=true ∨ (c.l ≤ credit c ∧ s.n ≤ r)) ∧
        someRoute c.t (view c.t t) 0 (replicate (if d then s.n+r else r-s.n) (credit c)) := by
  rw [mass]
  cases d
  · simp only [price,Bool.false_eq_true,if_false] at e
    have := s.ok
    rw [useSide,if_neg (by decide),e]
    simp only [pay_same,Bool.false_eq_true,if_false, false_or,show s.n ≠ 0 by omega]
    constructor
    · rintro ⟨_,⟨v,h,rfl⟩,a⟩
      exact ⟨⟨h,v⟩,((sameTree _ _).ok i 0 _).mp a⟩
    · rintro ⟨⟨h,v⟩,a⟩
      exact ⟨_,⟨v,h,rfl⟩,((sameTree _ _).ok i 0 _).mpr a⟩
  · simp only [useSide,if_true,offers,map_replicate,e,price,credit,rep,true_or,true_and]
    exact (sameTree _ _).ok i 0 _

def canExit (c : Cuts) (s : Slot) (d : Bool) (r : Nat) (D : Bag) :=
  if d then decide (need s c.t ≤ avail c D + if c.h ≤ credit c then r else 0)
  else decide (D.length + need s c.t ≤ r) && allFit c D &&
      decide (need s c.t = 0 ∨ c.l ≤ credit c)

theorem exit_side (c : Cuts) (d : Bool) (s : Slot) (r : Nat) (D : Bag) (i : Nat)
    (e : s.cost=price c d) :
    useSide c.t d D (replicate r (credit c)) (someRoute c.t (model s c.t) i) ↔
      canExit c s d r D=true := by
  cases d
  · simp only [useSide,Bool.false_eq_true,if_false,model,tip_routes,paid_then,uniform_slots,
      canExit,decide_eq_true_eq,Bool.and_eq_true,allFit,all_eq_true,length_append,
      length_replicate,mem_append,mem_replicate,e,price]
    constructor
    · rintro ⟨v,h⟩
      refine ⟨⟨v,fun x g => h x (.inl g)⟩,?_⟩
      by_cases z : need s c.t=0
      · exact .inl z
      · exact .inr (h _ (.inr ⟨z,rfl⟩))
    · rintro ⟨⟨v,h⟩,j⟩
      refine ⟨v,?_⟩
      rintro x (g|⟨z,rfl⟩)
      · exact h _ g
      · exact j.resolve_left z
  · simp only [useSide,if_true,accepts,qplus,constant_qty,canExit,avail,e,price,decide_eq_true_eq]
    have := nonneg (offers c.t D) c.h
    split <;> omega

end Compact.Jump
#print axioms Compact.Jump.advance
#print axioms Compact.Jump.exit_side
