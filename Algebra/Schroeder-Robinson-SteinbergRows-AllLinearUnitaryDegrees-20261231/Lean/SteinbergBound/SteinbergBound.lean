import Mathlib.Tactic
namespace SteinbergBound
theorem choose2_double (n : ℕ) : 2*n.choose 2=n*(n-1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.choose_succ_succ,Nat.choose_one_right]
    cases n with
    | zero => decide
    | succ n =>
      simp only [Nat.succ_sub_succ_eq_sub,Nat.sub_zero] at ih ⊢
      nlinarith
theorem choose2_cast (n : ℕ) : (n.choose 2:ℚ)=(n:ℚ)*((n:ℚ)-1)/2 := by
  cases n with
  | zero => norm_num
  | succ n =>
    have h := congrArg (fun k : ℕ => (k:ℚ)) (choose2_double (n+1))
    push_cast at h
    push_cast
    linarith
theorem choose2_superadd (a b : ℕ) : a.choose 2+b.choose 2≤(a+b).choose 2 := by
  have h : (a.choose 2:ℚ)+(b.choose 2:ℚ)≤((a+b).choose 2:ℚ) := by
    rw [choose2_cast,choose2_cast,choose2_cast]
    push_cast
    nlinarith [mul_nonneg (show 0≤(a:ℚ) by positivity) (show 0≤(b:ℚ) by positivity)]
  exact_mod_cast h
theorem choose2_primary (d r : ℕ) : d*r.choose 2≤(d*r).choose 2 := by
  induction d with
  | zero => norm_num
  | succ d ih =>
    rw [Nat.succ_mul,Nat.succ_mul]
    exact (Nat.add_le_add_right ih _).trans (choose2_superadd _ _)
theorem choose2_sum {I : Type*} (S : Finset I) (m : I → ℕ) :
    (∑ i ∈ S,(m i).choose 2)≤(∑ i ∈ S,m i).choose 2 := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | insert i S hi ih =>
    rw [Finset.sum_insert hi,Finset.sum_insert hi]
    exact (Nat.add_le_add_left ih _).trans (choose2_superadd _ _)
theorem primary_superadd {I : Type*} (S : Finset I) (d r : I → ℕ) :
    (∑ i ∈ S,d i*(r i).choose 2)≤(∑ i ∈ S,d i*r i).choose 2 :=
  (Finset.sum_le_sum (fun i _ => choose2_primary (d i) (r i))).trans (choose2_sum S (fun i => d i*r i))
theorem majority_exponent_gap (n k : ℕ) (hk : k≤n) :
    n.choose 2-((n-k).choose 2+k.choose 2)=k*(n-k) := by
  have hn : (n.choose 2:ℚ)=((n:ℚ)*((n:ℚ)-1))/2 := choose2_cast n
  have h1 := choose2_cast (n-k)
  rw [Nat.cast_sub hk] at h1
  have h2 := choose2_cast k
  have hh : (n.choose 2:ℚ)=((n-k).choose 2:ℚ)+(k.choose 2:ℚ)+(k:ℚ)*((n:ℚ)-(k:ℚ)) := by nlinarith
  rw [← Nat.cast_sub hk] at hh
  have hh' : n.choose 2=(n-k).choose 2+k.choose 2+k*(n-k) := by exact_mod_cast hh
  omega
theorem majority_large_exponent (n k : ℕ) (hn : 6≤n) (hk : 2≤k) (hhalf : 2*k<n) :
    3*k≤k*(n-k-1) := by
  have h : 3≤n-k-1 := by omega
  simpa [Nat.mul_comm] using Nat.mul_le_mul_left k h
