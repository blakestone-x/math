import TiePartition
namespace CSR.Tie
open scoped BigOperators

def stepOf {α : Type*} [DecidableEq α] (e x : α) : ℕ := if x=e then 1 else 0
def otherStep {α : Type*} [DecidableEq α] (e0 e1 x : α) : ℕ :=
  if x=e0 ∨ x=e1 then 0 else 1
def otherBits {α : Type*} [DecidableEq α] (f : α→List Bool) (e0 e1 x : α) (b : Bool) : ℕ :=
  if x=e0 ∨ x=e1 then 0 else (f x).count b

theorem step_partition {α : Type*} [DecidableEq α] (e0 e1 : α) (hne : e0≠e1) (l : List α) :
    (l.map (stepOf e0)).sum+(l.map (stepOf e1)).sum+
      (l.map (otherStep e0 e1)).sum=l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    by_cases h0 : a=e0
    · subst a
      simp [stepOf,otherStep,hne]
      omega
    · by_cases h1 : a=e1
      · subst a
        simp [stepOf,otherStep,hne.symm]
        omega
      · simp [stepOf,otherStep,h0,h1]
        omega

theorem refined_counts {α : Type*} [DecidableEq α] (f : α→List Bool) (e0 e1 : α)
    (hp0 : pure false (f e0)) (hp1 : pure true (f e1)) (hne : e0≠e1) (l : List α) :
    (l.flatMap f).count false=(f e0).length*(l.map (stepOf e0)).sum+
       (l.map (fun e=>otherBits f e0 e1 e false)).sum ∧
    (l.flatMap f).count true=(f e1).length*(l.map (stepOf e1)).sum+
       (l.map (fun e=>otherBits f e0 e1 e true)).sum := by
  have hz0 : (f e0).count true=0 := List.count_eq_zero_of_not_mem hp0.2
  have hz1 : (f e1).count false=0 := List.count_eq_zero_of_not_mem hp1.2
  have hc0:=pure_count false (f e0) hp0
  have hc1:=pure_count true (f e1) hp1
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.flatMap_cons,List.count_append,List.map_cons,List.sum_cons]
    rw [ih.1,ih.2]
    by_cases h0 : a=e0
    · subst a
      simp [stepOf,otherBits,hne,hz0,hc0,Nat.mul_add]
      omega
    · by_cases h1 : a=e1
      · subst a
        simp [stepOf,otherBits,hne.symm,hz1,hc1,Nat.mul_add]
        omega
      · simp [stepOf,otherBits,h0,h1]
        omega

theorem other_bits_bound {α : Type*} [DecidableEq α] (f : α→List Bool) (e0 e1 : α)
    (l : List α) (E : ℕ) (h : ∀ e∈l,e≠e0 → e≠e1 → (f e).length≤E) :
    (l.map (fun e=>otherBits f e0 e1 e false)).sum+
      (l.map (fun e=>otherBits f e0 e1 e true)).sum≤E*(l.map (otherStep e0 e1)).sum := by
  rw [←sum_map_add',←sum_map_mul']
  apply sum_map_le_of_mem
  intro a ha
  by_cases h0 : a=e0
  · simp [otherBits,otherStep,h0]
  · by_cases h1 : a=e1
    · simp [otherBits,otherStep,h1]
    · have hc:=counts_length (f a)
      unfold zeros ones at hc
      simp [otherBits,otherStep,h0,h1,hc,h a ha h0 h1]

theorem otherStep_zero_iff {α : Type*} [DecidableEq α] (e0 e1 : α) (l : List α) :
    (l.map (otherStep e0 e1)).sum=0 ↔ ∀ e∈l,e=e0∨e=e1 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons,List.sum_cons,Nat.add_eq_zero_iff,List.mem_cons,forall_eq_or_imp,ih]
    by_cases h : a=e0∨a=e1 <;> simp [otherStep,h]

end CSR.Tie

#print axioms CSR.Tie.step_partition
#print axioms CSR.Tie.refined_counts
#print axioms CSR.Tie.other_bits_bound
#print axioms CSR.Tie.otherStep_zero_iff
