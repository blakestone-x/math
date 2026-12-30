import OddLattice

namespace UniformLattice
open BinaryLattice OddLattice HongZhao GriesmerAttain
open scoped BigOperators
open Finset
noncomputable section

theorem geom (r : ℕ) : ∑ i∈range r,(1:ℝ)/2^i = 2-2/(2^r:ℝ) := by
  induction r with
  | zero => norm_num
  | succ r ih =>
    rw [sum_range_succ,ih,pow_succ]
    have h : (2:ℝ)^r≠0 := by positivity
    field_simp
    ring

theorem griesmer_real_lower (r d : ℕ) :
    (d:ℝ)*(2-2/(2^r:ℝ)) ≤ griesmer r d := by
  rw [←geom,mul_sum]
  unfold griesmer
  push_cast
  apply sum_le_sum
  intro i _
  have hp : (0:ℝ)<2^i := by positivity
  suffices (d:ℝ)/(2^i:ℝ) ≤ ceilDiv d (2^i) by
    convert this using 1
    ring
  apply (div_le_iff₀ hp).mpr
  exact_mod_cast ceil_mul_ge d (2^i) (by positivity)

theorem pow_two_ge_nat (r : ℕ) : r+1≤2^r := by
  induction r with
  | zero => decide
  | succ r ih =>
    rw [pow_succ]
    omega

theorem D_gt (p : ℝ) : (2:ℝ)^p < (BinaryLattice.D p:ℝ) := by
  unfold BinaryLattice.D
  push_cast
  exact Nat.lt_floor_add_one _

theorem rank_bound_of_sparse (r N : ℕ) (p δ : ℝ) (hδ : δ<2)
    (R : ℕ) (hR : 2/(2^R:ℝ)≤δ)
    (hn : (N:ℝ)≤(2-δ)*2^p) (hg : griesmer r (BinaryLattice.D p)≤N) : r<R := by
  by_contra! h
  have hpow : (2:ℝ)^R≤2^r := by
    exact_mod_cast Nat.pow_le_pow_right (by decide : 0<2) h
  have hfrac : 2/(2^r:ℝ)≤δ :=
    (div_le_div_of_nonneg_left (by norm_num) (by positivity) hpow).trans hR
  have hpositive : 0<2-2/(2^r:ℝ) := by
    have hr : 0<r := by
      by_contra! hh
      have hr0 : r=0 := by omega
      subst r
      have hR0 : R=0 := by omega
      subst R
      norm_num at hR
      linarith
    have hp : (2:ℝ)≤2^r := by exact_mod_cast Nat.pow_le_pow_right (by decide : 0<2) (show 1≤r by omega)
    have hf : 2/(2^r:ℝ)≤1 := (div_le_iff₀ (by positivity)).mpr (by simpa using hp)
    linarith
  have h1 := mul_lt_mul_of_pos_right (D_gt p) hpositive
  have h2 := griesmer_real_lower r (BinaryLattice.D p)
  have h3 : (griesmer r (BinaryLattice.D p):ℝ)≤N := by exact_mod_cast hg
  have h4 := mul_le_mul_of_nonneg_left (show 2-δ≤2-2/(2^r:ℝ) by linarith) (show 0≤(2:ℝ)^p by positivity)
  linarith

theorem copy_count_sufficient (p : ℝ) (R r : ℕ) (hr : 0<r) (hrr : r<R)
    (hbig : (R:ℝ)*2^R≤(2:ℝ)^p) :
    r-1≤ceilDiv (BinaryLattice.D p) (2^(r-1)) := by
  have hp : (2:ℝ)^(r-1)≤2^R := by
    exact_mod_cast Nat.pow_le_pow_right (by decide : 0<2) (show r-1≤R by omega)
  have hsmall : ((r-1:ℕ):ℝ)≤R := by exact_mod_cast (show r-1≤R by omega)
  have h1 := mul_le_mul hsmall hp (by positivity) (by positivity : (0:ℝ)≤R)
  have h2 : ((r-1:ℕ):ℝ)*(2:ℝ)^(r-1)<BinaryLattice.D p := lt_of_le_of_lt (h1.trans hbig) (D_gt p)
  have h3 : (r-1)*2^(r-1)≤BinaryLattice.D p := by exact_mod_cast h2.le
  have hc := ceil_mul_ge (BinaryLattice.D p) (2^(r-1)) (by positivity)
  exact Nat.le_of_mul_le_mul_right (h3.trans hc) (by positivity)

