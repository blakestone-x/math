import Walk.Expectation
import Mathlib.Data.Fin.VecNotation
namespace Walk
open scoped BigOperators
noncomputable section

abbrev State (n : ℕ) := Fin (2*n+1)

def leftIndex {n : ℕ} (i : State n) : State n := ⟨i.val-1,by omega⟩
def rightIndex {n : ℕ} (i : State n) : State n := ⟨min (i.val+1) (2*n),by omega⟩
def middle (n : ℕ) : State n := ⟨n,by omega⟩

def permuted (n : ℕ) (p : State n→State n) : Model (State n) :=
  ⟨fun i=>decide (0< i.val∧i.val<2*n),
    fun i b=>if b then p (rightIndex i) else p (leftIndex i)⟩

theorem alive_iff (n : ℕ) (p : State n→State n) (i : State n) :
    (permuted n p).alive i=true ↔ 0< i.val∧i.val<2*n := by simp [permuted]

theorem alive_false_iff (n : ℕ) (p : State n→State n) (i : State n) :
    (permuted n p).alive i=false ↔ i.val=0∨i.val=2*n := by
  simp only [permuted,decide_eq_false_iff_not]
  omega

theorem permuted_dirichlet (n : ℕ) (p : State n→State n) (H : State n→ℝ)
    (he : ∀ i : State n,i.val=0∨i.val=2*n→H i=0)
    (hi : ∀ i : State n,0< i.val→i.val<2*n→H i=1+(H (p (leftIndex i))+H (p (rightIndex i)))/2) :
    Dirichlet (permuted n p) H := by
  intro i
  cases h : (permuted n p).alive i
  · have hh := (alive_false_iff n p i).mp h
    simp [aliveValue,averaging,h,he i hh]
  · have hh := (alive_iff n p i).mp h
    unfold aliveValue averaging
    rw [h,if_pos rfl,if_pos rfl]
    change H i=1+(H (p (leftIndex i))+H (p (rightIndex i)))/2
    exact hi i hh.1 hh.2

def identityValue (n : ℕ) (i : State n) : ℝ := (i.val:ℝ)*(2*(n:ℝ)-i.val)

theorem identity_dirichlet (n : ℕ) : Dirichlet (permuted n id) (identityValue n) := by
  apply permuted_dirichlet
  · intro i hi
    rcases hi with h|h
    · simp [identityValue,h]
    · unfold identityValue
      rw [h,Nat.cast_mul,Nat.cast_ofNat,sub_self,mul_zero]
  · intro i h0 h1
    unfold identityValue leftIndex rightIndex
    simp only [id_eq,Fin.val_mk]
    rw [Nat.min_eq_left (by omega)]
    push_cast [Nat.cast_sub (show 1≤ i.val by omega)]
    ring

theorem identity_nonnegative (n : ℕ) (i : State n) : 0≤ identityValue n i := by
  unfold identityValue
  have hi : i.val≤2*n := by omega
  have hr : (i.val:ℝ)≤2*(n:ℝ) := by exact_mod_cast hi
  exact mul_nonneg (Nat.cast_nonneg _) (sub_nonneg.mpr hr)

theorem identity_expectation (n : ℕ) : expectation (permuted n id) (middle n)=(n:ℝ)^2 := by
  rw [(finite_expectation_certificate _ (identity_dirichlet n) (identity_nonnegative n) _).2]
  simp [identityValue,middle]
  ring

def p3 : State 3→State 3 := fun i=>if i.val=0 then 2 else if i.val=1 then 0 else if i.val=2 then 5 else if i.val=3 then 4 else if i.val=4 then 3 else if i.val=5 then 6 else 1
def p4 : State 4→State 4 := fun i=>if i.val=0 then 0 else if i.val=1 then 1 else if i.val=2 then 7 else if i.val=3 then 6 else if i.val=4 then 2 else if i.val=5 then 4 else if i.val=6 then 3 else if i.val=7 then 5 else 8

theorem p3_bijective : Function.Bijective p3 := by decide

theorem p4_bijective : Function.Bijective p4 := by decide

theorem p4_fixes_endpoints : p4 0=0 ∧ p4 8=8 := by decide

def h3 : State 3→ℝ := fun i=>if i.val=0 then 0 else if i.val=1 then 8 else if i.val=2 then 2 else if i.val=3 then 14 else if i.val=4 then 2 else if i.val=5 then 12 else 0
def h4 : State 4→ℝ := fun i=>if i.val=0 then 0 else if i.val=1 then 11/3 else if i.val=2 then 10 else if i.val=3 then 26/3 else if i.val=4 then 49/3 else if i.val=5 then 31/3 else if i.val=6 then 43/3 else if i.val=7 then 16/3 else 0

