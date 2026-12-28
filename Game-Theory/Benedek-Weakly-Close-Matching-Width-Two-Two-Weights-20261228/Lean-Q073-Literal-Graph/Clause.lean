import Cycle

namespace Kidney
open Finset
open scoped BigOperators

-- Rows a,b,c; left ports 0,1,2. The seven entries are the seven actual edges.
structure ClauseMatch where
  a0 : ℕ
  a1 : ℕ
  a2 : ℕ
  b0 : ℕ
  b1 : ℕ
  c1 : ℕ
  c2 : ℕ
  ar : a0+a1+a2 ≤ 1
  br : b0+b1 ≤ 1
  cr : c1+c2 ≤ 1
  p0 : a0+b0 ≤ 1
  p1 : a1+b1+c1 ≤ 1
  p2 : a2+c2 ≤ 1

def ClauseMatch.weight (M : ClauseMatch) :=
  54*(M.a0+M.a1+M.a2)+48*(M.b0+M.b1+M.c1+M.c2)

def ClauseMatch.perfect (M : ClauseMatch) :=
  M.a0+M.a1+M.a2 = 1 ∧ M.b0+M.b1 = 1 ∧ M.c1+M.c2 = 1 ∧
  M.a0+M.b0 = 1 ∧ M.a1+M.b1+M.c1 = 1 ∧ M.a2+M.c2 = 1

def ClauseMatch.port (M : ClauseMatch) : Fin 3 → ℕ
| ⟨0,_⟩ => 54*M.a0+48*M.b0
| ⟨1,_⟩ => 54*M.a1+48*(M.b1+M.c1)
| ⟨2,_⟩ => 54*M.a2+48*M.c2

def ClauseMatch.right (M : ClauseMatch) : Fin 3 → ℕ
| ⟨0,_⟩ => 54*(M.a0+M.a1+M.a2)
| ⟨1,_⟩ => 48*(M.b0+M.b1)
| ⟨2,_⟩ => 48*(M.c1+M.c2)

def ClauseMatch.state : Fin 3 → ClauseMatch
| ⟨0,_⟩ => ⟨1,0,0,0,1,0,1, by decide,by decide,by decide,by decide,by decide,by decide⟩
| ⟨1,_⟩ => ⟨0,1,0,1,0,0,1, by decide,by decide,by decide,by decide,by decide,by decide⟩
| ⟨2,_⟩ => ⟨0,0,1,1,0,1,0, by decide,by decide,by decide,by decide,by decide,by decide⟩

theorem clause_weight_le (M : ClauseMatch) : M.weight ≤ 150 := by
  unfold ClauseMatch.weight
  have := M.ar; have := M.br; have := M.cr
  omega

theorem clause_max_perfect (M : ClauseMatch) (h : 150 ≤ M.weight) : M.perfect := by
  unfold ClauseMatch.weight at h
  unfold ClauseMatch.perfect
  have := M.ar; have := M.br; have := M.cr
  have := M.p0; have := M.p1; have := M.p2
  omega

theorem clause_perfect_weight (M : ClauseMatch) (h : M.perfect) : M.weight = 150 := by
  unfold ClauseMatch.perfect at h
  unfold ClauseMatch.weight
  omega

theorem clause_perfect_ports (M : ClauseMatch) (h : M.perfect) :
    ∃ i : Fin 3, ∀ j, M.port j = if i = j then 54 else 48 := by
  unfold ClauseMatch.perfect at h
  by_cases h0 : M.a0 = 1
  · refine ⟨0,?_⟩
    intro j
    fin_cases j <;> simp [ClauseMatch.port] <;> omega
  · by_cases h1 : M.a1 = 1
    · refine ⟨1,?_⟩
      intro j
      fin_cases j <;> simp [ClauseMatch.port] <;> omega
    · refine ⟨2,?_⟩
      intro j
      fin_cases j <;> simp [ClauseMatch.port] <;> omega

theorem clause_state_perfect (i : Fin 3) : (ClauseMatch.state i).perfect := by
  fin_cases i <;> simp [ClauseMatch.perfect,ClauseMatch.state]

theorem clause_state_weight (i : Fin 3) : (ClauseMatch.state i).weight = 150 :=
  clause_perfect_weight _ (clause_state_perfect i)

