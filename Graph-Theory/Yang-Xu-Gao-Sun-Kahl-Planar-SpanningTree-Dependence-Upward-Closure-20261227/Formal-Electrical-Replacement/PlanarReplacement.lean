import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

open scoped BigOperators

namespace PlanarReplacement

variable {I : Type}

abbrev V (I : Type) := Bool ⊕ I

/-- Each underlying undirected unit edge is listed once, with either orientation. -/
def energy (E : Finset (V I × V I)) (f : V I → ℝ) : ℝ :=
  ∑ e ∈ E, (f e.1 - f e.2)^2

def potential (u v : ℝ) (q : I → ℝ) : V I → ℝ
  | .inl false => u
  | .inl true => v
  | .inr j => q j

def unitEnergy (E : Finset (V I × V I)) (q : I → ℝ) : ℝ :=
  energy E (potential 0 1 q)

def copyEnergy (E : Finset (V I × V I)) (u v : ℝ) (q : I → ℝ) : ℝ :=
  energy E (potential u v q)

def UnitMin (E : Finset (V I × V I)) (c : ℝ) (q₀ : I → ℝ) : Prop :=
  unitEnergy E q₀ = c ∧ ∀ q : I → ℝ, c ≤ unitEnergy E q

theorem energy_nonneg (E : Finset (V I × V I)) (f : V I → ℝ) :
    0 ≤ energy E f := Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem energy_affine (E : Finset (V I × V I)) (f : V I → ℝ) (u d : ℝ) :
    energy E (fun j => u+d*f j) = d^2 * energy E f := by
  unfold energy
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro e he
  ring

def scaled (u v : ℝ) (q : I → ℝ) : I → ℝ := fun j => u+(v-u)*q j

theorem potential_affine (u v : ℝ) (q : I → ℝ) :
    potential u v (scaled u v q) =
      fun j => u+(v-u)*potential 0 1 q j := by
  funext j
  rcases j with a | a
  · cases a <;> simp [potential]
  · rfl

theorem copy_scaled (E : Finset (V I × V I)) (u v : ℝ) (q : I → ℝ) :
    copyEnergy E u v (scaled u v q) = (v-u)^2 * unitEnergy E q := by
  unfold copyEnergy unitEnergy
  rw [potential_affine, energy_affine]

theorem copy_lower (E : Finset (V I × V I)) (c : ℝ) (q₀ : I → ℝ)
    (h : UnitMin E c q₀) (u v : ℝ) (q : I → ℝ) :
    c * (v-u)^2 ≤ copyEnergy E u v q := by
  by_cases huv : v = u
  · subst v
    rw [show c*(u-u)^2=0 by ring]
    exact energy_nonneg E _
  · let r : I → ℝ := fun j => (q j-u)/(v-u)
    have hr : scaled u v r = q := by
      funext j
      simp [scaled, r]
      field_simp [sub_ne_zero.mpr huv]
      ring
    rw [← hr, copy_scaled]
    have hx := mul_le_mul_of_nonneg_left (h.2 r) (sq_nonneg (v-u))
    simpa [mul_comm] using hx

theorem copy_attained (E : Finset (V I × V I)) (c : ℝ) (q₀ : I → ℝ)
    (h : UnitMin E c q₀) (u v : ℝ) :
    copyEnergy E u v (scaled u v q₀) = c*(v-u)^2 := by
  rw [copy_scaled, h.1, mul_comm]

/-- Actual m books of k length-two paths, with disjoint internal copy potentials.
The connector potential is t(i); each middle vertex is y(i,j).
Every path edge is replaced by one independent full copy of E. -/
def chainEnergy (E : Finset (V I × V I)) (m k : Nat)
    (t : Nat → ℝ) (y : Nat → Nat → ℝ)
    (qL qR : Nat → Nat → I → ℝ) : ℝ :=
  ∑ i ∈ Finset.range m, ∑ j ∈ Finset.range k,
    (copyEnergy E (t i) (y i j) (qL i j) +
     copyEnergy E (y i j) (t (i+1)) (qR i j))

