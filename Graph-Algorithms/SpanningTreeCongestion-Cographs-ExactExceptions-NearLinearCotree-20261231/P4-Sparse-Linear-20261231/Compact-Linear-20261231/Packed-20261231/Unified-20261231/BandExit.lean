import BandState
namespace Compact.Inside
open List Engine Jump Machine

def Within (c : Cuts) (D : Bag) := ∀ x∈D, c.l ≤ x ∧ x ≤ c.h

theorem low_eq {c : Cuts} {D : Bag} (d : Within c D) (x : Int) (hx : x≤c.l) :
    qty D x=qty D c.l := by
  induction D with
  | nil => rfl
  | cons i s ih =>
    have := (d i (by simp)).1
    rw [qty,qty,if_pos (by omega : x≤i),if_pos this,ih (fun v e => d v (mem_cons_of_mem _ e))]

theorem high_eq {c : Cuts} {D : Bag} (d : Within c D) (x : Int) (hx : c.h<x) :
    qty D x=0 := by
  induction D with
  | nil => rfl
  | cons i s ih =>
    have := (d i (by simp)).2
    rw [qty,if_neg (by omega : ¬x≤i),ih (fun v e => d v (mem_cons_of_mem _ e))];rfl

theorem testParts (c : Cuts) (D R : Bag) (n : Nat) (h : c.l≤c.h) (d : Within c D) :
    Fits (qty (D++replicate n c.l)) (qty R) ↔
    qty D c.l+n≤qty R c.l ∧ peak c.l (mid c) D (qty R) ≤ 0 ∧ peak (mid c) c.h D (qty R) ≤ 0 := by
  have a : c.l≤mid c ∧ mid c≤c.h := by unfold mid;omega
  simp only [Fits,qplus,constant_qty,peak_le,Int.le_refl,true_and]
  constructor
  · intro p
    refine ⟨by simpa using p c.l,?_,?_⟩
    all_goals intro i u v;have z := p i;rw [if_neg (by omega : ¬i≤c.l)] at z;omega
  · rintro ⟨y,u,v⟩ i
    split
    · next g =>
      rw [low_eq d i g];have := anti R i c.l g;omega
    · next g =>
      by_cases b : i≤mid c
      · have := u i (by omega) b;omega
      by_cases w : i≤c.h
      · have := v i (by omega) w;omega
      rw [high_eq d _ (by omega),Int.add_zero]
      exact nonneg _ _

def hits (s : Shape) (u : Micro) (x : Reg) : Bool :=
  if u.join then
    decide ((req s.test u:Int)+(if s.test.hh then (u.size:Int) else 0) ≤ max 0 x.g+max 0 x.h)
  else decide (x.gap ≤ (u.size:Int)-req s.test u ∧ x.a.loss ≤ 0 ∧ x.b.loss ≤ 0)

theorem hitLaw (c : Cuts) (s : Slot) (D R : Bag) (i : Nat) (j : Bool)
    (h : c.l≤c.h) (d : Within c D) (e : s.cost=price c j) :
    useSide c.t j D R (someRoute c.t (model s c.t) i) ↔
    hits (shape c) (micro j s) (readReg c (replicate s.n s.cost++D) (qty R))=true := by
  simp only [hits,shape,req_ok c s j e]
  cases j
  · change s.cost=c.l at e
    simp only [useSide,model,tip_routes,paid_then,Bool.false_eq_true,if_false,
      micro,readReg,decide_eq_true_eq,e,testParts _ _ _ _ h d,qplus,constant_qty,
      bandAt,peak_copy _ _ _ _ _ _ (Int.le_refl _),peak_copy _ _ _ _ _ _
        (show c.l≤mid c by unfold mid;omega),if_pos (Int.le_refl _)]
    omega
  · simp only [useSide,if_true,accepts,flags,price,credit,e,micro,readReg,
      decide_eq_true_eq,qplus,offer_count]
    have := nonneg (offers c.t D) c.h
    have := nonneg R c.h
    split <;> omega

def nextTail (c : Cuts) (j : Bool) (m : Nat) (f : Tail) : Tail :=
  if j then addC c f m else debit f c.l m

def enough (j : Bool) (x : Reg) (m : Nat) := j || decide (m≤x.r)
theorem keepLaw (c : Cuts) (s : Slot) (R D : Bag) (i : Nat) (j : Bool)
    (t : Code) (e : s.cost=price c j) :
    let f := nextTail c j s.n (qty R)
    let k := enough j (readReg c D (qty R)) s.n
    (useSide c.t j (labels (model s c.t)) R (someRoute c.t (view c.t t) i) ↔
      k=true ∧ want c.t t f) ∧ (k=true → Real f) := by
  dsimp only
  rw [Jump.mass,e]
  cases j with
  | false =>
    simp only [price,nextTail,if_false,Bool.false_eq_true,enough,readReg,Bool.false_or,
      decide_eq_true_eq]
    by_cases h : (s.n:Int)≤qty R c.l
    · obtain ⟨v,p⟩ := sufficient ((uniform_needs R s.n c.l).mpr h) true
      rw [payRoute _ _ _ _ _ _ p,greedy p]
      exact ⟨by simp [h],fun _ => ⟨_,rfl⟩⟩
    · refine ⟨⟨fun ⟨_,p,_⟩ => False.elim (h ((uniform_needs ..).mp (necessary p))),
        fun z => False.elim (h z.1)⟩,fun z => False.elim (h z)⟩
  | true =>
    have u : addC c (qty R) s.n = qty (offers c.t (replicate s.n c.h)++R) := by
      funext i;rw [qplus];simp only [offers,map_replicate,constant_qty,addC,credit];omega
    simp only [useSide,price,if_true,nextTail,u,enough,Bool.true_or,true_and,asBag]
    exact ⟨(sameTree _ _).ok i 0 _,fun _ => ⟨_,rfl⟩⟩
end Compact.Inside
#print axioms Compact.Inside.hitLaw
#print axioms Compact.Inside.keepLaw
