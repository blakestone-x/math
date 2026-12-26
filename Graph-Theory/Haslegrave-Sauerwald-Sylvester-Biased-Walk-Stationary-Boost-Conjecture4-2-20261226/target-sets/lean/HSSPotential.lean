/- Formal finite reversible-chain proof of the stationary boosting conjecture.
   α = 1−ε. Source: Haslegrave–Sauerwald–Sylvester, arXiv:2006.02475v2,
   Conjecture 4.2 (amended Azar et al.). The model is an arbitrary finite
   row-stochastic reversible P with positive normalized π and explicit
   reachability to the chosen root. Actual fixed-point construction, physical
   controller, stationarity, weighted power flux, conjectured inequality and
   strong-bias uniform constant are checked. The log variational optimizer,
   sharp layered graph examples, and deterministic policy replacement in the
   accompanying manuscript are not claimed formally verified here. -/
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Analysis.MeanInequalities
import Mathlib.Tactic

open Finset Filter Topology BigOperators
noncomputable section
set_option linter.unusedSectionVars false
namespace HSSPotential

variable {V : Type*} [Fintype V] [DecidableEq V]

structure Kernel (V : Type*) [Fintype V] where
  P : V → V → ℝ
  pi : V → ℝ
  nonneg : ∀ x y, 0 ≤ P x y
  row : ∀ x, ∑ y, P x y = 1
  pi_pos : ∀ x, 0 < pi x
  pi_sum : ∑ x, pi x = 1
  rev : ∀ x y, pi x * P x y = pi y * P y x

def initial (o : V) (x : V) : ℝ := if x = o then 1 else 0

def step (K : Kernel V) (o : V) (α : ℝ) (v : V → ℝ) (x : V) : ℝ :=
  if x = o then 1 else α * ∑ y, K.P x y * max (v x) (v y)

def iterate (K : Kernel V) (o : V) (α : ℝ) : ℕ → V → ℝ
  | 0 => initial o
  | n+1 => step K o α (iterate K o α n)

def Reach (K : Kernel V) (o : V) : ℕ → V → Prop
  | 0, x => x = o
  | n+1, x => ∃ y, 0 < K.P x y ∧ Reach K o n y

def Potential (K : Kernel V) (o : V) (α : ℝ) (h : V → ℝ) : Prop :=
  (∀ x, 0 < h x ∧ h x ≤ 1) ∧ h o = 1 ∧
    ∀ x, x ≠ o → h x = α * ∑ y, K.P x y * max (h x) (h y)

theorem step_mono (K : Kernel V) (o : V) {α : ℝ} (ha : 0 ≤ α)
    {u v : V → ℝ} (huv : ∀ x, u x ≤ v x) :
    ∀ x, step K o α u x ≤ step K o α v x := by
  intro x
  by_cases hx : x = o
  · simp [step,hx]
  · simp only [step,hx,if_false]
    apply mul_le_mul_of_nonneg_left _ ha
    exact sum_le_sum fun y _ => mul_le_mul_of_nonneg_left
      (max_le_max (huv x) (huv y)) (K.nonneg x y)

