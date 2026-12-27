import Binary
import Extension
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.LinearAlgebra.Dimension.Constructions

/-! The Cayley rotation giving the logarithmic lower bound on actual pairs. -/
noncomputable section
namespace Separated

@[instance_reducible]
def tab : (n : ℕ) → Fintype (Leaf n)
 | 0 => inferInstanceAs (Fintype Unit)
 | n+1 => letI := tab n; inferInstanceAs (Fintype (Bool × Leaf n))

attribute [local instance] tab

theorem leaves (n : ℕ) : Fintype.card (Leaf n) = 2^n := by
  induction n with
  | zero => change Fintype.card Unit = _; simp
  | succ n ih =>
    change Fintype.card (Bool × Leaf n) = _
    rw [Fintype.card_prod, ih, Fintype.card_bool, pow_succ']

abbrev V (n : ℕ) := Leaf n → ℝ

def ms {n : ℕ} (f : V n) : ℝ := av n (fun x => (f x)^2)

theorem av_mono (n : ℕ) (f g : V n) (h : ∀ x, f x ≤ g x) : av n f ≤ av n g := by
  induction n with
  | zero => exact h ()
  | succ n ih =>
    rw [av, av]
    exact div_le_div_of_nonneg_right (add_le_add
      (ih _ _ fun x => h (false,x)) (ih _ _ fun x => h (true,x))) (by norm_num)

theorem ms_nonneg {n : ℕ} (f : V n) : 0 ≤ ms f := av_lower _ _ _ (fun _ => sq_nonneg _)

theorem ms_zero {n : ℕ} (f : V n) (h : ms f ≤ 0) : f = 0 := by
  induction n with
  | zero =>
    change (f ()) ^ 2 ≤ 0 at h
    funext x
    change Unit at x
    cases x
    change f () = 0
    nlinarith
  | succ n ih =>
    change (ms (half n f false) + ms (half n f true)) / 2 ≤ 0 at h
    have ha := ih (half n f false) (by linarith [ms_nonneg (half n f true)])
    have hb := ih (half n f true) (by linarith [ms_nonneg (half n f false)])
    funext x
    obtain ⟨b,x⟩ := x
    cases b
    · exact congrFun ha x
    · exact congrFun hb x

theorem av_bound (n : ℕ) (f : V n) : av n f ^ 2 ≤ ms f := by
  have h : 0 ≤ av n (fun x => (-f x + av n f)^2) := av_lower _ _ _ (fun _ => sq_nonneg _)
  rw [acsq] at h
  unfold ms
  linarith

theorem av_swap (n m : ℕ) (g : Leaf n → V m) :
    av n (fun x => av m (g x)) = av m (fun y => av n (fun x => g x y)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [av, ih (fun x => g (false,x)), ih (fun x => g (true,x))]
    simp only [av, div_eq_inv_mul, av_mul, av_add]

theorem av_sub (n : ℕ) (f g : V n) :
    av n (fun x => f x - g x) = av n f - av n g := by
  have he : (fun x => f x - g x) = fun x => f x + (-1)*g x := by funext; ring
  rw [he, av_add, av_mul]
  ring

theorem k_bound (n : ℕ) (x y : Leaf n) : |K n x y| ≤ 2^n - 1 := by
  induction n with
  | zero => norm_num [K]
  | succ n ih =>
    obtain ⟨b,x⟩ := x
    obtain ⟨c,y⟩ := y
    have a := ih x y
    rw [abs_le] at a
    rw [K, pow_succ]
    split <;> rw [abs_le] <;> constructor <;> linarith

theorem av_delta (n : ℕ) (x : Leaf n) (u : V n)
    (hu : ∀ y, x ≠ y → u y = 0) :
    av n u = u x / 2^n := by
  induction n with
  | zero =>
    change Unit at x
    cases x
    simp [av]
  | succ n ih =>
    obtain ⟨b,x⟩ := x
    have h0 : av n (half n u (!b)) = 0 := by
      have e : half n u (!b) = fun _ => 0 := by
        funext y
        apply hu
        intro e
        have he : b = !b := congrArg Prod.fst e
        cases b <;> contradiction
      rw [e, av_const]
    have h1 := ih x (half n u b) (fun y h => hu (b,y)
      (fun e => h (congrArg Prod.snd e)))
    change (av n (half n u false) + av n (half n u true)) / 2 = _
    cases b <;> simp only [Bool.not_true, Bool.not_false] at h0 <;>
      rw [h1, h0, pow_succ] <;> unfold half <;> ring

def w (n : ℕ) (h : ℝ) (x y : Leaf n) := h/4 * K n x y / (loc n y - loc n x)

theorem skew (n : ℕ) (h : ℝ) (x y : Leaf n) : w n h x y = -w n h y x := by
  unfold w
  rw [symm n x y, ← neg_sub (loc n x), div_neg_eq_neg_div]

theorem gap_pos {n : ℕ} {x y : Leaf n} (e : x ≠ y) : loc n y - loc n x ≠ 0 := by
  rw [← abs_pos]
  exact lt_of_lt_of_le (by positivity) (sep n y x (Ne.symm e))

theorem w_bound (n : ℕ) (h : ℝ) (ha : 0 ≤ h) (hb : h ≤ (1/64:ℝ)^n)
    (x y : Leaf n) : |w n h x y| ≤ 1 := by
  by_cases e : x = y
  · subst y
    simp [w]
  rw [w, abs_div, div_le_iff₀ (abs_pos.mpr (gap_pos e)), one_mul, abs_mul,
    abs_of_nonneg (by positivity : 0 ≤ h/4)]
  calc
    _ ≤ (1/64:ℝ)^n / 4 * 2^n := mul_le_mul (by linarith)
      (by linarith [k_bound n x y]) (abs_nonneg _) (by positivity)
    _ = (1/32:ℝ)^n / 4 := by
        rw [div_mul_eq_mul_div, ← mul_pow]
        norm_num
    _ ≤ _ := by linarith [sep n y x (Ne.symm e), show 0 ≤ (1/32:ℝ)^n by positivity]

def W (n : ℕ) (h : ℝ) : V n →ₗ[ℝ] V n where
  toFun f x := av n (fun y => w n h x y * f y)
  map_add' f g := by funext x; simp only [Pi.add_apply, mul_add, av_add]
  map_smul' a f := by
    funext x
    change av n (fun y => w n h x y * (a * f y)) =
      a * av n (fun y => w n h x y * f y)
    rw [← av_mul]
    congr 1
    funext y
    ring

theorem W_bound (n : ℕ) (h : ℝ) (ha : 0 ≤ h) (hb : h ≤ (1/64:ℝ)^n)
    (f : V n) : ms (W n h f) ≤ ms f := by
  calc
    _ ≤ av n (fun _ => ms f) := by
      apply av_mono
      intro x
      apply (av_bound n (fun y => w n h x y * f y)).trans
      apply av_mono
      intro y
      rw [mul_pow]
      exact mul_le_of_le_one_left (sq_nonneg _) (by
        have ht := sq_le_sq.mpr ((w_bound n h ha hb x y).trans (le_abs_self _))
        simpa using ht)
    _ = ms f := av_const _ _

theorem W_cross (n : ℕ) (h : ℝ) (f : V n) :
    av n (fun x => f x * W n h f x) = 0 := by
  have ea : (fun x => f x * W n h f x) =
      fun x => av n (fun y => f x * (w n h x y * f y)) := by
    funext x
    rw [av_mul]
    rfl
  rw [ea]
  have es := av_swap n n (fun x y => f x * (w n h x y * f y))
  have eb : (fun y => av n (fun x => f x * (w n h x y * f y))) =
      fun y => (-1) * av n (fun x => f y * (w n h y x * f x)) := by
    funext y
    rw [← av_mul]
    congr 1
    funext x
    rw [skew n h x y]
    ring
  rw [eb, av_mul] at es
  linarith

def B (n : ℕ) (h a : ℝ) : V n →ₗ[ℝ] V n := LinearMap.id + a • W n h

theorem B_eval (n : ℕ) (h a : ℝ) (f : V n) (x : Leaf n) :
    B n h a f x = f x + a * W n h f x := rfl

theorem ms_B (n : ℕ) (h a : ℝ) (f : V n) :
    ms (B n h a f) = ms f + a^2 * ms (W n h f) := by
  have he : (fun x => (B n h a f x)^2) =
      fun x => (f x)^2 + (2*a)*(f x * W n h f x) + a^2 * (W n h f x)^2 := by
    funext x
    rw [B_eval]
    ring
  unfold ms
  rw [he, av_add, av_add, av_mul, av_mul n (a^2), W_cross]
  ring

theorem B_lower (n : ℕ) (h : ℝ) (f : V n) :
    ms f ≤ ms (B n h (-1) f) := by
  rw [ms_B]
  exact le_add_of_nonneg_right (mul_nonneg (sq_nonneg _) (ms_nonneg _))

theorem B_upper (n : ℕ) (h : ℝ) (ha : 0 ≤ h) (hb : h ≤ (1/64:ℝ)^n)
    (f : V n) : ms (B n h (-1) f) ≤ 2 * ms f := by
  rw [ms_B]
  linarith [W_bound n h ha hb f]

theorem B_bij (n : ℕ) (h a : ℝ) : Function.Bijective (B n h a) := by
  have hi : Function.Injective (B n h a) := by
    rw [injective_iff_map_eq_zero]
    intro f hf
    have hh := ms_B n h a f
    have hz : ms (n := n) 0 = 0 := by simp [ms, av_const]
    rw [hf, hz] at hh
    exact ms_zero f (by linarith [mul_nonneg (sq_nonneg a) (ms_nonneg (W n h f))])
  exact ⟨hi, LinearMap.surjective_of_injective hi⟩

def rot (n : ℕ) (h : ℝ) : V n ≃ₗ[ℝ] V n :=
  (LinearEquiv.ofBijective _ (B_bij n h (-1))).symm.trans
    (LinearEquiv.ofBijective _ (B_bij n h 1))

theorem rot_B (n : ℕ) (h : ℝ) (f : V n) : rot n h (B n h (-1) f) = B n h 1 f := by
  simp only [rot, LinearEquiv.trans_apply, LinearEquiv.ofBijective_symm_apply_apply,
    LinearEquiv.ofBijective_apply]

theorem B_rot (n : ℕ) (h : ℝ) (f : V n) : B n h (-1) (rot n h f) = B n h 1 f := by
  obtain ⟨g,rfl⟩ := (B_bij n h (-1)).2 f
  rw [rot_B]
  have e (a : ℝ) : B n h a g = g + a • W n h g := rfl
  funext x
  rw [B_eval, B_eval n h 1 (B n h (-1) g), e, e, map_add, map_add, map_smul, map_smul]
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

theorem orthogonal (n : ℕ) (h : ℝ) (f : V n) : ms (rot n h f) = ms f := by
  obtain ⟨g,rfl⟩ := (B_bij n h (-1)).2 f
  rw [rot_B, ms_B, ms_B]
  ring

def D {n : ℕ} (u f : V n) : V n := fun x => u x * f x

def changeBy {n : ℕ} (U : V n ≃ₗ[ℝ] V n) (u f : V n) : V n :=
  U (D u (U.symm f)) - D u f

theorem cayley (n : ℕ) (h : ℝ) (u f : V n) (x : Leaf n) :
    B n h (-1) (changeBy (rot n h) u (B n h 1 f)) x =
        2 * (W n h (D u f) x - u x * W n h f x) := by
  unfold changeBy
  have hr : (rot n h).symm (B n h 1 f) = B n h (-1) f := by
    rw [← rot_B, LinearEquiv.symm_apply_apply]
  have ea (a : ℝ) : D u (B n h a f) = D u f + a • D u (W n h f) := by
    funext y
    simp only [D, B_eval, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  rw [hr, map_sub, B_rot, Pi.sub_apply, B_eval, B_eval, ea, ea, map_add,
      map_add, map_smul, map_smul]
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  rw [show D u (W n h f) x = u x * W n h f x from rfl]
  ring

theorem matrix_entry (n : ℕ) (h : ℝ) (u f : V n) (x : Leaf n) :
    W n h (D u f) x - u x * W n h f x =
      av n (fun y => w n h x y * (u y - u x) * f y) := by
  change av n (fun y => w n h x y * (u y * f y)) -
    u x * av n (fun y => w n h x y * f y) = _
  rw [← av_mul, ← av_sub]
  congr 1
  funext y
  ring

def diagK (n : ℕ) (f : V n) : V n := fun x => K n x x * f x / 2^n

theorem diagK_bound (n : ℕ) (f : V n) (x : Leaf n) :
    (diagK n f x)^2 ≤ (f x)^2 := by
  apply sq_le_sq.mpr
  rw [diagK, abs_div, abs_of_pos (by positivity : 0 < (2:ℝ)^n),
    div_le_iff₀ (by positivity), abs_mul, mul_comm |f x|]
  exact mul_le_mul_of_nonneg_right (by linarith [k_bound n x x]) (abs_nonneg _)

theorem loc_entry (n : ℕ) (h : ℝ) (f : V n) (x : Leaf n) :
    B n h (-1) (changeBy (rot n h) (loc n) (B n h 1 f)) x =
      h/2 * (T n f x - diagK n f x) := by
  rw [cayley, matrix_entry]
  let g : V n := fun y => h/4 * (K n x y * f y) -
    w n h x y * (loc n y - loc n x) * f y
  have hg : ∀ y, x ≠ y → g y = 0 := by
    intro y hy
    dsimp [g, w]
    rw [div_mul_cancel₀ _ (gap_pos hy)]
    ring
  have ed := av_delta n x g hg
  dsimp only [g] at ed
  rw [av_sub, av_mul] at ed
  simp only [sub_self, mul_zero, zero_mul, sub_zero] at ed
  unfold T diagK
  rw [show h/4 * (K n x x * f x) / 2^n = h/4 * (K n x x * f x / 2^n) by ring] at ed
  linarith

theorem loc_upper (n : ℕ) (h : ℝ) (v : V n) :
    ms (changeBy (rot n h) (loc n) v) ≤ h^2 * ms v := by
  obtain ⟨f,rfl⟩ := (B_bij n h 1).2 v
  apply (B_lower n h _).trans
  calc
    _ ≤ av n (fun x => (h^2/2) * ((T n f x)^2 + (f x)^2)) := by
      apply av_mono
      intro x
      rw [loc_entry]
      have he : (T n f x - diagK n f x)^2 ≤ 2 * ((T n f x)^2 + (f x)^2) := by
        nlinarith [sq_nonneg (T n f x + diagK n f x), diagK_bound n f x]
      nlinarith only [mul_le_mul_of_nonneg_left he (sq_nonneg h)]
    _ = h^2/2 * (ms (T n f) + ms f) := by rw [av_mul, av_add]; rfl
    _ ≤ h^2 * ms (B n h 1 f) := by
      have hc : ms (T n f) ≤ ms f := contraction n f
      have hd : ms f ≤ ms (B n h 1 f) := by
        rw [ms_B]
        exact le_add_of_nonneg_right (mul_nonneg (sq_nonneg _) (ms_nonneg _))
      nlinarith only [mul_le_mul_of_nonneg_left hc (sq_nonneg h),
        mul_le_mul_of_nonneg_left hd (sq_nonneg h)]

theorem val_entry (n : ℕ) (h : ℝ) (u : V n) (hu : ∀ x, u x = val n x / 2)
    (x : Leaf n) :
    B n h (-1) (changeBy (rot n h) u (B n h 1 (fun _ => 1))) x =
      h/4 * av n (fun y => K n x y * slope n x y) := by
  rw [cayley, matrix_entry]
  have e : (fun y => w n h x y * (u y - u x) * 1) =
      fun y => h/8 * (K n x y * slope n x y) := by
    funext y
    rw [hu, hu, slope_comm n x y, slope, w]
    ring
  rw [e, av_mul]
  ring

theorem val_lower (n : ℕ) (h : ℝ) (ha : 0 ≤ h) (hb : h ≤ (1/64:ℝ)^n)
    (u : V n) (hu : ∀ x, u x = val n x / 2) :
    ∃ v : V n, 0 < ms v ∧ (h*n/32)^2 * ms v ≤ ms (changeBy (rot n h) u v) := by
  let v := B n h 1 (fun _ => 1)
  have e : ms v = 1 + ms (W n h (fun _ => 1)) := by
    rw [show ms v = _ from ms_B n h 1 (fun _ => 1)]
    simp [ms, av_const]
  have e1 : ms (n:=n) (fun _ => 1) = 1 := by simp [ms,av_const]
  have ev : ms v ≤ 2 := by linarith [W_bound n h ha hb (fun _ => 1)]
  refine ⟨v, by linarith [ms_nonneg (W n h (fun _ => 1))], ?_⟩
  have eb : (h*n/16)^2 ≤ ms (B n h (-1) (changeBy (rot n h) u v)) := by
    apply av_lower
    intro x
    rw [show v = B n h 1 (fun _ => 1) from rfl, val_entry n h u hu]
    apply pow_le_pow_left₀ (by positivity)
    have hh := (binary_test n).2 x
    nlinarith
  have ec := B_upper n h ha hb (changeBy (rot n h) u v)
  nlinarith only [ec, eb, mul_le_mul_of_nonneg_left ev (sq_nonneg (h*(n:ℝ)/32))]

/-- A common real 1-Lipschitz function and finite orthogonal conjugations at all depths.
The inequalities are in squared mean norm, with strictly positive test-vector energy. -/
theorem logarithmic_example :
    ∃ g : ℝ → ℝ,
      (∀ s t : ℝ, |g s - g t| ≤ |s - t|) ∧
      (∀ s : ℝ, 1/2 ≤ |s| → g s = 0) ∧
      ∀ n : ℕ, Fintype.card (Leaf n) = 2^n ∧
        (∀ x : Leaf n, |loc n x| ≤ 1/31) ∧
        ∀ h : ℝ, 0 < h → h ≤ (1/64:ℝ)^n →
          ∃ U : V n ≃ₗ[ℝ] V n,
            (∀ v, ms (U v) = ms v) ∧
            (∀ v, ms (changeBy U (loc n) v) ≤ h^2 * ms v) ∧
            ∃ v, 0 < ms v ∧
              (h*n/32)^2 * ms v ≤ ms (changeBy U (g ∘ loc n) v) := by
  obtain ⟨g, h₁, h₂, h₃⟩ := scalar_extension
  exact ⟨g, h₁, h₂, fun n => ⟨leaves n, fun x => (size n x).1, fun h ha hb =>
    ⟨rot n h, orthogonal n h, loc_upper n h, val_lower n h ha.le hb _ (h₃ n)⟩⟩⟩

#print axioms leaves
#print axioms orthogonal
#print axioms cayley
#print axioms loc_upper
#print axioms val_lower
#print axioms logarithmic_example
end Separated
