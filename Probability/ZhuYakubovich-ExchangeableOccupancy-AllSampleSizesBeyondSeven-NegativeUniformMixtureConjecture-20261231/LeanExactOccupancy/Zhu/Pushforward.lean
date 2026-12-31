import Zhu.Conditional
namespace Zhu
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {A B : Type*} [Fintype A] [Fintype B] [DecidableEq B]

def pushedWeight (w : A→ℚ) (d : A→B) (b : B) : ℚ := ∑ a : A, if d a=b then w a else 0

theorem fiber_weight (n : ℕ) (w : A→ℚ) (d : A→B) (y : Fin n→B) :
    ∑ x : Fin n→A, (if d ∘ x=y then weight w x else 0) = weight (pushedWeight w d) y := by
  classical
  unfold weight pushedWeight
  rw [Fintype.prod_sum]
  apply Finset.sum_congr rfl
  intro x _
  by_cases h : d ∘ x=y
  · rw [if_pos h]
    apply Finset.prod_congr rfl
    intro i _
    have hi : d (x i)=y i := congrFun h i
    rw [if_pos hi]
  · rw [if_neg h]
    obtain ⟨i,hi⟩ := Function.ne_iff.mp h
    symm
    exact Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)

theorem push_expectation (n : ℕ) (w : A→ℚ) (d : A→B) (g : (Fin n→B)→ℚ) :
    ∑ x : Fin n→A, weight w x*g (d ∘ x) = ∑ y : Fin n→B, weight (pushedWeight w d) y*g y := by
  classical
  rw [←Finset.sum_fiberwise (Finset.univ : Finset (Fin n→A)) (fun x => d ∘ x)]
  apply Finset.sum_congr rfl
  intro y _
  have he : ∑ x ∈ (Finset.univ.filter (fun x : Fin n→A => d ∘ x=y)), weight w x * g (d ∘ x) =
      ∑ x ∈ (Finset.univ.filter (fun x : Fin n→A => d ∘ x=y)), weight w x*g y := by
    apply Finset.sum_congr rfl
    intro x hx
    rw [(Finset.mem_filter.mp hx).2]
  rw [he,←Finset.sum_mul,Finset.sum_filter,fiber_weight]

def flagProb (e : ℚ) (b : Bool) : ℚ := if b then e else 1-e

def flagWeight (e : ℚ) (b : Fin n→Bool) : ℚ := weight (flagProb e) b

def atomWeight (e : ℚ) (a : Option (Fin 3)) : ℚ := match a with | none => e | some _ => (1-e)/3

def rawWeight (e : ℚ) (a : Bool×Fin 3) : ℚ := flagProb e a.1/3

def decode (a : Bool×Fin 3) : Option (Fin 3) := if a.1 then none else some a.2

theorem push_atomWeight (e : ℚ) : pushedWeight (rawWeight e) decode = atomWeight e := by
  funext a
  cases a with
  | none =>
    unfold pushedWeight
    rw [Fintype.sum_prod_type]
    rw [show (Finset.univ : Finset Bool) = {false,true} by decide]
    simp [rawWeight,decode,flagProb,atomWeight,nsmul_eq_mul]
    ring
  | some i =>
    unfold pushedWeight
    rw [Fintype.sum_prod_type]
    rw [show (Finset.univ : Finset Bool) = {false,true} by decide]
    simp [rawWeight,decode,flagProb,atomWeight,Finset.sum_ite_eq]

theorem raw_split (e : ℚ) (n : ℕ) (g : (Fin n→Option (Fin 3))→ℚ) :
    ∑ x : Fin n→Bool×Fin 3, weight (rawWeight e) x*g (decode ∘ x) =
      ∑ b : Fin n→Bool, flagWeight e b * ((∑ x : Fin n→Fin 3, g (output b x))/3^n) := by
  let E : (Fin n→Bool) × (Fin n→Fin 3) ≃ (Fin n→Bool×Fin 3) :=
    ⟨fun p i => (p.1 i,p.2 i),fun x => (fun i => (x i).1,fun i => (x i).2),fun _=>rfl,fun _=>rfl⟩
  rw [←Fintype.sum_equiv E _ _ (fun _=>rfl),Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro b _
  have h (x : Fin n→Fin 3) : weight (rawWeight e) (E (b,x)) = flagWeight e b/3^n := by
    simp [weight,rawWeight,E,flagWeight,Finset.prod_div_distrib]
  simp_rw [h]
  rw [←Finset.mul_sum]
  have he : (∑ x : Fin n→Fin 3, g (decode ∘ E (b,x)))=∑ x : Fin n→Fin 3, g (output b x) := rfl
  rw [he]
  ring

theorem actual_stat_conditional (e : ℚ) (n : ℕ) : linearStat n (occupancyLaw (atomWeight e) n) =
    ∑ b : Fin n→Bool, flagWeight e b * conditionalStat b := by
  rw [expectation_stat,←push_atomWeight e,←push_expectation,raw_split e n (fun x => coef n (occupancy x))]
  rfl

end Zhu

#print axioms Zhu.pushedWeight
#print axioms Zhu.fiber_weight
#print axioms Zhu.push_expectation
#print axioms Zhu.flagProb
#print axioms Zhu.flagWeight
#print axioms Zhu.atomWeight
#print axioms Zhu.rawWeight
#print axioms Zhu.decode
#print axioms Zhu.push_atomWeight
#print axioms Zhu.raw_split
#print axioms Zhu.actual_stat_conditional
