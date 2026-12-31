import Zhu.Stirling
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
namespace Zhu
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {A : Type*} [Fintype A] [DecidableEq A]

def labels (x : Fin n→A) : Finset A := Finset.univ.image x

def occupancy (x : Fin n→A) : ℕ := (labels x).card

def count (A : Type*) [Fintype A] [DecidableEq A] (n r : ℕ) : ℕ := ∑ x : Fin n→A, if occupancy x=r then 1 else 0

theorem labels_cons (a : A) (x : Fin n→A) : labels (Fin.cons a x)=insert a (labels x) := by
  ext y
  simp only [labels,Finset.mem_image,Finset.mem_univ,true_and,Finset.mem_insert]
  constructor
  · rintro ⟨k,rfl⟩
    refine Fin.cases ?_ (fun i => ?_) k
    · simp
    · exact Or.inr ⟨i,by simp⟩
  · rintro (rfl|⟨i,rfl⟩)
    · exact ⟨0,Fin.cons_zero _ _⟩
    · exact ⟨i.succ,Fin.cons_succ _ _ _⟩

theorem occupancy_cons (a : A) (x : Fin n→A) : occupancy (Fin.cons a x) = if a∈labels x then occupancy x else occupancy x+1 := by
  unfold occupancy
  rw [labels_cons]
  split
  · rw [Finset.insert_eq_of_mem ‹_›]
  · rw [Finset.card_insert_of_notMem ‹_›]

theorem head_count (x : Fin n→A) (r : ℕ) :
    (∑ a : A, if occupancy (Fin.cons a x)=r+1 then 1 else 0) =
      (r+1)*(if occupancy x=r+1 then 1 else 0)+(Fintype.card A-r)*(if occupancy x=r then 1 else 0) := by
  classical
  simp_rw [occupancy_cons]
  have he (a : A) : (if (if a∈labels x then occupancy x else occupancy x+1)=r+1 then (1:ℕ) else 0) =
      if a∈labels x then (if occupancy x=r+1 then 1 else 0) else (if occupancy x=r then 1 else 0) := by split <;> simp_all
  simp_rw [he]
  rw [Finset.sum_ite,Finset.sum_const,Finset.sum_const,nsmul_eq_mul,nsmul_eq_mul]
  have h₁ : (Finset.univ.filter fun a => a∈labels x) = labels x := by ext a; simp
  have h₂ : (Finset.univ.filter fun a => a∉labels x) = (labels x)ᶜ := by ext a; simp
  rw [h₁,h₂,Finset.card_compl]
  change occupancy x*(if occupancy x=r+1 then 1 else 0)+(Fintype.card A-occupancy x)*(if occupancy x=r then 1 else 0) = _
  by_cases h : occupancy x=r+1 <;> by_cases h' : occupancy x=r <;> simp_all

theorem count_step (n r : ℕ) : count A (n+1) (r+1) = (r+1)*count A n (r+1)+(Fintype.card A-r)*count A n r := by
  classical
  unfold count
  let E := Fin.consEquiv (fun _ : Fin (n+1) => A)
  rw [←Fintype.sum_equiv E _ _ (fun _ => rfl),Fintype.sum_prod_type,Finset.sum_comm]
  have hE (a : A) (x : Fin n→A) : E (a,x)=Fin.cons a x := rfl
  simp_rw [hE,head_count,Finset.sum_add_distrib,←Finset.mul_sum]

theorem occupancy_zero (x : Fin (n+1)→A) : occupancy x≠0 := by
  intro h
  have hx : x 0∈labels x := Finset.mem_image.mpr ⟨0,Finset.mem_univ _,rfl⟩
  have H := Finset.card_pos.mpr ⟨x 0,hx⟩
  exact (Nat.ne_of_gt H) h

theorem count_formula (n r : ℕ) : count A n r = S n r * (Fintype.card A).descFactorial r := by
  induction n generalizing r with
  | zero =>
    cases r with
    | zero => simp [count,occupancy,labels,S]
    | succ r => simp [count,occupancy,labels,S]
  | succ n ih =>
    cases r with
    | zero => simp [count,occupancy_zero,S_succ_zero]
    | succ r => rw [count_step,ih,ih,S_step,Nat.add_mul,Nat.descFactorial_succ]; ring

end Zhu

#print axioms Zhu.labels
#print axioms Zhu.occupancy
#print axioms Zhu.count
#print axioms Zhu.labels_cons
#print axioms Zhu.occupancy_cons
#print axioms Zhu.head_count
#print axioms Zhu.count_step
#print axioms Zhu.occupancy_zero
#print axioms Zhu.count_formula
