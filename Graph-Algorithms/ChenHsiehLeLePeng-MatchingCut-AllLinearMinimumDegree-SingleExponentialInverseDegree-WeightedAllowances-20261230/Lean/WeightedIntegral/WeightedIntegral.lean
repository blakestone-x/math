import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Abel
open Polynomial Finset
namespace WeightedIntegral
def J (p : Polynomial ℚ) : ℚ := p.sum (fun k c => c / (k+1 : ℕ))
@[simp] theorem J_zero : J 0 = 0 := by simp [J]
theorem J_add (p q : Polynomial ℚ) : J (p+q) = J p + J q := by
  unfold J
  apply Polynomial.sum_add_index
  · intro n; simp
  · intro n a b; ring
theorem J_monomial (n : ℕ) (c : ℚ) : J (monomial n c) = c/(n+1 : ℕ) := by
  unfold J
  apply Polynomial.sum_monomial_index
  simp
theorem J_smul (p : Polynomial ℚ) (c : ℚ) : J (c • p) = c * J p := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => rw [smul_add,J_add,hp,hq,J_add,mul_add]
  | monomial n a =>
    rw [smul_monomial,J_monomial,J_monomial]
    simp only [smul_eq_mul]
    ring
theorem J_sub (p q : Polynomial ℚ) : J (p-q) = J p-J q := by
  have h := J_add (p-q) q
  rw [sub_add_cancel] at h
  linarith
theorem J_sum {α : Type*} (S : Finset α) (p : α → Polynomial ℚ) :
    J (∑ i ∈ S, p i) = ∑ i ∈ S, J (p i) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | @insert i S hi ih => simp [Finset.sum_insert hi,J_add,ih]
theorem J_derivative (p : Polynomial ℚ) : J p.derivative = p.eval 1 - p.eval 0 := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    rw [derivative_add,J_add,hp,hq,eval_add,eval_add]
    ring
  | monomial n c =>
    cases n with
    | zero => simp
    | succ n =>
      rw [derivative_monomial,J_monomial]
      simp only [Nat.succ_sub_one, eval_monomial, one_pow, mul_one, zero_pow (Nat.succ_ne_zero _), mul_zero, sub_zero]
      push_cast
      field_simp
variable {α : Type*} [DecidableEq α]
noncomputable def P (a : α → ℚ) (S : Finset α) : Polynomial ℚ := ∏ i ∈ S, (1 - C (a i) * X)
omit [DecidableEq α] in
theorem P_zero (a : α → ℚ) (S : Finset α) : (P a S).eval 0 = 1 := by
  simp [P,Polynomial.eval_prod]
theorem P_erase (a : α → ℚ) (S : Finset α) (i : α) (hi : i ∈ S) :
    P a S = (1-C (a i)*X)*P a (S.erase i) := by
  unfold P
  exact (Finset.mul_prod_erase _ _ hi).symm
theorem P_derivative (a : α → ℚ) (S : Finset α) :
    (P a S).derivative = ∑ i ∈ S, - C (a i) * P a (S.erase i) := by
  unfold P
  rw [derivative_prod_finset]
  apply Finset.sum_congr rfl
  intro i hi
  simp only [derivative_sub, derivative_one, derivative_mul, derivative_C, derivative_X, zero_mul, mul_one, zero_add, zero_sub]
  ring
theorem polynomial_partition (a : α → ℚ) (S : Finset α) :
    ((S.card+1 : ℕ) : ℚ) • P a S -
      ∑ i ∈ S, (1-a i) • P a (S.erase i) =
        ((X-1) * P a S).derivative := by
  rw [derivative_mul,derivative_sub,derivative_X,derivative_one,sub_zero,one_mul,P_derivative,mul_sum]
  have hs : ∀ i ∈ S, (1-a i) • P a (S.erase i) =
      P a S - (X-1) * (- C (a i) * P a (S.erase i)) := by
    intro i hi
    rw [P_erase a S i hi]
    rw [Polynomial.smul_eq_C_mul, map_sub, map_one]
    ring
  rw [Finset.sum_congr rfl hs,Finset.sum_sub_distrib]
  simp only [Finset.sum_const, Nat.cast_add,Nat.cast_one, Nat.cast_smul_eq_nsmul, add_smul, one_smul]
  abel
