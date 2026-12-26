import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Local rigidity of a finite-dimensional shift block. All the estimates are
pointwise. In particular G acts on the ambient space, without invariance
of the block under G. No bounds on projections onto blocks are needed.
-/

namespace LocalRigidity

open Module

section Rank

variable {E V : Type} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup V] [NormedSpace ℂ V]

/-- A bound on the inverse of a shifted nilpotent on any vector killed by N^r. -/
theorem inverseFactor (N : End ℂ E) (a : ℂ) (B ρ : ℝ)
    (hB : 0 ≤ B) (hρ : 0 < ρ) (hρ1 : ρ ≤ 1)
    (ha : ρ ≤ ‖a‖) (hN : ∀ y, ‖N y‖ ≤ B * ‖y‖)
    (r : ℕ) (x : E) (hz : (N ^ r) x = 0) :
    ‖x‖ ≤ ((1 + B) / ρ) ^ r * ‖a • x + N x‖ := by
  induction r generalizing x with
  | zero =>
    have hx : x = 0 := by simpa using hz
    simp [hx]
  | succ r ih =>
    let A := (1 + B) / ρ
    have hA : 1 ≤ A := (one_le_div hρ).mpr (by linarith)
    have hAr : 1 ≤ A ^ r := one_le_pow₀ hA
    have hNpow : (N ^ r) (N x) = 0 := by
      rw [pow_succ, mul_apply_eq_comp] at hz
      exact hz
    have hNx : ‖N x‖ ≤ A ^ r * (B * ‖a • x + N x‖) := by
      apply le_trans (ih (N x) hNpow)
      apply mul_le_mul_of_nonneg_left _ (by linarith : 0 ≤ A ^ r)
      simpa only [map_add, map_smul] using hN (a • x + N x)
    apply le_of_mul_le_mul_left _ hρ
    calc
      ρ * ‖x‖ ≤ ‖a‖ * ‖x‖ := mul_le_mul_of_nonneg_right ha (norm_nonneg _)
      _ = ‖a • x‖ := (norm_smul _ _).symm
      _ ≤ ‖a • x + N x‖ + ‖N x‖ := by
        simpa using norm_sub_le (a • x + N x) (N x)
      _ ≤ A ^ r * ‖a • x + N x‖ + A ^ r * (B * ‖a • x + N x‖) :=
        add_le_add (le_mul_of_one_le_left (norm_nonneg _) hAr) hNx
      _ = ρ * (((1+B)/ρ)^(r+1) * ‖a • x + N x‖) := by
        change _ = ρ * (A^(r+1) * _)
        have h : ρ * A = 1 + B := mul_div_cancel₀ _ hρ.ne'
        rw [pow_succ]
        calc
          _ = (ρ * A) * A^r * ‖a • x + N x‖ := by rw [h]; ring
          _ = _ := by ring

/-- Multiply pointwise lower bounds in the specified order. -/
theorem inverseProduct (f : List (End ℂ E)) (c : ℝ) (hc : 0 ≤ c)
    (h : ∀ A ∈ f, ∀ x, ‖x‖ ≤ c * ‖A x‖) (x : E) :
    ‖x‖ ≤ c ^ f.length * ‖f.prod x‖ := by
  induction f with
  | nil => simp
  | cons A l ih =>
    rw [List.prod_cons, List.length_cons, pow_succ, mul_apply_eq_comp, mul_assoc]
    exact le_trans (ih (fun B hB => h B (List.mem_cons_of_mem _ hB)))
      (mul_le_mul_of_nonneg_left (h A (by simp) _) (pow_nonneg hc _))

