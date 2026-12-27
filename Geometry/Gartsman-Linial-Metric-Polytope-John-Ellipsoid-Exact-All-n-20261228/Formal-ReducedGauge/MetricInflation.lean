import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

namespace MetricInflation
noncomputable section
open scoped BigOperators
open Finset

variable {n : ℕ}

structure MetricBox (n : ℕ) where
  d : Fin n → Fin n → ℝ
  diag : ∀ i, d i i = 0
  symm : ∀ i j, d i j = d j i
  nonneg : ∀ i j, 0 ≤ d i j
  upper : ∀ i j, d i j ≤ 1
  triangle : ∀ i j k, d i j ≤ d i k + d k j

def row (d : Fin n → Fin n → ℝ) (i : Fin n) : ℝ := ∑ j, d i j
def mass (d : Fin n → Fin n → ℝ) : ℝ := ∑ i, row d i
def squares (d : Fin n → Fin n → ℝ) : ℝ := ∑ i, ∑ j, (d i j)^2
def rowsquares (d : Fin n → Fin n → ℝ) : ℝ := ∑ i, (row d i)^2

theorem row_nonneg (d : MetricBox n) (i : Fin n) : 0 ≤ row d.d i :=
  Finset.sum_nonneg fun j _ => d.nonneg i j

theorem row_le (d : MetricBox n) (i : Fin n) : row d.d i ≤ (n : ℝ) - 1 := by
  unfold row
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ i), d.diag, add_zero]
  calc
    _ ≤ ∑ j ∈ (Finset.univ : Finset (Fin n)).erase i, (1 : ℝ) :=
      Finset.sum_le_sum fun j _ => d.upper i j
    _ = _ := by have hn : 1 ≤ n := Nat.succ_le_of_lt (Nat.zero_lt_of_lt i.isLt); simp [Finset.card_erase_of_mem, Nat.cast_sub hn]

theorem squares_le_mass (d : MetricBox n) : squares d.d ≤ mass d.d := by
  unfold squares mass row
  apply Finset.sum_le_sum
  intro i hi
  apply Finset.sum_le_sum
  intro j hj
  nlinarith [mul_nonneg (d.nonneg i j) (sub_nonneg.mpr (d.upper i j))]

theorem triangle_row (d : MetricBox n) (i j : Fin n) :
    (n : ℝ) * d.d i j ≤ row d.d i + row d.d j := by
  have h := Finset.sum_le_sum (s := (Finset.univ : Finset (Fin n)))
    (f := fun _ => d.d i j) (g := fun k => d.d i k + d.d k j)
    (fun k _ => d.triangle i j k)
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
    Finset.sum_add_distrib] at h
  simpa only [row, d.symm _ j] using h

theorem triangle_moment (d : MetricBox n) :
    (n : ℝ) * squares d.d ≤ 2 * rowsquares d.d := by
  have h : ∑ i, ∑ j, (n : ℝ) * (d.d i j)^2 ≤
      ∑ i, ∑ j, (row d.d i + row d.d j) * d.d i j := by
    apply Finset.sum_le_sum
    intro i hi
    apply Finset.sum_le_sum
    intro j hj
    have := mul_le_mul_of_nonneg_right (triangle_row d i j) (d.nonneg i j)
    nlinarith
  have lhs : ∑ i, ∑ j, (n : ℝ) * (d.d i j)^2 = (n : ℝ) * squares d.d := by
    simp only [squares, Finset.mul_sum]
  have rhs : ∑ i, ∑ j, (row d.d i + row d.d j) * d.d i j =
      2 * rowsquares d.d := by
    simp only [add_mul, Finset.sum_add_distrib]
    have h1 : ∑ i, ∑ j, row d.d i * d.d i j = rowsquares d.d := by
      simp only [← Finset.mul_sum, rowsquares, row, pow_two]
    have h2 : ∑ i, ∑ j, row d.d j * d.d i j = rowsquares d.d := by
      rw [Finset.sum_comm]
      simpa only [d.symm _ _, ← Finset.mul_sum, rowsquares, row, pow_two]
    rw [h1,h2]
    ring
  rw [lhs,rhs] at h
  exact h

theorem cauchy_rows (d : Fin n → Fin n → ℝ) :
    mass d ^ 2 ≤ (n : ℝ) * rowsquares d := by
  have h : 0 ≤ ∑ i : Fin n, ∑ j : Fin n, (row d i - row d j)^2 :=
    Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg _
  have he : (∑ i : Fin n, ∑ j : Fin n, (row d i - row d j)^2) =
      2 * ((n : ℝ) * rowsquares d - mass d ^ 2) := by
    simp only [sub_sq, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_const,
      Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, Finset.sum_mul, ← Finset.mul_sum]
    simp only [rowsquares, mass]
    rw [← Finset.sum_mul, ← Finset.mul_sum]
    ring
  rw [he] at h
  linarith

def objective (c b : ℝ) (d : Fin n → Fin n → ℝ) : ℝ :=
  squares d - c / ((n : ℝ)-1) * rowsquares d - b * mass d

def cutoff (n : ℕ) : ℝ := (n : ℝ)^2 / 2
def C (η t : ℝ) : ℝ := t / (η+t)
def B (η t : ℝ) : ℝ := 2*(1-t)*η/(η+t)
def J (η t : ℝ) : ℝ := η*(1+t)/(η+t)
def H (η t : ℝ) : ℝ := η*(3*t-1)/(η+t)
def D (η t : ℝ) : ℝ := (t+η-4*η*t)/(η+t)

