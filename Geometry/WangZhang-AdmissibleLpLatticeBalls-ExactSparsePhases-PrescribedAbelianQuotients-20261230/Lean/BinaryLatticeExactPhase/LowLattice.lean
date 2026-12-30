import OddLattice
import Mathlib.Analysis.Convex.SpecificFunctions.Basic

namespace LowLattice
open BinaryLattice LatticeExclusion OddLattice HongZhao
open scoped BigOperators
open Finset
noncomputable section

theorem sum_square (n : ℕ) : ∑ j∈range n,(j:ℝ)^2 = (n:ℝ)*(n-1)*(2*n-1)/6 := by
  induction n with
  | zero => norm_num
  | succ n ih =>
    rw [sum_range_succ,ih]
    push_cast
    ring

theorem dist_sq_exact (k : ℕ) : ∑ j∈range (2*k+1),OddLattice.dist k j^2 =
    (k:ℝ)*(k+1)*(2*k+1)/3 := by
  have he : 2*k+1=(k+1)+k := by omega
  rw [he,sum_range_add]
  have h1 : ∑ j∈range (k+1),OddLattice.dist k j^2 = ∑ j∈range (k+1),(j:ℝ)^2 := by
    apply sum_congr rfl
    intro j hj
    rw [mem_range] at hj
    unfold OddLattice.dist
    rw [min_eq_left]
    push_cast
    have hh : (j:ℝ)≤k := by exact_mod_cast (show j≤k by omega)
    linarith
  have h2 : ∑ j∈range k,OddLattice.dist k ((k+1)+j)^2 = ∑ j∈range k,((k:ℝ)-j)^2 := by
    apply sum_congr rfl
    intro j hj
    rw [mem_range] at hj
    unfold OddLattice.dist
    rw [min_eq_right]
    · congr 1
      push_cast
      ring
    · push_cast
      have hj' : 0≤(j:ℝ) := by positivity
      linarith
  rw [h1,h2]
  have h3 : ∑ j∈range k,((k:ℝ)-j)^2 = ∑ j∈range k,((k:ℝ)^2-2*k*j+(j:ℝ)^2) := by
    apply sum_congr rfl
    intro j _
    ring
  rw [h3,sum_add_distrib,sum_sub_distrib,sum_const,card_range,nsmul_eq_mul,←mul_sum,sum_linear,sum_square,sum_square]
  push_cast
  ring

theorem scaled_first (k : ℕ) (hk : 0<k) :
    ∑ j∈range (2*k+1),3*OddLattice.dist k j/(2*k+1:ℝ) ≤ (2*k:ℝ) := by
  rw [←sum_div,←mul_sum,dist_sum]
  apply (div_le_iff₀ (by positivity : (0:ℝ)<2*k+1)).mpr
  have hk' : (1:ℝ)≤k := by exact_mod_cast hk
  nlinarith

