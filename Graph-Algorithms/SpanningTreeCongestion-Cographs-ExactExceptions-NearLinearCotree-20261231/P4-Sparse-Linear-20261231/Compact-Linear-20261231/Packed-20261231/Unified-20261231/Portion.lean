import PacketCode
namespace Compact.Machine
open List
abbrev Counts := Nat → Nat
structure Window where
  low : Nat
  high : Nat
  lowEnd : Nat
  highEnd : Nat
deriving DecidableEq

-- Band i has slots 2*i and 2*i+1. Reflected positions are exclusive
-- upper endpoints, with zero for a missing reflection.
def slot (red : Bool) (i : Nat) := 2*i + (!red).toNat
def limitAt (n : Nat) (x : Counts) : Counts := fun i => min n (x i)
def decAt (x : Counts) (j d : Nat) : Counts := fun i => if i=j then x i-d else x i
def incAt (x : Counts) (j d : Nat) : Counts := fun i => if i=j then x i+d else x i
structure Scratch where
  colors : Counts
  fills : Counts
  debt : Nat

def spend (join : Bool) : List Nat → Scratch → Scratch
| [],s => s
| i::ks,s =>
  let j := slot join i
  let d := min s.debt (s.colors j)
  let y := incAt (decAt s.colors j d) (slot (!join) i) d
  spend join ks ⟨y,if join then s.fills else incAt s.fills i d,s.debt-d⟩

inductive Stop where
| found | failed | more
deriving DecidableEq, Repr
structure Delta where
  stop : Stop
  colors : Counts
  fills : Counts

def tiny (w : Window) (a : Micro) (x : Counts) : Delta :=
  let i := if a.join then w.high else w.low
  let j := if a.join then w.highEnd else w.lowEnd
  let cap := if i < j then a.component else a.closed
  let bands := range 9
  let can := if a.join then
      let hi := ((bands.drop i).map (fun k => x (slot false k))).sum
      let lo := ((bands.take j).map (fun k => x (slot true k)+x (slot false k))).sum
      decide (a.size-cap+(if i<j then a.size else 0) ≤ hi+lo)
    else decide ((bands.map (fun k => x (slot true k))).sum ≤ cap) &&
      (bands.drop (i+1)).all (fun k => x (slot true k) == 0)
  if can then ⟨.found,x,fun _ => 0⟩ else
    let u := slot a.join i
    let z := min a.size (x u)
    let d := a.size-z
    let y := decAt (decAt x u z) (slot (!a.join) i) d
    let m := spend a.join (if a.join then (bands.take i).reverse else bands.drop (i+1))
      ⟨y,fun _ => 0,d⟩
    let v := if a.join then spend true (bands.take j).reverse {m with debt:=a.size} else m
    ⟨if a.join || v.debt == 0 then .more else .failed,v.colors,v.fills⟩

structure Answer where
  stop : Stop
  used : Nat
  colors : Counts
  fills : Counts

def liftAnswer (x : Counts) (t : Answer) : Answer :=
  {t with colors := fun i => t.colors i + x i}

-- Force the active registers once per step, retaining the original
-- function only for unreachable indices outside the finite window.
structure Frozen where
  read : Counts

@[noinline] def freeze (n : Nat) (x : Counts) : Frozen :=
  let a := Array.ofFn (fun i : Fin n => x i.val)
  ⟨fun i => if h : i < a.size then a[i] else x i⟩



@[simp] theorem snapshot_eq (n : Nat) (x : Counts) : (freeze n x).read = x := by
  funext i
  simp only [freeze]
  split
  · rw [Array.getElem_ofFn]
  · rfl