theorem integrated_recurrence (a : α → ℚ) (S : Finset α) :
    ((S.card+1 : ℕ) : ℚ) * J (P a S) =
      1+ ∑ i ∈ S, (1-a i) * J (P a (S.erase i)) := by
  have hh := congrArg J (polynomial_partition a S)
  rw [J_sub,J_smul,J_sum,J_derivative] at hh
  simp_rw [J_smul] at hh
  simp only [eval_mul, eval_sub,eval_X,eval_one,sub_self,zero_mul,zero_sub,P_zero,neg_mul,one_mul,sub_neg_eq_add,zero_add] at hh
  linarith
section Order
variable {V : Type*} [DecidableEq V]
variable (a : V → V → ℚ) (use : V → Bool)
noncomputable def contribution (S : Finset V) (z : V → ℚ) (v : V) : ℚ :=
  if use v then z v * J (P (a v) (S.erase v)) else 1
noncomputable def value (S : Finset V) (z : V → ℚ) : ℚ :=
  ∑ v ∈ S, contribution a use S z v
def advance (z : V → ℚ) (x v : V) : ℚ := z v*(1-a v x)
def immediate (z : V → ℚ) (v : V) : ℚ := if use v then z v else 1
noncomputable def localNext (S : Finset V) (z : V → ℚ) (x v : V) : ℚ :=
  if x=v then immediate use z v else contribution a use (S.erase x) (advance a z x) v
noncomputable def nextValue (S : Finset V) (z : V → ℚ) (x : V) : ℚ :=
  immediate use z x + value a use (S.erase x) (advance a z x)

theorem local_sum (S : Finset V) (z : V → ℚ) (v : V) (hv : v ∈ S) :
    ∑ x ∈ S, localNext a use S z x v = (S.card : ℚ) * contribution a use S z v := by
  classical
  cases hU : use v with
  | false =>
    have hh : ∀ x ∈ S, localNext a use S z x v = 1 := by
      intro x hx
      by_cases h : x=v <;> simp [localNext,h,immediate,contribution,hU]
    rw [Finset.sum_congr rfl hh]
    simp [contribution,hU]
  | true =>
    have hh : ∀ x ∈ S.erase v, localNext a use S z x v =
      z v * ((1-a v x)*J (P (a v) ((S.erase v).erase x))) := by
      intro x hx
      have hne := (Finset.mem_erase.mp hx).1
      have he : (S.erase x).erase v = (S.erase v).erase x := by ext y; simp [and_left_comm]
      simp [localNext,hne,contribution,hU,advance,he,mul_assoc]
    rw [← Finset.sum_erase_add _ _ hv,Finset.sum_congr rfl hh,← Finset.mul_sum]
    simp only [localNext,if_true,immediate,hU,contribution]
    have hp := integrated_recurrence (a v) (S.erase v)
    have hc : (S.erase v).card+1 = S.card := by have hpos := Finset.card_pos.mpr ⟨v,hv⟩; rw [Finset.card_erase_of_mem hv]; omega
    rw [hc] at hp
    calc
      _ = z v * (1+ ∑ i ∈ S.erase v, (1-a v i)*J (P (a v) ((S.erase v).erase i))) := by ring
      _ = _ := by rw [← hp]; ring
theorem sum_local_next (S : Finset V) (z : V → ℚ) (x : V) (hx : x ∈ S) :
    ∑ v ∈ S, localNext a use S z x v = nextValue a use S z x := by
  rw [← Finset.sum_erase_add _ _ hx]
  unfold nextValue value
  rw [add_comm]
  congr 1
  · simp [localNext]
  · apply Finset.sum_congr rfl
    intro v hv
    unfold localNext
    rw [if_neg (Finset.mem_erase.mp hv).1.symm]
theorem sum_next (S : Finset V) (z : V → ℚ) :
    ∑ x ∈ S, nextValue a use S z x = (S.card : ℚ) * value a use S z := by
  calc
    _ = ∑ x ∈ S, ∑ v ∈ S, localNext a use S z x v :=
      Finset.sum_congr rfl (fun x hx => (sum_local_next a use S z x hx).symm)
    _ = ∑ v ∈ S, ∑ x ∈ S, localNext a use S z x v := Finset.sum_comm
    _ = ∑ v ∈ S, (S.card : ℚ) * contribution a use S z v :=
      Finset.sum_congr rfl (fun v hv => local_sum a use S z v hv)
    _ = _ := by rw [value,Finset.mul_sum]
