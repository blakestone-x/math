import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

namespace TripodHull

inductive Branch where
  | a | b | c
  deriving DecidableEq
open Branch
abbrev Radial := Branch × ℝ
abbrev Point := Branch → Radial

def valid (p : Point) : Prop := ∀ k, 0 ≤ (p k).2

def fold (k : Branch) (p : Radial) : ℝ :=
  if p.1 = k then p.2 else -p.2

noncomputable def mixRadial (t : ℝ) (x y : Radial) : Radial :=
  if x.1 = y.1 then (x.1, (1-t)*x.2+t*y.2)
  else if t*y.2 ≤ (1-t)*x.2 then (x.1, (1-t)*x.2-t*y.2)
  else (y.1, t*y.2-(1-t)*x.2)

noncomputable def mix (t : ℝ) (x y : Point) : Point :=
  fun k => mixRadial t (x k) (y k)

def original (i : Branch) : Point := fun k =>
  (i, if i=k then 2 else 1)

def G (p : Point) : ℝ := fold a (p a) + fold b (p b) + fold c (p c)

theorem valid_original (i : Branch) : valid (original i) := by
  intro k
  simp [original]
  split <;> norm_num

theorem G_original (i : Branch) : G (original i) = 0 := by
  cases i <;> simp [G, original, fold] <;> norm_num