/-- The comparison operator factors through one scalar for each local site.
The inclusion J is isometric and G is an ambient map. -/
theorem dimensionBound {S : Type} [Fintype S]
    (J : E →ₗ[ℂ] V) (G : End ℂ V) (Q : End ℂ E)
    (L : E →ₗ[ℂ] (S → ℂ)) (W : (S → ℂ) →ₗ[ℂ] V)
    (g q ε : ℝ) (hg : 0 ≤ g) (hq : 0 ≤ q)
    (hJ : ∀ x, ‖J x‖ = ‖x‖)
    (hG : ∀ y, ‖y‖ ≤ g * ‖G y‖)
    (hQ : ∀ x, ‖x‖ ≤ q * ‖Q x‖)
    (hclose : ∀ x, ‖G (J (Q x)) - W (L x)‖ ≤ ε * ‖x‖)
    (hsmall : q * g * ε < 1) :
    Function.Injective L ∧ finrank ℂ E ≤ Fintype.card S := by
  have hinj : Function.Injective L := by
    apply LinearMap.ker_eq_bot.mp
    apply LinearMap.ker_eq_bot'.mpr
    intro x hx
    have ht := hclose x
    rw [hx, map_zero, sub_zero] at ht
    have hl := hG (J (Q x))
    rw [hJ] at hl
    by_contra hn
    have hpos : 0 < ‖x‖ := norm_pos_iff.mpr hn
    apply (lt_irrefl ‖x‖)
    calc
      ‖x‖ ≤ q * ‖Q x‖ := hQ x
      _ ≤ q * (g * (ε * ‖x‖)) := mul_le_mul_of_nonneg_left
        (le_trans hl (mul_le_mul_of_nonneg_left ht hg)) hq
      _ = (q*g*ε) * ‖x‖ := by ring
      _ < ‖x‖ := by simpa using mul_lt_mul_of_pos_right hsmall hpos
  exact ⟨hinj, (LinearMap.finrank_le_finrank_of_injective hinj).trans_eq
    (Module.finrank_pi ℂ)⟩

end Rank

section Mixed

variable {E : Type} [AddCommGroup E] [Module ℂ E] [FiniteDimensional ℂ E]

/-- A commuting nilpotent strictly lowers a nonzero invariant image. -/
theorem rankDrop (N P : End ℂ E) (hn : IsNilpotent N) (hp : P ≠ 0)
    (hc : Commute N P) : finrank ℂ (N * P).range < finrank ℂ P.range := by
  apply Submodule.finrank_lt_finrank_of_lt
  apply lt_of_le_of_ne
  · rw [hc.eq]
    exact LinearMap.range_comp_le_range N P
  intro he
  have hr (M : End ℂ E) : (N * M).range = M.range.map N := LinearMap.range_comp M N
  have hall (r : ℕ) : (N ^ r * P).range = P.range := by
    induction r with
    | zero => simp
    | succ n ih => rw [pow_succ', mul_assoc, hr, ih, ← hr, he]
  obtain ⟨r, hr0⟩ := hn
  apply hp
  apply LinearMap.range_eq_bot.mp
  rw [← hall r, hr0, zero_mul]
  exact LinearMap.range_eq_bot.mpr rfl

/-- Any mixed product of length at least the block dimension vanishes.
No triangularization or common basis is an assumption. -/
theorem mixedVanishing {ι : Type} (N : ι → End ℂ E)
    (hn : ∀ i, IsNilpotent (N i)) (hc : ∀ i j, Commute (N i) (N j))
    (l : List ι) (hl : finrank ℂ E ≤ l.length) :
    (l.map N).prod = 0 := by
  have bound (s : List ι) (hs : (s.map N).prod ≠ 0) :
      finrank ℂ (s.map N).prod.range + s.length ≤ finrank ℂ E := by
    induction s with
    | nil => exact Submodule.finrank_le _
    | cons i s ih =>
      rw [List.map_cons, List.prod_cons] at hs ⊢
      have hp : (s.map N).prod ≠ 0 := fun h => hs (by rw [h, mul_zero])
      have hcomm : Commute (N i) (s.map N).prod := by
        refine Commute.list_prod_right _ _ ?_
        intro x hx
        obtain ⟨j, _, rfl⟩ := List.mem_map.mp hx
        exact hc i j
      have hdrop := rankDrop _ _ (hn i) hp hcomm
      have hprev := ih hp
      rw [List.length_cons]
      omega
  by_contra hnz
  have hbound := bound l hnz
  have hpos : 0 < finrank ℂ (l.map N).prod.range := by
    have hne : (l.map N).prod.range ≠ ⊥ := mt LinearMap.range_eq_bot.mp hnz
    simpa only [finrank_bot] using
      (Submodule.finrank_lt_finrank_of_lt (bot_lt_iff_ne_bot.mpr hne))
  omega

end Mixed

section Arithmetic

/-- The cleared product of all nonzero eigenvalues is Gaussian integral.
Each index in s represents one occurrence including multiplicity. -/
theorem arithmeticGap {ι : Type} (s : Finset ι) (z : ι → ℂ)
    (D B : ℝ) (d : ℕ) (hd : s.card ≤ d) (hD : 0 < D) (hB : 1 ≤ B)
    (hnz : ∀ j ∈ s, z j ≠ 0) (hub : ∀ j ∈ s, ‖z j‖ ≤ B)
    (hint : ∃ a b : ℤ, (D • ∏ i ∈ s, z i).re = a ∧ (D • ∏ i ∈ s, z i).im = b)
    (i : ι) (hi : i ∈ s) : 1 / (D * B ^ (d - 1)) ≤ ‖z i‖ := by
  classical
  let u : ℂ := D • ∏ j ∈ s, z j
  have hu : u ≠ 0 := smul_ne_zero hD.ne' (Finset.prod_ne_zero_iff.mpr hnz)
  have hone : 1 ≤ ‖u‖ := by
    obtain ⟨a, b, ha, hb⟩ := hint
    change u.re = _ at ha
    change u.im = _ at hb
    by_cases hn : a = 0
    · have hnb : b ≠ 0 := by
        intro hzero
        exact hu (Complex.ext (by simp [ha, hn]) (by simp [hb, hzero]))
      apply le_trans _ (Complex.abs_im_le_norm u)
      rw [hb]
      exact_mod_cast Int.one_le_abs hnb
    · apply le_trans _ (Complex.abs_re_le_norm u)
      rw [ha]
      exact_mod_cast Int.one_le_abs hn
  have hprod : ∏ j ∈ s.erase i, ‖z j‖ ≤ B ^ (d - 1) := by
    calc
      _ ≤ ∏ _j ∈ s.erase i, B := Finset.prod_le_prod₀
        (fun _ _ => norm_nonneg _) (fun _ hj => hub _ (Finset.mem_of_mem_erase hj))
      _ ≤ _ := by
        rw [Finset.prod_const, Finset.card_erase_of_mem hi]
        exact pow_le_pow_right₀ hB (Nat.sub_le_sub_right hd 1)
  have hBpos : 0 < B := by linarith
  apply (div_le_iff₀ (by positivity : 0 < D * B ^ (d - 1))).mpr
  apply le_trans hone
  unfold u
  rw [norm_smul, Real.norm_of_nonneg hD.le, norm_prod,
    ← Finset.mul_prod_erase s (fun j => ‖z j‖) hi, mul_left_comm]
  exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hprod hD.le) (norm_nonneg _)

