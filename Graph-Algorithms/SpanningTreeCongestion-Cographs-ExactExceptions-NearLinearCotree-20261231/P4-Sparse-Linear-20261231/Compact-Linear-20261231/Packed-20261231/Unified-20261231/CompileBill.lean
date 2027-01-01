import TagBill
namespace Compact.Inside
open List Engine Jump Machine

-- Count only visits to the actual pricing compiler. A spider counts as one.
def reads : Input → Nat
| .split _ a b => reads a + reads b + 1
| _ => 1

def tracedBuild (f : Rate) : Input → Int → Code × Nat
| .split j a b,p =>
  let L := tracedBuild (sub f false) a (if j then p+vertices b else p)
  let R := tracedBuild (sub f true) b (if j then p+vertices a else p)
  (node j L.1 R.1,L.2+R.2+1)
| t,p => (build f t p,1)

theorem traced_eq (f : Rate) (x : Input) (p : Int) :
    tracedBuild f x p = (build f x p,reads x) := by
  induction x generalizing f p with
  | v | spider => rfl
  | split j a b ia ib => simp only [tracedBuild,Jump.build,reads,ia,ib]

variable {b : Nat} {B : Store b}

def tracedBook (x : Input) :
    Nat → Shelf → Nat → Nat → State B → (BookP × State B) × Nat
| 0,s,l,h,m =>
  let z := tracedBuild (indexRate x 0 (s.headD [])) x 0
  let a := rowI z.1 4 l h m
  (([(0,a.1)],a.2),z.2)
| j+1,s,l,h,m =>
  let z := tracedBuild (indexRate x (j+1) (s.headD [])) x 0
  let a := rowI z.1 4 l h m
  let r := tracedBook x j s.tail (2*a.1.1-6) (2*a.1.1+8) a.2
  (((j+1,a.1)::r.1.1,r.1.2),z.2+r.2)

theorem trace_book (x : Input) (j l h : Nat) (s : Shelf) (m : State B) :
    tracedBook x j s l h m = (bookI x j s l h m,(j+1)*reads x) := by
  induction j generalizing s l h m with
  | zero => simp [tracedBook,bookI,traced_eq,cache]
  | succ j ih =>
    rw [tracedBook,bookI]
    simp only [traced_eq,ih,cache,Nat.succ_mul (j+1)]
    rw [Nat.add_comm (reads x)]

def measured (x : Input) (bank : Store b) :=
  let j := firstLevel x
  tracedBook x j (tower x j) 0 6 (blankState bank)

theorem exact_reads (x : Input) (bank : Store b) :
    measured x bank = (solveI x bank,bitsR x*reads x) := trace_book .. 

def pureTree : Input → Prop
| .v => True
| .spider .. => False
| .split _ a b => pureTree a ∧ pureTree b

theorem binary (x : Input) (h : pureTree x) : reads x + 1=2*vertices x := by
  induction x with
  | v => rfl
  | spider => contradiction
  | split j a b ia ib =>
    have := ia h.1;have := ib h.2;rw [vertices,reads];omega

theorem every_tree (x : Input) (h : pureTree x) (bank : Store b) :
    (measured x bank).2 = bitsR x*(2*vertices x-1) := by
  rw [exact_reads,show reads x=2*vertices x-1 by have := binary x h;omega]

theorem wide (K : Nat) (x : Input) (u : pureTree x) (p : ConnectedRoot x) (l : K<bitsR x ∧ 512≤bitsR x) :
    let run := measured x (paged (bitsR x/512))
    yes x (answerP run.1.1) ∧ (∀ i, yes x i → answerP run.1.1 ≤ i) ∧
    fee run.1.2 ≤ 40964*vertices x ∧ K*vertices x < run.2 := by
  obtain ⟨a,d,_,q⟩ := linear_directory x p l.2
  dsimp only; rw [exact_reads]
  refine ⟨a,d,q,?_⟩
  have v := binary x u
  have z := order_pos x
  exact Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right l.1 z)
    (Nat.mul_le_mul_left _ (by omega))

theorem many (K m : Nat) (hm : K+512≤m) : ∃ x, ConnectedRoot x ∧ pureTree x ∧ K<bitsR x ∧ 512≤bitsR x := by
  let x := complete (2^m)
  have u : pureTree x := by
    suffices v : ∀ n, pureTree (complete n) from v _
    intro n
    induction n with
    | zero => trivial
    | succ n ih => exact ⟨trivial,ih⟩
  have p : ConnectedRoot x := by
    unfold x;cases e : 2^m
    · exact False.elim (Nat.ne_of_gt (Nat.pow_pos (by decide : 0<(2:Nat)) (n:=m)) e)
    · rfl
  have g : m≤(vertices x).log2 := by
    rw [Nat.le_log2 (Nat.ne_of_gt (order_pos x))]
    unfold x;rw [complete_size];omega
  have l : K<bitsR x ∧ 512≤bitsR x := by unfold bitsR Packed.rank at *;omega
  exact ⟨x,p,u,l⟩

theorem barrier (K : Nat) :
    ∃ x, ConnectedRoot x ∧ pureTree x ∧ 512 ≤ bitsR x ∧
      let run := measured x (paged (bitsR x/512))
      yes x (answerP run.1.1) ∧ (∀ i, yes x i → answerP run.1.1 ≤ i) ∧
      fee run.1.2 ≤ 40964*vertices x ∧ K*vertices x < run.2 := by
  suffices ex : ∃ x, ConnectedRoot x ∧ pureTree x ∧ K<bitsR x ∧ 512≤bitsR x by
    obtain ⟨x,p,u,l⟩ := ex
    exact ⟨x,p,u,l.2,wide K x u p l⟩
  exact many K (K+512) (Nat.le_refl _)

end Compact.Inside
#print axioms Compact.Inside.barrier
#print axioms Compact.Inside.every_tree
