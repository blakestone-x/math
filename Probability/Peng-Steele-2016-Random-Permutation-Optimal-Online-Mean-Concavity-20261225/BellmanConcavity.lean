import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace PengSteele
noncomputable section
open List

def shifted (d : ℝ) (xs : List ℝ) : List ℝ :=
  (xs.map (fun a => a-d)).filter (fun a => 0 < a)

def step (d : ℝ) (xs : List ℝ) : List ℝ :=
  shifted d xs ++ [1]

def inc (n : ℕ) (xs : List ℝ) : ℝ := xs.sum / n

def gap (d : ℝ) (xs : List ℝ) : Prop :=
  xs.Pairwise (fun a b => a+d ≤ b)

def valid (n : ℕ) (x : ℝ) (xs : List ℝ) : Prop :=
  n > 0 ∧ (x::xs).length ≤ n ∧
  (∀ a ∈ x::xs, 0 < a ∧ a ≤ 1) ∧
  gap (inc n (x::xs)) (x::xs) ∧
  ((x::xs).length : ℝ) * inc n (x::xs) + min x (inc n (x::xs)) ≥ 1

theorem sum_positive {xs : List ℝ} (hne : xs ≠ []) (hp : ∀ a ∈ xs, 0 < a) :
    0 < xs.sum := by
  cases xs with
  | nil => contradiction
  | cons x xs =>
    have hx := hp x (by simp)
    have ht : 0 ≤ xs.sum := by
      apply List.sum_nonneg
      intro a ha
      exact (hp a (by simp [ha])).le
    simp only [List.sum_cons]
    linarith

theorem sum_shift (xs : List ℝ) (d : ℝ) :
    (xs.map (fun a => a-d)).sum = xs.sum - (xs.length : ℝ)*d := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.cast_add, Nat.cast_one, ih]
    ring

theorem tail_positive {d x : ℝ} {xs : List ℝ}
    (hx : 0 < x) (hg : gap d (x::xs)) :
    ∀ a ∈ xs, 0 < a-d := by
  rw [gap, List.pairwise_cons] at hg
  intro a ha
  have := hg.1 a ha
  linarith

theorem shifted_cases {d x : ℝ} {xs : List ℝ}
    (hx : 0 < x) (hg : gap d (x::xs)) :
    shifted d (x::xs) =
    if d < x then (x::xs).map (fun a => a-d)
    else xs.map (fun a => a-d) := by
  have ht := tail_positive hx hg
  have hf : ((xs.map (fun a => a-d)).filter (fun a => 0 < a)) =
      xs.map (fun a => a-d) := by
    apply List.filter_eq_self.mpr
    intro a ha
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha
    simpa using ht b hb
  by_cases h : d < x
  · simp [shifted, h, show 0 < x-d by linarith, hf]
  · simp [shifted, h, show ¬ 0 < x-d by linarith, hf]

theorem shift_gap {d : ℝ} {xs : List ℝ} (hg : gap d xs) :
    gap d (xs.map (fun a => a-d)) := by
  unfold gap at *
  rw [List.pairwise_map]
  apply hg.imp
  intro a b h
  linarith

theorem append_one_gap {d : ℝ} {xs : List ℝ}
    (hg : gap d xs) (hu : ∀ a ∈ xs, a+d ≤ 1) :
    gap d (xs++[1]) := by
  unfold gap at *
  rw [List.pairwise_append]
  refine ⟨hg, by simp, ?_⟩
  intro a ha b hb
  simp only [List.mem_singleton] at hb
  subst b
  exact hu a ha

theorem gap_mono {d e : ℝ} {xs : List ℝ} (h : e ≤ d) (hg : gap d xs) :
    gap e xs := by
  unfold gap at *
  exact hg.imp (fun {a b} hab => by linarith)

