import TupleDeletion
import DeepestScalar
namespace CaputoTuple
theorem ratio_nonneg (a m d : ℕ) : 0≤ratio a m d := by unfold ratio; positivity
theorem ratio_power_bound (a m d : ℕ) (hd : d≤m) :
    ratio a m d≤(((a+d:ℕ):ℝ)/((m-d+1:ℕ):ℝ))^d := by
  induction d with
  | zero => simp [ratio]
  | succ d ih =>
    have hdm : d<m := by omega
    have hden : (0:ℝ)<((m-d:ℕ):ℝ) := by exact_mod_cast Nat.sub_pos_of_lt hdm
    have hden' : (0:ℝ)<((m-d+1:ℕ):ℝ) := by positivity
    have hdiff : m-(d+1)+1=m-d := by omega
    have hb : ((a+d:ℕ):ℝ)/((m-d+1:ℕ):ℝ)≤((a+d+1:ℕ):ℝ)/((m-d:ℕ):ℝ) := by
      apply (div_le_div_iff₀ hden' hden).2
      push_cast
      nlinarith [show (0:ℝ)≤((m-d:ℕ):ℝ) by positivity,show (0:ℝ)≤a by positivity,show (0:ℝ)≤d by positivity]
    rw [ratio_succ _ _ _ hdm,hdiff,←Nat.add_assoc,pow_succ]
    calc
      _ ≤ ((a+d+1:ℕ):ℝ)/((m-d:ℕ):ℝ)*((((a+d:ℕ):ℝ)/((m-d+1:ℕ):ℝ))^d) :=
        mul_le_mul_of_nonneg_left (ih hdm.le) (by positivity)
      _ ≤ ((a+d+1:ℕ):ℝ)/((m-d:ℕ):ℝ)*((((a+d+1:ℕ):ℝ)/((m-d:ℕ):ℝ))^d) :=
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hb _) (by positivity)
      _ = _ := mul_comm _ _
noncomputable def generalRay (n j m d : ℕ) : ℝ :=
  1-(n:ℝ)*(d:ℝ)*((m:ℝ)-d)/((j:ℝ)*((n:ℝ)-j)*(m:ℝ))
theorem generalRay_decompose {n j m d : ℕ} (hj : 0<j) (hnj : j<n) (hm : 0<m) :
    generalRay n j m d=((j:ℝ)-d)*((n:ℝ)-j)/((j:ℝ)*(n:ℝ))+
      ((n:ℝ)-m-j+d)*(j:ℝ)/(((n:ℝ)-j)*(n:ℝ))+
      (((n:ℝ)*d-(j:ℝ)*m)^2)/((j:ℝ)*((n:ℝ)-j)*(n:ℝ)*(m:ℝ)) := by
  unfold generalRay
  have hj' : (0:ℝ)<j := by exact_mod_cast hj
  have hnj' : (j:ℝ)<n := by exact_mod_cast hnj
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  have hn' : (0:ℝ)<n := by linarith
  field_simp [show (n:ℝ)-j≠0 by linarith]
  ring
theorem generalRay_outside {n j k m d : ℕ} (hkm : n=k+m) (hjk : j≤k)
    (hj : 0<j) (hnj : j<n) (hm : 0<m) :
    ((j:ℝ)-d)*((n:ℝ)-j)/((j:ℝ)*(n:ℝ))≤generalRay n j m d := by
  rw [generalRay_decompose hj hnj hm]
  have hj' : (0:ℝ)<j := by exact_mod_cast hj
  have hnj' : (j:ℝ)<n := by exact_mod_cast hnj
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  have hn' : (0:ℝ)<n := by linarith
  have hkm' : (n:ℝ)=(k:ℝ)+m := by exact_mod_cast hkm
  have hjk' : (j:ℝ)≤k := by exact_mod_cast hjk
  have ha : 0≤((n:ℝ)-m-j+d) := by linarith [show (0:ℝ)≤d by positivity]
  have hsub : 0<(n:ℝ)-j := by linarith
  have h1 : 0≤((n:ℝ)-m-j+d)*(j:ℝ)/(((n:ℝ)-j)*(n:ℝ)) := by positivity
  have h2 : 0≤(((n:ℝ)*d-(j:ℝ)*m)^2)/((j:ℝ)*((n:ℝ)-j)*(n:ℝ)*(m:ℝ)) := by positivity
  linarith