theorem majority_k_one (n : ℕ) (hn : 6≤n) : 4≤n-2 := by omega
theorem minority_gap {I : Type*} (S : Finset I) (d r : I → ℕ) (n : ℕ)
    (hsum : ∑ i ∈ S,d i*r i=n) (hr : ∀ i∈S, 2*r i≤n) :
    n^2≤4*(n.choose 2-(∑ i ∈ S,d i*(r i).choose 2)) := by
  have hsumQ : (∑ i ∈ S,(d i:ℚ)*(r i:ℚ))=(n:ℚ) := by exact_mod_cast hsum
  have hle : (∑ i ∈ S,(d i:ℚ)*(r i:ℚ)*((r i:ℚ)-1)/2) ≤
      (∑ i ∈ S,(d i:ℚ)*(r i:ℚ))*((n:ℚ)/2-1)/2 := by
    rw [Finset.sum_mul,Finset.sum_div]
    apply Finset.sum_le_sum
    intro i hi
    have hri : 2*(r i:ℚ)≤(n:ℚ) := by exact_mod_cast hr i hi
    have h := mul_le_mul_of_nonneg_left (show (r i:ℚ)-1≤(n:ℚ)/2-1 by linarith)
      (show 0≤(d i:ℚ)*(r i:ℚ) by positivity)
    linarith
  have hcast : (∑ i ∈ S,(d i:ℚ)*(r i:ℚ)*((r i:ℚ)-1)/2)=
      ((∑ i ∈ S,d i*(r i).choose 2:ℕ):ℚ) := by
    push_cast
    apply Finset.sum_congr rfl
    intro i _
    rw [choose2_cast]
    ring
  rw [hsumQ,hcast] at hle
  have hsN : (∑ i ∈ S,d i*(r i).choose 2)≤n.choose 2 := by rw [← hsum]; exact primary_superadd S d r
  have hh : (n:ℚ)^2≤4*((n.choose 2:ℚ)-((∑ i ∈ S,d i*(r i).choose 2:ℕ):ℚ)) := by
    rw [choose2_cast]
    nlinarith
  rw [← Nat.cast_sub hsN] at hh
  exact_mod_cast hh
theorem minority_gap_ceil {I : Type*} (S : Finset I) (d r : I → ℕ) (n : ℕ)
    (hsum : ∑ i ∈ S,d i*r i=n) (hr : ∀ i∈S, 2*r i≤n) :
    (n*n+3)/4≤n.choose 2-(∑ i ∈ S,d i*(r i).choose 2) := by
  have h := minority_gap S d r n hsum hr
  rw [pow_two] at h
  omega
theorem minority_large_gap (n : ℕ) (hn : 6≤n) : n+3≤(n*n+3)/4 := by
  apply (Nat.le_div_iff_mul_le (by decide : 0<4)).mpr
  nlinarith
theorem pow_lower (q a : ℚ) (ha : 0≤a) (hq : a≤q) (k : ℕ) : a^k≤q^k :=
  pow_le_pow_left₀ ha hq k
theorem large_majority_ratio (q : ℚ) (hq : 2≤q) :
    (q+1)*(1+1/q)*(1/q^4+(1/q^6)/(1-1/q^3))≤(9/2)*(1/16+1/56) := by
  have hq0 : 0<q := by linarith
  have ha : q+1≤(3/2)*q := by linarith
  have hb : 1+1/q≤3/2 := by
    have := (div_le_div_iff₀ hq0 (by norm_num : (0:ℚ)<2)).mpr (by linarith : (1:ℚ)*2≤1*q)
    linarith
  have hc : (q+1)*(1+1/q)≤(9/4)*q := by
    nlinarith [mul_le_mul ha hb (show 0≤1+1/q by positivity) (show 0≤(3/2)*q by positivity)]
  have hpow3 : (8:ℚ)≤q^3 := by have := pow_lower q 2 (by norm_num) hq 3; norm_num at this; exact this
  have hpow5 : (32:ℚ)≤q^5 := by have := pow_lower q 2 (by norm_num) hq 5; norm_num at this; exact this
  have hfrac : 1/q^3≤1/8 := (div_le_div_iff₀ (by positivity) (by norm_num)).mpr (by linarith)
  have hden : (7/8:ℚ)≤1-1/q^3 := by linarith
  have hden0 : 0<1-1/q^3 := by linarith
  have hterm1 : (q+1)*(1+1/q)/q^4≤9/32 := by
    apply (div_le_iff₀ (by positivity)).mpr
    nlinarith [mul_nonneg (sub_nonneg.mpr hpow3) hq0.le,show q^4=q*q^3 by ring]
  have hterm2 : (q+1)*(1+1/q)/(q^6*(1-1/q^3))≤9/112 := by
    apply (div_le_iff₀ (by positivity)).mpr
    have hh : (28:ℚ)≤q^5*(1-1/q^3) := by
      nlinarith [mul_le_mul hpow5 hden (by norm_num : (0:ℚ)≤7/8) (by positivity : 0≤q^5)]
    have hmul := mul_nonneg (sub_nonneg.mpr hh) hq0.le
    nlinarith [show q^6*(1-1/q^3)=q*(q^5*(1-1/q^3)) by ring]
  have he : (q+1)*(1+1/q)*(1/q^4+(1/q^6)/(1-1/q^3)) =
      (q+1)*(1+1/q)/q^4+(q+1)*(1+1/q)/(q^6*(1-1/q^3)) := by
    rw [mul_add,div_div]
    ring
  rw [he,show (9/2:ℚ)*(1/16+1/56)=81/224 by norm_num]
  linarith