theorem step_sum {d x : ℝ} {xs : List ℝ}
    (hx : 0 < x) (hg : gap d (x::xs)) :
    (step d (x::xs)).sum =
    (x::xs).sum + 1 - ((xs.length : ℝ)*d + min x d) := by
  rw [step, shifted_cases hx hg]
  by_cases h : d < x
  · simp [h, min_eq_right h.le, sum_shift, Nat.cast_add]
    ring
  · push_neg at h
    simp [not_lt.mpr h, min_eq_left h, sum_shift]
    ring

theorem step_inc {n : ℕ} {x : ℝ} {xs : List ℝ}
    (hn : 0 < n) (hx : 0 < x) (hg : gap (inc n (x::xs)) (x::xs)) :
    inc (n+1) (step (inc n (x::xs)) (x::xs)) =
      inc n (x::xs) - (((x::xs).length : ℝ)*inc n (x::xs) +
      min x (inc n (x::xs)) - 1) / ((n:ℝ)+1) := by
  unfold inc at *
  rw [step_sum hx hg]
  have hn0 : (n:ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hn)
  have hs : (n:ℝ)+1 ≠ 0 := by positivity
  push_cast
  simp only [List.length_cons, Nat.cast_add, Nat.cast_one]
  field_simp
  <;> ring

theorem step_positive {d x : ℝ} {xs : List ℝ} (hd : 0 ≤ d)
    (hp : ∀ a ∈ x::xs, 0 < a ∧ a ≤ 1) :
    ∀ a ∈ step d (x::xs), 0 < a ∧ a ≤ 1 := by
  intro a ha
  rw [step, List.mem_append] at ha
  rcases ha with ha | ha
  · rw [shifted, List.mem_filter] at ha
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha.1
    have h := hp b hb
    constructor
    · simpa using ha.2
    · linarith
  · simp at ha
    subst a
    norm_num

theorem step_gap {d x : ℝ} {xs : List ℝ}
    (hx : 0 < x) (hg : gap d (x::xs))
    (hu : ∀ a ∈ x::xs, a ≤ 1) :
    gap d (step d (x::xs)) := by
  rw [step, shifted_cases hx hg]
  by_cases h : d < x
  · simp only [h, if_true]
    apply append_one_gap (shift_gap hg)
    intro a ha
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha
    have := hu b hb
    linarith
  · simp only [h, if_false]
    have htail : gap d xs := (List.pairwise_cons.mp hg).2
    apply append_one_gap (shift_gap htail)
    intro a ha
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha
    have := hu b (by simp [hb])
    linarith

theorem numeric_high {n t d e y : ℝ}
    (hn : 0 < n+1) (ht : t+1 ≤ n+1)
    (hi : 1 ≤ (t+1)*d) (hy : 0 ≤ y) (he0 : 0 ≤ e)
    (he : e = d - ((t+1)*d-1)/(n+1)) :
    1 ≤ (t+1)*e + min y e := by
  have hh : 0 ≤ (1-(t+1)/(n+1))*((t+1)*d-1) :=
    mul_nonneg (sub_nonneg.mpr ((div_le_iff₀ hn).2 (by simpa using ht))) (sub_nonneg.mpr hi)
  have hident : (t+1)*e-1 = (1-(t+1)/(n+1))*((t+1)*d-1) := by rw [he]; ring
  have hm : 0 ≤ min y e := le_min hy he0
  linarith