theorem exists_next (S : Finset V) (z : V → ℚ) (hS : S.Nonempty) :
    ∃ x ∈ S, nextValue a use S z x ≤ value a use S z := by
  obtain ⟨x,hx,hmin⟩ := Finset.exists_min_image S (nextValue a use S z) hS
  refine ⟨x,hx,?_⟩
  have hsum : (∑ _v ∈ S, nextValue a use S z x) ≤ ∑ v ∈ S, nextValue a use S z v :=
    Finset.sum_le_sum (fun v hv => hmin v hv)
  rw [Finset.sum_const,nsmul_eq_mul,sum_next a use S z] at hsum
  exact le_of_mul_le_mul_left hsum (by exact_mod_cast Finset.card_pos.mpr hS)
def orderCost (a : V → V → ℚ) (use : V → Bool) : (V → ℚ) → List V → ℚ
  | _, [] => 0
  | z, x::xs => immediate use z x + orderCost a use (advance a z x) xs
theorem exists_order (S : Finset V) (z : V → ℚ) :
    ∃ xs : List V, xs.Nodup ∧ xs.toFinset = S ∧
      orderCost a use z xs ≤ value a use S z := by
  induction S using Finset.strongInductionOn generalizing z with
  | _ S ih =>
    by_cases hS : S.Nonempty
    · obtain ⟨x,hx,hnext⟩ := exists_next a use S z hS
      obtain ⟨xs,hnd,hcov,hcost⟩ := ih (S.erase x) (Finset.erase_ssubset hx) (advance a z x)
      refine ⟨x::xs,?_,?_,?_⟩
      · apply List.nodup_cons.mpr
        refine ⟨?_,hnd⟩
        intro hh
        have hh' : x ∈ xs.toFinset := List.mem_toFinset.mpr hh
        rw [hcov] at hh'
        exact Finset.notMem_erase x S hh'
      · simp [hcov,Finset.insert_erase hx]
      · rw [orderCost]
        unfold nextValue at hnext
        linarith
    · have he : S = ∅ := Finset.not_nonempty_iff_eq_empty.mp hS
      subst S
      exact ⟨[],by simp,by simp,by simp [orderCost,value]⟩
def accumulate (p : V → ℚ) (x v : V) : ℚ := p v + a v x

def seedCost (a : V → V → ℚ) (t : V → ℚ) : (V → ℚ) → List V → ℕ
  | _, [] => 0
  | p, x::xs => (if p x ≤ t x then 1 else 0) + seedCost a t (accumulate a p x) xs

omit [DecidableEq V] in
theorem seedCost_le_orderCost (t C : V → ℚ) (ha : ∀ v x, 0 ≤ a v x ∧ a v x ≤ 1)
    (hC : ∀ v, 0 ≤ C v ∧ C v*(1-t v) = 1) (p z : V → ℚ)
    (hp : ∀ v, 0 ≤ p v) (hz : ∀ v, 0 ≤ z v ∧ C v*(1-p v) ≤ z v) (xs : List V) :
    (seedCost a t p xs : ℚ) ≤ orderCost a use z xs := by
  induction xs generalizing p z with
  | nil => simp [seedCost,orderCost]
  | cons x xs ih =>
    rw [seedCost,orderCost]
    have hp' : ∀ v, 0 ≤ accumulate a p x v := fun v => add_nonneg (hp v) (ha v x).1
    have hz' : ∀ v, 0 ≤ advance a z x v ∧ C v*(1-accumulate a p x v) ≤ advance a z x v := by
      intro v
      have hnon : 0 ≤ 1-a v x := sub_nonneg.mpr (ha v x).2
      refine ⟨mul_nonneg (hz v).1 hnon,?_⟩
      have hmul := mul_le_mul_of_nonneg_right (hz v).2 hnon
      have hextra := mul_nonneg (mul_nonneg (hC v).1 (hp v)) (ha v x).1
      unfold advance accumulate
      nlinarith
    have htail := ih (accumulate a p x) (advance a z x) hp' hz'
    have hlocal : ((if p x ≤ t x then 1 else 0 : ℕ) : ℚ) ≤ immediate use z x := by
      unfold immediate
      cases hU : use x with
      | false => by_cases hh : p x ≤ t x <;> simp [hh]
      | true =>
        by_cases hh : p x ≤ t x
        · simp only [if_true,hh,Nat.cast_one]
          have hmul := mul_le_mul_of_nonneg_left (sub_le_sub_left hh 1) (hC x).1
          nlinarith [(hC x).2,(hz x).2]
        · simp [hh,(hz x).1]
    push_cast at hlocal ⊢
    exact add_le_add hlocal htail