def step (w : Window) (a : Micro) (x : Counts) :=
  let a' := limitAt (3*a.size) x
  let s := tiny w a a'
  {s with colors := (freeze 18 (fun i => s.colors i + (x i-a' i))).read,
          fills := (freeze 9 s.fills).read}

def execute (w : Window) : List Micro → Counts → Answer
| [],x => ⟨.more,0,x,fun _ => 0⟩
| a::s,x =>
  let d := step w a x
  if d.stop = .more then
    let t := execute w s d.colors
    ⟨t.stop,t.used+1,t.colors,fun i => t.fills i+d.fills i⟩
  else ⟨d.stop,1,d.colors,d.fills⟩

def spare (z : Counts) (v : Nat) (y : Counts) :=
  ∀ i, z i = 0 ∨ 3*v ≤ y i

theorem clipping (w : Window) (s : List Micro) (y z : Counts)
    (h : spare z (volume s) y) :
    execute w s (fun i => y i + z i) = liftAnswer z (execute w s y) := by
  induction s generalizing y with
  | nil => rfl
  | cons a s ih =>
    simp only [volume,map_cons,sum_cons] at h
    have k : limitAt (3*a.size) (fun i => y i + z i) = limitAt (3*a.size) y := by
      funext i
      have := h i
      simp only [limitAt];omega
    have p : step w a (fun i => y i + z i) =
        {step w a y with colors := fun i => (step w a y).colors i + z i} := by
      simp only [step,k,snapshot_eq]
      congr 1
      funext i
      have := h i
      unfold limitAt;omega
    have r : spare z (volume s) (step w a y).colors := by
      intro i
      have := h i
      simp only [step,limitAt,volume,snapshot_eq]
      omega
    rw [execute,execute,p]
    generalize step w a y = t at r ⊢
    simp only
    split
    · rw [ih _ r];rfl
    · rfl

theorem early_stop (w : Window) (s : List Micro) (x : Counts) :
    (execute w s x).used ≤ s.length := by
  induction s generalizing x with
  | nil => exact Nat.le_refl _
  | cons a s ih =>
    rw [execute,length_cons]
    split
    · exact Nat.succ_le_succ (ih _)
    · simp

def residue (c : Nat) (x : Counts) : Counts := fun i => x i - c

theorem restore (w : Window) (s : List Micro) (x : Counts) (c : Nat)
    (h : 3*volume s ≤ c) :
    liftAnswer (residue c x) (execute w s (limitAt c x)) = execute w s x := by
  have a : spare (residue c x) (volume s) (limitAt c x) := by
    intro i;unfold residue limitAt;omega
  rw [←clipping w s _ _ a,show (fun i => limitAt c x i + residue c x i)=x by
    funext i;unfold limitAt residue;omega]

end Compact.Machine
#print axioms Compact.Machine.restore

namespace Compact.Machine
open List
structure Query (b : Nat) where
  w : Window
  x : Counts
  s : List Micro
  legal : ∀ a ∈ s, LegalStep a
  fits : volume s ≤ b
  padded : ∀ i, 18 ≤ i → x i = 0
  bounds : w.low < 9 ∧ w.high < 9 ∧ w.lowEnd ≤ 9 ∧ w.highEnd ≤ 9

variable {b : Nat}
def keyOf (q : Query b) : Packet b where
  code := q.s
  params := q.w.low::q.w.high::q.w.lowEnd::q.w.highEnd::ofFn
    (fun i : Fin 18 => limitAt (8*b+4) q.x i.val)
  legal := q.legal
  fits := q.fits
  small := by simp
  clips := by
    intro v h
    simp only [mem_cons,mem_ofFn] at h
    obtain ⟨a,d,e,f⟩ := q.bounds
    rcases h with h|h|h|h|⟨i,rfl⟩ <;> first | omega | (unfold limitAt;omega)

def runKey (p : Packet b) : Answer :=
  match p.params with
  | l::h::a::c::xs => execute ⟨l,h,a,c⟩ p.code (fun i => xs[i]?.getD 0)
  | _ => ⟨.failed,0,fun _ => 0,fun _ => 0⟩

theorem runKey_eq (q : Query b) :
    runKey (keyOf q) = execute q.w q.s (limitAt (8*b+4) q.x) := by
  simp only [runKey,keyOf]
  congr 1
  funext i
  by_cases h : i<18
  · rw [List.getElem?_ofFn,dif_pos h];rfl
  · rw [List.getElem?_eq_none (by rw [length_ofFn];omega)];simp [limitAt,q.padded i (by omega)]

theorem record_bound (p : Packet b) : (runKey p).used ≤ b := by
  unfold runKey
  split
  · exact Nat.le_trans (early_stop _ _ _) (Nat.le_trans (digit_cost p.code p.legal).2 p.fits)
  · exact Nat.zero_le _

def portionBatch (s : List (Query b)) :=
  let t := batch location runKey (s.map keyOf)
  (zipWith (fun q r => liftAnswer (residue (8*b+4) q.x) r) s t.out,t.misses)

theorem memo_execute {N : Nat} (h : 2^(512*b) ≤ 2*N) (pos : 0 < b) (s : List (Query b)) :
    (portionBatch s).1 = s.map (fun q => execute q.w q.s q.x) ∧
    roots b + s.length*4 + (portionBatch s).2*(leaves b+b) ≤ s.length*4 + 4*N := by
  obtain ⟨e,v⟩ := packet_cache h pos runKey (s.map keyOf)
  rw [length_map] at v
  refine ⟨?_,v⟩
  unfold portionBatch
  simp only [e]
  clear e v
  induction s with
  | nil => rfl
  | cons q s ih =>
    simp only [map_cons,zipWith_cons_cons,ih,runKey_eq]
    rw [restore _ _ _ _ (by have := q.fits;omega)]

end Compact.Machine
#print axioms Compact.Machine.memo_execute