def closedEnergy (E : Finset (V I × V I)) (m k : Nat)
    (t : Nat → ℝ) (y : Nat → Nat → ℝ)
    (qL qR : Nat → Nat → I → ℝ) : ℝ :=
  chainEnergy E m k t y qL qR + (t m-t 0)^2

theorem path_lower (E : Finset (V I × V I)) (c : ℝ) (q₀ : I → ℝ)
    (hc : 0 ≤ c) (h : UnitMin E c q₀)
    (a b w : ℝ) (q r : I → ℝ) :
    c/2*(b-a)^2 ≤ copyEnergy E a w q + copyEnergy E w b r := by
  have h₁ := copy_lower E c q₀ h a w q
  have h₂ := copy_lower E c q₀ h w b r
  have h₃ := mul_nonneg hc (sq_nonneg (2*w-a-b))
  nlinarith

theorem chain_lower (E : Finset (V I × V I)) (c : ℝ) (q₀ : I → ℝ)
    (hc : 0 ≤ c) (h : UnitMin E c q₀) (m k : Nat)
    (t : Nat → ℝ) (y : Nat → Nat → ℝ) (qL qR : Nat → Nat → I → ℝ) :
    (k:ℝ)*c/2*(∑ i ∈ Finset.range m, (t (i+1)-t i)^2) ≤
      chainEnergy E m k t y qL qR := by
  unfold chainEnergy
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  have hh := Finset.sum_le_sum (s := Finset.range k) (fun j hj =>
    path_lower E c q₀ hc h (t i) (t (i+1)) (y i j) (qL i j) (qR i j))
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul] at hh
  convert hh using 1
  ring

theorem telescoping (m : Nat) (t : Nat → ℝ) :
    ∑ i ∈ Finset.range m, (t (i+1)-t i) = t m-t 0 := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, ih]
    ring

theorem gap_square_lower (m : Nat) (hm : 0 < m) (t : Nat → ℝ)
    (h0 : t 0 = 0) (h1 : t m = 1) :
    1/(m:ℝ) ≤ ∑ i ∈ Finset.range m, (t (i+1)-t i)^2 := by
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  let a : ℝ := 1/(m:ℝ)
  have ha : (m:ℝ)*a = 1 := by dsimp [a]; field_simp
  have ht : ∑ i ∈ Finset.range m, (t (i+1)-t i) = 1 := by rw [telescoping,h0,h1]; ring
  have hh : 0 ≤ ∑ i ∈ Finset.range m, (t (i+1)-t i-a)^2 :=
    Finset.sum_nonneg fun _ _ => sq_nonneg _
  have he : (∑ i ∈ Finset.range m, (t (i+1)-t i-a)^2) =
      (∑ i ∈ Finset.range m, (t (i+1)-t i)^2) - 2*a + (m:ℝ)*a^2 := by
    calc
      _ = ∑ i ∈ Finset.range m, ((t (i+1)-t i)^2 - (2*a)*(t (i+1)-t i) + a^2) := by
        apply Finset.sum_congr rfl
        intro i hi
        ring
      _ = _ := by
        rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ht]
        simp [Finset.sum_const, nsmul_eq_mul]
  rw [he] at hh
  have ha2 : (m:ℝ)*a^2 = a := by linear_combination a*ha
  rw [ha2] at hh
  linarith

theorem closed_lower (E : Finset (V I × V I)) (c : ℝ) (q₀ : I → ℝ)
    (hc : 0 ≤ c) (h : UnitMin E c q₀) (m k : Nat) (hm : 0 < m)
    (t : Nat → ℝ) (y : Nat → Nat → ℝ) (qL qR : Nat → Nat → I → ℝ)
    (h0 : t 0 = 0) (h1 : t m = 1) :
    1+(k:ℝ)*c/(2*(m:ℝ)) ≤ closedEnergy E m k t y qL qR := by
  have hA := chain_lower E c q₀ hc h m k t y qL qR
  have hB := gap_square_lower m hm t h0 h1
  have hC := mul_le_mul_of_nonneg_left hB (show 0 ≤ (k:ℝ)*c/2 by positivity)
  unfold closedEnergy
  rw [h0,h1]
  have hb : (k:ℝ)*c/(2*(m:ℝ)) ≤ chainEnergy E m k t y qL qR := by
    calc
      _ = (k:ℝ)*c/2*(1/(m:ℝ)) := by ring
      _ ≤ _ := hC.trans hA
  nlinarith

