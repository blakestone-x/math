import Kotzig.Circle
namespace Kotzig

def sTab (n : ℕ) := if n%5=2 ∨ n%5=3 then 1 else 0

theorem s_formula (n : ℕ) (hn:11≤n) : S n 1=sTab n := by
  rw [s_step n 1 (by omega) (by omega),s_step n 2 (by omega) (by omega),
      s_step n 3 (by omega) (by omega),s_step n 4 (by omega) (by omega)]
  have h1 : (n-2*1-1)%5=(n%5+2)%5 := by omega
  have h2 : (n-2*2-1)%5=n%5 := by omega
  have h3 : (n-2*3-1)%5=(n%5+3)%5 := by omega
  have h4 : (n-2*4-1)%5=(n%5+1)%5 := by omega
  have hr : n%5=0 ∨ n%5=1 ∨ n%5=2 ∨ n%5=3 ∨ n%5=4 := by omega
  have hv : S n (4+1)=0 ∨ S n (4+1)=1 ∨ S n (4+1)=2 := by
    have := s_le n (4+1); omega
  rcases hr with hr|hr|hr|hr|hr <;> rcases hv with hv|hv|hv <;>
    simp [sTab,tabA,flip,mex,h1,h2,h3,h4,hr,hv]

def grundyTable (n : ℕ) := [1,1,2,0,1,2,1,0,0,2][n%10]!

theorem main_large (n:ℕ) (hn:11≤n) : initial n=grundyTable n := by
  rw [starting_formula n (by omega),t_formula n (by omega),s_formula n hn]
  have hr : n%10=0 ∨ n%10=1 ∨ n%10=2 ∨ n%10=3 ∨ n%10=4 ∨
    n%10=5 ∨ n%10=6 ∨ n%10=7 ∨ n%10=8 ∨ n%10=9 := by omega
  have h1 : (n-3)%2=(n%10+1)%2 := by omega
  have h2 : (n-4)%5=(n%10+1)%5 := by omega
  have h3 : n%5=(n%10)%5 := by omega
  have hne : n-4≠1 := by omega
  rcases hr with hr|hr|hr|hr|hr|hr|hr|hr|hr|hr <;>
    simp [grundyTable,sTab,tabB,flip,mex,h1,h2,h3,hr,hne]

/-- Primitive recursive evaluator with a certified sufficient fuel bound. -/
def fuelValue (p m : ℕ → ℕ) : ℕ → ℕ → Finset ℕ → ℕ
  | 0, _, _ => 0
  | k+1, v, s =>
    mex (if p v∈s then some (fuelValue p m k (p v) (s.erase (p v))) else none)
        (if m v∈s then some (fuelValue p m k (m v) (s.erase (m v))) else none)

theorem value_eq_fuel (p m : ℕ → ℕ) (k v : ℕ) (s:Finset ℕ) (hk:s.card≤k) :
    value p m v s=fuelValue p m k v s := by
  induction k generalizing v s with
  | zero =>
    have he:s=∅ := Finset.card_eq_zero.mp (by omega)
    subst s
    rw [value_empty]; rfl
  | succ k ih =>
    rw [value,fuelValue]
    by_cases hp:p v∈s <;> by_cases hm:m v∈s
    all_goals simp [hp,hm]
    all_goals first | rw [ih _ _ (by have := Finset.card_erase_lt_of_mem hp; omega),
                          ih _ _ (by have := Finset.card_erase_lt_of_mem hm; omega)]
                    | rw [ih _ _ (by have := Finset.card_erase_lt_of_mem hp; omega)]
                    | rw [ih _ _ (by have := Finset.card_erase_lt_of_mem hm; omega)]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem main_small (n : ℕ) (hn:3≤n) (hn':n<11) : initial n=grundyTable n := by
  unfold initial circ
  have hcard : ((Finset.range n).erase 0).card≤10 := by
    have h := Finset.card_erase_le (s:=Finset.range n) (a:=0)
    rw [Finset.card_range] at h; omega
  rw [value_eq_fuel _ _ 10 _ _ hcard]
  interval_cases n <;> decide

theorem source_period_ten (n:ℕ) (hn:3≤n) : initial n=grundyTable n := by
  by_cases h:11≤n
  · exact main_large n h
  · exact main_small n hn (by omega)

theorem source_zero_iff (n:ℕ) (hn:3≤n) :
    initial n=0 ↔ n%10=3 ∨ n%10=7 ∨ n%10=8 := by
  rw [source_period_ten n hn]
  have hr : n%10=0 ∨ n%10=1 ∨ n%10=2 ∨ n%10=3 ∨ n%10=4 ∨
    n%10=5 ∨ n%10=6 ∨ n%10=7 ∨ n%10=8 ∨ n%10=9 := by omega
  rcases hr with hr|hr|hr|hr|hr|hr|hr|hr|hr|hr <;> simp [grundyTable,hr]

set_option linter.unusedVariables false in
/-- Normal-play winning strategy, recursively over all legal successor moves. -/
def winning (p m : ℕ → ℕ) (v : ℕ) (s : Finset ℕ) : Prop :=
  (∃ h : p v∈s, ¬ winning p m (p v) (s.erase (p v))) ∨
  (∃ h : m v∈s, ¬ winning p m (m v) (s.erase (m v)))
termination_by s.card
decreasing_by all_goals exact Finset.card_erase_lt_of_mem (by assumption)

theorem winning_iff (p m : ℕ → ℕ) (v : ℕ) (s : Finset ℕ) :
    winning p m v s ↔ value p m v s ≠ 0 := by
  rw [winning,value]
  by_cases hp:p v∈s <;> by_cases hm:m v∈s
  · rw [dif_pos hp,dif_pos hm]
    have a := winning_iff p m (p v) (s.erase (p v))
    have b := winning_iff p m (m v) (s.erase (m v))
    by_cases h1 : value p m (p v) (s.erase (p v))=0 <;>
      by_cases h2 : value p m (m v) (s.erase (m v))=0 <;>
      simp [hp,hm,a,b,mex,h1,h2] <;> split <;> simp
  · have a := winning_iff p m (p v) (s.erase (p v))
    by_cases h1 : value p m (p v) (s.erase (p v))=0 <;>
      simp [hp,hm,a,mex,h1]
  · have b := winning_iff p m (m v) (s.erase (m v))
    by_cases h2 : value p m (m v) (s.erase (m v))=0 <;>
      simp [hp,hm,b,mex,h2]
  · simp [hp,hm,mex]
termination_by s.card
decreasing_by all_goals apply Finset.card_erase_lt_of_mem; assumption

theorem source_second_player_wins_iff (n:ℕ) (hn:3≤n) :
    ¬ winning (plus n) (minus n) 0 ((Finset.range n).erase 0) ↔
    n%10=3 ∨ n%10=7 ∨ n%10=8 := by
  rw [winning_iff,not_not]
  exact source_zero_iff n hn

end Kotzig

#print axioms Kotzig.s_formula
#print axioms Kotzig.main_large
#print axioms Kotzig.value_eq_fuel
#print axioms Kotzig.main_small
#print axioms Kotzig.source_period_ten
#print axioms Kotzig.source_zero_iff
#print axioms Kotzig.winning_iff
#print axioms Kotzig.source_second_player_wins_iff