theorem large_minority_ratio (q : ℚ) (hq : 2≤q) :
    (1+1/q)/q^3≤3/16 := by
  have hq0 : 0<q := by linarith
  have hb : 1+1/q≤3/2 := by
    have := (div_le_div_iff₀ hq0 (by norm_num : (0:ℚ)<2)).mpr (by linarith : (1:ℚ)*2≤1*q)
    linarith
  have hpow3 : (8:ℚ)≤q^3 := by have := pow_lower q 2 (by norm_num) hq 3; norm_num at this; exact this
  exact (div_le_div_iff₀ (by positivity) (by norm_num : (0:ℚ)<16)).mpr (by linarith)
theorem large_degree_ratio_lt_one (q : ℚ) (hq : 2≤q) :
    (q+1)*(1+1/q)*(1/q^4+(1/q^6)/(1-1/q^3))+(1+1/q)/q^3<1 := by
  have h1 := large_majority_ratio q hq
  have h2 := large_minority_ratio q hq
  have hc : (9/2:ℚ)*(1/16+1/56)=81/224 := by norm_num
  rw [hc] at h1
  linarith
theorem degree_five_ratio_lt_one (q : ℚ) (hq : 2≤q) :
    (q+1)*q/q^4+(q+1)^2*(q-1)/q^6+(q+1)/q^4<1 := by
  have hq0 : 0<q := by linarith
  have ha : q+1≤(3/2)*q := by linarith
  have hp2 : (4:ℚ)≤q^2 := by nlinarith
  have hp3 : (8:ℚ)≤q^3 := by have := pow_lower q 2 (by norm_num) hq 3; norm_num at this; exact this
  have hsq : (q+1)^2≤(9/4)*q^2 := by nlinarith [mul_self_le_mul_self (by positivity : 0≤q+1) ha]
  have h1 : (q+1)*q/q^4≤6/16 := by
    apply (div_le_iff₀ (by positivity)).mpr
    nlinarith [mul_le_mul_of_nonneg_right ha hq0.le,
      mul_nonneg (sub_nonneg.mpr hp2) (sq_nonneg q),show q^4=q^2*q^2 by ring]
  have h2 : (q+1)^2*(q-1)/q^6≤9/32 := by
    apply (div_le_iff₀ (by positivity)).mpr
    have hmul := mul_le_mul hsq (show q-1≤q by linarith) (by linarith : 0≤q-1) (by positivity : 0≤(9/4)*q^2)
    nlinarith [mul_nonneg (sub_nonneg.mpr hp3) (show 0≤q^3 by positivity),show q^6=q^3*q^3 by ring]
  have h3 : (q+1)/q^4≤3/16 := by
    apply (div_le_iff₀ (by positivity)).mpr
    nlinarith [mul_nonneg (sub_nonneg.mpr hp3) hq0.le,show q^4=q*q^3 by ring]
  linarith
