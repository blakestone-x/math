import Std

/-!
The two consecutive levels test concerns *all later almost stacked configurations*.
It makes no assumption about maximal failures. The final lemmas check the
local score calculus used in the tree classification.
-/

namespace Pebbles

variable {V : Type} [DecidableEq V]

def mass (vs : List V) (c : V → Nat) := (vs.map c).sum

def put (c : V → Nat) (u : V) (a : Nat) : V → Nat :=
  fun z => if z = u then a else c z

theorem mass_put (vs : List V) (c : V → Nat) (u : V) (a : Nat)
    (nd : vs.Nodup) (mem : u ∈ vs) :
    mass vs (put c u a) + c u = mass vs c + a := by
  induction vs with
  | nil => simp at mem
  | cons b bs ih =>
    obtain ⟨nb, nd'⟩ := List.nodup_cons.mp nd
    simp only [List.mem_cons] at mem
    simp only [mass, List.map_cons, List.sum_cons]
    rcases mem with rfl | mem
    · have eq : bs.map (put c u a) = bs.map c := by
        apply List.map_congr_left
        intro v hv
        have h : v ≠ u := by intro e; exact nb (e ▸ hv)
        simp [put, h]
      rw [eq]
      simp only [put, if_true]
      omega
    · have h : b ≠ u := by intro e; exact nb (e.symm ▸ mem)
      have hb : put c u a b = c b := by simp [put,h]
      specialize ih nd' mem
      unfold mass at ih
      rw [hb]
      omega

theorem small_mass (vs : List V) (c : V → Nat) (u : V)
    (small : ∀ v, v ≠ u → c v ≤ 1)
    (nd : vs.Nodup) (mem : u ∈ vs) :
    mass vs c + 1 ≤ vs.length + c u := by
  have sub (l : List V) : mass l (put c u 1) ≤ l.length := by
    induction l with
    | nil => simp [mass]
    | cons b bs ih =>
      have h : put c u 1 b ≤ 1 := by
        by_cases h : b = u
        · simp [h,put]
        · simpa [put,h] using small b h
      simp only [mass, List.map_cons, List.sum_cons, List.length_cons] at *
      omega
  have h := mass_put vs c u 1 nd mem
  have := sub vs
  omega

def play (c : V → Nat) (u v : V) : V → Nat :=
  put (put c u (c u - 2)) v (c v + 1)

inductive Wins (E : V → V → Prop) (goal : (V → Nat) → Prop) : (V → Nat) → Prop
  | done {c} : goal c → Wins E goal c
  | move {c u v} : E u v → 2 ≤ c u → Wins E goal (play c u v) → Wins E goal c

def Almost (c : V → Nat) := ∃ u, ∀ v, v ≠ u → c v ≤ 1

def Pass (vs : List V) (E : V → V → Prop) (goal : (V → Nat) → Prop) (k : Nat) :=
  ∀ c, mass vs c = k → Almost c → Wins E goal c

theorem mass_play (vs : List V) (nd : vs.Nodup) (all : ∀ u, u ∈ vs)
    (c : V → Nat) (u v : V) (ne : v ≠ u) (hu : 2 ≤ c u) :
    mass vs (play c u v) + 1 = mass vs c := by
  have h := mass_put vs c u (c u - 2) nd (all u)
  have k := mass_put vs (put c u (c u - 2)) v (c v + 1) nd (all v)
  have hv : put c u (c u - 2) v = c v := by simp [put,ne]
  unfold play
  omega

/-- On a finite graph with a neighbor at every vertex, two consecutive passes
    above the order imply every subsequent pass, for any terminal goal. -/
theorem twoPass (vs : List V) (nd : vs.Nodup) (all : ∀ u, u ∈ vs)
    (E : V → V → Prop) (nbr : ∀ u, ∃ v, v ≠ u ∧ E u v ∧ E v u)
    (goal : (V → Nat) → Prop) (t : Nat) (large : vs.length < t)
    (a : Pass vs E goal t) (b : Pass vs E goal (t+1)) :
    ∀ k ≥ t, Pass vs E goal k := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro h
    by_cases ha : k = t
    · exact ha.symm ▸ a
    by_cases hb : k = t+1
    · exact hb.symm ▸ b
    intro c size ac
    obtain ⟨u, small⟩ := ac
    obtain ⟨v, ne, uv, vu⟩ := nbr u
    have hsize := small_mass vs c u small nd (all u)
    have hu : 2 ≤ c u := by omega
    have m := mass_play vs nd all c u v ne hu
    apply Wins.move uv hu
    by_cases zero : c v = 0
    · apply ih (k-1) (by omega) (by omega) _ (by omega)
      refine ⟨u, ?_⟩
      intro w hw
      by_cases e : w = v
      · simp [e, play, put, zero]
      · simpa [play, put, e, hw] using small w hw
    · have le := small v ne
      have hv : play c u v v = 2 := by simp [play,put]; omega
      have h2 : 2 ≤ play c u v v := by omega
      have m2 := mass_play vs nd all (play c u v) v u (Ne.symm ne) h2
      apply Wins.move vu h2
      apply ih (k-2) (by omega) (by omega) _ (by omega)
      refine ⟨u, ?_⟩
      intro w hw
      by_cases e : w = v
      · subst w
        change put (put (play c u v) v (play c u v v - 2)) u _ v ≤ 1
        simp [put,ne,hv]
      · simpa [play, put, e, hw] using small w hw

/-- Fairfax-Ball's integer transfer, on nonempty branches only. -/
def F (s : Int) : Int :=
  if s ≤ 1 then 2*s-3 else if s%2 = 0 then s/2 else (s-3)/2

def nextScore (s : Int) : Int :=
  if s%2 = 0 then s/2 else (s+3)/2

/-- A child with effective input x ≤ 1 sends -C = 2x-3.
    These statements also apply when the parent-side input s+C is negative. -/
theorem transition (s x : Int) (hx : x ≤ 1) :
    let C := 3-2*x
    (x + F (s+C) ≤ nextScore s) ∧
    (1 ≤ s+C → x + F (s+C) = nextScore s) ∧
    (s = 0 → x + F (s+C) = 0) := by
  dsimp [F, nextScore]
  split <;> split <;> try split
  all_goals omega

theorem depthThree (s : Int) (h : s = -1 ∨ s = -2 ∨ s = -4 ∨ s = -5) :
    nextScore s = 1 ∨ nextScore (nextScore s) = 1 ∨
    nextScore (nextScore (nextScore s)) = 1 := by
  rcases h with rfl|rfl|rfl|rfl <;> decide

theorem terminalLeaf : (1 : Int) + F (-1 + 1) = -2 ∧ 1 + F (-2 + 1) = -4 := by
  decide

/-- Local arithmetic for the two levels in the diamond construction. -/
theorem impossibleLoss (one three tail : Nat)
    (h1 : one ≤ 1) (h3 : three ≤ 1) (ht : tail = 0 ∨ 7 ≤ tail) :
    one + 3*three + tail ≠ 2 ∧ one + 3*three + tail ≠ 5 := by omega

#print axioms twoPass
#print axioms transition
#print axioms depthThree
#print axioms terminalLeaf
#print axioms impossibleLoss
end Pebbles
