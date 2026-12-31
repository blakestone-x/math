import Mathlib.Tactic
namespace WeilParity
def X (b : ℕ) : ℕ → ℕ
  | 0 => 1
  | n+1 => X b n+3*n*X b (n-1)+b*n*(n-1)*X b (n-2)
termination_by n => n
def Y (b : ℕ) : ℕ → ℕ
  | 0 => 1
  | n+1 => 2*Y b n+(2*b+6)*n*(n-1)*Y b (n-2)+9*n*(n-1)*(n-2)*Y b (n-3)
termination_by n => n
def x (b n : ℕ) : ℚ := (X b n:ℚ)/(n.factorial:ℚ)
def y (b n : ℕ) : ℚ := (Y b n:ℚ)/(n.factorial:ℚ)
theorem x_nonneg (b n : ℕ) : 0≤x b n := by unfold x; positivity
theorem y_nonneg (b n : ℕ) : 0≤y b n := by unfold y; positivity
theorem small_X_mono (b n : ℕ) (hb : b=1 ∨ b=4) (hn : 7≤n) (hn9 : n≤9) :
    X b n≤n*X b (n-1) := by
  rcases hb with rfl|rfl <;> interval_cases n <;> norm_num [X,Y]
theorem small_scaled_parity (b n : ℕ) (hb : b=1 ∨ b=4) (hn : n≤9) :
    (if n%2=0 then X b n else 2*X b n)≤Y b n := by
  rcases hb with rfl|rfl <;> interval_cases n <;> norm_num [X,Y]
theorem x_rec (b n : ℕ) (hn : 3≤n) :
    (n:ℚ)*x b n=x b (n-1)+3*x b (n-2)+(b:ℚ)*x b (n-3) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [show 3+k=k+3 by omega]
  unfold x
  rw [show k+3=(k+2)+1 by omega, X]
  simp only [show k+2-1=k+1 by omega,show k+2-2=k by omega,
    show k+2+1-1=k+2 by omega,show k+2+1-2=k+1 by omega,
    show k+2+1-3=k by omega]
  simp only [Nat.factorial_succ]
  push_cast
  field_simp
  ring
theorem y_rec (b n : ℕ) (hn : 4≤n) :
    (n:ℚ)*y b n=2*y b (n-1)+(2*(b:ℚ)+6)*y b (n-3)+9*y b (n-4) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [show 4+k=k+4 by omega]
  unfold y
  rw [show k+4=(k+3)+1 by omega,Y]
  simp only [show k+3-1=k+2 by omega,show k+3-2=k+1 by omega,show k+3-3=k by omega,
    show k+3+1-1=k+3 by omega,show k+3+1-3=k+1 by omega,show k+3+1-4=k by omega]
  simp only [Nat.factorial_succ]
  push_cast
  field_simp
  ring
theorem small_parity (b n : ℕ) (hb : b=1 ∨ b=4) (hn : n≤9) :
    (if n%2=0 then x b n else 2*x b n)≤y b n := by
  have h := small_scaled_parity b n hb hn
  unfold x y
  split_ifs at h ⊢
  · exact div_le_div_of_nonneg_right (by exact_mod_cast h) (by positivity)
  · rw [← mul_div_assoc]
    exact div_le_div_of_nonneg_right (by exact_mod_cast h) (by positivity)
