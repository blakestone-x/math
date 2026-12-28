import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic

open scoped BigOperators
noncomputable section
namespace RenewalGap

def Dirichlet (t : ℕ) (a : ℝ) (r : ℕ → ℝ) (u : ℕ → ℝ) (b0 bt : ℝ) : Prop :=
  u 0 = b0 ∧ u t = bt ∧ ∀ j : ℕ, j+2 ≤ t →
    u (j+2) + u j = a * u (j+1) + r (j+1)

theorem zero_unique (t : ℕ) (a : ℝ) (ha : 2 ≤ a) (f : ℕ → ℝ)
    (h : Dirichlet t a (fun _ => 0) f 0 0) :
    ∀ j ≤ t, f j = 0 := by
  obtain ⟨h0,ht,hr⟩ := h
  have pos_impossible : ∀ g : ℕ → ℝ, g 0=0 → g t=0 →
      (∀ j : ℕ, j+2≤t → g (j+2)+g j=a*g (j+1)) → 0 < g 1 → t=0 := by
    intro g hg0 hgt hgr hpos
    by_contra hn
    have htpos : 1 ≤ t := by omega
    have hmono : ∀ j : ℕ, j+1≤t →
        0 < g (j+1) ∧ g j < g (j+1) := by
      intro j
      induction j with
      | zero => intro h; simpa [hg0] using And.intro hpos hpos
      | succ j ih =>
        intro hj
        obtain ⟨hp,hlt⟩ := ih (by omega)
        have he := hgr j (by omega)
        have hm := mul_le_mul_of_nonneg_right ha hp.le
        constructor <;> nlinarith
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
    have := (hmono j (by omega)).1
    rw [hgt] at this
    linarith
  by_cases ht0 : t=0
  · intro j hj
    have he : j=0 := by omega
    rw [he,h0]
  have hf1 : f 1=0 := by
    rcases lt_trichotomy (f 1) 0 with hlt|he|hgt
    · have hn := pos_impossible (fun j => -f j) (by simp [h0]) (by simp [ht])
        (by intro j hj; have := hr j hj; simp at this; linarith) (by linarith)
      contradiction
    · exact he
    · have hn := pos_impossible f h0 ht (by intro j hj; simpa using hr j hj) hgt
      contradiction
  intro j hj
  induction j using Nat.twoStepInduction with
  | zero => exact h0
  | one => exact hf1
  | more j ih1 ih2 =>
      have he := hr j hj
      rw [ih1 (by omega),ih2 (by omega)] at he
      simp at he
      exact he

theorem dirichlet_unique (t : ℕ) (a : ℝ) (ha : 2 ≤ a) (r u v : ℕ → ℝ) (b0 bt : ℝ)
    (hu : Dirichlet t a r u b0 bt) (hv : Dirichlet t a r v b0 bt) :
    ∀ j ≤ t, u j = v j := by
  have h : Dirichlet t a (fun _=>0) (fun j => u j-v j) 0 0 := by
    refine ⟨by dsimp; rw [hu.1,hv.1,sub_self],by dsimp; rw [hu.2.1,hv.2.1,sub_self],?_⟩
    intro j hj
    have h1 := hu.2.2 j hj
    have h2 := hv.2.2 j hj
    dsimp
    linarith
  intro j hj
  exact sub_eq_zero.mp (zero_unique t a ha _ h j hj)

def sinhSolution (t : ℕ) (κ : ℝ) (j : ℕ) : ℝ :=
    Real.sinh ((j:ℝ)*κ) / Real.sinh ((t:ℝ)*κ)

theorem sinh_recurrence (κ : ℝ) (j : ℕ) :
    Real.sinh (((j+2:ℕ):ℝ)*κ) + Real.sinh ((j:ℝ)*κ) =
      (2*Real.cosh κ)*Real.sinh (((j+1:ℕ):ℝ)*κ) := by
  have h1 : (((j+2:ℕ):ℝ)*κ) = (((j+1:ℕ):ℝ)*κ)+κ := by push_cast; ring
  have h2 : (j:ℝ)*κ = (((j+1:ℕ):ℝ)*κ)-κ := by push_cast; ring
  rw [h1,h2,Real.sinh_add,Real.sinh_sub]
  ring

theorem sinh_dirichlet (t : ℕ) (ht : 0<t) (κ : ℝ) (hκ : 0<κ) :
    Dirichlet t (2*Real.cosh κ) (fun _ => 0) (sinhSolution t κ) 0 1 := by
  have htκ : 0 < Real.sinh ((t:ℝ)*κ) := Real.sinh_pos_iff.mpr (by positivity)
  refine ⟨by simp [sinhSolution],by simp [sinhSolution,ne_of_gt htκ],?_⟩
  intro j hj
  unfold sinhSolution
  rw [← add_div,sinh_recurrence]
  ring

