import Mathlib.Tactic
namespace CliqueBlock
open Finset
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J]
def mean (x : I → J → ℝ) (i : I) : ℝ :=
  (∑ j : J, x i j)/(Fintype.card J : ℝ)
def P (x : I → J → ℝ) (i : I) (_ : J) : ℝ := mean x i
def Aop (A : I → I → ℝ) (x : I → J → ℝ) (i : I) (j : J) : ℝ :=
  ∑ k : I, A i k * x k j
def B (A : I → I → ℝ) (x : I → J → ℝ) (i : I) (j : J) : ℝ :=
  P x i j - x i j - Aop A x i j
def D (A : I → I → ℝ) (x : I → J → ℝ) (i : I) (j : J) : ℝ :=
  (∑ l : J, x i l) - x i j - Aop A x i j

omit [Fintype I] in
theorem mean_scale (x : I → J → ℝ) (i : I) (hm : 0 < Fintype.card J) :
    (Fintype.card J : ℝ)*mean x i = ∑ j : J, x i j := by
  unfold mean
  have hn : (Fintype.card J : ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hm)
  field_simp

omit [Fintype I] in
theorem mean_P (x : I → J → ℝ) (i : I) (hm : 0 < Fintype.card J) :
    mean (P x) i = mean x i := by
  change (∑ _j : J, mean x i)/(Fintype.card J : ℝ) = mean x i
  simp only [Finset.sum_const,nsmul_eq_mul,Finset.card_univ]
  have hn : (Fintype.card J : ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hm)
  field_simp