theorem scaled_second (k : ℕ) (hk : 0<k) :
    ∑ j∈range (2*k+1),(3*OddLattice.dist k j/(2*k+1:ℝ))^2 ≤ (2*k:ℝ) := by
  simp_rw [div_pow,mul_pow]
  rw [←sum_div,←mul_sum,dist_sq_exact]
  apply (div_le_iff₀ (by positivity : (0:ℝ)<(2*k+1)^2)).mpr
  have hk' : (1:ℝ)≤k := by exact_mod_cast hk
  norm_num
  nlinarith [mul_nonneg (mul_nonneg (by positivity : (0:ℝ)≤k) (sub_nonneg.mpr hk')) (by positivity : (0:ℝ)≤2*k+1)]

theorem power_interpolate (t p : ℝ) (ht : 0≤t) (hp : 1≤p) (hp' : p≤2) :
    t^p ≤ (2-p)*t+(p-1)*t^2 := by
  by_cases hz : t=0
  · simp [hz,Real.zero_rpow (by linarith : p≠0)]
  · have hpos : 0<t := lt_of_le_of_ne ht (Ne.symm hz)
    have h := (convexOn_rpow_left hpos).2 (Set.mem_univ (1:ℝ)) (Set.mem_univ (2:ℝ))
      (show 0≤2-p by linarith) (show 0≤p-1 by linarith) (show (2-p)+(p-1)=1 by ring)
    have he : (2-p) • (1:ℝ)+(p-1) • (2:ℝ)=p := by simp [smul_eq_mul]; ring
    rw [he] at h
    simpa [Real.rpow_one,Real.rpow_two,smul_eq_mul] using h

theorem low_scaled_power_sum (k : ℕ) (hk : 0<k) (p : ℝ) (hp : 1≤p) (hp' : p≤2) :
    ∑ j∈range (2*k+1),(3*OddLattice.dist k j/(2*k+1:ℝ))^p ≤ (2*k:ℝ) := by
  calc
    _ ≤ ∑ j∈range (2*k+1), ((2-p)*(3*OddLattice.dist k j/(2*k+1:ℝ))+
       (p-1)*(3*OddLattice.dist k j/(2*k+1:ℝ))^2) := by
      apply sum_le_sum
      intro j hj
      exact power_interpolate _ p (div_nonneg (mul_nonneg (by positivity) (dist_nonneg k j (mem_range.mp hj))) (by positivity)) hp hp'
    _ ≤ _ := by
      rw [sum_add_distrib,←mul_sum,←mul_sum]
      have h1 := mul_le_mul_of_nonneg_left (scaled_first k hk) (by linarith : 0≤2-p)
      have h2 := mul_le_mul_of_nonneg_left (scaled_second k hk) (by linarith : 0≤p-1)
      linarith

theorem low_normalized_power_sum (k : ℕ) (hk : 0<k) (p : ℝ) (hp : 1≤p) (hp' : p≤2) :
    ∑ j∈range (2*k+1),(OddLattice.dist k j/(2*k+1:ℝ))^p ≤ (2*k:ℝ)/3^p := by
  have h := low_scaled_power_sum k hk p hp hp'
  have he : ∀ j∈range (2*k+1), (3*OddLattice.dist k j/(2*k+1:ℝ))^p =
      3^p*(OddLattice.dist k j/(2*k+1:ℝ))^p := by
    intro j hj
    rw [show 3*OddLattice.dist k j/(2*k+1:ℝ)=3*(OddLattice.dist k j/(2*k+1:ℝ)) by ring,
      Real.mul_rpow (by norm_num) (normalized_dist k j (mem_range.mp hj)).1]
  rw [sum_congr rfl he,←mul_sum] at h
  apply (le_div_iff₀ (by positivity : (0:ℝ)<3^p)).mpr
  linarith
theorem low_zmod_power_sum (k : ℕ) (hk : 0<k) (p : ℝ) (hp : 1≤p) (hp' : p≤2)
    [Fact (2*k+1).Prime] (a : ZMod (2*k+1)) :
    ∑ t : ZMod (2*k+1), (OddLattice.dist k (t*a).val/(2*k+1:ℝ))^p ≤
      (2*k:ℝ)/3^p := by
  by_cases ha : a=0
  · simp [ha,OddLattice.dist,min_eq_left (by positivity : (0:ℝ)≤2*k+1),Real.zero_rpow (by linarith : p≠0)]
    positivity
  · have heq := Equiv.sum_comp (Equiv.mulRight₀ a ha) (fun t : ZMod (2*k+1)=>(OddLattice.dist k t.val/(2*k+1:ℝ))^p)
    change (∑ t : ZMod (2*k+1), (OddLattice.dist k (t*a).val/(2*k+1:ℝ))^p) = _ at heq
    rw [heq]
    rw [←Equiv.sum_comp (ZMod.finEquiv (2*k+1)).toEquiv]
    change (∑ t : Fin (2*k+1),(OddLattice.dist k t.val/(2*k+1:ℝ))^p)≤_
    rw [Fin.sum_univ_eq_sum_range (fun j=>(OddLattice.dist k j/(2*k+1:ℝ))^p)]
    exact low_normalized_power_sum k hk p hp hp'


theorem dimension_low (p : ℝ) (hp : 1≤p) : 2*(2:ℝ)^p-1≤3^p := by
  have h := (convexOn_rpow hp).2 (show (1:ℝ)∈Set.Ici 0 by norm_num) (show (3:ℝ)∈Set.Ici 0 by norm_num)
    (by norm_num : (0:ℝ)≤1/2) (by norm_num : (0:ℝ)≤1/2) (by norm_num : (1/2:ℝ)+1/2=1)
  norm_num [smul_eq_mul,Real.one_rpow] at h
  linarith
theorem odd_order_excluded_low {N : ℕ} (G : AddSubgroup (Space N)) (hG : integerLattice N≤G)
    (p : ℝ) (hp : 1≤p) (hp' : p≤2) (ha : admissible p G)
    (hn : (N:ℝ)≤2*(2:ℝ)^p-1) (k : ℕ) (hk : 0<k) [Fact (2*k+1).Prime]
    (x : Space N) (hx : x∈G) (hm : (2*k+1) • x∈integerLattice N)
    (horder : ∀ t : ZMod (2*k+1), t≠0 → t.val • x∉integerLattice N) : False := by
  obtain ⟨z,hz⟩ := (mem_integer_iff _).mp hm
  let m := 2*k+1
  have hmp : 0<m := by dsimp [m]; omega
  let y : ZMod m → Space N := fun t=>reduced m (fun i=>(t.val:ℤ)*z i)
  have hlarge : ∀ t : ZMod m, t≠0→1<normPow p (y t) := by
    intro t ht
    apply admissible_noninteger_large G p ha
    · exact reduced_member G hG m hmp _ (G.nsmul_mem hx _) _ (mul_representative m x z hz t.val)
    · exact reduced_noninteger m hmp _ (horder t ht) _ (mul_representative m x z hz t.val)
  have hzero : y 0=0 := by
    funext i
    simp [y,reduced,centeredInt]
  have hsumlo : (2*k:ℝ) < ∑ t : ZMod m,normPow p (y t) := by
    have hh : ∑ t : ZMod m,(if t=0 then (0:ℝ) else 1) < ∑ t : ZMod m,normPow p (y t) := by
      apply sum_lt_sum
      · intro t _
        split
        · simp_all [normPow,Real.zero_rpow (by linarith : p≠0)]
        · exact (hlarge t (by assumption)).le
      · refine ⟨1,mem_univ _,?_⟩
        rw [if_neg one_ne_zero]
        exact hlarge 1 one_ne_zero
    have hi : (∑ t : ZMod m,(if t=0 then (0:ℝ) else 1)) = (2*k:ℝ) := by
      rw [show (∑ t : ZMod m,(if t=0 then (0:ℝ) else 1)) =
        ∑ t : ZMod m,(1-(if t=0 then (1:ℝ) else 0)) by
        apply sum_congr rfl; intro t ht; split <;> simp_all]
      rw [sum_sub_distrib]
      simp [m,ZMod.card]
    rwa [hi] at hh
  have hsumhi : ∑ t : ZMod m,normPow p (y t) ≤ (N:ℝ)*((2*k:ℝ)/3^p) := by
    unfold normPow
    rw [sum_comm]
    have hh : ∀ i : Fin N, ∑ t : ZMod m, |y t i|^p ≤ (2*k:ℝ)/3^p := by
      intro i
      have he : ∀ t : ZMod m, |y t i|=OddLattice.dist k (t*(z i : ZMod m)).val/(2*k+1:ℝ) := by
        intro t
        change |(centeredInt (2*k+1) ((t.val:ℤ)*z i):ℝ)/(2*k+1:ℕ)|=_
        push_cast
        rw [reduced_abs_zmod,Int.cast_mul,Int.cast_natCast,ZMod.natCast_zmod_val]
      simp_rw [he]
      exact low_zmod_power_sum k hk p hp hp' _
    exact (sum_le_sum fun i _=>hh i).trans_eq (by simp [nsmul_eq_mul])
  have hN : (N:ℝ)≤3^p := hn.trans (dimension_low p hp)
  have hbad := mul_le_mul_of_nonneg_right hN (by positivity : 0≤(2*k:ℝ)/3^p)
  rw [show (3:ℝ)^p*((2*k:ℝ)/3^p)=2*k by field_simp] at hbad
  linarith

theorem finite_sparse_exponent_two_all {N : ℕ} (G : AddSubgroup (Space N)) (hG : integerLattice N≤G)
    (p : ℝ) (hp : 1≤p) (ha : admissible p G)
    (hn : (N:ℝ)≤2*(2:ℝ)^p-1)
    [Finite (G ⧸ integersIn G)] :
    ∀ x∈G,(2:ℕ) • x∈integerLattice N := by
  by_cases hhigh : 2≤p
  · exact finite_sparse_exponent_two G hG p hhigh ha hn
  have hp' : p≤2 := by linarith
  intro x hx
  let A := G ⧸ integersIn G
  let f : G →+ A := QuotientAddGroup.mk' (integersIn G)
  let u : G := ⟨x,hx⟩
  have ker : ∀ v : G, f v=0 ↔ (v:Space N)∈integerLattice N := by
    intro v
    exact QuotientAddGroup.eq_zero_iff v
  have hsmul : ∀ v : G, ∀ n : ℕ, n • f v=0 ↔ n • (v:Space N)∈integerLattice N := by
    intro v n
    rw [←map_nsmul,ker]
    rfl
  by_contra hb
  have hb' : ¬addOrderOf (f u)∣2 := by
    rw [addOrderOf_dvd_iff_nsmul_eq_zero,hsmul]
    exact hb
  rcases order_four_or_odd_prime (addOrderOf_pos (f u)) hb' with hf|⟨q,hq,hodd,hdiv⟩
  · let v : G := (addOrderOf (f u)/4) • u
    have hvo : addOrderOf (f v)=4 := by
      change addOrderOf (f ((addOrderOf (f u)/4) • u))=4
      rw [map_nsmul]
      exact quotient_order_divisor (f u) 4 (by decide) hf
    have h4 : (4:ℕ) • (v:Space N)∈integerLattice N := by
      rw [←hsmul,←addOrderOf_dvd_iff_nsmul_eq_zero,hvo]
    have h2 := order4_excluded G hG p (by linarith) ha hn v v.property h4
    rw [←hsmul,←addOrderOf_dvd_iff_nsmul_eq_zero,hvo] at h2
    omega
  · let v : G := (addOrderOf (f u)/q) • u
    have hvo : addOrderOf (f v)=q := by
      change addOrderOf (f ((addOrderOf (f u)/q) • u))=q
      rw [map_nsmul]
      exact quotient_order_divisor (f u) q hq.pos hdiv
    let k := q/2
    have hqeq : q=2*k+1 := by dsimp [k]; omega
    have hk : 0<k := by
      have hq2 := hq.two_le
      omega
    haveI : Fact (2*k+1).Prime := ⟨hqeq ▸ hq⟩
    apply odd_order_excluded_low G hG p hp hp' ha hn k hk v v.property
    · rw [←hsmul,←addOrderOf_dvd_iff_nsmul_eq_zero,hvo,←hqeq]
    · intro t ht hmem
      have hh : q∣t.val := by
        rw [←hvo,addOrderOf_dvd_iff_nsmul_eq_zero,hsmul]
        exact hmem
      have hlt : t.val<q := by rw [hqeq]; exact ZMod.val_lt _
      have hv : t.val=0 := by
        exact Nat.eq_zero_of_dvd_of_lt hh hlt
      exact ht ((ZMod.val_eq_zero _).mp hv)

theorem exact_sparse_griesmer_all (N r : ℕ) (p : ℝ) (hp : 1≤p) (hr : 0<r)
    (hn : (N:ℝ)≤2*(2:ℝ)^p-1)
    (hL : r-1≤GriesmerAttain.ceilDiv (D p) (2^(r-1))) :
    (∃ G : AddSubgroup (Space N), integerLattice N≤G ∧ admissible p G ∧ index G=2^r) ↔
      GriesmerAttain.griesmer r (D p)≤N := by
  rw [←exact_exponent_two_griesmer N r p (by linarith) hr hL]
  constructor
  · rintro ⟨G,hG,ha,hi⟩
    have hpos : 0 < BinaryLattice.index G := by rw [hi]; positivity
    haveI : Finite (G ⧸ integersIn G) := Nat.finite_of_card_ne_zero hpos.ne'
    exact ⟨G,hG,finite_sparse_exponent_two_all G hG p hp ha hn,ha,hi⟩
  · rintro ⟨G,hG,_,ha,hi⟩
    exact ⟨G,hG,ha,hi⟩

/-- Every finite-index admissible integer overlattice in the sparse
range is literally a binary Construction-A lattice (p≥1). -/
theorem sparse_binary_classification_all {N : ℕ} (G : AddSubgroup (Space N))
    (hG : integerLattice N≤G) (p : ℝ) (hp : 1≤p)
    (ha : admissible p G) (hn : (N:ℝ)≤2*(2:ℝ)^p-1)
    [Finite (G ⧸ integersIn G)] :
    ∃ C : Submodule Bit (Vec N), G=lattice C ∧
      (∀ c∈C,c≠0→D p≤hamming c) ∧ BinaryLattice.index G=2^Module.finrank Bit C := by
  let C := codeOf G hG
  have he : G=lattice C := exponent_two_classification G hG
    (finite_sparse_exponent_two_all G hG p hp ha hn)
  refine ⟨C,he,(actual_admissible_code p (by linarith) C).mp (he ▸ ha),?_⟩
  rw [he,lattice_index]

theorem sparse_index_iff_code_all (N r : ℕ) (p : ℝ) (hp : 1≤p)
    (hn : (N:ℝ)≤2*(2:ℝ)^p-1) :
    (∃ G : AddSubgroup (Space N),integerLattice N≤G ∧ admissible p G ∧ BinaryLattice.index G=2^r) ↔
      ∃ C : Submodule Bit (Vec N),Module.finrank Bit C=r ∧
        ∀ c∈C,c≠0→D p≤hamming c := by
  rw [←exponent_two_index_iff_code N r p (by linarith)]
  constructor
  · rintro ⟨G,hG,ha,hi⟩
    have hpos : 0<BinaryLattice.index G := by rw [hi]; positivity
    haveI : Finite (G ⧸ integersIn G) := Nat.finite_of_card_ne_zero hpos.ne'
    exact ⟨G,hG,finite_sparse_exponent_two_all G hG p hp ha hn,ha,hi⟩
  · rintro ⟨G,hG,_,ha,hi⟩
    exact ⟨G,hG,ha,hi⟩

end
end LowLattice
#print axioms LowLattice.sum_square
#print axioms LowLattice.dist_sq_exact
#print axioms LowLattice.scaled_first
#print axioms LowLattice.scaled_second
#print axioms LowLattice.power_interpolate
#print axioms LowLattice.low_scaled_power_sum
#print axioms LowLattice.low_normalized_power_sum
#print axioms LowLattice.low_zmod_power_sum
#print axioms LowLattice.dimension_low
#print axioms LowLattice.odd_order_excluded_low
#print axioms LowLattice.finite_sparse_exponent_two_all
#print axioms LowLattice.exact_sparse_griesmer_all
#print axioms LowLattice.sparse_binary_classification_all
#print axioms LowLattice.sparse_index_iff_code_all
