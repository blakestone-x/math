/-
  Finite lattice estimate in the meeting-time argument.
  Nonnegative integer weights allow any common denominator to be cleared.
-/
import Std

namespace Shear

def total {α : Type} (L : List α) (f : α → Nat) : Nat :=
  match L with
  | [] => 0
  | x::xs => f x + total xs f

variable {α β : Type}

theorem monotone (L : List α) {f g : α → Nat} (h : ∀ x, f x ≤ g x) :
    total L f ≤ total L g := by
  induction L with
  | nil => simp [total]
  | cons x xs ih => exact Nat.add_le_add (h x) ih

theorem ext (L : List α) {f g : α → Nat} (h : ∀ x, x ∈ L → f x = g x) :
    total L f = total L g := by
  induction L with
  | nil => rfl
  | cons x xs ih =>
    rw [total, total, h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem total_add (L : List α) (f g : α → Nat) :
    total L (fun x => f x + g x) = total L f + total L g := by
  induction L with
  | nil => rfl
  | cons x xs ih => simp only [total, ih]; omega

theorem scale (L : List α) (n : Nat) (f : α → Nat) :
    total L (fun x => n * f x) = n * total L f := by
  induction L with
  | nil => simp [total]
  | cons x xs ih => simp [total, ih, Nat.mul_add]

theorem mapped (L : List α) (g : α → β) (f : β → Nat) :
    total (L.map g) f = total L (fun x => f (g x)) := by
  induction L with
  | nil => rfl
  | cons x xs ih => simp [total, ih]

theorem append (L R : List α) (f : α → Nat) :
    total (L ++ R) f = total L f + total R f := by
  induction L with
  | nil => simp [total]
  | cons x xs ih => simp [total, ih, Nat.add_assoc]

theorem flatten (L : List α) (g : α → List β) (f : β → Nat) :
    total (L.flatMap g) f = total L (fun x => total (g x) f) := by
  induction L with
  | nil => rfl
  | cons x xs ih => simp [total, append, ih]

theorem exchange (L : List α) (R : List β) (f : α → β → Nat) :
    total L (fun x => total R (f x)) = total R (fun y => total L (fun x => f x y)) := by
  induction L with
  | nil =>
    induction R with
    | nil => rfl
    | cons x xs ih => simp [total] at ih ⊢; omega
  | cons x xs ih =>
    simp only [total, ih]
    exact (total_add R (f x) (fun y => total xs (fun z => f z y))).symm

def tuples (L : List Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => L.flatMap (fun x => (tuples L n).map (x :: ·))

def wt (W : Nat → Nat) : List Nat → Nat
  | [] => 1
  | x::xs => W x * wt W xs

def cube (n : Nat) := n^3

def charge (xs : List Nat) := total xs cube

theorem tlen (L : List Nat) (r : Nat) (xs : List Nat) (hx : xs ∈ tuples L r) :
    xs.length = r := by
  induction r generalizing xs with
  | zero => simp [tuples] at hx; simp [hx]
  | succ r ih =>
    simp [tuples] at hx
    obtain ⟨b, _, ys, hy, rfl⟩ := hx
    simp [ih ys hy]

theorem prod_mass (L : List Nat) (W : Nat → Nat) (r : Nat) :
    total (tuples L r) (wt W) = (total L W)^r := by
  induction r with
  | zero => simp [tuples, total, wt]
  | succ r ih =>
    rw [tuples, flatten, Nat.pow_succ]
    simp only [mapped, wt, scale, ih]
    rw [← scale]
    exact ext L (fun b _ => Nat.mul_comm _ _)

def moment (L : List Nat) (W : Nat → Nat) := total L (fun b => (cube b)*W b)
def cost (W : Nat → Nat) (xs : List Nat) := charge xs * wt W xs

theorem cost_rec (L : List Nat) (W : Nat → Nat) (r : Nat) :
    total (tuples L (r+1)) (cost W) =
    (total L W)^r * moment L W + total (tuples L r) (cost W) * total L W := by
  rw [tuples, flatten, moment, ← scale, ← scale, ← total_add]
  apply ext
  intro x _
  rw [mapped]
  have hc (xs : List Nat) : cost W (x::xs) =
      cube x * W x * wt W xs + W x * cost W xs := by
    simp only [cost, charge, total, wt]
    grind
  simp only [hc, total_add, scale, prod_mass]
  grind

theorem tensor_moment (L : List Nat) (W : Nat → Nat) (n : Nat) :
    total (tuples L (n+1)) (cost W) =
      (n+1) * (total L W)^n * moment L W := by
  induction n with
  | zero => rw [cost_rec]; simp [tuples, total, cost, charge]
  | succ n ih =>
    rw [cost_rec, ih, Nat.pow_succ]
    grind

def largest : List Nat → Nat
  | [] => 0
  | x::xs => max x (largest xs)

theorem list_cubes (xs : List Nat) :
    xs.sum ≤ xs.length * largest xs ∧ cube (largest xs) ≤ charge xs := by
  induction xs with
  | nil => simp [largest, cube, charge, total]
  | cons x xs ih =>
    simp only [List.sum_cons, List.length_cons, largest, Nat.add_mul, Nat.one_mul]
    constructor
    · have h := Nat.mul_le_mul_left xs.length (Nat.le_max_right x (largest xs))
      omega
    · change cube (max x (largest xs)) ≤ cube x + charge xs
      rcases Nat.le_total x (largest xs) with h|h
      · rw [Nat.max_eq_right h]; omega
      · rw [Nat.max_eq_left h]; omega

theorem cube_bound {K : Nat} (xs : List Nat) (h : K ≤ xs.sum) :
    K^3 ≤ xs.length^3 * charge xs := by
  have h' := Nat.pow_le_pow_left (Nat.le_trans h (list_cubes xs).1) 3
  rw [Nat.mul_pow] at h'
  exact Nat.le_trans h' (Nat.mul_le_mul_left _ (list_cubes xs).2)


def hit (K n t : Nat) (H : Nat → Nat → Nat) (xs : List Nat) : Nat :=
  if xs.sum = K + n*t then wt (H t) xs else 0

theorem unique_time {K n t u : Nat} {xs : List Nat} (hn : 0 < n)
    (ht : xs.sum = K+n*t) (hu : xs.sum = K+n*u) : t = u := by
  exact Nat.eq_of_mul_eq_mul_left hn (Nat.add_left_cancel (ht.symm.trans hu))

theorem wt_le {H W : Nat → Nat} (h : ∀ x, H x ≤ W x) (xs : List Nat) :
    wt H xs ≤ wt W xs := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih => exact Nat.mul_le_mul (h x) ih

theorem none (K n : Nat) (H : Nat → Nat → Nat) (T : List Nat)
    (xs : List Nat) (ht : ∀ t ∈ T, xs.sum ≠ K+n*t) :
    total T (fun t => hit K n t H xs) = 0 := by
  induction T with
  | nil => rfl
  | cons x tl ih =>
    rw [total, hit, ite_eq_right (ht x (by simp)), Nat.zero_add]
    exact ih (fun y hy => ht y (by simp [hy]))


theorem per_tuple {K n : Nat} (hn : 0 < n) (H : Nat → Nat → Nat)
    (W : Nat → Nat) (T : List Nat) (ht : T.Nodup)
    (hw : ∀ t ∈ T, ∀ b, H t b ≤ W b) (xs : List Nat) :
    K^3 * total T (fun t => hit K n t H xs) ≤ xs.length^3 * cost W xs := by
  induction T with
  | nil => simp [total]
  | cons x tl ih =>
    rw [List.nodup_cons] at ht
    rw [total]
    by_cases hx : xs.sum = K+n*x
    · have hh : ∀ t ∈ tl, xs.sum ≠ K+n*t := by
        intro t h he
        have heq := unique_time hn hx he
        exact ht.1 (heq.symm ▸ h)
      rw [none K n H tl xs hh, Nat.add_zero, hit, ite_eq_left hx, cost, ← Nat.mul_assoc]
      exact Nat.mul_le_mul (cube_bound xs (by omega))
        (wt_le (hw x (by simp)) xs)
    · rw [hit, ite_eq_right hx, Nat.zero_add]
      exact ih ht.2 (fun t h => hw t (by simp [h]))

theorem block_bound (K n : Nat) (hn : 0 < n) (L T : List Nat) (ht : T.Nodup)
    (H : Nat → Nat → Nat) (W : Nat → Nat) (hw : ∀ t ∈ T, ∀ b, H t b ≤ W b) :
    K^3 * total T (fun t => total (tuples L (n+1)) (hit K n t H)) ≤
      (n+1)^3 * ((n+1) * (total L W)^n * moment L W) := by
  rw [exchange T (tuples L (n+1)) (fun t => hit K n t H), ← tensor_moment,
      ← scale, ← scale]
  apply Nat.le_trans (monotone _ (per_tuple (K:=K) hn H W T ht hw))
  exact Nat.le_of_eq (ext _ (fun xs hx => by rw [tlen L (n+1) xs hx]))

#print axioms unique_time
#print axioms tensor_moment
#print axioms block_bound
end Shear