theorem numeric_low {n t d e x y : ℝ}
    (hn : 0 < n+1) (ht : t+1 ≤ n+1) (hte : 0 ≤ t+1)
    (hx : x ≤ d) (hy : x ≤ y)
    (hi : 1 ≤ t*d+x)
    (he : e = d - (t*d+x-1)/(n+1)) :
    1 ≤ t*e + min y e := by
  have htt : t ≤ n+1 := by linarith
  have hA : 0 ≤ (1-t/(n+1))*(t*d+x-1) :=
    mul_nonneg (sub_nonneg.mpr ((div_le_iff₀ hn).2 (by simpa using htt))) (sub_nonneg.mpr hi)
  have hident : t*e+x-1 = (1-t/(n+1))*(t*d+x-1) := by rw [he]; ring
  have hupper : t*d+x-1 ≤ (t+1)*d-1 := by linarith
  have hC : 0 ≤ (1-(t+1)/(n+1))*((t+1)*d-1) :=
    mul_nonneg (sub_nonneg.mpr ((div_le_iff₀ hn).2 (by simpa using ht))) (by linarith)
  have hd' : d - ((t+1)*d-1)/(n+1) ≤ e := by
    rw [he]
    linarith [div_le_div_of_nonneg_right hupper hn.le]
  have hD : (t+1)*(d-((t+1)*d-1)/(n+1))-1 =
      (1-(t+1)/(n+1))*((t+1)*d-1) := by ring
  have hE := mul_le_mul_of_nonneg_left hd' hte
  rcases min_choice y e with h | h
  · rw [h]; linarith
  · rw [h]; linarith

