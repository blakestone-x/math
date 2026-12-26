import Mathlib.Data.Real.Basic
import Mathlib.Tactic

namespace BlankTraffic
noncomputable section
open Classical

/-- Actual gap-shifted weak-normalization update, with time indexed from zero. -/
def flow (V : ℕ → ℕ → ℝ) (x : ℕ → ℝ) : ℕ → ℕ → ℝ
  | 0, i => x i
  | n+1, i => min (flow V x n i + V n i) (flow V x n (i+1))

/-- Descending time: true advances label; false stays and pays velocity. -/
def terminal (i : ℕ) (p : List Bool) : ℕ :=
  i + (p.filter id).length

def cost (V : ℕ → ℕ → ℝ) (x : ℕ → ℝ) : ℕ → List Bool → ℝ
  | i, [] => x i
  | i, false :: p => cost V x i p + V p.length i
  | i, true :: p => cost V x (i+1) p

theorem flow_le_cost (V : ℕ → ℕ → ℝ) (x : ℕ → ℝ) (i : ℕ) (p : List Bool) :
    flow V x p.length i ≤ cost V x i p := by
  induction p generalizing i with
  | nil => rfl
  | cons b p ih =>
    cases b
    · exact (min_le_left _ _).trans (add_le_add_left (ih i) _)
    · exact (min_le_right _ _).trans (ih (i+1))

theorem exists_cost_eq_flow (V : ℕ → ℕ → ℝ) (x : ℕ → ℝ) (n i : ℕ) :
    ∃ p : List Bool, p.length = n ∧ cost V x i p = flow V x n i := by
  induction n generalizing i with
  | zero => exact ⟨[],rfl,rfl⟩
  | succ n ih =>
    by_cases h : flow V x n i + V n i ≤ flow V x n (i+1)
    · obtain ⟨p,hp,he⟩ := ih i
      refine ⟨false :: p, by simp [hp], ?_⟩
      simp [cost, flow, hp, he, min_eq_left h]
    · obtain ⟨p,hp,he⟩ := ih (i+1)
      refine ⟨true :: p, by simp [hp], ?_⟩
      simp [cost, flow, he, min_eq_right (le_of_not_ge h)]

theorem min_path_identity (V : ℕ → ℕ → ℝ) (x : ℕ → ℝ) (n i : ℕ) :
    IsLeast {z : ℝ | ∃ p : List Bool, p.length = n ∧ cost V x i p = z}
      (flow V x n i) := by
  constructor
  · exact exists_cost_eq_flow V x n i
  · rintro z ⟨p,hp,hz⟩
    simpa [hp,hz] using flow_le_cost V x i p

def stayCost (V : ℕ → ℕ → ℝ) (i : ℕ) (p : List Bool) := cost V (fun _ => 0) i p

theorem terminal_cons_false (i : ℕ) (p : List Bool) :
    terminal i (false :: p) = terminal i p := by simp [terminal]
theorem terminal_cons_true (i : ℕ) (p : List Bool) :
    terminal i (true :: p) = terminal (i+1) p := by simp [terminal,Nat.add_comm,Nat.add_left_comm]

theorem cost_decompose (V : ℕ → ℕ → ℝ) (x : ℕ → ℝ) (i : ℕ) (p : List Bool) :
    cost V x i p = x (terminal i p) + stayCost V i p := by
  induction p generalizing i with
  | nil => simp [cost,terminal,stayCost]
  | cons b p ih =>
    cases b
    · simp only [cost,terminal_cons_false,stayCost] at *
      rw [ih]
      ring
    · simp only [cost,terminal_cons_true,stayCost] at *
      exact ih (i+1)

theorem terminal_bounds (i : ℕ) (p : List Bool) :
    i ≤ terminal i p ∧ terminal i p ≤ i+p.length := by
  unfold terminal
  exact ⟨Nat.le_add_right _ _, Nat.add_le_add_left (List.length_filter_le _ _) _⟩

theorem flow_terminal_perturb (V : ℕ → ℕ → ℝ) (x y : ℕ → ℝ) (n i : ℕ) (ε : ℝ)
    (h : ∀ j, i ≤ j → j ≤ i+n → |x j-y j| ≤ ε) :
    |flow V x n i-flow V y n i| ≤ ε := by
  obtain ⟨p,hp,he⟩ := exists_cost_eq_flow V x n i
  obtain ⟨q,hq,hf⟩ := exists_cost_eq_flow V y n i
  have lp := flow_le_cost V y i p
  have lq := flow_le_cost V x i q
  rw [hp,cost_decompose] at lp
  rw [hq,cost_decompose] at lq
  rw [cost_decompose] at he hf
  have bp := terminal_bounds i p
  have bq := terminal_bounds i q
  have ap := abs_le.mp (h (terminal i p) bp.1 (by simpa [hp] using bp.2))
  have aq := abs_le.mp (h (terminal i q) bq.1 (by simpa [hq] using bq.2))
  exact abs_le.mpr ⟨by linarith,by linarith⟩

/-- Initial affine slope h and start label zero. -/
def homogeneous (V : ℕ → ℕ → ℝ) (n : ℕ) (h : ℝ) := flow V (fun i => h*i) n 0

theorem homogeneous_affine_path (V : ℕ → ℕ → ℝ) (h : ℝ) (p : List Bool) :
    cost V (fun i => h*i) 0 p = h * ((p.filter id).length : ℝ) + stayCost V 0 p := by
  rw [cost_decompose]
  simp [terminal]