theorem clause_state_ports (i j : Fin 3) : (ClauseMatch.state i).port j = if i = j then 54 else 48 := by
  fin_cases i <;> fin_cases j <;> decide

theorem clause_right (M : ClauseMatch) (h : M.perfect) (i : Fin 3) :
    M.right i = if i = 0 then 54 else 48 := by
  unfold ClauseMatch.perfect at h
  fin_cases i <;> simp [ClauseMatch.right] <;> omega

-- Actual four vertex incident utilities: port is vertex 4j, then the next three.
def CycMatch.utility {r : ℕ} (M : CycMatch r) (p : Fin r → Bool) (j : Fin r) : Fin 4 → ℕ
| ⟨0,_⟩ => M.port p j
| ⟨1,_⟩ => lowHigh (p j)*(M.e j+M.o j)
| ⟨2,_⟩ => lowHigh (p j)*M.o j + highLow (p j)*M.q j
| ⟨3,_⟩ => highLow (p j)*M.q j + highLow (p (finRotate r j))*M.i (finRotate r j)

theorem weighted_pair (a b x y : ℕ) (ha : a = 48 ∨ a = 54) (hb : b = 48 ∨ b = 54)
    (h : x+y=1) : a*x+b*y=48 ∨ a*x+b*y=54 := by
  rcases ha with rfl|rfl <;> rcases hb with rfl|rfl <;> omega

theorem lowHigh_two (p : Bool) : lowHigh p = 48 ∨ lowHigh p = 54 := by cases p <;> decide
theorem highLow_two (p : Bool) : highLow p = 48 ∨ highLow p = 54 := by cases p <;> decide

theorem perfect_utilities {r : ℕ} (M : CycMatch r) (p : Fin r → Bool) (h : M.perfect) (j : Fin r)
    (v : Fin 4) : M.utility p j v = 48 ∨ M.utility p j v = 54 := by
  have hj := h j
  fin_cases v
  · exact weighted_pair _ _ _ _ (highLow_two _) (lowHigh_two _) hj.1
  · simp only [CycMatch.utility]
    rw [hj.2.1,Nat.mul_one]
    exact lowHigh_two _
  · exact weighted_pair _ _ _ _ (lowHigh_two _) (highLow_two _) hj.2.2.1
  · exact weighted_pair _ _ _ _ (highLow_two _) (highLow_two _) hj.2.2.2

theorem fair_pair (p t selected : Bool) :
    let vp := if p = t then 48 else 54
    let cp := if selected then 54 else 48
    (93 ≤ vp+cp ∧ vp+cp ≤ 105) ↔ (selected = true → p = t) := by
  cases p <;> cases t <;> cases selected <;> decide

theorem fair_singleton (x : ℕ) (h : x = 48 ∨ x = 54) :
    53-6 ≤ x ∧ x ≤ 53+6 ∧ 51-6 ≤ x ∧ x ≤ 51+6 := by omega

theorem fair_shift (u t d w : ℕ) :
    (u ≤ t+d ∧ t ≤ u+d) ↔ (u+w ≤ t+w+d ∧ t+w ≤ u+w+d) := by omega

#print axioms ClauseMatch
#print axioms ClauseMatch.weight
#print axioms ClauseMatch.perfect
#print axioms ClauseMatch.port
#print axioms ClauseMatch.right
#print axioms ClauseMatch.state
#print axioms clause_weight_le
#print axioms clause_max_perfect
#print axioms clause_perfect_weight
#print axioms clause_perfect_ports
#print axioms clause_state_perfect
#print axioms clause_state_weight
#print axioms clause_state_ports
#print axioms clause_right
#print axioms CycMatch.utility
#print axioms weighted_pair
#print axioms lowHigh_two
#print axioms highLow_two
#print axioms perfect_utilities
#print axioms fair_pair
#print axioms fair_singleton
#print axioms fair_shift
#print axioms ClauseMatch.mk
#print axioms ClauseMatch.a0
#print axioms ClauseMatch.a1
#print axioms ClauseMatch.a2
#print axioms ClauseMatch.b0
#print axioms ClauseMatch.b1
#print axioms ClauseMatch.c1
#print axioms ClauseMatch.c2
#print axioms ClauseMatch.ar
#print axioms ClauseMatch.br
#print axioms ClauseMatch.cr
#print axioms ClauseMatch.p0
#print axioms ClauseMatch.p1
#print axioms ClauseMatch.p2

end Kidney