theorem degree_four_ratio_lt_one (q : ℚ) (hq : 3≤q) :
    (q+1)*q/q^3+((q+1)*q/2)/q^4+(q+1)^2*(q-1)/q^5+
      (q^2-1)/(2*q^4)+(q+1)/q^3<1 := by
  have hq0 : 0<q := by linarith
  have ha : q+1≤(4/3)*q := by linarith
  have hp2 : (9:ℚ)≤q^2 := by nlinarith
  have hsq : (q+1)^2≤(16/9)*q^2 := by nlinarith [mul_self_le_mul_self (by positivity : 0≤q+1) ha]
  have h1 : (q+1)*q/q^3≤4/9 := by
    apply (div_le_iff₀ (by positivity)).mpr
    nlinarith [mul_le_mul_of_nonneg_right ha hq0.le,
      mul_nonneg (show 0≤q-3 by linarith) (sq_nonneg q)]
  have h2 : ((q+1)*q/2)/q^4≤6/81 := by
    apply (div_le_iff₀ (by positivity)).mpr
    nlinarith [mul_le_mul_of_nonneg_right ha hq0.le,
      mul_nonneg (sub_nonneg.mpr hp2) (sq_nonneg q)]
  have h3 : (q+1)^2*(q-1)/q^5≤16/81 := by
    apply (div_le_iff₀ (by positivity)).mpr
    have hmul := mul_le_mul hsq (show q-1≤q by linarith) (by linarith : 0≤q-1) (by positivity : 0≤(16/9)*q^2)
    nlinarith [mul_nonneg (sub_nonneg.mpr hp2) (show 0≤q^3 by positivity)]
  have h4 : (q^2-1)/(2*q^4)≤1/18 := by
    apply (div_le_iff₀ (by positivity)).mpr
    nlinarith [mul_nonneg (sub_nonneg.mpr hp2) (sq_nonneg q)]
  have h5 : (q+1)/q^3≤4/27 := by
    apply (div_le_iff₀ (by positivity)).mpr
    nlinarith [mul_nonneg (sub_nonneg.mpr hp2) hq0.le]
  linarith
theorem q2_GL4 (a b c : ℕ) (ha : a≤2) (hb : b≤4) (hc : c≤8) :
    a+b+c≤14 ∧ a+b+c<64 := by omega
theorem q2_SU4 (a b c d : ℕ) (ha : a≤16) (hb : b≤4) (hc : c≤2) (hd : d≤5) :
    a+b+c+d≤27 ∧ a+b+c+d<64 := by omega
theorem q2_GU4 (a b c d : ℕ) (ha : a≤48) (hb : b≤12) (hc : c≤6) (hd : d≤9) :
    a+b+c+d≤75 ∧ a+b+c+d<192 := by omega
