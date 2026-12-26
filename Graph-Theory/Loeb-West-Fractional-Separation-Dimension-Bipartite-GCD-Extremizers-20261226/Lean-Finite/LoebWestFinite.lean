import Mathlib.Data.Nat.Choose.Cast
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Nat.ModEq
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

open Finset
open scoped BigOperators

namespace LoebWestFinite

noncomputable section

/-- Rank-list representation of a binary word: x j is the count of B's
before A_j, with a=k+1, b=l+1. -/
def Valid (k l : ℕ) (x : ℕ → ℕ) : Prop :=
  (∀ j ≤ k, x j ≤ l+1) ∧ (∀ i j, i ≤ j → j ≤ k → x i ≤ x j)

/-- Actual A positions in a word, numbered from zero. -/
def position (x : ℕ → ℕ) (j : ℕ) := j + x j

theorem position_strict (k l : ℕ) (x : ℕ → ℕ) (hx : Valid k l x)
    (i j : ℕ) (hij : i < j) (hj : j ≤ k) :
    position x i < position x j := by
  unfold position
  have h := hx.2 i j hij.le hj
  omega

theorem position_bound (k l : ℕ) (x : ℕ → ℕ) (hx : Valid k l x)
    (j : ℕ) (hj : j ≤ k) : position x j < (k+1)+(l+1) := by
  unfold position
  have h := hx.1 j hj
  omega

/-- Number of bad four-sets, summed directly over A pairs.
For i<j, the bad B pairs are the two from before A_i or two from after A_j. -/
def badPairCount (k l : ℕ) (x : ℕ → ℕ) : ℝ :=
  ∑ i ∈ range (k+1), ∑ j ∈ range (k+1),
    if i < j then ((x i).choose 2 : ℝ) + ((l+1-x j).choose 2 : ℝ) else 0

def scalar (k l j : ℕ) (v : ℝ) : ℝ :=
  ((k : ℝ)-j) * v*(v-1)/2 + j*((l:ℝ)+1-v)*((l:ℝ)-v)/2