/-- A coordinate near a unit coordinate lies exactly on the unit circle
if it satisfies the separated squared-modulus alternative. -/
theorem circleOfGap (x w : ℂ) (ρ gap : ℝ) (hρ : ρ ≤ 1) (hsmall : 3*ρ < gap)
    (hx : ‖x‖ = 1) (hnear : ‖w - x‖ < ρ)
    (hgap : ‖w‖ ≠ 1 → gap ≤ |‖w‖ ^ 2 - 1|) :
    ‖w‖ = 1 := by
  have h := lt_of_le_of_lt (abs_norm_sub_norm_le w x) hnear
  rw [hx] at h
  have hw : ‖w‖ + 1 ≤ 3 := by linarith [(abs_lt.mp h).2]
  by_contra hn
  apply (not_lt_of_ge (hgap hn))
  calc
    |‖w‖ ^ 2 - 1| = |‖w‖ - 1| * (‖w‖ + 1) := by
      rw [show ‖w‖ ^ 2 - 1 = (‖w‖ - 1) * (‖w‖ + 1) by ring,
          abs_mul, abs_of_nonneg (by positivity : 0 ≤ ‖w‖ + 1)]
    _ ≤ ρ * 3 := mul_le_mul h.le hw (by positivity) ((abs_nonneg _).trans h.le)
    _ < gap := by linarith

end Arithmetic

/-- Distinct separated joint points have disjoint assignments. Summing
their local dimension bounds charges each true site at most once. -/
theorem chartCount {ι S W : Type} (w : W → ι → ℂ) (X : S → ι → ℂ)
    (chart : Finset W) (sites : Finset S) (near : W → Finset S) (d : W → ℕ)
    (ρ gap : ℝ) (hgap : 2 * ρ < gap)
    (hsep : ∀ a ∈ chart, ∀ b ∈ chart, a ≠ b → ∃ j, gap ≤ ‖w a j - w b j‖)
    (hnear : ∀ a ∈ chart, ∀ t ∈ near a, ∀ j, ‖w a j - X t j‖ < ρ)
    (hsub : ∀ a ∈ chart, near a ⊆ sites)
    (hd : ∀ a ∈ chart, d a ≤ (near a).card) :
    (∑ a ∈ chart, d a) ≤ sites.card := by
  classical
  have hdisj : (chart : Set W).PairwiseDisjoint near := by
    intro a ha b hb hab
    apply Finset.disjoint_left.mpr
    intro t hta htb
    obtain ⟨j, hj⟩ := hsep a ha b hb hab
    have h1 := hnear a ha t hta j
    have h2 := hnear b hb t htb j
    have ht := dist_triangle (w a j) (X t j) (w b j)
    rw [dist_comm (X t j), dist_eq_norm, dist_eq_norm, dist_eq_norm] at ht
    linarith
  apply le_trans (Finset.sum_le_sum hd)
  rw [← Finset.card_biUnion hdisj]
  apply Finset.card_le_card
  intro t ht
  obtain ⟨a, ha, hta⟩ := Finset.mem_biUnion.mp ht
  exact hsub a ha hta

