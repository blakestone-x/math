import TripodHull

open TripodHull

example (e : Expr) (h : legal e) : ¬ (∀ k, (eval e k).2 = 0) :=
  origin_not_finite_hull e h

example (n : ℕ) :
    ∃ e : Expr, legal e ∧
      eval e Branch.a = (Branch.a, 2/(3*((n:ℝ)+1))) ∧
      (eval e Branch.b).2 = 0 ∧ (eval e Branch.c).2 = 0 :=
  axis_recurrence n

#print axioms TripodHull.valid_original
#print axioms TripodHull.G_original
#print axioms TripodHull.valid_mix
#print axioms TripodHull.fold_concave
#print axioms TripodHull.G_concave
#print axioms TripodHull.strict_original
#print axioms TripodHull.mix_self
#print axioms TripodHull.eval_valid
#print axioms TripodHull.obstruction
#print axioms TripodHull.G_origin
#print axioms TripodHull.original_not_origin
#print axioms TripodHull.origin_not_finite_hull
#print axioms TripodHull.zero_mix_left
#print axioms TripodHull.zero_mix_radius
#print axioms TripodHull.cancel_radius
#print axioms TripodHull.seed_legal
#print axioms TripodHull.seed_shape
#print axioms TripodHull.parameters
#print axioms TripodHull.grow_legal
#print axioms TripodHull.grow_shape
#print axioms TripodHull.axis_recurrence