theorem normalized_weighted_seed_order (S : Finset V) (t : V → ℚ)
    (ha : ∀ v x, 0 ≤ a v x ∧ a v x ≤ 1) (ht : ∀ v, 0 ≤ t v ∧ t v < 1) :
    ∃ xs : List V, xs.Nodup ∧ xs.toFinset = S ∧
      (seedCost a t (fun _ => 0) xs : ℚ) ≤
        ∑ v ∈ S, min 1 ((1/(1-t v)) * J (P (a v) (S.erase v))) := by
  let C : V → ℚ := fun v => 1/(1-t v)
  let use : V → Bool := fun v => decide (C v * J (P (a v) (S.erase v)) ≤ 1)
  have hC : ∀ v, 0 ≤ C v ∧ C v*(1-t v) = 1 := by
    intro v
    have hh : 0 < 1-t v := sub_pos.mpr (ht v).2
    refine ⟨div_nonneg (by norm_num) hh.le,?_⟩
    dsimp [C]
    field_simp
  obtain ⟨xs,hnd,hcov,hcost⟩ := exists_order a use S C
  refine ⟨xs,hnd,hcov,?_⟩
  have hz : ∀ v, 0 ≤ C v ∧ C v*(1-(fun _ : V => (0:ℚ)) v) ≤ C v := by
    intro v
    simp [(hC v).1]
  have hseed := seedCost_le_orderCost a use t C ha hC (fun _ => 0) C (fun _ => le_rfl) hz xs
  apply (hseed.trans hcost).trans
  unfold value
  apply Finset.sum_le_sum
  intro v hv
  unfold contribution
  by_cases hh : C v * J (P (a v) (S.erase v)) ≤ 1
  · have hu : use v = true := by simp [use,hh]
    rw [hu]
    simp only [if_true]
    rw [min_eq_right hh]
  · have hu : use v = false := by simp [use,hh]
    rw [hu]
    simp only [Bool.false_eq_true,if_false]
    rw [min_eq_left (le_of_not_ge hh)]

omit [DecidableEq V] in
theorem seedCost_normalize (w : V → V → ℚ) (b D p : V → ℚ)
    (hD : ∀ v, 0 < D v) (xs : List V) :
    seedCost (fun v x => w v x / D v) (fun v => 2*b v / D v)
      (fun v => p v/D v) xs = seedCost w (fun v => 2*b v) p xs := by
  induction xs generalizing p with
  | nil => rfl
  | cons x xs ih =>
    rw [seedCost,seedCost]
    have he : accumulate (fun v x => w v x/D v) (fun v => p v/D v) x =
        fun v => accumulate w p x v / D v := by
      funext v
      simp [accumulate,add_div]
    rw [he,ih]
    simp only [div_le_div_iff_of_pos_right (hD x)]

