import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Data.Real.Basic
import Mathlib.Order.SuccPred.Archimedean
import Mathlib.Tactic

namespace CubeCritical
noncomputable section
open Finset

def S (j r : ℕ) : ℕ := ∑ i ∈ range r, j.choose i

def B (α : ℝ) (j r : ℕ) : ℝ := (j.choose r : ℝ) - α*(S j r : ℝ)

def Good (α : ℝ) (j r : ℕ) : Prop :=
  r≤j ∧ (r:ℝ)*(2+α)≤(j:ℝ)+1 ∧ (j:ℝ)+1≤((r:ℝ)+1)*(2+α)

def MaxRow (α : ℝ) (j r : ℕ) : Prop :=
  r≤j ∧ ∀ k≤j, B α j k≤B α j r

theorem S_succ (j r : ℕ) : S j (r+1)=S j r+j.choose r := by
  simp [S,sum_range_succ]

theorem row_increment (α : ℝ) (j r : ℕ) (h : r≤j) :
    ((r:ℝ)+1)*(B α j (r+1)-B α j r) =
      (j.choose r : ℝ)*((j:ℝ)+1-((r:ℝ)+1)*(2+α)) := by
  have hc := Nat.choose_succ_right_eq j r
  have hh : (j.choose (r+1):ℝ)*((r:ℝ)+1) =
      (j.choose r:ℝ)*((j:ℝ)-r) := by exact_mod_cast hc
  unfold B
  rw [S_succ,Nat.cast_add]
  linear_combination hh

theorem row_step (α : ℝ) (j r : ℕ) (h : r≤j) :
    B α j r≤ B α j (r+1) ↔ ((r:ℝ)+1)*(2+α)≤(j:ℝ)+1 := by
  have h₁ : 0<(r:ℝ)+1 := by positivity
  have h₂ : 0<(j.choose r:ℝ) := by exact_mod_cast Nat.choose_pos h
  have hh := row_increment α j r h
  constructor
  · intro hb
    have hx := mul_nonneg h₁.le (sub_nonneg.mpr hb)
    rw [hh] at hx
    exact sub_nonneg.mp ((mul_nonneg_iff_of_pos_left h₂).mp hx)
  · intro hb
    have hx := mul_nonneg h₂.le (sub_nonneg.mpr hb)
    rw [←hh] at hx
    exact sub_nonneg.mp ((mul_nonneg_iff_of_pos_left h₁).mp hx)

theorem row_step_down (α : ℝ) (j r : ℕ) (h : r≤j) :
    B α j (r+1)≤ B α j r ↔ (j:ℝ)+1≤((r:ℝ)+1)*(2+α) := by
  have h₁ : 0<(r:ℝ)+1 := by positivity
  have h₂ : 0<(j.choose r:ℝ) := by exact_mod_cast Nat.choose_pos h
  have hh := row_increment α j r h
  constructor
  · intro hb
    have hx := mul_nonpos_of_nonneg_of_nonpos h₁.le (sub_nonpos.mpr hb)
    rw [hh] at hx
    apply sub_nonpos.mp
    by_contra! hneg
    exact (not_lt_of_ge hx) (mul_pos h₂ hneg)
  · intro hb
    have hx := mul_nonpos_of_nonneg_of_nonpos h₂.le (sub_nonpos.mpr hb)
    rw [←hh] at hx
    apply sub_nonpos.mp
    by_contra! hneg
    exact (not_lt_of_ge hx) (mul_pos h₁ hneg)

theorem good_maxrow (α : ℝ) (ha : 0<α) (j r : ℕ) (hr : Good α j r) :
    MaxRow α j r := by
  refine ⟨hr.1,?_⟩
  have hp : 0≤2+α := by linarith
  intro k hk
  rcases le_or_gt k r with hkr|hrk
  · have hm : MonotoneOn (B α j) (Set.Icc (0:ℕ) r) := by
      apply monotoneOn_of_le_succ Set.ordConnected_Icc
      intro a _ ha₁ ha₂
      change a+1 ∈ _ at ha₂
      change _ ≤ _ at ⊢
      simp only [Order.succ_eq_add_one]
      have hh : a+1≤r := ha₂.2
      have hc : (a:ℝ)+1≤r := by exact_mod_cast hh
      exact (row_step α j a (by have hrr := hr.1; omega)).mpr ((mul_le_mul_of_nonneg_right hc hp).trans hr.2.1)
    exact hm ⟨Nat.zero_le _,hkr⟩ ⟨Nat.zero_le _,le_rfl⟩ hkr
  · have hm : AntitoneOn (B α j) (Set.Icc r j) := by
      apply antitoneOn_of_succ_le Set.ordConnected_Icc
      intro a _ ha₁ ha₂
      change a+1 ∈ _ at ha₂
      change _ ≤ _ at ⊢
      simp only [Order.succ_eq_add_one]
      have hc : (r:ℝ)+1≤(a:ℝ)+1 := by exact_mod_cast (Nat.add_le_add_right ha₁.1 1)
      exact (row_step_down α j a (by exact ha₁.2)).mpr (hr.2.2.trans (mul_le_mul_of_nonneg_right hc hp))
    exact hm ⟨le_rfl,hr.1⟩ ⟨hrk.le,hk⟩ hrk.le

theorem maxrow_good (α : ℝ) (ha : 0<α) (j r : ℕ) (hr : MaxRow α j r) :
    Good α j r := by
  have hrr := hr.1
  refine ⟨hrr,?_,?_⟩
  · by_cases h : r=0
    · simp [h]; positivity
    · let k:=r-1
      have hk : k+1=r := by omega
      have hh := (row_step α j k (by omega)).mp (by rw [hk]; exact hr.2 k (by omega))
      rw [← Nat.cast_add_one, hk] at hh
      exact hh
  · by_cases h : r=j
    · subst r
      have hj : 0≤(j:ℝ) := by positivity
      nlinarith
    · exact (row_step_down α j r hr.1).mp (hr.2 (r+1) (by omega))