theorem pair_count_reindex (k l : ℕ) (x : ℕ → ℕ) (hx : Valid k l x) :
    badPairCount k l x = ∑ j ∈ range (k+1), scalar k l j (x j) := by
  classical
  let A := fun i => ((x i).choose 2 : ℝ)
  let B := fun i => ((l+1-x i).choose 2 : ℝ)
  have hsplit : ∀ i j : ℕ, (if i<j then A i+B j else 0) =
      (if i<j then A i else 0) + (if i<j then B j else 0) := by
    intro i j
    split_ifs <;> simp
  have hleft : ∀ i ∈ range (k+1), (∑ j ∈ range (k+1), if i<j then A i else 0) =
      ((k:ℝ)-i)*A i := by
    intro i hi
    have hi' : i≤k := by simpa using hi
    rw [← sum_filter]
    have hf : (range (k+1)).filter (fun j => i<j) = Ico (i+1) (k+1) := by
      ext j
      simp
      omega
    rw [hf]
    simp only [sum_const, nsmul_eq_mul, Nat.card_Ico]
    rw [show k+1-(i+1)=k-i by omega, Nat.cast_sub hi']
  have hright : ∀ j ∈ range (k+1), (∑ i ∈ range (k+1), if i<j then B j else 0) =
      (j:ℝ)*B j := by
    intro j hj
    have hj' : j≤k := by simpa using hj
    rw [← sum_filter]
    have hf : (range (k+1)).filter (fun i => i<j) = range j := by
      ext i
      simp
      omega
    rw [hf]
    simp
  change (∑ i ∈ range (k+1), ∑ j ∈ range (k+1),
      if i<j then A i+B j else 0) = _
  simp_rw [hsplit, sum_add_distrib]
  rw [sum_comm (s := range (k+1)) (t := range (k+1))
      (f := fun i j => if i<j then B j else 0)]
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro j hj
  rw [hleft j hj, hright j hj]
  have hj' : j≤k := by simpa using hj
  have hx' := hx.1 j hj'
  dsimp [A, B, scalar]
  rw [Nat.cast_choose_two, Nat.cast_choose_two, Nat.cast_sub hx', Nat.cast_add, Nat.cast_one]
  ring

/-- Simultaneous nearest-integer optimum in the rank-list representation. -/
def optimum (k l j : ℕ) := 1 + l*j/k

theorem optimum_valid (k l : ℕ) (hk : 0 < k) :
    Valid k l (optimum k l) := by
  constructor
  · intro j hj
    unfold optimum
    have h := Nat.div_le_div_right (c := k) (Nat.mul_le_mul_left l hj)
    have hh : l*j/k ≤ l := by simpa [Nat.mul_div_cancel _ hk] using h
    omega
  · intro i j hij hj
    unfold optimum
    exact Nat.add_le_add_left (Nat.div_le_div_right (Nat.mul_le_mul_left l hij)) 1

theorem scalar_min (k l j v : ℕ) (hk : 0 < k) :
    scalar k l j (optimum k l j) ≤ scalar k l j v := by
  let q := l*j/k
  have hq0 : k*q ≤ l*j := by
    dsimp [q]
    have := Nat.div_mul_le_self (l*j) k
    simpa [Nat.mul_comm] using this
  have hq1 : l*j < k*(q+1) := by
    dsimp [q]
    simpa [Nat.mul_comm] using (Nat.div_lt_iff_lt_mul hk).mp (Nat.lt_succ_self (l*j/k))
  have h0 : (k:ℝ)*q ≤ (l:ℝ)*j := by exact_mod_cast hq0
  have h1 : (l:ℝ)*j < (k:ℝ)*((q:ℝ)+1) := by exact_mod_cast hq1
  have heq : scalar k l j v - scalar k l j (optimum k l j) =
      ((v:ℝ)-(q+1))*((k:ℝ)*((v:ℝ)+q)/2-(l:ℝ)*j) := by
    unfold scalar optimum
    push_cast
    dsimp [q]
    ring
  by_cases hv : v≤q
  · have hv' : (v:ℝ) ≤ q := by exact_mod_cast hv
    have hk' : 0 ≤ (k:ℝ) := by positivity
    have hL : (v:ℝ)-(q+1) ≤ 0 := by linarith
    have hR : (k:ℝ)*((v:ℝ)+q)/2-(l:ℝ)*j ≤ 0 := by
      nlinarith [mul_nonneg hk' (sub_nonneg.mpr hv')]
    have hp := mul_nonneg_of_nonpos_of_nonpos hL hR
    linarith
  · by_cases he : v=q+1
    · have he' : v=optimum k l j := by simpa [optimum, q, Nat.add_comm] using he
      rw [he']
    · have hv'' : (q:ℝ)+2 ≤ v := by exact_mod_cast (by omega : q+2≤v)
      have hk' : 0 ≤ (k:ℝ) := by positivity
      have hL : 0 ≤ (v:ℝ)-(q+1) := by linarith
      have hR : 0 ≤ (k:ℝ)*((v:ℝ)+q)/2-(l:ℝ)*j := by
        nlinarith [mul_nonneg hk' (sub_nonneg.mpr hv'')]
      have hp := mul_nonneg hL hR
      linarith

theorem badPairCount_optimal (k l : ℕ) (hk : 0 < k) (x : ℕ → ℕ)
    (hx : Valid k l x) : badPairCount k l (optimum k l) ≤ badPairCount k l x := by
  rw [pair_count_reindex k l _ (optimum_valid k l hk), pair_count_reindex k l x hx]
  apply sum_le_sum
  intro j hj
  exact scalar_min k l j (x j) hk


/-- Coprime multiplication really permutes every residue modulo d. -/
theorem sum_coprime_residues (d r : ℕ) (hd : 0 < d) (hc : d.gcd r = 1)
    (H : ℕ → ℝ) :
    (∑ j ∈ range d, H ((r*j)%d)) = ∑ j ∈ range d, H j := by
  let f := fun j => (r*j)%d
  have hinj : Set.InjOn f (↑(range d) : Set ℕ) := by
    intro i hi j hj he
    have hm : r*i ≡ r*j [MOD d] := he
    have h := hm.cancel_left_of_coprime hc
    change i%d=j%d at h
    exact (Nat.mod_eq_of_lt (mem_range.mp hi)).symm.trans (h.trans (Nat.mod_eq_of_lt (mem_range.mp hj)))
  have hsub : image f (range d) ⊆ range d := by
    intro x hx
    obtain ⟨y, hy, rfl⟩ := mem_image.mp hx
    exact mem_range.mpr (Nat.mod_lt _ hd)
  have himage : image f (range d) = range d := by
    apply eq_of_subset_of_card_le hsub
    rw [card_image_iff.mpr hinj]
  change (∑ j ∈ range d, H (f j)) = ∑ j ∈ range d, H j
  calc
    _ = ∑ j ∈ image f (range d), H j := (sum_image hinj).symm
    _ = _ := by rw [himage]

theorem sum_periodic_blocks (d g : ℕ) (f : ℕ → ℝ)
    (hper : ∀ a j, f (d*a+j) = f j) :
    (∑ j ∈ range (d*g), f j) = (g:ℝ) * ∑ j ∈ range d, f j := by
  induction g with
  | zero => simp
  | succ g ih =>
    rw [Nat.mul_succ, sum_range_add, ih]
    have he : (∑ j ∈ range d, f (d*g+j)) = ∑ j ∈ range d, f j :=
      sum_congr rfl (fun j hj => hper g j)
    rw [he]
    push_cast
    ring

/-- The exact all-multiplicity gcd grid, for any test function H: every
multiple of gcd(k,l) in [0,k) appears precisely gcd(k,l) times. -/
theorem sum_gcd_grid (k l : ℕ) (hk : 0 < k) (H : ℕ → ℝ) :
    (∑ j ∈ range k, H ((l*j)%k)) =
      (k.gcd l : ℝ) * ∑ j ∈ range (k/(k.gcd l)), H ((k.gcd l)*j) := by
  let g := k.gcd l
  let d := k/g
  let r := l/g
  have hg : 0 < g := Nat.gcd_pos_of_pos_left l hk
  have hkg : g∣k := Nat.gcd_dvd_left k l
  have hlg : g∣l := Nat.gcd_dvd_right k l
  have hd : 0<d := Nat.div_pos (Nat.le_of_dvd hk hkg) hg
  have hk' : k = g*d := (Nat.mul_div_cancel' hkg).symm
  have hl' : l = g*r := (Nat.mul_div_cancel' hlg).symm
  have hc : d.gcd r = 1 := by
    dsimp [d,r]
    rw [Nat.gcd_div hkg hlg]
    exact Nat.div_self hg
  have hmul : ∀ j, l*j%k = g*(r*j%d) := by
    intro j
    rw [hk', hl', Nat.mul_assoc, Nat.mul_mod_mul_left]
  have he : (∑ j ∈ range k, H ((l*j)%k)) =
      ∑ j ∈ range (d*g), H (g*(r*j%d)) := by
    rw [← Nat.mul_comm g d, ← hk']
    apply sum_congr rfl
    intro j hj
    rw [hmul]
  rw [he, sum_periodic_blocks d g (fun j => H (g*(r*j%d)))]
  · rw [sum_coprime_residues d r hd hc (fun j => H (g*j))]
  · intro a j
    congr 2
    rw [Nat.mul_add, Nat.mul_left_comm r d a, Nat.mul_add_mod_self_left]


theorem sum_real_indices (n : ℕ) :
    (∑ j ∈ range n, (j:ℝ)) = (n:ℝ)*((n:ℝ)-1)/2 := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ, ih]; push_cast; ring

theorem sum_real_squares (n : ℕ) :
    (∑ j ∈ range n, (j:ℝ)^2) = (n:ℝ)*((n:ℝ)-1)*(2*(n:ℝ)-1)/6 := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ, ih]; push_cast; ring