theorem weighted_seed_order (S : Finset V) (w : V → V → ℚ) (b D : V → ℚ)
    (hD : ∀ v, 0 < D v) (hb : ∀ v, 0 ≤ b v ∧ 4*b v ≤ D v)
    (hw : ∀ v x, 0 ≤ w v x ∧ w v x ≤ D v) :
    ∃ xs : List V, xs.Nodup ∧ xs.toFinset = S ∧
      (seedCost w (fun v => 2*b v) (fun _ => 0) xs : ℚ) ≤
        ∑ v ∈ S, min 1 ((D v/(D v-2*b v)) * J (P (fun x => w v x/D v) (S.erase v))) := by
  have ha : ∀ v x, 0 ≤ w v x / D v ∧ w v x / D v ≤ 1 := fun v x =>
    ⟨div_nonneg (hw v x).1 (hD v).le,(div_le_one (hD v)).mpr (hw v x).2⟩
  have ht : ∀ v, 0 ≤ 2*b v/D v ∧ 2*b v/D v < 1 := by
    intro v
    exact ⟨div_nonneg (mul_nonneg (by norm_num) (hb v).1) (hD v).le,
      (div_lt_one (hD v)).mpr (by linarith [(hb v).2,(hb v).1,hD v])⟩
  obtain ⟨xs,hnd,hcov,hcost⟩ := normalized_weighted_seed_order (fun v x => w v x/D v) S
    (fun v => 2*b v/D v) ha ht
  refine ⟨xs,hnd,hcov,?_⟩
  have hnorm := seedCost_normalize w b D (fun _ => 0) hD xs
  simp only [zero_div] at hnorm
  rw [hnorm] at hcost
  exact hcost.trans (Finset.sum_le_sum (fun v hv => by
    have hpos : D v-2*b v > 0 := by linarith [(hb v).2,(hb v).1,hD v]
    have he : 1/(1-2*b v/D v) = D v/(D v-2*b v) := by
      have hpos' : 0 < 1-2*b v/D v := sub_pos.mpr (ht v).2
      field_simp [ne_of_gt (hD v),ne_of_gt hpos,ne_of_gt hpos']
    rw [he]))

omit [DecidableEq V] in
def accumulateAlong (a : V → V → ℚ) : (V → ℚ) → List V → V → ℚ
  | p, [] => p
  | p, x::xs => accumulateAlong a (accumulate a p x) xs

omit [DecidableEq V] in
theorem accumulateAlong_sum (p : V → ℚ) (xs : List V) (v : V) :
    accumulateAlong a p xs v = p v + (xs.map (a v)).sum := by
  induction xs generalizing p with
  | nil => simp [accumulateAlong]
  | cons x xs ih => rw [accumulateAlong,ih]; simp [accumulate,add_assoc]

omit [DecidableEq V] in
theorem seedCost_append (t p : V → ℚ) (pre post : List V) :
    seedCost a t p (pre++post) =
      seedCost a t p pre + seedCost a t (accumulateAlong a p pre) post := by
  induction pre generalizing p with
  | nil => simp [seedCost,accumulateAlong]
  | cons x pre ih =>
    simp only [List.cons_append,seedCost,accumulateAlong,ih,add_assoc]

end Order

omit [DecidableEq α] in
theorem P_zero_filter (a : α → ℚ) (S : Finset α) :
    P a S = P a (S.filter (fun x => a x ≠ 0)) := by
  unfold P
  rw [Finset.prod_filter]
  apply Finset.prod_congr rfl
  intro x hx
  by_cases hh : a x = 0 <;> simp [hh]

end WeightedIntegral

#print axioms WeightedIntegral.J_zero
#print axioms WeightedIntegral.J_add
#print axioms WeightedIntegral.J_monomial
#print axioms WeightedIntegral.J_smul
#print axioms WeightedIntegral.J_sub
#print axioms WeightedIntegral.J_sum
#print axioms WeightedIntegral.J_derivative
#print axioms WeightedIntegral.P_zero
#print axioms WeightedIntegral.P_erase
#print axioms WeightedIntegral.P_derivative
#print axioms WeightedIntegral.polynomial_partition
#print axioms WeightedIntegral.integrated_recurrence
#print axioms WeightedIntegral.local_sum
#print axioms WeightedIntegral.sum_local_next
#print axioms WeightedIntegral.sum_next
#print axioms WeightedIntegral.exists_next
#print axioms WeightedIntegral.exists_order
#print axioms WeightedIntegral.seedCost_le_orderCost
#print axioms WeightedIntegral.normalized_weighted_seed_order
#print axioms WeightedIntegral.seedCost_normalize
#print axioms WeightedIntegral.weighted_seed_order
#print axioms WeightedIntegral.accumulateAlong_sum
#print axioms WeightedIntegral.seedCost_append
#print axioms WeightedIntegral.P_zero_filter