theorem finite_geom_bound (r : ℚ) (hr0 : 0≤r) (hr1 : r<1) (n : ℕ) :
    (∑ j ∈ Finset.range n,r^j)≤1/(1-r) := by
  induction n with
  | zero => simp only [Finset.range_zero,Finset.sum_empty]; exact div_nonneg zero_le_one (sub_nonneg.mpr hr1.le)
  | succ n ih =>
    rw [Finset.sum_range_succ']
    simp only [pow_succ,pow_zero,← Finset.sum_mul]
    have h := mul_le_mul_of_nonneg_right ih hr0
    have he : (1/(1-r))*r+1=1/(1-r) := by
      field_simp [ne_of_gt (show 0<1-r by linarith)]
      ring
    linarith
theorem tail_geom_bound (r : ℚ) (hr0 : 0≤r) (hr1 : r<1) (S : Finset ℕ) (n : ℕ)
    (hS : ∀ k∈S, 2≤k ∧ k<n+2) :
    ∑ k ∈ S,r^k≤r^2/(1-r) := by
  have hsubset : S⊆Finset.range (n+2)\Finset.range 2 := by
    intro k hk
    obtain ⟨h1,h2⟩ := hS k hk
    exact Finset.mem_sdiff.mpr ⟨Finset.mem_range.mpr h2,by simp [Finset.mem_range]; omega⟩
  have h0 := Finset.sum_le_sum_of_subset_of_nonneg hsubset (f:=fun k => r^k) (fun k _ _ => by positivity)
  have hsub : Finset.range 2 ⊆ Finset.range (n+2) := by intro k hk; simp only [Finset.mem_range] at *; omega
  have hs := Finset.sum_sdiff_eq_sub (f:=fun k => r^k) hsub
  rw [show n+2=2+n by omega,Finset.sum_range_add] at hs
  have he : (∑ k ∈ Finset.range (n+2)\Finset.range 2,r^k)=r^2*(∑ k ∈ Finset.range n,r^k) := by
    rw [Finset.mul_sum]
    have hh : (∑ k ∈ Finset.range n,r^(2+k))=∑ k ∈ Finset.range n,r^2*r^k := by simp only [pow_add]
    rw [hh] at hs
    rw [show n+2=2+n by omega]
    linarith
  rw [he] at h0
  have hh := mul_le_mul_of_nonneg_left (finite_geom_bound r hr0 hr1 n) (show 0≤r^2 by positivity)
  rw [mul_one_div] at hh
  exact h0.trans hh
theorem tail_majority_sum (q : ℚ) (n : ℕ) (hq : 2≤q) (hn : 6≤n) (S : Finset ℕ)
    (hS : ∀ k∈S,2≤k ∧ 2*k<n) :
    ∑ k ∈ S,1/q^(k*(n-k-1))≤(1/q^6)/(1-1/q^3) := by
  have hq0 : 0<q := by linarith
  let r : ℚ := 1/q^3
  have hr0 : 0≤r := by dsimp [r]; positivity
  have hr1 : r<1 := by
    dsimp [r]
    apply (div_lt_iff₀ (by positivity)).mpr
    have h := pow_lower q 2 (by norm_num) hq 3
    norm_num at h
    linarith
  have hS' : ∀ k∈S,2≤k ∧ k<n+2 := by intro k hk; obtain ⟨h1,h2⟩ := hS k hk; omega
  have hb := tail_geom_bound r hr0 hr1 S n hS'
  have h1 : (∑ k ∈ S,1/q^(k*(n-k-1)))≤∑ k ∈ S,r^k := by
    apply Finset.sum_le_sum
    intro k hk
    obtain ⟨hk2,hhalf⟩ := hS k hk
    have he := majority_large_exponent n k hn hk2 hhalf
    dsimp [r]
    rw [one_div_pow,← pow_mul]
    exact one_div_le_one_div_of_le (by positivity)
      (pow_le_pow_right₀ (show 1≤q by linarith) he)
  dsimp [r] at hb
  rw [one_div_pow,← pow_mul] at hb
  norm_num only at hb
  exact h1.trans hb
theorem majority_sum (q : ℚ) (n : ℕ) (hq : 2≤q) (hn : 6≤n) (S : Finset ℕ)
    (hS : ∀ k∈S,1≤k ∧ 2*k<n) :
    ∑ k ∈ S,1/q^(k*(n-k-1))≤1/q^4+(1/q^6)/(1-1/q^3) := by
  have hq0 : 0<q := by linarith
  by_cases h1 : 1∈S
  · have hs := Finset.sum_erase_add S (fun k => 1/q^(k*(n-k-1))) h1
    have ht := tail_majority_sum q n hq hn (S.erase 1) (by
      intro k hk
      obtain ⟨hne,hmem⟩ := Finset.mem_erase.mp hk
      obtain ⟨hpos,hhalf⟩ := hS k hmem
      exact ⟨by omega,hhalf⟩)
    have hk : (1/q^(1*(n-1-1)):ℚ)≤1/q^4 := by
      apply one_div_le_one_div_of_le (by positivity)
      apply pow_le_pow_right₀ (by linarith : 1≤q)
      omega
    dsimp only at hs
    linarith
  · have ht := tail_majority_sum q n hq hn S (by
      intro k hk
      obtain ⟨hpos,hhalf⟩ := hS k hk
      have hne : k≠1 := by intro h; subst k; exact h1 hk
      exact ⟨by omega,hhalf⟩)
    linarith [show (0:ℚ)≤1/q^4 by positivity]
theorem all_large_degree_bound (q : ℚ) (n : ℕ) (hq : 2≤q) (hn : 6≤n)
    (S : Finset ℕ) (hS : ∀ k∈S,1≤k ∧ 2*k<n) (M R : ℚ)
    (hM : M≤(q+1)*(1+1/q)*(∑ k ∈ S,1/q^(k*(n-k-1))))
    (hR : R≤(1+1/q)/q^3) :
    M+R<1 := by
  have h1 := mul_le_mul_of_nonneg_left (majority_sum q n hq hn S hS)
    (show 0≤(q+1)*(1+1/q) by positivity)
  have h2 := large_degree_ratio_lt_one q hq
  linarith
theorem ratio_cancel_pow (q : ℚ) (hq : 1≤q) (e d N : ℕ) (h : e+d≤N) :
    q^e/q^N≤1/q^d := by
  have hpos : 0<q := by linarith
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  rw [← pow_add,one_mul]
  exact pow_le_pow_right₀ hq h
theorem large_majority_class_bound {α : Type*} (q : ℚ) (n : ℕ)
    (hq : 2≤q) (hn : 6≤n) (C : Finset α) (k e : α → ℕ) (K : Finset ℕ)
    (hmap : ∀ c∈C,k c∈K)
    (hK : ∀ j∈K,1≤j ∧ 2*j<n)
    (he : ∀ c∈C,e c+k c*(n-k c)≤n.choose 2)
    (hcount : ∀ j∈K, ((C.filter (fun c => k c=j)).card:ℚ)≤(q+1)*(1+1/q)*q^j) :
    ∑ c ∈ C,q^(e c)/q^(n.choose 2)≤
      (q+1)*(1+1/q)*(∑ j ∈ K,1/q^(j*(n-j-1))) := by
  classical
  have hq0 : 0<q := by linarith
  rw [← Finset.sum_fiberwise_of_maps_to hmap,Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j hj
  have hk := hK j hj
  have hfactor : j*(n-j)=j+j*(n-j-1) := by
    have hn' : n-j=1+(n-j-1) := by omega
    calc
      j*(n-j)=j*(1+(n-j-1)) := by rw [← hn']
      _ = _ := by ring
  calc
    _ ≤ ∑ _c ∈ C.filter (fun c => k c=j),1/q^(j*(n-j)) := by
      apply Finset.sum_le_sum
      intro c hc
      have hc' := Finset.mem_filter.mp hc
      have hep := he c hc'.1
      rw [hc'.2] at hep
      exact ratio_cancel_pow q (by linarith) _ _ _ hep
    _ = ((C.filter (fun c => k c=j)).card:ℚ)*(1/q^(j*(n-j))) := by simp
    _ ≤ ((q+1)*(1+1/q)*q^j)*(1/q^(j*(n-j))) :=
      mul_le_mul_of_nonneg_right (hcount j hj) (by positivity)
    _ = _ := by
      rw [hfactor,pow_add]
      field_simp
theorem large_minority_class_bound {α : Type*} (q : ℚ) (n : ℕ)
    (hq : 2≤q) (C : Finset α) (e : α → ℕ)
    (he : ∀ c∈C,e c+(n+3)≤n.choose 2)
    (hcount : (C.card:ℚ)≤(1+1/q)*q^n) :
    ∑ c ∈ C,q^(e c)/q^(n.choose 2)≤(1+1/q)/q^3 := by
  have hq0 : 0<q := by linarith
  calc
    _ ≤ ∑ _c ∈ C,1/q^(n+3) := Finset.sum_le_sum (fun c hc => ratio_cancel_pow q (by linarith) _ _ _ (he c hc))
    _ = (C.card:ℚ)*(1/q^(n+3)) := by simp
    _ ≤ ((1+1/q)*q^n)*(1/q^(n+3)) := mul_le_mul_of_nonneg_right hcount (by positivity)
    _ = _ := by rw [pow_add]; field_simp
theorem large_classes_total_bound {α : Type*} (q : ℚ) (n : ℕ) (hq : 2≤q) (hn : 6≤n)
    (CM CR : Finset α) (k e : α → ℕ) (K : Finset ℕ)
    (hmap : ∀ c∈CM,k c∈K) (hK : ∀ j∈K,1≤j ∧ 2*j<n)
    (heM : ∀ c∈CM,e c+k c*(n-k c)≤n.choose 2)
    (heR : ∀ c∈CR,e c+(n+3)≤n.choose 2)
    (hMcount : ∀ j∈K, ((CM.filter (fun c => k c=j)).card:ℚ)≤(q+1)*(1+1/q)*q^j)
    (hRcount : (CR.card:ℚ)≤(1+1/q)*q^n) :
    (∑ c ∈ CM,q^(e c)/q^(n.choose 2))+(∑ c ∈ CR,q^(e c)/q^(n.choose 2))<1 :=
  all_large_degree_bound q n hq hn K hK _ _
    (large_majority_class_bound q n hq hn CM k e K hmap hK heM hMcount)
    (large_minority_class_bound q n hq CR e heR hRcount)
theorem class_weight_lower {α : Type*} (C : Finset α) (w : α→ℝ) (v : α→ℚ)
    (h : ∀ c∈C, |w c|≤(v c:ℝ)) :
    -(∑ c∈C,(v c:ℝ))≤∑ c∈C,w c := by
  rw [← Finset.sum_neg_distrib]
  exact Finset.sum_le_sum (fun c hc => (abs_le.mp (h c hc)).1)
theorem large_real_row_positive {α : Type*} (q : ℚ) (n : ℕ) (hq : 2≤q) (hn : 6≤n)
    (CM CR : Finset α) (k e : α → ℕ) (K : Finset ℕ) (w : α→ℝ) (scalar : ℝ)
    (hmap : ∀ c∈CM,k c∈K) (hK : ∀ j∈K,1≤j ∧ 2*j<n)
    (heM : ∀ c∈CM,e c+k c*(n-k c)≤n.choose 2)
    (heR : ∀ c∈CR,e c+(n+3)≤n.choose 2)
    (hMcount : ∀ j∈K, ((CM.filter (fun c => k c=j)).card:ℚ)≤(q+1)*(1+1/q)*q^j)
    (hRcount : (CR.card:ℚ)≤(1+1/q)*q^n)
    (hwM : ∀ c∈CM, |w c|≤((q^(e c)/q^(n.choose 2):ℚ):ℝ))
    (hwR : ∀ c∈CR, |w c|≤((q^(e c)/q^(n.choose 2):ℚ):ℝ))
    (hs : 1≤scalar) :
    0<scalar+(∑ c∈CM,w c)+(∑ c∈CR,w c) := by
  have ht := large_classes_total_bound q n hq hn CM CR k e K hmap hK heM heR hMcount hRcount
  have htR : ((∑ c ∈ CM,q^(e c)/q^(n.choose 2):ℚ):ℝ)+
    ((∑ c ∈ CR,q^(e c)/q^(n.choose 2):ℚ):ℝ)<1 := by exact_mod_cast ht
  have hlM := class_weight_lower CM w (fun c => q^(e c)/q^(n.choose 2)) hwM
  have hlR := class_weight_lower CR w (fun c => q^(e c)/q^(n.choose 2)) hwR
  push_cast at htR hlM hlR
  linarith
end SteinbergBound

#print axioms SteinbergBound.choose2_double
#print axioms SteinbergBound.choose2_cast
#print axioms SteinbergBound.choose2_superadd
#print axioms SteinbergBound.choose2_primary
#print axioms SteinbergBound.choose2_sum
#print axioms SteinbergBound.primary_superadd
#print axioms SteinbergBound.majority_exponent_gap
#print axioms SteinbergBound.majority_large_exponent
#print axioms SteinbergBound.majority_k_one
#print axioms SteinbergBound.minority_gap
#print axioms SteinbergBound.minority_gap_ceil
#print axioms SteinbergBound.minority_large_gap
#print axioms SteinbergBound.pow_lower
#print axioms SteinbergBound.large_majority_ratio
#print axioms SteinbergBound.large_minority_ratio
#print axioms SteinbergBound.large_degree_ratio_lt_one
#print axioms SteinbergBound.degree_five_ratio_lt_one
#print axioms SteinbergBound.degree_four_ratio_lt_one
#print axioms SteinbergBound.q2_GL4
#print axioms SteinbergBound.q2_SU4
#print axioms SteinbergBound.q2_GU4
#print axioms SteinbergBound.finite_geom_bound
#print axioms SteinbergBound.tail_geom_bound
#print axioms SteinbergBound.tail_majority_sum
#print axioms SteinbergBound.majority_sum
#print axioms SteinbergBound.all_large_degree_bound
#print axioms SteinbergBound.ratio_cancel_pow
#print axioms SteinbergBound.large_majority_class_bound
#print axioms SteinbergBound.large_minority_class_bound
#print axioms SteinbergBound.large_classes_total_bound
#print axioms SteinbergBound.class_weight_lower
#print axioms SteinbergBound.large_real_row_positive