theorem small_mono (b n : ℕ) (hb : b=1 ∨ b=4) (hn : 7≤n) (hn9 : n≤9) :
    x b n≤x b (n-1) := by
  have h := small_X_mono b n hb hn hn9
  rw [show n=(n-1)+1 by omega]
  unfold x
  simp only [Nat.factorial_succ, Nat.add_sub_cancel]
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  have h' : (X b n:ℚ)≤(n:ℚ)*X b (n-1) := by exact_mod_cast h
  rw [show n-1+1=n by omega]
  push_cast
  nlinarith [mul_nonneg (sub_nonneg.mpr h') (show 0≤((n-1).factorial:ℚ) by positivity)]
theorem x_mono (b n : ℕ) (hb : b=1 ∨ b=4) (hn : 7≤n) :
    x b n≤x b (n-1) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn9 : n≤9
    · exact small_mono b n hb hn hn9
    have h10 : 10≤n := by omega
    have h1 := x_rec b n (by omega)
    have h2 := x_rec b (n-1) (by omega)
    have h3 := ih (n-1) (by omega) (by omega)
    have h4 := ih (n-2) (by omega) (by omega)
    have h5 := ih (n-3) (by omega) (by omega)
    simp only [show n-1-1=n-2 by omega,show n-2-1=n-3 by omega,show n-3-1=n-4 by omega,
      show n-1-2=n-3 by omega,show n-1-3=n-4 by omega] at h2 h3 h4 h5
    rw [Nat.cast_sub (by omega : 1≤n)] at h2
    push_cast at h2
    have hnon := x_nonneg b (n-1)
    have hcoef := mul_nonpos_of_nonneg_of_nonpos (show 0≤(b:ℚ) by positivity) (sub_nonpos.mpr h5)
    have hmul : (n:ℚ)*(x b n-x b (n-1))≤0 := by nlinarith
    exact sub_nonpos.mp (nonpos_of_mul_nonpos_right hmul (by positivity))
theorem core_domination (b n : ℕ) (hb : b=1 ∨ b=4) :
    (if n%2=0 then x b n else 2*x b n)≤y b n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn9 : n≤9
    · exact small_parity b n hb hn9
    have hn : 10≤n := by omega
    have h1 := x_rec b n (by omega)
    have h2 := y_rec b n (by omega)
    have h3 := ih (n-1) (by omega)
    have h4 := ih (n-3) (by omega)
    have h5 := y_nonneg b (n-4)
    have hmon := x_mono b (n-2) hb (by omega)
    rw [show n-2-1=n-3 by omega] at hmon
    have hx1 := x_nonneg b (n-1)
    have hx3 := x_nonneg b (n-3)
    have hcoef : 0≤2*(b:ℚ)+6 := by positivity
    by_cases he : n%2=0
    · have hodd1 : (n-1)%2≠0 := by omega
      have hodd3 : (n-3)%2≠0 := by omega
      simp [he,hodd1,hodd3] at h3 h4 ⊢
      have hm := mul_le_mul_of_nonneg_left h4 hcoef
      have hh := mul_nonneg (show 0≤(b:ℚ) by positivity) hx3
      have hc : (n:ℚ)*x b n≤(n:ℚ)*y b n := by nlinarith
      exact le_of_mul_le_mul_left hc (by positivity)
    · have he1 : (n-1)%2=0 := by omega
      have he3 : (n-3)%2=0 := by omega
      simp [he,he1,he3] at h3 h4 ⊢
      have hm := mul_le_mul_of_nonneg_left h4 hcoef
      have hc : (n:ℚ)*(2*x b n)≤(n:ℚ)*y b n := by nlinarith
      exact le_of_mul_le_mul_left hc (by positivity)
def weight (ρ : ℚ) (n : ℕ) : ℚ := if n%2=0 then 1 else ρ
def Dominates (ρ : ℚ) (f g : ℕ → ℚ) : Prop :=
  (∀ n, 0≤f n) ∧ ∀ n, weight ρ n*f n≤g n
theorem weight_ge_one (ρ : ℚ) (hρ : 1≤ρ) (n : ℕ) : 1≤weight ρ n := by
  unfold weight
  split_ifs <;> linarith
theorem weight_add (ρ : ℚ) (hρ : 1≤ρ) (a b : ℕ) :
    weight ρ (a+b)≤weight ρ a*weight ρ b := by
  unfold weight
  by_cases ha : a%2=0 <;> by_cases hb : b%2=0
  · have hab : (a+b)%2=0 := by omega
    simp [ha,hb,hab]
  · have hab : (a+b)%2≠0 := by omega
    simp [ha,hb,hab]
  · have hab : (a+b)%2≠0 := by omega
    simp [ha,hb,hab]
  · have hab : (a+b)%2=0 := by omega
    simp [ha,hb,hab]
    nlinarith [sq_nonneg (ρ-1)]
theorem dominates_nonneg (ρ : ℚ) (hρ : 1≤ρ) (f g : ℕ → ℚ) (h : Dominates ρ f g) :
    ∀ n, 0≤g n := by
  intro n
  exact (mul_nonneg (le_trans zero_le_one (weight_ge_one ρ hρ n)) (h.1 n)).trans (h.2 n)
def convolution (f g : ℕ → ℚ) (n : ℕ) : ℚ := ∑ i ∈ Finset.range (n+1), f i*g (n-i)
theorem convolution_nonneg (f g : ℕ → ℚ) (hf : ∀ n,0≤f n) (hg : ∀ n,0≤g n) :
    ∀ n, 0≤convolution f g n := by
  intro n
  unfold convolution
  exact Finset.sum_nonneg (fun i _ => mul_nonneg (hf i) (hg _))
theorem convolution_domination (ρ : ℚ) (hρ : 1≤ρ) (f F g G : ℕ → ℚ)
    (h1 : Dominates ρ f F) (h2 : Dominates ρ g G) :
    Dominates ρ (convolution f g) (convolution F G) := by
  refine ⟨convolution_nonneg f g h1.1 h2.1,?_⟩
  intro n
  unfold convolution
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  have hi' : i≤n := by have := Finset.mem_range.mp hi; omega
  have hw := weight_add ρ hρ i (n-i)
  rw [Nat.add_sub_of_le hi'] at hw
  have hprod := mul_le_mul_of_nonneg_right hw (mul_nonneg (h1.1 i) (h2.1 (n-i)))
  have hprod' := mul_le_mul (h1.2 i) (h2.2 (n-i))
    (mul_nonneg (le_trans zero_le_one (weight_ge_one ρ hρ _)) (h2.1 _))
    (dominates_nonneg ρ hρ f F h1 i)
  calc
    _ ≤ (weight ρ i*weight ρ (n-i))*(f i*g (n-i)) := hprod
    _ = (weight ρ i*f i)*(weight ρ (n-i)*g (n-i)) := by ring
    _ ≤ _ := hprod'
def delta (n : ℕ) : ℚ := if n=0 then 1 else 0
def cpow (f : ℕ → ℚ) : ℕ → ℕ → ℚ
  | 0 => delta
  | k+1 => convolution f (cpow f k)
theorem delta_domination (ρ : ℚ) : Dominates ρ delta delta := by
  constructor
  · intro n; unfold delta; split_ifs <;> norm_num
  · intro n; by_cases h : n=0 <;> simp [delta,weight,h]
theorem power_domination (ρ : ℚ) (hρ : 1≤ρ) (f F : ℕ → ℚ) (h : Dominates ρ f F) (k : ℕ) :
    Dominates ρ (cpow f k) (cpow F k) := by
  induction k with
  | zero => exact delta_domination ρ
  | succ k ih => exact convolution_domination ρ hρ f F _ _ h ih
theorem power_zero_below (f : ℕ → ℚ) (hf : f 0=0) (k n : ℕ) (h : n<k) :
    cpow f k n=0 := by
  induction k generalizing n with
  | zero => omega
  | succ k ih =>
    unfold cpow convolution
    apply Finset.sum_eq_zero
    intro i hi
    have hin : i≤n := by have := Finset.mem_range.mp hi; omega
    by_cases hzero : i=0
    · simp [hzero,hf]
    · rw [ih (n-i) (by omega),mul_zero]
def expCoeff (f : ℕ → ℚ) (n : ℕ) : ℚ :=
  ∑ k ∈ Finset.range (n+1), cpow f k n/(k.factorial:ℚ)
theorem exponential_domination (ρ : ℚ) (hρ : 1≤ρ) (f F : ℕ → ℚ) (h : Dominates ρ f F) :
    Dominates ρ (expCoeff f) (expCoeff F) := by
  constructor
  · intro n
    unfold expCoeff
    apply Finset.sum_nonneg
    intro k _
    exact div_nonneg ((power_domination ρ hρ f F h k).1 n) (by positivity)
  · intro n
    unfold expCoeff
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro k _
    rw [← mul_div_assoc]
    exact div_le_div_of_nonneg_right ((power_domination ρ hρ f F h k).2 n) (by positivity)
theorem core_as_domination (b : ℕ) (hb : b=1 ∨ b=4) : Dominates 2 (x b) (y b) := by
  refine ⟨x_nonneg b,?_⟩
  intro n
  have h := core_domination b n hb
  by_cases he : n%2=0 <;> simpa [weight,he] using h
theorem exceptional_product (b : ℕ) (hb : b=1 ∨ b=4) (f F : ℕ → ℚ) (h : Dominates 2 f F) :
    Dominates 2 (convolution (x b) f) (convolution (y b) F) :=
  convolution_domination 2 (by norm_num) (x b) (y b) f F (core_as_domination b hb) h
theorem exceptional_exp_product (b : ℕ) (hb : b=1 ∨ b=4) (f F : ℕ → ℚ) (h : Dominates 2 f F) :
    Dominates 2 (convolution (x b) (expCoeff f)) (convolution (y b) (expCoeff F)) :=
  exceptional_product b hb _ _ (exponential_domination 2 (by norm_num) f F h)
def signed (n : ℕ) : ℚ := if n%2=0 then 1 else -1
theorem trivial_row (a c : ℚ) (ha : 0<a) (hc : a≤c) (f F : ℕ → ℚ)
    (h : Dominates (c/a) f F) (n : ℕ) :
    0≤(a*F n+c*signed n*f n)/(a+c) := by
  have hρ : 1≤c/a := (le_div_iff₀ ha).mpr (by simpa using hc)
  have hF := dominates_nonneg (c/a) hρ f F h n
  have hh := h.2 n
  have hsum : 0<a+c := by linarith
  apply div_nonneg _ hsum.le
  by_cases he : n%2=0
  · simp [signed,he]
    exact add_nonneg (mul_nonneg ha.le hF) (mul_nonneg (ha.le.trans hc) (h.1 n))
  · simp [signed,he,weight] at hh ⊢
    have hmul := mul_le_mul_of_nonneg_left hh ha.le
    field_simp [ne_of_gt ha] at hmul
    nlinarith
theorem nontrivial_row (a c : ℚ) (ha : 0<a) (hc : a≤c) (f F : ℕ → ℚ)
    (h : Dominates (c/a) f F) (n : ℕ) :
    0≤a*(F n-signed n*f n)/(a+c) := by
  have hρ : 1≤c/a := (le_div_iff₀ ha).mpr (by simpa using hc)
  have hF := dominates_nonneg (c/a) hρ f F h n
  have hh := h.2 n
  have hsum : 0<a+c := by linarith
  apply div_nonneg (mul_nonneg ha.le _) hsum.le
  by_cases he : n%2=0
  · simp [signed,he,weight] at hh ⊢
    exact hh
  · simp [signed,he]
    exact add_nonneg hF (h.1 n)
theorem pair_log_algebra (q k : ℚ) (hk : k≠0) :
    (-q-1)/k+(q^2-1)/(2*k)=(q^2-2*q-3)/(2*k) := by
  field_simp
  ring
theorem pair_log_nonneg (Q k : ℚ) (hQ : 3≤Q) (hk : 0<k) :
    0≤(-Q-1)/k+(Q^2-1)/(2*k) := by
  rw [pair_log_algebra Q k (ne_of_gt hk)]
  apply div_nonneg _ (by positivity)
  nlinarith [mul_nonneg (sub_nonneg.mpr hQ) (show 0≤Q+1 by linarith)]
theorem pair_log_exception :
    ((-2-1)/1+(2^2-1)/(2*1):ℚ)= -(3/2) := by norm_num
theorem fourth_log_spare :
    ((-2-1)/1+(2^2-1)/(2*1)+(2^4-1)/4:ℚ)=9/4 := by norm_num
theorem odd_power_compensation (k : ℕ) (hk : 3≤k) :
    (3/2:ℚ)≤((2:ℚ)^(2*k)-2*(2:ℚ)^k-3)/(2*(k:ℚ)) := by
  have hp : ∀ m : ℕ, ((m+3:ℕ):ℚ)+5≤(2:ℚ)^(m+3) := by
    intro m
    induction m with
    | zero => norm_num
    | succ m ih =>
      rw [show m+1+3=m+3+1 by omega,pow_succ]
      push_cast at ih ⊢
      nlinarith
  have hn : (k:ℚ)+5≤(2:ℚ)^k := by
    have := hp (k-3)
    rwa [show k-3+3=k by omega] at this
  rw [show 2*k=k*2 by omega,pow_mul]
  apply (le_div_iff₀ (by positivity)).mpr
  have h1 : (k:ℚ)+2≤(2:ℚ)^k-3 := by linarith
  have h2 : (3:ℚ)≤(2:ℚ)^k+1 := by linarith [show (3:ℚ)≤k by exact_mod_cast hk]
  have hmul := mul_le_mul h1 h2 (by positivity : 0≤(3:ℚ)) (by linarith : 0≤(2:ℚ)^k-3)
  nlinarith
def logTerm (q : ℚ) (k : ℕ) : ℚ :=
  (if k%2=0 then q^k-1 else -q^k-1)/(k:ℚ)
def odds (S : Finset ℕ) : Finset ℕ := S.filter (fun k => k%2≠0)
def doubledOdds (S : Finset ℕ) : Finset ℕ := (odds S).image (fun k => 2*k)
def leftover (S : Finset ℕ) : Finset ℕ := S\(odds S∪doubledOdds S)
theorem paired_log_sum (q : ℚ) (S : Finset ℕ)
    (hS : ∀ k∈S, k%2≠0 → 2*k∈S) :
    ∑ k ∈ S, logTerm q k =
      (∑ k ∈ odds S, (logTerm q k+logTerm q (2*k))) + ∑ k ∈ leftover S,logTerm q k := by
  have hsub : odds S ∪ doubledOdds S ⊆ S := by
    intro k hk
    rcases Finset.mem_union.mp hk with hk|hk
    · exact (Finset.mem_filter.mp hk).1
    · obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hk
      exact hS i (Finset.mem_filter.mp hi).1 (Finset.mem_filter.mp hi).2
  have hd : Disjoint (odds S) (doubledOdds S) := by
    apply Finset.disjoint_left.mpr
    intro k hk hk'
    obtain ⟨i,_,hi⟩ := Finset.mem_image.mp hk'
    have hodd := (Finset.mem_filter.mp hk).2
    omega
  have he := Finset.sum_sdiff (f:=logTerm q) hsub
  rw [Finset.sum_union hd,show (∑ k ∈ doubledOdds S, logTerm q k)=∑ k ∈ odds S,logTerm q (2*k) by
    unfold doubledOdds
    apply Finset.sum_image
    intro a _ b _ h
    change 2*a=2*b at h
    omega] at he
  unfold leftover
  rw [Finset.sum_add_distrib]
  linarith
theorem pair_term_nonneg (q : ℚ) (k : ℕ) (hodd : k%2≠0) (hq : 3≤q^k) :
    0≤logTerm q k+logTerm q (2*k) := by
  have he : (2*k)%2=0 := by omega
  unfold logTerm
  simp only [if_neg hodd,if_pos he, Nat.cast_mul,Nat.cast_ofNat]
  rw [show 2*k=k*2 by omega,pow_mul]
  exact pair_log_nonneg (q^k) k hq (by exact_mod_cast (show 0<k by omega))
theorem leftover_nonneg (q : ℚ) (hq : 1≤q) (S : Finset ℕ) :
    ∀ k∈leftover S,0≤logTerm q k := by
  intro k hk
  have he : k%2=0 := by
    by_contra h
    have hs := Finset.mem_sdiff.mp hk
    apply hs.2
    exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hs.1,h⟩)
  unfold logTerm
  rw [if_pos he]
  apply div_nonneg _ (by positivity)
  exact sub_nonneg.mpr (one_le_pow₀ hq)
theorem paired_log_nonnegative (q : ℚ) (S : Finset ℕ) (hq : 1≤q)
    (hS : ∀ k∈S, k%2≠0 → 2*k∈S)
    (hqpow : ∀ k∈odds S,3≤q^k) :
    0≤∑ k ∈ S, logTerm q k := by
  rw [paired_log_sum q S hS]
  exact add_nonneg (Finset.sum_nonneg (fun k hk => pair_term_nonneg q k
    (Finset.mem_filter.mp hk).2 (hqpow k hk))) (Finset.sum_nonneg (leftover_nonneg q hq S))
theorem large_q_log_nonneg (q : ℚ) (S : Finset ℕ) (hq : 3≤q)
    (hS : ∀ k∈S,k%2≠0 → 2*k∈S) :
    0≤∑ k ∈ S,logTerm q k := by
  apply paired_log_nonnegative q S (by linarith) hS
  intro k hk
  have hodd := (Finset.mem_filter.mp hk).2
  have hpow := pow_le_pow_right₀ (show 1≤q by linarith) (show 1≤k by omega)
  rw [pow_one] at hpow
  exact hq.trans hpow
theorem q2_pair_all_but_one (k : ℕ) (hodd : k%2≠0) (hne : k≠1) :
    (3/2:ℚ)≤logTerm 2 k+logTerm 2 (2*k) := by
  have he : (2*k)%2=0 := by omega
  unfold logTerm
  simp only [if_neg hodd,if_pos he,Nat.cast_mul,Nat.cast_ofNat]
  rw [show 2*k=k*2 by omega,pow_mul]
  rw [pair_log_algebra _ _ (by exact_mod_cast (show k≠0 by omega))]
  rw [← pow_mul,show k*2=2*k by omega]
  exact odd_power_compensation k (by omega)
theorem q2_pair_one : logTerm 2 1+logTerm 2 (2*1)= -(3/2) := by norm_num [logTerm]
theorem q2_log_nonneg (S : Finset ℕ)
    (hS : ∀ k∈S,k%2≠0 → 2*k∈S)
    (hcase : 1∉S ∨ 4∈S ∨ ∃ k∈S,k%2≠0 ∧ k≠1) :
    0≤∑ k ∈ S,logTerm 2 k := by
  rw [paired_log_sum 2 S hS]
  have hrem := Finset.sum_nonneg (leftover_nonneg 2 (by norm_num) S)
  by_cases h1 : 1∈odds S
  · have hs1 := Finset.sum_erase_add (odds S) (fun k => logTerm 2 k+logTerm 2 (2*k)) h1
    dsimp only at hs1
    rw [q2_pair_one] at hs1
    have hnon : ∀ k∈(odds S).erase 1,0≤logTerm 2 k+logTerm 2 (2*k) := by
      intro k hk
      exact (by norm_num : (0:ℚ)≤3/2).trans (q2_pair_all_but_one k
        (Finset.mem_filter.mp (Finset.mem_erase.mp hk).2).2 (Finset.mem_erase.mp hk).1)
    have hsum := Finset.sum_nonneg hnon
    rcases hcase with hn|h4|⟨k,hk,hodd,hne⟩
    · exact False.elim (hn (Finset.mem_filter.mp h1).1)
    · have hl4 : 4∈leftover S := by
        apply Finset.mem_sdiff.mpr
        refine ⟨h4,?_⟩
        intro he
        rcases Finset.mem_union.mp he with ho|hd
        · have := (Finset.mem_filter.mp ho).2
          omega
        · obtain ⟨i,hi,hei⟩ := Finset.mem_image.mp hd
          have := (Finset.mem_filter.mp hi).2
          omega
      have hh := Finset.single_le_sum (leftover_nonneg 2 (by norm_num) S) hl4
      have hv : logTerm 2 4=15/4 := by norm_num [logTerm]
      rw [hv] at hh
      linarith
    · have he : k∈(odds S).erase 1 := Finset.mem_erase.mpr ⟨hne,Finset.mem_filter.mpr ⟨hk,hodd⟩⟩
      have hh := Finset.single_le_sum hnon he
      have hp := q2_pair_all_but_one k hodd hne
      linarith
  · have hsum : 0≤∑ k ∈ odds S, (logTerm 2 k+logTerm 2 (2*k)) := by
      apply Finset.sum_nonneg
      intro k hk
      exact (by norm_num : (0:ℚ)≤3/2).trans (q2_pair_all_but_one k
        (Finset.mem_filter.mp hk).2 (by intro he; subst k; exact h1 hk))
    linarith
end WeilParity

#print axioms WeilParity.x_nonneg
#print axioms WeilParity.y_nonneg
#print axioms WeilParity.small_X_mono
#print axioms WeilParity.small_scaled_parity
#print axioms WeilParity.x_rec
#print axioms WeilParity.y_rec
#print axioms WeilParity.small_parity
#print axioms WeilParity.small_mono
#print axioms WeilParity.x_mono
#print axioms WeilParity.core_domination
#print axioms WeilParity.weight_ge_one
#print axioms WeilParity.weight_add
#print axioms WeilParity.dominates_nonneg
#print axioms WeilParity.convolution_nonneg
#print axioms WeilParity.convolution_domination
#print axioms WeilParity.delta_domination
#print axioms WeilParity.power_domination
#print axioms WeilParity.power_zero_below
#print axioms WeilParity.exponential_domination
#print axioms WeilParity.core_as_domination
#print axioms WeilParity.exceptional_product
#print axioms WeilParity.exceptional_exp_product
#print axioms WeilParity.trivial_row
#print axioms WeilParity.nontrivial_row
#print axioms WeilParity.pair_log_algebra
#print axioms WeilParity.pair_log_nonneg
#print axioms WeilParity.pair_log_exception
#print axioms WeilParity.fourth_log_spare
#print axioms WeilParity.odd_power_compensation
#print axioms WeilParity.paired_log_sum
#print axioms WeilParity.pair_term_nonneg
#print axioms WeilParity.leftover_nonneg
#print axioms WeilParity.paired_log_nonnegative
#print axioms WeilParity.large_q_log_nonneg
#print axioms WeilParity.q2_pair_all_but_one
#print axioms WeilParity.q2_pair_one
#print axioms WeilParity.q2_log_nonneg