theorem rowmax_iff (α : ℝ) (ha : 0<α) (j r : ℕ) :
    MaxRow α j r ↔ Good α j r :=
  ⟨maxrow_good α ha j r,good_maxrow α ha j r⟩

theorem adjacent_good (α : ℝ) (ha : 0<α) (j x y : ℕ)
    (hx : Good α j x) (hy : Good α (j+1) y) : x≤y ∧ y≤x+1 := by
  constructor
  · by_contra! h
    have he : (y:ℝ)+1≤x := by exact_mod_cast (show y+1≤x by omega)
    have hh := mul_le_mul_of_nonneg_right he (show 0≤2+α by linarith)
    have hyy := hy.2.2
    push_cast at hyy
    nlinarith [hx.2.1,hyy]
  · by_contra! h
    have he : (x:ℝ)+2≤y := by exact_mod_cast (show x+2≤y by omega)
    have hh := mul_le_mul_of_nonneg_right he (show 0≤2+α by linarith)
    have hyy := hy.2.1
    push_cast at hyy
    nlinarith [hx.2.2,hyy]


def q (α : ℝ) (j : ℕ) : ℝ := ((j:ℝ)+1)/(2+α)
def upper (α : ℝ) (j : ℕ) : ℕ := ⌊q α j⌋₊
def lower (α : ℝ) (j : ℕ) : ℕ := ⌈q α j⌉₊-1

theorem q_pos (α : ℝ) (ha : 0<α) (j : ℕ) : 0<q α j := by
  unfold q
  positivity

theorem q_le (α : ℝ) (ha : 0<α) (j : ℕ) (hj : 1≤j) : q α j≤j := by
  apply (div_le_iff₀ (show 0<2+α by linarith)).mpr
  have h : (1:ℝ)≤j := by exact_mod_cast hj
  nlinarith

theorem good_interval (α : ℝ) (ha : 0<α) (j : ℕ) (hj : 1≤j) (r : ℕ) :
    Good α j r ↔ lower α j≤r ∧ r≤upper α j := by
  have hp := q_pos α ha j
  have hc : 1≤⌈q α j⌉₊ := Nat.one_le_ceil_iff.mpr hp
  have hd : 0<2+α := by linarith
  have h₁ : (r:ℝ)≤q α j ↔ (r:ℝ)*(2+α)≤(j:ℝ)+1 := le_div_iff₀ hd
  have h₂ : q α j≤(r:ℝ)+1 ↔ (j:ℝ)+1≤((r:ℝ)+1)*(2+α) := div_le_iff₀ hd
  constructor
  · intro h
    have hh := (h₂.mpr h.2.2)
    have ha' : ⌈q α j⌉₊≤r+1 := Nat.ceil_le.mpr (by push_cast; exact hh)
    exact ⟨by unfold lower; omega, (Nat.le_floor_iff hp.le).mpr (h₁.mpr h.2.1)⟩
  · intro ⟨hl,hu⟩
    have hh : ⌈q α j⌉₊≤r+1 := by unfold lower at hl; omega
    have hrr := (Nat.le_floor_iff hp.le).mp hu
    have hj' : (r:ℝ)≤j := hrr.trans (q_le α ha j hj)
    exact ⟨by exact_mod_cast hj', h₁.mp hrr, h₂.mp (by
      have hh' := Nat.ceil_le.mp hh
      push_cast at hh'
      exact hh')⟩

theorem lower_upper (α : ℝ) (j : ℕ) : lower α j≤upper α j ∧ upper α j≤lower α j+1 := by
  have h₁ := Nat.ceil_le_floor_add_one (q α j)
  have h₂ := Nat.floor_le_ceil (q α j)
  unfold lower upper
  omega

theorem good_iff_two (α : ℝ) (ha : 0<α) (j : ℕ) (hj : 1≤j) (r : ℕ) :
    Good α j r ↔ r=lower α j ∨ r=upper α j := by
  rw [good_interval α ha j hj r]
  have hh := lower_upper α j
  omega

theorem lower_good (α : ℝ) (ha : 0<α) (j : ℕ) (hj : 1≤j) : Good α j (lower α j) :=
  (good_iff_two α ha j hj _).mpr (Or.inl rfl)

theorem upper_good (α : ℝ) (ha : 0<α) (j : ℕ) (hj : 1≤j) : Good α j (upper α j) :=
  (good_iff_two α ha j hj _).mpr (Or.inr rfl)

theorem good_interior (α : ℝ) (ha : 0<α) (hb : α<1) (j r : ℕ) (hj : 2≤j)
    (hr : Good α j r) : 1≤r ∧ r<j := by
  have h₀ : (2:ℝ)≤j := by exact_mod_cast hj
  have hrr := hr.1
  constructor
  · by_contra! h
    have he : r=0 := by omega
    rw [he] at hr
    have hh := hr.2.2
    simp at hh
    linarith
  · by_contra! h
    have he : r=j := by omega
    rw [he] at hr
    have hh := hr.2.1
    nlinarith

theorem good_two (α : ℝ) (ha : 0<α) (hb : α<1) (r : ℕ) :
    Good α 2 r ↔ r=1 := by
  constructor
  · intro h
    have hh := good_interior α ha hb 2 r (by decide) h
    omega
  · intro h
    subst r
    refine ⟨by decide,?_,?_⟩ <;> norm_num <;> linarith

theorem S_mono (j : ℕ) : Monotone (S j) := by
  apply monotone_nat_of_le_succ
  intro r
  rw [S_succ]
  omega

theorem S_pascal (j r : ℕ) : S (j+1) (r+1)= S j (r+1)+S j r := by
  induction r with
  | zero => simp [S]
  | succ r ih =>
    rw [S_succ (j+1) (r+1),S_succ j (r+1),ih,Nat.choose_succ_succ,S_succ j r]
    simp only [Nat.succ_eq_add_one]
    omega

