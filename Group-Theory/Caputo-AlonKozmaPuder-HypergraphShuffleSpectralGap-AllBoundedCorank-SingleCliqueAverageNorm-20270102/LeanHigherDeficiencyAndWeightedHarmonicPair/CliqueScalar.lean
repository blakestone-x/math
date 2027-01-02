import Mathlib.Data.Real.Basic
import Mathlib.Tactic
namespace CaputoPair
noncomputable def rayReal (n l m s : ℝ) : ℝ := 1-n*s*(m-s)/(l*(n-l)*m)
theorem rayReal_disjoint {n l k m : ℝ} (hn : n=k+m) (hl : 0<l) (hm : 0<m) (hnl : l<n) :
    rayReal n l m l=l*k/((n-l)*m) := by
  unfold rayReal
  field_simp [show n-l≠0 by linarith]
  rw [hn]
  ring
theorem clique_disjoint_scalar {n L k m K : ℝ} (hK : 2≤K) (hL : 2≤L) (hLK : L≤K)
    (hk : 2≤k) (hkK : k≤K) (hn : n=k+m) (hbig : 2*K^2≤n) :
    L*(k-1)/(m*(m-1))≤rayReal n L m L := by
  have hN : 0<n := by nlinarith
  have hm : 1<m := by nlinarith
  have hnl : L<n := by nlinarith
  rw [rayReal_disjoint hn (by linarith) (by linarith) hnl]
  have hm' : 0<m := by linarith
  have hm1 : 0<m-1 := by linarith
  have hnl' : 0<n-L := by linarith
  apply (div_le_div_iff₀ (by positivity) (by positivity)).2
  have hnn : k*(k+1)-(k-1)*L≤n := by
    have hsq : k^2≤K^2 := by nlinarith
    nlinarith [mul_nonneg (show 0≤k-1 by linarith) (show 0≤L-2 by linarith)]
  have hbase : (k-1)*(n-L)≤k*(m-1) := by nlinarith
  have hmul := mul_le_mul_of_nonneg_left hbase (show 0≤L*m by positivity)
  nlinarith