section Block

variable {E V : Type} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup V] [NormedSpace ℂ V]
  [FiniteDimensional ℂ E] [Nontrivial E] {ι : Type}

noncomputable def factor (N : ι → End ℂ E) (w : ι → ℂ) (a : ι × ℂ) : End ℂ E :=
  (w a.1 - a.2) • (1 : End ℂ E) + N a.1

/-- Assemble the far-site inverse estimate, rank comparison, torus test
and mixed-nilpotence bound. S indexes exactly the assigned true sites.
Each entry of far gives a chosen coordinate and the excluded site's value
in that coordinate. L, W give the comparison factorization on the block. -/
theorem blockRigidity {S : Type} [Fintype S] (X : S → ι → ℂ) (w : ι → ℂ)
    (N : ι → End ℂ E) (R : ℕ) (far : List (ι × ℂ))
    (J : E →ₗ[ℂ] V) (G : End ℂ V)
    (L : E →ₗ[ℂ] (S → ℂ)) (W : (S → ℂ) →ₗ[ℂ] V)
    (ρ B g ε gap : ℝ) (hρ : 0 < ρ) (hρ1 : ρ ≤ 1) (hB : 0 ≤ B) (hg : 0 ≤ g)
    (htrue : ∀ t j, ‖X t j‖ = 1)
    (hnear : ∀ t j, ‖w j - X t j‖ < ρ)
    (hfar : ∀ a ∈ far, ρ ≤ ‖w a.1 - a.2‖)
    (hsep : ∀ j, ‖w j‖ ≠ 1 → gap ≤ |‖w j‖ ^ 2 - 1|) (hgap : 3 * ρ < gap)
    (hN : ∀ j x, ‖N j x‖ ≤ B * ‖x‖)
    (hnil : ∀ j, N j ^ R = 0) (hcomm : ∀ i j, Commute (N i) (N j))
    (hJ : ∀ x, ‖J x‖ = ‖x‖) (hG : ∀ y, ‖y‖ ≤ g * ‖G y‖)
    (hclose : ∀ x, ‖G (J ((far.map (factor N w)).prod x)) - W (L x)‖ ≤ ε * ‖x‖)
    (hsmall : (((1 + B) / ρ) ^ R) ^ far.length * g * ε < 1) :
    finrank ℂ E ≤ Fintype.card S ∧ Nonempty S ∧
      (∀ j, ‖w j‖ = 1) ∧
      (∀ l : List ι, finrank ℂ E ≤ l.length → (l.map N).prod = 0) := by
  let c := ((1+B)/ρ)^R
  have hc : 0 ≤ c := by unfold c; positivity
  have each : ∀ A ∈ far.map (factor N w), ∀ x, ‖x‖ ≤ c * ‖A x‖ := by
    intro A hA x
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hA
    simpa [factor, c] using inverseFactor (N a.1) (w a.1 - a.2) B ρ hB hρ hρ1
      (hfar a ha) (hN a.1) R x (by rw [hnil, LinearMap.zero_apply])
  have inv := inverseProduct _ c hc each
  rw [List.length_map] at inv
  have hd := (dimensionBound J G _ L W g _ ε hg (pow_nonneg hc _) hJ hG inv
    hclose hsmall).2
  have hs : Nonempty S := Fintype.card_pos_iff.mp
    (lt_of_lt_of_le (Module.finrank_pos_iff.mpr inferInstance) hd)
  refine ⟨hd, hs, ?_, mixedVanishing N (fun i => ⟨R, hnil i⟩) hcomm⟩
  obtain ⟨t⟩ := hs
  exact fun j => circleOfGap (X t j) (w j) ρ gap hρ1 hgap
    (htrue t j) (hnear t j) (hsep j)

end Block

end LocalRigidity

#print axioms LocalRigidity.inverseFactor
#print axioms LocalRigidity.inverseProduct
#print axioms LocalRigidity.dimensionBound
#print axioms LocalRigidity.rankDrop
#print axioms LocalRigidity.mixedVanishing
#print axioms LocalRigidity.arithmeticGap
#print axioms LocalRigidity.circleOfGap
#print axioms LocalRigidity.chartCount
#print axioms LocalRigidity.blockRigidity
