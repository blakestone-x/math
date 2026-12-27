/- Actual finite mark-space Perron path bounds, exact first-hit partition and finite capacity comparison.
Guha–Towsley–Nain–Çapar–Swami–Basu arXiv:1402.7057v4 and Jiang follow-up.
PF eigenpair positivity explicit. Fresh branch conditional event bound remains a premise;
no infinite-tree stochastic or spectral asymptotic formal claim. -/
import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.Fintype.BigOperators

open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
namespace PerronCapacity
variable {A : Type*} [Fintype A]

def applyKernel (L : A → A → ℝ) (f : A → ℝ) (a : A) : ℝ :=
  ∑ b, L a b * f b

def pathMass (L : A → A → ℝ) : ℕ → A → ℝ
  | 0 => fun _ => 1
  | n+1 => applyKernel L (pathMass L n)

def markKernel (mu : A → ℝ) (compatible : A → A → Bool) (a b : A) : ℝ :=
  if compatible a b then mu b else 0

theorem markKernel_nonneg (mu : A → ℝ) (compatible : A → A → Bool)
    (hm : ∀ a, 0 ≤ mu a) : ∀ a b, 0 ≤ markKernel mu compatible a b := by
  intro a b; unfold markKernel; split <;> simp_all

theorem applyKernel_mono (L : A → A → ℝ) (hL : ∀ a b, 0 ≤ L a b)
    (f g : A → ℝ) (hfg : ∀ a, f a ≤ g a) (a : A) :
    applyKernel L f a ≤ applyKernel L g a :=
  Finset.sum_le_sum fun b _ => mul_le_mul_of_nonneg_left (hfg b) (hL a b)

theorem applyKernel_smul (L : A → A → ℝ) (f : A → ℝ) (t : ℝ) (a : A) :
    applyKernel L (fun b => t * f b) a = t * applyKernel L f a := by
  simp only [applyKernel, Finset.mul_sum]
  apply Finset.sum_congr rfl; intro b _; ring

theorem eigen_path_bounds (L : A → A → ℝ) (hL : ∀ a b, 0 ≤ L a b)
    (h : A → ℝ) (r hmin hmax : ℝ)
    (_hr : 0 ≤ r) (hminpos : 0 < hmin) (hmaxpos : 0 < hmax)
    (hlo : ∀ a, hmin ≤ h a) (hhi : ∀ a, h a ≤ hmax)
    (heig : ∀ a, applyKernel L h a = r * h a) :
    ∀ n a, r^n * h a / hmax ≤ pathMass L n a ∧
      pathMass L n a ≤ r^n * h a / hmin := by
  intro n; induction n with
  | zero =>
    intro a; simp [pathMass, div_le_iff₀ hmaxpos, le_div_iff₀ hminpos, hlo, hhi]
  | succ n ih =>
    intro a
    have h1 := applyKernel_mono L hL _ _ (fun b => (ih b).1) a
    have h2 := applyKernel_mono L hL _ _ (fun b => (ih b).2) a
    have e (d : ℝ) : applyKernel L (fun b => r^n * h b / d) a =
        r^(n+1) * h a / d := by
      have hf : (fun b => r^n * h b / d) = (fun b => (r^n / d) * h b) := by
        funext b; ring
      rw [hf, applyKernel_smul, heig]
      rw [pow_succ]
      ring
    rw [e] at h1
    rw [e] at h2
    exact ⟨h1,h2⟩

theorem uniform_path_bounds (L : A → A → ℝ) (hL : ∀ a b, 0 ≤ L a b)
    (h : A → ℝ) (r hmin hmax : ℝ)
    (hr : 0 ≤ r) (hminpos : 0 < hmin) (hmaxpos : 0 < hmax)
    (hlo : ∀ a, hmin ≤ h a) (hhi : ∀ a, h a ≤ hmax)
    (heig : ∀ a, applyKernel L h a = r * h a) (n : ℕ) (a : A) :
    hmin/hmax*r^n ≤ pathMass L n a ∧ pathMass L n a ≤ hmax/hmin*r^n := by
  obtain ⟨hl,hu⟩ := eigen_path_bounds L hL h r hmin hmax hr hminpos hmaxpos hlo hhi heig n a
  constructor
  · calc
      _ = (r^n*hmin)/hmax := by ring
      _ ≤ (r^n*h a)/hmax := div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (hlo a) (pow_nonneg hr _)) hmaxpos.le
      _ ≤ _ := hl
  · calc
      _ ≤ (r^n*h a)/hmin := hu
      _ ≤ (r^n*hmax)/hmin := div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (hhi a) (pow_nonneg hr _)) hminpos.le
      _ = _ := by ring

