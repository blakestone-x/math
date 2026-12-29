import Averaging
namespace Conformal
open Finset
open scoped BigOperators

noncomputable def binWeight (N:ℕ) (p:ℝ) (K:ℕ):ℝ:=(N.choose K:ℝ)*p^K*(1-p)^(N-K)

theorem binWeight_nonneg (N K:ℕ) (p:ℝ) (hp:0≤p) (hp1:p≤1):0≤binWeight N p K:=by
  unfold binWeight
  have h:0≤1-p:=sub_nonneg.mpr hp1
  positivity

noncomputable def mixture (N:ℕ) (w δ:ℕ→ℝ) (d:ℝ):ℝ:=
  w 1+w 2*(1+d-δ 2)+∑ K∈Icc 3 N,w K*(1+d-δ K)
noncomputable def lowValue (N:ℕ) (w:ℕ→ℝ) (d:ℝ):ℝ:=
  w 1+(1+d)*w 2+2*d*(∑ K∈Icc 3 N,w K)

theorem low_fractional_upper (N:ℕ) (w δ:ℕ→ℝ) (d:ℝ) (hd:0<d) (hd1:d<1)
    (hw:∀ K,0≤w K) (hδ:0≤δ 2)
    (hpair:∀ K∈Icc 3 N,δ K/(1-d)+(K.choose 2:ℝ)*δ 2/((K-2:ℝ)*d)≥1)
    (hcond:w 2≥(1-d)/d*(∑ K∈Icc 3 N,w K*(K.choose 2:ℝ)/(K-2:ℝ))):
    mixture N w δ d≤lowValue N w d:=by
  have hpos:0<1-d:=by linarith
  have lower (K:ℕ) (hK:K∈Icc 3 N):
      w K*((1-d)-((1-d)/d)*((K.choose 2:ℝ)/(K-2:ℝ))*δ 2)≤w K*δ K:=by
    have hk:2<(K:ℝ):=by exact_mod_cast (show 2<K by have hh:=(mem_Icc.mp hK).1; omega)
    have hk':0<(K:ℝ)-2:=by linarith
    have hh:=hpair K hK
    have hh':1-(K.choose 2:ℝ)*δ 2/((K-2:ℝ)*d)≤δ K/(1-d):=by linarith
    have h3:= (le_div_iff₀ hpos).1 hh'
    apply mul_le_mul_of_nonneg_left _ (hw K)
    calc
      _=(1-(K.choose 2:ℝ)*δ 2/((K-2:ℝ)*d))*(1-d):=by field_simp [hd.ne',hk'.ne']
      _≤δ K:=h3
  have hsum:=Finset.sum_le_sum lower
  have he:(∑ K∈Icc 3 N,w K*((1-d)-((1-d)/d)*((K.choose 2:ℝ)/(K-2:ℝ))*δ 2))=
      (1-d)*(∑ K∈Icc 3 N,w K)-
      δ 2*((1-d)/d*(∑ K∈Icc 3 N,w K*(K.choose 2:ℝ)/(K-2:ℝ))):=by
    rw [mul_sum,mul_sum,mul_sum,←Finset.sum_sub_distrib]
    apply sum_congr rfl
    intro K hK
    ring
  rw [he] at hsum
  have hg:=mul_le_mul_of_nonneg_left hcond hδ
  have hdef:(1-d)*(∑ K∈Icc 3 N,w K)≤w 2*δ 2+∑ K∈Icc 3 N,w K*δ K:=by nlinarith
  unfold mixture lowValue
  have he2:(∑ K∈Icc 3 N,w K*(1+d-δ K))=
      (1+d)*(∑ K∈Icc 3 N,w K)-∑ K∈Icc 3 N,w K*δ K:=by
    rw [mul_sum,←Finset.sum_sub_distrib]
    apply sum_congr rfl
    intro K hK; ring
  rw [he2]
  nlinarith

theorem low_fractional_binomial_upper (N:ℕ) (p d:ℝ) (δ:ℕ→ℝ)
    (hp:0≤p) (hp1:p≤1) (hd:0<d) (hd1:d<1) (hδ:0≤δ 2)
    (hpair:∀ K∈Icc 3 N,δ K/(1-d)+(K.choose 2:ℝ)*δ 2/((K-2:ℝ)*d)≥1)
    (hcond:binWeight N p 2≥(1-d)/d*(∑ K∈Icc 3 N,binWeight N p K*(K.choose 2:ℝ)/(K-2:ℝ))):
    mixture N (binWeight N p) δ d≤lowValue N (binWeight N p) d:=
  low_fractional_upper N (binWeight N p) δ d hd hd1 (fun K=>binWeight_nonneg N K p hp hp1) hδ hpair hcond

theorem n3_condition_iff (p d:ℝ) (hp:0<p) (_hp1:p<1) (hd:0<d) (_hd1:d<1):
    (binWeight 3 p 2≥(1-d)/d*(∑ K∈Icc 3 3,binWeight 3 p K*(K.choose 2:ℝ)/(K-2:ℝ))) ↔ p≤d:=by
  have h:Finset.Icc 3 3={3}:=by simp
  rw [h]
  have h1:binWeight 3 p 2=3*p^2*(1-p):=by norm_num [binWeight]
  have h2:binWeight 3 p 3=p^3:=by norm_num [binWeight]
  rw [h1]
  simp [h2]
  rw [div_mul_eq_mul_div,(div_le_iff₀ hd)]
  constructor
  · intro h
    have hpos:0<3*p^2:=by positivity
    have hh:3*p^2*(p-d)≤0:=by nlinarith
    exact sub_nonpos.mp (nonpos_of_mul_nonpos_right hh hpos)
  · intro h
    have hh:3*p^2*(p-d)≤0:=mul_nonpos_of_nonneg_of_nonpos (by positivity) (sub_nonpos.mpr h)
    nlinarith

theorem exact_example_value :lowValue 3 (binWeight 3 (1/2:ℝ)) (9/10)=21/16:=by
  have h:Finset.Icc 3 3={3}:=by simp
  rw [lowValue,h]
  norm_num [binWeight]

end Conformal

#print axioms Conformal.binWeight_nonneg
#print axioms Conformal.low_fractional_upper
#print axioms Conformal.low_fractional_binomial_upper
#print axioms Conformal.n3_condition_iff
#print axioms Conformal.exact_example_value
