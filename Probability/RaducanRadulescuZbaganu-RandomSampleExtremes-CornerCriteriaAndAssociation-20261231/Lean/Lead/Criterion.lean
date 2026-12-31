import Lead.RealBounds
namespace Lead
open MeasureTheory Set
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {Ω J : Type*} [MeasurableSpace Ω] [Fintype J]

noncomputable def leaderProb (μ : Measure Ω) (z : Ω → J → ℝ) (n : ℕ) : ℝ := (iid (I:=Fin n) μ).real (leader z)

def leaderProperty (μ : Measure Ω) (z : Ω → J → ℝ) : Prop := ∃ ε>0, ∃ N : ℕ, ∀ n≥N, ε≤leaderProb μ z n

def cornerProperty (μ : Measure Ω) (z : Ω → J → ℝ) (u : ℝ → J → ℝ) : Prop :=
  ∃ c>0, ∃ δ>0, ∀ t, 0<t → t<δ → c*t≤μ.real (upper z (u t))

-- The atom-safe quantile inequalities plus monotone corner nesting are the only quantile facts used.
def upperQuantile (μ : Measure Ω) (z : Ω → J → ℝ) (u : ℝ → J → ℝ) : Prop :=
    (∀ t, 0<t → t<1/2 → ∀ j, μ.real {x | z x j < u t j} ≤ 1-t) ∧
    (∀ t, 0<t → t<1/2 → ∀ j, μ.real {x | u t j < z x j} ≤ t) ∧
    (∀ s t, 0<s → s≤t → t<1/2 → μ.real (upper z (u s))≤μ.real (upper z (u t)))

theorem exp_small_constant (d ε : ℝ) (hd : 0≤d) (hε : 0<ε) : ∃ C>0, d*Real.exp (-C) < ε/2 := by
  let C := 2*d/ε+1
  have hc : 0<C := by dsimp [C]; positivity
  refine ⟨C,hc,?_⟩
  have he : 1+C ≤ Real.exp C := by linarith [Real.add_one_le_exp C]
  have h1 : 0<1+C := by linarith
  have H : Real.exp (-C) ≤ (1+C)⁻¹ := by rw [Real.exp_neg]; exact (inv_le_inv₀ (Real.exp_pos _) h1).mpr he
  calc
    _ ≤ d*(1+C)⁻¹ := mul_le_mul_of_nonneg_left H hd
    _ < ε/2 := by rw [← div_eq_mul_inv]; apply (div_lt_iff₀ h1).mpr; dsimp [C]; field_simp; nlinarith

