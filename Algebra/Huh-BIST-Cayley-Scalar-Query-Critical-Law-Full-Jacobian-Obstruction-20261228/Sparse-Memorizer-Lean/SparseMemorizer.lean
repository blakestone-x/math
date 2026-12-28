import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

namespace SparseMemorizer
open Matrix Finset
open scoped BigOperators
noncomputable section
variable {Q : Type} [Fintype Q] [DecidableEq Q]

def N : ℝ := Fintype.card Q

def unit (i j : Q) : Matrix Q Q ℝ := fun a b => if a=i ∧ b=j then 1 else 0

def A (op : Q → Q → Q) (S : Finset (Q×Q)) (t : ℝ) (a : Q) : Matrix Q Q ℝ :=
  fun i j => if (a,j)∈S ∧ i=op a j then (Fintype.card Q : ℝ)/t^2 else 0

def B (o : Q) (t : ℝ) (b : Q) : Matrix Q Q ℝ := t • unit b o

def C (o : Q) (t : ℝ) (c : Q) : Matrix Q Q ℝ := t • unit o c

def tensor (A B C : Q → Matrix Q Q ℝ) (a b c : Q) : ℝ :=
  Matrix.trace (A a * B b * C c) / Fintype.card Q

def normSq (M : Matrix Q Q ℝ) : ℝ :=
  (∑ i, ∑ j, (M i j)^2) / Fintype.card Q

def objective (A B C : Q → Matrix Q Q ℝ) : ℝ :=
  (∑ a, ∑ b, normSq (A a * B b)) +
  (∑ b, ∑ c, normSq (B b * C c)) +
  (∑ c, ∑ a, normSq (C c * A a))

theorem mul_unit_right (M : Matrix Q Q ℝ) (b o i j : Q) :
    (M * unit b o) i j = if j=o then M i b else 0 := by
  classical
  by_cases hj : j=o
  · subst j
    simp [Matrix.mul_apply,unit,mul_ite]
  · simp [Matrix.mul_apply,unit,hj]

theorem mul_unit_left (M : Matrix Q Q ℝ) (o c i j : Q) :
    (unit o c * M) i j = if i=o then M c j else 0 := by
  classical
  by_cases hi : i=o
  · subst i
    simp [Matrix.mul_apply,unit,ite_mul]
  · simp [Matrix.mul_apply,unit,hi]

theorem AB_apply (op : Q→Q→Q) (S : Finset (Q×Q)) (o a b i j : Q)
    {t : ℝ} (ht : t≠0) :
    (A op S t a * B o t b) i j =
      if (a,b)∈S ∧ i=op a b ∧ j=o then (Fintype.card Q : ℝ)/t else 0 := by
  rw [B,Matrix.mul_smul,Matrix.smul_apply,mul_unit_right]
  simp only [A,smul_eq_mul]
  split_ifs <;> simp_all
  all_goals field_simp

theorem BC_apply (o b c i j : Q) (t : ℝ) :
    (B o t b * C o t c) i j = if i=b ∧ j=c then t^2 else 0 := by
  rw [B,C,Matrix.smul_mul,Matrix.mul_smul,Matrix.smul_apply,Matrix.smul_apply,mul_unit_right]
  simp only [unit,smul_eq_mul]
  split_ifs <;> simp_all
  all_goals ring

theorem CA_apply (op : Q→Q→Q) (S : Finset (Q×Q)) (o c a i j : Q)
    {t : ℝ} (ht : t≠0) :
    (C o t c * A op S t a) i j =
      if i=o ∧ (a,j)∈S ∧ c=op a j then (Fintype.card Q : ℝ)/t else 0 := by
  rw [C,Matrix.smul_mul,Matrix.smul_apply,mul_unit_left]
  simp only [A,smul_eq_mul]
  split_ifs <;> simp_all
  all_goals field_simp

theorem ABC_apply (op : Q→Q→Q) (S : Finset (Q×Q)) (o a b c i j : Q)
    {t : ℝ} (ht : t≠0) :
    (A op S t a * B o t b * C o t c) i j =
      if (a,b)∈S ∧ i=op a b ∧ j=c then (Fintype.card Q : ℝ) else 0 := by
  rw [C,Matrix.mul_smul,Matrix.smul_apply,mul_unit_right,AB_apply op S o a b i o ht]
  simp only [smul_eq_mul,and_true]
  split_ifs <;> simp_all
  all_goals field_simp