theorem optimum_scalar_residue (k l j : ℕ) (hk : 0 < k) :
    scalar k l j (optimum k l j) =
      ((l*j%k : ℕ) : ℝ)^2/(2*(k:ℝ)) - ((l*j%k : ℕ) : ℝ)/2 +
      (l:ℝ)^2/2*((j:ℝ)-(j:ℝ)^2/k) := by
  have hkR : 0 < (k:ℝ) := by exact_mod_cast hk
  have he : ((l*j%k : ℕ) : ℝ) + (k:ℝ)*((l*j/k : ℕ) : ℝ) = (l:ℝ)*j := by
    exact_mod_cast Nat.mod_add_div (l*j) k
  have hq : ((l*j/k : ℕ) : ℝ) =
      ((l:ℝ)*j-((l*j%k : ℕ) : ℝ))/(k:ℝ) := by
    apply (eq_div_iff (ne_of_gt hkR)).mpr
    nlinarith only [he]
  unfold scalar optimum
  push_cast
  rw [hq]
  field_simp
  ring

theorem exact_bad_minimum (k l : ℕ) (hk : 0 < k) :
    badPairCount k l (optimum k l) =
      ((k:ℝ)^2*(l:ℝ)^2-(k:ℝ)^2-(l:ℝ)^2+(k.gcd l : ℝ)^2)/12 := by
  rw [pair_count_reindex k l _ (optimum_valid k l hk)]
  simp_rw [optimum_scalar_residue k l _ hk, sum_add_distrib]
  have hr : (∑ j ∈ range (k+1),
      (((l*j%k : ℕ) : ℝ)^2/(2*(k:ℝ)) - ((l*j%k : ℕ) : ℝ)/2)) =
      (∑ j ∈ range k,
      (((l*j%k : ℕ) : ℝ)^2/(2*(k:ℝ)) - ((l*j%k : ℕ) : ℝ)/2)) := by
    rw [sum_range_succ]
    simp
  -- simp_rw above expanded sum_add, but not sum_sub.
  rw [hr]
  rw [sum_gcd_grid k l hk (fun r => (r:ℝ)^2/(2*(k:ℝ))-(r:ℝ)/2)]
  let g := k.gcd l
  let d := k/g
  have hg : 0 < g := Nat.gcd_pos_of_pos_left l hk
  have hd : 0 < d := Nat.div_pos (Nat.le_of_dvd hk (Nat.gcd_dvd_left k l)) hg
  have hk' : (k:ℝ) = (g:ℝ)*(d:ℝ) := by
    exact_mod_cast (Nat.mul_div_cancel' (Nat.gcd_dvd_left k l)).symm
  change (g:ℝ) * (∑ j ∈ range d, (((g*j : ℕ) : ℝ)^2/(2*(k:ℝ)) - ((g*j : ℕ) : ℝ)/2)) +
      (∑ j ∈ range (k+1), (l:ℝ)^2/2*((j:ℝ)-(j:ℝ)^2/k)) = _
  have hgR : 0 < (g:ℝ) := by exact_mod_cast hg
  have hdR : 0 < (d:ℝ) := by exact_mod_cast hd
  have hkR : 0 < (k:ℝ) := by exact_mod_cast hk
  have h1 : (∑ j ∈ range d, (((g*j : ℕ) : ℝ)^2/(2*(k:ℝ)) - ((g*j : ℕ) : ℝ)/2)) =
      (g:ℝ)^2/(2*(k:ℝ)) * (∑ j ∈ range d, (j:ℝ)^2) -
      (g:ℝ)/2 * (∑ j ∈ range d, (j:ℝ)) := by
    rw [mul_sum, mul_sum, ← sum_sub_distrib]
    apply sum_congr rfl
    intro j hj
    push_cast
    ring
  have h2 : (∑ j ∈ range (k+1), (l:ℝ)^2/2*((j:ℝ)-(j:ℝ)^2/k)) =
      (l:ℝ)^2/2*((∑ j ∈ range (k+1), (j:ℝ))-
        (1/(k:ℝ))*(∑ j ∈ range (k+1), (j:ℝ)^2)) := by
    rw [mul_sum, ← sum_sub_distrib, mul_sum]
    apply sum_congr rfl
    intro j hj
    ring
  rw [h1,h2,sum_real_squares,sum_real_indices,sum_real_squares,sum_real_indices]
  push_cast
  change _ = ((k:ℝ)^2*(l:ℝ)^2-(k:ℝ)^2-(l:ℝ)^2+(g:ℝ)^2)/12
  rw [hk']
  field_simp
  ring

theorem exact_minimizer (k l : ℕ) (hk : 0 < k) :
    (∃ x, Valid k l x ∧ badPairCount k l x =
      ((k:ℝ)^2*(l:ℝ)^2-(k:ℝ)^2-(l:ℝ)^2+(k.gcd l : ℝ)^2)/12) ∧
    (∀ x, Valid k l x →
      ((k:ℝ)^2*(l:ℝ)^2-(k:ℝ)^2-(l:ℝ)^2+(k.gcd l : ℝ)^2)/12 ≤ badPairCount k l x) := by
  constructor
  · exact ⟨optimum k l, optimum_valid k l hk, exact_bad_minimum k l hk⟩
  · intro x hx
    rw [← exact_bad_minimum k l hk]
    exact badPairCount_optimal k l hk x hx


/-- Three times the optimal bad fraction, i.e. Q_min/T times 3. -/
def linearScore (K L G : ℝ) :=
  (K^2*L^2-K^2-L^2+G^2)/(K*L*(K+1)*(L+1))

theorem gcd_le_gap (k l : ℕ) (h : k<l) : k.gcd l ≤ l-k := by
  exact Nat.le_of_dvd (by omega) (Nat.dvd_sub (Nat.gcd_dvd_right k l) (Nat.gcd_dvd_left k l))

/-- Strict balancing core independent of the unknown new gcd. -/
theorem strict_transfer_real (K L G G' : ℝ)
    (hk : 1 ≤ K) (hd : K+2 ≤ L) (hg : 0≤G) (hgap : G≤L-K)
    (_hg' : 0≤G') :
    linearScore K L G < linearScore (K+1) (L-1) G' := by
  have hL : 0 < L := by linarith
  have hK : 0 < K := by linarith
  have hL' : 0 < L-1 := by linarith
  have hK' : 0 < K+1 := by linarith
  have hU : linearScore K L G ≤ linearScore K L (L-K) := by
    unfold linearScore
    apply div_le_div_of_nonneg_right _ (by positivity)
    have hgg : G^2≤(L-K)^2 := by
      nlinarith [mul_nonneg (sub_nonneg.mpr hgap) (by linarith : 0≤G+(L-K))]
    linarith
  have hD : linearScore (K+1) (L-1) 0 ≤ linearScore (K+1) (L-1) G' := by
    unfold linearScore
    apply div_le_div_of_nonneg_right _ (by positivity)
    nlinarith [sq_nonneg G']
  refine lt_of_le_of_lt hU (lt_of_lt_of_le ?_ hD)
  unfold linearScore
  apply (div_lt_div_iff₀ (by positivity : 0<K*L*(K+1)*(L+1))
    (by positivity : 0<(K+1)*(L-1)*(K+1+1)*(L-1+1))).mpr
  let a := K-1
  let b := L-K-2
  have ha : 0≤a := by dsimp [a]; linarith
  have hb : 0≤b := by dsimp [b]; linarith
  have he : ((K+1)^2*(L-1)^2-(K+1)^2-(L-1)^2+0^2)*(K*L*(K+1)*(L+1)) -
        (K^2*L^2-K^2-L^2+(L-K)^2)*((K+1)*(L-1)*(K+1+1)*(L-1+1)) =
      (a+1)*(a+2)*(a+b+3)*(2*a^2*b+2*a^2+2*a*b^2+14*a*b+11*a+6*b^2+23*b+14) := by
    dsimp [a,b]
    ring
  have hpos : 0 < (a+1)*(a+2)*(a+b+3)*(2*a^2*b+2*a^2+2*a*b^2+14*a*b+11*a+6*b^2+23*b+14) := by positivity
  linarith

theorem strict_transfer_gcd (k l : ℕ) (hk : 0<k) (hd : k+2≤l) :
    linearScore k l (k.gcd l) <
      linearScore (k+1 : ℕ) (l-1 : ℕ) ((k+1).gcd (l-1)) := by
  rw [Nat.cast_add, Nat.cast_one, Nat.cast_sub (by omega : 1≤l), Nat.cast_one]
  apply strict_transfer_real
  · exact_mod_cast (by omega : 1≤k)
  · exact_mod_cast hd
  · positivity
  · rw [← Nat.cast_sub (by omega : k≤l)]
    exact_mod_cast (gcd_le_gap k l (by omega))
  · positivity

/-- The actual word's A-set and complement B-set in a fixed-length interval. -/
def aPositions (k : ℕ) (x : ℕ → ℕ) : Finset ℕ := image (position x) (range (k+1))
def bPositions (k l : ℕ) (x : ℕ → ℕ) : Finset ℕ :=
  range ((k+1)+(l+1)) \ aPositions k x

theorem position_injOn (k l : ℕ) (x : ℕ → ℕ) (hx : Valid k l x) :
    Set.InjOn (position x) (↑(range (k+1)) : Set ℕ) := by
  intro i hi j hj he
  have hi' : i≤k := by simpa using hi
  have hj' : j≤k := by simpa using hj
  rcases lt_trichotomy i j with h|h|h
  · exact False.elim ((ne_of_lt (position_strict k l x hx i j h hj')) he)
  · exact h
  · exact False.elim ((ne_of_gt (position_strict k l x hx j i h hi')) he)

theorem aPositions_subset (k l : ℕ) (x : ℕ → ℕ) (hx : Valid k l x) :
    aPositions k x ⊆ range ((k+1)+(l+1)) := by
  intro i hi
  obtain ⟨j,hj,rfl⟩ := mem_image.mp hi
  exact mem_range.mpr (position_bound k l x hx j (by simpa using hj))

theorem word_counts (k l : ℕ) (x : ℕ → ℕ) (hx : Valid k l x) :
    (aPositions k x).card = k+1 ∧ (bPositions k l x).card = l+1 := by
  have hA : (aPositions k x).card = k+1 := by
    unfold aPositions
    rw [card_image_iff.mpr (position_injOn k l x hx), card_range]
  exact ⟨hA, by rw [bPositions, card_sdiff_of_subset (aPositions_subset k l x hx), card_range, hA]; omega⟩

theorem earlier_aPositions (k l : ℕ) (x : ℕ → ℕ) (hx : Valid k l x)
    (j : ℕ) (hj : j≤k) :
    aPositions k x ∩ range (position x j) = image (position x) (range j) := by
  ext n
  constructor
  · intro hn
    obtain ⟨ha,hb⟩ := mem_inter.mp hn
    obtain ⟨i,hi,rfl⟩ := mem_image.mp ha
    have hi' : i≤k := by simpa using hi
    have hp := mem_range.mp hb
    apply mem_image.mpr
    refine ⟨i, mem_range.mpr ?_, rfl⟩
    by_contra! h
    rcases eq_or_lt_of_le h with hh|hh
    · subst i
      exact (lt_irrefl _) hp
    · exact (not_lt_of_ge (position_strict k l x hx j i hh hi').le) hp
  · intro hn
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hn
    have hi' := mem_range.mp hi
    exact mem_inter.mpr ⟨mem_image.mpr ⟨i, mem_range.mpr (by omega),rfl⟩,
      mem_range.mpr (position_strict k l x hx i j hi' hj)⟩

theorem rank_list_realized (k l : ℕ) (x : ℕ → ℕ) (hx : Valid k l x)
    (j : ℕ) (hj : j≤k) :
    ((bPositions k l x).filter (fun i => i<position x j)).card = x j := by
  have hh : (bPositions k l x).filter (fun i => i<position x j) =
      range (position x j) \ aPositions k x := by
    ext n
    simp only [bPositions, mem_filter, mem_sdiff, mem_range]
    constructor
    · intro h
      exact ⟨h.2,h.1.2⟩
    · intro h
      exact ⟨⟨h.1.trans (position_bound k l x hx j hj),h.2⟩,h.1⟩
  rw [hh, card_sdiff, earlier_aPositions k l x hx j hj, card_range]
  have hinj : Set.InjOn (position x) (↑(range j) : Set ℕ) :=
    (position_injOn k l x hx).mono (by
      intro i hi
      exact mem_range.mpr (by have := mem_range.mp hi; omega))
  rw [card_image_iff.mpr hinj, card_range]
  unfold position
  omega

/-- Exact unordered B-pair count to either side of the chosen A-pair. -/
theorem earlier_bad_B_pairs (k l : ℕ) (x : ℕ → ℕ) (hx : Valid k l x)
    (j : ℕ) (hj : j≤k) :
    (((bPositions k l x).filter (fun i => i<position x j)).powersetCard 2).card
      = (x j).choose 2 := by
  rw [card_powersetCard, rank_list_realized k l x hx j hj]


theorem position_not_B (k l : ℕ) (x : ℕ → ℕ) (j : ℕ) (hj : j≤k) :
    position x j ∉ bPositions k l x := by
  intro h
  have ha : position x j ∈ aPositions k x := mem_image.mpr ⟨j,mem_range.mpr (by omega),rfl⟩
  exact (mem_sdiff.mp h).2 ha

theorem later_B_count (k l : ℕ) (x : ℕ → ℕ) (hx : Valid k l x)
    (j : ℕ) (hj : j≤k) :
    ((bPositions k l x).filter (fun i => position x j < i)).card = l+1-x j := by
  classical
  let s := bPositions k l x
  let pred := fun i : ℕ => i<position x j
  have hfilter : s.filter (fun i => position x j < i) = s.filter (fun i => ¬pred i) := by
    ext i
    simp only [mem_filter, pred]
    constructor
    · intro h
      exact ⟨h.1,not_lt_of_gt h.2⟩
    · intro h
      refine ⟨h.1, ?_⟩
      have hne : i≠position x j := fun he => (position_not_B k l x j hj) (by simpa [he] using h.1)
      omega
  have hc : (s.filter pred).card + (s.filter (fun i => ¬pred i)).card = s.card :=
    card_filter_add_card_filter_not pred
  have hb := (word_counts k l x hx).2
  have he := rank_list_realized k l x hx j hj
  change (s.filter pred).card = x j at he
  change s.card=l+1 at hb
  rw [hfilter]
  omega

/-- Literal bad-pair count in the realized word: for every A pair, count
two-element B subsets in the two outside arcs of the line. -/
def wordBadCount (k l : ℕ) (x : ℕ → ℕ) : ℝ :=
  ∑ i ∈ range (k+1), ∑ j ∈ range (k+1),
    if i<j then
      ((((bPositions k l x).filter (fun h => h<position x i)).powersetCard 2).card:ℝ) +
      ((((bPositions k l x).filter (fun h => position x j < h)).powersetCard 2).card:ℝ)
    else 0

theorem wordBadCount_eq (k l : ℕ) (x : ℕ → ℕ) (hx : Valid k l x) :
    wordBadCount k l x = badPairCount k l x := by
  unfold wordBadCount badPairCount
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  intro j hj
  split_ifs
  · rw [earlier_bad_B_pairs k l x hx i (by simpa using hi),
      card_powersetCard, later_B_count k l x hx j (by simpa using hj)]
  · rfl

theorem literal_word_optimum (k l : ℕ) (hk : 0<k) :
    (∃ x, Valid k l x ∧ wordBadCount k l x =
      ((k:ℝ)^2*(l:ℝ)^2-(k:ℝ)^2-(l:ℝ)^2+(k.gcd l : ℝ)^2)/12) ∧
    (∀ x, Valid k l x →
      ((k:ℝ)^2*(l:ℝ)^2-(k:ℝ)^2-(l:ℝ)^2+(k.gcd l : ℝ)^2)/12 ≤ wordBadCount k l x) := by
  constructor
  · refine ⟨optimum k l, optimum_valid k l hk, ?_⟩
    rw [wordBadCount_eq k l _ (optimum_valid k l hk), exact_bad_minimum k l hk]
  · intro x hx
    rw [wordBadCount_eq k l x hx]
    exact (exact_minimizer k l hk).2 x hx
end
end LoebWestFinite

#print axioms LoebWestFinite.position_strict
#print axioms LoebWestFinite.position_bound
#print axioms LoebWestFinite.pair_count_reindex
#print axioms LoebWestFinite.optimum_valid
#print axioms LoebWestFinite.scalar_min
#print axioms LoebWestFinite.badPairCount_optimal
#print axioms LoebWestFinite.sum_coprime_residues
#print axioms LoebWestFinite.sum_periodic_blocks
#print axioms LoebWestFinite.sum_gcd_grid
#print axioms LoebWestFinite.sum_real_indices
#print axioms LoebWestFinite.sum_real_squares
#print axioms LoebWestFinite.optimum_scalar_residue
#print axioms LoebWestFinite.exact_bad_minimum
#print axioms LoebWestFinite.exact_minimizer
#print axioms LoebWestFinite.gcd_le_gap
#print axioms LoebWestFinite.strict_transfer_real
#print axioms LoebWestFinite.strict_transfer_gcd
#print axioms LoebWestFinite.position_injOn
#print axioms LoebWestFinite.aPositions_subset
#print axioms LoebWestFinite.word_counts
#print axioms LoebWestFinite.earlier_aPositions
#print axioms LoebWestFinite.rank_list_realized
#print axioms LoebWestFinite.earlier_bad_B_pairs
#print axioms LoebWestFinite.position_not_B
#print axioms LoebWestFinite.later_B_count
#print axioms LoebWestFinite.wordBadCount_eq
#print axioms LoebWestFinite.literal_word_optimum