theorem valid_mix {t : ℝ} {x y : Point} (ht : 0≤t) (ht' : t≤1)
    (hx : valid x) (hy : valid y) : valid (mix t x y) := by
  intro k
  have h1 := mul_nonneg (sub_nonneg.mpr ht') (hx k)
  have h2 := mul_nonneg ht (hy k)
  simp only [mix, mixRadial]
  split_ifs with h h' <;> simp <;> linarith

theorem fold_concave {t : ℝ} {x y : Radial} (ht : 0≤t) (ht' : t≤1)
    (hx : 0≤x.2) (hy : 0≤y.2) (k : Branch) :
    (1-t)*fold k x + t*fold k y ≤ fold k (mixRadial t x y) := by
  rcases x with ⟨i,r⟩
  rcases y with ⟨j,s⟩
  have h1 := mul_nonneg (sub_nonneg.mpr ht') hx
  have h2 := mul_nonneg ht hy
  cases i <;> cases j <;> cases k <;> simp [fold, mixRadial]
  all_goals split_ifs <;> simp_all <;> linarith

theorem G_concave {t : ℝ} {x y : Point} (ht : 0≤t) (ht' : t≤1)
    (hx : valid x) (hy : valid y) :
    (1-t)*G x+t*G y ≤ G (mix t x y) := by
  have ha := fold_concave ht ht' (hx a) (hy a) a
  have hb := fold_concave ht ht' (hx b) (hy b) b
  have hc := fold_concave ht ht' (hx c) (hy c) c
  simp only [G, mix]
  nlinarith

theorem strict_original {t : ℝ} (ht : 0<t) (ht' : t<1)
    (i j : Branch) (hij : i≠j) :
    0 < G (mix t (original i) (original j)) := by
  cases i <;> cases j <;> simp_all
  all_goals simp [G, mix, mixRadial, original, fold]
  all_goals split_ifs <;> simp_all <;> linarith

theorem mix_self {t : ℝ} (x : Point) : mix t x x = x := by
  funext k
  simp [mix, mixRadial]
  congr 1
  ring

inductive Expr where
  | leaf (i : Branch)
  | node (t : ℝ) (x y : Expr)

noncomputable def eval : Expr → Point
  | .leaf i => original i
  | .node t x y => mix t (eval x) (eval y)

def legal : Expr → Prop
  | .leaf _ => True
  | .node t x y => 0<t ∧ t<1 ∧ legal x ∧ legal y

theorem eval_valid (e : Expr) (h : legal e) : valid (eval e) := by
  induction e with
  | leaf i => exact valid_original i
  | node t x y ihx ihy =>
    rcases h with ⟨ht, ht', hx, hy⟩
    exact valid_mix ht.le ht'.le (ihx hx) (ihy hy)

theorem obstruction (e : Expr) (h : legal e) :
    (∃ i, eval e = original i) ∨ 0 < G (eval e) := by
  induction e with
  | leaf i => exact Or.inl ⟨i,rfl⟩
  | node t x y ihx ihy =>
    rcases h with ⟨ht, ht', hx, hy⟩
    have hc := G_concave ht.le ht'.le (eval_valid x hx) (eval_valid y hy)
    change (∃ i, mix t (eval x) (eval y) = original i) ∨
      0 < G (mix t (eval x) (eval y))
    rcases ihx hx with ⟨i, hi⟩ | hi <;> rcases ihy hy with ⟨j, hj⟩ | hj
    · rw [hi,hj]
      by_cases hij : i=j
      · subst j
        exact Or.inl ⟨i,mix_self _⟩
      · exact Or.inr (strict_original ht ht' i j hij)
    · right
      rw [hi, G_original] at hc
      rw [hi]
      have hp := mul_pos ht hj
      linarith
    · right
      rw [hj, G_original] at hc
      rw [hj]
      have hp := mul_pos (sub_pos.mpr ht') hi
      linarith
    · right
      have hp := mul_pos (sub_pos.mpr ht') hi
      have hq := mul_pos ht hj
      linarith

def isOrigin (x : Point) : Prop := ∀ k, (x k).2=0

theorem G_origin {x : Point} (h : isOrigin x) : G x = 0 := by
  unfold isOrigin at h
  simp [G, fold, h a, h b, h c]

theorem original_not_origin (i : Branch) : ¬ isOrigin (original i) := by
  intro h
  have h' := h i
  simp [original] at h'

theorem origin_not_finite_hull (e : Expr) (h : legal e) : ¬ isOrigin (eval e) := by
  intro he
  rcases obstruction e h with ⟨i,hi⟩ | hp
  · exact original_not_origin i (hi ▸ he)
  · rw [G_origin he] at hp
    linarith

def axisShape (x : Point) (r : ℝ) : Prop :=
  x a = (a,r) ∧ (x b).2=0 ∧ (x c).2=0

theorem zero_mix_left {x y : Radial} {t : ℝ}
    (hx : x.2=0) (hy : 0<y.2) (ht : 0<t) :
    mixRadial t x y = (y.1,t*y.2) := by
  by_cases h : x.1=y.1
  · simp [mixRadial,h,hx]
  · simp [mixRadial,h,hx,mul_pos ht hy]

theorem zero_mix_radius {x y : Radial} {t : ℝ}
    (hx : x.2=0) (hy : y.2=0) : (mixRadial t x y).2=0 := by
  simp [mixRadial,hx,hy]

theorem cancel_radius {x y : Radial} {t : ℝ}
    (hxy : x.1≠y.1) (heq : t*y.2=(1-t)*x.2) :
    (mixRadial t x y).2=0 := by
  simp [mixRadial,hxy,heq]

noncomputable def seed : Expr := .node (1/3) (.node (1/2) (.leaf b) (.leaf c)) (.leaf a)

theorem seed_legal : legal seed := by
  norm_num [seed,legal]

theorem seed_shape : axisShape (eval seed) (2/3) := by
  simp [seed, eval, axisShape, mix, mixRadial, original]
  all_goals norm_num
  all_goals split_ifs <;> simp_all

noncomputable def grow (r : ℝ) (e : Expr) : Expr :=
  let t := r/(1+r)
  let s := t/(2+t)
  .node s (.node (1/2) (.node t e (.leaf b)) (.node t e (.leaf c))) (.leaf a)

theorem parameters {r : ℝ} (hr : 0<r) :
    0<r/(1+r) ∧ r/(1+r)<1 := by
  constructor
  · exact div_pos hr (by linarith)
  · exact (div_lt_one (by linarith : 0<1+r)).mpr (by linarith)

theorem grow_legal {r : ℝ} {e : Expr} (hr : 0<r) (he : legal e) :
    legal (grow r e) := by
  have h := parameters hr
  have hs : 0 < (r/(1+r))/(2+r/(1+r)) :=
    div_pos h.1 (by linarith [h.1])
  have hs' : (r/(1+r))/(2+r/(1+r)) < 1 :=
    (div_lt_one (by linarith [h.1] : 0<2+r/(1+r))).mpr (by linarith)
  norm_num [grow,legal,he,h.1,h.2,hs,hs']

theorem grow_shape {r : ℝ} {e : Expr} (hr : 0<r)
    (he : axisShape (eval e) r) :
    axisShape (eval (grow r e)) (2*r/(2+3*r)) := by
  rcases he with ⟨ha,hb,hc⟩
  let t : ℝ := r/(1+r)
  let s : ℝ := t/(2+t)
  let U := mix t (eval e) (original b)
  let V := mix t (eval e) (original c)
  let W := mix (1/2) U V
  have ht : 0<t := (parameters hr).1
  have ht' : t<1 := (parameters hr).2
  have hs : 0<s := div_pos ht (by linarith)
  have hbalance : t=(1-t)*r := by
    dsimp [t]
    field_simp
    ring
  have hu_a : (U a).2=0 := by
    dsimp [U,mix]
    rw [ha]
    apply cancel_radius
    · simp [original]
    · change t * (1:ℝ) = (1-t)*r
      simpa only [mul_one] using hbalance
  have hv_a : (V a).2=0 := by
    dsimp [V,mix]
    rw [ha]
    apply cancel_radius
    · simp [original]
    · change t * (1:ℝ) = (1-t)*r
      simpa only [mul_one] using hbalance
  have hu_b : U b=(b,2*t) := by
    dsimp [U,mix]
    rw [zero_mix_left hb (by simp [original]) ht]
    simp [original, mul_comm]
  have hu_c : U c=(b,t) := by
    dsimp [U,mix]
    rw [zero_mix_left hc (by simp [original]) ht]
    simp [original]
  have hv_b : V b=(c,t) := by
    dsimp [V,mix]
    rw [zero_mix_left hb (by simp [original]) ht]
    simp [original]
  have hv_c : V c=(c,2*t) := by
    dsimp [V,mix]
    rw [zero_mix_left hc (by simp [original]) ht]
    simp [original, mul_comm]
  have hw_a : (W a).2=0 := zero_mix_radius hu_a hv_a
  have hw_b : W b=(b,t/2) := by
    dsimp [W,mix]
    rw [hu_b,hv_b]
    simp [mixRadial]
    split_ifs with hh
    · congr 1
      ring
    · exfalso
      exact hh (by linarith)
  have hw_c : W c=(c,t/2) := by
    dsimp [W,mix]
    rw [hu_c,hv_c]
    simp [mixRadial]
    split_ifs with hh
    · exfalso
      linarith
    · congr 1
      ring
  have hsbal : s=(1-s)*(t/2) := by
    dsimp [s]
    field_simp
    ring
  have hsformula : 2*s=2*r/(2+3*r) := by
    dsimp [s,t]
    field_simp
    ring
  change axisShape (mix s W (original a)) (2*r/(2+3*r))
  refine ⟨?_,?_,?_⟩
  · simp only [mix]
    rw [zero_mix_left hw_a (by simp [original]) hs]
    simp only [original, if_true]
    rw [mul_comm s 2, hsformula]
  · simp only [mix]
    rw [hw_b]
    apply cancel_radius
    · simp [original]
    · change s * (1:ℝ) = (1-s)*(t/2)
      simpa only [mul_one] using hsbal
  · simp only [mix]
    rw [hw_c]
    apply cancel_radius
    · simp [original]
    · change s * (1:ℝ) = (1-s)*(t/2)
      simpa only [mul_one] using hsbal

theorem axis_recurrence (n : ℕ) :
    ∃ e : Expr, legal e ∧ axisShape (eval e) (2/(3*((n:ℝ)+1))) := by
  induction n with
  | zero =>
    exact ⟨seed, seed_legal, by simpa using seed_shape⟩
  | succ n ih =>
    obtain ⟨e,he,hshape⟩ := ih
    let r : ℝ := 2/(3*((n:ℝ)+1))
    have hr : 0<r := by dsimp [r]; positivity
    refine ⟨grow r e, grow_legal hr he, ?_⟩
    have h := grow_shape hr hshape
    have heq : 2*r/(2+3*r)=2/(3*((n.succ:ℝ)+1)) := by
      dsimp [r]
      push_cast
      field_simp
    exact heq ▸ h

end TripodHull

#print axioms TripodHull.fold_concave
#print axioms TripodHull.strict_original
#print axioms TripodHull.origin_not_finite_hull

#print axioms TripodHull.axis_recurrence

