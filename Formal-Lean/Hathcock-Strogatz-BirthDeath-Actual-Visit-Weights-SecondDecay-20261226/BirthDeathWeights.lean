import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Lean.Elab.Tactic.Omega

open Finset
namespace BirthDeathWeights

def seg (r : ℕ→ℝ) (i j : ℕ) : ℝ := ∏ m ∈ Ico i j, r m

def diagF (r : ℕ→ℝ) (i : ℕ) : ℝ := ∑ h ∈ range (i+1), seg r h i

def visit (r : ℕ→ℝ) (i j : ℕ) : ℝ :=
  (1+r i)*(∑ h ∈ range (min i j+1), seg r h i)

theorem seg_nonneg (r : ℕ→ℝ) (hr : ∀ i, 0≤r i) (i j : ℕ) :
    0≤seg r i j := by
  exact prod_nonneg (fun m _ => hr m)

theorem seg_mono (r s : ℕ→ℝ) (hr : ∀ i, 0≤r i) (hrs : ∀ i, r i≤s i)
    (i j : ℕ) : seg r i j≤seg s i j := by
  exact prod_le_prod (fun m _ => hr m) (fun m _ => hrs m)

theorem F_ge_one (r : ℕ→ℝ) (hr : ∀ i, 0≤r i) (i : ℕ) :
    1≤diagF r i := by
  have h := single_le_sum (s:=range (i+1)) (f:=fun h => seg r h i)
      (fun h _ => seg_nonneg r hr h i) (a:=i) (by simp)
  simpa [seg,diagF] using h

theorem visit_nonneg (r : ℕ→ℝ) (hr : ∀ i, 0≤r i) (i j : ℕ) :
    0≤visit r i j := by
  exact mul_nonneg (by linarith [hr i]) (sum_nonneg (fun h _ => seg_nonneg r hr h i))

theorem visit_mono (r s : ℕ→ℝ) (hr : ∀ i, 0≤r i) (hrs : ∀ i, r i≤s i) (i j : ℕ) :
    visit r i j≤visit s i j := by
  unfold visit
  apply mul_le_mul (by linarith [hrs i]) (sum_le_sum (fun h _ => seg_mono r s hr hrs h i)) _
  · linarith [hr i,hrs i]
  · exact sum_nonneg (fun h _ => seg_nonneg r hr h i)

theorem visit_upper_triangle (r : ℕ→ℝ) (i j : ℕ) (h : i≤j) :
    visit r i j=(1+r i)*diagF r i := by
  simp [visit,diagF,min_eq_left h]

theorem visit_lower_triangle (r : ℕ→ℝ) (i j : ℕ) (h : i≤j) :
    visit r j i=(1+r j)*diagF r i*seg r i j := by
  unfold visit diagF
  rw [min_eq_right h]
  rw [mul_assoc, sum_mul]
  congr 1
  apply sum_congr rfl
  intro k hk
  have hki : k≤i := by simp at hk; omega
  unfold seg
  exact (prod_Ico_consecutive r hki h).symm

-- A cyclic word of length k+1 represents one ordered trace monomial.
def nextIndex (k : ℕ) (i : Fin (k+1)) : Fin (k+1) :=
  ⟨(i.val+1)%(k+1),Nat.mod_lt _ (by omega)⟩

def cyclicWord (r : ℕ→ℝ) {k N : ℕ} (p : Fin (k+1)→Fin N) : ℝ :=
    ∏ i, visit r (p i).val (p (nextIndex k i)).val

def multiplicities {k N : ℕ} (p : Fin (k+1)→Fin N) (j : Fin N) : ℕ :=
    ((univ : Finset (Fin (k+1))).filter (fun i => p i=j)).card

-- Distinct ordered tuples with the specified multiplicities, each appears once.
noncomputable def cyclicCoefficient (r : ℕ→ℝ) {k N : ℕ} (I : Fin N→ℕ) : ℝ :=
  (Nat.factorial k : ℝ) *
    ∑ p : Fin (k+1)→Fin N, if ∀ j, multiplicities p j=I j then cyclicWord r p else 0

theorem cyclicWord_nonneg (r : ℕ→ℝ) (hr : ∀ i, 0≤r i) {k N : ℕ}
    (p : Fin (k+1)→Fin N) : 0≤cyclicWord r p := by
  exact prod_nonneg (fun i _ => visit_nonneg r hr _ _)

theorem cyclicWord_mono (r s : ℕ→ℝ) (hr : ∀ i, 0≤r i) (hrs : ∀ i, r i≤s i) {k N : ℕ}
    (p : Fin (k+1)→Fin N) : cyclicWord r p≤cyclicWord s p := by
  exact prod_le_prod (fun i _ => visit_nonneg r hr _ _) (fun i _ => visit_mono r s hr hrs _ _)