def assignmentWeight (mu : A → ℝ) (compatible : A → A → Bool) :
    (n : ℕ) → A → (Fin n → A) → ℝ
  | 0, _, _ => 1
  | n+1, a, f => markKernel mu compatible a (f 0) *
      assignmentWeight mu compatible n (f 0) (fun i => f i.succ)

theorem pathMass_eq_assignment_sum (mu : A → ℝ) (compatible : A → A → Bool)
    (n : ℕ) (a : A) :
    pathMass (markKernel mu compatible) n a =
      ∑ f : Fin n → A, assignmentWeight mu compatible n a f := by
  induction n generalizing a with
  | zero => simp [pathMass,assignmentWeight]
  | succ n ih =>
    rw [pathMass]
    simp only [applyKernel, ih, Finset.mul_sum]
    calc
      _ = ∑ f : A × (Fin n → A), markKernel mu compatible a f.1 * assignmentWeight mu compatible n f.1 f.2 :=
        (Fintype.sum_prod_type _).symm
      _ = _ := by
        apply Fintype.sum_equiv (Fin.consEquiv (fun _ : Fin (n+1) => A))
        intro f; simp [assignmentWeight]



def iterateKernel (L : A → A → ℝ) : ℕ → (A → ℝ) → A → ℝ
  | 0, f => f
  | n+1, f => applyKernel L (iterateKernel L n f)

theorem iterateKernel_mono (L : A → A → ℝ) (hL : ∀ a b, 0 ≤ L a b)
    (f g : A → ℝ) (hfg : ∀ a, f a ≤ g a) (n : ℕ) (a : A) :
    iterateKernel L n f a ≤ iterateKernel L n g a := by
  induction n generalizing a with
  | zero => exact hfg a
  | succ n ih => exact applyKernel_mono L hL _ _ ih a

theorem iterateKernel_const (L : A → A → ℝ) (t : ℝ) (n : ℕ) (a : A) :
    iterateKernel L n (fun _ => t) a = t * pathMass L n a := by
  induction n generalizing a with
  | zero => simp [iterateKernel,pathMass]
  | succ n ih =>
    simp only [iterateKernel,pathMass]
    rw [show iterateKernel L n (fun _ => t) = (fun a => t * pathMass L n a) from funext ih, applyKernel_smul]

def forkMass (L : A → A → ℝ) (j l r : ℕ) (a : A) : ℝ :=
  iterateKernel L j (fun x => pathMass L l x * pathMass L r x) a

theorem pathMass_nonneg (L : A → A → ℝ) (hL : ∀ a b, 0 ≤ L a b) :
    ∀ n a, 0 ≤ pathMass L n a := by
  intro n; induction n with
  | zero => simp [pathMass]
  | succ n ih =>
    intro a
    rw [pathMass,applyKernel]
    exact Finset.sum_nonneg fun b _ => mul_nonneg (hL a b) (ih b)

theorem forkMass_upper (L : A → A → ℝ) (hL : ∀ a b, 0 ≤ L a b)
    (h : A → ℝ) (r hmin hmax : ℝ)
    (hr : 0 ≤ r) (hminpos : 0 < hmin) (hmaxpos : 0 < hmax)
    (hlo : ∀ a, hmin ≤ h a) (hhi : ∀ a, h a ≤ hmax)
    (heig : ∀ a, applyKernel L h a = r * h a)
    (j l m : ℕ) (a : A) :
    forkMass L j l m a ≤ (hmax/hmin)^3 * r^(j+l+m) := by
  have hup (n : ℕ) (x : A) := (uniform_path_bounds L hL h r hmin hmax hr hminpos hmaxpos hlo hhi heig n x).2
  have hn : ∀ x, pathMass L l x * pathMass L m x ≤
      ((hmax/hmin)*r^l)*((hmax/hmin)*r^m) := by
    intro x
    exact mul_le_mul (hup l x) (hup m x) (pathMass_nonneg L hL m x)
      (mul_nonneg (div_nonneg hmaxpos.le hminpos.le) (pow_nonneg hr _))
  unfold forkMass
  calc
    _ ≤ iterateKernel L j (fun _ => ((hmax/hmin)*r^l)*((hmax/hmin)*r^m)) a :=
      iterateKernel_mono L hL _ _ hn j a
    _ = ((hmax/hmin)*r^l)*((hmax/hmin)*r^m) * pathMass L j a := iterateKernel_const _ _ _ _
    _ ≤ ((hmax/hmin)*r^l)*((hmax/hmin)*r^m) * ((hmax/hmin)*r^j) :=
      mul_le_mul_of_nonneg_left (hup j a) (by positivity)
    _ = _ := by rw [pow_add,pow_add]; ring