theorem exact_laplace_dirichlet (t : ℕ) (ht : 0<t) (s κ : ℝ) (hκ : 0<κ)
    (hc : Real.cosh κ = Real.exp s) (u : ℕ → ℝ)
    (hu0 : u 0 = 0) (hut : u t=1)
    (hr : ∀ j : ℕ, j+2≤t → u (j+1) = Real.exp (-s)*(u (j+2)+u j)/2) :
    ∀ j ≤ t, u j = sinhSolution t κ j := by
  have h : Dirichlet t (2*Real.cosh κ) (fun _=>0) u 0 1 := by
    refine ⟨hu0,hut,?_⟩
    intro j hj
    have he := hr j hj
    rw [Real.exp_neg] at he
    rw [hc]
    field_simp [Real.exp_ne_zero] at he
    linarith
  exact dirichlet_unique t _ (by nlinarith [Real.one_le_cosh κ]) _ _ _ _ _ h
    (sinh_dirichlet t ht κ hκ)

def hit0 (t : ℕ) (j : ℕ) : ℝ := (j:ℝ)/(t:ℝ)

def hit1 (t : ℕ) (j : ℕ) : ℝ := (j:ℝ)*((t:ℝ)^2-(j:ℝ)^2)/(3*(t:ℝ))

def hit2 (t : ℕ) (j : ℕ) : ℝ :=
  (j:ℝ)^5/(15*(t:ℝ)) + 2*(1-(t:ℝ)^2)*(j:ℝ)^3/(9*(t:ℝ)) +
    (t:ℝ)*(7*(t:ℝ)^2-10)*(j:ℝ)/45

theorem hit0_dirichlet (t : ℕ) (ht : 0<t) :
    Dirichlet t 2 (fun _ => 0) (hit0 t) 0 1 := by
  have htn : (t:ℝ) ≠ 0 := by positivity
  refine ⟨by simp [hit0],by simp [hit0,htn],?_⟩
  intro j hj
  unfold hit0
  push_cast
  ring

theorem hit1_dirichlet (t : ℕ) (_ht : 0<t) :
    Dirichlet t 2 (fun j => -2*hit0 t j) (hit1 t) 0 0 := by
  refine ⟨by simp [hit1],by simp [hit1],?_⟩
  intro j hj
  unfold hit1 hit0
  push_cast
  ring

theorem hit2_dirichlet (t : ℕ) (ht : 0<t) :
    Dirichlet t 2 (fun j => -4*hit1 t j + 2*hit0 t j) (hit2 t) 0 0 := by
  have htn : (t:ℝ) ≠ 0 := by positivity
  refine ⟨by simp [hit2],?_ ,?_⟩
  · unfold hit2
    field_simp
    ring
  · intro j hj
    unfold hit2 hit1 hit0
    push_cast
    ring

theorem exact_moment_recurrences (t : ℕ) (ht : 0<t) (u v w : ℕ → ℝ)
    (hu : Dirichlet t 2 (fun _=>0) u 0 1)
    (hv : Dirichlet t 2 (fun j => -2*u j) v 0 0)
    (hw : Dirichlet t 2 (fun j => -4*v j+2*u j) w 0 0) :
    (∀ j ≤ t, u j=hit0 t j) ∧ (∀ j ≤ t, v j=hit1 t j) ∧
      ∀ j ≤ t, w j=hit2 t j := by
  have h0 := dirichlet_unique t 2 (by norm_num) _ _ _ _ _ hu (hit0_dirichlet t ht)
  have hv' : Dirichlet t 2 (fun j => -2*hit0 t j) v 0 0 := by
    refine ⟨hv.1,hv.2.1,?_⟩
    intro j hj
    dsimp only
    rw [← h0 (j+1) (by omega)]
    exact hv.2.2 j hj
  have h1 := dirichlet_unique t 2 (by norm_num) _ _ _ _ _ hv' (hit1_dirichlet t ht)
  have hw' : Dirichlet t 2 (fun j => -4*hit1 t j+2*hit0 t j) w 0 0 := by
    refine ⟨hw.1,hw.2.1,?_⟩
    intro j hj
    dsimp only
    rw [← h0 (j+1) (by omega),← h1 (j+1) (by omega)]
    exact hw.2.2 j hj
  exact ⟨h0,h1,dirichlet_unique t 2 (by norm_num) _ _ _ _ _ hw' (hit2_dirichlet t ht)⟩

theorem successful_crossing_moments (t : ℕ) (ht : 0<t) (u v w : ℕ → ℝ)
    (hu : Dirichlet t 2 (fun _=>0) u 0 1)
    (hv : Dirichlet t 2 (fun j => -2*u j) v 0 0)
    (hw : Dirichlet t 2 (fun j => -4*v j+2*u j) w 0 0) :
    1+v 1/u 1 = ((t:ℝ)^2+2)/3 ∧
    1+2*v 1/u 1+w 1/u 1 = (7*(t:ℝ)^4+10*(t:ℝ)^2+28)/45 := by
  obtain ⟨h0,h1,h2⟩ := exact_moment_recurrences t ht u v w hu hv hw
  rw [h0 1 (by omega),h1 1 (by omega),h2 1 (by omega)]
  have htn : (t:ℝ) ≠ 0 := by positivity
  constructor <;> simp [hit0,hit1,hit2] <;> field_simp <;> ring


