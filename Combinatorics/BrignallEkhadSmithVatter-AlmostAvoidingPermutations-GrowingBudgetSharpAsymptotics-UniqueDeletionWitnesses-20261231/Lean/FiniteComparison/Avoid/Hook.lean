import Avoid.Diagram

open scoped BigOperators
namespace AlmostAvoid

def hookProd (D : Diagram) : ℚ := ∏ p ∈ D, (hook D p : ℚ)

def hookValue (D : Diagram) : ℚ := (D.card.factorial : ℚ)/hookProd D

def reduction (a b : ℕ) (D : Diagram) : ℚ :=
  ∏ p ∈ top a b, (hook (top a b) p : ℚ) /
    ((hook (top a b) p : ℚ) + (height D p.2 : ℚ))

theorem hook_cast_pos (D : Diagram) (p : Cell) : 0 < (hook D p : ℚ) := by
  exact_mod_cast hook_pos D p

theorem hookProd_pos (D : Diagram) : 0 < hookProd D :=
  Finset.prod_pos (fun p _ => hook_cast_pos D p)

theorem hookValue_pos (D : Diagram) : 0 < hookValue D := by
  unfold hookValue
  exact div_pos (by exact_mod_cast Nat.factorial_pos D.card) (hookProd_pos D)

theorem hookProd_join (a b : ℕ) (D : Diagram) :
    hookProd (join a b D) =
      (∏ p ∈ top a b, ((hook (top a b) p : ℚ)+(height D p.2 : ℚ))) * hookProd D := by
  unfold hookProd
  rw [join,Finset.prod_union (top_tail_disjoint a b D),tail,Finset.prod_map]
  apply congrArg₂ (· * ·)
  · apply Finset.prod_congr rfl
    intro p hp
    have H := hook_top D hp
    unfold join tail at H
    rw [H,Nat.cast_add]
  · apply Finset.prod_congr rfl
    intro p _
    have H := hook_tail a b D p
    unfold join tail at H
    rw [H]

theorem reduction_eq (a b : ℕ) (D : Diagram) :
    reduction a b D = hookProd (top a b) /
      (∏ p ∈ top a b, ((hook (top a b) p : ℚ)+(height D p.2 : ℚ))) := by
  rw [reduction,Finset.prod_div_distrib]
  rfl

theorem exact_hook_factorization (a b : ℕ) (D : Diagram) :
    hookValue (join a b D) =
      ((a+b+D.card).choose D.card : ℚ) * hookValue (top a b) * hookValue D *
        reduction a b D := by
  have hchoose := Nat.choose_mul_factorial_mul_factorial
    (n := a+b+D.card) (k := D.card) (by omega)
  have hsub : a+b+D.card-D.card = a+b := by omega
  rw [hsub] at hchoose
  have hc : ((a+b+D.card).choose D.card : ℚ) * (D.card.factorial : ℚ) *
      ((a+b).factorial : ℚ) = ((a+b+D.card).factorial : ℚ) := by exact_mod_cast hchoose
  have h1 := ne_of_gt (hookProd_pos (top a b))
  have h2 := ne_of_gt (hookProd_pos D)
  have h3 : (∏ p ∈ top a b, ((hook (top a b) p : ℚ)+(height D p.2 : ℚ))) ≠ 0 :=
    ne_of_gt (Finset.prod_pos fun p _ => by have := hook_cast_pos (top a b) p; positivity)
  rw [hookValue,join_card,hookProd_join,hookValue,top_card,hookValue,reduction_eq]
  field_simp
  linear_combination -hc

theorem row_height_sum (D : Diagram) (i n : ℕ) :
    ∑ p ∈ row i n, height D p.2 ≤ D.card := by
  rw [row,Finset.sum_image]
  · change ∑ j ∈ Finset.range n, height D j ≤ _
    unfold height
    simp only [Finset.card_filter]
    rw [Finset.sum_comm]
    calc
      _ ≤ ∑ p ∈ D, (1 : ℕ) := by
        apply Finset.sum_le_sum
        intro p _
        rw [Finset.sum_ite_eq]
        split <;> omega
      _ = _ := by simp
  · intro x hx y hy h
    exact congrArg Prod.snd h

theorem top_height_sum (a b : ℕ) (D : Diagram) :
    ∑ p ∈ top a b, height D p.2 ≤ 2*D.card := by
  rw [top,Finset.sum_union (top_disjoint a b)]
  have h1 := row_height_sum D 0 a
  have h2 := row_height_sum D 1 b
  omega

theorem product_lower_bound {α : Type*} (S : Finset α) (r : α → ℚ)
    (hr0 : ∀ x ∈ S, 0 ≤ r x) (hr1 : ∀ x ∈ S, r x ≤ 1) :
    1-∑ x ∈ S, (1-r x) ≤ ∏ x ∈ S, r x := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    have ha0 := hr0 a (Finset.mem_insert_self _ _)
    have ha1 := hr1 a (Finset.mem_insert_self _ _)
    have hs0 : ∀ x ∈ s, 0 ≤ r x := fun x hx => hr0 x (Finset.mem_insert_of_mem hx)
    have hs1 : ∀ x ∈ s, r x ≤ 1 := fun x hx => hr1 x (Finset.mem_insert_of_mem hx)
    have H := ih hs0 hs1
    have hsum : 0 ≤ ∑ x ∈ s, (1-r x) := Finset.sum_nonneg fun x hx => by linarith [hs1 x hx]
    rw [Finset.sum_insert ha,Finset.prod_insert ha]
    calc
      _ ≤ r a * (1-∑ x ∈ s, (1-r x)) := by nlinarith
      _ ≤ _ := mul_le_mul_of_nonneg_left H ha0

