import RootFold
namespace Compact.Jump
open List Engine Machine
variable {b : Nat}

structure Agree (b : Nat) (x y : Flow) (s : Nat) : Prop where
  n : min (b+1) x.n=min (b+1) y.n
  good : min (b+1) x.good=min (b+1) y.good
  full : x.full=y.full
  go : ∀ r, r+s ≤ b → x.go r=y.go r

theorem step_agree (f : Tests) (u : Micro) (x y : Flow) (s : Nat)
    (h : Agree b x y s) : Agree b (addFlow f u x) (addFlow f u y) (u.size+s) := by
  obtain ⟨p,q,k,g⟩ := h
  constructor
  · simp only [addFlow];omega
  · simp only [addFlow];omega
  · simp only [addFlow,k]
  · intro r a
    have e : x.n+req f u ≤ r ↔ y.n+req f u ≤ r := by omega
    have w : req f u ≤ u.size := Nat.sub_le _ _
    have v (d : Nat) : req f u ≤ x.good+d ↔ req f u ≤ y.good+d := by omega
    simp only [addFlow,e,v,k,g (u.size+r) (by omega),g (r-u.size) (by omega)]

theorem fold_agree (f : Tests) (s : List Micro) (x y : Flow) (h : Agree b x y 0) :
    Agree b (flow f s x) (flow f s y) (Machine.volume s) := by
  induction s with
  | nil => exact h
  | cons a s ih =>
    rw [Machine.volume,map_cons,sum_cons]
    exact step_agree f a _ _ _ ih

def words (b : Nat) (f : Tests) (v : Flow) :=
  [f.hh.toNat,f.lh.toNat,f.ll.toNat,min (b+1) v.n,min (b+1) v.good,v.full.toNat]

def encode (f : Tests) (s : Piece b) (v : Flow) : Packet b :=
  ⟨s.steps,words b f v,s.ok,s.fits,by simp [words],by
    intro i h
    simp only [words,mem_cons,not_mem_nil,or_false] at h
    have e (a : Bool) : a.toNat ≤ 1 := by cases a <;> decide
    have := e f.hh;have := e f.lh;have := e f.ll;have := e v.full;omega⟩

def pull (p : Packet b) : Stop :=
  match p.params with
  | [h,k,l,n,d,u] =>
    (flow ⟨h==1,k==1,l==1⟩ p.code ⟨n,d,u==1,fun _ => .more⟩).go 0
  | _ => .more

theorem bit (u : Bool) : (u.toNat == 1)=u := by cases u <;> rfl

theorem key_ok (f : Tests) (s : Piece b) (v : Flow) (z : ∀ r, v.go r=.more) :
    pull (encode f s v)=(flow f s.steps v).go 0 := by
  simp only [pull,encode,words,bit]
  have h : Agree b ⟨min (b+1) v.n,min (b+1) v.good,v.full,fun _ => .more⟩ v 0 :=
    ⟨by simp,by simp,rfl,fun r _ => (z r).symm⟩
  exact (fold_agree f s.steps _ _ h).go 0 (by simpa using s.fits)

def joinBase (u v : Flow) : Flow :=
  ⟨u.n+v.n,u.good+v.good,u.full && v.full,fun _ => .more⟩

def inspectCode (c : Cuts) : Code → Flow
| .slot a => ⟨a.n,if a.cost≤credit c then a.n else 0,decide (a.cost≤credit c),fun _ => .more⟩
| .fork _ a r => joinBase (inspectCode c a) (inspectCode c r)
| t => baseFlow c (labels (view c.t t))

theorem inspect_ok (c : Cuts) (t : Code) :
    inspectCode c t = baseFlow c (labels (view c.t t)) := by
  induction t with
  | terminal => rfl
  | slot a =>
    have := a.ok
    rw [inspectCode,view,mass]
    simp [baseFlow,avail,allFit,offers,constant_qty,credit,all_eq_true,mem_replicate,
      show a.n≠0 by omega,Bool.eq_iff_iff]
    repeat' first | constructor | split | omega
  | fork d a r ia ir =>
    rw [inspectCode,ia,ir,view,labels]
    generalize labels (view c.t a)=A
    generalize labels (view c.t r)=R
    have := nonneg (offers c.t A) c.h
    have := nonneg (offers c.t R) c.h
    have e : offers c.t (A++R) = offers c.t A ++ offers c.t R := by simp [offers]
    simp [joinBase,baseFlow,allFit,avail,e,qplus]
    omega

def makeKey (c : Cuts) (t : Code) (b : Nat) :=
  encode (flags c) (gather c t b) (inspectCode c (rest c t b))

theorem soundKey (c : Cuts) (t : Code) (b : Nat) :
    Sound (pull (makeKey c t b)) (someRoute c.t (view c.t t) 0 []) := by
  rw [makeKey,inspect_ok,key_ok _ _ _ (fun _ => rfl)]
  exact (whole c t b).2.2.2 0

end Compact.Jump
#print axioms Compact.Jump.soundKey
