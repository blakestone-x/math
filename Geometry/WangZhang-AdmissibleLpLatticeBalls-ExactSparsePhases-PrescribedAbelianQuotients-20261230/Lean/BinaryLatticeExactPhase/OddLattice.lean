import LatticeExclusion

namespace OddLattice
open BinaryLattice LatticeExclusion HongZhao
open scoped BigOperators
open Finset
noncomputable section

def dist (k j : ℕ) : ℝ := min (j:ℝ) (((2*k+1:ℕ):ℝ)-j)

theorem sum_linear (n : ℕ) : (∑ j∈range n,(j:ℝ)) = (n:ℝ)*(n-1)/2 := by
  induction n with
  | zero => norm_num
  | succ n ih =>
    rw [sum_range_succ,ih]
    push_cast
    ring

theorem dist_sum (k : ℕ) :
    ∑ j∈range (2*k+1),dist k j = (k:ℝ)*(k+1) := by
  have he : 2*k+1=(k+1)+k := by omega
  rw [he,sum_range_add]
  have h1 : ∑ j∈range (k+1),dist k j = ∑ j∈range (k+1),(j:ℝ) := by
    apply sum_congr rfl
    intro j hj
    rw [mem_range] at hj
    unfold dist
    rw [min_eq_left]
    push_cast
    have hj' : (j:ℝ)≤k := by exact_mod_cast (show j≤k by omega)
    linarith
  have h2 : ∑ j∈range k,dist k ((k+1)+j) = ∑ j∈range k,((k:ℝ)-j) := by
    apply sum_congr rfl
    intro j hj
    rw [mem_range] at hj
    unfold dist
    rw [min_eq_right]
    · push_cast; ring
    · push_cast
      have hj' : 0≤(j:ℝ) := by positivity
      linarith
  rw [h1,h2,sum_sub_distrib,sum_const,card_range,nsmul_eq_mul,sum_linear,sum_linear]
  push_cast
  ring

theorem dist_nonneg (k j : ℕ) (hj : j<2*k+1) : 0≤dist k j := by
  unfold dist
  apply le_min
  · positivity
  · have h : (j:ℝ)≤(2*k+1:ℕ) := by exact_mod_cast hj.le
    linarith

theorem dist_le (k j : ℕ) : dist k j≤k := by
  unfold dist
  by_cases h : j≤k
  · exact (min_le_left _ _).trans (by exact_mod_cast h)
  · apply (min_le_right _ _).trans
    push_cast
    have hh : (k:ℝ)+1≤j := by exact_mod_cast (show k+1≤j by omega)
    linarith

theorem dist_sq_sum (k : ℕ) :
    ∑ j∈range (2*k+1),dist k j^2 ≤ (k:ℝ)^2*(k+1) := by
  have h := sum_le_sum (s:=range (2*k+1)) (f:=fun j=>dist k j^2) (g:=fun j=>(k:ℝ)*dist k j)
    (fun j hj=>by nlinarith [dist_nonneg k j (mem_range.mp hj),dist_le k j])
  rw [←mul_sum,dist_sum] at h
  convert h using 1
  ring

theorem normalized_dist (k j : ℕ) (hj : j<2*k+1) :
    0≤dist k j / (2*k+1:ℝ) ∧ dist k j / (2*k+1:ℝ)≤1/2 := by
  have hpos : 0<(2*k+1:ℝ) := by positivity
  constructor
  · exact div_nonneg (dist_nonneg k j hj) hpos.le
  · rw [div_le_iff₀ hpos]
    linarith [dist_le k j]