theorem clique_mid_scalar {n L k m K a s : ℝ} (hK : 2≤K) (hL : 2≤L) (hLK : L≤K)
    (hk : 2≤k) (hkK : k≤K) (hn : n=k+m) (hbig : 2*K^2≤n)
    (ha : 1≤a) (hak : a≤k) (haL : a<L) (hs : s=L-a) :
    (a-1)/(L-1)+2*s*(k-a)/(m*(L-1))≤rayReal n L m s := by
  have hN : 0<n := by nlinarith
  have hNK : 0<n-K := by nlinarith
  have hm : 0<m := by nlinarith
  have hnl : L<n := by nlinarith
  have hS : 0<s := by linarith
  have hL1 : 0<L-1 := by linarith
  have hL' : 0<L := by linarith
  have hnl' : 0<n-L := by linarith
  have hden : 0<L*(n-L)*m := by positivity
  have hEq : rayReal n L m s-(a-1)/(L-1)=
      s/(L*(L-1))-s*(L*m-n*s)/(L*(n-L)*m) := by
    unfold rayReal
    rw [hs]
    field_simp [show n-L≠0 by linarith,hL1.ne']
    ring
  have hdiff : L*m-n*s≤a*m := by
    rw [hs,hn]
    nlinarith [mul_nonneg (show 0≤k by linarith) (sub_nonneg.mpr haL.le)]
  have hdiff' : s*(L*m-n*s)/(L*(n-L)*m)≤s*a/(L*(n-L)) := by
    apply (div_le_div_iff₀ hden (by positivity)).2
    have hh := mul_le_mul_of_nonneg_left hdiff (show 0≤s*L*(n-L) by positivity)
    nlinarith
  have h1 : a*(L-1)/(L*(n-L))≤a/(n-K) := by
    apply (div_le_div_iff₀ (by positivity) hNK).2
    have hmain : (L-1)*(n-K)≤L*(n-L) := mul_le_mul (by linarith) (by linarith) hNK.le hL'.le
    have hh := mul_le_mul_of_nonneg_left hmain (show 0≤a by linarith)
    nlinarith
  have h2 : 2*(k-a)/m≤2*(k-a)/(n-K) := by
    apply (div_le_div_iff₀ hm hNK).2
    have hh := mul_le_mul_of_nonneg_left (show n-K≤m by linarith) (show 0≤2*(k-a) by linarith)
    exact hh
  have hmain : a*(L-1)/(L*(n-L))+2*(k-a)/m≤1/L := by
    calc
      _ ≤ a/(n-K)+2*(k-a)/(n-K) := add_le_add h1 h2
      _ = (2*k-a)/(n-K) := by ring
      _ ≤ (2*K-1)/(n-K) := div_le_div_of_nonneg_right (by linarith) hNK.le
      _ ≤ 1/K := by
        apply (div_le_div_iff₀ hNK (by linarith)).2
        nlinarith
      _ ≤ _ := one_div_le_one_div_of_le hL' hLK
  have hscaled := mul_le_mul_of_nonneg_left hmain (show 0≤s/(L-1) by positivity)
  have hh1 : (s/(L-1))*(a*(L-1)/(L*(n-L))+2*(k-a)/m)=s*a/(L*(n-L))+2*s*(k-a)/(m*(L-1)) := by
    field_simp [hnl'.ne',hL1.ne']
  have hh2 : (s/(L-1))*(1/L)=s/(L*(L-1)) := by field_simp [hL1.ne']
  rw [hh1,hh2] at hscaled
  have htarget : 2*s*(k-a)/(m*(L-1))≤s/(L*(L-1))-s*a/(L*(n-L)) := by linarith
  linarith
theorem clique_mid_triangle_coeff {m k a s b : ℝ} (hm : 1<m) (hk : 1≤k) (_ha : 1≤a)
    (_has : a≤k) (hs : 1≤s) (_hsm : s≤m) (hb : b≤k-a) :
    (1-s/m)*(a-1)+(s/m)*b+s*(m-s)/(m*(m-1))*(k-1)≤
      (a-1)+2*s*(k-a)/m := by
  have hmp : 0<m := by linarith
  have hm1 : 0<m-1 := by linarith
  have hfrac : s*(m-s)/(m*(m-1))≤s/m := by
    apply (div_le_div_iff₀ (by positivity) hmp).2
    have hh := mul_le_mul_of_nonneg_left (show m-s≤m-1 by linarith) (show 0≤s*m by positivity)
    nlinarith
  calc
    _ ≤ (1-s/m)*(a-1)+(s/m)*(k-a)+(s/m)*(k-1) := by
      linarith [mul_le_mul_of_nonneg_left hb (show 0≤s/m by positivity),
        mul_le_mul_of_nonneg_right hfrac (show 0≤k-1 by linarith)]
    _ = _ := by ring
theorem clique_mid_numeric_bound {n L k m K a s b M qI qB qT : ℝ}
    (hK : 2≤K) (hL : 2≤L) (hLK : L≤K) (hk : 2≤k) (hkK : k≤K)
    (hn : n=k+m) (hbig : 2*K^2≤n) (ha : 1≤a) (hak : a≤k) (haL : a<L)
    (hs : s=L-a) (hs1 : 1≤s) (hsM : s≤m) (hb : b≤k-a) (hM : 0≤M)
    (hqI : |qI|≤M*(a-1)) (hqB : |qB|≤M*b) (hqT : |qT|≤M*(k-1)) :
    |(1-s/m)*qI+(s/m)*qB-s*(m-s)/(m*(m-1))*qT|≤
      M*(L-1)*rayReal n L m s := by
  have hm : 1<m := by nlinarith
  have hm' : 0<m := by linarith
  have hs' : 0≤s := by linarith
  have hc1 : 0≤1-s/m := sub_nonneg.mpr ((div_le_iff₀ hm').2 (by simpa using hsM))
  have hc2 : 0≤s/m := by positivity
  have hm1 : 0<m-1 := by linarith
  have hms : 0≤m-s := by linarith
  have hc3 : 0≤s*(m-s)/(m*(m-1)) := by positivity
  let c := (1-s/m)*(a-1)+(s/m)*b+s*(m-s)/(m*(m-1))*(k-1)
  have htri : |(1-s/m)*qI+(s/m)*qB-s*(m-s)/(m*(m-1))*qT|≤M*c := by
    calc
      _ ≤ |(1-s/m)*qI+(s/m)*qB|+|s*(m-s)/(m*(m-1))*qT| := by rw [sub_eq_add_neg]; simpa only [abs_neg] using abs_add_le ((1-s/m)*qI+(s/m)*qB) (-(s*(m-s)/(m*(m-1))*qT))
      _ ≤ |(1-s/m)*qI|+|(s/m)*qB|+|s*(m-s)/(m*(m-1))*qT| :=
        add_le_add (abs_add_le _ _) le_rfl
      _ = (1-s/m)*|qI|+(s/m)*|qB|+s*(m-s)/(m*(m-1))*|qT| := by
        rw [abs_mul,abs_mul,abs_mul,abs_of_nonneg hc1,abs_of_nonneg hc2,abs_of_nonneg hc3]
      _ ≤ (1-s/m)*(M*(a-1))+(s/m)*(M*b)+s*(m-s)/(m*(m-1))*(M*(k-1)) :=
        add_le_add (add_le_add (mul_le_mul_of_nonneg_left hqI hc1) (mul_le_mul_of_nonneg_left hqB hc2))
          (mul_le_mul_of_nonneg_left hqT hc3)
      _ = _ := by unfold c; ring
  have hb1 := clique_mid_triangle_coeff hm (by linarith) ha hak hs1 hsM hb
  have hb2 := clique_mid_scalar hK hL hLK hk hkK hn hbig ha hak haL hs
  have hL1 : 0<L-1 := by linarith
  have hmul := mul_le_mul_of_nonneg_right hb2 hL1.le
  have hcoef : c≤(L-1)*rayReal n L m s := by
    unfold c at *
    have hh : ((a-1)/(L-1)+2*s*(k-a)/(m*(L-1)))*(L-1)=(a-1)+2*s*(k-a)/m := by field_simp
    rw [hh] at hmul
    linarith
  exact htri.trans (by simpa [mul_assoc] using mul_le_mul_of_nonneg_left hcoef hM)
theorem clique_disjoint_numeric_bound {n L k m K M qT : ℝ}
    (hK : 2≤K) (hL : 2≤L) (hLK : L≤K) (hk : 2≤k) (hkK : k≤K) (hn : n=k+m) (hbig : 2*K^2≤n)
    (hM : 0≤M) (hqT : |qT|≤M*(k-1)) :
    |(L/m)*qT-L*(m-L)/(m*(m-1))*qT|≤M*(L-1)*rayReal n L m L := by
  have hm : 1<m := by nlinarith
  have hm' : 0<m := by linarith
  have hL' : 0≤L := by linarith
  have hL1 : 0≤L-1 := by linarith
  have hm1 : 0<m-1 := by linarith
  have hcoef : L/m-L*(m-L)/(m*(m-1))=L*(L-1)/(m*(m-1)) := by field_simp [hm1.ne'] ; ring
  have hR := clique_disjoint_scalar hK hL hLK hk hkK hn hbig
  rw [←sub_mul,hcoef,abs_mul,abs_of_nonneg (by positivity : 0≤L*(L-1)/(m*(m-1)))]
  calc
    _ ≤ (L*(L-1)/(m*(m-1)))*(M*(k-1)) := mul_le_mul_of_nonneg_left hqT (by positivity)
    _ = M*(L-1)*(L*(k-1)/(m*(m-1))) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hR (by positivity)
end CaputoPair

#print axioms CaputoPair.rayReal
#print axioms CaputoPair.rayReal_disjoint
#print axioms CaputoPair.clique_disjoint_scalar
#print axioms CaputoPair.clique_mid_scalar
#print axioms CaputoPair.clique_mid_triangle_coeff
#print axioms CaputoPair.clique_mid_numeric_bound
#print axioms CaputoPair.clique_disjoint_numeric_bound
