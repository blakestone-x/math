import Catalog
namespace Compact.Engine
open List
deriving instance DecidableEq for StepR

def identified (j : Nat) (b : List HeadR) :=
  ∀ h ∈ b, h.2 = parcels (h.2.flatMap Prod.snd) j

theorem identified_head (j : Nat) (x : Input) (p : Int) :
    let h := headR x p j
    h.2 = parcels (h.2.flatMap Prod.snd) j := by
  simp only [headR,(preserved (spine x p) j _ (Nat.le_refl _)).2]

theorem identified_all (j : Nat) (x : Input) (p : Int) :
    identified j (otherR j x p) := by
  induction x generalizing p with
  | v | spider => simp [identified,otherR]
  | split d a b ia ib =>
    intro t m
    rw [otherR] at m
    split at m
    · rcases mem_cons.mp m with rfl|r
      · exact identified_head _ _ _
      rcases mem_append.mp r with k|k
      · exact ia _ _ k
      · exact ib _ _ k
    · rcases mem_cons.mp m with rfl|r
      · exact identified_head _ _ _
      rcases mem_append.mp r with k|k
      · exact ib _ _ k
      · exact ia _ _ k

theorem identified_book (x : Input) (j : Nat) : identified j (catalog x j) := by
  intro t m
  rcases mem_cons.mp (mem_filter.mp m).1 with rfl|r
  · exact identified_head _ _ _
  exact identified_all j x 0 _ r

def lookupR (s : List StepR) : List HeadR → List Parcel
| [] => []
| h::b => if h.2.flatMap Prod.snd = s then h.2 else lookupR s b

theorem lookup_ok {j : Nat} {b : List HeadR} (x : Input) (p : Int)
    (v : identified j b) (m : headR x p j ∈ b) :
    lookupR (spine x p) b = parcels (spine x p) j := by
  induction b with
  | nil => contradiction
  | cons a b ih =>
    rw [lookupR]
    split
    · next e => have := v a (by simp);rw [e] at this;exact this
    · next e =>
      rcases mem_cons.mp m with rfl|m
      · exact False.elim (e (preserved (spine x p) j _ (Nat.le_refl _)).2)
      · exact ih (fun h a => v h (mem_cons_of_mem _ a)) m

def expandR (j : Nat) (s : List Parcel) : List (Option Int) :=
  s.flatMap fun (n,s) =>
    match s with
    | [] => []
    | h::_ => s.map (fun r => if 2^j < n then none else some (if r.join then h.hi else h.lo))


def readTips (b : List HeadR) (j : Nat) (x : Input) (p : Int) :=
  if 2^j ≤ vertices x then expandR j (lookupR (spine x p) b) else tips j x p

theorem tips_eq {j : Nat} {b : List HeadR} (x : Input) (p : Int)
    (v : identified j b) (m : 2^j ≤ vertices x → headR x p j ∈ b) :
    readTips b j x p = tips j x p := by
  rw [readTips];split
  · next u => rw [lookup_ok x p v (m u)];rfl
  · rfl

def byBook (book : List HeadR) (j : Nat) : Input → Int → List (Option Int) → Advice
| .split d a b,p,ls =>
  let l := vertices a
  let r := vertices b
  let A := if d then p+r else p
  let B := if d then p+l else p
  let z := ls.head?.join
  let L := if l < r then
      match z with
      | none => byBook book j a A (readTips book j a A)
      | some v => fun _ => some v
    else byBook book j a A ls.tail
  let R := if l < r then byBook book j b B ls.tail else
      match z with
      | none => byBook book j b B (readTips book j b B)
      | some v => fun _ => some v
  fun t => match t with
    | [] => none
    | false::u => L u
    | true::u => R u
| _,_,_ => fun _ => none

theorem book_eq {j : Nat} {book : List HeadR} (v : identified j book)
    (x : Input) (p : Int) (ls : List (Option Int))
    (m : ∀ t ∈ otherR j x p, 2^j ≤ t.1 → t ∈ book) :
    byBook book j x p ls = decorate j x p ls := by
  induction x generalizing p ls with
  | v | spider => rfl
  | split d a b ia ib =>
    let A := if d then p+vertices b else p
    let B := if d then p+vertices a else p
    rw [otherR] at m
    rw [byBook,decorate]
    by_cases h : vertices a < vertices b
    · rw [if_pos h] at m
      have u := tips_eq a A v (m _ (by exact .head _))
      have l := fun s => ia A s (fun t e => m t (mem_cons_of_mem _ (mem_append_left _ e)))
      have r := fun s => ib B s (fun t e => m t (mem_cons_of_mem _ (mem_append_right _ e)))
      unfold A B at *
      simp only [h,if_true,u,l,r]
      rfl
    · rw [if_neg h] at m
      have u := tips_eq b B v (m _ (by exact .head _))
      have l := fun s => ia A s (fun t e => m t (mem_cons_of_mem _ (mem_append_right _ e)))
      have r := fun s => ib B s (fun t e => m t (mem_cons_of_mem _ (mem_append_left _ e)))
      unfold A B at *
      simp only [h,if_false,u,l,r]
      rfl

def indexRate (x : Input) (j : Nat) (book : List HeadR) :=
  tariff (scale j) (byBook book j x 0 (readTips book j x 0))

theorem index_eq (x : Input) (j : Nat) :
    indexRate x j (catalog x j) = rates x j := by
  have v := identified_book x j
  unfold indexRate rates
  rw [tips_eq x 0 v (fun h => mem_filter.mpr ⟨.head _,decide_eq_true h⟩),
      book_eq v x 0 _ (fun t m h => mem_filter.mpr ⟨mem_cons_of_mem _ m,decide_eq_true h⟩)]
end Compact.Engine
#print axioms Compact.Engine.index_eq