noncomputable def linear (m i : Nat) : ℝ := (i:ℝ)/(m:ℝ)
noncomputable def middle (m i : Nat) : ℝ := (linear m i + linear m (i+1))/2

theorem linear_gap (m i : Nat) : linear m (i+1)-linear m i = 1/(m:ℝ) := by
  unfold linear
  push_cast
  ring

theorem chain_attained (E : Finset (V I × V I)) (c : ℝ) (q₀ : I → ℝ)
    (h : UnitMin E c q₀) (m k : Nat) (hm : 0 < m) :
    chainEnergy E m k (linear m) (fun i _ => middle m i)
      (fun i _ => scaled (linear m i) (middle m i) q₀)
      (fun i _ => scaled (middle m i) (linear m (i+1)) q₀) =
        (k:ℝ)*c/(2*(m:ℝ)) := by
  have hm' : (m:ℝ) ≠ 0 := by exact_mod_cast Nat.ne_of_gt hm
  have hg (i : Nat) :
      middle m i-linear m i = 1/(2*(m:ℝ)) ∧
      linear m (i+1)-middle m i = 1/(2*(m:ℝ)) := by
    unfold middle
    have hh := linear_gap m i
    constructor <;> field_simp [hm'] at * <;> linarith
  unfold chainEnergy
  simp_rw [copy_attained E c q₀ h, (hg _).1, (hg _).2]
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  field_simp [hm']
  ring

theorem exact_closed_min (E : Finset (V I × V I)) (c : ℝ) (q₀ : I → ℝ)
    (hc : 0 ≤ c) (h : UnitMin E c q₀) (m k : Nat) (hm : 0 < m) :
    (∀ t y qL qR, t 0 = 0 → t m = 1 →
      1+(k:ℝ)*c/(2*(m:ℝ)) ≤ closedEnergy E m k t y qL qR) ∧
    (∃ t y qL qR, t 0 = 0 ∧ t m = 1 ∧
      closedEnergy E m k t y qL qR = 1+(k:ℝ)*c/(2*(m:ℝ))) := by
  constructor
  · exact fun t y qL qR => closed_lower E c q₀ hc h m k hm t y qL qR
  · refine ⟨linear m, fun i _ => middle m i,
      fun i _ => scaled (linear m i) (middle m i) q₀,
      fun i _ => scaled (middle m i) (linear m (i+1)) q₀, ?_, ?_, ?_⟩
    · simp [linear]
    · simp [linear, Nat.ne_of_gt hm]
    · unfold closedEnergy
      rw [chain_attained E c q₀ h m k hm]
      simp [linear, Nat.ne_of_gt hm, add_comm]

/-- All-copy energy bound, expressing Rayleigh's restriction argument
without assuming an electrical network monotonicity theorem. -/
theorem copyEnergy_nonneg (E : Finset (V I × V I)) (u v : ℝ) (q : I → ℝ) :
    0 ≤ copyEnergy E u v q := energy_nonneg E _

theorem closed_dominates_left (E : Finset (V I × V I)) (m k : Nat)
    (t : Nat → ℝ) (y : Nat → Nat → ℝ) (qL qR : Nat → Nat → I → ℝ)
    (i j : Nat) (hi : i < m) (hj : j < k) :
    copyEnergy E (t i) (y i j) (qL i j) ≤ closedEnergy E m k t y qL qR := by
  unfold closedEnergy chainEnergy
  have h₁ := copyEnergy_nonneg E (y i j) (t (i+1)) (qR i j)
  have h₂ : copyEnergy E (t i) (y i j) (qL i j) + copyEnergy E (y i j) (t (i+1)) (qR i j) ≤
      ∑ l ∈ Finset.range k, (copyEnergy E (t i) (y i l) (qL i l) +
        copyEnergy E (y i l) (t (i+1)) (qR i l)) :=
    Finset.single_le_sum (fun a ha => add_nonneg
      (copyEnergy_nonneg E (t i) (y i a) (qL i a))
      (copyEnergy_nonneg E (y i a) (t (i+1)) (qR i a))) (Finset.mem_range.mpr hj)
  have h₃ : (∑ l ∈ Finset.range k, (copyEnergy E (t i) (y i l) (qL i l) +
        copyEnergy E (y i l) (t (i+1)) (qR i l))) ≤
      ∑ a ∈ Finset.range m, ∑ b ∈ Finset.range k,
        (copyEnergy E (t a) (y a b) (qL a b) +
         copyEnergy E (y a b) (t (a+1)) (qR a b)) :=
    Finset.single_le_sum (fun a ha => Finset.sum_nonneg fun b hb =>
      add_nonneg (copyEnergy_nonneg E (t a) (y a b) (qL a b))
        (copyEnergy_nonneg E (y a b) (t (a+1)) (qR a b))) (Finset.mem_range.mpr hi)
  have h₄ := sq_nonneg (t m-t 0)
  linarith

theorem closed_dominates_right (E : Finset (V I × V I)) (m k : Nat)
    (t : Nat → ℝ) (y : Nat → Nat → ℝ) (qL qR : Nat → Nat → I → ℝ)
    (i j : Nat) (hi : i < m) (hj : j < k) :
    copyEnergy E (y i j) (t (i+1)) (qR i j) ≤ closedEnergy E m k t y qL qR := by
  unfold closedEnergy chainEnergy
  have h₁ := copyEnergy_nonneg E (t i) (y i j) (qL i j)
  have h₂ : copyEnergy E (t i) (y i j) (qL i j) + copyEnergy E (y i j) (t (i+1)) (qR i j) ≤
      ∑ l ∈ Finset.range k, (copyEnergy E (t i) (y i l) (qL i l) +
        copyEnergy E (y i l) (t (i+1)) (qR i l)) :=
    Finset.single_le_sum (fun a ha => add_nonneg
      (copyEnergy_nonneg E (t i) (y i a) (qL i a))
      (copyEnergy_nonneg E (y i a) (t (i+1)) (qR i a))) (Finset.mem_range.mpr hj)
  have h₃ : (∑ l ∈ Finset.range k, (copyEnergy E (t i) (y i l) (qL i l) +
        copyEnergy E (y i l) (t (i+1)) (qR i l))) ≤
      ∑ a ∈ Finset.range m, ∑ b ∈ Finset.range k,
        (copyEnergy E (t a) (y a b) (qL a b) +
         copyEnergy E (y a b) (t (a+1)) (qR a b)) :=
    Finset.single_le_sum (fun a ha => Finset.sum_nonneg fun b hb =>
      add_nonneg (copyEnergy_nonneg E (t a) (y a b) (qL a b))
        (copyEnergy_nonneg E (y a b) (t (a+1)) (qR a b))) (Finset.mem_range.mpr hi)
  have h₄ := sq_nonneg (t m-t 0)
  linarith

/-- Unit-voltage local minimization along EVERY edge of the seed network:
the local conductance lower bound is uniform. -/
def EdgeFloor (E : Finset (V I × V I)) (C : ℝ) : Prop :=
  ∀ e ∈ E, ∀ f : V I → ℝ, f e.1 = 0 → f e.2 = 1 → C ≤ energy E f

theorem all_left_edges (E : Finset (V I × V I)) (C : ℝ) (h : EdgeFloor E C)
    (m k : Nat) (t : Nat → ℝ) (y : Nat → Nat → ℝ) (qL qR : Nat → Nat → I → ℝ)
    (i j : Nat) (hi : i < m) (hj : j < k) (e : V I × V I) (he : e ∈ E)
    (h0 : potential (t i) (y i j) (qL i j) e.1 = 0)
    (h1 : potential (t i) (y i j) (qL i j) e.2 = 1) :
    C ≤ closedEnergy E m k t y qL qR :=
  (h e he _ h0 h1).trans (closed_dominates_left E m k t y qL qR i j hi hj)

theorem all_right_edges (E : Finset (V I × V I)) (C : ℝ) (h : EdgeFloor E C)
    (m k : Nat) (t : Nat → ℝ) (y : Nat → Nat → ℝ) (qL qR : Nat → Nat → I → ℝ)
    (i j : Nat) (hi : i < m) (hj : j < k) (e : V I × V I) (he : e ∈ E)
    (h0 : potential (y i j) (t (i+1)) (qR i j) e.1 = 0)
    (h1 : potential (y i j) (t (i+1)) (qR i j) e.2 = 1) :
    C ≤ closedEnergy E m k t y qL qR :=
  (h e he _ h0 h1).trans (closed_dominates_right E m k t y qL qR i j hi hj)

theorem exact_target (E : Finset (V I × V I)) (c : ℝ) (q₀ : I → ℝ)
    (hc : 0 < c) (h : UnitMin E c q₀) (C : ℝ) (hC : EdgeFloor E C)
    (m k : Nat) (hm : 0 < m) (r : ℝ)
    (hR : 1+(k:ℝ)*c/(2*(m:ℝ)) = 1/r) (hfloor : 1/r ≤ C) :
    (∀ t y qL qR, t 0 = 0 → t m = 1 →
      1/r ≤ closedEnergy E m k t y qL qR) ∧
    (∃ t y qL qR, t 0 = 0 ∧ t m = 1 ∧ closedEnergy E m k t y qL qR = 1/r) ∧
    (∀ t y qL qR i j, i < m → j < k → ∀ e ∈ E,
      (potential (t i) (y i j) (qL i j) e.1 = 0 →
        potential (t i) (y i j) (qL i j) e.2 = 1 →
        1/r ≤ closedEnergy E m k t y qL qR) ∧
      (potential (y i j) (t (i+1)) (qR i j) e.1 = 0 →
        potential (y i j) (t (i+1)) (qR i j) e.2 = 1 →
        1/r ≤ closedEnergy E m k t y qL qR)) := by
  obtain ⟨ha,hb⟩ := exact_closed_min E c q₀ hc.le h m k hm
  refine ⟨?_,?_,?_⟩
  · simpa only [hR] using ha
  · simpa only [hR] using hb
  · intro t y qL qR i j hi hj e he
    exact ⟨fun h0 h1 => hfloor.trans (all_left_edges E C hC m k t y qL qR i j hi hj e he h0 h1),
      fun h0 h1 => hfloor.trans (all_right_edges E C hC m k t y qL qR i j hi hj e he h0 h1)⟩

/-- Exact choice of number of books and parallel paths for arbitrary
positive rational seed conductance and target resistance below one. -/
theorem rational_book_counts (c r : ℚ) (hc : 0 < c) (hr : 0 < r) (hr1 : r < 1) :
    ∃ m k : Nat, 2 ≤ m ∧ 0 < k ∧
      1+(k:ℝ)*(c:ℝ)/(2*(m:ℝ)) = 1/(r:ℝ) := by
  let q : ℚ := (1/r-1)/c
  have hq : 0 < q := by
    dsimp [q]
    apply div_pos _ hc
    rw [sub_pos, lt_div_iff₀ hr]
    linarith
  have hn : 0 < q.num := Rat.num_pos.mpr hq
  have hd : 0 < q.den := Rat.den_pos q
  have hnn : 0 < q.num.toNat := by omega
  refine ⟨2*q.den,4*q.num.toNat, by omega, by omega,?_⟩
  have hnum : ((q.num.toNat : Nat) : ℝ) = (q.num : ℝ) := by
    exact_mod_cast Int.toNat_of_nonneg hn.le
  have hqd : (q:ℝ) = (q.num:ℝ)/(q.den:ℝ) := Rat.cast_def q
  have hc' : (0:ℝ)<(c:ℝ) := by exact_mod_cast hc
  have hr' : (0:ℝ)<(r:ℝ) := by exact_mod_cast hr
  have hd' : (0:ℝ)<(q.den:ℝ) := by exact_mod_cast hd
  have hqc : (q:ℝ) = (1/(r:ℝ)-1)/(c:ℝ) := by
    simp [q]
  push_cast
  rw [hnum]
  have he : (q.num:ℝ)/(q.den:ℝ) = (1/(r:ℝ)-1)/(c:ℝ) := hqd.symm.trans hqc
  have hmul : (q.num:ℝ)/(q.den:ℝ)*(c:ℝ) = 1/(r:ℝ)-1 := by
    rw [he]
    field_simp
  calc
    _ = 1 + (q.num:ℝ)/(q.den:ℝ)*(c:ℝ) := by ring
    _ = _ := by rw [hmul]; ring



/-- A single certificate for exact closed-edge conductance and a uniform
lower conductance bound along every other edge in all full copies. -/
def TargetCertificate (E : Finset (V I × V I)) (m k : Nat) (r : ℝ) : Prop :=
    (∀ t y qL qR, t 0 = 0 → t m = 1 →
      1/r ≤ closedEnergy E m k t y qL qR) ∧
    (∃ t y qL qR, t 0 = 0 ∧ t m = 1 ∧ closedEnergy E m k t y qL qR = 1/r) ∧
    (∀ t y qL qR i j, i < m → j < k → ∀ e ∈ E,
      (potential (t i) (y i j) (qL i j) e.1 = 0 →
        potential (t i) (y i j) (qL i j) e.2 = 1 →
        1/r ≤ closedEnergy E m k t y qL qR) ∧
      (potential (y i j) (t (i+1)) (qR i j) e.1 = 0 →
        potential (y i j) (t (i+1)) (qR i j) e.2 = 1 →
        1/r ≤ closedEnergy E m k t y qL qR))

theorem rational_target (E : Finset (V I × V I)) (c r : ℚ) (q₀ : I → ℝ)
    (hc : 0 < c) (hr : 0 < r) (hr1 : r < 1) (h : UnitMin E (c:ℝ) q₀)
    (C : ℝ) (hC : EdgeFloor E C) (hfloor : 1/(r:ℝ) ≤ C) :
    ∃ m k : Nat, 2 ≤ m ∧ 0 < k ∧ TargetCertificate E m k (r:ℝ) := by
  obtain ⟨m,k,hm,hk,he⟩ := rational_book_counts c r hc hr hr1
  exact ⟨m,k,hm,hk,exact_target E _ q₀ (by exact_mod_cast hc) h C hC m k (by omega) _ he hfloor⟩

end PlanarReplacement

#print axioms PlanarReplacement.energy_nonneg
#print axioms PlanarReplacement.energy_affine
#print axioms PlanarReplacement.potential_affine
#print axioms PlanarReplacement.copy_scaled
#print axioms PlanarReplacement.copy_lower
#print axioms PlanarReplacement.copy_attained
#print axioms PlanarReplacement.path_lower
#print axioms PlanarReplacement.chain_lower
#print axioms PlanarReplacement.telescoping
#print axioms PlanarReplacement.gap_square_lower
#print axioms PlanarReplacement.closed_lower
#print axioms PlanarReplacement.linear_gap
#print axioms PlanarReplacement.chain_attained
#print axioms PlanarReplacement.exact_closed_min
#print axioms PlanarReplacement.copyEnergy_nonneg
#print axioms PlanarReplacement.closed_dominates_left
#print axioms PlanarReplacement.closed_dominates_right
#print axioms PlanarReplacement.all_left_edges
#print axioms PlanarReplacement.all_right_edges
#print axioms PlanarReplacement.exact_target
#print axioms PlanarReplacement.rational_book_counts

#print axioms PlanarReplacement.rational_target