theorem generalRay_full_deficit {n j k m : ℕ} (hkm : n=k+m) (hj : 0<j) (hnj : j<n) (hm : 0<m) :
    generalRay n j m j=(j:ℝ)*(k:ℝ)/(((n:ℝ)-j)*(m:ℝ)) := by
  unfold generalRay
  have hj' : (0:ℝ)<j := by exact_mod_cast hj
  have hnj' : (j:ℝ)<n := by exact_mod_cast hnj
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  have hkm' : (n:ℝ)=(k:ℝ)+m := by exact_mod_cast hkm
  field_simp [show (n:ℝ)-j≠0 by linarith]
  rw [hkm']
  ring
theorem high_deficiency_comparison {n j k m d K : ℕ} (hK : 3≤K) (hn : 2*K^2≤n)
    (hj : 3≤j) (hjk : j≤k) (hkK : k≤K) (hkm : n=k+m) (hdj : d≤j) (hdm : d≤m) :
    ratio (k-j) m d≤generalRay n j m d := by
  have hK' : (3:ℝ)≤K := by exact_mod_cast hK
  have hj' : (3:ℝ)≤j := by exact_mod_cast hj
  have hjk' : (j:ℝ)≤k := by exact_mod_cast hjk
  have hkK' : (k:ℝ)≤K := by exact_mod_cast hkK
  have hn' : (2:ℝ)*(K:ℝ)^2≤n := by exact_mod_cast hn
  have hn6 : (6:ℝ)*(K:ℝ)≤n := by nlinarith
  have hkm' : (n:ℝ)=(k:ℝ)+m := by exact_mod_cast hkm
  have hN : (0:ℝ)<n := by linarith
  have hM : (0:ℝ)<m := by linarith
  have hJ : (j:ℝ)<n := by linarith
  have hMnat : 0<m := by exact_mod_cast hM
  have hJnat : j<n := by exact_mod_cast hJ
  have hdj' : (d:ℝ)≤j := by exact_mod_cast hdj
  have hD : (0:ℝ)≤d := by positivity
  by_cases hz : d=0
  · simp [hz,ratio,generalRay]
  have hD1 : 1≤d := by omega
  have hbase := ratio_power_bound (k-j) m d hdm
  have hbase1 : (((k-j+d:ℕ):ℝ)/((m-d+1:ℕ):ℝ))≤(K:ℝ)/((n:ℝ)-2*K+1) := by
    rw [Nat.cast_add,Nat.cast_sub hjk,Nat.cast_add,Nat.cast_sub hdm,Nat.cast_one]
    have hden : (0:ℝ)<(n:ℝ)-2*K+1 := by linarith
    have hden' : (0:ℝ)<(m:ℝ)-d+1 := by linarith
    apply (div_le_div_iff₀ hden' hden).2
    have h1 : (k:ℝ)-j+d≤K := by linarith
    have h2 : (n:ℝ)-2*K+1≤(m:ℝ)-d+1 := by linarith
    exact mul_le_mul h1 h2 hden.le (by positivity)
  have hq : (K:ℝ)/((n:ℝ)-2*K+1)≤1 := by
    apply (div_le_iff₀ (by linarith)).2
    linarith
  by_cases hdlt : d<j
  · have hsub : 1≤(j:ℝ)-d := by
      have h : (d:ℝ)+1≤j := by exact_mod_cast (show d+1≤j by omega)
      linarith
    have h1 : ratio (k-j) m d≤(K:ℝ)/((n:ℝ)-2*K+1) := hbase.trans
      ((pow_le_pow_left₀ (by positivity) hbase1 _).trans (by simpa using pow_le_pow_of_le_one (div_nonneg (by positivity) (by linarith) : 0≤(K:ℝ)/((n:ℝ)-2*K+1)) hq hD1))
    have hcomp : (K:ℝ)/((n:ℝ)-2*K+1)≤((n:ℝ)-K)/((K:ℝ)*(n:ℝ)) := by
      apply (div_le_div_iff₀ (by linarith) (by positivity)).2
      have ha : (5/6:ℝ)*n≤(n:ℝ)-K := by linarith
      have hb : (2/3:ℝ)*n≤(n:ℝ)-2*K+1 := by linarith
      have hc := mul_le_mul ha hb (by positivity : 0≤(2/3:ℝ)*n) (by linarith : 0≤(n:ℝ)-K)
      have hd := mul_le_mul_of_nonneg_right hn' hN.le
      nlinarith
    have hR : ((n:ℝ)-K)/((K:ℝ)*(n:ℝ))≤(((j:ℝ)-d)*((n:ℝ)-j))/((j:ℝ)*(n:ℝ)) := by
      apply (div_le_div_iff₀ (by positivity) (by positivity)).2
      have h1 : (n:ℝ)-K≤(n:ℝ)-j := by linarith
      have h2 : (j:ℝ)*((n:ℝ)-K)≤(K:ℝ)*((n:ℝ)-j) := mul_le_mul (hjk'.trans hkK') h1 (by linarith) (by positivity)
      have h3 : (K:ℝ)*((n:ℝ)-j)≤((j:ℝ)-d)*((K:ℝ)*((n:ℝ)-j)) := le_mul_of_one_le_left (mul_nonneg (by positivity) (by linarith)) hsub
      have h4 := mul_le_mul_of_nonneg_right (h2.trans h3) hN.le
      nlinarith
    exact h1.trans (hcomp.trans (hR.trans (generalRay_outside hkm hjk (by omega) hJnat hMnat)))
  have he : d=j := by omega
  subst d
  rw [generalRay_full_deficit hkm (by omega) hJnat hMnat]
  have hbase2 : (((k-j+j:ℕ):ℝ)/((m-j+1:ℕ):ℝ))≤(3*(k:ℝ))/(2*(n:ℝ)) := by
    rw [Nat.sub_add_cancel hjk,Nat.cast_add,Nat.cast_sub hdm,Nat.cast_one]
    apply (div_le_div_iff₀ (by linarith) (by positivity)).2
    have hden : (2/3:ℝ)*n≤(m:ℝ)-j+1 := by linarith
    have h1 := mul_le_mul_of_nonneg_left hden (show 0≤3*(k:ℝ) by positivity)
    nlinarith
  have hq2 : 3*(k:ℝ)/(2*(n:ℝ))≤1 := by apply (div_le_iff₀ (by positivity)).2; linarith
  have hpow : ratio (k-j) m j≤(3*(k:ℝ)/(2*(n:ℝ)))^3 := hbase.trans
    ((pow_le_pow_left₀ (by positivity) hbase2 _).trans (pow_le_pow_of_le_one (by positivity) hq2 hj))
  have hsmall : (3*(k:ℝ)/(2*(n:ℝ)))^3≤(j:ℝ)*(k:ℝ)/(n:ℝ)^2 := by
    have hksq : (2:ℝ)*(k:ℝ)^2≤n := by
      have h := pow_le_pow_left₀ (show 0≤(k:ℝ) by positivity) hkK' 2
      linarith
    have hh : 27*(k:ℝ)^3≤8*(j:ℝ)*(k:ℝ)*(n:ℝ) := by
      have h1 := mul_le_mul_of_nonneg_right hksq (show 0≤(27/2:ℝ)*(k:ℝ) by positivity)
      have h2 := mul_le_mul_of_nonneg_right hj' (show 0≤8*(k:ℝ)*(n:ℝ) by positivity)
      nlinarith
    field_simp
    nlinarith
  have hR : (j:ℝ)*(k:ℝ)/(n:ℝ)^2≤(j:ℝ)*(k:ℝ)/(((n:ℝ)-j)*(m:ℝ)) := by
    apply (div_le_div_iff₀ (by positivity) (mul_pos (sub_pos.mpr hJ) hM)).2
    have h := mul_le_mul (show (n:ℝ)-j≤n by linarith) (show (m:ℝ)≤n by linarith) hM.le hN.le
    exact mul_le_mul_of_nonneg_left (by simpa [pow_two] using h) (by positivity)
  exact hpow.trans (hsmall.trans hR)
end CaputoTuple

#print axioms CaputoTuple.ratio_nonneg
#print axioms CaputoTuple.ratio_power_bound
#print axioms CaputoTuple.generalRay
#print axioms CaputoTuple.generalRay_decompose
#print axioms CaputoTuple.generalRay_outside
#print axioms CaputoTuple.generalRay_full_deficit
#print axioms CaputoTuple.high_deficiency_comparison