theorem parameter_facts {η t : ℝ} (he : 1/4 ≤ η) (he' : η ≤ 1/2)
    (ht : 1/3 < t) (ht' : t ≤ 2/5) :
    0 < C η t ∧ 0 < J η t ∧ J η t ≤ 1 ∧ 0 < H η t ∧
      H η t < 3*D η t ∧ H η t ≤ J η t/7 ∧
      1/7 < B η t ∧ 2*C η t+B η t < 13/7 := by
  have hp : 0 < η+t := by linarith
  unfold C B J H D
  refine ⟨div_pos (by linarith) hp, div_pos (mul_pos (by linarith) (by linarith)) hp,
    (div_le_iff₀ hp).2 ?_, div_pos (mul_pos (by linarith) (by linarith)) hp,
    ?_, ?_, (lt_div_iff₀ hp).2 ?_, ?_⟩
  · nlinarith [mul_nonneg (show 0 ≤ t by linarith) (show 0 ≤ 1-η by linarith)]
  · rw [← sub_pos]
    field_simp
    nlinarith [mul_nonneg (sub_nonneg.mpr he') (show 0 ≤ 5*t-4/3 by linarith)]
  · rw [div_div]
    apply (div_le_div_iff₀ hp (by positivity)).2
    nlinarith [mul_nonneg (show 0 ≤ η by linarith) (show 0 ≤ 2-5*t by linarith)]
  · nlinarith [mul_nonneg (show 0 ≤ η-1/4 by linarith) (show 0 ≤ 2*(1-t)-1/7 by linarith)]
  · rw [← sub_pos]
    field_simp
    nlinarith [mul_nonneg (show 0 ≤ η-1/4 by linarith) (show 0 ≤ 2*t-1/7 by linarith)]

def rounded (d : Fin n → Fin n → ℝ) (i j : Fin n) : ℝ :=
  if d i j ≤ 1/2 then 0 else 1

theorem near_binary {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1)
    (h : x*(1-x) ≤ 1/14) : x ≤ 1/7 ∨ 6/7 ≤ x := by
  by_cases hx : x ≤ 1/2
  · left
    nlinarith [mul_nonneg h0 (show 0 ≤ 1/2-x by linarith)]
  · right
    nlinarith [mul_nonneg (show 0 ≤ 1-x by linarith) (show 0 ≤ x-1/2 by linarith)]

theorem coordinate_deficit (d : MetricBox n) (i j : Fin n) :
    d.d i j * (1-d.d i j) ≤ mass d.d - squares d.d := by
  have he : mass d.d - squares d.d = ∑ k, ∑ l, d.d k l * (1-d.d k l) := by
    unfold mass squares row
    rw [← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro k hk
    rw [← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro l hl
    ring
  rw [he]
  calc
    _ ≤ ∑ l, d.d i l * (1-d.d i l) :=
      Finset.single_le_sum (f := fun l => d.d i l * (1-d.d i l))
        (fun l _ => mul_nonneg (d.nonneg i l) (sub_nonneg.mpr (d.upper i l))) (Finset.mem_univ j)
    _ ≤ _ := Finset.single_le_sum
      (fun k _ => Finset.sum_nonneg fun l _ => mul_nonneg (d.nonneg k l) (sub_nonneg.mpr (d.upper k l)))
      (Finset.mem_univ i)

theorem rounded_valid (d : MetricBox n)
    (h : ∀ i j, d.d i j ≤ 1/7 ∨ 6/7 ≤ d.d i j) :
    ∃ y : MetricBox n, y.d = rounded d.d := by
  refine ⟨⟨rounded d.d, ?_, ?_, ?_, ?_, ?_⟩, rfl⟩
  · intro i
    simp [rounded, d.diag]
  · intro i j
    simp [rounded, d.symm i j]
  · intro i j
    unfold rounded
    split <;> norm_num
  · intro i j
    unfold rounded
    split <;> norm_num
  · intro i j k
    unfold rounded
    split_ifs with hij hik hkj <;> try norm_num
    have hp : 6/7 ≤ d.d i j := (h i j).resolve_left (by linarith)
    have hq : d.d i k ≤ 1/7 := (h i k).resolve_right (by linarith)
    have hr : d.d k j ≤ 1/7 := (h k j).resolve_right (by linarith)
    linarith [d.triangle i j k]

theorem objective_diff (c b : ℝ) (d e : Fin n → Fin n → ℝ) :
    objective c b e - objective c b d =
      ∑ i, ∑ j, (e i j - d i j) *
        (e i j + d i j - b - c/((n : ℝ)-1)*(row e i+row d i)) := by
  symm
  calc
    _ = ∑ i, ((∑ j, ((e i j)^2 - (d i j)^2)) -
        (b+c/((n:ℝ)-1)*(row e i+row d i))*(row e i-row d i)) := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [show row e i - row d i = ∑ j, (e i j-d i j) by simp [row, Finset.sum_sub_distrib]]
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro j hj
      ring
    _ = objective c b e - objective c b d := by
      unfold objective squares mass rowsquares
      have he : ∀ i, (b+c/((n:ℝ)-1)*(row e i+row d i))*(row e i-row d i) =
          b*(row e i-row d i)+c/((n:ℝ)-1)*((row e i)^2-(row d i)^2) := by intro i; ring
      simp only [he, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum]
      ring

theorem envelope {c b j h de : ℝ} (d : MetricBox n) (hn : 2 ≤ n)
    (hc : 0 ≤ c)
    (hj : j = 1-c*(n:ℝ)/(2*((n:ℝ)-1)))
    (hh : h = j-b)
    (hd : de = c*(n:ℝ)/((n:ℝ)-1)+b-1) :
    objective c b d.d ≤ h*mass d.d-j*(mass d.d-squares d.d) ∧
    objective c b d.d ≤ h*cutoff n-de*(mass d.d-cutoff n) -
      (mass d.d-squares d.d) := by
  have hn' : (2:ℝ) ≤ n := by exact_mod_cast hn
  have hp : 0 < (n:ℝ)-1 := by linarith
  have hpc : 0 ≤ c/((n:ℝ)-1) := div_nonneg hc hp.le
  have h1 := mul_le_mul_of_nonneg_left (triangle_moment d) hpc
  have h2 := mul_le_mul_of_nonneg_left (cauchy_rows d.d) hpc
  have h3 := mul_nonneg hc (sq_nonneg (mass d.d - cutoff n))
  constructor
  · unfold objective
    rw [hh,hj]
    field_simp at h1 ⊢
    nlinarith
  · unfold objective
    rw [hh,hj,hd]
    unfold cutoff at *
    field_simp at h2 ⊢
    nlinarith

theorem small_deficit {c b j h de K : ℝ} (d : MetricBox n) (hn : 2 ≤ n)
    (hc : 0 ≤ c)
    (hj : j = 1-c*(n:ℝ)/(2*((n:ℝ)-1))) (hh : h = j-b)
    (hd : de = c*(n:ℝ)/((n:ℝ)-1)+b-1)
    (hj0 : 0 < j) (hj1 : j ≤ 1) (hh0 : 0 ≤ h) (hd0 : 0 ≤ de)
    (hK : cutoff n-1/2 ≤ K)
    (hmax : h*K ≤ objective c b d.d) :
    j*(mass d.d-squares d.d) ≤ h/2 := by
  obtain ⟨h1,h2⟩ := envelope d hn hc hj hh hd
  have hnneg := sub_nonneg.mpr (squares_le_mass d)
  have hk := mul_le_mul_of_nonneg_left hK hh0
  by_cases hm : mass d.d ≤ cutoff n
  · nlinarith [mul_le_mul_of_nonneg_left hm hh0]
  · nlinarith [mul_nonneg hd0 (show 0 ≤ mass d.d-cutoff n by linarith),
      mul_nonneg (show 0 ≤ 1-j by linarith) hnneg]

theorem rounding_improves {c b : ℝ} (d e : MetricBox n) (hn : 2 ≤ n)
    (hc : 0 ≤ c) (hb : 1/7 < b) (hcb : 2*c+b < 13/7)
    (he : e.d = rounded d.d)
    (hnear : ∀ i j, d.d i j ≤ 1/7 ∨ 6/7 ≤ d.d i j)
    (hne : d.d ≠ e.d) :
    objective c b d.d < objective c b e.d := by
  have hn' : (2:ℝ) ≤ n := by exact_mod_cast hn
  have hp : 0 < (n:ℝ)-1 := by linarith
  have hcp : 0 ≤ c/((n:ℝ)-1) := div_nonneg hc hp.le
  let term := fun i j => (e.d i j-d.d i j) *
      (e.d i j+d.d i j-b-c/((n:ℝ)-1)*(row e.d i+row d.d i))
  have sign : ∀ i j, 0 ≤ term i j ∧ (d.d i j ≠ e.d i j → 0 < term i j) := by
    intro i j
    have hrs : 0 ≤ c/((n:ℝ)-1)*(row e.d i+row d.d i) :=
      mul_nonneg hcp (add_nonneg (row_nonneg e i) (row_nonneg d i))
    have hru : c/((n:ℝ)-1)*(row e.d i+row d.d i) ≤ 2*c := by
      calc
        _ ≤ c/((n:ℝ)-1)*(2*((n:ℝ)-1)) :=
          mul_le_mul_of_nonneg_left (by linarith [row_le e i,row_le d i]) hcp
        _ = _ := by field_simp <;> ring
    rcases hnear i j with hl | hu
    · have hz : e.d i j = 0 := by rw [he]; unfold rounded; rw [if_pos (show d.d i j ≤ 1/2 by linarith)]
      have hh : e.d i j+d.d i j-b-c/((n:ℝ)-1)*(row e.d i+row d.d i) < 0 := by linarith
      refine ⟨mul_nonneg_of_nonpos_of_nonpos (by linarith [d.nonneg i j]) hh.le, ?_⟩
      intro hne
      exact mul_pos_of_neg_of_neg (by rw [hz] at hne; linarith [lt_of_le_of_ne (d.nonneg i j) (Ne.symm hne)]) hh
    · have hz : e.d i j = 1 := by rw [he]; unfold rounded; rw [if_neg (show ¬ d.d i j ≤ 1/2 by linarith)]
      have hh : 0 < e.d i j+d.d i j-b-c/((n:ℝ)-1)*(row e.d i+row d.d i) := by linarith
      refine ⟨mul_nonneg (by linarith [d.upper i j]) hh.le, ?_⟩
      intro hne
      exact mul_pos (by rw [hz] at hne; linarith [lt_of_le_of_ne (d.upper i j) hne]) hh
  have hnex : ∃ i j, d.d i j ≠ e.d i j := by
    by_contra! h
    exact hne (funext fun i => funext fun j => h i j)
  obtain ⟨i,j,hij⟩ := hnex
  have hpos : 0 < ∑ i, ∑ j, term i j := by
    calc
      0 < term i j := (sign i j).2 hij
      _ ≤ ∑ k, term i k := Finset.single_le_sum (fun k _ => (sign i k).1) (Finset.mem_univ j)
      _ ≤ _ := Finset.single_le_sum (fun k _ => Finset.sum_nonneg fun l _ => (sign k l).1) (Finset.mem_univ i)
  have heq := objective_diff c b d.d e.d
  change objective c b e.d-objective c b d.d = ∑ i, ∑ j, term i j at heq
  linarith

theorem maximizing_binary {c b j h de K : ℝ} (d : MetricBox n) (hn : 2 ≤ n)
    (hc : 0 ≤ c)
    (hj : j = 1-c*(n:ℝ)/(2*((n:ℝ)-1))) (hh : h = j-b)
    (hd : de = c*(n:ℝ)/((n:ℝ)-1)+b-1)
    (hj0 : 0 < j) (hj1 : j ≤ 1) (hh0 : 0 ≤ h) (hd0 : 0 ≤ de)
    (hH : h ≤ j/7) (hb : 1/7 < b) (hcb : 2*c+b < 13/7)
    (hK : cutoff n-1/2 ≤ K)
    (hmax : h*K ≤ objective c b d.d)
    (hopt : ∀ e : MetricBox n, objective c b e.d ≤ objective c b d.d) :
    ∀ i j, d.d i j = 0 ∨ d.d i j = 1 := by
  have hdif := small_deficit d hn hc hj hh hd hj0 hj1 hh0 hd0 hK hmax
  have hδ : mass d.d-squares d.d ≤ 1/14 := by
    by_contra! hbad
    nlinarith [mul_lt_mul_of_pos_left hbad hj0]
  have hnear : ∀ i j, d.d i j ≤ 1/7 ∨ 6/7 ≤ d.d i j := fun i j =>
    near_binary (d.nonneg i j) (d.upper i j) ((coordinate_deficit d i j).trans hδ)
  obtain ⟨e,he⟩ := rounded_valid d hnear
  have heq : d.d = e.d := by
    by_contra hne
    exact (not_lt_of_ge (hopt e)) (rounding_improves d e hn hc hb hcb he hnear hne)
  intro i j
  rw [heq,he]
  unfold rounded
  split <;> simp

def cut (a : Fin n → Bool) : MetricBox n where
  d i j := if a i = a j then 0 else 1
  diag i := by simp
  symm i j := by simp [eq_comm]
  nonneg i j := by split <;> norm_num
  upper i j := by split <;> norm_num
  triangle i j k := by
    cases hi : a i <;> cases hj : a j <;> cases hk : a k <;> simp [hi,hj,hk]

theorem cut_binary (a : Fin n → Bool) (i j : Fin n) :
    (cut a).d i j = 0 ∨ (cut a).d i j = 1 := by
  by_cases h : a i = a j <;> simp [cut,h]

theorem binary_squares (d : Fin n → Fin n → ℝ)
    (h : ∀ i j, d i j = 0 ∨ d i j = 1) : squares d = mass d := by
  unfold squares mass row
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  rcases h i j with h0 | h1
  · simp [h0]
  · simp [h1]

theorem binary_mass_even (d : MetricBox n) (h : ∀ i j, d.d i j = 0 ∨ d.d i j = 1) :
    ∃ k : ℕ, mass d.d = 2*(k:ℝ) := by
  induction n with
  | zero => exact ⟨0, by simp [mass,row]⟩
  | succ n ih =>
    let e : MetricBox n := ⟨fun i j => d.d i.succ j.succ, fun i => d.diag _,
      fun i j => d.symm _ _, fun i j => d.nonneg _ _, fun i j => d.upper _ _,
      fun i j k => d.triangle _ _ _⟩
    obtain ⟨k,hk⟩ := ih e (fun i j => h _ _)
    let S : Finset (Fin n) := Finset.univ.filter fun i => d.d 0 i.succ = 1
    have hs : ∑ i : Fin n, d.d 0 i.succ = S.card := by
      calc
        _ = ∑ i : Fin n, if d.d 0 i.succ = 1 then (1:ℝ) else 0 := by
          apply Finset.sum_congr rfl
          intro i hi
          rcases h 0 i.succ with h0 | h1
          · simp [h0]
          · simp [h1]
        _ = _ := by simp [S, Finset.sum_filter]
    refine ⟨k+S.card, ?_⟩
    unfold mass row at *
    rw [Fin.sum_univ_succ]
    simp only [Fin.sum_univ_succ, d.diag, zero_add, Finset.sum_add_distrib]
    have hl : ∑ i : Fin n, d.d i.succ 0 = S.card := by simpa only [d.symm _ 0] using hs
    change ∑ i : Fin n, ∑ j : Fin n, d.d i.succ j.succ = 2*(k:ℝ) at hk
    rw [hs,hl,hk]
    push_cast
    ring

theorem triangle_slack_sum (d : MetricBox n) :
    ∑ i, ∑ j, ∑ k, d.d i j * (d.d i k+d.d k j-d.d i j) =
      2*rowsquares d.d-(n:ℝ)*squares d.d := by
  have h : ∀ i j, ∑ k, d.d i j * (d.d i k+d.d k j-d.d i j) =
      d.d i j*(row d.d i+row d.d j-(n:ℝ)*d.d i j) := by
    intro i j
    rw [← Finset.mul_sum]
    simp only [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_const,
      Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, row]
    congr 3
    apply Finset.sum_congr rfl
    intro k hk
    exact d.symm _ _
  simp only [h]
  have he : ∀ i j, d.d i j*(row d.d i+row d.d j-(n:ℝ)*d.d i j) =
      row d.d i*d.d i j + row d.d j*d.d i j - (n:ℝ)*(d.d i j)^2 := by intro i j; ring
  simp only [he,Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.mul_sum]
  have h1 : ∑ i, row d.d i * ∑ j, d.d i j = rowsquares d.d := by
    simp only [rowsquares,row,pow_two]
  have h2 : ∑ i, ∑ j, row d.d j*d.d i j = rowsquares d.d := by
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum,d.symm _ _,rowsquares,row,pow_two]
  rw [h1,h2]
  simp only [squares]
  ring

theorem triangle_equality_local (d : MetricBox n)
    (he : (n:ℝ)*squares d.d = 2*rowsquares d.d) (i j k : Fin n) :
    d.d i j*(d.d i k+d.d k j-d.d i j) = 0 := by
  have hz := triangle_slack_sum d
  rw [← he,sub_self] at hz
  have hp := fun i j k => mul_nonneg (d.nonneg i j) (sub_nonneg.mpr (d.triangle i j k))
  have hl : d.d i j*(d.d i k+d.d k j-d.d i j) ≤
      ∑ i, ∑ j, ∑ k, d.d i j*(d.d i k+d.d k j-d.d i j) := by
    calc
      _ ≤ ∑ k, d.d i j*(d.d i k+d.d k j-d.d i j) :=
        Finset.single_le_sum (fun k _ => hp i j k) (Finset.mem_univ k)
      _ ≤ ∑ j, ∑ k, d.d i j*(d.d i k+d.d k j-d.d i j) :=
        Finset.single_le_sum (fun j _ => Finset.sum_nonneg fun k _ => hp i j k) (Finset.mem_univ j)
      _ ≤ _ := Finset.single_le_sum (fun i _ => Finset.sum_nonneg fun j _ => Finset.sum_nonneg fun k _ => hp i j k)
        (Finset.mem_univ i)
  linarith [hp i j k]

theorem cut_slack (a : Fin n → Bool) (i j k : Fin n) :
    (cut a).d i j*((cut a).d i k+(cut a).d k j-(cut a).d i j)=0 := by
  change (if a i = a j then (0:ℝ) else 1) *
    ((if a i = a k then 0 else 1)+(if a k = a j then 0 else 1) -
      (if a i = a j then 0 else 1)) = 0
  cases hi : a i <;> cases hj : a j <;> cases hk : a k <;> simp [hi,hj,hk]

theorem cut_triangle_equality (a : Fin n → Bool) :
    (n:ℝ)*squares (cut a).d = 2*rowsquares (cut a).d := by
  have h := triangle_slack_sum (cut a)
  simp only [cut_slack,Finset.sum_const_zero] at h
  linarith

def trueSet (a : Fin n → Bool) : Finset (Fin n) :=
  Finset.univ.filter (fun i => a i = true)
def falseSet (a : Fin n → Bool) : Finset (Fin n) :=
  Finset.univ.filter (fun i => a i = false)

theorem card_parts (a : Fin n → Bool) : (trueSet a).card+(falseSet a).card=n := by
  have hd : Disjoint (trueSet a) (falseSet a) := by
    rw [Finset.disjoint_left]
    intro i hi hj
    simp [trueSet,falseSet] at hi hj
    simp_all
  have he : trueSet a ∪ falseSet a = Finset.univ := by
    ext i
    cases h : a i <;> simp [trueSet,falseSet,h]
  rw [← Finset.card_union_of_disjoint hd,he]
  simp

theorem row_cut (a : Fin n → Bool) (i : Fin n) :
    row (cut a).d i = if a i then ((falseSet a).card:ℝ) else ((trueSet a).card:ℝ) := by
  cases hi : a i
  · simp only [row,cut,hi,Bool.false_eq_true,if_false]
    have he : ∀ j, (if false = a j then (0:ℝ) else 1) = if a j = true then 1 else 0 := by
      intro j
      cases ha : a j <;> simp [ha]
    change (∑ j : Fin n, if false = a j then (0:ℝ) else 1) = _
    simp only [he]
    simp [trueSet]
  · simp only [row,cut,hi,if_true]
    have he : ∀ j, (if true = a j then (0:ℝ) else 1) = if a j = false then 1 else 0 := by
      intro j
      cases ha : a j <;> simp [ha]
    change (∑ j : Fin n, if true = a j then (0:ℝ) else 1) = _
    simp only [he]
    simp [falseSet]

theorem cut_mass (a : Fin n → Bool) :
    mass (cut a).d = 2*((trueSet a).card:ℝ)*(falseSet a).card := by
  unfold mass
  simp only [row_cut]
  have he : ∀ i : Fin n, (if a i then ((falseSet a).card:ℝ) else ((trueSet a).card:ℝ)) =
      (if a i = true then ((falseSet a).card:ℝ) else (0:ℝ))+
      (if a i = false then ((trueSet a).card:ℝ) else (0:ℝ)) := by
    intro i
    cases hi : a i <;> simp [hi]
  simp only [he,Finset.sum_add_distrib]
  rw [← Finset.sum_filter,← Finset.sum_filter]
  simp [trueSet,falseSet]
  ring

theorem cut_objective {c b j h : ℝ} (a : Fin n → Bool) (hn : 2 ≤ n)
    (hj : j=1-c*(n:ℝ)/(2*((n:ℝ)-1))) (hh : h=j-b) :
    objective c b (cut a).d = h*mass (cut a).d := by
  have hsq := binary_squares _ (cut_binary a)
  have hrow := cut_triangle_equality a
  rw [hsq] at hrow
  unfold objective
  rw [hsq,hh,hj]
  have hn' : (2:ℝ) ≤ n := by exact_mod_cast hn
  have hp : 0 < (n:ℝ)-1 := by linarith
  field_simp
  nlinarith [congrArg (fun x : ℝ => c*x) hrow]

theorem binary_cut_of_equality (d : MetricBox n) (p : Fin n)
    (hb : ∀ i j, d.d i j = 0 ∨ d.d i j = 1)
    (he : (n:ℝ)*squares d.d = 2*rowsquares d.d) :
    ∃ a : Fin n → Bool, d.d = (cut a).d := by
  let a := fun i => decide (d.d p i = 1)
  refine ⟨a,funext fun i => funext fun j => ?_⟩
  rcases hb p i with hi | hi <;> rcases hb p j with hj | hj <;>
    rcases hb i j with hij | hij
  all_goals
    simp only [cut,a,hi,hj,hij,decide_true,decide_false]
    try norm_num
    try linarith [d.triangle i j p,d.symm i p]
    try linarith [d.triangle p i j,d.symm j i]
    try linarith [d.triangle p j i]
    all_goals (have h := triangle_equality_local d he i j p; rw [d.symm i p,hi,hj,hij] at h; norm_num at h)

def balancedMass (n : ℕ) : ℝ := 2*((n/2:ℕ):ℝ)*((n-n/2:ℕ):ℝ)

theorem balancedMass_gap (n : ℕ) :
    cutoff n-1/2 ≤ balancedMass n ∧ balancedMass n ≤ cutoff n := by
  have hmod : n%2 < 2 := Nat.mod_lt _ (by decide)
  have hn := Nat.mod_add_div n 2
  have hsub : n/2 ≤ n := Nat.div_le_self _ _
  have he : (n:ℝ) = 2*(n/2:ℕ)+((n%2:ℕ):ℝ) := by exact_mod_cast (by omega : n=2*(n/2)+n%2)
  unfold cutoff balancedMass
  rw [Nat.cast_sub hsub]
  have hcases : n%2=0 ∨ n%2=1 := by omega
  rcases hcases with hz | hz
  · rw [hz] at he
    push_cast at he
    constructor <;> nlinarith
  · rw [hz] at he
    push_cast at he
    constructor <;> nlinarith

theorem balanced_exists (n : ℕ) :
    ∃ a : Fin n → Bool, (trueSet a).card=n/2 ∧ (falseSet a).card=n-n/2 := by
  obtain ⟨S,hS,hcard⟩ := Finset.exists_subset_card_eq (s := (Finset.univ : Finset (Fin n)))
    (n := n/2) (by simp; exact Nat.div_le_self _ _)
  let a := fun i : Fin n => decide (i ∈ S)
  have he : trueSet a = S := by ext i; simp [trueSet,a]
  refine ⟨a,by rw [he,hcard],?_⟩
  have hs := card_parts a
  rw [he,hcard] at hs
  omega

theorem binary_upper {c b j h de : ℝ} (d : MetricBox n) (hn : 2 ≤ n)
    (hc : 0 ≤ c)
    (hj : j = 1-c*(n:ℝ)/(2*((n:ℝ)-1))) (hh : h = j-b)
    (hd : de = c*(n:ℝ)/((n:ℝ)-1)+b-1)
    (hh0 : 0 < h) (hde : h < 3*de)
    (hb : ∀ i j, d.d i j=0 ∨ d.d i j=1) :
    objective c b d.d ≤ h*balancedMass n ∧
      (h*balancedMass n ≤ objective c b d.d → mass d.d=balancedMass n) := by
  obtain ⟨h1,h2⟩ := envelope d hn hc hj hh hd
  rw [binary_squares _ hb,sub_self,mul_zero,sub_zero] at h1
  rw [binary_squares _ hb,sub_self,sub_zero] at h2
  obtain ⟨k,hk⟩ := binary_mass_even d hb
  obtain ⟨hg1,hg2⟩ := balancedMass_gap n
  by_cases hm : mass d.d ≤ balancedMass n
  · refine ⟨h1.trans (mul_le_mul_of_nonneg_left hm hh0.le),?_⟩
    intro hv
    by_contra hne
    have hlt := lt_of_le_of_ne hm hne
    nlinarith [mul_lt_mul_of_pos_left hlt hh0]
  · have hmass : balancedMass n + 2 ≤ mass d.d := by
      have hnat : (n/2)*(n-n/2) < k := by
        rw [hk,balancedMass] at hm
        by_contra! hl
        have hcast : (k:ℝ) ≤ (↑((n/2)*(n-n/2)):ℝ) := by exact_mod_cast hl
        push_cast at hcast
        linarith
      have hcast : (((n/2)*(n-n/2)+1:ℕ):ℝ) ≤ (k:ℝ) := by exact_mod_cast hnat
      rw [hk,balancedMass]
      push_cast at hcast
      linarith
    have hd0 : 0 < de := by linarith
    have hmarg : cutoff n+3/2 ≤ mass d.d := by linarith
    have hA := mul_le_mul_of_nonneg_left hmarg hd0.le
    have hB := mul_le_mul_of_nonneg_left hg1 hh0.le
    have hf : objective c b d.d < h*balancedMass n := by nlinarith
    exact ⟨hf.le,fun hx => (not_lt_of_ge hx hf).elim⟩

theorem parameter_identities (n : ℕ) (hn : 3 ≤ n)
    {η t : ℝ} (heta : η=((n:ℝ)-2)/(2*((n:ℝ)-1))) (ht : 1/3 < t) :
    J η t = 1-C η t*(n:ℝ)/(2*((n:ℝ)-1)) ∧
    H η t = J η t-B η t ∧
    D η t = C η t*(n:ℝ)/((n:ℝ)-1)+B η t-1 := by
  have hn' : (3:ℝ) ≤ n := by exact_mod_cast hn
  have hp : 0 < (n:ℝ)-1 := by linarith
  have hη : 0 ≤ η := by rw [heta]; exact div_nonneg (by linarith) (by positivity)
  have hsum : 0 < η+t := by linarith
  have hh := (eq_div_iff (by positivity : 2*((n:ℝ)-1) ≠ 0)).1 heta
  unfold C B J H D
  constructor
  · field_simp
    nlinarith [congrArg (fun x : ℝ => t*x) hh]
  constructor
  · field_simp <;> ring
  · field_simp
    nlinarith [congrArg (fun x : ℝ => t*x) hh]

theorem eta_bounds (n : ℕ) (hn : 3 ≤ n) :
    1/4 ≤ ((n:ℝ)-2)/(2*((n:ℝ)-1)) ∧ ((n:ℝ)-2)/(2*((n:ℝ)-1)) ≤ 1/2 := by
  have hn' : (3:ℝ) ≤ n := by exact_mod_cast hn
  have hp : 0 < 2*((n:ℝ)-1) := by linarith
  constructor
  · apply (le_div_iff₀ hp).2
    linarith
  · apply (div_le_iff₀ hp).2
    linarith

theorem actual_optimizer {n : ℕ} (hn : 3 ≤ n) (t : ℝ)
    (ht : 1/3 < t) (ht' : t ≤ 2/5) (d : MetricBox n) :
    let η := ((n:ℝ)-2)/(2*((n:ℝ)-1))
    objective (C η t) (B η t) d.d ≤ H η t * balancedMass n ∧
    (objective (C η t) (B η t) d.d = H η t * balancedMass n ↔
      ∃ a : Fin n → Bool, d.d=(cut a).d ∧ mass (cut a).d=balancedMass n) := by
  dsimp
  let η := ((n:ℝ)-2)/(2*((n:ℝ)-1))
  let c := C η t
  let b := B η t
  let j := J η t
  let h := H η t
  let de := D η t
  change objective c b d.d ≤ h*balancedMass n ∧
    (objective c b d.d = h*balancedMass n ↔ _)
  obtain ⟨he,he'⟩ := eta_bounds n hn
  obtain ⟨hc,hj0,hj1,hh0,hde,hH,hb,hcb⟩ := parameter_facts he he' ht ht'
  obtain ⟨hj,hh,hd⟩ := parameter_identities n hn (η:=η) rfl ht
  have hD : 0 ≤ de := by change 0 ≤ D η t; linarith
  have hg := (balancedMass_gap n).1
  have hbinary : ∀ e : MetricBox n, (∀ i j, e.d i j=0 ∨ e.d i j=1) →
      objective c b e.d ≤ h*balancedMass n ∧
      (h*balancedMass n ≤ objective c b e.d → mass e.d=balancedMass n) :=
    fun e he => binary_upper e (by omega) hc.le hj hh hd hh0 hde he
  have hnearOpt : h*balancedMass n ≤ objective c b d.d →
      (∀ i j, d.d i j=0 ∨ d.d i j=1) := by
    intro hm
    have hdif := small_deficit d (by omega) hc.le hj hh hd hj0 hj1 hh0.le hD hg hm
    have hδ : mass d.d-squares d.d ≤ 1/14 := by
      by_contra! hbad
      have hhbad := mul_lt_mul_of_pos_left hbad hj0
      nlinarith
    have hnear : ∀ i j, d.d i j ≤ 1/7 ∨ 6/7 ≤ d.d i j := fun i j =>
      near_binary (d.nonneg i j) (d.upper i j) ((coordinate_deficit d i j).trans hδ)
    obtain ⟨e,he⟩ := rounded_valid d hnear
    have heb : ∀ i j, e.d i j=0 ∨ e.d i j=1 := by
      intro i j; rw [he]; unfold rounded; split <;> simp
    have heq : d.d = e.d := by
      by_contra hne
      have hlt := rounding_improves d e (by omega) hc.le hb hcb he hnear hne
      linarith [(hbinary e heb).1]
    rw [heq]
    exact heb
  constructor
  · by_contra! hm
    exact (not_lt_of_ge (hbinary d (hnearOpt hm.le)).1) hm
  constructor
  · intro hm
    have hbin := hnearOpt hm.ge
    have hmass := (hbinary d hbin).2 hm.ge
    have hsq := binary_squares _ hbin
    have hrow := triangle_moment d
    have heq : (n:ℝ)*squares d.d = 2*rowsquares d.d := by
      have hnR : (3:ℝ) ≤ n := by exact_mod_cast hn
      have hpos : 0 < (n:ℝ)-1 := by linarith
      have hcc : 0 < c := hc
      have hobj : objective c b d.d = h*mass d.d := by rw [hm,hmass]
      unfold objective at hobj
      rw [hsq] at hobj
      have hhh : h = 1-c*(n:ℝ)/(2*((n:ℝ)-1))-b := by change H η t = 1-C η t*(n:ℝ)/(2*((n:ℝ)-1))-B η t; rw [hh,hj]
      rw [hhh] at hobj
      field_simp at hobj
      rw [hsq]
      have hprod : c*((n:ℝ)*mass d.d-2*rowsquares d.d)=0 := by nlinarith
      have hzero := (mul_eq_zero.mp hprod).resolve_left hcc.ne'
      linarith
    obtain ⟨a,ha⟩ := binary_cut_of_equality d ⟨0,by omega⟩ hbin heq
    exact ⟨a,ha,by rw [← ha,hmass]⟩
  · rintro ⟨a,ha,hm⟩
    rw [ha,cut_objective a (by omega) hj hh,hm]

theorem balanced_class_sizes (a : Fin n → Bool)
    (hm : mass (cut a).d = balancedMass n) :
    ((trueSet a).card=n/2 ∧ (falseSet a).card=n-n/2) ∨
    ((falseSet a).card=n/2 ∧ (trueSet a).card=n-n/2) := by
  let u := (trueSet a).card
  let v := (falseSet a).card
  have hs : u+v=n := card_parts a
  have hsR : (u:ℝ)+(v:ℝ)=n := by exact_mod_cast hs
  have hval : 2*(u:ℝ)*v=balancedMass n := by simpa only [cut_mass] using hm
  have hb := (balancedMass_gap n).1
  have hsq : ((u:ℝ)-(v:ℝ))^2 ≤ 1 := by
    unfold cutoff at hb
    rw [← hval] at hb
    nlinarith [congrArg (fun x : ℝ => x^2) hsR]
  have hle : (u:ℝ) ≤ (v:ℝ)+1 := by
    by_contra! hbad
    nlinarith [mul_pos (show 0 < (u:ℝ)-(v:ℝ)-1 by linarith)
      (show 0 < (u:ℝ)-(v:ℝ)+1 by linarith)]
  have hge : (v:ℝ) ≤ (u:ℝ)+1 := by
    by_contra! hbad
    nlinarith [mul_pos (show 0 < (v:ℝ)-(u:ℝ)-1 by linarith)
      (show 0 < (v:ℝ)-(u:ℝ)+1 by linarith)]
  have hleN : u≤v+1 := by exact_mod_cast hle
  have hgeN : v≤u+1 := by exact_mod_cast hge
  change (u=n/2 ∧ v=n-n/2) ∨ (v=n/2 ∧ u=n-n/2)
  omega

theorem exact_balanced_maximum (n : ℕ) (hn : 3 ≤ n) (t : ℝ)
    (ht : 1/3 < t) (ht' : t ≤ 2/5) :
    let η := ((n:ℝ)-2)/(2*((n:ℝ)-1))
    (∃ d : MetricBox n, objective (C η t) (B η t) d.d = H η t*balancedMass n) ∧
    ∀ d : MetricBox n, objective (C η t) (B η t) d.d ≤ H η t*balancedMass n ∧
      (objective (C η t) (B η t) d.d = H η t*balancedMass n ↔
        ∃ a : Fin n → Bool, d.d=(cut a).d ∧
          (((trueSet a).card=n/2 ∧ (falseSet a).card=n-n/2) ∨
           ((falseSet a).card=n/2 ∧ (trueSet a).card=n-n/2))) := by
  dsimp
  obtain ⟨a,ha,hb⟩ := balanced_exists n
  have hc : mass (cut a).d=balancedMass n := by rw [cut_mass,ha,hb,balancedMass]
  refine ⟨⟨cut a,(actual_optimizer hn t ht ht' (cut a)).2.2 ⟨a,rfl,hc⟩⟩,?_⟩
  intro d
  obtain ⟨hupper,heq⟩ := actual_optimizer hn t ht ht' d
  refine ⟨hupper,?_⟩
  constructor
  · intro h
    obtain ⟨a,ha,hm⟩ := heq.1 h
    exact ⟨a,ha,balanced_class_sizes a hm⟩
  · rintro ⟨a,ha,h⟩
    apply heq.2
    refine ⟨a,ha,?_⟩
    rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
    · rw [cut_mass,balancedMass,h1,h2]
    · rw [cut_mass,balancedMass,h1,h2]
      ring

/-- The source gauge after its orthogonal-projection cancellation.  The
    identification with the actual John ellipsoid is an external premise,
    not a claim that this formula itself defines that ellipsoid. -/
def reducedGauge (t : ℝ) (d : MetricBox n) : ℝ :=
  let η := ((n:ℝ)-2)/(2*((n:ℝ)-1))
  let N := (n:ℝ)*((n:ℝ)-1)/2
  (objective (C η t) (B η t) d.d / 2 + N*(1-C η t)*(1-t)^2) /
    (t*(1-t)*η/(η+t))

theorem reducedGauge_exact_value (n : ℕ) (hn : 3 ≤ n) (t : ℝ)
    (ht : 1/3 < t) (ht' : t ≤ 2/5) (d : MetricBox n) :
    reducedGauge t d ≤
      ((n:ℝ)*((n:ℝ)-1)/2*(1-t)^2+(3*t-1)*balancedMass n/2)/(t*(1-t)) ∧
    (reducedGauge t d =
      ((n:ℝ)*((n:ℝ)-1)/2*(1-t)^2+(3*t-1)*balancedMass n/2)/(t*(1-t)) ↔
        ∃ a : Fin n → Bool, d.d=(cut a).d ∧
          (((trueSet a).card=n/2 ∧ (falseSet a).card=n-n/2) ∨
           ((falseSet a).card=n/2 ∧ (trueSet a).card=n-n/2))) := by
  let η := ((n:ℝ)-2)/(2*((n:ℝ)-1))
  let N := (n:ℝ)*((n:ℝ)-1)/2
  let q := t*(1-t)*η/(η+t)
  have hη : 0 < η := by have := (eta_bounds n hn).1; dsimp [η]; linarith
  have hsum : 0 < η+t := by linarith
  have hq : 0 < q := by
    apply div_pos (mul_pos (mul_pos (by linarith) (by linarith)) hη) hsum
  have he : ((H η t*balancedMass n/2+N*(1-C η t)*(1-t)^2)/q) =
      (N*(1-t)^2+(3*t-1)*balancedMass n/2)/(t*(1-t)) := by
    dsimp [q]
    unfold H C
    field_simp
    <;> ring
  obtain ⟨hu,heq⟩ := (exact_balanced_maximum n hn t ht ht').2 d
  change ((objective (C η t) (B η t) d.d/2+N*(1-C η t)*(1-t)^2)/q ≤ _) ∧
    (((objective (C η t) (B η t) d.d/2+N*(1-C η t)*(1-t)^2)/q = _) ↔ _)
  rw [← he]
  constructor
  · apply (div_le_div_iff_of_pos_right hq).2
    linarith
  · rw [← heq]
    constructor
    · intro hh
      have hh' := (div_left_inj' hq.ne').mp hh
      linarith
    · intro hh
      rw [hh]

end
end MetricInflation

#print axioms MetricInflation.MetricBox
#print axioms MetricInflation.row
#print axioms MetricInflation.mass
#print axioms MetricInflation.squares
#print axioms MetricInflation.rowsquares
#print axioms MetricInflation.row_nonneg
#print axioms MetricInflation.row_le
#print axioms MetricInflation.squares_le_mass
#print axioms MetricInflation.triangle_row
#print axioms MetricInflation.triangle_moment
#print axioms MetricInflation.cauchy_rows
#print axioms MetricInflation.objective
#print axioms MetricInflation.cutoff
#print axioms MetricInflation.C
#print axioms MetricInflation.B
#print axioms MetricInflation.J
#print axioms MetricInflation.H
#print axioms MetricInflation.D
#print axioms MetricInflation.parameter_facts
#print axioms MetricInflation.rounded
#print axioms MetricInflation.near_binary
#print axioms MetricInflation.coordinate_deficit
#print axioms MetricInflation.rounded_valid
#print axioms MetricInflation.objective_diff
#print axioms MetricInflation.envelope
#print axioms MetricInflation.small_deficit
#print axioms MetricInflation.rounding_improves
#print axioms MetricInflation.maximizing_binary
#print axioms MetricInflation.cut
#print axioms MetricInflation.cut_binary
#print axioms MetricInflation.binary_squares
#print axioms MetricInflation.binary_mass_even
#print axioms MetricInflation.triangle_slack_sum
#print axioms MetricInflation.triangle_equality_local
#print axioms MetricInflation.cut_slack
#print axioms MetricInflation.cut_triangle_equality
#print axioms MetricInflation.trueSet
#print axioms MetricInflation.falseSet
#print axioms MetricInflation.card_parts
#print axioms MetricInflation.row_cut
#print axioms MetricInflation.cut_mass
#print axioms MetricInflation.cut_objective
#print axioms MetricInflation.binary_cut_of_equality
#print axioms MetricInflation.balancedMass
#print axioms MetricInflation.balancedMass_gap
#print axioms MetricInflation.balanced_exists
#print axioms MetricInflation.binary_upper
#print axioms MetricInflation.parameter_identities
#print axioms MetricInflation.eta_bounds
#print axioms MetricInflation.actual_optimizer
#print axioms MetricInflation.balanced_class_sizes
#print axioms MetricInflation.exact_balanced_maximum
#print axioms MetricInflation.reducedGauge
#print axioms MetricInflation.reducedGauge_exact_value