section Marks
variable (M K : ℕ)
abbrev ActiveMark := {s : Finset (Fin M) // K ≤ s.card}

def markProbability (q : ℝ) (s : Finset (Fin M)) : ℝ :=
  q ^ s.card * (1-q)^(M-s.card)

def compatibleMark (a b : ActiveMark M K) : Bool :=
  decide (K ≤ (a.1 ∩ b.1).card)

def multilayerKernel (q : ℝ) (a b : ActiveMark M K) : ℝ :=
  markKernel (fun b : ActiveMark M K => markProbability M q b.1)
    (compatibleMark M K) a b

theorem markProbability_pos (q : ℝ) (hq : 0 < q) (hq1 : q < 1)
    (s : Finset (Fin M)) : 0 < markProbability M q s := by
  unfold markProbability
  exact mul_pos (pow_pos hq _) (pow_pos (sub_pos.mpr hq1) _)

theorem compatibleMark_self (a : ActiveMark M K) : compatibleMark M K a a = true := by
  simp [compatibleMark,a.property]

theorem compatibleMark_symmetric (a b : ActiveMark M K) :
    compatibleMark M K a b = compatibleMark M K b a := by
  simp [compatibleMark,Finset.inter_comm]

theorem multilayerKernel_nonneg (q : ℝ) (hq : 0 < q) (hq1 : q < 1) :
    ∀ a b : ActiveMark M K, 0 ≤ multilayerKernel M K q a b :=
  markKernel_nonneg _ _ (fun b => (markProbability_pos M q hq hq1 b.1).le)

theorem multilayerKernel_detailed_balance (q : ℝ) (a b : ActiveMark M K) :
    markProbability M q a.1 * multilayerKernel M K q a b =
      markProbability M q b.1 * multilayerKernel M K q b a := by
  unfold multilayerKernel markKernel
  rw [compatibleMark_symmetric M K b a]
  split_ifs <;> ring

theorem multilayer_path_and_fork_bounds (q : ℝ) (hq : 0 < q) (hq1 : q < 1)
    (h : ActiveMark M K → ℝ) (r hmin hmax : ℝ)
    (hr : 0 ≤ r) (hminpos : 0 < hmin) (hmaxpos : 0 < hmax)
    (hlo : ∀ a, hmin ≤ h a) (hhi : ∀ a, h a ≤ hmax)
    (heig : ∀ a, applyKernel (multilayerKernel M K q) h a = r * h a)
    (n j l m : ℕ) (a : ActiveMark M K) :
    hmin/hmax*r^n ≤ pathMass (multilayerKernel M K q) n a ∧
    pathMass (multilayerKernel M K q) n a ≤ hmax/hmin*r^n ∧
    forkMass (multilayerKernel M K q) j l m a ≤ (hmax/hmin)^3 * r^(j+l+m) := by
  have hL := multilayerKernel_nonneg M K q hq hq1
  obtain ⟨hl,hu⟩ := uniform_path_bounds _ hL h r hmin hmax hr hminpos hmaxpos hlo hhi heig n a
  exact ⟨hl, hu, forkMass_upper _ hL h r hmin hmax hr hminpos hmaxpos hlo hhi heig j l m a⟩

end Marks
section FiniteCapacity
variable {Ω V : Type*} [Fintype Ω] [Fintype V] [DecidableEq V] [LinearOrder V]
variable (w : Ω → ℝ) (events : V → Ω → Bool)

def eventMass (v : V) : ℝ := ∑ ω, if events v ω then w ω else 0

noncomputable def hitMass : ℝ := by
  classical
  exact ∑ ω, if ∃ v, events v ω = true then w ω else 0

def firstHit (u : V) (ω : Ω) : Prop :=
  events u ω = true ∧ ∀ v, v < u → events v ω = false

noncomputable def firstMass (u : V) : ℝ := by
  classical
  exact ∑ ω, if firstHit events u ω then w ω else 0

noncomputable def jointFirstMass (u v : V) : ℝ := by
  classical
  exact ∑ ω, if firstHit events u ω ∧ events v ω = true then w ω else 0

theorem firstHit_unique {u v : V} {ω : Ω} (hu : firstHit events u ω)
    (hv : firstHit events v ω) : u = v := by
  rcases lt_trichotomy u v with h|h|h
  · have := hv.2 u h; simp_all [firstHit]
  · exact h
  · have := hu.2 v h; simp_all [firstHit]

theorem firstHit_exists {ω : Ω} (h : ∃ v, events v ω = true) :
    ∃ u, firstHit events u ω := by
  classical
  let S := Finset.univ.filter fun v => events v ω = true
  have hn : S.Nonempty := by
    obtain ⟨v,hv⟩ := h
    exact ⟨v, by simp [S,hv]⟩
  refine ⟨S.min' hn, ?_⟩
  have hm := S.min'_mem hn
  refine ⟨(Finset.mem_filter.mp hm).2, ?_⟩
  intro v hv
  by_contra! hh
  have hvt : events v ω = true := by simpa using hh
  exact (not_le_of_gt hv) (S.min'_le v (by simp [S,hvt]))

open Classical in
theorem first_partition_point (ω : Ω) :
    (∑ u, if firstHit events u ω then w ω else 0) =
      if ∃ v, events v ω = true then w ω else 0 := by
  classical
  split_ifs with h
  · obtain ⟨u,hu⟩ := firstHit_exists events h
    rw [Finset.sum_eq_single u]
    · simp [hu]
    · intro v _ hv
      have hn : ¬ firstHit events v ω := fun hh => hv (firstHit_unique events hh hu)
      simp [hn]
    · simp
  · apply Finset.sum_eq_zero
    intro v _
    have hn : ¬ firstHit events v ω := fun hh => h ⟨v,hh.1⟩
    simp [hn]

theorem firstMass_partition : ∑ u, firstMass w events u = hitMass w events := by
  classical
  unfold firstMass hitMass
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl (fun ω _ => first_partition_point w events ω)

theorem jointFirstMass_partition (v : V) : ∑ u, jointFirstMass w events u v = eventMass w events v := by
  classical
  unfold jointFirstMass eventMass
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro ω _
  by_cases hv : events v ω = true
  · have hh : ∃ v, events v ω = true := ⟨v,hv⟩
    simpa [hv,hh] using first_partition_point w events ω
  · simp [hv]

theorem firstMass_nonneg (hw : ∀ ω, 0 ≤ w ω) (u : V) :
    0 ≤ firstMass w events u := by
  classical
  unfold firstMass
  apply Finset.sum_nonneg; intro ω _; split <;> simp_all

theorem jointFirstMass_nonneg (hw : ∀ ω, 0 ≤ w ω) (u v : V) :
    0 ≤ jointFirstMass w events u v := by
  classical
  unfold jointFirstMass
  apply Finset.sum_nonneg; intro ω _; split <;> simp_all

def energy (K : V → V → ℝ) (eta : V → ℝ) : ℝ :=
  ∑ u, ∑ v, eta u * eta v * K u v

def orderedEnergy (K : V → V → ℝ) (eta : V → ℝ) : ℝ :=
  ∑ u, ∑ v, if u ≤ v then eta u * eta v * K u v else 0

theorem energy_le_twice_ordered (K : V → V → ℝ) (eta : V → ℝ)
    (hK : ∀ u v, 0 ≤ K u v) (hs : ∀ u v, K u v = K v u)
    (he : ∀ u, 0 ≤ eta u) : energy K eta ≤ 2 * orderedEnergy K eta := by
  have hswap : (∑ u, ∑ v, if v ≤ u then eta u * eta v * K u v else 0) =
      orderedEnergy K eta := by
    rw [Finset.sum_comm]
    unfold orderedEnergy
    apply Finset.sum_congr rfl; intro u _
    apply Finset.sum_congr rfl; intro v _
    rw [hs v u, mul_comm (eta v) (eta u)]
  have hh : energy K eta ≤ orderedEnergy K eta +
      ∑ u, ∑ v, if v ≤ u then eta u * eta v * K u v else 0 := by
    unfold energy orderedEnergy
    simp only [← Finset.sum_add_distrib]
    apply Finset.sum_le_sum; intro u _
    apply Finset.sum_le_sum; intro v _
    have hnon := mul_nonneg (mul_nonneg (he u) (he v)) (hK u v)
    rcases le_total u v with h|h
    · simp [h]; split <;> linarith
    · simp [h]; split <;> linarith
  rw [hswap] at hh
  linarith

theorem leftmost_capacity_upper (hw : ∀ ω, 0 ≤ w ω) (K : V → V → ℝ)
    (hK : ∀ u v, 0 ≤ K u v) (hs : ∀ u v, K u v = K v u)
    (c : ℝ) (hc : 0 < c)
    (hp : ∀ v, 0 < eventMass w events v)
    (hHit : 0 < hitMass w events)
    (fresh : ∀ u v, u ≤ v → c * firstMass w events u * K u v ≤
      jointFirstMass w events u v / eventMass w events v) :
    ∃ eta : V → ℝ, (∀ u, 0 ≤ eta u) ∧ (∑ u, eta u) = 1 ∧
      hitMass w events * c * energy K eta ≤ 2 := by
  let eta : V → ℝ := fun u => firstMass w events u / hitMass w events
  have hnon : ∀ u, 0 ≤ eta u := fun u => div_nonneg (firstMass_nonneg w events hw u) hHit.le
  have hsum : ∑ u, eta u = 1 := by
    simp only [eta, ← Finset.sum_div, firstMass_partition]
    exact div_self hHit.ne'
  have he : ∀ u, firstMass w events u = hitMass w events * eta u := by
    intro u; dsimp [eta]; field_simp
  have hweighted :
      hitMass w events * c * orderedEnergy K eta ≤
        ∑ u, ∑ v, eta v * (jointFirstMass w events u v / eventMass w events v) := by
    unfold orderedEnergy
    simp only [Finset.mul_sum]
    apply Finset.sum_le_sum; intro u _
    apply Finset.sum_le_sum; intro v _
    split_ifs with huv
    · have hf := fresh u v huv
      rw [he] at hf
      have hh := mul_le_mul_of_nonneg_left hf (hnon v)
      calc
        _ = eta v * (c * (hitMass w events * eta u) * K u v) := by ring
        _ ≤ _ := hh
    · simp
      exact mul_nonneg (hnon v) (div_nonneg (jointFirstMass_nonneg w events hw u v) (hp v).le)
  have hright : (∑ u, ∑ v, eta v * (jointFirstMass w events u v / eventMass w events v)) = 1 := by
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum, ← Finset.sum_div, jointFirstMass_partition]
    simp [fun v => (hp v).ne', hsum]
  refine ⟨eta,hnon,hsum,?_⟩
  have htri := mul_le_mul_of_nonneg_left (energy_le_twice_ordered K eta hK hs hnon)
    (mul_nonneg hHit.le hc.le)
  rw [hright] at hweighted
  linarith


noncomputable def pairMass (u v : V) : ℝ := by
  classical
  exact ∑ ω, if events u ω = true ∧ events v ω = true then w ω else 0

noncomputable def score (eta : V → ℝ) (p : V → ℝ) (ω : Ω) : ℝ :=
  ∑ v, if events v ω then eta v / p v else 0

theorem score_mean (eta : V → ℝ) (hp : ∀ v, 0 < eventMass w events v)
    (hsum : ∑ v, eta v = 1) :
    (∑ ω, w ω * score events eta (eventMass w events) ω) = 1 := by
  classical
  unfold score
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  calc
    _ = ∑ v, (eta v / eventMass w events v) * eventMass w events v := by
      apply Finset.sum_congr rfl; intro v _
      unfold eventMass
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl; intro ω _
      split_ifs <;> ring
    _ = _ := by
      simp only [div_mul_cancel₀ _ (hp _).ne', hsum]

theorem score_second (eta : V → ℝ) :
    (∑ ω, w ω * (score events eta (eventMass w events) ω)^2) =
      ∑ u, ∑ v, eta u / eventMass w events u * (eta v / eventMass w events v) *
        pairMass w events u v := by
  classical
  unfold score
  simp only [pow_two, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro u _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro v _
  unfold pairMass
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl; intro ω _
  split_ifs <;> simp_all <;> ring

theorem finite_hit_score_inequality (hw : ∀ ω, 0 ≤ w ω)
    (eta : V → ℝ) (hp : ∀ v, 0 < eventMass w events v)
    (hsum : ∑ v, eta v = 1) (hHit : 0 < hitMass w events) :
    1 ≤ hitMass w events *
      (∑ ω, w ω * (score events eta (eventMass w events) ω)^2) := by
  classical
  let z := score events eta (eventMass w events)
  let H := hitMass w events
  let b : Ω → ℝ := fun ω => if ∃ v, events v ω = true then 1 else 0
  have hz (ω : Ω) : b ω * z ω = z ω := by
    dsimp [b]
    split_ifs with h
    · ring
    · have hp0 : ∀ v, events v ω = false := by
        intro v
        by_contra! hv
        exact h ⟨v,by simpa using hv⟩
      simp [z,score,hp0]
  have hb : ∑ ω, w ω * (b ω)^2 = H := by
    unfold H hitMass
    apply Finset.sum_congr rfl; intro ω _
    dsimp [b]; split_ifs <;> ring
  have hmean := score_mean w events eta hp hsum
  change (∑ ω, w ω * z ω) = 1 at hmean
  have hsq : 0 ≤ ∑ ω, w ω * (H * z ω - b ω)^2 :=
    Finset.sum_nonneg fun ω _ => mul_nonneg (hw ω) (sq_nonneg _)
  have hident : (∑ ω, w ω * (H * z ω - b ω)^2) =
      H^2 * (∑ ω, w ω * (z ω)^2) - 2*H*(∑ ω, w ω * z ω) +
        (∑ ω, w ω * (b ω)^2) := by
    simp only [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl; intro ω _
    have hc := congrArg (fun t : ℝ => (2 * H * w ω) * t) (hz ω)
    dsimp at hc
    linarith [calc
      w ω * (H * z ω - b ω)^2 =
        H^2*(w ω*z ω^2) - (2*H*w ω)*(b ω*z ω) + w ω*b ω^2 := by ring]
  rw [hident, hmean, hb] at hsq
  change 1 ≤ H * _
  have hh : 0 ≤ H * (H*(∑ ω, w ω * (z ω)^2)-1) := by nlinarith only [hsq]
  exact sub_nonneg.mp (nonneg_of_mul_nonneg_right hh hHit)

theorem finite_hit_lower (hw : ∀ ω, 0 ≤ w ω) (K : V → V → ℝ)
    (eta : V → ℝ) (he : ∀ u, 0 ≤ eta u) (hsum : ∑ v, eta v = 1)
    (hp : ∀ v, 0 < eventMass w events v)
    (hHit : 0 < hitMass w events) (C : ℝ)
    (hpair : ∀ u v, pairMass w events u v / (eventMass w events u * eventMass w events v) ≤ C * K u v) :
    1 ≤ hitMass w events * C * energy K eta := by
  have hm := finite_hit_score_inequality w events hw eta hp hsum hHit
  rw [score_second] at hm
  have hbound :
      (∑ u, ∑ v, eta u / eventMass w events u * (eta v / eventMass w events v) *
          pairMass w events u v) ≤ C * energy K eta := by
    unfold energy
    simp only [Finset.mul_sum]
    apply Finset.sum_le_sum; intro u _
    apply Finset.sum_le_sum; intro v _
    have hh := mul_le_mul_of_nonneg_left (hpair u v) (mul_nonneg (he u) (he v))
    calc
      _ = (eta u * eta v) * (pairMass w events u v /
            (eventMass w events u * eventMass w events v)) := by ring
      _ ≤ _ := by linarith
  calc
    1 ≤ _ := hm
    _ ≤ _ := by
      rw [mul_assoc]
      exact mul_le_mul_of_nonneg_left hbound hHit.le


theorem finite_capacity_comparison {Ω' : Type*} [Fintype Ω']
    (w' : Ω' → ℝ) (events' : V → Ω' → Bool)
    (hw : ∀ ω, 0 ≤ w ω) (hw' : ∀ ω, 0 ≤ w' ω)
    (K : V → V → ℝ) (hK : ∀ u v, 0 ≤ K u v) (hs : ∀ u v, K u v = K v u)
    (c C : ℝ) (hc : 0 < c) (hC : 0 ≤ C)
    (hp : ∀ v, 0 < eventMass w events v)
    (hp' : ∀ v, 0 < eventMass w' events' v)
    (hHit : 0 < hitMass w events) (hHit' : 0 < hitMass w' events')
    (fresh : ∀ u v, u ≤ v → c * firstMass w events u * K u v ≤
      jointFirstMass w events u v / eventMass w events v)
    (pair' : ∀ u v, pairMass w' events' u v /
      (eventMass w' events' u * eventMass w' events' v) ≤ C * K u v) :
    hitMass w events * c ≤ 2 * hitMass w' events' * C := by
  obtain ⟨eta,he,hsum,hupper⟩ := leftmost_capacity_upper w events hw K hK hs c hc hp hHit fresh
  have hlower := finite_hit_lower w' events' hw' K eta he hsum hp' hHit' C pair'
  have hm := mul_nonneg hHit.le hc.le
  have hm' := mul_nonneg hHit'.le hC
  calc
    _ = (hitMass w events * c) * 1 := by ring
    _ ≤ (hitMass w events * c) * (hitMass w' events' * C * energy K eta) :=
      mul_le_mul_of_nonneg_left hlower hm
    _ = (hitMass w' events' * C) * (hitMass w events * c * energy K eta) := by ring
    _ ≤ (hitMass w' events' * C) * 2 := mul_le_mul_of_nonneg_left hupper hm'
    _ = _ := by ring

end FiniteCapacity
end PerronCapacity

#print axioms PerronCapacity.applyKernel
#print axioms PerronCapacity.pathMass
#print axioms PerronCapacity.markKernel
#print axioms PerronCapacity.markKernel_nonneg
#print axioms PerronCapacity.applyKernel_mono
#print axioms PerronCapacity.applyKernel_smul
#print axioms PerronCapacity.eigen_path_bounds
#print axioms PerronCapacity.uniform_path_bounds
#print axioms PerronCapacity.assignmentWeight
#print axioms PerronCapacity.pathMass_eq_assignment_sum
#print axioms PerronCapacity.iterateKernel
#print axioms PerronCapacity.iterateKernel_mono
#print axioms PerronCapacity.iterateKernel_const
#print axioms PerronCapacity.forkMass
#print axioms PerronCapacity.pathMass_nonneg
#print axioms PerronCapacity.forkMass_upper
#print axioms PerronCapacity.ActiveMark
#print axioms PerronCapacity.markProbability
#print axioms PerronCapacity.compatibleMark
#print axioms PerronCapacity.multilayerKernel
#print axioms PerronCapacity.markProbability_pos
#print axioms PerronCapacity.compatibleMark_self
#print axioms PerronCapacity.compatibleMark_symmetric
#print axioms PerronCapacity.multilayerKernel_nonneg
#print axioms PerronCapacity.multilayerKernel_detailed_balance
#print axioms PerronCapacity.multilayer_path_and_fork_bounds
#print axioms PerronCapacity.eventMass
#print axioms PerronCapacity.hitMass
#print axioms PerronCapacity.firstHit
#print axioms PerronCapacity.firstMass
#print axioms PerronCapacity.jointFirstMass
#print axioms PerronCapacity.firstHit_unique
#print axioms PerronCapacity.firstHit_exists
#print axioms PerronCapacity.first_partition_point
#print axioms PerronCapacity.firstMass_partition
#print axioms PerronCapacity.jointFirstMass_partition
#print axioms PerronCapacity.firstMass_nonneg
#print axioms PerronCapacity.jointFirstMass_nonneg
#print axioms PerronCapacity.energy
#print axioms PerronCapacity.orderedEnergy
#print axioms PerronCapacity.energy_le_twice_ordered
#print axioms PerronCapacity.leftmost_capacity_upper
#print axioms PerronCapacity.pairMass
#print axioms PerronCapacity.score
#print axioms PerronCapacity.score_mean
#print axioms PerronCapacity.score_second
#print axioms PerronCapacity.finite_hit_score_inequality
#print axioms PerronCapacity.finite_hit_lower
#print axioms PerronCapacity.finite_capacity_comparison
