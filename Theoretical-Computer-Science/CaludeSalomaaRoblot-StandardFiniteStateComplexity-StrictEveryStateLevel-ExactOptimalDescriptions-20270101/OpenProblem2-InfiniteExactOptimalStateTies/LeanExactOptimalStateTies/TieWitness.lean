import Power
import TieArithmetic
namespace CSR.Tie
open scoped BigOperators

def oneTable (a b : ℕ) : Table 0 :=
  fun _ x => (0,if x then List.replicate b true else List.replicate a false)

def twoTable (a : ℕ) : Table 1 :=
  fun i x => if i=0 then
    if x then (1,[true]) else (0,List.replicate a false)
  else if x then (1,[]) else (1,List.replicate a true)

theorem repeatWord_replicate (a m : ℕ) (b : Bool) :
    repeatWord (List.replicate a b) m = List.replicate (m*a) b := by
  induction m with
  | zero => simp [repeatWord]
  | succ m ih => rw [repeatWord,ih,←List.replicate_add,Nat.succ_mul,Nat.add_comm]

theorem emit_loop_prefix {s : ℕ} (T : Table s) (i : Fin (s+1)) (b : Bool)
    (h : (T i b).1=i) (m : ℕ) (p : List Bool) :
    emit T i (List.replicate m b++p)=repeatWord (T i b).2 m++emit T i p := by
  induction m with
  | zero => simp [repeatWord]
  | succ m ih => simp [List.replicate_succ,emit,h,ih,repeatWord,List.append_assoc]

theorem oneTable_output (a b c : ℕ) :
    emit (oneTable a b) 0 (List.replicate (2*a) false++List.replicate c true)=
      List.replicate (2*a*a) false++List.replicate (c*b) true := by
  rw [emit_loop_prefix (oneTable a b) 0 false rfl]
  have h:=emit_loop_prefix (oneTable a b) 0 true rfl c []
  simp [oneTable,emit,repeatWord_replicate] at h ⊢
  exact h

theorem oneTable_cost (a b c : ℕ) :
    cost (oneTable a b) (List.replicate (2*a) false++List.replicate c true) =
      4+4*a+2*b+c := by
  simp [cost,dictionary,destinationTotal,destinationCost,oneTable]
  ring

theorem twoTable_output (a : ℕ) :
    emit (twoTable a) 0 (List.replicate (2*a) false++true::List.replicate (2*a) false)=
      List.replicate (2*a*a) false++List.replicate (2*a*a+1) true := by
  rw [emit_loop_prefix (twoTable a) 0 false (by simp [twoTable])]
  rw [emit]
  have h:=emit_loop_prefix (twoTable a) 1 false (by simp [twoTable]) (2*a) []
  simp [twoTable,emit,repeatWord_replicate] at h ⊢
  rw [h]
  simp [←List.replicate_succ,Nat.add_comm]

theorem twoTable_cost (a : ℕ) :
    cost (twoTable a) (List.replicate (2*a) false++true::List.replicate (2*a) false)=8*a+15 := by
  simp [cost,dictionary,destinationTotal,destinationCost,twoTable,Fin.sum_univ_two]
  ring

def an (t : ℕ) : ℕ := (L t).toNat
def bn (t : ℕ) : ℕ := (divisorB t).toNat
def cn (t : ℕ) : ℕ := (divisorC t).toNat

theorem nat_divisor_witness (t : ℕ) :
    cn t*bn t=2*an t*an t+1 ∧ 2*bn t+cn t=4*an t+11 := by
  have h:=exact_divisor_witness t
  have hL:=L_ge t
  have ha : (an t:ℤ)=L t := Int.toNat_of_nonneg (by omega)
  have hb : (bn t:ℤ)=divisorB t := Int.toNat_of_nonneg (by omega)
  have hc : (cn t:ℤ)=divisorC t := Int.toNat_of_nonneg (by omega)
  constructor
  · have H : (cn t:ℤ)*(bn t:ℤ)=2*(an t:ℤ)*(an t:ℤ)+1 := by
      rw [ha,hb,hc]
      unfold M at h
      nlinarith
    exact_mod_cast H
  · have H : 2*(bn t:ℤ)+(cn t:ℤ)=4*(an t:ℤ)+11 := by
      rw [ha,hb,hc]
      exact h.2.2.2
    exact_mod_cast H

def tieWord (t : ℕ) : List Bool :=
  List.replicate (2*an t*an t) false++List.replicate (2*an t*an t+1) true

theorem actual_two_descriptions (t : ℕ) :
    (emit (oneTable (an t) (bn t)) 0 (List.replicate (2*an t) false++List.replicate (cn t) true)=tieWord t) ∧
    (emit (twoTable (an t)) 0 (List.replicate (2*an t) false++true::List.replicate (2*an t) false)=tieWord t) ∧
    (cost (oneTable (an t) (bn t)) (List.replicate (2*an t) false++List.replicate (cn t) true)=8*an t+15) ∧
    (cost (twoTable (an t)) (List.replicate (2*an t) false++true::List.replicate (2*an t) false)=8*an t+15) := by
  have h:=nat_divisor_witness t
  refine ⟨?_,twoTable_output _,?_,twoTable_cost _⟩
  · rw [oneTable_output,h.1,tieWord]
  · rw [oneTable_cost]
    omega

end CSR.Tie

#print axioms CSR.Tie.repeatWord_replicate
#print axioms CSR.Tie.emit_loop_prefix
#print axioms CSR.Tie.oneTable_output
#print axioms CSR.Tie.oneTable_cost
#print axioms CSR.Tie.twoTable_output
#print axioms CSR.Tie.twoTable_cost
#print axioms CSR.Tie.nat_divisor_witness
#print axioms CSR.Tie.actual_two_descriptions