theorem exact_successful_transform (t : ℕ) (ht : 0<t) (s κ p : ℝ) (hκ : 0<κ)
    (hc : Real.cosh κ = Real.exp s) (hp : p>0) (u : ℕ → ℝ)
    (hu0 : u 0=0) (hut : u t=1)
    (hr : ∀ j : ℕ, j+2≤t → u (j+1) = Real.exp (-s)*(u (j+2)+u j)/2) :
    (p*Real.exp (-s)*u 1/2)/(p/(2*(t:ℝ))) =
      (t:ℝ)*Real.exp (-s)*Real.sinh κ / Real.sinh ((t:ℝ)*κ) := by
  have h := exact_laplace_dirichlet t ht s κ hκ hc u hu0 hut hr 1 (by omega)
  have hd : Real.sinh ((t:ℝ)*κ) ≠ 0 := ne_of_gt (Real.sinh_pos_iff.mpr (by positivity))
  rw [h]
  unfold sinhSolution
  norm_num
  field_simp

theorem exact_first_step_moments (t : ℕ) (ht : 0<t) (u v w : ℕ → ℝ)
    (hU0 : u 0=0) (hUt : u t=1)
    (hV0 : v 0=0) (hVt : v t=0)
    (hW0 : w 0=0) (hWt : w t=0)
    (hU : ∀ j, j+2≤t → u (j+1) = (u j+u (j+2))/2)
    (hV : ∀ j, j+2≤t → v (j+1) = (u j+u (j+2)+v j+v (j+2))/2)
    (hW : ∀ j, j+2≤t → w (j+1) =
      (u j+u (j+2)+2*v j+2*v (j+2)+w j+w (j+2))/2) :
    u 1=1/(t:ℝ) ∧
    1+v 1/u 1 = ((t:ℝ)^2+2)/3 ∧
    1+2*v 1/u 1+w 1/u 1 = (7*(t:ℝ)^4+10*(t:ℝ)^2+28)/45 := by
  have hu : Dirichlet t 2 (fun _=>0) u 0 1 := by
    refine ⟨hU0,hUt,?_⟩
    intro j hj; have := hU j hj; dsimp; linarith
  have hv : Dirichlet t 2 (fun j => -2*u j) v 0 0 := by
    refine ⟨hV0,hVt,?_⟩
    intro j hj; have := hU j hj; have := hV j hj; dsimp; linarith
  have hw : Dirichlet t 2 (fun j => -4*v j+2*u j) w 0 0 := by
    refine ⟨hW0,hWt,?_⟩
    intro j hj; have := hU j hj; have := hV j hj; have := hW j hj; dsimp; linarith
  have h0 := (exact_moment_recurrences t ht u v w hu hv hw).1 1 (by omega)
  exact ⟨by simpa [hit0] using h0, successful_crossing_moments t ht u v w hu hv hw⟩

theorem crossing_second_bound (t : ℕ) (ht : 0<t) :
    (7*(t:ℝ)^4+10*(t:ℝ)^2+28)/45 ≤ (t:ℝ)^4 := by
  have h : 1 ≤ (t:ℝ) := by exact_mod_cast ht
  have h2 : 1 ≤ (t:ℝ)^2 := by nlinarith
  have h4 : (t:ℝ)^2 ≤ (t:ℝ)^4 := by nlinarith [mul_nonneg (sq_nonneg (t:ℝ)) (sub_nonneg.mpr h2)]
  linarith


def near (m h i : ℕ) : Finset ℕ :=
  (Finset.range m).filter fun j => j ≤ i+h ∧ i ≤ j+h

theorem near_card (m h i : ℕ) : (near m h i).card ≤ 2*h+1 := by
  have hsub : near m h i ⊆ Finset.Icc (i-h) (i+h) := by
    intro j hj
    have h := (Finset.mem_filter.mp (show j ∈ (Finset.range m).filter (fun j => j ≤ i+h ∧ i ≤ j+h) from hj)).2
    exact Finset.mem_Icc.mpr ⟨by omega,h.1⟩
  have h := Finset.card_le_card hsub
  rw [Nat.card_Icc] at h
  omega

