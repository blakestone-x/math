import Base
open scoped BigOperators
namespace PebbleTwin
open PebbleBound
variable {V : Type*} [Fintype V] [DecidableEq V]
def pairs (S : Finset V) (C : Stock V) : ℕ := ∑ v∈S, C v/2
def odds (S : Finset V) (C : Stock V) : ℕ := ∑ v∈S, C v%2
def credit (o l : ℕ) : ℕ := min l ((l+o)/2)
def capacity (P O I : ℕ) : ℕ := P+credit O I
theorem credit_formula (o l : ℕ) : credit o l = min o l+(l-o)/2 := by
  unfold credit
  omega
theorem capacity_linear_iff (P O I F : ℕ) :
  F≤capacity P O I ↔ F≤P+I ∧ 2*F≤2*P+O+I := by
  unfold capacity credit
  omega
omit [Fintype V] [DecidableEq V] in theorem parity_count (S : Finset V) (C : Stock V) :
  odds S C = (S.filter (fun v => C v%2=1)).card := by
  classical
  unfold odds
  rw [Finset.card_filter]
  apply Finset.sum_congr rfl
  intro v hv
  by_cases h : C v%2=1
  · simp [h]
  · rw [if_neg h]; omega
omit [Fintype V] [DecidableEq V] in theorem stock_mass (S : Finset V) (C : Stock V) :
  ∑ v∈S,C v = 2*pairs S C+odds S C := by
  unfold pairs odds
  rw [Finset.mul_sum,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro v hv
  omega
def extIn (S : Finset V) (p : Flow V) : ℕ := ∑ v∈S, ∑ u∈(Finset.univ\S), p u v
def extOut (S : Finset V) (p : Flow V) : ℕ := ∑ u∈S, ∑ v∈(Finset.univ\S), p u v
def arr (S : Finset V) (u v : V) : ℕ := if u∉S ∧ v∈S then 1 else 0
def dep (S : Finset V) (u v : V) : ℕ := if u∈S ∧ v∉S then 1 else 0
def mark (S : Finset V) (v : V) : ℕ := if v∈S then 1 else 0
theorem extIn_add (S : Finset V) (p q : Flow V) :
  extIn S (p+q)=extIn S p+extIn S q := by simp [extIn,Pi.add_apply,Finset.sum_add_distrib]
theorem extOut_add (S : Finset V) (p q : Flow V) :
  extOut S (p+q)=extOut S p+extOut S q := by simp [extOut,Pi.add_apply,Finset.sum_add_distrib]
theorem extIn_zero (S : Finset V) : extIn S (0 : Flow V)=0 := by simp [extIn]
theorem extOut_zero (S : Finset V) : extOut S (0 : Flow V)=0 := by simp [extOut]
omit [Fintype V] in theorem mark_sum (S : Finset V) (u : V) : (∑ w∈S,unit u w)=mark S u := by
  classical
  simp [unit,mark]
omit [Fintype V] in theorem arc_mul_unit (u v x y : V) : arc u v x y=unit u x*unit v y := by
  by_cases h1 : x=u <;> by_cases h2 : y=v <;> simp [arc,unit,h1,h2]
theorem extIn_arc (S : Finset V) (u v : V) : extIn S (arc u v)=arr S u v := by
  classical
  simp only [extIn,arc_mul_unit,← Finset.sum_mul,← Finset.mul_sum,mark_sum]
  by_cases hu : u∈S <;> by_cases hv : v∈S <;> simp [mark,arr,hu,hv]
theorem extOut_arc (S : Finset V) (u v : V) : extOut S (arc u v)=dep S u v := by
  classical
  simp only [extOut,arc_mul_unit,← Finset.mul_sum,← Finset.sum_mul,mark_sum]
  by_cases hu : u∈S <;> by_cases hv : v∈S <;> simp [mark,dep,hu,hv]
omit [Fintype V] in theorem point_pair_step (C : Stock V) (u v w : V) (hne : u≠v) (hc : 2≤C u) :
  stockStep C u v w/2 + unit u w = C w/2+(unit v w)*(C v%2) := by
  by_cases h : w=u
  · subst w; simp [stockStep,unit,hne]; omega
  · by_cases hv : w=v
    · subst w; simp [stockStep,unit,h]; omega
    · simp [stockStep,unit,h,hv]
omit [Fintype V] in theorem point_odd_step (C : Stock V) (u v w : V) (hne : u≠v) (hc : 2≤C u) :
  stockStep C u v w%2 +(unit v w)*(C v%2) = C w%2+(unit v w)*(1-C v%2) := by
  by_cases h : w=u
  · subst w; simp [stockStep,unit,hne]; omega
  · by_cases hv : w=v
    · subst w; simp [stockStep,unit,h]; omega
    · simp [stockStep,unit,h,hv]
omit [Fintype V] in theorem pair_step (S : Finset V) (C : Stock V) (u v : V) (hne : u≠v) (hc : 2≤C u) :
  pairs S (stockStep C u v)+mark S u = pairs S C+mark S v*(C v%2) := by
  have H := Finset.sum_congr (rfl : S=S) (fun w hw => point_pair_step C u v w hne hc)
  simpa only [Finset.sum_add_distrib,← Finset.sum_mul,pairs,mark_sum] using H
omit [Fintype V] in theorem odd_step (S : Finset V) (C : Stock V) (u v : V) (hne : u≠v) (hc : 2≤C u) :
  odds S (stockStep C u v)+mark S v*(C v%2) = odds S C+mark S v*(1-C v%2) := by
  have H := Finset.sum_congr (rfl : S=S) (fun w hw => point_odd_step C u v w hne hc)
  simpa only [Finset.sum_add_distrib,← Finset.sum_mul,odds,mark_sum] using H
omit [Fintype V] in theorem capacity_step (S : Finset V) (C : Stock V) (u v : V) (hne : u≠v) (hc : 2≤C u) (l : ℕ) :
  capacity (pairs S (stockStep C u v)) (odds S (stockStep C u v)) l+dep S u v ≤
    capacity (pairs S C) (odds S C) (l+arr S u v) := by
  have hp := pair_step S C u v hne hc
  have ho := odd_step S C u v hne hc
  unfold capacity credit
  by_cases hu : u∈S <;> by_cases hv : v∈S <;> by_cases hpar : C v%2=1
  all_goals simp [mark,hu,hv,hpar] at hp ho
  all_goals simp [arr,dep,hu,hv]
  all_goals omega
theorem run_external_capacity (G : SimpleGraph V) (S : Finset V) {C T : Stock V} {p : Flow V}
  (H : Run G C T p) : extOut S p≤capacity (pairs S C) (odds S C) (extIn S p) := by
  induction H with
  | nil C => simp [extOut_zero]
  | cons C T u v p hadj hc tail ih =>
    rw [extOut_add,extIn_add,extOut_arc,extIn_arc]
    have H := capacity_step S C u v hadj.ne hc (extIn S p)
    rw [Nat.add_comm (extIn S p) (arr S u v)] at H
    omega
end PebbleTwin
#print axioms PebbleTwin.pairs
#print axioms PebbleTwin.odds
#print axioms PebbleTwin.credit
#print axioms PebbleTwin.capacity
#print axioms PebbleTwin.credit_formula
#print axioms PebbleTwin.capacity_linear_iff
#print axioms PebbleTwin.parity_count
#print axioms PebbleTwin.stock_mass
#print axioms PebbleTwin.extIn
#print axioms PebbleTwin.extOut
#print axioms PebbleTwin.arr
#print axioms PebbleTwin.dep
#print axioms PebbleTwin.mark
#print axioms PebbleTwin.extIn_add
#print axioms PebbleTwin.extOut_add
#print axioms PebbleTwin.extIn_zero
#print axioms PebbleTwin.extOut_zero
#print axioms PebbleTwin.mark_sum
#print axioms PebbleTwin.arc_mul_unit
#print axioms PebbleTwin.extIn_arc
#print axioms PebbleTwin.extOut_arc
#print axioms PebbleTwin.point_pair_step
#print axioms PebbleTwin.point_odd_step
#print axioms PebbleTwin.pair_step
#print axioms PebbleTwin.odd_step
#print axioms PebbleTwin.capacity_step
#print axioms PebbleTwin.run_external_capacity
