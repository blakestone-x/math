import MWS.Projective
import Mathlib.Algebra.BigOperators.Intervals
namespace MWS
noncomputable section
open Classical Finset
variable {F : Type*} [Field F] [Fintype F] {s : ℕ}
local notation "q" => Fintype.card F
theorem q_ge_two : 2≤q := by
  have hh := Fintype.card_le_of_injective (fun b : Bool=>if b then (1:F) else 0) (by intro a b h; cases a <;> cases b <;> simp_all)
  simpa using hh

def digitEquiv : F ≃ Fin q :=
  let e := Fintype.equivFin F
  e.trans (Equiv.swap (e 0) ⟨q-1,by have hh:=q_ge_two (F:=F); omega⟩)
theorem digit_zero : (digitEquiv (F:=F) 0).val=q-1 := by simp [digitEquiv]
def B : ℕ := q*(q-1)/2

theorem sum_digit : ∑ a : F,(digitEquiv a).val=B (F:=F) := by
  calc
    _ = ∑ i : Fin q,i.val := (digitEquiv (F:=F)).sum_comp Fin.val
    _ = ∑ i∈Finset.range q,i := Fin.sum_univ_eq_sum_range (fun i : ℕ=>i) q
    _ = _ := by rw [Finset.sum_range_id]; rfl

theorem B_pos : 0<B (F:=F) := by
  unfold B
  have h := q_ge_two (F:=F)
  have hh : 2≤q*(q-1) := by
    calc
      2≤q := h
      _ = q*1 := by simp
      _ ≤q*(q-1) := Nat.mul_le_mul_left _ (by omega)
  omega

def simpleC (j : Fin s) : ℕ := B (F:=F)*q^j.val
def simpleB (j : Fin s) (a : F) : ℕ := q^(j.val+1)*(digitEquiv a).val

theorem simple_average (j : Fin s) : (∑ a : F,simpleB j a)=q*simpleC (F:=F) j := by
  unfold simpleB simpleC
  rw [←Finset.mul_sum,sum_digit,pow_succ]
  ring

theorem simple_zero_reserve (j : Fin s) : simpleC (F:=F) j≤simpleB (F:=F) j 0 := by
  unfold simpleC simpleB
  rw [digit_zero,pow_succ]
  have hh : B (F:=F)≤q*(q-1) := Nat.div_le_self _ _
  calc
    _ ≤ (q*(q-1))*q^j.val := Nat.mul_le_mul_right _ hh
    _ = _ := by ring

theorem simpleDigitSum_inj : Function.Injective (fun u : Vec F s=>∑ j,simpleB j (-u j)) := by
  intro u v he
  have hsum (w : Vec F s) : (∑ j,simpleB j (-w j))=q*((finFunctionFinEquiv (fun j=>digitEquiv (-w j)) : Fin (q^s)):ℕ) := by
    unfold simpleB
    rw [finFunctionFinEquiv_apply,Finset.mul_sum]
    exact Finset.sum_congr rfl (fun j _=>by rw [pow_succ]; ring)
  change (∑ j,simpleB j (-u j))=(∑ j,simpleB j (-v j)) at he
  rw [hsum u,hsum v] at he
  have hq : 0<q := Fintype.card_pos
  have he' : finFunctionFinEquiv (fun j=>digitEquiv (-u j))=finFunctionFinEquiv (fun j=>digitEquiv (-v j)) := by
    apply Fin.ext; exact Nat.eq_of_mul_eq_mul_left hq he
  have h := finFunctionFinEquiv.injective he'
  funext j
  have hh := digitEquiv.injective (congrFun h j)
  exact neg_injective hh

theorem simple_digits_div (u : Vec F s) : q∣∑ j,simpleB j (-u j) := by
  apply Finset.dvd_sum
  intro j _
  unfold simpleB
  rw [pow_succ]
  exact dvd_mul_of_dvd_left (dvd_mul_left q _) _
/-- Choose reserve anchor, residue 1 compensation, without subtracting in the field. -/
def correction (x r : ℕ) : ℕ := (r+q-x%q)%q

theorem correction_lt (x r : ℕ) : correction (F:=F) x r<q := Nat.mod_lt _ Fintype.card_pos

theorem correction_mod (x r : ℕ) (hr : r<q) : (x+correction (F:=F) x r)%q=r := by
  unfold correction
  have hm := Nat.mod_lt x (Fintype.card_pos : 0<q)
  have he : x%q+(r+q-x%q)=r+q := by omega
  calc
    _ = (x%q+(r+q-x%q)%q)%q := by rw [Nat.add_mod x,Nat.mod_mod]
    _ = (x%q+(r+q-x%q))%q := by rw [Nat.add_mod (x%q) (r+q-x%q),Nat.mod_mod]
    _ = _ := by rw [he,Nat.add_mod_right,Nat.mod_eq_of_lt hr]

def Lsimple (c : Mult F s) : ℕ :=
  B (F:=F)*q^s+correction (F:=F) ((q-1)*len (remove c (simpleC (F:=F)))) 1

theorem Lsimple_lower (c : Mult F s) : B (F:=F)*q^s≤Lsimple c := Nat.le_add_right _ _
theorem Lsimple_upper (c : Mult F s) : Lsimple c≤B (F:=F)*q^s+q-1 := by
  unfold Lsimple
  have hh := correction_lt (F:=F) ((q-1)*len (remove c (simpleC (F:=F)))) 1
  omega

theorem simple_residue (c : Mult F s) (hs : 0<s) (u : Vec F s) :
    wt (extend c (simpleC (F:=F)) simpleB (Lsimple c)) (Fin.snoc u 1)%q=1 := by
  have he := extend_new_weight c (simpleC (F:=F)) simpleB (Lsimple c) simple_average u
  have hdiv := simple_digits_div u
  obtain ⟨k,hk⟩ := hdiv
  rw [hk] at he
  have hqpow : q∣B (F:=F)*q^s := by exact dvd_mul_of_dvd_right (dvd_pow_self q hs.ne') _
  obtain ⟨j,hj⟩ := hqpow
  unfold Lsimple at he
  rw [hj] at he
  have hmod := congrArg (fun x : ℕ=>x%q) he
  simp only [Nat.add_mod,Nat.mul_mod_right,Nat.mod_mod,add_zero,zero_add] at hmod
  have hm := correction_mod (F:=F) ((q-1)*len (remove c (simpleC (F:=F)))) 1 (by have hh:=q_ge_two (F:=F); omega)
  rw [Nat.add_mod] at hm
  unfold Lsimple
  rw [hj]
  simpa only [Nat.mod_mod] using hmod.trans (by simpa only [Nat.mod_mod] using hm)
end
end MWS

#print axioms MWS.q_ge_two
#print axioms MWS.digitEquiv
#print axioms MWS.digit_zero
#print axioms MWS.B
#print axioms MWS.sum_digit
#print axioms MWS.B_pos
#print axioms MWS.simpleC
#print axioms MWS.simpleB
#print axioms MWS.simple_average
#print axioms MWS.simple_zero_reserve
#print axioms MWS.simpleDigitSum_inj
#print axioms MWS.simple_digits_div
#print axioms MWS.correction
#print axioms MWS.correction_lt
#print axioms MWS.correction_mod
#print axioms MWS.Lsimple
#print axioms MWS.Lsimple_lower
#print axioms MWS.Lsimple_upper
#print axioms MWS.simple_residue