theorem power_square_bound (p t : ℝ) (hp : 2≤p) (ht : 0≤t) (hu : t≤1/2) :
    t^p ≤ (1/2:ℝ)^(p-2) * t^2 := by
  by_cases hz : t=0
  · rw [hz,Real.zero_rpow (by linarith : p≠0)]
    simp
  · calc
      t^p = t^(p-2)*t^(2:ℝ) := by rw [←Real.rpow_add (lt_of_le_of_ne ht (Ne.symm hz))]; congr 1; ring
      _ ≤ (1/2:ℝ)^(p-2)*t^2 := by
        rw [Real.rpow_two]
        exact mul_le_mul_of_nonneg_right (Real.rpow_le_rpow ht hu (by linarith : 0≤p-2)) (sq_nonneg _)

theorem normalized_power_sum (k : ℕ) (hk : 0<k) (p : ℝ) (hp : 2≤p) :
    ∑ j∈range (2*k+1),(dist k j/(2*k+1:ℝ))^p ≤
      (2*k:ℝ)/(2*(2:ℝ)^p) := by
  let m : ℝ := 2*k+1
  have hm : 0<m := by dsimp [m]; positivity
  have hsum := sum_le_sum (s:=range (2*k+1))
    (f:=fun j=>(dist k j/m)^p)
    (g:=fun j=>(1/2:ℝ)^(p-2)*(dist k j/m)^2)
    (fun j hj=>power_square_bound p _ hp (normalized_dist k j (mem_range.mp hj)).1
      (normalized_dist k j (mem_range.mp hj)).2)
  simp_rw [div_pow,←mul_div_assoc] at hsum
  rw [←sum_div,←mul_sum] at hsum
  have hbound := dist_sq_sum k
  have hmul := mul_le_mul_of_nonneg_left hbound (Real.rpow_nonneg (by norm_num : (0:ℝ)≤1/2) (p-2))
  have hdiv := div_le_div_of_nonneg_right hmul (sq_nonneg m)
  have hk' : (0:ℝ)<k := by exact_mod_cast hk
  have hpow : (1/2:ℝ)^(p-2)=4/(2:ℝ)^p := by
    rw [Real.div_rpow (by norm_num) (by norm_num),Real.one_rpow,Real.rpow_sub (by norm_num : (0:ℝ)<2)]
    norm_num
  have pos : 0<(2:ℝ)^p := by positivity
  apply hsum.trans (hdiv.trans _)
  rw [hpow]
  apply (div_le_div_iff₀ (sq_pos_of_pos hm) (mul_pos (by norm_num) pos)).mpr
  field_simp
  dsimp [m]
  nlinarith

theorem centered_abs_dist (k : ℕ) (z : ℤ) (j : ℕ) (hj : j<2*k+1)
    (hmod : z%((2*k+1:ℕ):ℤ)=j) :
    |(centeredInt (2*k+1) z:ℝ)|=dist k j := by
  unfold centeredInt dist
  rw [hmod]
  by_cases h : j≤k
  · have hh : 2*(j:ℤ)≤((2*k+1:ℕ):ℤ) := by omega
    rw [if_pos hh,Int.cast_natCast,abs_of_nonneg (by positivity),min_eq_left]
    push_cast
    have hj' : (j:ℝ)≤k := by exact_mod_cast h
    linarith
  · have hh : ¬2*(j:ℤ)≤((2*k+1:ℕ):ℤ) := by omega
    rw [if_neg hh,Int.cast_sub,Int.cast_natCast,Int.cast_natCast,abs_of_nonpos,min_eq_right]
    · ring
    · push_cast
      have hj' : (k:ℝ)+1≤j := by exact_mod_cast (show k+1≤j by omega)
      linarith
    · have hj' : (j:ℝ)≤(2*k+1:ℕ) := by exact_mod_cast hj.le
      linarith

theorem reduced_abs_zmod (k : ℕ) (z : ℤ) [NeZero (2*k+1)] :
    |(centeredInt (2*k+1) z:ℝ)/(2*k+1:ℝ)| =
      dist k (z : ZMod (2*k+1)).val/(2*k+1:ℝ) := by
  rw [abs_div,abs_of_pos (by positivity : (0:ℝ)<2*k+1)]
  congr 1
  exact centered_abs_dist k z _ (ZMod.val_lt _) (ZMod.val_intCast z).symm