theorem all_order_coefficient_nonneg (r : ℕ→ℝ) (hr : ∀ i, 0≤r i) {k N : ℕ} (I : Fin N→ℕ) :
    0≤cyclicCoefficient r (k:=k) I := by
  unfold cyclicCoefficient
  apply mul_nonneg (by positivity)
  apply sum_nonneg
  intro p hp
  split
  · exact cyclicWord_nonneg r hr p
  · exact le_rfl

theorem all_order_coefficient_mono (r s : ℕ→ℝ) (hr : ∀ i, 0≤r i) (hrs : ∀ i, r i≤s i)
    {k N : ℕ} (I : Fin N→ℕ) :
    cyclicCoefficient r (k:=k) I≤cyclicCoefficient s (k:=k) I := by
  unfold cyclicCoefficient
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply sum_le_sum
  intro p hp
  split
  · exact cyclicWord_mono r s hr hrs p
  · exact le_rfl

def pairWeight (r : ℕ→ℝ) (i j : ℕ) : ℝ := 2*visit r i j*visit r j i

theorem pair_factor (r : ℕ→ℝ) (i j : ℕ) (h : i≤j) :
    pairWeight r i j=2*(1+r i)*(1+r j)*(diagF r i)^2*seg r i j := by
  unfold pairWeight
  rw [visit_upper_triangle r i j h,visit_lower_triangle r i j h]
  ring

theorem pair_controls_segment (r : ℕ→ℝ) (hr : ∀ i, 0≤r i) (i j : ℕ) (h : i≤j) :
    2*seg r i j≤pairWeight r i j := by
  rw [pair_factor r i j h]
  have hF := F_ge_one r hr i
  have hseg := seg_nonneg r hr i j
  have hi : 1≤1+r i := by linarith [hr i]
  have hj : 1≤1+r j := by linarith [hr j]
  have hf2 : 1≤diagF r i^2 := by nlinarith
  have hprod : 1≤(1+r i)*(1+r j) := by
    calc
      1 = 1*1 := by ring
      _ ≤ _ := mul_le_mul hi hj (by norm_num) (by linarith)
  have hp : 1≤(1+r i)*(1+r j)*diagF r i^2 := by
    calc
      1=1*1 := by ring
      _ ≤ _ := mul_le_mul hprod hf2 (by norm_num) (by positivity)
  have hh := mul_le_mul_of_nonneg_right hp hseg
  nlinarith

theorem segment_controls_pair (r : ℕ→ℝ) (hr : ∀ i, 0≤r i) (B : ℝ) (hB : 1≤B)
    (hdiag : ∀ i, (1+r i)*diagF r i≤B) (i j : ℕ) (hij : i≤j) :
    pairWeight r i j≤2*B^3*seg r i j := by
  rw [pair_factor r i j hij]
  have hFi : 0≤diagF r i := le_trans (by norm_num) (F_ge_one r hr i)
  have hF : diagF r i ≤ B := by
    have h := mul_le_mul_of_nonneg_right (show 1≤1+r i by linarith [hr i]) hFi
    linarith [hdiag i]
  have hrj : 1+r j≤B := by
    have h := mul_le_mul_of_nonneg_left (F_ge_one r hr j) (show 0≤1+r j by linarith [hr j])
    linarith [hdiag j]
  have hp : ((1+r i)*diagF r i)*(1+r j) ≤ B*B :=
    mul_le_mul (hdiag i) hrj (by linarith [hr j]) (by linarith)
  have hp2 := mul_le_mul hp hF hFi (by positivity : 0≤B*B)
  have hp3 := mul_le_mul_of_nonneg_right hp2 (seg_nonneg r hr i j)
  nlinarith


