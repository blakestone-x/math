import RootWindow
namespace Compact.Jump
open List Engine Machine

def micro (d : Bool) (a : Slot) : Micro := ⟨d,a.n,a.n-a.cheap,a.n-a.dear⟩

theorem legalMicro (d : Bool) (a : Slot) : LegalStep (micro d a) := by
  have := a.ok;unfold LegalStep micro;simp;omega

structure Piece (b : Nat) where
  steps : List Micro
  ok : ∀ a ∈ steps, LegalStep a
  fits : volume steps ≤ b

def zeroPiece (b : Nat) : Piece b := ⟨[],by simp,by simp [Machine.volume]⟩

def enclose (d : Bool) (s : Slot) (b : Nat) (h : s.n ≤ b)
    (p : Piece (b-s.n)) : Piece b :=
  ⟨micro d s::p.steps,by
    intro a m
    rcases mem_cons.mp m with rfl|k
    · exact legalMicro _ _
    · exact p.ok _ k,by
      have v := p.fits
      rw [Machine.volume,map_cons,sum_cons]
      change s.n+Machine.volume p.steps ≤ b
      omega⟩

-- Consume the longest matching right spine of uniform sides that fits.
def gather (c : Cuts) : Code → (b : Nat) → Piece b
| .fork d (.slot a) r,b =>
  if h : a.n ≤ b then
    if a.cost = (if d then c.h else c.l) then
      enclose d a b h (gather c r (b-a.n))
    else zeroPiece b
  else zeroPiece b
| _,b => zeroPiece b

def lowPrice : Code → Int → Int
| .fork false (.slot a) _,_ => a.cost
| .fork true (.slot _) r,h => lowPrice r h
| _,h => h

def packetRoot (T : Int) (a : Slot) (r : Code) (b : Nat) (h : a.n ≤ b) : Query b :=
  let c := Cuts.mk (lowPrice r a.cost) a.cost T
  let s := enclose true a b h (gather c r (b-a.n))
  ⟨frame c,redRoot c (.fork true (.slot a) r),s.steps,s.ok,s.fits,
    padding c _,bound9 c _,bound9 c _,bound9 c _,bound9 c _⟩

def firstExit (z : Answer) : Bool := decide (z.stop = .found ∧ z.used=1)

theorem nonempty (w : Window) (s : List Micro) (x : Counts)
    (p : (raw w s x).stop = .found) : 0 < (raw w s x).used := by
  cases s with
  | nil => contradiction
  | cons a s => rw [raw];split <;> simp

theorem first_ok (w : Window) (d : Micro) (s : List Micro) (x : Counts) :
    firstExit (raw w (d::s) x) = true ↔ (tiny w d x).stop = .found := by
  rw [raw]
  split
  · next h =>
    simp only [firstExit,decide_eq_true_eq,h,reduceCtorEq,iff_false]
    rintro ⟨g,p⟩
    have := nonempty _ _ _ g;omega
  · simp [firstExit]

theorem red_sum (c : Cuts) (x : Code) (s : List Nat) :
    (s.map (fun i => redRoot c x (Machine.slot true i)+redRoot c x (Machine.slot false i))).sum =
      (s.map (hist c (labels (view c.t x)))).sum ∧
    (s.map (fun i => redRoot c x (Machine.slot false i))).sum=0 := by
  induction s with
  | nil => exact ⟨rfl,rfl⟩
  | cons i s ih =>
    simp only [map_cons,sum_cons,ih.1,ih.2]
    have r : redRoot c x (Machine.slot true i) = hist c (labels (view c.t x)) i := by
      rw [redRoot,Machine.slot,if_pos (by simp)]
      simp [bucket_view]
    have u : redRoot c x (Machine.slot false i)=0 := by
      rw [redRoot,Machine.slot,if_neg (by simp)]
    rw [r,u];simp

def accepted (T : Int) (a : Slot) (r : Code) :=
  (need a T:Int) ≤ qty (offers T (labels (view T r))) a.cost

theorem exit_iff (c : Cuts) (a : Slot) (r : Code) (e : c.h=a.cost) :
    (tiny (frame c) (micro true a) (redRoot c (.fork true (.slot a) r))).stop = .found ↔
    accepted c.t a r := by
  let x := Code.fork true (.slot a) r
  have u := (red_sum c x ((range 9).drop (frame c).high)).2
  have v := (red_sum c x ((range 9).take (frame c).highEnd)).1
  have h : (frame c).highEnd ≤ 9 := bound9 c _
  rw [List.take_range, Nat.min_eq_left h] at v
  have g := high_count c (labels (view c.t x))
  rw [←v] at g
  change (↑((range (frame c).highEnd).map (fun i => redRoot c x (Machine.slot true i) + redRoot c x (Machine.slot false i))).sum : Int) = qty (offers c.t (labels (view c.t (.fork true (.slot a) r)))) c.h at g
  simp only [view,labels,mass,offers,map_append,map_replicate,qplus,constant_qty,e] at g
  have z : (frame c).high < (frame c).highEnd ↔ a.cost+a.cost ≤ c.t := by
    change band c c.h < band c (c.t-c.h)+1 ↔ _
    rw [reflected,e];omega
  unfold tiny
  simp only [micro,if_true,decide_eq_true_eq,show Code.fork true (.slot a) r=x from rfl,u,
    Nat.zero_add,z]
  unfold accepted need offers
  have := a.ok
  rw [List.take_range,Nat.min_eq_left h]
  split <;> split <;> simp only [Bool.true_or,if_true,reduceCtorEq,true_iff,false_iff] <;>
    split at g <;> omega

end Compact.Jump
#print axioms Compact.Jump.exit_iff
