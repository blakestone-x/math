import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic
open scoped BigOperators
namespace CSR

abbrev Table (s : ℕ) := Fin (s+1) → Bool → Fin (s+1) × List Bool

def emit {s : ℕ} (T : Table s) (i : Fin (s+1)) : List Bool → List Bool
  | [] => []
  | b::p => (T i b).2 ++ emit T (T i b).1 p

def repeatWord (w : List Bool) : ℕ → List Bool
  | 0 => []
  | n+1 => w ++ repeatWord w n

def dictionary {s : ℕ} (T : Table s) : ℕ :=
  ∑ i : Fin (s+1), ((T i false).2.length + (T i true).2.length)

def destinationCost {s : ℕ} (T : Table s) (i : Fin (s+1)) (b : Bool) : ℕ :=
  if (T i b).1 = i then 0 else Nat.log2 ((T i b).1.val+1) + 1

def destinationTotal {s : ℕ} (T : Table s) : ℕ :=
  ∑ i : Fin (s+1), (destinationCost T i false + destinationCost T i true)

def cost {s : ℕ} (T : Table s) (p : List Bool) : ℕ :=
  4*(s+1) + 2*dictionary T + 2*destinationTotal T + p.length

theorem repeatWord_length (w : List Bool) (a : ℕ) :
    (repeatWord w a).length = a*w.length := by
  induction a with
  | zero => simp [repeatWord]
  | succ a ih => simp [repeatWord,ih,Nat.succ_mul,Nat.add_comm]

theorem repeatWord_add (w : List Bool) (a b : ℕ) :
    repeatWord w (a+b) = repeatWord w a ++ repeatWord w b := by
  induction a with
  | zero => simp [repeatWord]
  | succ a ih => rw [Nat.succ_add,repeatWord,repeatWord,ih,List.append_assoc]

theorem repeatWord_nested (w : List Bool) (q m : ℕ) :
    repeatWord (repeatWord w q) m = repeatWord w (m*q) := by
  induction m with
  | zero => simp [repeatWord]
  | succ m ih => rw [repeatWord,ih,Nat.succ_mul,Nat.add_comm,repeatWord_add]

theorem output_le_dictionary {s : ℕ} (T : Table s) (i : Fin (s+1)) (b : Bool) :
    (T i b).2.length ≤ dictionary T := by
  have h : (T i false).2.length + (T i true).2.length ≤ dictionary T :=
    Finset.single_le_sum (fun j _ => Nat.zero_le ((T j false).2.length + (T j true).2.length))
       (Finset.mem_univ i)
  cases b <;> omega

theorem emit_length_bound {s : ℕ} (T : Table s) (p : List Bool) (i : Fin (s+1)) :
    (emit T i p).length ≤ p.length * dictionary T := by
  induction p generalizing i with
  | nil => simp [emit]
  | cons b p ih =>
    rw [emit,List.length_append,List.length_cons,Nat.succ_mul]
    have h1 := output_le_dictionary T i b
    have h2 := ih (T i b).1
    omega

theorem integer_budget_lower (A r x : ℕ) (h : 2*x*x ≤ A*r) :
    4*x ≤ 2*A+r := by
  by_contra! hbad
  have hA : 0 < A := by
    by_contra! H
    have hz : A=0 := by omega
    subst A
    have hx : 0<x := by omega
    have hp : 0<2*x*x := by positivity
    simp at h
    omega
  have hR : (2:ℝ)*(x:ℝ)*(x:ℝ) ≤ (A:ℝ)*(r:ℝ) := by exact_mod_cast h
  have hB : 2*(A:ℝ)+(r:ℝ)<4*(x:ℝ) := by exact_mod_cast hbad
  have hA' : 0 < (A:ℝ) := by exact_mod_cast hA
  have hM := mul_lt_mul_of_pos_left hB hA'
  nlinarith [sq_nonneg ((A:ℝ)-(x:ℝ))]