theorem leader_to_corner (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (u : ℝ → J → ℝ)
    (hq : upperQuantile μ z u) (hL : leaderProperty μ z) : cornerProperty μ z u := by
  obtain ⟨ε,hε,N,hN⟩ := hL
  obtain ⟨C,hC,hsmall⟩ := exp_small_constant (Fintype.card J) ε (by positivity) hε
  obtain ⟨M,hM⟩ := exists_nat_gt (2*C+1)
  let K := max M N
  have hK : (2*C+1 : ℝ)<K := lt_of_lt_of_le hM (by exact_mod_cast le_max_left M N)
  have HB (n : ℕ) (hn : K≤n) : ε/2 ≤ (n:ℝ)*μ.real (upper z (u (C/n))) := by
    have hn' : (2*C+1 : ℝ)<n := lt_of_lt_of_le hK (by exact_mod_cast hn)
    have hn0 : 0<(n:ℝ) := by linarith
    have htn : 0<C/(n:ℝ) := div_pos hC hn0
    have ht2 : C/(n:ℝ)<1/2 := (div_lt_iff₀ hn0).mpr (by linarith)
    have H := upper_real (I:=Fin n) μ z (u (C/n)) (C/n) htn.le (by linarith) (hq.1 _ htn ht2)
    simp only [Fintype.card_fin] at H
    have Hb : (Fintype.card J : ℝ)*(1-C/n)^n ≤ (Fintype.card J : ℝ)*Real.exp (-C) :=
      mul_le_mul_of_nonneg_left (Real.one_sub_div_pow_le_exp_neg (by linarith)) (by positivity)
    have Ha := hN n (le_trans (le_max_right M N) hn)
    change ε ≤ (iid (I:=Fin n) μ).real (leader z) at Ha
    linarith
  let δ := min (1/2) (C/(K+1))
  have hδ : 0<δ := by dsimp [δ]; positivity
  refine ⟨ε/(4*C),by positivity,δ,hδ,?_⟩
  intro t ht htt
  have ht2 : t<1/2 := lt_of_lt_of_le htt (min_le_left _ _)
  have htK : t<C/(K+1) := lt_of_lt_of_le htt (min_le_right _ _)
  let n := ⌈C/t⌉₊
  have hn : K≤n := by
    have hh : (K:ℝ)+1<C/t := (lt_div_iff₀ ht).mpr (by
      have ht' := (lt_div_iff₀ (show 0<(K:ℝ)+1 by positivity)).mp htK
      nlinarith)
    have hn' := Nat.le_ceil (C/t)
    exact_mod_cast (show (K:ℝ)≤n by linarith)
  have hn0 : 0<(n:ℝ) := by
    have hn' : (K:ℝ)≤n := by exact_mod_cast hn
    linarith
  have hct : C/t≤n := Nat.le_ceil _
  have hsmallt : C/(n:ℝ) ≤ t := (div_le_iff₀ hn0).mpr (by
    have := (div_le_iff₀ ht).mp hct; nlinarith)
  have htn := div_pos hC hn0
  have hm := hq.2.2 _ _ htn hsmallt ht2
  have hnupper : (n:ℝ)≤2*C/t := by
    have hh := Nat.ceil_lt_add_one (show 0≤C/t by positivity)
    have h1 : 1≤C/t := by
      apply (le_div_iff₀ ht).mpr
      have hK1 : (1:ℝ)≤K+1 := by
        have hK0 : (0:ℝ)≤K := by positivity
        linarith
      have htk := (lt_div_iff₀ (show 0<(K:ℝ)+1 by positivity)).mp htK
      exact le_trans (mul_le_mul_of_nonneg_right hK1 ht.le) (by simpa [mul_comm] using htk.le)
    change (n:ℝ)<C/t+1 at hh
    rw [mul_div_assoc]
    linarith
  have H := HB n hn
  have H1 : ε/2 ≤ (n:ℝ)*μ.real (upper z (u t)) := le_trans H (mul_le_mul_of_nonneg_left hm hn0.le)
  have H2 : ε/2 ≤ (2*C/t)*μ.real (upper z (u t)) := le_trans H1 (mul_le_mul_of_nonneg_right hnupper (by positivity))
  rw [div_mul_eq_mul_div]
  apply (div_le_iff₀ (show 0<4*C by positivity)).mpr
  have H3 := (le_div_iff₀ ht).mp (show ε/2 ≤ (2*C*μ.real (upper z (u t)))/t by simpa [div_mul_eq_mul_div] using H2)
  nlinarith

theorem corner_to_leader (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (u : ℝ → J → ℝ)
    (hz : ∀ j, Measurable (fun x => z x j)) (hq : upperQuantile μ z u) (hC : cornerProperty μ z u) : leaderProperty μ z := by
  obtain ⟨c,hc,δ,hδ,h⟩ := hC
  let D := (Fintype.card J : ℝ)+c
  have hD : 0≤D := by dsimp [D]; positivity
  refine ⟨c*Real.exp (-2*D),by positivity,?_⟩
  obtain ⟨N,hN⟩ := exists_nat_gt (max 2 (max (1/δ) (2*D)))
  refine ⟨N,fun n hn => ?_⟩
  have hn' : max 2 (max (1/δ) (2*D)) < (n:ℝ) := lt_of_lt_of_le hN (by exact_mod_cast hn)
  have hn0 : 0<(n:ℝ) := by linarith [lt_of_le_of_lt (le_max_left 2 (max (1/δ) (2*D))) hn']
  have hn2 : (2:ℝ)<n := lt_of_le_of_lt (le_max_left _ _) hn'
  have hδn : 1/δ<(n:ℝ) := lt_of_le_of_lt (le_trans (le_max_left _ _) (le_max_right _ _)) hn'
  have hDn : 2*D≤(n:ℝ) := le_of_lt (lt_of_le_of_lt (le_trans (le_max_right _ _) (le_max_right _ _)) hn')
  have ht : 0<1/(n:ℝ) := by positivity
  have ht2 : 1/(n:ℝ)<1/2 := (div_lt_iff₀ hn0).mpr (by linarith)
  have htδ : 1/(n:ℝ)<δ := (div_lt_iff₀ hn0).mpr (by have := (div_lt_iff₀ hδ).mp hδn; nlinarith)
  have hcn : c/(n:ℝ)≤μ.real (upper z (u (1/n))) := by simpa [mul_one_div] using h _ ht htδ
  have H := lower_real (I:=Fin n) μ z (u (1/n)) (1/n) (c/n) hz ht.le (div_pos hc hn0)
    (by rw [mul_one_div,← add_div]; exact (div_le_iff₀ hn0).mpr (by dsimp [D] at *; linarith)) (hq.2.1 _ ht ht2) hcn
  simp only [Fintype.card_fin] at H
  rw [mul_one_div,← add_div,show (n:ℝ)*(c/n)=c by field_simp] at H
  have HE := exp_lower_power D n (n-1) hD hn0 hDn (Nat.sub_le _ _)
  exact le_trans (mul_le_mul_of_nonneg_left HE hc.le) H

theorem leader_corner_iff (μ : Measure Ω) [IsProbabilityMeasure μ] (z : Ω → J → ℝ) (u : ℝ → J → ℝ)
    (hz : ∀ j, Measurable (fun x => z x j)) (hq : upperQuantile μ z u) :
    leaderProperty μ z ↔ cornerProperty μ z u := ⟨leader_to_corner μ z u hq,corner_to_leader μ z u hz hq⟩

end Lead

#print axioms Lead.leaderProb
#print axioms Lead.leaderProperty
#print axioms Lead.cornerProperty
#print axioms Lead.upperQuantile
#print axioms Lead.exp_small_constant
#print axioms Lead.leader_to_corner
#print axioms Lead.corner_to_leader
#print axioms Lead.leader_corner_iff
