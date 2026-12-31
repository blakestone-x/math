import Mathlib.Tactic
namespace Kotzig

def mex (a b : Option ℕ) : ℕ :=
  if a ≠ some 0 ∧ b ≠ some 0 then 0 else
  if a ≠ some 1 ∧ b ≠ some 1 then 1 else 2

theorem mex_le (a b : Option ℕ) : mex a b ≤ 2 := by unfold mex; split <;> first | omega | (split <;> omega)

theorem mex_comm (a b : Option ℕ) : mex a b = mex b a := by
  unfold mex; simp [and_comm]

theorem mex_characterization (a b : Option ℕ) :
    a ≠ some (mex a b) ∧ b ≠ some (mex a b) ∧
    ∀ k < mex a b, a = some k ∨ b = some k := by
  unfold mex
  split
  · rename_i h; exact ⟨h.1,h.2,by omega⟩
  · rename_i h0
    split
    · rename_i h; refine ⟨h.1,h.2,?_⟩; intro k hk; have hk0 : k=0 := by omega
      rw [hk0]; tauto
    · rename_i h1; have hh0 : a = some 0 ∨ b = some 0 := by tauto
      have hh1 : a = some 1 ∨ b = some 1 := by tauto
      rcases hh0 with h | h <;> rcases hh1 with j | j <;> simp_all <;> omega

set_option linter.unusedVariables false

/-- Literal finite directed geography with at most two outgoing arcs. -/
def value (p m : ℕ → ℕ) (v : ℕ) (s : Finset ℕ) : ℕ :=
  mex (if h : p v ∈ s then some (value p m (p v) (s.erase (p v))) else none)
      (if h : m v ∈ s then some (value p m (m v) (s.erase (m v))) else none)
termination_by s.card
decreasing_by all_goals exact Finset.card_erase_lt_of_mem h

theorem value_le (p m : ℕ → ℕ) (v : ℕ) (s : Finset ℕ) : value p m v s ≤ 2 := by
  rw [value]; exact mex_le _ _

theorem value_empty (p m : ℕ → ℕ) (v : ℕ) : value p m v ∅ = 0 := by rw [value]; simp [mex]

theorem value_terminal (p m : ℕ → ℕ) (v : ℕ) (s : Finset ℕ)
    (hp : p v ∉ s) (hm : m v ∉ s) : value p m v s = 0 := by rw [value]; simp [hp,hm,mex]

def flip (a : ℕ) := mex (some a) none

theorem value_plus (p m : ℕ → ℕ) (v : ℕ) (s : Finset ℕ)
    (hp : p v ∈ s) (hm : m v ∉ s) : value p m v s = flip (value p m (p v) (s.erase (p v))) := by
  rw [value]; simp [hp,hm,flip]

theorem value_minus (p m : ℕ → ℕ) (v : ℕ) (s : Finset ℕ)
    (hp : p v ∉ s) (hm : m v ∈ s) : value p m v s = flip (value p m (m v) (s.erase (m v))) := by
  rw [value]; simp [hp,hm,flip,mex_comm]

theorem value_both (p m : ℕ → ℕ) (v : ℕ) (s : Finset ℕ)
    (hp : p v ∈ s) (hm : m v ∈ s) : value p m v s =
    mex (some (value p m (p v) (s.erase (p v)))) (some (value p m (m v) (s.erase (m v)))) := by
  rw [value]; simp [hp,hm]

def plus (n v : ℕ) := (v+1)%n
def minus (n v : ℕ) := (v+n-2)%n

def circ (n v : ℕ) (s : Finset ℕ) := value (plus n) (minus n) v s

def initial (n : ℕ) := circ n 0 ((Finset.range n).erase 0)

/-- Ignore vertices unreachable through the retained region. -/
theorem value_trim (p m : ℕ → ℕ) (v : ℕ) (s t : Finset ℕ)
    (sub : s ⊆ t) (closed : ∀ w, w=v ∨ w ∈ s →
      (p w ∈ t → p w ∈ s) ∧ (m w ∈ t → m w ∈ s)) :
    value p m v s = value p m v t := by
  have hp : p v ∈ s ↔ p v ∈ t := ⟨fun h => sub h, (closed v (Or.inl rfl)).1⟩
  have hm : m v ∈ s ↔ m v ∈ t := ⟨fun h => sub h, (closed v (Or.inl rfl)).2⟩
  have next (d : ℕ) (hd : d ∈ s) :
      (s.erase d) ⊆ (t.erase d) ∧
      (∀ w, w=d ∨ w∈s.erase d →
      (p w ∈ t.erase d → p w ∈ s.erase d) ∧
      (m w ∈ t.erase d → m w ∈ s.erase d)) := by
    constructor
    · intro x hx; simp only [Finset.mem_erase] at *; exact ⟨hx.1,sub hx.2⟩
    · intro w hw
      have hws : w ∈ s := by rcases hw with rfl | hw; exact hd; exact (Finset.mem_erase.mp hw).2
      have hc := closed w (Or.inr hws)
      simp only [Finset.mem_erase]
      exact ⟨fun h => ⟨h.1,hc.1 h.2⟩,fun h => ⟨h.1,hc.2 h.2⟩⟩
  conv_lhs => rw [value]
  conv_rhs => rw [value]
  split
  · rename_i hps
    rw [dif_pos (hp.mp hps)]
    have h := next (p v) hps
    rw [value_trim p m (p v) _ _ h.1 h.2]
    split
    · rename_i hms
      rw [dif_pos (hm.mp hms)]
      have h := next (m v) hms
      rw [value_trim p m (m v) _ _ h.1 h.2]
    · rename_i hms; rw [dif_neg (fun h => hms (hm.mpr h))]
  · rename_i hps
    rw [dif_neg (fun h => hps (hp.mpr h))]
    split
    · rename_i hms
      rw [dif_pos (hm.mp hms)]
      have h := next (m v) hms
      rw [value_trim p m (m v) _ _ h.1 h.2]
    · rename_i hms; rw [dif_neg (fun h => hms (hm.mpr h))]
termination_by t.card
decreasing_by all_goals apply Finset.card_erase_lt_of_mem; first | assumption | exact hp.mp (by assumption) | exact hm.mp (by assumption)

theorem flip_eq (a : ℕ) : flip a = if a=0 then 1 else 0 := by
  unfold flip mex; split <;> simp_all

theorem flip_parity (a : ℕ) : flip (a%2) = (a+1)%2 := by rw [flip_eq]; split <;> omega

end Kotzig

#print axioms Kotzig.mex_le
#print axioms Kotzig.mex_comm
#print axioms Kotzig.mex_characterization
#print axioms Kotzig.value_le
#print axioms Kotzig.value_empty
#print axioms Kotzig.value_terminal
#print axioms Kotzig.value_plus
#print axioms Kotzig.value_minus
#print axioms Kotzig.value_both
#print axioms Kotzig.value_trim
#print axioms Kotzig.flip_eq
#print axioms Kotzig.flip_parity
