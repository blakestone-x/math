import Dickson.GlobalLarge
namespace Dickson
set_option linter.unusedSectionVars false
variable {F : Type*} [Field F] [Fintype F]

def state (a k x : F) : ℕ → F×F
| 0 => (2-k,x)
| n+1 => let s := state a k x n; (s.2,x*s.2-a*s.1)

theorem state_eq (a k x : F) (n : ℕ) : state a k x n=(D a k x n,D a k x (n+1)) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [state,ih]; rfl

theorem period_state (a k x : F) (t : ℕ) : Period a k x t ↔ state a k x t=state a k x 0 := by
  constructor
  · intro h
    rw [state_eq,state_eq,Prod.mk.injEq]
    exact ⟨by simpa using h 0,by rw [Nat.add_comm t 1]; exact h 1⟩
  · intro h n
    have he (n : ℕ) : state a k x (n+t)=state a k x n := by
      induction n with
      | zero => simpa using h
      | succ n ih => rw [show n+1+t=n+t+1 by omega,state,state,ih]
    exact congrArg Prod.fst ((state_eq a k x (n+t)).symm ▸ (state_eq a k x n).symm ▸ he n)

def checkPeriod (a k : F) (t : ℕ) : Prop := ∀ x : F,state a k x t=state a k x 0

instance [DecidableEq F] (a k : F) (t : ℕ) : Decidable (checkPeriod a k t) :=
  inferInstanceAs (Decidable (∀ x : F,state a k x t=state a k x 0))

theorem checkPeriod_iff (a k : F) (t : ℕ) : checkPeriod a k t ↔ GlobalPeriod a k t := by
  unfold checkPeriod GlobalPeriod
  simp only [period_state]

theorem period_mul (a k x : F) (T : ℕ) (hT : Period a k x T) (n q : ℕ) :
    D a k x (n+q*T)=D a k x n := by
  induction q with
  | zero => simp
  | succ q ih => rw [Nat.succ_mul,←Nat.add_assoc,hT,ih]

theorem period_mod_iff (a k : F) (T t : ℕ) (hT : GlobalPeriod a k T) :
    GlobalPeriod a k t ↔ GlobalPeriod a k (t%T) := by
  have he (x : F) (n : ℕ) : D a k x (n+t)=D a k x (n+t%T) := by
    have h := Nat.mod_add_div t T
    have heq : n+t=(n+t%T)+(t/T)*T := by rw [mul_comm (t/T) T]; omega
    rw [heq,period_mul a k x T (hT x)]
  unfold GlobalPeriod Period
  simp only [he]

theorem period_iff_dvd_of_min (a k : F) (T : ℕ) (hT : 0<T)
    (hp : checkPeriod a k T) (hmin : ∀ t,0<t → t<T → ¬checkPeriod a k t) (t : ℕ) :
    GlobalPeriod a k t ↔ T∣t := by
  rw [period_mod_iff a k T t ((checkPeriod_iff a k T).mp hp),Nat.dvd_iff_mod_eq_zero]
  constructor
  · intro h
    by_contra! hne
    exact hmin _ (by omega) (Nat.mod_lt _ hT) ((checkPeriod_iff _ _ _).mpr h)
  · intro h x n
    rw [h,Nat.add_zero]

local instance : Fact (Nat.Prime 5) := ⟨by decide⟩
def small2 (_a k : ZMod 2) : ℕ := if k=0 then 3 else 6
def small3 (a k : ZMod 3) : ℕ := if a=1 then (if k=2 then 6 else if k=0 then 4 else 12) else 8
def small5 (a k : ZMod 5) : ℕ := if a=1 ∧ k=2 then 30 else
  if a=1 ∨ a=4 then (if k=0 then 12 else 60) else 24

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small2_certificate : ∀ a k : ZMod 2,a≠0 →
    checkPeriod a k (small2 a k) ∧ ∀ t : Fin 7,0<t.val → t.val<small2 a k → ¬checkPeriod a k t.val := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small3_certificate : ∀ a k : ZMod 3,a≠0 →
    checkPeriod a k (small3 a k) ∧ ∀ t : Fin 13,0<t.val → t.val<small3 a k → ¬checkPeriod a k t.val := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small5_certificate : ∀ a k : ZMod 5,a≠0 →
    checkPeriod a k (small5 a k) ∧ ∀ t : Fin 61,0<t.val → t.val<small5 a k → ¬checkPeriod a k t.val := by decide

theorem source_small2 (a k : ZMod 2) (ha : a≠0) (t : ℕ) :
    GlobalPeriod a k t ↔ small2 a k∣t := by
  have hB : small2 a k≤6 := by unfold small2; split <;> omega
  have hP : 0<small2 a k := by unfold small2; split <;> omega
  obtain ⟨hp,hm⟩ := small2_certificate a k ha
  exact period_iff_dvd_of_min a k _ hP hp (fun t h1 h2 => hm ⟨t,by omega⟩ h1 h2) t

theorem source_small3 (a k : ZMod 3) (ha : a≠0) (t : ℕ) :
    GlobalPeriod a k t ↔ small3 a k∣t := by
  have hB : small3 a k≤12 := by unfold small3; split <;> (try split) <;> (try split) <;> omega
  have hP : 0<small3 a k := by unfold small3; split <;> (try split) <;> (try split) <;> omega
  obtain ⟨hp,hm⟩ := small3_certificate a k ha
  exact period_iff_dvd_of_min a k _ hP hp (fun t h1 h2 => hm ⟨t,by omega⟩ h1 h2) t

theorem source_small5 (a k : ZMod 5) (ha : a≠0) (t : ℕ) :
    GlobalPeriod a k t ↔ small5 a k∣t := by
  have hB : small5 a k≤60 := by unfold small5; split <;> (try split) <;> (try split) <;> omega
  have hP : 0<small5 a k := by unfold small5; split <;> (try split) <;> (try split) <;> omega
  obtain ⟨hp,hm⟩ := small5_certificate a k ha
  exact period_iff_dvd_of_min a k _ hP hp (fun t h1 h2 => hm ⟨t,by omega⟩ h1 h2) t


#print axioms Dickson.state_eq
#print axioms Dickson.period_state
#print axioms Dickson.checkPeriod_iff
#print axioms Dickson.period_mul
#print axioms Dickson.period_mod_iff
#print axioms Dickson.period_iff_dvd_of_min
#print axioms Dickson.small2_certificate
#print axioms Dickson.small3_certificate
#print axioms Dickson.small5_certificate
#print axioms Dickson.source_small2
#print axioms Dickson.source_small3
#print axioms Dickson.source_small5

end Dickson