theorem mean_Aop (A : I → I → ℝ) (x : I → J → ℝ) (i : I) :
    mean (Aop A x) i = ∑ k : I, A i k * mean x k := by
  unfold mean Aop
  rw [Finset.sum_comm,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro k hk
  rw [← Finset.mul_sum,mul_div_assoc]

theorem mean_B (A : I → I → ℝ) (x : I → J → ℝ) (i : I) (hm : 0 < Fintype.card J) :
    mean (B A x) i = -∑ k : I, A i k * mean x k := by
  unfold mean
  simp only [B,Finset.sum_sub_distrib,sub_div]
  change mean (P x) i - mean x i - mean (Aop A x) i = _
  rw [mean_P x i hm,mean_Aop,sub_self,zero_sub]
  rfl

theorem PB_cancellation (A : I → I → ℝ) (x : I → J → ℝ) (hm : 0 < Fintype.card J)
    (i : I) (j : J) : P (B A x) i j = - Aop A (P x) i j := by
  simp [P,Aop,mean_B A x i hm]

theorem commute (A : I → I → ℝ) (x : I → J → ℝ) (i : I) (j : J) :
    P (Aop A x) i j = Aop A (P x) i j := by
  simp [P,Aop,mean_Aop]

theorem D_identity (A : I → I → ℝ) (x : I → J → ℝ)
    (hm : 0 < Fintype.card J) (i : I) (j : J) :
    D A x i j = ((Fintype.card J : ℝ)-1)*P x i j + B A x i j := by
  have he := mean_scale x i hm
  unfold D P B
  simp only [P]
  rw [← he]
  ring

theorem normalized_D (A : I → I → ℝ) (x : I → J → ℝ)
    (hm : 2 ≤ Fintype.card J) (i : I) (j : J) :
    D A x i j / ((Fintype.card J : ℝ)-1) =
      P x i j + (1/((Fintype.card J : ℝ)-1))*B A x i j := by
  rw [D_identity A x (by omega) i j]
  have h : (1:ℝ) < Fintype.card J := by exact_mod_cast (show 1 < Fintype.card J by omega)
  have hn : (Fintype.card J : ℝ)-1 ≠ 0 := by linarith
  field_simp

theorem literal_clique [DecidableEq J] (A : I → I → ℝ) (x : I → J → ℝ) (i : I) (j : J) :
    D A x i j = (∑ l ∈ (univ : Finset J).erase j, x i l) - Aop A x i j := by
  unfold D
  rw [← Finset.sum_erase_add univ (x i) (Finset.mem_univ j)]
  ring

theorem block_pairing (A : I → I → ℝ) (x : I → J → ℝ)
    (φ : ℝ → ℝ) (hm : 0 < Fintype.card J) :
    (∑ i : I, ∑ j : J, φ (mean x i) * B A x i j) =
      -(Fintype.card J : ℝ) * ∑ i : I, φ (mean x i) * (∑ k : I, A i k * mean x k) := by
  have hx (i : I) := mean_scale (B A x) i hm
  simp only [mean_B A x _ hm] at hx
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  rw [← Finset.mul_sum, ← hx i]
  ring

section Cut
variable {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E]
variable (a b : E → V)

def adjacency (i j : V) : ℝ :=
  ∑ e : E, ((if i=a e ∧ j=b e then 1 else 0) + (if i=b e ∧ j=a e then 1 else 0))

def quad (t : V → ℝ) : ℝ := ∑ i : V, t i * ∑ j : V, adjacency a b i j * t j

theorem adjacency_action (t : V → ℝ) (i : V) :
    (∑ j : V, adjacency a b i j * t j) =
      ∑ e : E, ((if i=a e then t (b e) else 0) + (if i=b e then t (a e) else 0)) := by
  unfold adjacency
  simp only [Finset.sum_mul,add_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro e he
  simp only [Finset.sum_add_distrib,ite_mul,one_mul,zero_mul]
  by_cases hab : a e=b e <;> by_cases ha : i=a e <;> by_cases hb : i=b e <;>
    simp_all [Finset.sum_ite_eq']

theorem quad_edges (t : V → ℝ) :
    quad a b t = 2 * ∑ e : E, t (a e)*t (b e) := by
  unfold quad
  simp only [adjacency_action,mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro e he
  simp only [mul_add,mul_ite,mul_zero,Finset.sum_add_distrib,Finset.sum_ite_eq',mem_univ,if_true]
  ring

def sign (color : V → Bool) (x : V) : ℝ := if color x then 1 else -1

def cut (color : V → Bool) : ℕ := ∑ e : E, if color (a e) ≠ color (b e) then 1 else 0

omit [Fintype V] [DecidableEq V] [Fintype E] in
theorem edge_sign (color : V → Bool) (e : E) :
    -(2*(sign color (a e)*sign color (b e))) =
      4*(if color (a e) ≠ color (b e) then (1:ℝ) else 0)-2 := by
  cases ha : color (a e) <;> cases hb : color (b e) <;> norm_num [sign,ha,hb]

theorem cut_quadratic (color : V → Bool) :
    -quad a b (sign color) = 4*(cut a b color : ℝ)-2*(Fintype.card E : ℝ) := by
  rw [quad_edges,Finset.mul_sum,← Finset.sum_neg_distrib]
  simp_rw [edge_sign]
  rw [Finset.sum_sub_distrib,← Finset.mul_sum,Finset.sum_const,nsmul_eq_mul,Finset.card_univ]
  unfold cut
  push_cast
  ring
end Cut
section Alignment
variable {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]
variable (Q : V → W → ℝ)
variable (hQ : ∀ x y, 0 ≤ Q x y)
variable (hrow : ∀ x, ∑ y : W, Q x y = 1)
variable (hcol : ∀ y, ∑ x : V, Q x y = 1)

include hQ hrow in
omit [DecidableEq W] [Fintype V] [DecidableEq V] in
theorem row_part (x : V) (S : Finset W) : (∑ y ∈ S, Q x y) ≤ 1 := by
  rw [← hrow x]
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ S) (fun y hy hns => hQ x y)

include hQ hcol in
omit [DecidableEq V] [Fintype W] [DecidableEq W] in
theorem col_part (y : W) (S : Finset V) : (∑ x ∈ S, Q x y) ≤ 1 := by
  rw [← hcol y]
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ S) (fun x hx hns => hQ x y)

include hQ hrow hcol in
omit [DecidableEq W] in
theorem mass_supply (U : Finset V) (L : Finset W) :
    (L.card : ℝ) - (((univ : Finset V) \ U).card : ℝ) ≤
      ∑ x ∈ U, ∑ y ∈ L, Q x y := by
  classical
  have hall : (∑ x : V, ∑ y ∈ L, Q x y) = L.card := by
    rw [Finset.sum_comm]
    simp [hcol]
  have hoff : (∑ x ∈ (univ : Finset V) \ U, ∑ y ∈ L, Q x y) ≤
      (((univ : Finset V) \ U).card : ℝ) := by
    calc
      _ ≤ ∑ x ∈ (univ : Finset V) \ U, (1:ℝ) :=
        Finset.sum_le_sum fun x hx => row_part Q hQ hrow x L
      _ = _ := by simp
  have hsplit := Finset.sum_sdiff (f := fun x : V => ∑ y ∈ L, Q x y) (Finset.subset_univ U)
  rw [hall] at hsplit
  linarith

def pull (H : W → W → ℝ) (x v : V) : ℝ :=
  ∑ w : W, Q v w * ∑ y : W, H w y * Q x y
def deficit (H : W → W → ℝ) (x v : V) : ℝ :=
  ∑ w : W, Q v w * ∑ y : W, (1-H w y)*Q x y

include hrow in
omit [Fintype V] [DecidableEq V] [DecidableEq W] in
theorem deficit_identity (H : W → W → ℝ) (x v : V) :
    deficit Q H x v = 1-pull Q H x v := by
  unfold deficit pull
  simp only [sub_mul,one_mul,Finset.sum_sub_distrib,hrow,mul_sub,mul_one]
 
include hQ in
omit [Fintype V] [DecidableEq V] [DecidableEq W] in
theorem deficit_nonneg (H : W → W → ℝ) (hH : ∀ w y, H w y ≤ 1) (x v : V) :
    0 ≤ deficit Q H x v := by
  unfold deficit
  apply Finset.sum_nonneg
  intro w hw
  apply mul_nonneg (hQ v w)
  apply Finset.sum_nonneg
  intro y hy
  exact mul_nonneg (sub_nonneg.mpr (hH w y)) (hQ x y)

include hQ hrow hcol in
omit [DecidableEq V] in
theorem leaf_deficit_bound (H : W → W → ℝ) (hH : ∀ w y, H w y ≤ 1)
    (U : Finset V) (L : Finset W) (par : W → W) (v : V)
    (hleaf : ∀ w ∈ L, ∀ y, H w y = if y=par w then 1 else 0) :
    (∑ w ∈ L, Q v w)*((U.card : ℝ)-1) ≤ ∑ x ∈ U, deficit Q H x v := by
  classical
  have hterm (x : V) : (∑ w ∈ L, Q v w * (1-Q x (par w))) ≤ deficit Q H x v := by
    unfold deficit
    calc
      _ = ∑ w ∈ L, Q v w * ∑ y : W, (1-H w y)*Q x y := by
        apply Finset.sum_congr rfl
        intro w hw
        congr 1
        simp_rw [hleaf w hw,sub_mul,one_mul]
        rw [Finset.sum_sub_distrib,hrow]
        simp [ite_mul,Finset.sum_ite_eq']
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ L) (by
        intro w hw hnot
        apply mul_nonneg (hQ v w)
        apply Finset.sum_nonneg
        intro y hy
        exact mul_nonneg (sub_nonneg.mpr (hH w y)) (hQ x y))
  have hsum : (∑ x ∈ U, ∑ w ∈ L, Q v w*(1-Q x (par w))) ≤
      ∑ x ∈ U, deficit Q H x v := Finset.sum_le_sum fun x hx => hterm x
  rw [Finset.sum_comm] at hsum
  apply le_trans _ hsum
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro w hw
  rw [← Finset.mul_sum]
  apply mul_le_mul_of_nonneg_left _ (hQ v w)
  simp only [Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul,mul_one]
  have hpart := col_part Q hQ hcol (par w) U
  linarith

include hQ hrow in
omit [Fintype V] [DecidableEq V] in
theorem common_neighbor_deficit (H : W → W → ℝ) (hH : ∀ w y, H w y ≤ 1)
    (U : Finset V) (I : Finset W) (v : V) (w z : W) (hwz : w ≠ z)
    (τ : ℝ) (hw : τ ≤ Q v w) (hz : τ ≤ Q v z)
    (hmiss : ∀ y ∉ I, H w y = 0 ∨ H z y = 0) :
    τ * ((U.card : ℝ) - (∑ x ∈ U, ∑ y ∈ I, Q x y)) ≤ ∑ x ∈ U, deficit Q H x v := by
  classical
  have hterm (x : V) : τ*(1-∑ y ∈ I, Q x y) ≤ deficit Q H x v := by
    have hpair : (Q v w * ∑ y : W, (1-H w y)*Q x y) +
        (Q v z * ∑ y : W, (1-H z y)*Q x y) ≤ deficit Q H x v := by
      unfold deficit
      have he : ({w,z} : Finset W) ⊆ univ := subset_univ _
      have hp := Finset.sum_le_sum_of_subset_of_nonneg (f := fun j : W =>
        Q v j * ∑ y : W, (1-H j y)*Q x y) he (by
          intro j hj hnot
          apply mul_nonneg (hQ v j)
          apply Finset.sum_nonneg
          intro y hy
          exact mul_nonneg (sub_nonneg.mpr (hH j y)) (hQ x y))
      simpa [Finset.sum_insert,hwz] using hp
    have hpart : (∑ y ∈ (univ : Finset W) \ I, Q x y) =
        1-∑ y ∈ I, Q x y := by
      have hh := Finset.sum_sdiff (f := Q x) (subset_univ I)
      rw [hrow] at hh
      linarith
    rw [← hpart,Finset.mul_sum]
    apply le_trans _ hpair
    rw [Finset.mul_sum,Finset.mul_sum,← Finset.sum_add_distrib]
    calc
      _ ≤ ∑ y ∈ (univ : Finset W) \ I,
          (Q v w*((1-H w y)*Q x y)+Q v z*((1-H z y)*Q x y)) := by
        apply Finset.sum_le_sum
        intro y hy
        have hn : y ∉ I := (Finset.mem_sdiff.mp hy).2
        have h1 := mul_nonneg (hQ v w) (mul_nonneg (sub_nonneg.mpr (hH w y)) (hQ x y))
        have h2 := mul_nonneg (hQ v z) (mul_nonneg (sub_nonneg.mpr (hH z y)) (hQ x y))
        rcases hmiss y hn with he|he
        · rw [he,sub_zero,one_mul] at *
          have hh := mul_le_mul_of_nonneg_right hw (hQ x y)
          linarith
        · rw [he,sub_zero,one_mul] at *
          have hh := mul_le_mul_of_nonneg_right hz (hQ x y)
          linarith
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (subset_univ _) (by
        intro y hy hn
        exact add_nonneg
          (mul_nonneg (hQ v w) (mul_nonneg (sub_nonneg.mpr (hH w y)) (hQ x y)))
          (mul_nonneg (hQ v z) (mul_nonneg (sub_nonneg.mpr (hH z y)) (hQ x y))))
  have he : (∑ x ∈ U, τ*(1-∑ y ∈ I, Q x y)) ≤ ∑ x ∈ U, deficit Q H x v :=
    Finset.sum_le_sum fun x hx => hterm x
  rw [← Finset.mul_sum] at he
  simpa [Finset.sum_sub_distrib] using he

include hQ in
omit [Fintype V] [DecidableEq V] [DecidableEq W] in
theorem pull_entry_lower (H : W → W → ℝ) (hH : ∀ w y, 0 ≤ H w y)
    (x v : V) (w y : W) :
    Q v w * H w y * Q x y ≤ pull Q H x v := by
  unfold pull
  have hi : H w y * Q x y ≤ ∑ z : W, H w z * Q x z :=
    Finset.single_le_sum (fun z hz => mul_nonneg (hH w z) (hQ x z)) (mem_univ y)
  calc
    _ = Q v w * (H w y * Q x y) := by ring
    _ ≤ Q v w * (∑ z : W, H w z * Q x z) := mul_le_mul_of_nonneg_left hi (hQ v w)
    _ ≤ _ := Finset.single_le_sum
      (fun j hj => mul_nonneg (hQ v j) (Finset.sum_nonneg fun z hz => mul_nonneg (hH j z) (hQ x z)))
      (mem_univ w)

include hQ hrow hcol in
omit [DecidableEq W] in
theorem wrong_tag_mass (H : W → W → ℝ) (hH : ∀ w y, 0 ≤ H w y)
    (U : Finset V) (L : Finset W) (v : V) (w : W)
    (hleaf : ∀ y ∈ L, H w y = 1) :
    Q v w * ((L.card : ℝ) - (((univ : Finset V) \ U).card : ℝ)) ≤
      ∑ x ∈ U, pull Q H x v := by
  have hterm (x : V) : Q v w*(∑ y ∈ L, Q x y) ≤ pull Q H x v := by
    unfold pull
    have hi : (∑ y ∈ L, Q x y) ≤ ∑ y : W, H w y * Q x y := calc
      _ = ∑ y ∈ L, H w y * Q x y := by
        apply Finset.sum_congr rfl
        intro y hy
        simp [hleaf y hy]
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun y hy hn => mul_nonneg (hH w y) (hQ x y))
    exact (mul_le_mul_of_nonneg_left hi (hQ v w)).trans
      (Finset.single_le_sum (fun j hj => mul_nonneg (hQ v j)
        (Finset.sum_nonneg fun y hy => mul_nonneg (hH j y) (hQ x y))) (mem_univ w))
  calc
    _ ≤ Q v w * (∑ x ∈ U, ∑ y ∈ L, Q x y) :=
      mul_le_mul_of_nonneg_left (mass_supply Q hQ hrow hcol U L) (hQ v w)
    _ = ∑ x ∈ U, Q v w * (∑ y ∈ L, Q x y) := Finset.mul_sum _ _ _
    _ ≤ _ := Finset.sum_le_sum fun x hx => hterm x

include hQ hrow in
omit [Fintype V] [DecidableEq V] [DecidableEq W] in
theorem aligned_entry_error (H : W → W → ℝ) (hH : ∀ w y, 0 ≤ H w y ∧ H w y ≤ 1)
    (x v : V) (w y : W) :
    |pull Q H x v - H w y| ≤ 1-Q v w*Q x y := by
  have hlo := pull_entry_lower Q hQ H (fun i j => (hH i j).1) x v w y
  have hup := pull_entry_lower Q hQ (fun i j => 1-H i j)
    (fun i j => sub_nonneg.mpr (hH i j).2) x v w y
  change Q v w*(1-H w y)*Q x y ≤ deficit Q H x v at hup
  rw [deficit_identity Q hrow] at hup
  have hw : Q v w ≤ 1 := by
    rw [← hrow v]
    exact Finset.single_le_sum (fun z hz => hQ v z) (mem_univ w)
  have hy : Q x y ≤ 1 := by
    rw [← hrow x]
    exact Finset.single_le_sum (fun z hz => hQ x z) (mem_univ y)
  have hm : 0 ≤ 1-Q v w*Q x y := by
    have he := mul_le_mul hw hy (hQ x y) (by norm_num : (0:ℝ) ≤ 1)
    linarith
  have h0 := (hH w y).1
  have h1 := (hH w y).2
  have h2 := mul_le_mul_of_nonneg_left h1 hm
  have h3 := mul_le_mul_of_nonneg_left (show 1-H w y ≤ 1 by linarith) hm
  apply abs_le.mpr
  constructor <;> nlinarith

include hQ hrow in
omit [Fintype V] [DecidableEq V] [DecidableEq W] in
theorem aligned_entry_alpha (H : W → W → ℝ) (hH : ∀ w y, 0 ≤ H w y ∧ H w y ≤ 1)
    (x v : V) (w y : W) (α : ℝ) (ha : α ≤ 1)
    (hw : 1-α ≤ Q v w) (hy : 1-α ≤ Q x y) :
    |pull Q H x v - H w y| ≤ 2*α := by
  have hh := aligned_entry_error Q hQ hrow H hH x v w y
  have hm := mul_le_mul hw hy (by linarith : 0 ≤ 1-α) (hQ v w)
  have hsq := sq_nonneg α
  nlinarith

omit [Fintype V] [DecidableEq V] [Fintype W] in
theorem dominant_base (B : Finset W) (v : V) (η τ : ℝ)
    (hm : 1-η ≤ ∑ w ∈ B, Q v w)
    (hpair : ∀ w ∈ B, ∀ z ∈ B, w ≠ z → τ ≤ Q v w → Q v z < τ)
    (hgap : (B.card : ℝ)*τ < 1-η) :
    ∃ w ∈ B, 1-η-((B.card:ℝ)-1)*τ ≤ Q v w ∧
      ∀ z ∈ B, z ≠ w → Q v z < τ := by
  have hex : ∃ w ∈ B, τ ≤ Q v w := by
    by_contra! hn
    have hle : (∑ w ∈ B, Q v w) ≤ (B.card : ℝ)*τ := by
      calc
        _ ≤ ∑ _w ∈ B, τ := Finset.sum_le_sum fun w hw => le_of_lt (hn w hw)
        _ = _ := by simp [nsmul_eq_mul]
    linarith
  obtain ⟨w,hw,hwt⟩ := hex
  have hother : ∀ z ∈ B, z ≠ w → Q v z < τ := fun z hz hne => hpair w hw z hz (Ne.symm hne) hwt
  have hle : (∑ z ∈ B.erase w, Q v z) ≤ ((B.card:ℝ)-1)*τ := by
    calc
      _ ≤ ∑ _z ∈ B.erase w, τ := Finset.sum_le_sum fun z hz =>
        le_of_lt (hother z (Finset.mem_erase.mp hz).2 (Finset.mem_erase.mp hz).1)
      _ = _ := by
        rw [Finset.sum_const,nsmul_eq_mul,Finset.card_erase_of_mem hw]
        have hc : 1 ≤ B.card := Finset.card_pos.mpr ⟨w,hw⟩
        rw [Nat.cast_sub hc]
        norm_num
  rw [← Finset.sum_erase_add B (Q v) hw] at hm
  exact ⟨w,hw,by linarith,hother⟩

include hQ hcol in
omit [Fintype W] [DecidableEq W] in
theorem large_assign_injective (S : Finset V) (f : V → W)
    (hlarge : ∀ v ∈ S, (1/2:ℝ) < Q v (f v)) :
    Set.InjOn f (↑S : Set V) := by
  intro x hx y hy he
  by_contra hne
  have hsum : Q x (f x)+Q y (f x) ≤ 1 := by
    have hh := col_part Q hQ hcol (f x) ({x,y} : Finset V)
    simpa [Finset.sum_insert,hne] using hh
  have hx' := hlarge x hx
  have hy' := hlarge y hy
  rw [← he] at hy'
  linarith

end Alignment
end
#print axioms mean_scale
#print axioms mean_P
#print axioms mean_Aop
#print axioms mean_B
#print axioms PB_cancellation
#print axioms commute
#print axioms D_identity
#print axioms normalized_D
#print axioms literal_clique
#print axioms block_pairing
#print axioms adjacency_action
#print axioms quad_edges
#print axioms edge_sign
#print axioms cut_quadratic
#print axioms row_part
#print axioms col_part
#print axioms mass_supply
#print axioms deficit_identity
#print axioms deficit_nonneg
#print axioms leaf_deficit_bound
#print axioms common_neighbor_deficit
#print axioms pull_entry_lower
#print axioms wrong_tag_mass
#print axioms aligned_entry_error
#print axioms aligned_entry_alpha
#print axioms dominant_base
#print axioms large_assign_injective
end CliqueBlock
