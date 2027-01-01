import H52Separation
namespace H52
variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

theorem not_two_transitive (hc : ringChar F ≠ 2) :
    ∃ x y : V F, x≠0 ∧ y≠0 ∧ ¬FixOrbit 0 x y := by
  refine ⟨(1,0),(1,1),by simp [Prod.ext_iff],by simp [Prod.ext_iff],?_⟩
  rw [orbit_iff_wt hc]
  simp [wt]

theorem all_points_separate : Separating (Finset.univ : Finset (V F)) := by
  intro x y hxy
  refine ⟨x,Finset.mem_univ _,?_⟩
  rintro ⟨g,hg,hxy'⟩
  exact hxy (hg.symm.trans hxy')

theorem family (hc : ringChar F ≠ 2) :
    MulAction.IsPreprimitive (G F) (V F) ∧
    (∃ S : Finset (V F), S.card=2 ∧ BaseSet S) ∧
    (∀ S : Finset (V F), BaseSet S → 2≤S.card) ∧
    (∃ w : V F → ℕ, (∀ x, w x<3) ∧ Function.Surjective (fun x : V F => (⟨wt x,by have := wt_le_two x; omega⟩ : Fin 3)) ∧ ∀ x y, FixOrbit 0 x y ↔ w x=w y) ∧
    (∃ x y : V F, x≠0 ∧ y≠0 ∧ ¬FixOrbit 0 x y) ∧
    (∀ S : Finset (V F), Separating S → Fintype.card F ≤ S.card+1) :=
  ⟨primitive hc, (minimum_base_two hc).1, (minimum_base_two hc).2, rank_three hc,not_two_transitive hc,
    fun _ => separation_lower hc⟩

theorem log_bound (C : ℝ) : ∃ p : ℕ, p.Prime ∧ 3≤p ∧
    2*C*Real.log ((p:ℝ)^2) < (p:ℝ)-1 := by
  let A : ℝ := max C 0
  have hA : 0≤A := le_max_right _ _
  obtain ⟨N,hN⟩ := exists_nat_gt ((8*A+2)^2)
  obtain ⟨p,hpN,hp⟩ := Nat.exists_infinite_primes (max N 3)
  have hp3 : 3≤p := le_trans (le_max_right _ _) hpN
  have hNp : N≤p := le_trans (le_max_left _ _) hpN
  have hp' : (8*A+2)^2 < (p:ℝ) := lt_of_lt_of_le hN (by exact_mod_cast hNp)
  have hp_pos : 0<(p:ℝ) := by positivity
  let r := Real.sqrt (p:ℝ)
  have hr : r≥0 := Real.sqrt_nonneg _
  have hr2 : r^2 = (p:ℝ) := Real.sq_sqrt hp_pos.le
  have hrl : 8*A+2<r := by nlinarith
  have hrpos : 0<r := by linarith
  have hlog : Real.log ((p:ℝ)^2) ≤ 4*r := by
    rw [← hr2,Real.log_pow,Real.log_pow]
    have hh := Real.log_le_sub_one_of_pos hrpos
    norm_num
    linarith
  have hp3' : (3:ℝ)≤p := by exact_mod_cast hp3
  have hlogn : 0≤Real.log ((p:ℝ)^2) := Real.log_nonneg (by nlinarith)
  have hCA : C≤A := le_max_left _ _
  have hmul : 2*C*Real.log ((p:ℝ)^2) ≤ 2*A*Real.log ((p:ℝ)^2) :=
    mul_le_mul_of_nonneg_right (by linarith) hlogn
  have hmul2 : 2*A*Real.log ((p:ℝ)^2) ≤ 8*A*r := by
    have := mul_le_mul_of_nonneg_left hlog (show 0≤2*A by positivity)
    linarith
  refine ⟨p,hp,hp3,lt_of_le_of_lt (hmul.trans hmul2) ?_⟩
  have hn := mul_pos (sub_pos.mpr hrl) hrpos
  nlinarith

theorem arbitrary_constant_false (C : ℝ) :
    ∃ (p : ℕ) (hp : Fact p.Prime), 3≤p ∧
    letI := hp
    MulAction.IsPreprimitive (G (ZMod p)) (V (ZMod p)) ∧
    (∃ S : Finset (V (ZMod p)), S.card=2 ∧ BaseSet S) ∧
    (∀ S : Finset (V (ZMod p)), BaseSet S → 2≤S.card) ∧
    (∃ x y : V (ZMod p), x≠0 ∧ y≠0 ∧ ¬FixOrbit 0 x y) ∧
    (∀ S : Finset (V (ZMod p)), Separating S →
      2*C*Real.log (Fintype.card (V (ZMod p)) : ℝ) < (S.card : ℝ)) := by
  obtain ⟨p,hp,hp3,hlog⟩ := log_bound C
  letI : Fact p.Prime := ⟨hp⟩
  refine ⟨p,‹Fact p.Prime›,hp3,?_⟩
  have hc : ringChar (ZMod p) ≠ 2 := by rw [ZMod.ringChar_zmod_n]; omega
  refine ⟨primitive hc,(minimum_base_two hc).1,(minimum_base_two hc).2,not_two_transitive hc,?_⟩
  intro S hS
  have hs := separation_lower hc hS
  rw [ZMod.card] at hs
  have hsr : (p:ℝ) ≤ (S.card:ℝ)+1 := by exact_mod_cast hs
  rw [Fintype.card_prod,ZMod.card,Nat.cast_mul,← pow_two]
  linarith
end H52

#print axioms H52.not_two_transitive
#print axioms H52.all_points_separate
#print axioms H52.family
#print axioms H52.log_bound
#print axioms H52.arbitrary_constant_false