theorem zmod_power_sum (k : ℕ) (hk : 0<k) (p : ℝ) (hp : 2≤p)
    [Fact (2*k+1).Prime] (a : ZMod (2*k+1)) :
    ∑ t : ZMod (2*k+1), (dist k (t*a).val/(2*k+1:ℝ))^p ≤
      (2*k:ℝ)/(2*(2:ℝ)^p) := by
  by_cases ha : a=0
  · simp [ha,dist,min_eq_left (by positivity : (0:ℝ)≤2*k+1),Real.zero_rpow (by linarith : p≠0)]
    positivity
  · have heq := Equiv.sum_comp (Equiv.mulRight₀ a ha) (fun t : ZMod (2*k+1)=>(dist k t.val/(2*k+1:ℝ))^p)
    change (∑ t : ZMod (2*k+1), (dist k (t*a).val/(2*k+1:ℝ))^p) = _ at heq
    rw [heq]
    rw [←Equiv.sum_comp (ZMod.finEquiv (2*k+1)).toEquiv]
    change (∑ t : Fin (2*k+1),(dist k t.val/(2*k+1:ℝ))^p)≤_
    rw [Fin.sum_univ_eq_sum_range (fun j=>(dist k j/(2*k+1:ℝ))^p)]
    exact normalized_power_sum k hk p hp

theorem mul_representative {N : ℕ} (m : ℕ) (x : Space N) (z : Fin N→ℤ)
    (h : m • x=intVec z) (t : ℕ) : m • (t • x)=intVec (fun i=>(t:ℤ)*z i) := by
  funext i
  have hi := congrFun h i
  simp only [Pi.smul_apply,nsmul_eq_mul,intVec] at hi ⊢
  push_cast
  rw [←hi]
  change (m:ℝ)*((t:ℝ)*x i)=_
  ring

