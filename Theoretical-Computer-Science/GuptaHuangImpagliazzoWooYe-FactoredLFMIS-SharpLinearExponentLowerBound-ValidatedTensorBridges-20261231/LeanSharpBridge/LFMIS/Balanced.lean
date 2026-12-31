import LFMIS.BasicPath
namespace LFMIS
variable {b : ℕ}
def pathFormula (d : ℕ) : Formula b :=
  if h : d ≤ 1 then pathLeaf else
    .union (.cart (emptyFormula (d/2)) (pathFormula (d-d/2)))
      (.tensor (pathFormula (d/2)) (wrapFormula (d-d/2)))
termination_by d
decreasing_by all_goals omega
theorem path_arity (d : ℕ) (hd : 0 < d) : arity (pathFormula (b := b) d) = d := by
  rw [pathFormula]
  split
  · have : d=1 := by omega
    simp [pathLeaf,arity,this]
  · simp only [arity,empty_arity _ (by omega : 0<d/2),path_arity (d-d/2) (by omega : 0<d-d/2)]
    omega
termination_by d
decreasing_by all_goals omega
theorem path_wf (d : ℕ) : wellFormed (pathFormula (b := b) d) := by
  rw [pathFormula]
  split
  · trivial
  · simp only [wellFormed,arity,empty_wf,wrap_wf,true_and,and_true]
    exact ⟨path_wf (d-d/2), path_wf (d/2), by rw [empty_arity _ (by omega),path_arity _ (by omega),path_arity _ (by omega),wrap_arity _ (by omega)]⟩
termination_by d
decreasing_by all_goals omega
theorem path_exact (hb : 0 < b) (d : ℕ) (hd : 0 < d) (x y : List (Fin b))
    (hx : x.length=d) (hy : y.length=d) : edge (pathFormula d) x y ↔ pathEdge x y := by
  rw [pathFormula]
  split
  · have h : d=1 := by omega
    exact pathLeaf_exact x y (hx.trans h) (hy.trans h)
  · have hsum : d/2+(d-d/2)=d := by omega
    have hx' := split_lengths x (d/2) (d-d/2) (hx.trans hsum.symm)
    have hy' := split_lengths y (d/2) (d-d/2) (hy.trans hsum.symm)
    rw [← List.take_append_drop (d/2) x, ← List.take_append_drop (d/2) y]
    simp only [edge]
    -- Separate union before reducing the internal products.
    change (edge (.cart (emptyFormula (d/2)) (pathFormula (d-d/2))) _ _ ∨
      edge (.tensor (pathFormula (d/2)) (wrapFormula (d-d/2))) _ _) ↔ _
    rw [cart_append _ _ _ _ _ _
        (by rw [empty_arity _ (by omega),hx'.1]) (by rw [path_arity _ (by omega),hx'.2])
        (by rw [empty_arity _ (by omega),hy'.1]) (by rw [path_arity _ (by omega),hy'.2]),
      tensor_append _ _ _ _ _ _
        (by rw [path_arity _ (by omega),hx'.1]) (by rw [wrap_arity _ (by omega),hx'.2])
        (by rw [path_arity _ (by omega),hy'.1]) (by rw [wrap_arity _ (by omega),hy'.2]),
      path_exact hb (d-d/2) (by omega) _ _ hx'.2 hy'.2,
      path_exact hb (d/2) (by omega) _ _ hx'.1 hy'.1,
      wrap_exact hb _ (by omega) _ _ hx'.2 hy'.2,
      path_carry hb _ _ _ _ (hx'.1.trans hy'.1.symm) (hx'.2.trans hy'.2.symm)]
    simp [empty_no_edges]
termination_by d
decreasing_by all_goals omega
theorem path_leaves_recurrence (d : ℕ) (hd : 1 < d) :
    leaves (pathFormula (b := b) d) =
      leaves (pathFormula (b := b) (d/2)) + leaves (pathFormula (b := b) (d-d/2)) + d := by
  rw [pathFormula, dif_neg (by omega : ¬d≤1)]
  simp only [leaves,empty_leaves _ (by omega : 0<d/2),wrap_leaves _ (by omega : 0<d-d/2)]
  omega
theorem path_leaves_pow (d h : ℕ) (hd : 0 < d) (hh : d ≤ 2^h) :
    leaves (pathFormula (b := b) d) ≤ d*(h+1) := by
  induction h generalizing d with
  | zero =>
    have : d=1 := by simp at hh; omega
    subst d
    rw [pathFormula,dif_pos (by decide : 1≤1)]; simp [pathLeaf,leaves]
  | succ h ih =>
    by_cases h1 : d≤1
    · have : d=1 := by omega
      subst d
      rw [pathFormula,dif_pos (by decide : 1≤1)]
      change 1 ≤ 1*(h+1+1)
      omega
    · have ha : d/2 ≤ 2^h := by rw [pow_succ] at hh; omega
      have hc : d-d/2 ≤ 2^h := by rw [pow_succ] at hh; omega
      have hleft := ih (d/2) (by omega) ha
      have hright := ih (d-d/2) (by omega) hc
      rw [path_leaves_recurrence d (by omega)]
      have he : d/2+(d-d/2)=d := by omega
      rw [Nat.mul_succ]
      calc
        _ ≤ (d/2)*(h+1)+(d-d/2)*(h+1)+d := by omega
        _ = d*(h+1)+d := by rw [← Nat.add_mul,he]
theorem path_leaves_bound (d : ℕ) (hd : 0 < d) :
    leaves (pathFormula (b := b) d) ≤ d*(1+Nat.clog 2 d) := by
  rw [Nat.add_comm]
  exact path_leaves_pow d (Nat.clog 2 d) hd (Nat.le_pow_clog (by decide) _)
theorem exact_path_and_reverse (hb : 2 ≤ b) (d : ℕ) (hd : 0 < d) :
    ∃ f g : Formula b,
      wellFormed f ∧ wellFormed g ∧ arity f=d ∧ arity g=d ∧
      leaves f ≤ d*(1+Nat.clog 2 d) ∧ leaves g ≤ d*(1+Nat.clog 2 d) ∧
      (∀ x y : List (Fin b), x.length=d → y.length=d →
        (edge f x y ↔ pathEdge x y) ∧ (edge g x y ↔ pathEdge y x)) := by
  refine ⟨pathFormula d,reverse (pathFormula d),path_wf d,reverse_wf _ (path_wf d),
    path_arity d hd, (reverse_arity _).trans (path_arity d hd),path_leaves_bound d hd,?_,?_⟩
  · rw [reverse_leaves]; exact path_leaves_bound d hd
  · intro x y hx hy
    exact ⟨path_exact (by omega) d hd x y hx hy,(reverse_edge _ _ _).trans (path_exact (by omega) d hd y x hy hx)⟩
end LFMIS

#print axioms LFMIS.pathFormula
#print axioms LFMIS.path_arity
#print axioms LFMIS.path_wf
#print axioms LFMIS.path_exact
#print axioms LFMIS.path_leaves_recurrence
#print axioms LFMIS.path_leaves_pow
#print axioms LFMIS.path_leaves_bound
#print axioms LFMIS.exact_path_and_reverse
