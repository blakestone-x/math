import Alka.Small
namespace Alka
open scoped BigOperators

theorem quotient_ge_two (n d : ℕ) (hd : d∈rest n) : 2≤n/d := by
  obtain ⟨h3,hlt,hD⟩:=(mem_rest n d).mp hd
  have H := Nat.div_mul_cancel hD
  have hm : 0<n/d := Nat.div_pos (by omega) (by omega)
  by_contra h
  have hh : n/d≤1 := Nat.le_of_lt_succ (show n/d<2 by exact Nat.lt_of_not_ge h)
  have h' : n/d=1 := Nat.le_antisymm hh (Nat.one_le_iff_ne_zero.mpr (Nat.ne_of_gt hm))
  rw [h',one_mul] at H
  omega

theorem integer_geometric_factor (k : ℕ) : k+2≤2^(k+1) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show k+1+1=k+1+1 by rfl,pow_succ]
    omega

theorem geometric_sum_bound (n : ℕ) : (∑ j∈Finset.range n,(1/2:ℝ)^j)≤2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ']
    simp only [pow_succ,← Finset.sum_mul,pow_zero]
    linarith

theorem large_term_bound (b : ℕ→ℤ) (n d : ℕ) (hd : d∈rest n)
    (hd16 : 16≤d) (hb : d*(b d).natAbs≤4*2^d) :
    normalizedTerm b n d≤(32/(n:ℝ))*(1/2)^(n/d-2) := by
  obtain ⟨h3,hlt,hD⟩:=(mem_rest n d).mp hd
  let m := n/d
  let k := m-2
  have hm2 : 2≤m := quotient_ge_two n d hd
  have hk : m=k+2 := by omega
  have hmn : m*d=n := Nat.div_mul_cancel hD
  have hn0 : (0:ℝ)<n := by exact_mod_cast (show 0<n by omega)
  have hd0 : (0:ℝ)<d := by exact_mod_cast (show 0<d by omega)
  have hM : (m:ℝ)*(d:ℝ)=n := by exact_mod_cast hmn
  have hbR : (d:ℝ)*|(b d:ℝ)|≤4*2^d := by
    rw [← Int.cast_abs,← Nat.cast_natAbs]
    exact_mod_cast hb
  have hratio : |(b d:ℝ)|/2^d≤4/(d:ℝ) := by
    apply (div_le_div_iff₀ (by positivity) hd0).2
    linarith
  have hbase : 4/(d:ℝ)≤1/4 := by
    apply (div_le_iff₀ hd0).2
    have H : (16:ℝ)≤d := by exact_mod_cast hd16
    linarith
  have hMp : (m:ℝ)≤2^(k+1) := by
    rw [hk]
    exact_mod_cast integer_geometric_factor k
  have hA : (d:ℝ)*(4/(d:ℝ))^2=16*(m:ℝ)/(n:ℝ) := by
    have hnz : (n:ℝ)≠0 := ne_of_gt hn0
    have hdz : (d:ℝ)≠0 := ne_of_gt hd0
    field_simp
    nlinarith [congrArg (fun x : ℝ=>16*(d:ℝ)*x) hM]
  unfold normalizedTerm
  change (d:ℝ)*(|(b d:ℝ)|/2^d)^m≤(32/(n:ℝ))*(1/2)^k
  calc
    _ ≤ (d:ℝ)*(4/(d:ℝ))^m := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hratio _) (by positivity)
    _ = (d:ℝ)*(4/(d:ℝ))^2*(4/(d:ℝ))^k := by
      rw [mul_assoc,← pow_add,show 2+k=m by omega]
    _ = (16*(m:ℝ)/(n:ℝ))*(4/(d:ℝ))^k := by rw [hA]
    _ ≤ (16*(2:ℝ)^(k+1)/(n:ℝ))*(1/4:ℝ)^k := by
      apply mul_le_mul
      · exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hMp (by norm_num)) (le_of_lt hn0)
      · exact pow_le_pow_left₀ (by positivity) hbase _
      · positivity
      · positivity
    _ = _ := by
      rw [pow_succ]
      calc
        _ = (32/(n:ℝ))*((2:ℝ)^k*(1/4:ℝ)^k) := by ring
        _ = _ := by rw [← mul_pow]; norm_num

theorem quotient_inj (n : ℕ) (d e : ℕ) (hd : d∈rest n) (he : e∈rest n)
    (h : n/d-2=n/e-2) : d=e := by
  have hmd := quotient_ge_two n d hd
  have hme := quotient_ge_two n e he
  have H : n/d=n/e := by omega
  have Hd := Nat.div_mul_cancel ((mem_rest n d).mp hd).2.2
  have He := Nat.div_mul_cancel ((mem_rest n e).mp he).2.2
  rw [← H] at He
  exact Nat.eq_of_mul_eq_mul_left (by omega : 0<n/d) (Hd.trans He.symm)

theorem large_part_bound (b : ℕ→ℤ) (n : ℕ) (hn : 256≤n)
    (hB : ∀ d,129≤d→d<n→d*(b d).natAbs≤4*2^d) :
    ∑ d∈(rest n).filter (fun d=>128<d),normalizedTerm b n d≤64/(n:ℝ) := by
  let T := (rest n).filter (fun d=>128<d)
  let g := fun d=>n/d-2
  let F := fun k=>32/(n:ℝ)*(1/2:ℝ)^k
  have hn0 : (0:ℝ)<n := by exact_mod_cast (show 0<n by omega)
  have H : ∑ d∈T,normalizedTerm b n d≤∑ d∈T,F (g d) := by
    apply Finset.sum_le_sum
    intro d hd
    obtain ⟨hr,hd128⟩:=Finset.mem_filter.mp hd
    exact large_term_bound b n d hr (by omega) (hB d (by omega) ((mem_rest n d).mp hr).2.1)
  have hinj : Set.InjOn g ↑T := by
    intro d hd e he h
    exact quotient_inj n d e (Finset.mem_filter.mp hd).1 (Finset.mem_filter.mp he).1 h
  change (∑ d∈T,normalizedTerm b n d)≤_
  calc
    _≤∑ d∈T,F (g d) := H
    _=∑ k∈T.image g,F k := (Finset.sum_image hinj).symm
    _≤∑ k∈Finset.range n,F k := by
      apply Finset.sum_le_sum_of_subset_of_nonneg
      · intro k hk
        obtain ⟨d,hd,rfl⟩:=Finset.mem_image.mp hk
        have Hd := Nat.div_le_self n d
        have hm := quotient_ge_two n d (Finset.mem_filter.mp hd).1
        apply Finset.mem_range.mpr
        dsimp [g]
        omega
      · intros
        dsimp [F]
        positivity
    _=(32/(n:ℝ))*(∑ k∈Finset.range n,(1/2:ℝ)^k) := by simp [F,Finset.mul_sum]
    _≤_ := by
      have H := mul_le_mul_of_nonneg_left (geometric_sum_bound n) (show 0≤32/(n:ℝ) by positivity)
      calc
        _ ≤ (32/(n:ℝ))*2 := H
        _ = _ := by ring

end Alka

#print axioms Alka.quotient_ge_two
#print axioms Alka.integer_geometric_factor
#print axioms Alka.geometric_sum_bound
#print axioms Alka.large_term_bound
#print axioms Alka.quotient_inj
#print axioms Alka.large_part_bound
