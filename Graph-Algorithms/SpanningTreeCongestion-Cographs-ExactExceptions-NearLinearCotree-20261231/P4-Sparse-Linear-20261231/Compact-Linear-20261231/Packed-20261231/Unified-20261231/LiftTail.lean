import BandExit
namespace Compact.Inside
open List Engine Jump Machine

structure Tag where
  joins : Int
  unions : Int
  lo : Int
  hi : Int
deriving Repr

def start : Tag := ⟨0,0,0,0⟩
def baseDelta (s : Shape) (a : Tag) :=
  (if s.test.lh then a.joins else 0) - a.unions

def advanceTag (s : Shape) (a : Tag) (u : Micro) : Tag :=
  if u.join then ⟨a.joins+u.size,a.unions,a.lo+u.size,a.hi⟩
  else
    let d := baseDelta s a-u.size
    ⟨a.joins,a.unions+u.size,min a.lo d,min a.hi d⟩

def lift (c : Cuts) (a : Tag) (f : Tail) : Tail :=
  let anchor := f c.l
  fun t =>
    let v := f t + if t ≤ credit c then a.joins else 0
    if t≤c.l then v-a.unions
    else min v (anchor+if t≤credit c then a.lo else a.hi)

theorem identity (c : Cuts) (f : Tail) (h : Real f) : lift c start f=f := by
  obtain ⟨R,rfl⟩ := h
  funext i
  simp only [lift,start,ite_self,Int.add_zero,Int.sub_zero]
  split
  · rfl
  · have := anti R c.l i (by omega);omega

theorem lift_cons (c : Cuts) (u : Micro) (a : Tag) (f : Tail) :
    lift c (advanceTag (shape c) a u) f =
      nextTail c u.join u.size (lift c a f) := by
  funext i
  cases h : u.join
  · simp only [advanceTag,h,Bool.false_eq_true,if_false,nextTail,debit,lift,baseDelta,
      shape,flags,decide_eq_true_eq,if_pos (Int.le_refl _)]
    by_cases p : i≤c.l
    · simp only [if_pos p];omega
    · simp only [if_neg p];split <;> omega
  · simp only [advanceTag,h,if_true,nextTail,addC,lift]
    split <;> split <;> omega

def play (s : Shape) : List Micro → Reg → Stop
| [],_ => .more
| u::us,x =>
  if hits s u x then .found
  else if enough u.join x u.size then
    play s us (if u.join then giveR s x u.size else takeR s x u.size)
  else .failed

def walk (c : Cuts) (us : List Micro) (f : Tail) :=
  us.foldl (fun g u => nextTail c u.join u.size g) f

theorem lifting (c : Cuts) (us : List Micro) (f : Tail) (h : Real f) :
    lift c (us.foldl (advanceTag (shape c)) start) f = walk c us f := by
  have a (v : Tag) : lift c (us.foldl (advanceTag (shape c)) v) f =
      walk c us (lift c v f) := by
    induction us generalizing v with
    | nil => rfl
    | cons u s ih => rw [foldl_cons,ih,lift_cons];rfl
  rw [a,identity c f h]

def Continue (s : Stop) (P : Prop) : Prop := s=.found ∨ (s=.more ∧ P)

theorem forSide (c : Cuts) (u : Slot) (t : Code) (j : Bool)
    (e : u.cost = price c j) (h : c.l ≤ c.h) (f : Tail) (p : Real f)
    (k : Within c (labels (view c.t t))) :
    let x := readReg c (labels (view c.t (.fork j (.slot u) t))) f
    let g := nextTail c j u.n f
    (want c.t (.fork j (.slot u) t) f ↔
      hits (shape c) (micro j u) x = true ∨ (enough j x u.n=true ∧ want c.t t g)) ∧
      (enough j x u.n=true → Real g) ∧
      (if j then giveR (shape c) x u.n else takeR (shape c) x u.n) =
        readReg c (labels (view c.t t)) g := by
  obtain ⟨R,rfl⟩ := p
  simp only [view,labels,Jump.mass]
  have v := keepLaw c u R (replicate u.n u.cost++labels (view c.t t))
    (0+size (model u c.t)) j t e
  refine ⟨?_,v.2,?_⟩
  · rw [asBag,view,view,fork_routes,hitLaw _ _ _ _ _ _ h k e,v.1]
  · cases j
    · change u.cost=c.l at e;rw [e];exact take_ok _ _ _ _ h
    · change u.cost=c.h at e;rw [e];exact give_ok _ _ _ _ h

def runLaw (c : Cuts) (t : Code) (b : Nat) (f : Tail) :=
  let s := (gather c t b).steps
  let z := play (shape c) s (readReg c (labels (view c.t t)) f)
  let g := walk c s f
  (want c.t t f ↔ Continue z (want c.t (rest c t b) g)) ∧ (z=.more → Real g)

theorem untouched (c : Cuts) (t : Code) (b : Nat) (f : Tail) (p : Real f)
    (u : (gather c t b).steps=[]) (r : rest c t b=t) : runLaw c t b f := by
  simp [runLaw,u,r,play,Continue,walk,p]

theorem interior (c : Cuts) (t : Code) (b : Nat) (f : Tail) (p : Real f)
    (h : c.l≤c.h) (k : Within c (labels (view c.t t))) : runLaw c t b f := by
  induction t generalizing b f with
  | slot | terminal => exact untouched _ _ _ _ p rfl rfl
  | fork j l t _ ih =>
    cases l with
    | slot u =>
      have d : Within c (labels (view c.t t)) := by
        rw [view,labels] at k;exact fun i m => k i (mem_append_right _ m)
      by_cases a : u.n≤b
      · by_cases e : u.cost=price c j
        · obtain ⟨v,w,y⟩ := forSide c u t j e h f p d
          change u.cost=(if j then c.h else c.l) at e
          unfold runLaw
          rw [gather,rest,dif_pos a,if_pos a,if_pos e,if_pos (show u.cost=price c j from e)]
          simp only [enclose,play,walk,foldl_cons]
          rw [v]
          split
          · next g => simp [Continue,g]
          · next g =>
            simp only [micro] at g ⊢
            split
            · next o =>
              have z := ih (b-u.n) _ (w o) d
              simp only [runLaw,walk] at z
              rw [y];simp only [o,g,Bool.false_eq_true,false_or,true_and];exact z
            · next o => simp [Continue,g,o]
        · exact untouched _ _ _ _ p (by rw [gather,dif_pos a,if_neg (show u.cost≠(if j then c.h else c.l) from e)];rfl)
            (by rw [rest,if_pos a,if_neg e])
      · exact untouched _ _ _ _ p (by rw [gather,dif_neg a];rfl) (by rw [rest,if_neg a])
    | terminal | fork => exact untouched _ _ _ _ p rfl rfl
end Compact.Inside
#print axioms Compact.Inside.lifting
#print axioms Compact.Inside.interior