theorem near_sum (m h : ℕ) (T : ℕ → ℝ) (hT : ∀ j, 0 ≤ T j) :
    ∑ i ∈ Finset.range m, ∑ j ∈ near m h i, T j ≤
      (2*(h:ℝ)+1) * ∑ j ∈ Finset.range m, T j := by
  simp only [near,Finset.sum_filter]
  rw [Finset.sum_comm,Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j hj
  have he : (∑ i ∈ Finset.range m, if j ≤ i+h ∧ i ≤ j+h then T j else 0) =
      (near m h j).card * T j := by
    rw [Finset.sum_ite]
    simp [near,add_comm, and_comm]
  rw [he]
  exact mul_le_mul_of_nonneg_right (by exact_mod_cast near_card m h j) (hT j)

def failedEnvelope (m : ℕ) (p : ℝ) (T : ℕ → ℝ) (i h : ℕ) : ℝ :=
    p^h * ∑ j ∈ near m (h+1) i, T j

theorem geometric_envelope_sum (p : ℝ) (hp : 0≤p) (hp1 : p<1) :
    HasSum (fun h : ℕ => p^h*(2*(h:ℝ)+3)) ((3-p)/(1-p)^2) := by
  have hNorm : ‖p‖ < 1 := by simpa [Real.norm_eq_abs,abs_of_nonneg hp] using hp1
  have h1 := (hasSum_coe_mul_geometric_of_norm_lt_one hNorm).mul_left (2:ℝ)
  have h2 := (hasSum_geometric_of_lt_one hp hp1).mul_left (3:ℝ)
  convert h1.add h2 using 1
  · ext h
    ring
  · have hnp : 1-p ≠ 0 := by linarith
    field_simp
    ring

theorem failedEnvelope_nonneg (m : ℕ) (p : ℝ) (hp : 0≤p) (T : ℕ → ℝ)
    (hT : ∀ j, 0≤T j) (i h : ℕ) : 0≤failedEnvelope m p T i h := by
  unfold failedEnvelope
  exact mul_nonneg (by positivity) (Finset.sum_nonneg fun j _ => hT j)

theorem failedEnvelope_time_summable (m : ℕ) (p : ℝ) (hp : 0≤p) (hp1 : p<1)
    (T : ℕ → ℝ) (hT : ∀ j, 0≤T j) (i : ℕ) :
    Summable (failedEnvelope m p T i) := by
  have hNorm : ‖p‖ < 1 := by simpa [Real.norm_eq_abs,abs_of_nonneg hp] using hp1
  apply Summable.of_nonneg_of_le (fun h => failedEnvelope_nonneg m p hp T hT i h)
    (fun h => ?_) ((hasSum_geometric_of_lt_one hp hp1).summable.mul_right
      (∑ j ∈ Finset.range m, T j))
  unfold failedEnvelope
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Finset.sum_le_sum_of_subset_of_nonneg
  · exact Finset.filter_subset (fun j => j ≤ i+(h+1) ∧ i ≤ j+(h+1)) _
  · intro j hj hnj; exact hT j

theorem failedEnvelope_total (m : ℕ) (p : ℝ) (hp : 0≤p) (hp1 : p<1)
    (T : ℕ → ℝ) (hT : ∀ j, 0≤T j) :
    ∑ i ∈ Finset.range m, ∑' h : ℕ, failedEnvelope m p T i h ≤
      ((3-p)/(1-p)^2) * ∑ j ∈ Finset.range m, T j := by
  have hs : ∀ i, Summable (failedEnvelope m p T i) :=
    failedEnvelope_time_summable m p hp hp1 T hT
  rw [← Summable.tsum_finsetSum (fun i _ => hs i)]
  have hh : ∀ h : ℕ, (∑ i ∈ Finset.range m, failedEnvelope m p T i h) ≤
      (p^h * (2*(h:ℝ)+3)) * ∑ j ∈ Finset.range m, T j := by
    intro h
    unfold failedEnvelope
    rw [← Finset.mul_sum,mul_assoc]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    convert near_sum m (h+1) T hT using 1
    push_cast
    ring
  have hsum := (geometric_envelope_sum p hp hp1).mul_right (∑ j ∈ Finset.range m, T j)
  rw [← hsum.tsum_eq]
  exact (summable_sum (s := Finset.range m) (fun i _ => hs i)).tsum_le_tsum hh hsum.summable

theorem failed_clock_bound (m : ℕ) (p : ℝ) (hp : 0≤p) (hp1 : p<1)
    (T D : ℕ → ℝ) (hT : ∀ j, 0≤T j)
    (hD : ∀ i<m, D i ≤ (∑' h : ℕ, failedEnvelope m p T i h)/(1-p)) :
    ∑ i ∈ Finset.range m, D i ≤ ((3-p)/(1-p)^3) * ∑ j ∈ Finset.range m, T j := by
  have h := Finset.sum_le_sum fun i hi => hD i (Finset.mem_range.mp hi)
  rw [← Finset.sum_div] at h
  have hb := div_le_div_of_nonneg_right (failedEnvelope_total m p hp hp1 T hT)
    (show 0≤1-p by linarith)
  apply h.trans
  convert hb using 1
  have hnp : 1-p ≠ 0 := by linarith
  field_simp


def hitMass (t : ℕ) : ℕ → ℕ → ℝ
  | 0, j => if j=t then 1 else 0
  | n+1, j => if 0<j ∧ j<t then (hitMass t n (j-1)+hitMass t n (j+1))/2 else 0

theorem hitMass_bounds (t n j : ℕ) : 0≤hitMass t n j ∧ hitMass t n j≤1 := by
  induction n generalizing j with
  | zero => simp only [hitMass]; split <;> norm_num
  | succ n ih =>
    simp only [hitMass]
    split
    · have h1 := ih (j-1)
      have h2 := ih (j+1)
      constructor <;> linarith
    · norm_num

theorem hitMass_boundary (t : ℕ) (ht : 0<t) (n : ℕ) :
    hitMass t n 0=0 ∧ hitMass t n t=(if n=0 then 1 else 0) := by
  cases n <;> simp [hitMass,Ne.symm (ne_of_gt ht)]

def discountedMass (t : ℕ) (s : ℝ) (j : ℕ) : ℝ :=
    ∑' n : ℕ, Real.exp (-s)^n * hitMass t n j

theorem discountedSummable (t : ℕ) (s : ℝ) (hs : 0<s) (j : ℕ) :
    Summable (fun n : ℕ => Real.exp (-s)^n * hitMass t n j) := by
  apply Summable.of_nonneg_of_le _ _ (summable_geometric_of_lt_one (r := Real.exp (-s)) (Real.exp_nonneg _) (Real.exp_lt_one_iff.mpr (by linarith)))
  · intro n
    exact mul_nonneg (by positivity) (hitMass_bounds t n j).1
  · intro n
    exact mul_le_of_le_one_right (by positivity) (hitMass_bounds t n j).2

theorem discounted_boundary (t : ℕ) (ht : 0<t) (s : ℝ) (_hs : 0<s) :
    discountedMass t s 0=0 ∧ discountedMass t s t=1 := by
  constructor
  · unfold discountedMass
    simp [(hitMass_boundary t ht _).1]
  · unfold discountedMass
    have he : ∀ n : ℕ, Real.exp (-s)^n * hitMass t n t = if n=0 then 1 else 0 := by
      intro n
      rw [(hitMass_boundary t ht n).2]
      split <;> simp_all
    simp_rw [he]
    simp

theorem discounted_first_step (t : ℕ) (s : ℝ) (hs : 0<s) (j : ℕ) (hj : 0<j) (hjt : j<t) :
    discountedMass t s j = Real.exp (-s)*(discountedMass t s (j-1)+discountedMass t s (j+1))/2 := by
  unfold discountedMass
  have hsum := (discountedSummable t s hs j).sum_add_tsum_nat_add 1
  simp only [Finset.sum_range_one,pow_zero,one_mul,hitMass,if_neg (ne_of_lt hjt),zero_add] at hsum
  rw [← hsum]
  have he : ∀ n : ℕ, Real.exp (-s)^(n+1) * hitMass t (n+1) j =
      (Real.exp (-s)/2)*(Real.exp (-s)^n * hitMass t n (j-1) +
        Real.exp (-s)^n * hitMass t n (j+1)) := by
    intro n
    simp [hitMass,hj,hjt,pow_succ]
    ring
  change (∑' n : ℕ, Real.exp (-s)^(n+1)*hitMass t (n+1) j) = _
  simp_rw [he]
  rw [tsum_mul_left, (discountedSummable t s hs (j-1)).tsum_add (discountedSummable t s hs (j+1))]
  ring

theorem actual_discounted_hitting_formula (t : ℕ) (ht : 0<t) (s κ : ℝ)
    (hs : 0<s) (hκ : 0<κ) (hc : Real.cosh κ=Real.exp s) :
    ∀ j ≤ t, discountedMass t s j = sinhSolution t κ j := by
  obtain ⟨h0,ht1⟩ := discounted_boundary t ht s hs
  apply exact_laplace_dirichlet t ht s κ hκ hc _ h0 ht1
  intro j hj
  have he := discounted_first_step t s hs (j+1) (by omega) (by omega)
  have heq : j+1+1=j+2 := by omega
  simpa [heq, add_comm] using he


def massMom (t r n j : ℕ) : ℝ :=
    ∑ k ∈ Finset.range (n+1), (k:ℝ)^r * hitMass t k j

theorem massMom_nonneg (t r n j : ℕ) : 0 ≤ massMom t r n j :=
  Finset.sum_nonneg fun k _ => mul_nonneg (by positivity) (hitMass_bounds t k j).1

theorem massMom_boundary (t : ℕ) (ht : 0<t) (r n : ℕ) :
    massMom t r n 0=0 ∧ massMom t r n t=(if r=0 then 1 else 0) := by
  constructor
  · simp [massMom,(hitMass_boundary t ht _).1]
  · unfold massMom
    simp_rw [(hitMass_boundary t ht _).2]
    rw [Finset.sum_range_succ']
    simp
    split <;> simp_all

theorem hit_polynomial_nonneg (t j : ℕ) (ht : 0<t) (hj : j≤t) :
    0≤hit0 t j ∧ 0≤hit1 t j ∧ 0≤hit2 t j := by
  have htn : (t:ℝ) ≠ 0 := by positivity
  have hjt : (j:ℝ) ≤ (t:ℝ) := by exact_mod_cast hj
  have hdiff : 0 ≤ (t:ℝ)^2 - (j:ℝ)^2 := by nlinarith
  refine ⟨by unfold hit0; positivity,by unfold hit1; positivity,?_⟩
  have hf : hit2 t j =
      (j:ℝ)*((t:ℝ)^2-(j:ℝ)^2)*(7*(t:ℝ)^2-3*(j:ℝ)^2-10)/(45*(t:ℝ)) := by
    unfold hit2
    field_simp
    ring
  rw [hf]
  by_cases ht1 : t=1
  · subst t
    interval_cases j <;> norm_num
  · have h2 : (2:ℝ) ≤ t := by exact_mod_cast (show 2≤t by omega)
    have hlast : 0 ≤ 7*(t:ℝ)^2-3*(j:ℝ)^2-10 := by nlinarith
    positivity

theorem massMom_first_step (t n j : ℕ) (hj0 : 0<j) (hjt : j<t) :
    massMom t 0 (n+1) j = (massMom t 0 n (j-1)+massMom t 0 n (j+1))/2 ∧
    massMom t 1 (n+1) j =
        (massMom t 0 n (j-1)+massMom t 0 n (j+1)+massMom t 1 n (j-1)+massMom t 1 n (j+1))/2 ∧
    massMom t 2 (n+1) j =
        (massMom t 0 n (j-1)+massMom t 0 n (j+1)+2*massMom t 1 n (j-1)+
          2*massMom t 1 n (j+1)+massMom t 2 n (j-1)+massMom t 2 n (j+1))/2 := by
  have hT : j≠t := ne_of_lt hjt
  have hm0 : massMom t 0 (n+1) j = (massMom t 0 n (j-1)+massMom t 0 n (j+1))/2 := by
    unfold massMom
    rw [Finset.sum_range_succ']
    simp [hitMass,hj0,hjt,hT]
    rw [← Finset.sum_div,Finset.sum_add_distrib]
  have hm1 : massMom t 1 (n+1) j =
      (massMom t 0 n (j-1)+massMom t 0 n (j+1)+massMom t 1 n (j-1)+massMom t 1 n (j+1))/2 := by
    unfold massMom
    rw [Finset.sum_range_succ']
    simp [hitMass,hj0,hjt,hT]
    ring_nf
    simp only [Finset.sum_add_distrib,← Finset.sum_mul]
    ring
  have hm2 : massMom t 2 (n+1) j =
      (massMom t 0 n (j-1)+massMom t 0 n (j+1)+2*massMom t 1 n (j-1)+
        2*massMom t 1 n (j+1)+massMom t 2 n (j-1)+massMom t 2 n (j+1))/2 := by
    unfold massMom
    rw [Finset.sum_range_succ']
    simp [hitMass,hj0,hjt,hT]
    ring_nf
    simp only [Finset.sum_add_distrib,← Finset.sum_mul]
    ring
  exact ⟨hm0,hm1,hm2⟩

theorem partial_moment_bound (t n j : ℕ) (ht : 0<t) (hj : j≤t) :
    massMom t 0 n j ≤ hit0 t j ∧ massMom t 1 n j ≤ hit1 t j ∧
      massMom t 2 n j ≤ hit2 t j := by
  induction n generalizing j with
  | zero =>
    by_cases hjt : j=t
    · subst j
      have h0 := (hit0_dirichlet t ht).2.1
      have h1 := (hit1_dirichlet t ht).2.1
      have h2 := (hit2_dirichlet t ht).2.1
      simp [massMom,hitMass,h0,h1,h2]
    · have ⟨h0,h1,h2⟩ := hit_polynomial_nonneg t j ht hj
      simp [massMom,hitMass,hjt,h0,h1,h2]
  | succ n ih =>
    by_cases h0 : j=0
    · subst j
      simp [(massMom_boundary t ht _ _).1,(hit0_dirichlet t ht).1,
        (hit1_dirichlet t ht).1,(hit2_dirichlet t ht).1]
    by_cases hT : j=t
    · subst j
      simp [(massMom_boundary t ht _ _).2,(hit0_dirichlet t ht).2.1,
        (hit1_dirichlet t ht).2.1,(hit2_dirichlet t ht).2.1]
    have hj0 : 0<j := by omega
    have hjt : j<t := by omega
    have hEq : j-1+1=j := by omega
    have hr0 := (hit0_dirichlet t ht).2.2 (j-1) (by omega)
    have hr1 := (hit1_dirichlet t ht).2.2 (j-1) (by omega)
    have hr2 := (hit2_dirichlet t ht).2.2 (j-1) (by omega)
    have hplus : j-1+2=j+1 := by omega
    simp only [hEq,hplus] at hr0 hr1 hr2
    obtain ⟨hL0,hL1,hL2⟩ := ih (j-1) (by omega)
    obtain ⟨hR0,hR1,hR2⟩ := ih (j+1) (by omega)
    obtain ⟨hm0,hm1,hm2⟩ := massMom_first_step t n j hj0 hjt
    rw [hm0,hm1,hm2]
    constructor
    · linarith
    constructor
    · linarith
    · linarith


theorem hitMass_moment_summable (t r j : ℕ) (ht : 0<t) (hj : j≤t) (hr : r≤2) :
    Summable (fun n : ℕ => (n:ℝ)^r*hitMass t n j) := by
  let c := if r=0 then hit0 t j else if r=1 then hit1 t j else hit2 t j
  apply summable_of_sum_range_le (fun n => mul_nonneg (by positivity) (hitMass_bounds t n j).1) (c := c)
  intro n
  cases n with
  | zero =>
    have ⟨h0,h1,h2⟩ := hit_polynomial_nonneg t j ht hj
    simp only [Finset.range_zero,Finset.sum_empty,c]
    split <;> [exact h0; split <;> first | exact h1 | exact h2]
  | succ n =>
    have ⟨h0,h1,h2⟩ := partial_moment_bound t n j ht hj
    by_cases hr0 : r=0
    · subst r; simpa [c,massMom] using h0
    by_cases hr1 : r=1
    · subst r; simpa [c,massMom] using h1
    have hr2 : r=2 := by omega
    subst r
    simpa [c,massMom] using h2


open Filter Topology

def momentTotal (t r j : ℕ) : ℝ := ∑' n : ℕ, (n:ℝ)^r * hitMass t n j

theorem momentTotal_limit (t r j : ℕ) (ht : 0<t) (hj : j≤t) (hr : r≤2) :
    Tendsto (fun n => massMom t r n j) atTop (𝓝 (momentTotal t r j)) := by
  exact (hitMass_moment_summable t r j ht hj hr).hasSum.tendsto_sum_nat.comp
    (tendsto_add_atTop_nat 1)

theorem momentTotal_boundary (t : ℕ) (ht : 0<t) (r : ℕ) (hr : r≤2) :
    momentTotal t r 0=0 ∧ momentTotal t r t=(if r=0 then 1 else 0) := by
  constructor
  · apply tendsto_nhds_unique (momentTotal_limit t r 0 ht (by omega) hr)
    simpa only [(massMom_boundary t ht r _).1] using
      (tendsto_const_nhds : Tendsto (fun _ : ℕ => (0:ℝ)) atTop (𝓝 0))
  · apply tendsto_nhds_unique (momentTotal_limit t r t ht le_rfl hr)
    simpa only [(massMom_boundary t ht r _).2] using
      (tendsto_const_nhds : Tendsto (fun _ : ℕ => (if r=0 then (1:ℝ) else 0)) atTop
        (𝓝 (if r=0 then 1 else 0)))

theorem momentTotal_first_step (t j : ℕ) (ht : 0<t) (hj0 : 0<j) (hjt : j<t) :
    momentTotal t 0 j = (momentTotal t 0 (j-1)+momentTotal t 0 (j+1))/2 ∧
    momentTotal t 1 j =
        (momentTotal t 0 (j-1)+momentTotal t 0 (j+1)+momentTotal t 1 (j-1)+momentTotal t 1 (j+1))/2 ∧
    momentTotal t 2 j =
        (momentTotal t 0 (j-1)+momentTotal t 0 (j+1)+2*momentTotal t 1 (j-1)+
          2*momentTotal t 1 (j+1)+momentTotal t 2 (j-1)+momentTotal t 2 (j+1))/2 := by
  have hL0 := momentTotal_limit t 0 (j-1) ht (by omega) (by omega)
  have hR0 := momentTotal_limit t 0 (j+1) ht (by omega) (by omega)
  have hL1 := momentTotal_limit t 1 (j-1) ht (by omega) (by omega)
  have hR1 := momentTotal_limit t 1 (j+1) ht (by omega) (by omega)
  have hL2 := momentTotal_limit t 2 (j-1) ht (by omega) (by omega)
  have hR2 := momentTotal_limit t 2 (j+1) ht (by omega) (by omega)
  constructor
  · apply tendsto_nhds_unique ((momentTotal_limit t 0 j ht (by omega) (by omega)).comp (tendsto_add_atTop_nat 1))
    change Tendsto (fun n => massMom t 0 (n+1) j) atTop _
    simp_rw [(massMom_first_step t _ j hj0 hjt).1]
    exact (hL0.add hR0).div_const 2
  constructor
  · apply tendsto_nhds_unique ((momentTotal_limit t 1 j ht (by omega) (by omega)).comp (tendsto_add_atTop_nat 1))
    change Tendsto (fun n => massMom t 1 (n+1) j) atTop _
    simp_rw [(massMom_first_step t _ j hj0 hjt).2.1]
    exact (((hL0.add hR0).add hL1).add hR1).div_const 2
  · apply tendsto_nhds_unique ((momentTotal_limit t 2 j ht (by omega) (by omega)).comp (tendsto_add_atTop_nat 1))
    change Tendsto (fun n => massMom t 2 (n+1) j) atTop _
    simp_rw [(massMom_first_step t _ j hj0 hjt).2.2]
    exact (((((hL0.add hR0).add (hL1.const_mul 2)).add (hR1.const_mul 2)).add hL2).add hR2).div_const 2

theorem actual_success_moments (t : ℕ) (ht : 0<t) :
    momentTotal t 0 1=1/(t:ℝ) ∧
      1+momentTotal t 1 1/momentTotal t 0 1=((t:ℝ)^2+2)/3 ∧
      1+2*momentTotal t 1 1/momentTotal t 0 1+momentTotal t 2 1/momentTotal t 0 1=
        (7*(t:ℝ)^4+10*(t:ℝ)^2+28)/45 := by
  obtain ⟨h00,h0t⟩ := momentTotal_boundary t ht 0 (by omega)
  obtain ⟨h10,h1t⟩ := momentTotal_boundary t ht 1 (by omega)
  obtain ⟨h20,h2t⟩ := momentTotal_boundary t ht 2 (by omega)
  have hf : ∀ j, j+2≤t → _ := fun j hj => momentTotal_first_step t (j+1) ht (by omega) (by omega)
  apply exact_first_step_moments t ht _ _ _ h00 (by simpa using h0t) h10 (by simpa using h1t) h20 (by simpa using h2t)
  · intro j hj
    have he := (hf j hj).1
    have hplus : j+1+1=j+2 := by omega
    simpa [hplus] using he
  · intro j hj
    have he := (hf j hj).2.1
    have hplus : j+1+1=j+2 := by omega
    simpa [hplus] using he
  · intro j hj
    have he := (hf j hj).2.2
    have hplus : j+1+1=j+2 := by omega
    simpa [hplus] using he


theorem actual_conditional_crossing_transform (t : ℕ) (ht : 0<t)
    (s κ : ℝ) (hs : 0<s) (hκ : 0<κ) (hc : Real.cosh κ=Real.exp s) :
    Real.exp (-s)*discountedMass t s 1 / momentTotal t 0 1 =
      (t:ℝ)*Real.exp (-s)*Real.sinh κ/Real.sinh ((t:ℝ)*κ) := by
  rw [(actual_success_moments t ht).1,actual_discounted_hitting_formula t ht s κ hs hκ hc 1 (by omega)]
  unfold sinhSolution
  have ht' : (t:ℝ) ≠ 0 := by positivity
  have hd : Real.sinh ((t:ℝ)*κ) ≠ 0 := ne_of_gt (Real.sinh_pos_iff.mpr (by positivity))
  norm_num
  field_simp

end RenewalGap

#print axioms RenewalGap.zero_unique
#print axioms RenewalGap.dirichlet_unique
#print axioms RenewalGap.sinh_recurrence
#print axioms RenewalGap.sinh_dirichlet
#print axioms RenewalGap.exact_laplace_dirichlet
#print axioms RenewalGap.hit0_dirichlet
#print axioms RenewalGap.hit1_dirichlet
#print axioms RenewalGap.hit2_dirichlet
#print axioms RenewalGap.exact_moment_recurrences
#print axioms RenewalGap.successful_crossing_moments
#print axioms RenewalGap.exact_successful_transform
#print axioms RenewalGap.exact_first_step_moments
#print axioms RenewalGap.crossing_second_bound
#print axioms RenewalGap.near_card
#print axioms RenewalGap.near_sum
#print axioms RenewalGap.geometric_envelope_sum
#print axioms RenewalGap.failedEnvelope_nonneg
#print axioms RenewalGap.failedEnvelope_time_summable
#print axioms RenewalGap.failedEnvelope_total
#print axioms RenewalGap.failed_clock_bound
#print axioms RenewalGap.hitMass_bounds
#print axioms RenewalGap.hitMass_boundary
#print axioms RenewalGap.discountedSummable
#print axioms RenewalGap.discounted_boundary
#print axioms RenewalGap.discounted_first_step
#print axioms RenewalGap.actual_discounted_hitting_formula
#print axioms RenewalGap.massMom_nonneg
#print axioms RenewalGap.massMom_boundary
#print axioms RenewalGap.hit_polynomial_nonneg
#print axioms RenewalGap.massMom_first_step
#print axioms RenewalGap.partial_moment_bound
#print axioms RenewalGap.hitMass_moment_summable
#print axioms RenewalGap.momentTotal_limit
#print axioms RenewalGap.momentTotal_boundary
#print axioms RenewalGap.momentTotal_first_step
#print axioms RenewalGap.actual_success_moments
#print axioms RenewalGap.actual_conditional_crossing_transform
