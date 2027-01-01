import Threshold
namespace Compact.Engine
open Packed List

abbrev Entry := Nat × Log
structure Solution where
  limit : Nat
  final : Log
  probes : List Entry
deriving Repr

def record (k : Nat) (z : Log) (a : Solution) :=
  {a with probes := (k,z)::a.probes}

def finishAt (x : Input) (k : Nat) :=
  Solution.mk k (checked x k).val []

def findLimit (x : Input) : Nat → Nat → Nat → Solution
| 0,l,_ => finishAt x l
| fuel+1,l,h =>
  if l < h then
    let k := (l+h)/2
    let z := (checked x k).val
    let tail := if z.hits.isEmpty then findLimit x fuel (k+1) h else findLimit x fuel l k
    record k z tail
  else finishAt x l

def entries (a : Solution) := (a.limit,a.final)::a.probes
def total (s : List Entry) := (s.map (fun e => e.2.ticks)).sum
def Real (x : Input) (s : List Entry) := ∀ p ∈ s, p.2 = (checked x p.1).val

structure Best (x : Input) (a : Solution) : Prop where
  succeeds : yes x a.limit
  optimal : ∀ i, yes x i → a.limit ≤ i
  trace : Real x (entries a)

theorem record_ok {x : Input} {a : Solution} (k : Nat) (h : Best x a) :
    Best x (record k (checked x k).val a) := by
  refine ⟨h.succeeds,h.optimal,?_⟩
  intro p m
  simp only [entries,record,mem_cons] at m
  rcases m with rfl|rfl|m
  · exact h.trace _ (by simp [entries])
  · rfl
  · exact h.trace _ (mem_cons_of_mem _ m)

theorem search (x : Input) (fuel l h : Nat)
    (room : h-l < 2^fuel) (le : l ≤ h)
    (low : ∀ i, yes x i → l ≤ i) (high : yes x h) :
    Best x (findLimit x fuel l h) ∧ (findLimit x fuel l h).probes.length ≤ fuel := by
  have last (eq : l=h) : Best x (finishAt x l) := by
    subst h
    refine ⟨high,low,?_⟩
    intro p m
    simp [entries,finishAt] at m
    subst p;rfl
  induction fuel generalizing l h with
  | zero =>
    rw [Nat.pow_zero] at room
    exact ⟨last (by omega),Nat.le_refl _⟩
  | succ n ih =>
    rw [findLimit]
    split
    · next lh =>
      let k := (l+h)/2
      have lk : l ≤ k := by unfold k;omega
      have kh : k < h := by unfold k;omega
      have a : k-l < 2^n := by rw [Nat.pow_succ] at room; unfold k;omega
      have b : h-(k+1) < 2^n := by rw [Nat.pow_succ] at room; unfold k;omega
      have key : (checked x k).val.hits.isEmpty = true ↔ ¬ yes x k := by
        rw [isEmpty_iff]
        unfold yes;rw [←input_correct];simp
      have endProof (i j : Nat)  (y : yes x j) (z : ∀ u, yes x u → i ≤ u) :
          i=j → Best x (finishAt x i) := by
        rintro rfl
        refine ⟨y,z,?_⟩
        intro p m
        simp [entries,finishAt] at m
        subst p;rfl
      dsimp only
      split
      · next fail =>
        have no := key.mp fail
        have z : ∀ i, yes x i → k+1 ≤ i := by
          intro i ok
          by_cases hi : i ≤ k
          · exact False.elim (no (rising x i k hi ok))
          omega
        obtain ⟨p,v⟩ := ih (k+1) h b kh z high (endProof _ _ high z)
        exact ⟨record_ok k p,Nat.succ_le_succ v⟩
      · next win =>
        have y : yes x k := by
          apply Classical.byContradiction
          exact fun no => win (key.mpr no)
        obtain ⟨p,v⟩ := ih l k a lk low y (endProof _ _ y low)
        exact ⟨record_ok k p,Nat.succ_le_succ v⟩
    · exact ⟨last (by omega),Nat.zero_le _⟩

def budget (x : Input) := (2*vertices x).log2+1
def optimize (x : Input) := findLimit x (budget x) 0 (2*vertices x)
theorem cost_trace {x : Input} {s : List Entry} (e : Real x s) :
    total s ≤ s.length * (20484*vertices x) := by
  induction s with
  | nil => simp [total]
  | cons z s ih =>
    have u := ih (fun p m => e p (mem_cons_of_mem _ m))
    have a := (checked x z.1).property.2.2
    unfold total at u ⊢
    rw [map_cons,sum_cons,length_cons,Nat.succ_mul]
    rw [e _ (by simp)]
    omega

theorem minimum (x : Input) (ok : ConnectedRoot x) :
    let a := optimize x
    Best x a ∧ a.final.hits ≠ [] ∧ (entries a).length ≤ budget x+1 ∧
    total (entries a) ≤ (budget x+1)*(20484*vertices x) := by
  intro a
  obtain ⟨p,c⟩ : Best x a ∧ a.probes.length ≤ budget x :=
    search x _ _ _ (by rw [Nat.sub_zero];exact Nat.lt_log2_self) (Nat.zero_le _)
      (fun i _ => Nat.zero_le i) (ceiling x ok)
  have len : (entries a).length ≤ budget x+1 := Nat.succ_le_succ c
  have hit := (input_correct x a.limit).mpr p.succeeds
  have eq : a.final = (checked x a.limit).val := p.trace (a.limit,a.final) (by simp [entries])
  exact ⟨p,by rw [eq];exact hit,len,Nat.le_trans (cost_trace p.trace) (Nat.mul_le_mul_right _ len)⟩
end Compact.Engine
#print axioms Compact.Engine.minimum