theorem valid_step {n : ℕ} {x : ℝ} {xs : List ℝ}
    (h : valid n x xs) :
    ∃ y ys, step (inc n (x::xs)) (x::xs) = y::ys ∧ valid (n+1) y ys ∧
      inc (n+1) (y::ys) ≤ inc n (x::xs) := by
  obtain ⟨hn,hlen,hp,hgap,hi⟩ := h
  let d := inc n (x::xs)
  let e := inc (n+1) (step d (x::xs))
  have hx : 0 < x := (hp x (by simp)).1
  have hd : 0 < d := by
    apply div_pos (sum_positive (by simp) (fun a ha => (hp a ha).1))
    exact_mod_cast hn
  have hp' := step_positive hd.le hp
  have hg' := step_gap hx hgap (fun a ha => (hp a ha).2)
  have he : e = d - (((x::xs).length : ℝ)*d+min x d-1)/((n:ℝ)+1) :=
    step_inc hn hx hgap
  have hen : 0 < (n:ℝ)+1 := by positivity
  have he_le : e ≤ d := by
    rw [he]
    have hh : 0 ≤ ((x::xs).length : ℝ)*d+min x d-1 := sub_nonneg.mpr hi
    linarith [div_nonneg hh hen.le]
  have hne : step d (x::xs) ≠ [] := by simp [step]
  have he0 : 0 < e := by
    unfold e inc
    apply div_pos (sum_positive hne (fun a ha => (hp' a ha).1))
    positivity
  obtain ⟨y,ys,hy⟩ := List.exists_cons_of_ne_nil hne
  have hly : ∀ a ∈ y::ys, 0 < a ∧ a ≤ 1 := by rw [← hy]; exact hp'
  have hgy : gap e (y::ys) := by rw [← hy]; exact gap_mono he_le hg'
  have hey : inc (n+1) (y::ys) = e := by rw [← hy]
  have hlenr : ((x::xs).length : ℝ)+1 ≤ (n:ℝ)+1 := by exact_mod_cast Nat.succ_le_succ hlen
  refine ⟨y,ys,hy, ⟨by omega, ?_, hly, ?_, ?_⟩, ?_⟩
  · rw [← hy, step, shifted_cases hx hgap]
    simp only [List.length_cons] at hlen
    split <;> simp <;> omega
  · rw [hey]; exact hgy
  · rw [hey]
    by_cases hxd : d < x
    · have hylen : (y::ys).length = (x::xs).length+1 := by
        rw [← hy, step, shifted_cases hx hgap]
        simp [show inc n (x::xs) < x from hxd]
      rw [hylen, Nat.cast_add, Nat.cast_one]
      have hhi : 1 ≤ (((x::xs).length : ℝ)+1)*d := by
        rw [min_eq_right hxd.le] at hi
        linarith
      apply numeric_high hen hlenr hhi (hly y (by simp)).1.le he0.le
      rw [he,min_eq_right hxd.le]; ring
    · have hxle : x ≤ d := le_of_not_gt hxd
      have hylen : (y::ys).length = (x::xs).length := by
        rw [← hy, step, shifted_cases hx hgap]
        simp [show ¬ inc n (x::xs) < x from hxd]
      rw [hylen]
      have hyx : x ≤ y := by
        rw [step, shifted_cases hx hgap, if_neg hxd] at hy
        cases xs with
        | nil =>
          simp at hy
          have h := (hp x (by simp)).2
          simpa [← hy.1] using h
        | cons z zs =>
          simp at hy
          have h := (List.pairwise_cons.mp hgap).1 z (by simp)
          rw [← hy.1]
          linarith
      have hhi : 1 ≤ ((x::xs).length : ℝ)*d+x := by
        rw [min_eq_left hxle] at hi; exact hi
      apply numeric_low hen hlenr (by positivity) hxle hyx hhi
      rw [he,min_eq_left hxle]
  · rw [hey]; exact he_le


/-- Ascending list of all gains at the state with n+1 admissible ranks. -/
def gainList (v : ℕ → ℝ) (n : ℕ) : List ℝ :=
  (List.range (n+1)).map (fun k => 1+v k-v n)

def posGains (v : ℕ → ℝ) (n : ℕ) : List ℝ :=
  (gainList v n).filter (fun a => 0 < a)

def diff (v : ℕ → ℝ) (n : ℕ) : ℝ := v (n+1)-v n

theorem sum_pos_eq (xs : List ℝ) :
    (xs.filter (fun a => 0<a)).sum = (xs.map (fun a => max a 0)).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    by_cases h : 0 < a
    · simp [h, max_eq_left h.le, ih]
    · simp [h, max_eq_right (le_of_not_gt h), ih]

theorem posGains_base (v : ℕ → ℝ) : posGains v 0 = [1] := by
  simp [posGains, gainList, List.range_succ]

theorem gainList_succ (v : ℕ → ℝ) (n : ℕ) :
    gainList v (n+1) = (gainList v n).map (fun a => a-diff v n) ++ [1] := by
  unfold gainList diff
  rw [List.range_succ, List.map_append, List.map_map]
  congr 1
  · apply List.map_congr_left
    intro a ha
    simp
  · simp

theorem filter_shift (d : ℝ) (hd : 0 ≤ d) (xs : List ℝ) :
    ((xs.map (fun a => a-d)).filter (fun a => 0<a)) =
      shifted d (xs.filter (fun a => 0<a)) := by
  unfold shifted
  induction xs with
  | nil => simp
  | cons a xs ih =>
    by_cases ha : 0 < a
    · by_cases h : 0 < a-d <;> simp [ha,h,ih]
    · have h : ¬ 0 < a-d := by linarith
      simp [ha,h,ih]

theorem posGains_succ (v : ℕ → ℝ) (n : ℕ) (hd : 0 ≤ diff v n) :
    posGains v (n+1) = step (diff v n) (posGains v n) := by
  unfold posGains step
  rw [gainList_succ, List.filter_append, filter_shift _ hd]
  norm_num

/-- The exact Bellman recursion in gain form. There are n+1 offers at state n+1. -/
def gainBellman (v : ℕ → ℝ) : Prop :=
  ∀ n : ℕ, ((n:ℝ)+1)*diff v n =
    ((gainList v n).map (fun a => max a 0)).sum

/-- This is the customary Peng–Steele recursion, indexed from n=0. -/
def bellman (v : ℕ → ℝ) : Prop :=
  ∀ n : ℕ, ((n:ℝ)+1)*v (n+1) =
    ((List.range (n+1)).map (fun k => max (v n) (1+v k))).sum

theorem sum_max_sub (v : ℕ → ℝ) (n : ℕ) (xs : List ℕ) :
    (xs.map (fun k => max (v n) (1+v k))).sum =
    (xs.map (fun k => max (1+v k-v n) 0)).sum + (xs.length:ℝ)*v n := by
  induction xs with
  | nil => simp
  | cons k xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.cast_add, Nat.cast_one, ih]
    by_cases h : v n ≤ 1+v k
    · rw [max_eq_right h, max_eq_left (by linarith : 0 ≤ 1+v k-v n)]
      ring
    · rw [max_eq_left (le_of_not_ge h), max_eq_right (by linarith : 1+v k-v n ≤ 0)]
      ring

theorem bellman_implies_gain (v : ℕ → ℝ) (hb : bellman v) : gainBellman v := by
  intro n
  have h := hb n
  rw [sum_max_sub, List.length_range, Nat.cast_add, Nat.cast_one] at h
  unfold diff gainList
  rw [List.map_map]
  change ((n:ℝ)+1)*(v (n+1)-v n) = ((List.range (n+1)).map (fun k => max (1+v k-v n) 0)).sum
  linarith

theorem diff_eq_inc (v : ℕ → ℝ) (hb : gainBellman v) (n : ℕ) :
    diff v n = inc (n+1) (posGains v n) := by
  unfold inc posGains
  rw [sum_pos_eq, ← hb]
  have hn : ((n:ℝ)+1) ≠ 0 := by positivity
  push_cast
  field_simp

theorem valid_posGains (v : ℕ → ℝ) (hb : gainBellman v) (n : ℕ) :
    ∃ x xs, posGains v n = x::xs ∧ valid (n+1) x xs := by
  induction n with
  | zero =>
    refine ⟨1,[],posGains_base v,?_⟩
    norm_num [valid, inc, gap]
  | succ n ih =>
    obtain ⟨x,xs,hxs,hv⟩ := ih
    have hd : 0 < diff v n := by
      rw [diff_eq_inc v hb, hxs]
      exact div_pos (sum_positive (by simp) (fun a ha => (hv.2.2.1 a ha).1)) (by positivity)
    obtain ⟨y,ys,hy,hvy,_⟩ := valid_step hv
    refine ⟨y,ys,?_,hvy⟩
    rw [posGains_succ v n hd.le, diff_eq_inc v hb, hxs, hy]

/-- Full all-n discrete concavity of any value function satisfying the exact Bellman recursion. -/
theorem bellman_concavity (v : ℕ → ℝ) (hb : bellman v) (n : ℕ) :
    v (n+2)-v (n+1) ≤ v (n+1)-v n := by
  have hg := bellman_implies_gain v hb
  change diff v (n+1) ≤ diff v n
  obtain ⟨x,xs,hxs,hv⟩ := valid_posGains v hg n
  have hd : 0 < diff v n := by
    rw [diff_eq_inc v hg, hxs]
    exact div_pos (sum_positive (by simp) (fun a ha => (hv.2.2.1 a ha).1)) (by positivity)
  obtain ⟨y,ys,hy,hvy,hle⟩ := valid_step hv
  rw [diff_eq_inc v hg (n+1), diff_eq_inc v hg n, posGains_succ v n hd.le,
    diff_eq_inc v hg n, hxs, hy]
  exact hle

/-- Exact source Eq. (7), with n+1 rather than n and the reverse rank index k. -/
theorem bellman_div_concavity (v : ℕ → ℝ)
    (hb : ∀ n : ℕ, v (n+1) =
      ((List.range (n+1)).map (fun k => max (v n) (1+v k))).sum / ((n:ℝ)+1))
    (n : ℕ) :
    v (n+2)-v (n+1) ≤ v (n+1)-v n := by
  apply bellman_concavity v _ n
  intro k
  have hk : (k:ℝ)+1 ≠ 0 := by positivity
  have H := (eq_div_iff hk).mp (hb k)
  nlinarith

#print axioms bellman_div_concavity
#print axioms bellman_concavity
#print axioms valid_posGains
end
end PengSteele