theorem homogeneous_concave (V : ℕ → ℕ → ℝ) (n : ℕ) (a b t : ℝ)
    (ht : 0 ≤ t) (ht' : t ≤ 1) :
    t * homogeneous V n a + (1-t) * homogeneous V n b ≤
      homogeneous V n (t*a+(1-t)*b) := by
  obtain ⟨p,hp,he⟩ := exists_cost_eq_flow V (fun i => (t*a+(1-t)*b)*i) n 0
  have ha := flow_le_cost V (fun i => a*i) 0 p
  have hb := flow_le_cost V (fun i => b*i) 0 p
  rw [hp,homogeneous_affine_path] at ha hb
  rw [homogeneous_affine_path] at he
  unfold homogeneous
  have h1 := mul_le_mul_of_nonneg_left ha ht
  have h2 := mul_le_mul_of_nonneg_left hb (sub_nonneg.mpr ht')
  nlinarith [he]

theorem homogeneous_slope_bound (V : ℕ → ℕ → ℝ) (n : ℕ) (a b : ℝ) (hab : a ≤ b) :
    0 ≤ homogeneous V n b - homogeneous V n a ∧
    homogeneous V n b - homogeneous V n a ≤ n*(b-a) := by
  obtain ⟨p,hp,he⟩ := exists_cost_eq_flow V (fun i => a*i) n 0
  obtain ⟨q,hq,hf⟩ := exists_cost_eq_flow V (fun i => b*i) n 0
  have lp := flow_le_cost V (fun i => b*i) 0 p
  have lq := flow_le_cost V (fun i => a*i) 0 q
  rw [hp,homogeneous_affine_path] at lp
  rw [hq,homogeneous_affine_path] at lq
  rw [homogeneous_affine_path] at he hf
  have hpl : ((p.filter id).length : ℝ) ≤ n := by
    exact_mod_cast (List.length_filter_le id p).trans (le_of_eq hp)
  have h1 := mul_nonneg (sub_nonneg.mpr hab) (Nat.cast_nonneg (α := ℝ) (q.filter id).length)
  have h2 := mul_le_mul_of_nonneg_right hpl (sub_nonneg.mpr hab)
  unfold homogeneous
  constructor <;> nlinarith

/-- Original weak-normalization coordinate update at radius r. -/
def physicalFlow (r : ℝ) (V : ℕ → ℕ → ℝ) (x : ℕ → ℝ) : ℕ → ℕ → ℝ
  | 0, i => x i
  | n+1, i => min (physicalFlow r V x n i + V n i) (physicalFlow r V x n (i+1)-2*r)

theorem radius_shift (r : ℝ) (V : ℕ → ℕ → ℝ) (x : ℕ → ℝ) (n i : ℕ) :
    physicalFlow r V x n i - 2*r*i = flow V (fun j => x j-2*r*j) n i := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    simp only [physicalFlow,flow]
    rw [← min_sub_sub_right]
    congr 1
    · rw [← ih i]
      ring
    · rw [← ih (i+1)]
      push_cast
      ring

theorem flow_eq_below (V W : ℕ → ℕ → ℝ) (x : ℕ → ℝ) (n : ℕ)
    (h : ∀ k < n, ∀ i, V k i = W k i) (i : ℕ) :
    flow V x n i = flow W x n i := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    have hn : ∀ k < n, ∀ i, V k i = W k i := fun k hk j => h k (Nat.lt_succ_of_lt hk) j
    simp only [flow,ih hn i, ih hn (i+1), h n (Nat.lt_succ_self n) i]

theorem min_abs_diff_le {a b c d ε : ℝ} (hac : |a-c| ≤ ε) (hbd : |b-d| ≤ ε) :
    |min a b-min c d| ≤ ε := by
  have ha := abs_le.mp hac
  have hb := abs_le.mp hbd
  have h1 : min a b ≤ min c d + ε := by
    rw [← min_add_add_right]
    exact le_min ((min_le_left _ _).trans (by linarith)) ((min_le_right _ _).trans (by linarith))
  have h2 : min c d ≤ min a b + ε := by
    rw [← min_add_add_right]
    exact le_min ((min_le_left _ _).trans (by linarith)) ((min_le_right _ _).trans (by linarith))
  exact abs_le.mpr ⟨by linarith,by linarith⟩

theorem flow_one_layer_perturb (V W : ℕ → ℕ → ℝ) (x : ℕ → ℝ) (k n : ℕ)
    (ε : ℝ) (hε : 0 ≤ ε) (same : ∀ j, j ≠ k → ∀ i, V j i = W j i)
    (bound : ∀ i, |V k i-W k i| ≤ ε) (i : ℕ) :
    |flow V x n i-flow W x n i| ≤ ε := by
  induction n generalizing i with
  | zero => simp [flow,hε]
  | succ n ih =>
    simp only [flow]
    apply min_abs_diff_le
    · by_cases hk : n = k
      · subst k
        rw [flow_eq_below V W x n (fun j hj i => same j (ne_of_lt hj) i)]
        convert bound i using 1 <;> ring
      · rw [same n hk i]
        convert ih i using 1 <;> ring
    · exact ih (i+1)


end
end BlankTraffic
#print axioms BlankTraffic.min_path_identity
#print axioms BlankTraffic.cost_decompose
#print axioms BlankTraffic.terminal_bounds
#print axioms BlankTraffic.flow_terminal_perturb
#print axioms BlankTraffic.homogeneous_concave
#print axioms BlankTraffic.homogeneous_slope_bound
#print axioms BlankTraffic.radius_shift
#print axioms BlankTraffic.flow_one_layer_perturb