theorem odd_order_excluded {N : ℕ} (G : AddSubgroup (Space N)) (hG : integerLattice N≤G)
    (p : ℝ) (hp : 2≤p) (ha : admissible p G)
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
  have hsumlo : (2*k:ℝ) ≤ ∑ t : ZMod m,normPow p (y t) := by
    have hh : ∑ t : ZMod m,(if t=0 then (0:ℝ) else 1) ≤ ∑ t : ZMod m,normPow p (y t) :=
      sum_le_sum fun t _=>by
        split
        · simp_all [normPow,Real.zero_rpow (by linarith : p≠0)]
        · exact (hlarge t (by assumption)).le
    have hi : (∑ t : ZMod m,(if t=0 then (0:ℝ) else 1)) = (2*k:ℝ) := by
      rw [show (∑ t : ZMod m,(if t=0 then (0:ℝ) else 1)) =
        ∑ t : ZMod m,(1-(if t=0 then (1:ℝ) else 0)) by
        apply sum_congr rfl; intro t ht; split <;> simp_all]
      rw [sum_sub_distrib]
      simp [m,ZMod.card]
    rwa [hi] at hh
  have hsumhi : ∑ t : ZMod m,normPow p (y t) ≤ (N:ℝ)*((2*k:ℝ)/(2*(2:ℝ)^p)) := by
    unfold normPow
    rw [sum_comm]
    have hh : ∀ i : Fin N, ∑ t : ZMod m, |y t i|^p ≤ (2*k:ℝ)/(2*(2:ℝ)^p) := by
      intro i
      have he : ∀ t : ZMod m, |y t i|=dist k (t*(z i : ZMod m)).val/(2*k+1:ℝ) := by
        intro t
        change |(centeredInt (2*k+1) ((t.val:ℤ)*z i):ℝ)/(2*k+1:ℕ)|=_
        push_cast
        rw [reduced_abs_zmod,Int.cast_mul,Int.cast_natCast,ZMod.natCast_zmod_val]
      simp_rw [he]
      exact zmod_power_sum k hk p hp _
    exact (sum_le_sum fun i _=>hh i).trans_eq (by simp [nsmul_eq_mul])
  have hk' : (0:ℝ)<k := by exact_mod_cast hk
  have hp' : (0:ℝ)<2*(2:ℝ)^p := by positivity
  have hN : (N:ℝ)<2*(2:ℝ)^p := by linarith
  have hbad := mul_lt_mul_of_pos_right hN (div_pos (by positivity : 0<(2*k:ℝ)) hp')
  rw [show 2*(2:ℝ)^p*((2*k:ℝ)/(2*(2:ℝ)^p))=2*k by field_simp] at hbad
  linarith

theorem quotient_order_divisor {A : Type*} [AddCommGroup A] [Finite A]
    (x : A) (d : ℕ) (_hd : 0<d) (hdiv : d∣addOrderOf x) :
    addOrderOf ((addOrderOf x/d) • x)=d := by
  have hdiv' : addOrderOf x/d∣addOrderOf x := Nat.div_dvd_of_dvd hdiv
  rw [addOrderOf_nsmul,Nat.gcd_eq_right hdiv']
  have hm := Nat.div_mul_cancel hdiv
  have hpos : 0<addOrderOf x/d := by
    by_contra! h
    have h0 : addOrderOf x/d=0 := Nat.le_zero.mp h
    rw [h0,zero_mul] at hm
    exact (addOrderOf_pos x).ne' hm.symm
  exact (Nat.div_eq_of_eq_mul_left hpos (by simpa [Nat.mul_comm] using hm.symm))

theorem order_four_or_odd_prime {m : ℕ} (_hm : 0<m) (h : ¬m∣2) :
    4∣m ∨ ∃ q : ℕ, q.Prime ∧ q%2=1 ∧ q∣m := by
  by_cases hf : 4∣m
  · exact Or.inl hf
  · right
    have hnot : m≠1 := fun he=>h (he ▸ one_dvd 2)
    obtain ⟨q,hq,hqm⟩ := Nat.exists_prime_and_dvd hnot
    rcases hq.eq_two_or_odd with he|he
    · subst q
      obtain ⟨l,hl⟩ := hqm
      have hl1 : l≠1 := by
        intro he
        apply h
        rw [hl,he]
      obtain ⟨q,hq,hql⟩ := Nat.exists_prime_and_dvd hl1
      rcases hq.eq_two_or_odd with he|he
      · subst q
        obtain ⟨j,hj⟩ := hql
        apply False.elim
        apply hf
        use j
        omega
      · refine ⟨q,hq,he,?_⟩
        rw [hl]
        exact dvd_mul_of_dvd_right hql 2
    · exact ⟨q,hq,he,hqm⟩

theorem finite_sparse_exponent_two {N : ℕ} (G : AddSubgroup (Space N)) (hG : integerLattice N≤G)
    (p : ℝ) (hp : 2≤p) (ha : admissible p G)
    (hn : (N:ℝ)≤2*(2:ℝ)^p-1)
    [Finite (G ⧸ integersIn G)] :
    ∀ x∈G,(2:ℕ) • x∈integerLattice N := by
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
    apply odd_order_excluded G hG p hp ha hn k hk v v.property
    · rw [←hsmul,←addOrderOf_dvd_iff_nsmul_eq_zero,hvo,←hqeq]
    · intro t ht hmem
      have hh : q∣t.val := by
        rw [←hvo,addOrderOf_dvd_iff_nsmul_eq_zero,hsmul]
        exact hmem
      have hlt : t.val<q := by rw [hqeq]; exact ZMod.val_lt _
      have hv : t.val=0 := by
        exact Nat.eq_zero_of_dvd_of_lt hh hlt
      exact ht ((ZMod.val_eq_zero _).mp hv)

theorem exact_sparse_griesmer (N r : ℕ) (p : ℝ) (hp : 2≤p) (hr : 0<r)
    (hn : (N:ℝ)≤2*(2:ℝ)^p-1)
    (hL : r-1≤GriesmerAttain.ceilDiv (D p) (2^(r-1))) :
    (∃ G : AddSubgroup (Space N), integerLattice N≤G ∧ admissible p G ∧ index G=2^r) ↔
      GriesmerAttain.griesmer r (D p)≤N := by
  rw [←exact_exponent_two_griesmer N r p (by linarith) hr hL]
  constructor
  · rintro ⟨G,hG,ha,hi⟩
    have hpos : 0 < BinaryLattice.index G := by rw [hi]; positivity
    haveI : Finite (G ⧸ integersIn G) := Nat.finite_of_card_ne_zero hpos.ne'
    exact ⟨G,hG,finite_sparse_exponent_two G hG p hp ha hn,ha,hi⟩
  · rintro ⟨G,hG,_,ha,hi⟩
    exact ⟨G,hG,ha,hi⟩

/-- Every finite-index admissible integer overlattice in the sparse
range is literally a binary Construction-A lattice (p≥2). -/
theorem sparse_binary_classification {N : ℕ} (G : AddSubgroup (Space N))
    (hG : integerLattice N≤G) (p : ℝ) (hp : 2≤p)
    (ha : admissible p G) (hn : (N:ℝ)≤2*(2:ℝ)^p-1)
    [Finite (G ⧸ integersIn G)] :
    ∃ C : Submodule Bit (Vec N), G=lattice C ∧
      (∀ c∈C,c≠0→D p≤hamming c) ∧ BinaryLattice.index G=2^Module.finrank Bit C := by
  let C := codeOf G hG
  have he : G=lattice C := exponent_two_classification G hG
    (finite_sparse_exponent_two G hG p hp ha hn)
  refine ⟨C,he,(actual_admissible_code p (by linarith) C).mp (he ▸ ha),?_⟩
  rw [he,lattice_index]

theorem sparse_index_iff_code (N r : ℕ) (p : ℝ) (hp : 2≤p)
    (hn : (N:ℝ)≤2*(2:ℝ)^p-1) :
    (∃ G : AddSubgroup (Space N),integerLattice N≤G ∧ admissible p G ∧ BinaryLattice.index G=2^r) ↔
      ∃ C : Submodule Bit (Vec N),Module.finrank Bit C=r ∧
        ∀ c∈C,c≠0→D p≤hamming c := by
  rw [←exponent_two_index_iff_code N r p (by linarith)]
  constructor
  · rintro ⟨G,hG,ha,hi⟩
    have hpos : 0<BinaryLattice.index G := by rw [hi]; positivity
    haveI : Finite (G ⧸ integersIn G) := Nat.finite_of_card_ne_zero hpos.ne'
    exact ⟨G,hG,finite_sparse_exponent_two G hG p hp ha hn,ha,hi⟩
  · rintro ⟨G,hG,_,ha,hi⟩
    exact ⟨G,hG,ha,hi⟩

end
end OddLattice
#print axioms OddLattice.sum_linear
#print axioms OddLattice.dist_sum
#print axioms OddLattice.dist_nonneg
#print axioms OddLattice.dist_le
#print axioms OddLattice.dist_sq_sum
#print axioms OddLattice.normalized_dist
#print axioms OddLattice.power_square_bound
#print axioms OddLattice.normalized_power_sum
#print axioms OddLattice.centered_abs_dist
#print axioms OddLattice.reduced_abs_zmod
#print axioms OddLattice.zmod_power_sum
#print axioms OddLattice.mul_representative
#print axioms OddLattice.odd_order_excluded
#print axioms OddLattice.quotient_order_divisor
#print axioms OddLattice.order_four_or_odd_prime
#print axioms OddLattice.finite_sparse_exponent_two
#print axioms OddLattice.exact_sparse_griesmer
#print axioms OddLattice.sparse_binary_classification
#print axioms OddLattice.sparse_index_iff_code