def target (w : List Bool) (q : ℕ) : List Bool :=
  repeatWord w (2*w.length*q^2)

theorem any_description_lower (w : List Bool) (q : ℕ) {s : ℕ} (T : Table s) (p : List Bool)
    (h : emit T 0 p = target w q) :
    4*(s+1)+4*w.length*q ≤ cost T p := by
  have H := emit_length_bound T p 0
  rw [h,target,repeatWord_length] at H
  have H' : 2*(w.length*q)*(w.length*q) ≤ dictionary T*p.length := by
    calc
      _ = (2*w.length*q^2)*w.length := by ring
      _ ≤ p.length*dictionary T := H
      _ = _ := Nat.mul_comm _ _
  have hlow := integer_budget_lower (dictionary T) p.length (w.length*q) H'
  unfold cost
  calc
    4*(s+1)+4*w.length*q = 4*(s+1)+4*(w.length*q) := by ring
    _ ≤ 4*(s+1)+(2*dictionary T+p.length) := Nat.add_le_add_left hlow _
    _ ≤ _ := by omega

def oneState (w : List Bool) (q : ℕ) : Table 0 :=
  fun _ b => (0, if b then [] else repeatWord w q)

theorem emit_oneState (w : List Bool) (q m : ℕ) (i : Fin 1) :
    emit (oneState w q) i (List.replicate m false) = repeatWord (repeatWord w q) m := by
  induction m generalizing i with
  | zero => simp [emit,repeatWord]
  | succ m ih => simp [List.replicate_succ,emit,oneState,repeatWord,ih]

def powerInput (w : List Bool) (q : ℕ) : List Bool :=
  List.replicate (2*w.length*q) false

theorem oneState_target (w : List Bool) (q : ℕ) :
    emit (oneState w q) 0 (powerInput w q) = target w q := by
  rw [powerInput,emit_oneState,repeatWord_nested,target]
  congr 1
  ring

theorem oneState_cost (w : List Bool) (q : ℕ) :
    cost (oneState w q) (powerInput w q) = 4+4*w.length*q := by
  simp [cost,dictionary,oneState,destinationTotal,destinationCost,powerInput,repeatWord_length]
  ring

def Optimal {s : ℕ} (word : List Bool) (T : Table s) (p : List Bool) : Prop :=
    emit T 0 p = word ∧
    ∀ (r : ℕ) (U : Table r) (u : List Bool), emit U 0 u = word → cost T p ≤ cost U u

theorem exact_power_optimum (w : List Bool) (q : ℕ) :
    Optimal (target w q) (oneState w q) (powerInput w q) ∧
    cost (oneState w q) (powerInput w q)=4+4*w.length*q := by
  refine ⟨⟨oneState_target w q,?_⟩,oneState_cost w q⟩
  intro r U u hu
  rw [oneState_cost]
  have hlow := any_description_lower w q U u hu
  omega

theorem every_power_optimum_one_state (w : List Bool) (q : ℕ) {s : ℕ} (T : Table s)
    (p : List Bool) (h : Optimal (target w q) T p) :
    s=0 ∧ cost T p=4+4*w.length*q := by
  have hlo := any_description_lower w q T p h.1
  have hhi := h.2 0 (oneState w q) (powerInput w q) (oneState_target w q)
  rw [oneState_cost] at hhi
  omega

end CSR

#print axioms CSR.repeatWord_length
#print axioms CSR.repeatWord_add
#print axioms CSR.repeatWord_nested
#print axioms CSR.output_le_dictionary
#print axioms CSR.emit_length_bound
#print axioms CSR.integer_budget_lower
#print axioms CSR.any_description_lower
#print axioms CSR.emit_oneState
#print axioms CSR.oneState_target
#print axioms CSR.oneState_cost
#print axioms CSR.exact_power_optimum
#print axioms CSR.every_power_optimum_one_state
