import DifferenceWords

/-!
# Information and its centered walk

The sums run over the 8^n equally likely input words. They retain
multiplicities of the corresponding output words. Integer equalities
give expectations and variances after division by 8^n.
-/

namespace Fractal

open Symbol

def step (d : Symbol) : Int := if d = flat then -3 else 1

def walk (w : List Symbol) : Int := (w.length : Int) - 4 * (zeros w : Int)

theorem walk_cons (d : Symbol) (w : List Symbol) :
    walk (d::w) = step d + walk w := by
  unfold walk step
  rw [zeros, List.length_cons]
  split <;> omega

theorem walk_add (v w : List Symbol) : walk (v ++ w) = walk v + walk w := by
  induction v with
  | nil => simp [walk, zeros]
  | cons d v ih => rw [List.cons_append, walk_cons, ih, walk_cons, Int.add_assoc]

theorem centered (w : List Symbol) :
    4 * (information w : Int) - 11 * (w.length : Int) = walk w := by
  have := zero_bound w
  unfold information walk
  omega

theorem increment_table :
    (columns.map fun x => step (difference x)) = [-3,1,1,1,1,1,1,-3] := by rfl

def total (n : Nat) (f : Int → Int) : Int :=
  ((sources n).map fun u => f (walk (u.map difference))).sum

private theorem sum_append (xs ys : List Int) : (xs ++ ys).sum = xs.sum + ys.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.add_assoc]

theorem total_succ (n : Nat) (f : Int → Int) :
    total (n+1) f = 2 * total n (fun t => f (-3+t)) + 6 * total n (fun t => f (1+t)) := by
  unfold total
  rw [sources]
  simp only [prependAll, columns, List.flatMap_cons, List.flatMap_nil, List.map_append,
    List.map_map, Function.comp_def, List.map_cons, walk_cons, difference, step,
    reduceCtorEq, if_true, if_pos rfl, if_false, List.map_nil, sum_append, List.sum_nil]
  omega

theorem total_linear (n : Nat) (f g : Int → Int) (a b : Int) :
    total n (fun t => a*f t + b*g t) = a*total n f + b*total n g := by
  unfold total
  induction sources n with
  | nil => simp
  | cons u us ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih, Int.mul_add, Int.mul_add b]
    omega

theorem total_const (n : Nat) (a : Int) : total n (fun _ => a) = a * 8^n := by
  unfold total
  rw [List.map_const', (source_count n).2]
  have rep : ∀ k : Nat, (List.replicate k a).sum = a*k := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [List.replicate_succ, List.sum_cons, ih,
        Int.ofNat_succ, Int.mul_add, Int.mul_one, Int.add_comm]
  rw [rep, Int.natCast_pow]
  rfl

theorem mean_zero (n : Nat) : total n (fun t => t) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total_succ, ← total_linear]
    change total n (fun t => 2*(-3+t)+6*(1+t)) = 0
    have e : (fun t : Int => 2*(-3+t)+6*(1+t)) =
        (fun t => 8*t+0*0) := by funext t; omega
    rw [e, total_linear n (fun t => t) (fun _ => 0) 8 0, ih]
    simp

theorem second_moment (n : Nat) :
    total n (fun t => t*t) = 3 * (n : Int) * 8^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total_succ, ← total_linear]
    have e : (fun t : Int => 2*((-3+t)*(-3+t))+6*((1+t)*(1+t))) =
        (fun t => 8*(t*t) + 24*1) := by
      funext t
      rw [Int.add_mul (-3), Int.add_mul 1, Int.mul_add t, Int.mul_add t 1]
      omega
    change total n (fun t => 2*((-3+t)*(-3+t))+6*((1+t)*(1+t))) = _
    rw [e, total_linear n (fun t => t*t) (fun _ => 1) 8 24, total_const, ih,
      Int.ofNat_succ, Int.pow_succ' 8 n, Int.one_mul, Int.mul_add 3,
      Int.add_mul, Int.mul_left_comm (3 * (n : Int)) 8]
    omega

def sourceInformation (n : Nat) : Int :=
  ((sources n).map fun u => (information (u.map difference) : Int)).sum

private theorem affine_sum (xs : List Int) (a b : Int) :
    (xs.map fun x => a*x-b).sum = a*xs.sum - b*(xs.length : Int) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.map_cons, List.sum_cons, List.sum_cons, List.length_cons, ih,
      Int.ofNat_succ, Int.mul_add a, Int.mul_add b, Int.mul_one]
    omega

/-- Four times the total base-two information over every input word.
    The entropy per column is therefore 11/4 bits. -/
theorem information_total (n : Nat) :
    4 * sourceInformation n = 11 * (n : Int) * 8^n := by
  have e := affine_sum ((sources n).map fun u => (information (u.map difference) : Int))
    4 (11*(n : Int))
  rw [List.length_map, (source_count n).2, Int.natCast_pow] at e
  have h : (((sources n).map fun u => (information (u.map difference) : Int)).map
      (fun x => 4*x - 11*(n : Int))).sum = total n (fun t => t) := by
    unfold total
    rw [List.map_map]
    apply congrArg List.sum
    apply List.map_congr_left
    intro u hu
    have hc := centered (u.map difference)
    rw [List.length_map, source_mem.mp hu] at hc
    exact hc
  rw [h, mean_zero] at e
  change 0 = 4*sourceInformation n - 11*(n : Int)*8^n at e
  omega

end Fractal