theorem geometric_reverse_sum_bound (ρ : ℝ) (hρ : 0<ρ) (hρ1 : ρ<1) (n : ℕ) :
    (∑ i ∈ range n, ρ^(n-i))≤ρ/(1-ρ) := by
  have hden : 0<1-ρ := by linarith
  induction n with
  | zero => simp; exact div_nonneg hρ.le hden.le
  | succ n ih =>
    rw [sum_range_succ]
    have hsum : (∑ i ∈ range n, ρ^(n+1-i)) =
        ρ*(∑ i ∈ range n, ρ^(n-i)) := by
      rw [mul_sum]
      apply sum_congr rfl
      intro i hi
      have he : n+1-i=(n-i)+1 := by simp at hi; omega
      rw [he,pow_succ,mul_comm]
    have hfix : ρ*(ρ/(1-ρ))+ρ=ρ/(1-ρ) := by
      field_simp [hden.ne']
      ring
    rw [hsum,show n+1-n=1 by omega,pow_one]
    have hh := mul_le_mul_of_nonneg_left ih hρ.le
    linarith

theorem bound_F_from_segment (r : ℕ→ℝ) (B ρ : ℝ) (hB : 1≤B) (hρ : 0<ρ) (hρ1 : ρ<1)
    (hseg : ∀ i j, i<j → seg r i j≤B*ρ^(j-i)) (i : ℕ) :
    diagF r i≤1+B*ρ/(1-ρ) := by
  unfold diagF
  rw [sum_range_succ]
  have he : seg r i i=1 := by simp [seg]
  rw [he]
  have hh : (∑ h ∈ range i, seg r h i)≤B*(∑ h ∈ range i, ρ^(i-h)) := by
    rw [mul_sum]
    exact sum_le_sum (fun h hh => hseg h i (mem_range.mp hh))
  have hgeo := mul_le_mul_of_nonneg_left (geometric_reverse_sum_bound ρ hρ hρ1 i) (by linarith : 0≤B)
  calc
    _ ≤ B*(∑ h ∈ range i, ρ^(i-h))+1 := by linarith
    _ ≤ B*(ρ/(1-ρ))+1 := by linarith
    _ = _ := by ring

def secondWeight (r : ℕ→ℝ) (i j : ℕ) : ℝ :=
    if i=j then (visit r i i)^2 else pairWeight r i j

def segmentDecay (r : ℕ→ℝ) (ρ : ℝ) : Prop :=
    ∃ B : ℝ, 1≤B ∧ ∀ i j, i<j → seg r i j≤B*ρ^(j-i)

def secondDecay (r : ℕ→ℝ) (ρ : ℝ) : Prop :=
    ∃ C : ℝ, 1≤C ∧ ∀ i j, i≤j → secondWeight r i j≤C*ρ^(j-i)

theorem second_decay_iff_segment_decay (r : ℕ→ℝ) (hr : ∀ i, 0≤r i)
    (ρ : ℝ) (hρ : 0<ρ) (hρ1 : ρ<1) :
    secondDecay r ρ ↔ segmentDecay r ρ := by
  constructor
  · rintro ⟨C,hC,hsecond⟩
    refine ⟨C,hC,?_⟩
    intro i j hij
    have h := hsecond i j hij.le
    rw [secondWeight,if_neg hij.ne] at h
    have h2 := pair_controls_segment r hr i j hij.le
    have hn := seg_nonneg r hr i j
    linarith
  · rintro ⟨B,hB,hseg⟩
    let D := (1+B*ρ)*(1+B*ρ/(1-ρ))
    have hB0 : 0≤B := by linarith
    have hD : 1≤D := by
      dsimp [D]
      have hp : 0≤B*ρ := mul_nonneg hB0 hρ.le
      have hden : 0≤1-ρ := by linarith
      have hq := div_nonneg hp hden
      have h1 : 1≤1+B*ρ := by linarith
      have h2 : 1≤1+B*ρ/(1-ρ) := by linarith
      calc
        1=1*1 := by ring
        _ ≤ _ := mul_le_mul h1 h2 (by norm_num) (by linarith)
    have hdiag : ∀ i, (1+r i)*diagF r i≤D := by
      intro i
      have hh := hseg i (i+1) (by omega)
      simp [seg,Nat.Ico_succ_singleton] at hh
      have hF := bound_F_from_segment r B ρ hB hρ hρ1 hseg i
      dsimp [D]
      exact mul_le_mul (by linarith) hF (by linarith [F_ge_one r hr i]) (by positivity)
    let C := 2*D^3*B
    have hD0 : 0≤D := by linarith
    have hD2 : D^2≤C := by
      dsimp [C]
      have h3 : D^2≤D^3 := by nlinarith
      have h4 : D^3≤D^3*B := by nlinarith
      have h5 : 0≤D^3*B := by positivity
      linarith
    have hC : 1≤C := by nlinarith
    refine ⟨C,hC,?_⟩
    intro i j hij
    by_cases he : i=j
    · subst j
      rw [secondWeight,if_pos rfl,Nat.sub_self,pow_zero,mul_one]
      rw [visit_upper_triangle r i i le_rfl]
      have hh := hdiag i
      have hn := visit_nonneg r hr i i
      rw [visit_upper_triangle r i i le_rfl] at hn
      have hsq := mul_le_mul hh hh hn hD0
      nlinarith
    · rw [secondWeight,if_neg he]
      have hpair := segment_controls_pair r hr D hD hdiag i j hij
      have hbound := mul_le_mul_of_nonneg_left (hseg i j (lt_of_le_of_ne hij he))
        (show 0≤2*D^3 by positivity)
      dsimp [C]
      nlinarith

#print axioms geometric_reverse_sum_bound
#print axioms bound_F_from_segment
#print axioms second_decay_iff_segment_decay

#print axioms seg_nonneg
#print axioms seg_mono
#print axioms F_ge_one
#print axioms visit_nonneg
#print axioms visit_mono
#print axioms visit_upper_triangle
#print axioms visit_lower_triangle
#print axioms cyclicWord_nonneg
#print axioms cyclicWord_mono
#print axioms all_order_coefficient_nonneg
#print axioms all_order_coefficient_mono
#print axioms pair_factor
#print axioms pair_controls_segment
#print axioms segment_controls_pair
end BirthDeathWeights
