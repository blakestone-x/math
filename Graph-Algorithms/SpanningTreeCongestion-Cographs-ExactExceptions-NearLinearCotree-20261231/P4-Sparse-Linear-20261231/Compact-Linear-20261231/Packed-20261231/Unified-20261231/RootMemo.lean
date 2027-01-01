import FlowKey
namespace Compact.Jump
open List Engine Machine

variable {b : Nat}
abbrev PageKey (b : Nat) := Address (roots b) (leaves b)
-- Sparse executable representation. No constant-time assumption on list lookup.
def reply (multi : Bool) (p : Packet b) : Answer :=
  if multi then ⟨pull p,0,fun _ => 0,fun _ => 0⟩ else runKey p

structure Memo (b : Nat) where
  multi : Bool
  entries : List (PageKey b × Answer)
  valid : ∀ (p : Packet b) y, (location p,y) ∈ entries → reply multi p=y
  requests : Nat
  skipped : Nat
  mixed : Nat
  comparisons : Nat
  negative : Nat

def blank (b : Nat) (multi : Bool) : Memo b := ⟨multi,[],by simp,0,0,0,0,0⟩

def probeKey (k : PageKey b) : List (PageKey b × Answer) → Option Answer × Nat
| [] => (none,0)
| (i,x)::s =>
  if k=i then (some x,1)
  else let z := probeKey k s; (z.1,z.2+1)

theorem probed (k : PageKey b) (s : List (PageKey b × Answer)) :
    (probeKey k s).1 = s.lookup k ∧ (probeKey k s).2 ≤ s.length := by
  induction s with
  | nil => exact ⟨rfl,by simp [probeKey]⟩
  | cons y s ih =>
    obtain ⟨i,x⟩ := y
    by_cases a : k=i
    · simp [probeKey,a]
    · have z : (k == i)=false := by simpa using a
      simp [probeKey,a,ih.1,ih.2,List.lookup,z]

def locate (p : Packet b) (m : Memo b) : Answer × Memo b :=
  let z := probeKey (location p) m.entries
  let t := {m with comparisons := m.comparisons+z.2}
  match z.1 with
  | some y => (y,t)
  | none =>
    let y := reply m.multi p
    have ok : ∀ (u : Packet b) z, (location u,z) ∈ (location p,y)::m.entries → reply m.multi u=z := by
      intro u z v
      rcases mem_cons.mp v with e|e
      · obtain ⟨a,rfl⟩ := Prod.mk.inj e
        rw [location_inj _ _ a]
      · exact m.valid u z e
    (y,{t with entries := (location p,y)::m.entries,valid := ok})

theorem located (p : Packet b) (m : Memo b) : (locate p m).1 = reply m.multi p := by
  unfold locate;dsimp only;split
  · next y h =>
    rw [(probed _ _).1] at h
    obtain ⟨_,_,e,_⟩ := List.lookup_eq_some_iff.mp h
    exact (m.valid p y (by rw [e];simp)).symm
  · rfl

def serve (q : Query b) (m : Memo b) : Answer × Memo b :=
  let z := locate (keyOf q) m
  let u := liftAnswer (Machine.residue (8*b+4) q.x) z.1
  (u,{z.2 with requests := m.requests+1,skipped := m.skipped+(firstExit u).toNat, mixed := m.mixed+(q.s.any (fun a => !a.join)).toNat})

theorem served (q : Query b) (m : Memo b) :
    m.multi=false → (serve q m).1 = raw q.w q.s q.x := by
  intro a
  simp only [serve,located,reply,a,Bool.false_eq_true,if_false,runKey_eq]
  rw [restore _ _ _ _ (by have := q.fits;omega),raw_eq _ _ _ q.legal]

theorem shortcut (a : Slot) (r : Code) (k : Nat) (h : a.n ≤ b) (m : Memo b) :
    m.multi=false → (firstExit (serve (packetRoot k a r b h) m).1 = true ↔ accepted k a r) := by
  intro a0
  rw [served _ _ a0]
  simp only [packetRoot,enclose,first_ok]
  exact exit_iff ⟨lowPrice r a.cost,a.cost,k⟩ _ _ rfl

def multiStep (c : Cuts) (t : Code) (m : Memo b) :=
  let p := makeKey c t b
  let z := locate p m
  let u := z.1.stop
  (u,{z.2 with
    requests := m.requests+1
    skipped := m.skipped+(decide (u≠Stop.more)).toNat
    mixed := m.mixed+(p.code.any (fun a => !a.join)).toNat
    negative := m.negative+(decide (u=Stop.failed)).toNat})

def attempt (k : Nat) (t : Code) (a : Slot) (r : Code) (m : Memo b) (h : a.n ≤ b) :=
  if m.multi then multiStep ⟨lowPrice r a.cost,a.cost,k⟩ t m
  else
    let z := serve (packetRoot k a r b h) m
    (if firstExit z.1 then Stop.found else .more,z.2)

theorem attempt_ok (k : Nat) (a : Slot) (r : Code) (m : Memo b) (h : a.n ≤ b) :
    let t := Code.fork true (.slot a) r
    Sound (attempt k t a r m h).1 (someRoute k (view k t) 0 []) := by
  dsimp only [attempt]
  split
  · next v =>
    simp only [multiStep,located,reply,v,if_true]
    exact soundKey ⟨lowPrice r a.cost,a.cost,k⟩ _ _
  · next v =>
    split
    · next e =>
      refine ⟨fun _ => ?_,by simp⟩
      rw [view,fork_routes]
      left
      rw [view,useSide,if_pos rfl,append_nil,accepts]
      exact (shortcut a r k h m (by simpa using v)).mp e
    · exact ⟨by simp,by simp⟩

def cached (tab : Array Data) (q k : Nat) (t : Code) (m : Memo b) : Bool × Memo b :=
  match t with
  | .fork true (.slot a) r =>
    if h : a.n ≤ b then
      let z := attempt k t a r m h
      (match z.1 with
        | .found => true
        | .failed => false
        | .more => (query tab q t k).yes,z.2)
    else ((query tab q t k).yes,m)
  | _ => ((query tab q t k).yes,m)

theorem cached_ok (q k : Nat) (t : Code) (m : Memo b) :
    (cached (init q) q k t m).1 = (query (init q) q t k).yes := by
  unfold cached;split
  · next a r =>
    split
    · next h =>
      have w := attempt_ok k a r m h
      dsimp only
      split
      · next u => exact ((top_ok _ _ _).mpr (w.1 u)).symm
      · next u =>
        symm;apply Bool.eq_false_iff.mpr
        intro v
        exact w.2 u ((top_ok _ _ _).mp v)
      · rfl
    · rfl
  · rfl

end Compact.Jump
#print axioms Compact.Jump.cached_ok