theorem step_bounds (K : Kernel V) (o : V) {α : ℝ} (ha : 0 ≤ α) (ha' : α ≤ 1)
    {v : V → ℝ} (hv : ∀ x, 0 ≤ v x ∧ v x ≤ 1) :
    ∀ x, 0 ≤ step K o α v x ∧ step K o α v x ≤ 1 := by
  intro x
  by_cases hx : x = o
  · simp [step,hx]
  · simp only [step,hx,if_false]
    constructor
    · exact mul_nonneg ha (sum_nonneg fun y _ => mul_nonneg (K.nonneg x y)
        (le_trans (hv x).1 (le_max_left _ _)))
    · have hh : ∑ y, K.P x y * max (v x) (v y) ≤ 1 := by
        calc
          _ ≤ ∑ y, K.P x y * 1 := sum_le_sum fun y _ =>
            mul_le_mul_of_nonneg_left (max_le (hv x).2 (hv y).2) (K.nonneg x y)
          _ = 1 := by simp [K.row]
      calc
        _ ≤ α * 1 := mul_le_mul_of_nonneg_left hh ha
        _ ≤ 1 := by simpa using ha'

theorem iterate_bounds (K : Kernel V) (o : V) {α : ℝ} (ha : 0 ≤ α) (ha' : α ≤ 1) :
    ∀ n x, 0 ≤ iterate K o α n x ∧ iterate K o α n x ≤ 1 := by
  intro n
  induction n with
  | zero =>
    intro x
    by_cases hx : x = o <;> simp [iterate,initial,hx]
  | succ n ih => exact step_bounds K o ha ha' ih

theorem iterate_root (K : Kernel V) (o : V) (α : ℝ) (n : ℕ) :
    iterate K o α n o = 1 := by
  cases n <;> simp [iterate,initial,step]

theorem iterate_le_succ (K : Kernel V) (o : V) {α : ℝ} (ha : 0 ≤ α) (ha' : α ≤ 1) :
    ∀ n x, iterate K o α n x ≤ iterate K o α (n+1) x := by
  intro n
  induction n with
  | zero =>
    intro x
    by_cases hx : x = o
    · simp [hx,iterate_root]
    · simpa [iterate,initial,hx] using (iterate_bounds K o ha ha' 1 x).1
  | succ n ih => exact step_mono K o ha ih

theorem iterate_pos (K : Kernel V) (o : V) {α : ℝ} (ha : 0 < α) (ha' : α ≤ 1) :
    ∀ n x, Reach K o n x → 0 < iterate K o α n x := by
  intro n
  induction n with
  | zero =>
    intro x hx
    change x = o at hx
    simp [hx,iterate_root]
  | succ n ih =>
    intro x hx
    by_cases hxo : x = o
    · simp [hxo,iterate_root]
    · obtain ⟨y,hy,hr⟩ := hx
      have hy' : 0 < iterate K o α n y := ih y hr
      have hn : ∀ z, 0 ≤ K.P x z * max (iterate K o α n x) (iterate K o α n z) :=
        fun z => mul_nonneg (K.nonneg x z) (le_trans (iterate_bounds K o ha.le ha' n x).1
          (le_max_left _ _))
      have hh : 0 < ∑ z, K.P x z * max (iterate K o α n x) (iterate K o α n z) :=
        sum_pos' (fun z _ => hn z) ⟨y, mem_univ y, mul_pos hy (lt_of_lt_of_le hy' (le_max_right _ _))⟩
      simpa [iterate,step,hxo] using mul_pos ha hh

theorem exists_potential (K : Kernel V) (o : V) {α : ℝ} (ha : 0 < α) (ha' : α < 1)
    (conn : ∀ x, ∃ n, Reach K o n x) : ∃ h, Potential K o α h := by
  let h : V → ℝ := fun x => ⨆ n, iterate K o α n x
  have hb (x : V) : BddAbove (Set.range fun n => iterate K o α n x) :=
    ⟨1, by rintro _ ⟨n,rfl⟩; exact (iterate_bounds K o ha.le ha'.le n x).2⟩
  have hl (x : V) (n : ℕ) : iterate K o α n x ≤ h x := le_ciSup (hb x) n
  have hm (x : V) : Monotone (fun n => iterate K o α n x) :=
    monotone_nat_of_le_succ fun n => iterate_le_succ K o ha.le ha'.le n x
  have ht (x : V) : Tendsto (fun n => iterate K o α n x) atTop (𝓝 (h x)) :=
    tendsto_atTop_ciSup (hm x) (hb x)
  have h1 (x : V) : h x ≤ 1 := ciSup_le fun n => (iterate_bounds K o ha.le ha'.le n x).2
  have ho : h o = 1 := le_antisymm (h1 o) (iterate_root K o α 0 ▸ hl o 0)
  refine ⟨h, ?_, ho, ?_⟩
  · intro x
    obtain ⟨n, hn⟩ := conn x
    exact ⟨lt_of_lt_of_le (iterate_pos K o ha ha'.le n x hn) (hl x n), h1 x⟩
  · intro x hx
    have ht' : Tendsto (fun n => iterate K o α (n+1) x) atTop (𝓝 (h x)) :=
      (ht x).comp (tendsto_add_atTop_nat 1)
    have ht'' : Tendsto (fun n => α * ∑ y, K.P x y * max (iterate K o α n x) (iterate K o α n y))
      atTop (𝓝 (α * ∑ y, K.P x y * max (h x) (h y))) :=
      tendsto_const_nhds.mul (tendsto_finset_sum _ fun y _ =>
        tendsto_const_nhds.mul ((ht x).max (ht y)))
    apply tendsto_nhds_unique ht'
    simpa only [iterate,step,hx,if_false] using ht''
section Stationary
variable (K : Kernel V) (o : V) (α : ℝ) (h : V → ℝ)

def weight (x y : V) : ℝ := K.pi x * K.P x y * max (h x) (h y)

def mass (x : V) : ℝ := ∑ y, weight K h x y

def normMass : ℝ := ∑ x, mass K h x

def boosted (x y : V) : ℝ := weight K h x y / mass K h x

def stationary (x : V) : ℝ := mass K h x / normMass K h

def controller (x y : V) : ℝ := (boosted K h x y - α * K.P x y) / (1-α)

theorem weight_symm (x y : V) : weight K h x y = weight K h y x := by
  simp only [weight]
  rw [K.rev x y, max_comm]

theorem mass_root (hp : Potential K o α h) : mass K h o = K.pi o := by
  unfold mass weight
  simp only [hp.2.1]
  calc
    _ = ∑ y, K.pi o * K.P o y := sum_congr rfl fun y _ => by rw [max_eq_left (hp.1 y).2,mul_one]
    _ = K.pi o := by rw [← mul_sum, K.row, mul_one]

theorem mass_nonroot (ha : 0 < α) (hp : Potential K o α h) {x : V} (hx : x ≠ o) :
    mass K h x = K.pi x * h x / α := by
  unfold mass weight
  rw [show (∑ y, K.pi x * K.P x y * max (h x) (h y)) =
    K.pi x * ∑ y, K.P x y * max (h x) (h y) by rw [mul_sum]; exact sum_congr rfl fun y _ => by ring]
  calc
    _ = K.pi x * (α * ∑ y, K.P x y * max (h x) (h y)) / α := by field_simp [ha.ne']
    _ = _ := by rw [← hp.2.2 x hx]

theorem mass_positive (ha : 0 < α) (hp : Potential K o α h) (x : V) :
    0 < mass K h x := by
  by_cases hx : x = o
  · rw [hx, mass_root K o α h hp]; exact K.pi_pos o
  · rw [mass_nonroot K o α h ha hp hx]; exact div_pos (mul_pos (K.pi_pos x) (hp.1 x).1) ha

theorem normMass_positive (ha : 0 < α) (hp : Potential K o α h) :
    0 < normMass K h :=
  sum_pos' (fun x _ => (mass_positive K o α h ha hp x).le)
    ⟨o,mem_univ o,mass_positive K o α h ha hp o⟩

theorem boosted_row (ha : 0 < α) (hp : Potential K o α h) (x : V) :
    ∑ y, boosted K h x y = 1 := by
  simp only [boosted,div_eq_mul_inv,← sum_mul]
  change mass K h x * (mass K h x)⁻¹ = 1
  exact mul_inv_cancel₀ (mass_positive K o α h ha hp x).ne'

theorem boosted_ge_base (ha : 0 < α) (ha' : α ≤ 1)
    (hp : Potential K o α h) (x y : V) :
    α * K.P x y ≤ boosted K h x y := by
  unfold boosted weight
  apply (le_div_iff₀ (mass_positive K o α h ha hp x)).2
  by_cases hx : x = o
  · subst x
    rw [mass_root K o α h hp, hp.2.1,max_eq_left (hp.1 y).2,mul_one]
    nlinarith [mul_nonneg (K.pi_pos o).le (K.nonneg o y), mul_nonneg (sub_nonneg.mpr ha') (mul_nonneg (K.pi_pos o).le (K.nonneg o y))]
  · rw [mass_nonroot K o α h ha hp hx]
    have he : α * K.P x y * (K.pi x * h x / α) = K.pi x * K.P x y * h x := by field_simp [ha.ne'] <;> ring
    rw [he]
    exact mul_le_mul_of_nonneg_left (le_max_left _ _) (mul_nonneg (K.pi_pos x).le (K.nonneg x y))

theorem controller_admissible (ha : 0 < α) (ha' : α < 1) (hp : Potential K o α h) :
    (∀ x y, 0 ≤ controller K α h x y) ∧
    (∀ x, ∑ y, controller K α h x y = 1) ∧
    (∀ x y, K.P x y = 0 → controller K α h x y = 0) ∧
    (∀ x y, boosted K h x y = α * K.P x y + (1-α) * controller K α h x y) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro x y
    exact div_nonneg (sub_nonneg.mpr (boosted_ge_base K o α h ha ha'.le hp x y)) (sub_pos.mpr ha').le
  · intro x
    simp only [controller,div_eq_mul_inv,← sum_mul,sum_sub_distrib,← mul_sum]
    rw [boosted_row K o α h ha hp,K.row,mul_one]
    exact mul_inv_cancel₀ (sub_pos.mpr ha').ne'
  · intro x y hx
    simp [controller,boosted,weight,hx]
  · intro x y
    unfold controller
    field_simp [(sub_pos.mpr ha').ne']
    <;> ring

theorem stationary_balance (ha : 0 < α) (hp : Potential K o α h) (x y : V) :
    stationary K h x * boosted K h x y = stationary K h y * boosted K h y x := by
  unfold stationary boosted
  have h1 := (mass_positive K o α h ha hp x).ne'
  have h2 := (mass_positive K o α h ha hp y).ne'
  have hn := (normMass_positive K o α h ha hp).ne'
  rw [weight_symm K h x y]
  field_simp
  <;> ring

theorem stationary_probability (ha : 0 < α) (hp : Potential K o α h) :
    (∀ x, 0 < stationary K h x) ∧ (∑ x, stationary K h x) = 1 ∧
    ∀ y, (∑ x, stationary K h x * boosted K h x y) = stationary K h y := by
  refine ⟨?_,?_,?_⟩
  · intro x
    exact div_pos (mass_positive K o α h ha hp x) (normMass_positive K o α h ha hp)
  · simp only [stationary,div_eq_mul_inv,← sum_mul]
    change normMass K h * (normMass K h)⁻¹ = 1
    exact mul_inv_cancel₀ (normMass_positive K o α h ha hp).ne'
  · intro y
    simp_rw [stationary_balance K o α h ha hp]
    rw [← mul_sum, boosted_row K o α h ha hp, mul_one]

def outsideMass : ℝ := ∑ x ∈ univ.erase o, K.pi x * h x

theorem normMass_formula (ha : 0 < α) (hp : Potential K o α h) :
    normMass K h = K.pi o + outsideMass K o h / α := by
  unfold normMass outsideMass
  rw [← sum_erase_add univ (mass K h) (mem_univ o),mass_root K o α h hp]
  rw [add_comm,div_eq_mul_inv,sum_mul]
  congr 1
  exact sum_congr rfl fun x hx => by rw [mass_nonroot K o α h ha hp (mem_erase.mp hx).1,div_eq_mul_inv]

theorem target_mass_formula (ha : 0 < α) (hp : Potential K o α h) :
    stationary K h o = K.pi o / (K.pi o + outsideMass K o h / α) := by
  rw [stationary,mass_root K o α h hp,normMass_formula K o α h ha hp]

end Stationary
section Flux
variable (K : Kernel V) (o : V) (α : ℝ) (h : V → ℝ)

def up (x : V) : ℝ := ∑ y, if h x < h y then K.P x y else 0
def down (x : V) : ℝ := ∑ y, if h y < h x then K.P x y else 0
def theta : ℝ := (1-α)/α

theorem up_nonnegative (x : V) : 0 ≤ up K h x := sum_nonneg fun y _ => by split <;> simp [K.nonneg]

theorem down_nonnegative (x : V) : 0 ≤ down K h x := sum_nonneg fun y _ => by split <;> simp [K.nonneg]

theorem up_down_le_one (x : V) : up K h x + down K h x ≤ 1 := by
  unfold up down
  rw [← sum_add_distrib,← K.row x]
  apply sum_le_sum
  intro y _
  by_cases hxy : h x < h y
  · simp [hxy,not_lt.mpr hxy.le]
  · by_cases hyx : h y < h x
    · simp [hxy,hyx]
    · simp [hxy,hyx,K.nonneg]

theorem root_up_zero (hp : Potential K o α h) : up K h o = 0 := by
  unfold up
  apply sum_eq_zero
  intro y _
  rw [hp.2.1,if_neg (not_lt.mpr (hp.1 y).2)]

theorem strict_up_equation (ha : 0 < α) (hp : Potential K o α h)
    {x : V} (hx : x ≠ o) :
    (up K h x + theta α) * h x = ∑ y, if h x < h y then K.P x y * h y else 0 := by
  have he := hp.2.2 x hx
  have hh : (∑ y, K.P x y * max (h x) (h y)) =
      h x + (∑ y, if h x < h y then K.P x y * h y else 0) - up K h x * h x := by
    unfold up
    calc
      _ = (∑ y, K.P x y) * h x + (∑ y, if h x < h y then K.P x y * h y else 0) -
          (∑ y, if h x < h y then K.P x y else 0) * h x := by
        rw [sum_mul,sum_mul,← sum_add_distrib,← sum_sub_distrib]
        apply sum_congr rfl
        intro y _
        by_cases hh : h x < h y
        · simp [hh,max_eq_right hh.le]
        · simp [hh,max_eq_left (le_of_not_gt hh)]
      _ = _ := by rw [K.row,one_mul]
  rw [hh] at he
  unfold theta
  field_simp [ha.ne']
  simp_rw [mul_comm (h _) (K.P _ _)]
  nlinarith [he]

theorem weighted_up_down_exchange (v : V → ℝ) (hp : Potential K o α h) :
    (∑ x ∈ univ.erase o, K.pi x * ∑ y, if h x < h y then K.P x y * v y else 0) =
      ∑ y, K.pi y * v y * down K h y := by
  have ho : K.pi o * (∑ y, if h o < h y then K.P o y * v y else 0) = 0 := by
    have hh : (∑ y, if h o < h y then K.P o y * v y else 0) = 0 := by
      apply sum_eq_zero
      intro y _
      rw [hp.2.1,if_neg (not_lt.mpr (hp.1 y).2)]
    rw [hh,mul_zero]
  calc
    _ = (∑ x ∈ univ.erase o, K.pi x * ∑ y, if h x < h y then K.P x y * v y else 0) +
      K.pi o * (∑ y, if h o < h y then K.P o y * v y else 0) := by rw [ho,add_zero]
    _ = (∑ x, K.pi x * ∑ y, if h x < h y then K.P x y * v y else 0) :=
      sum_erase_add _ _ (mem_univ o)
    _ = _ := by
      simp only [mul_sum]
      rw [sum_comm]
      apply sum_congr rfl
      intro y _
      unfold down
      rw [mul_sum]
      apply sum_congr rfl
      intro x _
      split_ifs <;> try simp
      rw [← mul_assoc,K.rev x y]
      ring
 
theorem weighted_linear_flux (ha : 0 < α) (hp : Potential K o α h) :
    ∑ x ∈ univ.erase o, K.pi x * h x * (2 * up K h x + theta α - 1) ≤ K.pi o := by
  have he : (∑ x ∈ univ.erase o, K.pi x * ((up K h x + theta α) * h x)) =
      ∑ y, K.pi y * h y * down K h y := by
    calc
      _ = ∑ x ∈ univ.erase o, K.pi x * ∑ y, if h x < h y then K.P x y * h y else 0 :=
        sum_congr rfl fun x hx => by rw [strict_up_equation K o α h ha hp (mem_erase.mp hx).1]
      _ = _ := weighted_up_down_exchange K o α h h hp
  have hb : (∑ y, K.pi y * h y * down K h y) ≤
      K.pi o + ∑ x ∈ univ.erase o, K.pi x * h x * (1-up K h x) := by
    rw [← sum_erase_add univ (fun y => K.pi y * h y * down K h y) (mem_univ o), add_comm]
    apply add_le_add
    · rw [hp.2.1,mul_one]
      have hd := up_down_le_one K h o
      have hu := up_nonnegative K h o
      simpa using mul_le_mul_of_nonneg_left (show down K h o ≤ 1 by linarith) (K.pi_pos o).le
    · apply sum_le_sum
      intro x _
      have hd := up_down_le_one K h x
      exact mul_le_mul_of_nonneg_left (show down K h x ≤ 1-up K h x by linarith)
        (mul_nonneg (K.pi_pos x).le (hp.1 x).1.le)
  have hf : (∑ x ∈ univ.erase o, K.pi x * h x * (2 * up K h x + theta α - 1)) =
      (∑ x ∈ univ.erase o, K.pi x * ((up K h x + theta α) * h x)) -
      ∑ x ∈ univ.erase o, K.pi x * h x * (1-up K h x) := by
    rw [← sum_sub_distrib]
    exact sum_congr rfl fun x _ => by ring
  rw [hf,he]
  linarith

theorem weighted_strong_phase (ha : 0 < α) (ha' : α < 1/2)
    (hp : Potential K o α h) :
    (theta α - 1) * outsideMass K o h ≤ K.pi o := by
  have hf := weighted_linear_flux K o α h ha hp
  apply le_trans _ hf
  unfold outsideMass
  rw [mul_sum]
  apply sum_le_sum
  intro x _
  have hu := up_nonnegative K h x
  have hz : 0 ≤ K.pi x * h x := mul_nonneg (K.pi_pos x).le (hp.1 x).1.le
  nlinarith [mul_nonneg hz hu]

theorem stationary_strong_phase (ha : 0 < α) (ha' : α < 1/2)
    (hp : Potential K o α h) :
    (1-2*α)/(2*(1-α)) ≤ stationary K h o := by
  have hf := weighted_strong_phase K o α h ha ha' hp
  have hp0 := K.pi_pos o
  have hn := normMass_positive K o α h ha hp
  have hd : 0 < 2*(1-α) := by linarith
  rw [target_mass_formula K o α h ha hp]
  rw [← normMass_formula K o α h ha hp]
  apply (div_le_div_iff₀ hd hn).2
  unfold theta at hf
  rw [normMass_formula K o α h ha hp]
  have he : (1-2*α)*(K.pi o+outsideMass K o h/α) =
      (1-2*α)*K.pi o + ((1-α)/α-1)*outsideMass K o h := by
    field_simp
    <;> ring
  rw [he]
  nlinarith

end Flux
section Power
variable (K : Kernel V) (o : V) (α : ℝ) (h : V → ℝ)

theorem up_positive (ha : 0 < α) (ha' : α < 1)
    (hp : Potential K o α h) {x : V} (hx : x ≠ o) : 0 < up K h x := by
  have he := strict_up_equation K o α h ha hp hx
  have hu := up_nonnegative K h x
  have ht : 0 < theta α := div_pos (sub_pos.mpr ha') ha
  have hb : (∑ y, if h x < h y then K.P x y * h y else 0) ≤ up K h x := by
    unfold up
    apply sum_le_sum
    intro y _
    split_ifs with hy
    · simpa using mul_le_mul_of_nonneg_left (hp.1 y).2 (K.nonneg x y)
    · exact le_rfl
  by_contra hn
  have hz : up K h x = 0 := le_antisymm (le_of_not_gt hn) hu
  rw [hz,zero_add] at he
  have ht' := mul_pos ht (hp.1 x).1
  linarith

def powerCoeff (r : ℝ) (x : V) : ℝ :=
    up K h x * ((up K h x + theta α) / up K h x) ^ r

theorem weighted_local_power (ha : 0 < α) (ha' : α < 1)
    {r : ℝ} (hr : 1 ≤ r) (hp : Potential K o α h) {x : V} (hx : x ≠ o) :
    powerCoeff K α h r x * h x ^ r ≤ ∑ y, if h x < h y then K.P x y * h y ^ r else 0 := by
  let a := up K h x
  have ha0 : 0 < a := up_positive K o α h ha ha' hp hx
  let w : V → ℝ := fun y => (if h x < h y then K.P x y else 0) / a
  have hw : ∀ y ∈ univ, 0 ≤ w y := by
    intro y _
    unfold w
    apply div_nonneg _ ha0.le
    split <;> simp [K.nonneg]
  have hw' : ∑ y, w y = 1 := by
    simp only [w,div_eq_mul_inv,← sum_mul]
    change a*a⁻¹ = 1
    exact mul_inv_cancel₀ ha0.ne'
  have hj := (convexOn_rpow hr).map_sum_le (t := univ) (w := w) (p := h)
    hw hw' (fun y _ => (hp.1 y).1.le)
  simp only [smul_eq_mul] at hj
  have hleft : (∑ y, w y * h y) = ((a + theta α) / a) * h x := by
    simp only [w,div_eq_mul_inv]
    calc
      _ = (∑ y, if h x < h y then K.P x y * h y else 0) * a⁻¹ := by
        rw [sum_mul]
        apply sum_congr rfl
        intro y _
        split <;> ring
      _ = _ := by rw [← strict_up_equation K o α h ha hp hx]; ring
  have hright : (∑ y, w y * h y ^ r) = (∑ y, if h x < h y then K.P x y * h y ^ r else 0) / a := by
    simp only [w,div_eq_mul_inv,sum_mul]
    apply sum_congr rfl
    intro y _
    split <;> ring
  rw [hleft,hright] at hj
  have ht : 0 ≤ (a+theta α)/a := div_nonneg
    (add_nonneg ha0.le (div_nonneg (sub_pos.mpr ha').le ha.le)) ha0.le
  rw [Real.mul_rpow ht (hp.1 x).1.le] at hj
  have hk := (le_div_iff₀ ha0).mp hj
  unfold powerCoeff
  change a * ((a+theta α)/a)^r * h x^r ≤ _
  linarith only [show a * ((a+theta α)/a)^r * h x^r =
      (((a+theta α)/a)^r * h x^r) * a by ring,hk]

theorem weighted_all_power_flux (ha : 0 < α) (ha' : α < 1)
    {r : ℝ} (hr : 1 ≤ r) (hp : Potential K o α h) :
    ∑ x ∈ univ.erase o, K.pi x * h x ^ r * (powerCoeff K α h r x - (1-up K h x)) ≤ K.pi o := by
  have he : (∑ x ∈ univ.erase o, K.pi x * (powerCoeff K α h r x * h x ^ r)) ≤
      ∑ y, K.pi y * h y ^ r * down K h y := by
    calc
      _ ≤ ∑ x ∈ univ.erase o, K.pi x * ∑ y, if h x < h y then K.P x y * h y ^ r else 0 :=
        sum_le_sum fun x hx => mul_le_mul_of_nonneg_left
          (weighted_local_power K o α h ha ha' hr hp (mem_erase.mp hx).1) (K.pi_pos x).le
      _ = _ := weighted_up_down_exchange K o α h (fun x => h x ^ r) hp
  have hb : (∑ y, K.pi y * h y ^ r * down K h y) ≤
      K.pi o + ∑ x ∈ univ.erase o, K.pi x * h x ^ r * (1-up K h x) := by
    rw [← sum_erase_add univ (fun y => K.pi y * h y ^ r * down K h y) (mem_univ o),add_comm]
    apply add_le_add
    · rw [hp.2.1,Real.one_rpow,mul_one]
      have hd := up_down_le_one K h o
      have hu := up_nonnegative K h o
      simpa using mul_le_mul_of_nonneg_left (show down K h o ≤ 1 by linarith) (K.pi_pos o).le
    · apply sum_le_sum
      intro x _
      have hd := up_down_le_one K h x
      exact mul_le_mul_of_nonneg_left (show down K h x ≤ 1-up K h x by linarith)
        (mul_nonneg (K.pi_pos x).le (Real.rpow_nonneg (hp.1 x).1.le _))
  have hf : (∑ x ∈ univ.erase o, K.pi x * h x ^ r * (powerCoeff K α h r x - (1-up K h x))) =
      (∑ x ∈ univ.erase o, K.pi x * (powerCoeff K α h r x * h x ^ r)) -
      ∑ x ∈ univ.erase o, K.pi x * h x ^ r * (1-up K h x) := by
    rw [← sum_sub_distrib]
    exact sum_congr rfl fun x _ => by ring
  rw [hf]
  linarith

theorem weighted_power_bound (ha : 0 < α) (ha' : α < 1)
    {r d : ℝ} (hr : 1 ≤ r) (hd : 0 < d) (hp : Potential K o α h)
    (hgap : ∀ x, x ≠ o → d ≤ powerCoeff K α h r x - (1-up K h x)) :
    ∑ x, K.pi x * h x ^ r ≤ K.pi o * (1 + 1/d) := by
  have hh := weighted_all_power_flux K o α h ha ha' hr hp
  have he : d * (∑ x ∈ univ.erase o, K.pi x * h x ^ r) ≤ K.pi o := by
    apply le_trans _ hh
    rw [mul_sum]
    apply sum_le_sum
    intro x hx
    rw [mul_comm d]
    exact mul_le_mul_of_nonneg_left (hgap x (mem_erase.mp hx).1)
      (mul_nonneg (K.pi_pos x).le (Real.rpow_nonneg (hp.1 x).1.le _))
  rw [← sum_erase_add univ (fun x => K.pi x * h x ^ r) (mem_univ o), hp.2.1, Real.one_rpow,mul_one]
  have hl := (le_div_iff₀ hd).mpr (by rwa [mul_comm] : (∑ x ∈ univ.erase o, K.pi x * h x ^ r) * d ≤ K.pi o)
  calc
    _ ≤ K.pi o / d + K.pi o := add_le_add hl le_rfl
    _ = _ := by ring

end Power
section Main
variable (K : Kernel V) (o : V) (α : ℝ) (h : V → ℝ)

theorem total_potential_power (hp : Potential K o α h) {r : ℝ} (hr : 1 ≤ r) :
    (∑ x, K.pi x * h x)^r ≤ ∑ x, K.pi x * h x^r := by
  simpa only [smul_eq_mul] using (convexOn_rpow hr).map_sum_le
    (t := univ) (w := K.pi) (p := h) (fun x _ => (K.pi_pos x).le) K.pi_sum
    (fun x _ => (hp.1 x).1.le)

theorem total_positive (hp : Potential K o α h) : 0 < ∑ x, K.pi x * h x :=
  sum_pos' (fun x _ => mul_nonneg (K.pi_pos x).le (hp.1 x).1.le)
    ⟨o,mem_univ o,mul_pos (K.pi_pos o) (hp.1 o).1⟩

theorem normalizer_bound (ha : 0 < α) (ha' : α ≤ 1) (hp : Potential K o α h) :
    normMass K h ≤ (∑ x, K.pi x * h x) / α := by
  rw [normMass_formula K o α h ha hp,← sum_erase_add univ (fun x => K.pi x * h x) (mem_univ o),
    hp.2.1,mul_one]
  change K.pi o + outsideMass K o h/α ≤ (outsideMass K o h + K.pi o)/α
  apply (le_div_iff₀ ha).2
  have hh : (K.pi o+outsideMass K o h/α)*α = K.pi o*α+outsideMass K o h := by field_simp
  rw [hh]
  linarith [mul_le_mul_of_nonneg_left ha' (K.pi_pos o).le]

theorem stationary_power_from_bound (ha : 0 < α) (ha' : α < 1)
    {r C : ℝ} (hr : 1 ≤ r) (hC : 0 < C) (hp : Potential K o α h)
    (hm : ∑ x, K.pi x * h x ^ r ≤ C) :
    α * K.pi o / C ^ (1/r) ≤ stationary K h o := by
  have ht : 0 < ∑ x, K.pi x * h x := total_positive K o α h hp
  have hr0 : 0 < r := by linarith
  have hj := le_trans (total_potential_power K o α h hp hr) hm
  have hh : (∑ x, K.pi x * h x) ≤ C ^ (1/r) := by
    apply (Real.rpow_le_rpow_iff ht.le (Real.rpow_nonneg hC.le _) hr0).mp
    rw [one_div,Real.rpow_inv_rpow hC.le hr0.ne']
    exact hj
  have hn := le_trans (normalizer_bound K o α h ha ha'.le hp)
    (div_le_div_of_nonneg_right hh ha.le)
  have hz := normMass_positive K o α h ha hp
  unfold stationary
  rw [mass_root K o α h hp]
  apply (div_le_div_iff₀ (Real.rpow_pos_of_pos hC _) hz).2
  have he := (le_div_iff₀ ha).mp hn
  nlinarith [mul_le_mul_of_nonneg_left he (K.pi_pos o).le]

theorem scalar_conjecture_coefficient {a α : ℝ} (ha : 0 < a) (hb : 0 < α) (hb' : α < 1) :
    α ^ (-(1/(1-α))) ≤ a * ((a+(1-α)/α)/a) ^ (1/(1-α)) := by
  let e : ℝ := 1-α
  let r : ℝ := 1/e
  have he : 0 < e := sub_pos.mpr hb'
  have hr : 0 < r := one_div_pos.mpr he
  have hg := Real.geom_mean_le_arith_mean2_weighted hb.le he.le ha.le
    (show (0:ℝ) ≤ 1 by norm_num) (show α+e=1 by unfold e; ring)
  rw [Real.one_rpow,mul_one,mul_one] at hg
  have hh : a ^ α ≤ α * (a+e/α) := by
    have hh' : α * (a+e/α) = α*a+e := by field_simp
    rwa [hh']
  have hp : 0 < a ^ α := Real.rpow_pos_of_pos ha _
  have hsum : a ^ e * a ^ α = a := by
    rw [← Real.rpow_add ha,show e+α=1 by unfold e; ring,Real.rpow_one]
  have hmul : (a ^ e * ((a+e/α)/a)) * a ^ α = a+e/α := by
    calc
      _ = (a ^ e * a ^ α) * ((a+e/α)/a) := by ring
      _ = _ := by rw [hsum]; field_simp
  have hi : 1/α ≤ a ^ e * ((a+e/α)/a) := by
    apply (le_of_mul_le_mul_right ?_ hp)
    rw [hmul,show 1/α*a^α = a^α/α by ring]
    apply (div_le_iff₀ hb).2
    simpa [mul_comm,mul_left_comm,mul_assoc] using hh
  have hbase : 0 ≤ (a+e/α)/a := div_nonneg (add_nonneg ha.le (div_nonneg he.le hb.le)) ha.le
  have hk := Real.rpow_le_rpow (one_div_nonneg.mpr hb.le) hi hr.le
  rw [one_div,Real.inv_rpow hb.le,← Real.rpow_neg hb.le,Real.mul_rpow (Real.rpow_nonneg ha.le _) hbase,
    ← Real.rpow_mul ha.le,show e*r=1 by unfold r; field_simp [he.ne'],Real.rpow_one] at hk
  exact hk

theorem stationary_conjecture_bound (ha : 0 < α) (ha' : α < 1)
    (hp : Potential K o α h) :
    α * (1-α^(1/(1-α)))^(1-α) * (K.pi o)^α ≤ stationary K h o := by
  let e : ℝ := 1-α
  let r : ℝ := 1/e
  let c : ℝ := α^r
  have he : 0 < e := sub_pos.mpr ha'
  have hr : 1 ≤ r := (le_div_iff₀ he).2 (by unfold e; linarith)
  have hr0 : 0 < r := by linarith
  have hc0 : 0 < c := Real.rpow_pos_of_pos ha _
  have hc1 : c < 1 := by
    unfold c
    simpa only [Real.one_rpow] using Real.rpow_lt_rpow ha.le ha' hr0
  have hd : 0 < 1/c-1 := by
    have hh := (lt_div_iff₀ hc0).2 (show 1*c<1 by simpa using hc1)
    linarith
  have hg : ∀ x, x ≠ o → 1/c-1 ≤ powerCoeff K α h r x - (1-up K h x) := by
    intro x hx
    have hu := up_positive K o α h ha ha' hp hx
    have hh := scalar_conjecture_coefficient hu ha ha'
    change α^(-r) ≤ powerCoeff K α h r x at hh
    rw [Real.rpow_neg ha.le,← one_div] at hh
    change 1/c ≤ _ at hh
    linarith
  have hm := weighted_power_bound K o α h ha ha' hr hd hp hg
  have heq : K.pi o * (1 + 1/(1/c-1)) = K.pi o/(1-c) := by
    field_simp [hc0.ne', (sub_pos.mpr hc1).ne',hd.ne']
    <;> ring
  rw [heq] at hm
  have hC : 0 < K.pi o/(1-c) := div_pos (K.pi_pos o) (sub_pos.mpr hc1)
  have hs := stationary_power_from_bound K o α h ha ha' hr hC hp hm
  have he' : 1/r=e := by unfold r; field_simp [he.ne']
  rw [he'] at hs
  have hp0 := K.pi_pos o
  have hc := sub_pos.mpr hc1
  have heq' : α * K.pi o / (K.pi o/(1-c))^e = α*(1-c)^e*(K.pi o)^α := by
    rw [Real.div_rpow hp0.le hc.le]
    have hpow : (K.pi o)^α * (K.pi o)^e = K.pi o := by
      rw [← Real.rpow_add hp0,show α+e=1 by unfold e; ring,Real.rpow_one]
    field_simp [(Real.rpow_pos_of_pos hp0 e).ne', (Real.rpow_pos_of_pos hc e).ne']
    nlinarith
  rw [heq'] at hs
  exact hs

end Main
/-- Entire finite reversible-chain conjecture bound with an explicit stationary controller. -/
theorem all_finite_stationary_boost (K : Kernel V) (o : V) {α : ℝ}
    (ha : 0 < α) (ha' : α < 1) (conn : ∀ x, ∃ n, Reach K o n x) :
    ∃ h : V → ℝ, Potential K o α h ∧
      (∀ x y, 0 ≤ controller K α h x y) ∧
      (∀ x, ∑ y, controller K α h x y = 1) ∧
      (∀ x y, K.P x y = 0 → controller K α h x y = 0) ∧
      (∀ x y, boosted K h x y = α*K.P x y+(1-α)*controller K α h x y) ∧
      (∀ x, ∑ y, boosted K h x y = 1) ∧
      (∀ x, 0 < stationary K h x) ∧
      (∑ x, stationary K h x) = 1 ∧
      (∀ y, (∑ x, stationary K h x * boosted K h x y) = stationary K h y) ∧
      α*(1-α^(1/(1-α)))^(1-α)*(K.pi o)^α ≤ stationary K h o ∧
      (α<1/2 → (1-2*α)/(2*(1-α)) ≤ stationary K h o) := by
  obtain ⟨h,hp⟩ := exists_potential K o ha ha' conn
  obtain ⟨hB0,hB1,hB2,hB3⟩ := controller_admissible K o α h ha ha' hp
  obtain ⟨hS0,hS1,hS2⟩ := stationary_probability K o α h ha hp
  exact ⟨h,hp,hB0,hB1,hB2,hB3,boosted_row K o α h ha hp,hS0,hS1,hS2,
    stationary_conjecture_bound K o α h ha ha' hp,fun hh => stationary_strong_phase K o α h ha hh hp⟩

end HSSPotential

#print axioms HSSPotential.step_mono
#print axioms HSSPotential.step_bounds
#print axioms HSSPotential.iterate_bounds
#print axioms HSSPotential.iterate_root
#print axioms HSSPotential.iterate_le_succ
#print axioms HSSPotential.iterate_pos
#print axioms HSSPotential.exists_potential
#print axioms HSSPotential.weight_symm
#print axioms HSSPotential.mass_root
#print axioms HSSPotential.mass_nonroot
#print axioms HSSPotential.mass_positive
#print axioms HSSPotential.normMass_positive
#print axioms HSSPotential.boosted_row
#print axioms HSSPotential.boosted_ge_base
#print axioms HSSPotential.controller_admissible
#print axioms HSSPotential.stationary_balance
#print axioms HSSPotential.stationary_probability
#print axioms HSSPotential.normMass_formula
#print axioms HSSPotential.target_mass_formula
#print axioms HSSPotential.up_nonnegative
#print axioms HSSPotential.down_nonnegative
#print axioms HSSPotential.up_down_le_one
#print axioms HSSPotential.root_up_zero
#print axioms HSSPotential.strict_up_equation
#print axioms HSSPotential.weighted_up_down_exchange
#print axioms HSSPotential.weighted_linear_flux
#print axioms HSSPotential.weighted_strong_phase
#print axioms HSSPotential.stationary_strong_phase
#print axioms HSSPotential.up_positive
#print axioms HSSPotential.weighted_local_power
#print axioms HSSPotential.weighted_all_power_flux
#print axioms HSSPotential.weighted_power_bound
#print axioms HSSPotential.total_potential_power
#print axioms HSSPotential.total_positive
#print axioms HSSPotential.normalizer_bound
#print axioms HSSPotential.stationary_power_from_bound
#print axioms HSSPotential.scalar_conjecture_coefficient
#print axioms HSSPotential.stationary_conjecture_bound
#print axioms HSSPotential.all_finite_stationary_boost