theorem per_cell_reduction_loss {a b : ℕ} {D : Diagram} (hab : b ≤ a)
    (hD : DownClosed D) (ht : D.card ≤ b) {p : Cell} (hp : p ∈ top a b) :
    1- (hook (top a b) p : ℚ)/((hook (top a b) p : ℚ)+(height D p.2 : ℚ)) ≤
      (height D p.2 : ℚ)/(b-D.card+1 : ℕ) := by
  have hpos := hook_cast_pos (top a b) p
  have hdpos : 0 < ((b-D.card+1 : ℕ) : ℚ) := by positivity
  by_cases hh : height D p.2 = 0
  · simp [hh,ne_of_gt hpos]
  · have hw := height_nonzero_width hD hh
    have hl := hook_top_lower hab hp (by omega)
    have hbnd : b-D.card+1 ≤ hook (top a b) p := by omega
    have hbl : ((b-D.card+1 : ℕ) : ℚ) ≤ (hook (top a b) p : ℚ) + (height D p.2 : ℚ) := by
      have H : ((b-D.card+1 : ℕ) : ℚ) ≤ (hook (top a b) p : ℚ) := by exact_mod_cast hbnd
      have H0 : 0 ≤ (height D p.2 : ℚ) := by positivity
      linarith
    have H : 1- (hook (top a b) p : ℚ)/((hook (top a b) p : ℚ)+(height D p.2 : ℚ)) =
        (height D p.2 : ℚ)/((hook (top a b) p : ℚ)+(height D p.2 : ℚ)) := by
      field_simp; ring
    rw [H]
    exact div_le_div_of_nonneg_left (by positivity) hdpos hbl

theorem reduction_bounds {a b : ℕ} {D : Diagram} (hab : b ≤ a)
    (hD : DownClosed D) (ht : D.card ≤ b) :
    1-(2*D.card : ℚ)/(b-D.card+1 : ℕ) ≤ reduction a b D ∧ reduction a b D ≤ 1 := by
  let r (p : Cell) := (hook (top a b) p : ℚ)/((hook (top a b) p : ℚ)+(height D p.2 : ℚ))
  have hr0 (p : Cell) : 0 ≤ r p := by dsimp [r]; positivity
  have hr1 (p : Cell) : r p ≤ 1 := by
    dsimp [r]
    have hpos := hook_cast_pos (top a b) p
    apply (div_le_iff₀ (by positivity)).2
    linarith
  constructor
  · change _ ≤ ∏ p ∈ top a b, r p
    have hsum : ∑ p ∈ top a b, (1-r p) ≤
        (2*D.card : ℚ)/(b-D.card+1 : ℕ) := by
      calc
        _ ≤ ∑ p ∈ top a b, (height D p.2 : ℚ)/(b-D.card+1 : ℕ) :=
          Finset.sum_le_sum fun p hp => per_cell_reduction_loss hab hD ht hp
        _ = (∑ p ∈ top a b, (height D p.2 : ℚ))/(b-D.card+1 : ℕ) := by rw [Finset.sum_div]
        _ ≤ _ := by
          apply div_le_div_of_nonneg_right _ (by positivity)
          exact_mod_cast top_height_sum a b D
    linarith [product_lower_bound (top a b) r (fun p _ => hr0 p) (fun p _ => hr1 p)]
  · change ∏ p ∈ top a b, r p ≤ 1
    simpa using Finset.prod_le_prod (fun p _ => hr0 p) (fun p _ => hr1 p)

theorem exact_hook_uniform_lower {a b : ℕ} {D : Diagram} (hab : b ≤ a)
    (hD : DownClosed D) (ht : D.card ≤ b) :
    (1-(2*D.card : ℚ)/(b-D.card+1 : ℕ)) *
      ((a+b+D.card).choose D.card : ℚ) * hookValue (top a b) * hookValue D ≤
      hookValue (join a b D) := by
  have h := (reduction_bounds hab hD ht).1
  rw [exact_hook_factorization]
  have hn : 0 ≤ ((a+b+D.card).choose D.card : ℚ) * hookValue (top a b) * hookValue D :=
    by have := hookValue_pos (top a b); have := hookValue_pos D; positivity
  have H := mul_le_mul_of_nonneg_left h hn
  nlinarith

end AlmostAvoid

#print axioms AlmostAvoid.hook_cast_pos
#print axioms AlmostAvoid.hookProd_pos
#print axioms AlmostAvoid.hookValue_pos
#print axioms AlmostAvoid.hookProd_join
#print axioms AlmostAvoid.reduction_eq
#print axioms AlmostAvoid.exact_hook_factorization
#print axioms AlmostAvoid.row_height_sum
#print axioms AlmostAvoid.top_height_sum
#print axioms AlmostAvoid.product_lower_bound
#print axioms AlmostAvoid.per_cell_reduction_loss
#print axioms AlmostAvoid.reduction_bounds
#print axioms AlmostAvoid.exact_hook_uniform_lower