theorem S_full (j : ℕ) : S j (j+1)=2^j := Nat.sum_range_choose j

theorem S_one (j : ℕ) : S j 1=1 := by simp [S]

theorem B_one (α : ℝ) (j : ℕ) : B α j 1=(j:ℝ)-α := by simp [B,S_one]


def Layer (m r s : ℕ) : Prop := S m r≤s ∧ s≤S m (r+1)

theorem layer_cover (m s : ℕ) (hs : s≤2^m) : ∃ r≤m, Layer m r s := by
  have hf := S_full m
  have hh : ∃ k : ℕ, s≤S m (k+1) := ⟨m,by rwa [hf]⟩
  let r := Nat.find hh
  have hr := Nat.find_spec hh
  have hle : r≤m := Nat.find_min' hh (by rwa [hf])
  refine ⟨r,hle,?_,hr⟩
  by_cases h : r=0
  · simp [S,h]
  · let z := r-1
    have hz : z+1=r := by omega
    have hn : ¬s≤S m (z+1) := Nat.find_min hh (by omega)
    rw [hz] at hn
    omega

theorem layer_shift (j r x s : ℕ) (hr : 1≤r) (h : Layer j x s)
    (hx : x=r-1 ∨ x=r) : Layer (j+1) r (S j r+s) := by
  have hh : S (j+1) r=S j r+S j (r-1) := by
    have he : r-1+1=r := by omega
    simpa only [he] using S_pascal j (r-1)
  have hh' := S_pascal j r
  unfold Layer at *
  rw [hh,hh']
  rcases hx with hx|hx
  · rw [hx] at h
    have he : r-1+1=r := by omega
    rw [he] at h
    have hm := S_mono j (show r≤r+1 by omega)
    omega
  · rw [hx] at h
    have hm := S_mono j (show r-1≤r by omega)
    omega

theorem layer_unshift (j r s : ℕ) (hr : 1≤r) (h : Layer (j+1) r s) :
    ∃ s', s=S j r+s' ∧ (Layer j (r-1) s' ∨ Layer j r s') := by
  have hh : S (j+1) r=S j r+S j (r-1) := by
    have he : r-1+1=r := by omega
    simpa only [he] using S_pascal j (r-1)
  have hh' := S_pascal j r
  unfold Layer at *
  rw [hh,hh'] at h
  let s' := s-S j r
  have hsplit : s=S j r+s' := by dsimp [s']; omega
  refine ⟨s',hsplit,?_⟩
  have he : r-1+1=r := by omega
  rw [he]
  omega

/-- Exact source pointwise Harper recurrence, with a virtual zero endpoint.
    This is an explicit interface to the credited geometric/finite shadow argument,
    not an assumption about optimizing indices or values. -/
structure Harper (α : ℝ) (H : ℕ→ℕ→ℝ) : Prop where
  virtual : ∀ m≥2, H m 0=1
  singleton : ∀ m≥2, H m 1=(m:ℝ)-α
  lastButOne : ∀ m≥2, H m (2^m-1)=1-α*((2^m-1:ℕ):ℝ)
  full : ∀ m≥2, H m (2^m)= -α*((2^m:ℕ):ℝ)
  baseTwo : H 2 2=2-2*α
  step : ∀ j≥2, ∀ r, 1≤r → r≤j → ∀ s,
    (Layer j (r-1) s ∨ Layer j r s) →
    H (j+1) (S j r+s)=B α j r+H j s

def M (α : ℝ) (j : ℕ) : ℝ := B α j (lower α j)

def total (α : ℝ) : ℕ → ℝ
  | 0 => 0
  | 1 => 0
  | j+2 => if j=0 then 2-α else M α (j+1)+total α (j+1)

theorem total_two (α : ℝ) : total α 2=2-α := by simp [total]

theorem total_step (α : ℝ) (j : ℕ) (hj : 2≤j) :
    total α (j+1)=M α j+total α j := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hj
  simp [total,Nat.add_comm,Nat.add_left_comm]

theorem M_bound (α : ℝ) (ha : 0<α) (j : ℕ) (hj : 1≤j) (r : ℕ) (hr : r≤j) :
    B α j r≤M α j :=
  (good_maxrow α ha j _ (lower_good α ha j hj)).2 r hr

theorem M_eq_iff (α : ℝ) (ha : 0<α) (j : ℕ) (hj : 1≤j) (r : ℕ) (hr : r≤j) :
    B α j r=M α j ↔ Good α j r := by
  constructor
  · intro h
    apply maxrow_good α ha j r
    refine ⟨hr,?_⟩
    intro k hk
    rw [h]
    exact M_bound α ha j hj k hk
  · intro h
    apply le_antisymm (M_bound α ha j hj r hr)
    exact (good_maxrow α ha j r h).2 _ (lower_good α ha j hj).1

theorem M_lower (α : ℝ) (ha : 0<α) (j : ℕ) (hj : 1≤j) :
    (j:ℝ)-α≤M α j := by rw [← B_one]; exact M_bound α ha j hj 1 hj

theorem total_lower (α : ℝ) (ha : 0<α) (hb : α<1) (m : ℕ) (hm : 2≤m) :
    (m:ℝ)-α≤total α m := by
  induction m with
  | zero => omega
  | succ j ih =>
    by_cases h : j=1
    · subst j; simp [total_two]
    · have hj : 2≤j := by omega
      rw [total_step α j hj]
      have hh := ih hj
      have hM := M_lower α ha j (by omega)
      have hj' : (2:ℝ)≤j := by exact_mod_cast hj
      push_cast
      linarith

theorem total_strict_singleton (α : ℝ) (ha : 0<α) (hb : α<1) (j : ℕ) (hj : 2≤j) :
    (j:ℝ)+1-α< total α (j+1) := by
  rw [total_step α j hj]
  have hh := total_lower α ha hb j hj
  have hM := M_lower α ha j (by omega)
  have hj' : (2:ℝ)≤j := by exact_mod_cast hj
  linarith

theorem S_last (m : ℕ) : S m m=2^m-1 := by
  have hh := S_full m
  rw [S_succ,Nat.choose_self] at hh
  omega

theorem child_size_bound (j r s : ℕ) (hr : 1≤r) (hrj : r≤j)
    (h : Layer j (r-1) s ∨ Layer j r s) : s≤2^j := by
  rw [← S_full j]
  rcases h with h|h
  · exact h.2.trans (S_mono j (by omega))
  · exact h.2.trans (S_mono j (by omega))

theorem profile_upper (α : ℝ) (ha : 0<α) (hb : α<1) (H : ℕ→ℕ→ℝ) (hH : Harper α H)
    (m : ℕ) (hm : 2≤m) (s : ℕ) (hs : s≤2^m) : H m s≤total α m := by
  induction m generalizing s with
  | zero => omega
  | succ j ih =>
    by_cases h : j=1
    · subst j
      have hs' : s≤4 := hs
      have h3 := hH.lastButOne 2 (by decide)
      have h4 := hH.full 2 (by decide)
      norm_num at h3 h4
      interval_cases s <;> norm_num [total_two,hH.virtual,hH.singleton,h3,h4,hH.baseTwo] <;> linarith
    · have hj : 2≤j := by omega
      have htot := total_strict_singleton α ha hb j hj
      obtain ⟨r,hr,hl⟩ := layer_cover (j+1) s hs
      by_cases h0 : r=0
      · have hh : s≤1 := by subst r; simpa [S_one] using hl.2
        interval_cases s
        · rw [hH.virtual _ hm]; have hj' : (2:ℝ)≤j := by exact_mod_cast hj
          linarith
        · rw [hH.singleton _ hm]; push_cast; linarith
      · by_cases hlast : r=j+1
        · subst r
          have hlow := hl.1
          rw [S_last] at hlow
          have hpow : 0<2^(j+1) := by positivity
          have hh : s=2^(j+1)-1 ∨ s=2^(j+1) := by omega
          have hj' : (2:ℝ)≤j := by exact_mod_cast hj
          rcases hh with rfl|rfl
          · rw [hH.lastButOne _ hm]
            have hnon : 0≤α*((2^(j+1)-1:ℕ):ℝ) := mul_nonneg ha.le (by positivity)
            linarith
          · rw [hH.full _ hm]
            have hnon : 0≤α*((2^(j+1):ℕ):ℝ) := mul_nonneg ha.le (by positivity)
            linarith
        · have hr1 : 1≤r := by omega
          have hrj : r≤j := by omega
          obtain ⟨s',he,hchild⟩ := layer_unshift j r s hr1 hl
          have hbound := child_size_bound j r s' hr1 hrj hchild
          rw [he,hH.step j hj r hr1 hrj s' hchild,total_step α j hj]
          exact add_le_add (M_bound α ha j (by omega) r hrj) (ih hj s' hbound)


/-- Every independent choice of maximizing binomial rows, no compatibility premise. -/
inductive Peak (α : ℝ) : ℕ → ℕ → ℕ → Prop
  | base : Peak α 2 1 1
  | step {j x s r : ℕ} (hj : 2≤j) (hp : Peak α j x s)
      (hr : Good α j r) : Peak α (j+1) r (S j r+s)

theorem peak_row (α : ℝ) {m r s : ℕ} (hp : Peak α m r s) :
    2≤m ∧ ((m=2 ∧ r=1) ∨ (3≤m ∧ Good α (m-1) r)) := by
  cases hp with
  | base => simp
  | step hj hp hr => exact ⟨by omega,Or.inr ⟨by omega,by simpa using hr⟩⟩

theorem peak_adjacent (α : ℝ) (ha : 0<α) (hb : α<1) {j x s r : ℕ}
    (hj : 2≤j) (hp : Peak α j x s) (hr : Good α j r) :
    x=r-1 ∨ x=r := by
  rcases (peak_row α hp).2 with ⟨he,hx⟩|⟨hj',hx⟩
  · subst j
    have he := (good_two α ha hb r).mp hr
    omega
  · have hh : Good α ((j-1)+1) r := by simpa [Nat.sub_add_cancel (show 1≤j by omega)] using hr
    have hh' := adjacent_good α ha (j-1) x r hx hh
    omega

theorem peak_layer (α : ℝ) (ha : 0<α) (hb : α<1) {m r s : ℕ} (hp : Peak α m r s) :
    Layer m r s := by
  induction hp with
  | base => norm_num [Layer,S,S_one,sum_range_succ]
  | step hj hp hr ih =>
    exact layer_shift _ _ _ _ (good_interior α ha hb _ _ hj hr).1 ih (peak_adjacent α ha hb hj hp hr)

theorem peak_size_valid (α : ℝ) (ha : 0<α) (hb : α<1) {m r s : ℕ} (hp : Peak α m r s) :
    1≤s ∧ s≤2^m := by
  have h := peak_layer α ha hb hp
  have hr : 1≤r ∧ r≤m := by
    rcases (peak_row α hp).2 with ⟨hm,he⟩|⟨hm,hgood⟩
    · omega
    · have hh := good_interior α ha hb (m-1) r (by omega) hgood
      omega
  constructor
  · rw [← S_one m]
    exact (S_mono m hr.1).trans h.1
  · rw [← S_full m]
    exact h.2.trans (S_mono m (by omega))

theorem peak_value (α : ℝ) (ha : 0<α) (hb : α<1) (H : ℕ→ℕ→ℝ) (hH : Harper α H)
    {m r s : ℕ} (hp : Peak α m r s) : H m s=total α m := by
  induction hp with
  | base => rw [hH.singleton 2 (by decide),total_two]; norm_num
  | @step j x s r hj hp hr ih =>
    have hx := peak_layer α ha hb hp
    have hrc := good_interior α ha hb j r hj hr
    have hchild : Layer j (r-1) s ∨ Layer j r s := by
      rcases peak_adjacent α ha hb hj hp hr with he|he
      · left; rwa [←he]
      · right; rwa [←he]
    rw [hH.step j hj r hrc.1 hr.1 s hchild,total_step α j hj,ih,
      (M_eq_iff α ha j (by omega) r hr.1).mpr hr]

theorem peak_exists (α : ℝ) (ha : 0<α) (m : ℕ) (hm : 2≤m) :
    ∃ r s, Peak α m r s := by
  induction m with
  | zero => omega
  | succ j ih =>
    by_cases h : j=1
    · subst j
      exact ⟨1,1,.base⟩
    · have hj : 2≤j := by omega
      obtain ⟨x,s,hp⟩ := ih hj
      exact ⟨lower α j,S j (lower α j)+s,.step hj hp (lower_good α ha j (by omega))⟩

theorem profile_eq_peak (α : ℝ) (ha : 0<α) (hb : α<1) (H : ℕ→ℕ→ℝ) (hH : Harper α H)
    (m : ℕ) (hm : 2≤m) (s : ℕ) (hs : s≤2^m) :
    H m s=total α m ↔ ∃ r, Peak α m r s := by
  constructor
  · intro hv
    induction m generalizing s with
    | zero => omega
    | succ j ih =>
      by_cases h : j=1
      · subst j
        have hs' : s≤4 := hs
        have h3 := hH.lastButOne 2 (by decide)
        have h4 := hH.full 2 (by decide)
        norm_num at h3 h4
        interval_cases s
        · norm_num [total_two,hH.virtual] at hv
          linarith
        · exact ⟨1,.base⟩
        · norm_num [total_two,hH.baseTwo] at hv
          linarith
        · norm_num [total_two,h3] at hv
          linarith
        · norm_num [total_two,h4] at hv
          linarith
      · have hj : 2≤j := by omega
        have htot := total_strict_singleton α ha hb j hj
        obtain ⟨r,hr,hl⟩ := layer_cover (j+1) s hs
        by_cases h0 : r=0
        · have hs1 : s≤1 := by subst r; simpa [S_one] using hl.2
          interval_cases s
          · rw [hH.virtual _ hm] at hv
            have hj' : (2:ℝ)≤j := by exact_mod_cast hj
            linarith
          · rw [hH.singleton _ hm] at hv
            push_cast at hv
            linarith
        · by_cases hlast : r=j+1
          · subst r
            have hlow := hl.1
            rw [S_last] at hlow
            have hpow : 0<2^(j+1) := by positivity
            have hh : s=2^(j+1)-1 ∨ s=2^(j+1) := by omega
            have hj' : (2:ℝ)≤j := by exact_mod_cast hj
            rcases hh with rfl|rfl
            · rw [hH.lastButOne _ hm] at hv
              have hnon : 0≤α*((2^(j+1)-1:ℕ):ℝ) := mul_nonneg ha.le (by positivity)
              linarith
            · rw [hH.full _ hm] at hv
              have hnon : 0≤α*((2^(j+1):ℕ):ℝ) := mul_nonneg ha.le (by positivity)
              linarith
          · have hr1 : 1≤r := by omega
            have hrj : r≤j := by omega
            obtain ⟨s',he,hchild⟩ := layer_unshift j r s hr1 hl
            have hbound := child_size_bound j r s' hr1 hrj hchild
            rw [he,hH.step j hj r hr1 hrj s' hchild,total_step α j hj] at hv
            have hM := M_bound α ha j (by omega) r hrj
            have hV := profile_upper α ha hb H hH j hj s' hbound
            have hgood := (M_eq_iff α ha j (by omega) r hrj).mp (by linarith)
            obtain ⟨x,hp⟩ := ih hj s' hbound (by linarith)
            rw [he]
            exact ⟨r,.step hj hp hgood⟩
  · rintro ⟨r,hp⟩
    exact peak_value α ha hb H hH hp


theorem total_closed (α : ℝ) (m : ℕ) (hm : 2≤m) :
    total α m=2-α+∑ j ∈ Ico 2 m,M α j := by
  induction m with
  | zero => omega
  | succ j ih =>
    by_cases h : j=1
    · subst j
      simp [total_two]
    · have hj : 2≤j := by omega
      rw [total_step α j hj,ih hj,sum_Ico_succ_top hj]
      ring

def SumChoices (α : ℝ) (m s : ℕ) : Prop :=
    ∃ f : ℕ→ℕ, (∀ j ∈ Ico 2 m, Good α j (f j)) ∧
      s=1+∑ j ∈ Ico 2 m,S j (f j)

theorem peak_sumchoices (α : ℝ) {m r s : ℕ} (hp : Peak α m r s) :
    SumChoices α m s := by
  induction hp with
  | base => exact ⟨fun _=>0,by simp,by simp⟩
  | @step j x s r hj hp hr ih =>
    obtain ⟨f,hf,hs⟩ := ih
    let g := Function.update f j r
    refine ⟨g,?_,?_⟩
    · intro k hk
      have hkk := mem_Ico.mp hk
      by_cases he : k=j
      · subst k; simpa [g] using hr
      · rw [show g k=f k by simp [g,he]]
        exact hf k (mem_Ico.mpr ⟨hkk.1,by omega⟩)
    · rw [sum_Ico_succ_top hj,show g j=r by simp [g],hs]
      have he : (∑ k ∈ Ico 2 j,S k (g k))=∑ k ∈ Ico 2 j,S k (f k) := by
        apply sum_congr rfl
        intro k hk
        have hh := (mem_Ico.mp hk).2
        simp [g,show k≠j by omega]
      rw [he]
      omega

theorem sumchoices_peak (α : ℝ) (m : ℕ) (hm : 2≤m) (s : ℕ)
    (h : SumChoices α m s) : ∃ r, Peak α m r s := by
  induction m generalizing s with
  | zero => omega
  | succ j ih =>
    obtain ⟨f,hf,hs⟩ := h
    by_cases h : j=1
    · subst j
      simp at hs
      subst s
      exact ⟨1,.base⟩
    · have hj : 2≤j := by omega
      let s' := 1+∑ k ∈ Ico 2 j,S k (f k)
      have hs' : SumChoices α j s' := by
        refine ⟨f,?_,rfl⟩
        intro k hk
        have hh := mem_Ico.mp hk
        exact hf k (mem_Ico.mpr ⟨hh.1,by omega⟩)
      obtain ⟨r,hp⟩ := ih hj s' hs'
      have hg := hf j (mem_Ico.mpr ⟨hj,by omega⟩)
      have he : s=S j (f j)+s' := by rw [hs,sum_Ico_succ_top hj]; dsimp [s']; omega
      rw [he]
      exact ⟨f j,.step hj hp hg⟩

theorem closed_peak_set (α : ℝ) (ha : 0<α) (hb : α<1) (H : ℕ→ℕ→ℝ) (hH : Harper α H)
    (m : ℕ) (hm : 2≤m) (s : ℕ) (hs : s≤2^m) :
    H m s=2-α+∑ j ∈ Ico 2 m,M α j ↔
      ∃ f : ℕ→ℕ, (∀ j ∈ Ico 2 m, f j=lower α j ∨ f j=upper α j) ∧
      s=1+∑ j ∈ Ico 2 m,S j (f j) := by
  rw [← total_closed α m hm,profile_eq_peak α ha hb H hH m hm s hs]
  constructor
  · rintro ⟨r,hp⟩
    obtain ⟨f,hf,he⟩ := peak_sumchoices α hp
    exact ⟨f,fun j hj=>(good_iff_two α ha j (by have hh:2≤j := (mem_Ico.mp hj).1; omega) _).mp (hf j hj),he⟩
  · rintro ⟨f,hf,he⟩
    exact sumchoices_peak α m hm s ⟨f,fun j hj=>(good_iff_two α ha j (by have hh:2≤j := (mem_Ico.mp hj).1; omega) _).mpr (hf j hj),he⟩

def smallest (α : ℝ) (m : ℕ) : ℕ := 1+∑ j ∈ Ico 2 m,S j (lower α j)
def largest (α : ℝ) (m : ℕ) : ℕ := 1+∑ j ∈ Ico 2 m,S j (upper α j)

theorem smallest_valid (α : ℝ) (ha : 0<α) (hb : α<1) (m : ℕ) (hm : 2≤m) :
    1≤smallest α m ∧ smallest α m≤2^m := by
  obtain ⟨r,hp⟩ := sumchoices_peak α m hm (smallest α m)
    ⟨lower α,fun j hj=>lower_good α ha j (by have hh:= (mem_Ico.mp hj).1; omega),rfl⟩
  exact peak_size_valid α ha hb hp

theorem largest_valid (α : ℝ) (ha : 0<α) (hb : α<1) (m : ℕ) (hm : 2≤m) :
    1≤largest α m ∧ largest α m≤2^m := by
  obtain ⟨r,hp⟩ := sumchoices_peak α m hm (largest α m)
    ⟨upper α,fun j hj=>upper_good α ha j (by have hh:= (mem_Ico.mp hj).1; omega),rfl⟩
  exact peak_size_valid α ha hb hp

theorem sumchoices_extremes (α : ℝ) (ha : 0<α) (m s : ℕ) (h : SumChoices α m s) :
    smallest α m≤s ∧ s≤largest α m := by
  obtain ⟨f,hf,rfl⟩ := h
  unfold smallest largest
  constructor
  · apply Nat.add_le_add_left
    apply sum_le_sum
    intro j hj
    have h := (good_interval α ha j (by have hh:= (mem_Ico.mp hj).1; omega) _).mp (hf j hj)
    exact S_mono j h.1
  · apply Nat.add_le_add_left
    apply sum_le_sum
    intro j hj
    have h := (good_interval α ha j (by have hh:= (mem_Ico.mp hj).1; omega) _).mp (hf j hj)
    exact S_mono j h.2

/-- Exact closed optimal value, complete argmax set and smallest/largest argmax,
    conditional only on the stated pointwise Harper recurrence and endpoints. -/
theorem critical_all (α : ℝ) (ha : 0<α) (hb : α<1) (H : ℕ→ℕ→ℝ) (hH : Harper α H)
    (m : ℕ) (hm : 2≤m) :
    (∀ s≤2^m, H m s≤total α m) ∧
      H m (smallest α m)=total α m ∧ H m (largest α m)=total α m ∧
      1≤smallest α m ∧ largest α m≤2^m ∧
      (∀ s≤2^m, H m s=total α m →
        smallest α m≤s ∧ s≤largest α m) := by
  have hmin := smallest_valid α ha hb m hm
  have hmax := largest_valid α ha hb m hm
  have hminC : SumChoices α m (smallest α m) :=
    ⟨lower α,fun j hj=>lower_good α ha j (by have hh:= (mem_Ico.mp hj).1; omega),rfl⟩
  have hmaxC : SumChoices α m (largest α m) :=
    ⟨upper α,fun j hj=>upper_good α ha j (by have hh:= (mem_Ico.mp hj).1; omega),rfl⟩
  refine ⟨profile_upper α ha hb H hH m hm,?_,?_,hmin.1,hmax.2,?_⟩
  · exact (profile_eq_peak α ha hb H hH m hm _ hmin.2).mpr (sumchoices_peak α m hm _ hminC)
  · exact (profile_eq_peak α ha hb H hH m hm _ hmax.2).mpr (sumchoices_peak α m hm _ hmaxC)
  · intro s hs he
    obtain ⟨r,hp⟩ := (profile_eq_peak α ha hb H hH m hm s hs).mp he
    exact sumchoices_extremes α ha m s (peak_sumchoices α hp)


theorem good_one (α : ℝ) (ha : 0<α) (_hb : α<1) (r : ℕ) :
    Good α 1 r ↔ r=0 := by
  constructor
  · intro h
    have hr := h.1
    by_contra! hn
    have he : r=1 := by omega
    rw [he] at h
    have hh := h.2.1
    norm_num at hh
    linarith
  · intro he
    subst r
    refine ⟨by decide,by norm_num,?_⟩
    norm_num
    linarith

theorem first_indices (α : ℝ) (ha : 0<α) (hb : α<1) : lower α 1=0 ∧ upper α 1=0 :=
  ⟨(good_one α ha hb _).mp (lower_good α ha 1 (by decide)),
    (good_one α ha hb _).mp (upper_good α ha 1 (by decide))⟩

theorem M_one (α : ℝ) (ha : 0<α) (hb : α<1) : M α 1=1 := by
  unfold M
  rw [(first_indices α ha hb).1]
  simp [B,S]

theorem source_G_value (α : ℝ) (ha : 0<α) (hb : α<1) (m : ℕ) (hm : 2≤m) :
    total α m+α=1+∑ j ∈ Ico 1 m,M α j := by
  rw [total_closed α m hm,←sum_Ico_consecutive _ (show 1≤2 by decide) hm]
  norm_num [M_one α ha hb]
  ring

theorem source_smallest (α : ℝ) (ha : 0<α) (hb : α<1) (m : ℕ) (hm : 2≤m) :
    smallest α m=1+∑ j ∈ Ico 1 m,S j (lower α j) := by
  unfold smallest
  rw [←sum_Ico_consecutive _ (show 1≤2 by decide) hm]
  norm_num [S,(first_indices α ha hb).1]

theorem source_largest (α : ℝ) (ha : 0<α) (hb : α<1) (m : ℕ) (hm : 2≤m) :
    largest α m=1+∑ j ∈ Ico 1 m,S j (upper α j) := by
  unfold largest
  rw [←sum_Ico_consecutive _ (show 1≤2 by decide) hm]
  norm_num [S,(first_indices α ha hb).2]

theorem source_choices (α : ℝ) (ha : 0<α) (hb : α<1) (m : ℕ) (hm : 2≤m) (s : ℕ) :
    SumChoices α m s ↔
      ∃ f : ℕ→ℕ, (∀ j ∈ Ico 1 m, f j=lower α j ∨ f j=upper α j) ∧
      s=1+∑ j ∈ Ico 1 m,S j (f j) := by
  constructor
  · rintro ⟨f,hf,hs⟩
    let g := Function.update f 1 0
    refine ⟨g,?_,?_⟩
    · intro j hj
      have h := mem_Ico.mp hj
      by_cases he : j=1
      · subst j
        left
        simp [g,(first_indices α ha hb).1]
      · have h2 : 2≤j := by omega
        have hgood := hf j (mem_Ico.mpr ⟨h2,h.2⟩)
        simpa [g,he] using (good_iff_two α ha j (by omega) _).mp hgood
    · rw [←sum_Ico_consecutive _ (show 1≤2 by decide) hm]
      norm_num [g,S]
      rw [hs]
      congr 1
      apply sum_congr rfl
      intro j hj
      have h2 := (mem_Ico.mp hj).1
      simp [S,show j≠1 by omega]
  · rintro ⟨f,hf,hs⟩
    have h1 := hf 1 (mem_Ico.mpr ⟨by decide,by omega⟩)
    rcases first_indices α ha hb with ⟨hl,hu⟩
    have hzero : f 1=0 := by simpa only [hl,hu,or_self] using h1
    refine ⟨f,?_,?_⟩
    · intro j hj
      have hh := mem_Ico.mp hj
      exact (good_iff_two α ha j (by omega) _).mpr (hf j (mem_Ico.mpr ⟨by omega,hh.2⟩))
    · rw [hs,←sum_Ico_consecutive _ (show 1≤2 by decide) hm]
      simp [hzero,S]

theorem source_argmax_all (α : ℝ) (ha : 0<α) (hb : α<1) (H : ℕ→ℕ→ℝ) (hH : Harper α H)
    (m : ℕ) (hm : 2≤m) (s : ℕ) (hs : s≤2^m) :
    H m s+α=1+∑ j ∈ Ico 1 m,M α j ↔
      ∃ f : ℕ→ℕ, (∀ j ∈ Ico 1 m, f j=lower α j ∨ f j=upper α j) ∧
      s=1+∑ j ∈ Ico 1 m,S j (f j) := by
  rw [←source_G_value α ha hb m hm,add_left_inj,profile_eq_peak α ha hb H hH m hm s hs,
      ←source_choices α ha hb m hm s]
  constructor
  · rintro ⟨r,hp⟩
    exact peak_sumchoices α hp
  · exact sumchoices_peak α m hm s


/-- Actual integer-size boundary profile convention, with virtual H(0)=1. -/
def HOf (D : ℕ→ℕ→ℕ) (α : ℝ) (m s : ℕ) : ℝ :=
  if s=0 then 1 else (D m s:ℝ)-α*(s:ℝ)

def GOf (D : ℕ→ℕ→ℕ) (α : ℝ) (m s : ℕ) : ℝ :=
  (D m s:ℝ)-α*((s-1:ℕ):ℝ)

theorem G_eq_H (D : ℕ→ℕ→ℕ) (α : ℝ) (m s : ℕ) (hs : 1≤s) :
    GOf D α m s=HOf D α m s+α := by
  unfold GOf HOf
  rw [if_neg (by omega),Nat.cast_sub hs]
  push_cast
  ring

theorem source_critical_all_dimensions
    (D : ℕ→ℕ→ℕ) (α : ℝ) (ha : 0<α) (hb : α<1)
    (hD : Harper α (HOf D α)) (hD1 : D 1 1=1 ∧ D 1 2=0)
    (m : ℕ) (hm : 1≤m) :
    (∀ s, 1≤s → s≤2^m → GOf D α m s≤1+∑ j ∈ Ico 1 m,M α j) ∧
    (∀ s, 1≤s → s≤2^m →
      (GOf D α m s=1+∑ j ∈ Ico 1 m,M α j ↔
        ∃ f : ℕ→ℕ, (∀ j ∈ Ico 1 m, f j=lower α j ∨ f j=upper α j) ∧
          s=1+∑ j ∈ Ico 1 m,S j (f j))) ∧
    1≤(1+∑ j ∈ Ico 1 m,S j (lower α j)) ∧
    (1+∑ j ∈ Ico 1 m,S j (upper α j))≤2^m ∧
    GOf D α m (1+∑ j ∈ Ico 1 m,S j (lower α j))=1+∑ j ∈ Ico 1 m,M α j ∧
    GOf D α m (1+∑ j ∈ Ico 1 m,S j (upper α j))=1+∑ j ∈ Ico 1 m,M α j ∧
    (∀ s, 1≤s → s≤2^m → GOf D α m s=1+∑ j ∈ Ico 1 m,M α j →
      1+∑ j ∈ Ico 1 m,S j (lower α j)≤s ∧
      s≤1+∑ j ∈ Ico 1 m,S j (upper α j)) := by
  by_cases h : m=1
  · subst m
    simp only [Ico_self,sum_empty,add_zero]
    have h1 : GOf D α 1 1=1 := by simp [GOf,hD1.1]
    have h2 : GOf D α 1 2= -α := by simp [GOf,hD1.2]
    refine ⟨?_,?_,by decide,by decide,h1,h1,?_⟩
    · intro s hs1 hs2
      have hh : s=1∨s=2 := by omega
      rcases hh with rfl|rfl
      · rw [h1]
      · rw [h2]; linarith
    · intro s hs1 hs2
      have hh : s=1∨s=2 := by omega
      rcases hh with rfl|rfl
      · simp [h1]
      · simp [h2,show -α≠1 by linarith]
    · intro s hs1 hs2 he
      have hh : s=1∨s=2 := by omega
      rcases hh with rfl|rfl
      · simp
      · rw [h2] at he
        linarith
  · have hm2 : 2≤m := by omega
    have hcrit := critical_all α ha hb (HOf D α) hD m hm2
    have hval := source_G_value α ha hb m hm2
    have hmin := source_smallest α ha hb m hm2
    have hmax := source_largest α ha hb m hm2
    rw [←hmin,←hmax]
    refine ⟨?_,?_,hcrit.2.2.2.1,hcrit.2.2.2.2.1,?_,?_,?_⟩
    · intro s hs1 hs2
      rw [G_eq_H D α m s hs1,←hval]
      linarith [hcrit.1 s hs2]
    · intro s hs1 hs2
      rw [G_eq_H D α m s hs1]
      exact source_argmax_all α ha hb (HOf D α) hD m hm2 s hs2
    · rw [G_eq_H D α m _ hcrit.2.2.2.1,hcrit.2.1,hval]
    · have hvalid := largest_valid α ha hb m hm2
      rw [G_eq_H D α m _ hvalid.1,hcrit.2.2.1,hval]
    · intro s hs1 hs2 he
      rw [G_eq_H D α m s hs1,←hval,add_left_inj] at he
      exact hcrit.2.2.2.2.2 s hs2 he

end
end CubeCritical

#print axioms CubeCritical.S_succ
#print axioms CubeCritical.row_increment
#print axioms CubeCritical.row_step
#print axioms CubeCritical.row_step_down
#print axioms CubeCritical.good_maxrow
#print axioms CubeCritical.maxrow_good
#print axioms CubeCritical.rowmax_iff
#print axioms CubeCritical.adjacent_good
#print axioms CubeCritical.q_pos
#print axioms CubeCritical.q_le
#print axioms CubeCritical.good_interval
#print axioms CubeCritical.lower_upper
#print axioms CubeCritical.good_iff_two
#print axioms CubeCritical.lower_good
#print axioms CubeCritical.upper_good
#print axioms CubeCritical.good_interior
#print axioms CubeCritical.good_two
#print axioms CubeCritical.S_mono
#print axioms CubeCritical.S_pascal
#print axioms CubeCritical.S_full
#print axioms CubeCritical.S_one
#print axioms CubeCritical.B_one
#print axioms CubeCritical.layer_cover
#print axioms CubeCritical.layer_shift
#print axioms CubeCritical.layer_unshift
#print axioms CubeCritical.total_two
#print axioms CubeCritical.total_step
#print axioms CubeCritical.M_bound
#print axioms CubeCritical.M_eq_iff
#print axioms CubeCritical.M_lower
#print axioms CubeCritical.total_lower
#print axioms CubeCritical.total_strict_singleton
#print axioms CubeCritical.S_last
#print axioms CubeCritical.child_size_bound
#print axioms CubeCritical.profile_upper
#print axioms CubeCritical.peak_row
#print axioms CubeCritical.peak_adjacent
#print axioms CubeCritical.peak_layer
#print axioms CubeCritical.peak_size_valid
#print axioms CubeCritical.peak_value
#print axioms CubeCritical.peak_exists
#print axioms CubeCritical.profile_eq_peak
#print axioms CubeCritical.total_closed
#print axioms CubeCritical.peak_sumchoices
#print axioms CubeCritical.sumchoices_peak
#print axioms CubeCritical.closed_peak_set
#print axioms CubeCritical.smallest_valid
#print axioms CubeCritical.largest_valid
#print axioms CubeCritical.sumchoices_extremes
#print axioms CubeCritical.critical_all
#print axioms CubeCritical.good_one
#print axioms CubeCritical.first_indices
#print axioms CubeCritical.M_one
#print axioms CubeCritical.source_G_value
#print axioms CubeCritical.source_smallest
#print axioms CubeCritical.source_largest
#print axioms CubeCritical.source_choices
#print axioms CubeCritical.source_argmax_all
#print axioms CubeCritical.G_eq_H
#print axioms CubeCritical.source_critical_all_dimensions