theorem h3_nonnegative (i : State 3) : 0≤h3 i := by fin_cases i <;> norm_num [h3]

theorem h4_nonnegative (i : State 4) : 0≤h4 i := by fin_cases i <;> norm_num [h4]

theorem h3_dirichlet : Dirichlet (permuted 3 p3) h3 := by
  apply permuted_dirichlet
  · intro i hi
    fin_cases i <;> norm_num [h3] at *
  · intro i hi hi'
    fin_cases i <;> norm_num [h3,p3,leftIndex,rightIndex] at *

theorem h4_dirichlet : Dirichlet (permuted 4 p4) h4 := by
  apply permuted_dirichlet
  · intro i hi
    fin_cases i <;> norm_num [h4] at *
  · intro i hi hi'
    fin_cases i <;> norm_num [h4,p4,leftIndex,rightIndex] at *

theorem p3_absorbing_paths (i : State 3) : ∃ bs : List Bool,(permuted 3 p3).alive (run (permuted 3 p3) i bs)=false := by
  fin_cases i
  · exact ⟨[],by decide⟩
  · exact ⟨[false,false],by decide⟩
  · exact ⟨[false],by decide⟩
  · exact ⟨[false,true,false,false],by decide⟩
  · exact ⟨[true],by decide⟩
  · exact ⟨[true,false,false],by decide⟩
  · exact ⟨[],by decide⟩

theorem p4_absorbing_paths (i : State 4) : ∃ bs : List Bool,(permuted 4 p4).alive (run (permuted 4 p4) i bs)=false := by
  fin_cases i
  · exact ⟨[],by decide⟩
  · exact ⟨[false],by decide⟩
  · exact ⟨[false,false],by decide⟩
  · exact ⟨[false,true],by decide⟩
  · exact ⟨[false,true,false,false,false],by decide⟩
  · exact ⟨[false,false,false],by decide⟩
  · exact ⟨[true,false,false,false],by decide⟩
  · exact ⟨[true],by decide⟩
  · exact ⟨[],by decide⟩

theorem radius_three_counterexample :
    expectation (permuted 3 p3) (middle 3)=14 ∧
      expectation (permuted 3 id) (middle 3)<expectation (permuted 3 p3) (middle 3) := by
  have h := (finite_expectation_certificate _ h3_dirichlet h3_nonnegative (middle 3)).2
  have he : h3 (middle 3)=14 := by norm_num [h3,middle]
  rw [he] at h
  exact ⟨h,by rw [identity_expectation,h];norm_num⟩

theorem radius_four_endpoint_fixed :
    expectation (permuted 4 p4) (middle 4)=(49/3:ℝ) ∧
      expectation (permuted 4 id) (middle 4)<expectation (permuted 4 p4) (middle 4) ∧ p4 0=0 ∧ p4 8=8 := by
  have h := (finite_expectation_certificate _ h4_dirichlet h4_nonnegative (middle 4)).2
  have he : h4 (middle 4)=(49/3:ℝ) := by norm_num [h4,middle]
  rw [he] at h
  exact ⟨h,by rw [identity_expectation,h];norm_num,p4_fixes_endpoints⟩

end
end Walk

#print axioms Walk.State
#print axioms Walk.leftIndex
#print axioms Walk.rightIndex
#print axioms Walk.middle
#print axioms Walk.permuted
#print axioms Walk.alive_iff
#print axioms Walk.alive_false_iff
#print axioms Walk.permuted_dirichlet
#print axioms Walk.identityValue
#print axioms Walk.identity_dirichlet
#print axioms Walk.identity_nonnegative
#print axioms Walk.identity_expectation
#print axioms Walk.p3
#print axioms Walk.p4
#print axioms Walk.p3_bijective
#print axioms Walk.p4_bijective
#print axioms Walk.p4_fixes_endpoints
#print axioms Walk.h3
#print axioms Walk.h4
#print axioms Walk.h3_nonnegative
#print axioms Walk.h4_nonnegative
#print axioms Walk.h3_dirichlet
#print axioms Walk.h4_dirichlet
#print axioms Walk.p3_absorbing_paths
#print axioms Walk.p4_absorbing_paths
#print axioms Walk.radius_three_counterexample
#print axioms Walk.radius_four_endpoint_fixed
