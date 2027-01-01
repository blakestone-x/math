import CompileBill
namespace Compact.Ropes
open Compact.Engine List
-- Payloads are pointers. Joins never copy the older lists.
inductive Path where
| step (s : StepR)
| cat (n : Nat) (a b : Path)
def flat : Path → List StepR
| .step s => [s]
| .cat _ a b => flat a ++ flat b
abbrev Cell := Nat × Path
abbrev Head := Nat × List Cell
abbrev Row := List Head
def unpack (c : Cell) : Parcel := (c.1,flat c.2)
def expose (h : Head) : HeadR := (h.1,h.2.map unpack)
def reveal (r : Row) := r.map expose

def link (g : Nat) (s : List Cell) (a : Cell) :=
  match s with
  | [] => [a]
  | b::t => if b.1+a.1 ≤ g then (b.1+a.1,.cat (b.1+a.1) b.2 a.2)::t else a::s

def merge (g : Nat) : List Cell → List Cell → List Cell × Nat
| [],s => (s,0)
| a::t,s =>
  let z := merge g t (link g s a)
  (z.1,z.2+1)

theorem link_ok (g : Nat) (s : List Cell) (a : Cell) :
    (link g s a).map unpack = insertR g (s.map unpack) (unpack a) := by
  cases s with
  | nil => rfl
  | cons b t => simp only [link,map_cons,insertR,unpack]; split <;> rfl

theorem merge_ok (g : Nat) (t s : List Cell) :
    (merge g t s).1.map unpack = (t.map unpack).foldl (insertR g) (s.map unpack) ∧
    (merge g t s).2 = t.length ∧ (merge g t s).1.length ≤ s.length+t.length := by
  induction t generalizing s with
  | nil => simp [merge]
  | cons a t ih =>
    obtain ⟨e,f,k⟩ := ih (link g s a)
    have r : (link g s a).length ≤ s.length+1 := by
      cases s with
      | nil => exact Nat.le_refl _
      | cons b u => simp only [link];split <;> simp
    simp only [merge,e,f,map_cons,foldl_cons,link_ok,length_cons]
    simp only [true_and];omega

def rev : List Cell → List Cell → List Cell × Nat
| [],s => (s,0)
| a::t,s => let z := rev t (a::s); (z.1,z.2+1)

theorem rev_ok (a s : List Cell) : rev a s = (a.reverse++s,a.length) := by
  induction a generalizing s <;> simp [rev, *]

def up (g : Nat) : Row → Row × Nat
| [] => ([],0)
| h::t =>
  let v := up g t
  if g ≤ h.1 then
    let a := merge g h.2 []
    let r := rev a.1 []
    ((h.1,r.1)::v.1,v.2+1+a.2+r.2)
  else (v.1,v.2+1)

theorem up_ok (j : Nat) (s : Row) :
    let z := up (2^(j+1)) s
    reveal z.1 = advanceR j (reveal s) ∧ z.2 ≤ 2*slots (reveal s) := by
  induction s with
  | nil => simp [up,reveal,slots,advanceR,activeR]
  | cons h t ih =>
    obtain ⟨e,k⟩ := ih
    obtain ⟨u,v,w⟩ := merge_ok (2^(j+1)) h.2 []
    simp only [reveal,advanceR,activeR,slots] at e k ⊢
    simp only [up,rev_ok,append_nil,map_cons,filter_cons,expose,slots,sum_cons,length_map]
    split
    · next p =>
      simp only [p,decide_true,if_true,map_cons,expose,map_reverse,u,nextHead,e,map_nil]
      simp only [length_nil] at w
      exact ⟨trivial,by omega⟩
    · next p =>
      simp only [p,decide_false,Bool.false_eq_true,if_false,e]
      exact ⟨trivial,by omega⟩

def levels (s : Row) : Nat → List Row × Nat
| 0 => ([s],0)
| j+1 =>
  let r := levels s j
  let q := up (2^(j+1)) (r.1.headD [])
  (q.1::r.1,r.2+q.2)

theorem levels_ok (x : Input) (s : Row) (h : reveal s = catalog x 0) (j : Nat) :
    let r := levels s j
    r.1.map reveal = tower x j ∧
    r.2 + 2*slots ((tower x j).headD []) ≤ 2*stored (tower x j) := by
  induction j with
  | zero => simp [levels,tower,h,stored]
  | succ j ih =>
    obtain ⟨a,b⟩ := ih
    obtain ⟨d,e⟩ := up_ok j ((levels s j).1.headD [])
    have q : reveal ((levels s j).1.headD []) = (tower x j).headD [] := by
      rw [←a];cases (levels s j).1 <;> rfl
    rw [q] at d e
    simp only [levels,map_cons,a,d,tower,headD_cons]
    unfold stored at b ⊢
    simp only [map_cons,sum_cons]
    exact ⟨trivial,by omega⟩
end Compact.Ropes