theorem sparse_uniform_existence (δ : ℝ) (hδ : 0<δ) (hδ' : δ<2) :
    ∃ P : ℝ, 2≤P ∧ ∀ p≥P, ∀ N r : ℕ, (N:ℝ)≤(2-δ)*2^p →
      ((∃ G : AddSubgroup (Space N),integerLattice N≤G ∧ admissible p G ∧ BinaryLattice.index G=2^r)
      ↔ griesmer r (BinaryLattice.D p)≤N) := by
  obtain ⟨R,hR⟩ := exists_nat_gt (2/δ)
  have hRp : (R:ℝ)≤2^R := by
    exact_mod_cast (show R≤2^R by have h:=pow_two_ge_nat R; omega)
  have hRdiv : 2/(2^R:ℝ)≤δ := by
    apply (div_le_iff₀ (by positivity : (0:ℝ)<2^R)).mpr
    have h := (div_lt_iff₀ hδ).mp hR
    have h' := mul_le_mul_of_nonneg_right hRp hδ.le
    linarith
  obtain ⟨B,hB⟩ := exists_nat_gt (max (1/δ) (max ((R:ℝ)*2^R) 2))
  have hb : (2:ℝ)≤B := (le_max_right _ _).trans ((le_max_right _ _).trans hB.le)
  refine ⟨B,hb,?_⟩
  intro p hp N r hn
  have hBpow : (B:ℝ)≤2^B := by
    exact_mod_cast (show B≤2^B by have h:=pow_two_ge_nat B; omega)
  have hBp : (2:ℝ)^B≤2^p := by
    rw [←Real.rpow_natCast]
    exact Real.rpow_le_rpow_of_exponent_le (by norm_num) hp
  have hmax := hB.le.trans (hBpow.trans hBp)
  have h1 : 1/δ≤(2:ℝ)^p := (le_max_left _ _).trans hmax
  have h2 : (R:ℝ)*2^R≤(2:ℝ)^p := (le_max_left _ _).trans ((le_max_right _ _).trans hmax)
  have hp2 : 2≤p := hb.trans hp
  have hsparse : (N:ℝ)≤2*(2:ℝ)^p-1 := by
    have h := (div_le_iff₀ hδ).mp h1
    linarith
  constructor
  · intro he
    obtain ⟨C,hC,hweight⟩ := (sparse_index_iff_code N r p hp2 hsparse).mp he
    exact GriesmerAttain.griesmer_bound r N (BinaryLattice.D p) C hC (by unfold BinaryLattice.D; omega) hweight
  · intro hg
    by_cases hr : r=0
    · subst r
      apply (sparse_index_iff_code N 0 p hp2 hsparse).mpr
      refine ⟨⊥,by simp,?_⟩
      intro c hc hne
      exact False.elim (hne (by simpa using hc))
    · have hrp : 0<r := Nat.pos_of_ne_zero hr
      have hrr := rank_bound_of_sparse r N p δ hδ' R hRdiv hn hg
      exact (exact_sparse_griesmer N r p hp2 hrp hsparse (copy_count_sufficient p R r hrp hrr h2)).mpr hg


theorem griesmer_ge_rank (r d : ℕ) (hd : 0<d) : r≤griesmer r d := by
  unfold griesmer
  calc
    r = ∑ i∈range r,1 := by simp
    _ ≤ _ := sum_le_sum fun i _=>ceil_positive d (2^i) hd (by positivity)

/-- Literal maximum index formula in the full sparse scaling range:
the greatest Griesmer-feasible rank exists, its lattice index is
attained, and all finite-index admissible integer overlattices have
index at most that attained value. -/
theorem sparse_uniform_maximum (δ : ℝ) (hδ : 0<δ) (hδ' : δ<2) :
    ∃ P : ℝ, ∀ p≥P, ∀ N : ℕ, (N:ℝ)≤(2-δ)*2^p →
      ∃ r : ℕ, griesmer r (BinaryLattice.D p)≤N ∧
        (∀ s : ℕ, griesmer s (BinaryLattice.D p)≤N → s≤r) ∧
        (∃ G : AddSubgroup (Space N),integerLattice N≤G ∧ admissible p G ∧
            BinaryLattice.index G=2^r) ∧
        (∀ (G : AddSubgroup (Space N)),integerLattice N≤G → admissible p G →
          Finite (G ⧸ integersIn G) → BinaryLattice.index G≤2^r) := by
  obtain ⟨P,hP,hex⟩ := sparse_uniform_existence δ hδ hδ'
  obtain ⟨B,hB⟩ := exists_nat_gt (1/δ)
  let T : ℝ := max P B
  refine ⟨T,?_⟩
  intro p hp N hn
  have hpP : P≤p := (le_max_left _ _).trans hp
  have hp2 : 2≤p := hP.trans hpP
  have hpB : (B:ℝ)≤p := (le_max_right _ _).trans hp
  have hBpow : (B:ℝ)≤2^B := by
    exact_mod_cast (show B≤2^B by have h:=pow_two_ge_nat B; omega)
  have hBp : (2:ℝ)^B≤2^p := by
    rw [←Real.rpow_natCast]
    exact Real.rpow_le_rpow_of_exponent_le (by norm_num) hpB
  have hd : 1/δ≤(2:ℝ)^p := hB.le.trans (hBpow.trans hBp)
  have hsparse : (N:ℝ)≤2*(2:ℝ)^p-1 := by
    have h := (div_le_iff₀ hδ).mp hd
    linarith
  let pred : ℕ→Prop := fun r=>griesmer r (BinaryLattice.D p)≤N
  letI : DecidablePred pred := fun r=>Classical.propDecidable _
  let r := Nat.findGreatest pred N
  have h0 : pred 0 := by simp [pred,griesmer]
  have hr : pred r := Nat.findGreatest_spec (Nat.zero_le N) h0
  have hmax (s : ℕ) (hs : pred s) : s≤r := by
    have hsd : s≤N := (griesmer_ge_rank s (BinaryLattice.D p) (by unfold BinaryLattice.D; omega)).trans hs
    exact Nat.le_findGreatest hsd hs
  have hatt := (hex p hpP N r hn).mpr hr
  refine ⟨r,hr,hmax,hatt,?_⟩
  intro G hG ha hfin
  letI := hfin
  obtain ⟨C,hC,hw,hi⟩ := sparse_binary_classification G hG p hp2 ha hsparse
  have hs : pred (Module.finrank Bit C) := by
    exact griesmer_bound (Module.finrank Bit C) N (BinaryLattice.D p) C rfl
      (by unfold BinaryLattice.D; omega) hw
  rw [hi]
  exact Nat.pow_le_pow_right (by decide : 0<2) (hmax _ hs)

end
end UniformLattice
#print axioms UniformLattice.geom
#print axioms UniformLattice.griesmer_real_lower
#print axioms UniformLattice.pow_two_ge_nat
#print axioms UniformLattice.D_gt
#print axioms UniformLattice.rank_bound_of_sparse
#print axioms UniformLattice.copy_count_sufficient
#print axioms UniformLattice.sparse_uniform_existence
#print axioms UniformLattice.griesmer_ge_rank
#print axioms UniformLattice.sparse_uniform_maximum