theorem tensor_exact (op : Q→Q→Q) (S : Finset (Q×Q)) (o a b c : Q)
    {t : ℝ} (ht : t≠0) :
    tensor (A op S t) (B o t) (C o t) a b c =
      if (a,b)∈S ∧ op a b=c then 1 else 0 := by
  haveI : Nonempty Q := ⟨o⟩
  have hn : (Fintype.card Q : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  unfold tensor Matrix.trace Matrix.diag
  simp only [ABC_apply op S o a b c _ _ ht]
  by_cases h : (a,b)∈S ∧ op a b=c
  · rw [if_pos h]
    simp [h.1,h.2,hn]
  · rw [if_neg h]
    have he (i : Q) : ¬ ((a,b)∈S ∧ i=op a b ∧ i=c) := by
      rintro ⟨hs,hi,hc⟩
      exact h ⟨hs,hi.symm.trans hc⟩
    simp [he]

theorem AB_norm (op : Q→Q→Q) (S : Finset (Q×Q)) (o a b : Q)
    {t : ℝ} (ht : t≠0) :
    normSq (A op S t a * B o t b) =
      if (a,b)∈S then (Fintype.card Q : ℝ)/t^2 else 0 := by
  haveI : Nonempty Q := ⟨o⟩
  have hn : (Fintype.card Q : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  unfold normSq
  simp only [AB_apply op S o a b _ _ ht]
  by_cases h : (a,b)∈S
  · simp only [h,true_and,if_true]
    have he (i j : Q) : (if i=op a b ∧ j=o then (Fintype.card Q : ℝ)/t else 0)^2 =
        if i=op a b then if j=o then ((Fintype.card Q : ℝ)/t)^2 else 0 else 0 := by
      split_ifs <;> simp_all
    simp only [he]
    simp
    field_simp
  · simp [h]

theorem BC_norm (o b c : Q) (t : ℝ) :
    normSq (B o t b * C o t c) = t^4/(Fintype.card Q : ℝ) := by
  unfold normSq
  simp only [BC_apply]
  have he (i j : Q) : (if i=b ∧ j=c then t^2 else 0)^2 =
      if i=b then if j=c then t^4 else 0 else 0 := by
    split_ifs <;> simp_all
    all_goals ring
  simp [he]

theorem CA_norm (op : Q→Q→Q) (S : Finset (Q×Q)) (o c a : Q)
    {t : ℝ} (ht : t≠0) :
    normSq (C o t c * A op S t a) =
      (∑ j : Q, if (a,j)∈S ∧ c=op a j then (Fintype.card Q : ℝ)/t^2 else 0) := by
  haveI : Nonempty Q := ⟨o⟩
  have hn : (Fintype.card Q : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  unfold normSq
  simp only [CA_apply op S o c a _ _ ht]
  have he (i j : Q) : (if i=o ∧ (a,j)∈S ∧ c=op a j then (Fintype.card Q : ℝ)/t else 0)^2 =
      if i=o then if (a,j)∈S ∧ c=op a j then ((Fintype.card Q : ℝ)/t)^2 else 0 else 0 := by
    split_ifs <;> simp_all
  simp only [he]
  have hf (i : Q) : (∑ j : Q, if i=o then if (a,j)∈S ∧ c=op a j then ((Fintype.card Q : ℝ)/t)^2 else 0 else 0) =
      if i=o then ∑ j : Q, if (a,j)∈S ∧ c=op a j then ((Fintype.card Q : ℝ)/t)^2 else 0 else 0 := by
    split_ifs <;> simp_all
  simp only [hf,sum_ite_eq',mem_univ,if_true]
  rw [sum_div]
  apply sum_congr rfl
  intro j _
  split_ifs <;> simp_all
  all_goals field_simp

theorem indicator_sum_cells (S : Finset (Q×Q)) (z : ℝ) :
    ∑ a : Q, ∑ b : Q, (if (a,b)∈S then z else 0) = S.card*z := by
  rw [← Fintype.sum_prod_type (fun x : Q×Q => if x∈S then z else 0)]
  calc
    _ = ∑ x ∈ S,z := by rw [← sum_filter]; simp
    _ = _ := by simp [nsmul_eq_mul]

theorem AB_total (op : Q→Q→Q) (S : Finset (Q×Q)) (o : Q) {t : ℝ} (ht : t≠0) :
    ∑ a : Q, ∑ b : Q, normSq (A op S t a * B o t b) =
    S.card*(Fintype.card Q : ℝ)/t^2 := by
  simp only [AB_norm op S o _ _ ht,indicator_sum_cells]
  ring

theorem BC_total (o : Q) (t : ℝ) :
    ∑ b : Q, ∑ c : Q, normSq (B o t b * C o t c) =
    (Fintype.card Q : ℝ)*t^4 := by
  haveI : Nonempty Q := ⟨o⟩
  have hn : (Fintype.card Q : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp [BC_norm,nsmul_eq_mul]
  field_simp

theorem CA_total (op : Q→Q→Q) (S : Finset (Q×Q)) (o : Q) {t : ℝ} (ht : t≠0) :
    ∑ c : Q, ∑ a : Q, normSq (C o t c * A op S t a) =
    S.card*(Fintype.card Q : ℝ)/t^2 := by
  simp only [CA_norm op S o _ _ ht]
  rw [sum_comm]
  calc
    _ = ∑ a : Q, ∑ j : Q, ∑ c : Q, if (a,j)∈S ∧ c=op a j then (Fintype.card Q : ℝ)/t^2 else 0 := by
      apply sum_congr rfl
      intro a _
      rw [sum_comm]
    _ = _ := by
      have he (a j : Q) : (∑ c : Q, if (a,j)∈S ∧ c=op a j then (Fintype.card Q : ℝ)/t^2 else 0) =
        if (a,j)∈S then (Fintype.card Q : ℝ)/t^2 else 0 := by
        by_cases h : (a,j)∈S <;> simp [h]
      simp only [he,indicator_sum_cells]
      ring

theorem objective_exact (op : Q→Q→Q) (S : Finset (Q×Q)) (o : Q) {t : ℝ} (ht : t≠0) :
    objective (A op S t) (B o t) (C o t) =
      (Fintype.card Q : ℝ)*(t^4+2*(S.card : ℝ)/t^2) := by
  rw [objective,AB_total op S o ht,BC_total,CA_total op S o ht]
  ring

def Latin (op : Q→Q→Q) : Prop :=
  (∀ a, Function.Bijective (op a)) ∧ (∀ b, Function.Bijective (fun a => op a b))

def ExactObserved (op : Q→Q→Q) (S : Finset (Q×Q)) (X Y Z : Q → Matrix Q Q ℝ) : Prop :=
  ∀ a b, (a,b)∈S → ∀ c, tensor X Y Z a b c = if op a b=c then 1 else 0

def ExactFull (op : Q→Q→Q) (X Y Z : Q→Matrix Q Q ℝ) : Prop :=
  ∀ a b c, tensor X Y Z a b c = if op a b=c then 1 else 0

theorem observed_exact (op : Q→Q→Q) (S : Finset (Q×Q)) (o : Q) {t : ℝ} (ht : t≠0) :
    ExactObserved op S (A op S t) (B o t) (C o t) := by
  intro a b h c
  simp [tensor_exact op S o a b c ht,h]

def TraceAMGM (Q : Type) [Fintype Q] : Prop :=
  ∀ (X Y Z : Matrix Q Q ℝ),
    Matrix.trace (X*Y*Z)/(Fintype.card Q : ℝ)=1 →
    3≤normSq (X*Y)+normSq (Y*Z)+normSq (Z*X)

omit [DecidableEq Q] in
theorem latin_objective_sum (op : Q→Q→Q) (hL : Latin op)
    (X Y Z : Q→Matrix Q Q ℝ) :
    ∑ a : Q, ∑ b : Q, (normSq (X a*Y b)+normSq (Y b*Z (op a b))+
      normSq (Z (op a b)*X a)) = objective X Y Z := by
  unfold objective
  simp only [sum_add_distrib]
  have hBC : ∑ a : Q, ∑ b : Q,normSq (Y b*Z (op a b)) =
      ∑ b : Q, ∑ c : Q,normSq (Y b*Z c) := by
    rw [sum_comm]
    apply sum_congr rfl
    intro b _
    exact (Equiv.ofBijective (fun a=>op a b) (hL.2 b)).sum_comp (fun c=>normSq (Y b*Z c))
  have hCA : ∑ a : Q, ∑ b : Q,normSq (Z (op a b)*X a) =
      ∑ c : Q, ∑ a : Q,normSq (Z c*X a) := by
    rw [sum_comm (s := univ) (t := univ) (f := fun c a : Q => normSq (Z c*X a))]
    apply sum_congr rfl
    intro a _
    exact (Equiv.ofBijective (op a) (hL.1 a)).sum_comp (fun c=>normSq (Z c*X a))
  rw [hBC,hCA]

theorem full_tensor_lower (op : Q→Q→Q) (hL : Latin op) (ham : TraceAMGM Q)
    (X Y Z : Q→Matrix Q Q ℝ) (hfull : ExactFull op X Y Z) :
    3*(Fintype.card Q : ℝ)^2 ≤ objective X Y Z := by
  rw [←latin_objective_sum op hL X Y Z]
  calc
    _ = ∑ a : Q, ∑ b : Q,(3:ℝ) := by simp [nsmul_eq_mul]; ring
    _ ≤ _ := sum_le_sum fun a _ => sum_le_sum fun b _ =>
      ham (X a) (Y b) (Z (op a b)) (by simpa [ExactFull,tensor] using hfull a b (op a b))

theorem root_six_exists (m : ℝ) (hm : 0<m) :
    ∃ t : ℝ, 0<t ∧ t^6=m := by
  refine ⟨m^(1/6:ℝ),Real.rpow_pos_of_pos hm _,?_⟩
  rw [←Real.rpow_natCast,←Real.rpow_mul hm.le]
  norm_num

theorem optimized_memorizer (op : Q→Q→Q) (S : Finset (Q×Q)) (o : Q)
    (hS : 0<S.card) :
    ∃ t : ℝ, 0<t ∧ t^6=(S.card : ℝ) ∧
      ExactObserved op S (A op S t) (B o t) (C o t) ∧
      objective (A op S t) (B o t) (C o t) =
        3*(Fintype.card Q : ℝ)*(S.card : ℝ)^(2/3:ℝ) := by
  have hm : 0<(S.card : ℝ) := by exact_mod_cast hS
  obtain ⟨t,ht,he⟩ := root_six_exists (S.card : ℝ) hm
  refine ⟨t,ht,he,observed_exact op S o ht.ne',?_⟩
  rw [objective_exact op S o ht.ne']
  have hr : (S.card : ℝ)^(2/3:ℝ)=t^4 := by
    rw [←he,←Real.rpow_natCast,←Real.rpow_mul ht.le]
    norm_num
  rw [hr,←he]
  field_simp
  ring

theorem strict_sparse_competitor (op : Q→Q→Q) (S : Finset (Q×Q)) (o : Q)
    (hs : S.card^2 < (Fintype.card Q)^3) :
    ∃ X Y Z : Q→Matrix Q Q ℝ, ExactObserved op S X Y Z ∧
      objective X Y Z < 3*(Fintype.card Q : ℝ)^2 := by
  haveI : Nonempty Q := ⟨o⟩
  have hn : 0<(Fintype.card Q : ℝ) := by exact_mod_cast Fintype.card_pos
  by_cases hS : S.card=0
  · have hzero : S=∅ := card_eq_zero.mp hS
    subst S
    refine ⟨fun _=>0,fun _=>0,fun _=>0,?_,?_⟩
    · intro a b h
      simp at h
    · simp [objective,normSq]
      positivity
  · have hSp : 0<S.card := Nat.pos_of_ne_zero hS
    obtain ⟨t,ht,he,hex,hobj⟩ := optimized_memorizer op S o hSp
    have hs' : (S.card : ℝ)^2 < (Fintype.card Q : ℝ)^3 := by exact_mod_cast hs
    have hpow : t^4 < (Fintype.card Q : ℝ) := by
      by_contra! h
      have hc : (Fintype.card Q : ℝ)^3≤(t^4)^3 := pow_le_pow_left₀ hn.le h 3
      rw [←pow_mul] at hc
      have he' : t^12=(S.card : ℝ)^2 := by rw [←he]; ring
      norm_num at hc
      rw [he'] at hc
      exact (not_le_of_gt hs') hc
    refine ⟨A op S t,B o t,C o t,hex,?_⟩
    rw [objective_exact op S o ht.ne',←he]
    have hh : t^4+2*t^6/t^2=3*t^4 := by field_simp; ring
    rw [hh]
    nlinarith [mul_lt_mul_of_pos_left hpow hn]

theorem no_exact_full_minimizer (op : Q→Q→Q) (hL : Latin op) (ham : TraceAMGM Q)
    (S : Finset (Q×Q)) (o : Q) (hs : S.card^2 < (Fintype.card Q)^3)
    (X Y Z : Q→Matrix Q Q ℝ)
    (hmin : ∀ X' Y' Z', ExactObserved op S X' Y' Z' →
      objective X Y Z ≤ objective X' Y' Z') :
    ¬ ExactFull op X Y Z := by
  intro hfull
  obtain ⟨X',Y',Z',hex,hstrict⟩ := strict_sparse_competitor op S o hs
  exact (not_lt_of_ge (full_tensor_lower op hL ham X Y Z hfull)) ((hmin X' Y' Z' hex).trans_lt hstrict)

#print axioms mul_unit_right
#print axioms mul_unit_left
#print axioms AB_apply
#print axioms BC_apply
#print axioms CA_apply
#print axioms ABC_apply
#print axioms tensor_exact
#print axioms AB_norm
#print axioms BC_norm
#print axioms CA_norm
#print axioms indicator_sum_cells
#print axioms AB_total
#print axioms BC_total
#print axioms CA_total
#print axioms objective_exact
#print axioms observed_exact
#print axioms latin_objective_sum
#print axioms full_tensor_lower
#print axioms root_six_exists
#print axioms optimized_memorizer
#print axioms strict_sparse_competitor
#print axioms no_exact_full_minimizer

end
end SparseMemorizer
