import PalScale
namespace Palindrome
open scoped BigOperators
noncomputable section

theorem numericPairs_card_real (g m d:ℕ) (hg:2  ≤  g) (hm:0<m):
    (numericPairs g m d).card  ≤  (g:ℝ)^2*(g:ℝ)^(m+d)/(Real.sqrt g)^d:=by
  let r:=Real.sqrt (g:ℝ)
  have hgR:(1:ℝ)<g:=by exact_mod_cast (show 1<g by omega)
  have hr:1<r:=by
    have H0:0 ≤ r:=Real.sqrt_nonneg _
    have H2:r^2=g:=Real.sq_sqrt (by positivity)
    by_contra H
    have Hle:r ≤ 1:=le_of_not_gt H
    nlinarith [mul_le_mul_of_nonneg_right Hle H0]
  have hr2:r^2=g:=Real.sq_sqrt (by positivity)
  have hn:0<m+d:=by omega
  have HC:(numericPairs g m d).card=(numericP g (m+d)).card*(numericP g m).card:=Finset.card_product _ _
  rw [HC,numericP_card g (m+d) hg hn,numericP_card g m hg hm]
  push_cast [show 1  ≤  g by omega]
  have Hn:2*(half (m+d)-1)  ≤  m+d:=by unfold half; omega
  have Hm:2*(half m-1)  ≤  m:=by unfold half; omega
  have Hnn:(g:ℝ)^(half (m+d)-1)  ≤  r^(m+d):=by
    rw [←hr2,←pow_mul]
    exact pow_le_pow_right₀ hr.le Hn
  have Hmm:(g:ℝ)^(half m-1)  ≤  r^m:=by
    rw [←hr2,←pow_mul]
    exact pow_le_pow_right₀ hr.le Hm
  have H0:0  ≤  (g:ℝ)-1:=by linarith
  have H1:((g:ℝ)-1)*(g:ℝ)^(half (m+d)-1)  ≤  (g:ℝ)*r^(m+d):=
    mul_le_mul (by linarith) Hnn (pow_nonneg (by linarith) _) (by positivity)
  have H2:((g:ℝ)-1)*(g:ℝ)^(half m-1)  ≤  (g:ℝ)*r^m:=
    mul_le_mul (by linarith) Hmm (pow_nonneg (by linarith) _) (by positivity)
  have HH:=mul_le_mul H1 H2 (mul_nonneg H0 (pow_nonneg (by linarith) _)) (by positivity)
  apply HH.trans
  change (g:ℝ)*r^(m+d)*((g:ℝ)*r^m)  ≤  (g:ℝ)^2*(g:ℝ)^(m+d)/r^d
  apply (le_div_iff₀ (pow_pos (by linarith :0<r) _)).mpr
  have He:r^(m+d)*r^m*r^d=(g:ℝ)^(m+d):=by
    rw [←pow_add,←pow_add,show m+d+m+d=2*(m+d) by omega,pow_mul,hr2]
  calc
    _ = (g:ℝ)^2*(r^(m+d)*r^m*r^d):=by ring
    _ = (g:ℝ)^2*(g:ℝ)^(m+d):=by rw [He]
    _ ≤ _:=le_rfl

def fixedCount (g n d:ℕ):ℕ:=((numericPairs g (n-d) d).image (fun x=>x.1+x.2)).card

def bias (g:ℕ):ℝ:=let a:=(((g:ℝ)-1)/g)^4; a/(1+8*a)

theorem bias_pos (g:ℕ) (hg:2  ≤  g):0<bias g:=by
  unfold bias
  have hg':(1:ℝ)<g:=by exact_mod_cast (show 1<g by omega)
  have ha:0<(((g:ℝ)-1)/g)^4:=pow_pos (div_pos (sub_pos.mpr hg') (by linarith)) _
  exact div_pos ha (by linarith)

theorem bias_le_one (g:ℕ) (_hg:2  ≤  g):bias g  ≤  1:=by
  unfold bias
  have ha:0  ≤  (((g:ℝ)-1)/g)^4:=by positivity
  apply (div_le_iff₀ (by linarith :0<1+8*(((g:ℝ)-1)/g)^4)).mpr
  linarith

theorem fixed_count_normalized (g n d:ℕ) (hg:2  ≤  g) (hd:d<n):
    let f:ℝ:=(fixedCount g n d:ℝ)/((g:ℝ)^2*(g:ℝ)^n)
    f  ≤  (1/Real.sqrt g)^d  ∧  f  ≤  (14/bias g)*(Real.sqrt g)^d/n:=by
  dsimp only
  let m:=n-d
  let r:=Real.sqrt (g:ℝ)
  have hm:0<m:=by dsimp [m]; omega
  have hmn:m+d=n:=by dsimp [m]; omega
  have hgR:(1:ℝ)<g:=by exact_mod_cast (show 1<g by omega)
  have hr:1<r:=by
    have H0:0 ≤ r:=Real.sqrt_nonneg _
    have H2:r^2=g:=Real.sq_sqrt (by positivity)
    by_contra H
    have Hle:r ≤ 1:=le_of_not_gt H
    nlinarith [mul_le_mul_of_nonneg_right Hle H0]
  have hr2:r^2=g:=Real.sq_sqrt (by positivity)
  have hG:0<(g:ℝ)^2*(g:ℝ)^n:=by positivity
  have Hcard:=numericPairs_card_real g m d hg hm
  rw [hmn] at Hcard
  have Htriv:(fixedCount g n d:ℝ)  ≤  (numericPairs g m d).card:=by
    exact_mod_cast (Finset.card_image_le : ((numericPairs g m d).image (fun x=>x.1+x.2)).card  ≤  _)
  have Hfin:(fixedCount g n d:ℝ)  ≤  (numericPairs g m d).card*(1-bias g)^(layoutBlocks g m d).card:=by
    have H:=finite_upper_bound g m d hg hm
    have HH:= (Rat.cast_le (K:=ℝ)).mpr H
    push_cast at HH
    simpa [bias] using HH
  have Hb:=bias_pos g hg
  have Hb1:=bias_le_one g hg
  have Hpow:0  ≤  (1-bias g)^(layoutBlocks g m d).card:=pow_nonneg (by linarith) _
  have HD:=pow_decay_inv (bias g) Hb Hb1 (layoutBlocks g m d).card
  have Hcount:=block_count_lower g m d hg
  rw [hmn] at Hcount
  have HcountR:(n:ℝ)  ≤  14*(g:ℝ)^d*((layoutBlocks g m d).card+1):=by exact_mod_cast Hcount
  have hn:0<(n:ℝ):=by exact_mod_cast (show 0<n by omega)
  have Hdec: (1-bias g)^(layoutBlocks g m d).card  ≤  (14/bias g)*(g:ℝ)^d/n:=by
    apply HD.trans
    have Hden:0<bias g*((layoutBlocks g m d).card+1):=mul_pos Hb (by positivity)
    rw [div_mul_eq_mul_div,div_div]
    apply (div_le_div_iff₀ Hden (mul_pos Hb hn)).mpr
    nlinarith [mul_le_mul_of_nonneg_left HcountR Hb.le]
  constructor
  · apply (div_le_iff₀ hG).mpr
    apply Htriv.trans
    apply Hcard.trans_eq
    change (g:ℝ)^2*(g:ℝ)^n/r^d=(1/r)^d*((g:ℝ)^2*(g:ℝ)^n)
    rw [div_pow,one_pow]
    ring
  · apply (div_le_iff₀ hG).mpr
    apply Hfin.trans
    have Hpair:0  ≤  (numericPairs g m d).card:=by positivity
    have HH:=mul_le_mul Hcard Hdec Hpow (by positivity :0  ≤  (g:ℝ)^2*(g:ℝ)^n/r^d)
    apply HH.trans_eq
    change (g:ℝ)^2*(g:ℝ)^n/r^d*((14/bias g)*(g:ℝ)^d/n)=(14/bias g)*r^d/n*((g:ℝ)^2*(g:ℝ)^n)
    rw [←hr2,←pow_mul,pow_mul]
    have hr0:r ≠ 0:=by linarith
    have hB:bias g ≠ 0:=ne_of_gt Hb
    have hN:(n:ℝ) ≠ 0:=ne_of_gt hn
    field_simp
    ring

theorem length_count_upper (g:ℕ) (hg:2  ≤  g):
    ∃ C:ℝ,0<C  ∧  ∀ n:ℕ,0<n →
      (∑d∈Finset.range n,(fixedCount g n d:ℝ))  ≤  C*(g:ℝ)^n/Real.sqrt n:=by
  let r:=Real.sqrt (g:ℝ)
  let D:ℝ:=14/bias g
  let K:=D/(r-1)+r/(1-1/r)
  have hgR:(1:ℝ)<g:=by exact_mod_cast (show 1<g by omega)
  have hr:1<r:=by
    have H0:0 ≤ r:=Real.sqrt_nonneg _
    have H2:r^2=g:=Real.sq_sqrt (by positivity)
    by_contra H
    have Hle:r ≤ 1:=le_of_not_gt H
    nlinarith [mul_le_mul_of_nonneg_right Hle H0]
  have hr0:0<r:=by linarith
  have hD:0<D:=div_pos (by norm_num) (bias_pos g hg)
  have hden:0<1-1/r:=by
    have H:1/r<1:=(div_lt_iff₀ hr0).mpr (by linarith)
    linarith
  have hK:0<K:=add_pos (div_pos hD (by linarith)) (div_pos hr0 hden)
  refine ⟨(g:ℝ)^2*K,by positivity,?_⟩
  intro n hn
  let f:ℕ → ℝ:=fun d=>(fixedCount g n d:ℝ)/((g:ℝ)^2*(g:ℝ)^n)
  have H:=scale_sum_bound g n hg hn D hD.le f (fun d hd=>(fixed_count_normalized g n d hg hd).1) (fun d hd=>(fixed_count_normalized g n d hg hd).2)
  change (∑d∈Finset.range n,f d)  ≤  K/Real.sqrt n at H
  dsimp [f] at H
  rw [←Finset.sum_div] at H
  have Hpos:0<(g:ℝ)^2*(g:ℝ)^n:=by positivity
  have HH:=(div_le_iff₀ Hpos).mp H
  apply HH.trans_eq
  ring

end
end Palindrome
#print axioms Palindrome.numericPairs_card_real
#print axioms Palindrome.bias_pos
#print axioms Palindrome.bias_le_one
#print axioms Palindrome.fixed_count_normalized
#print axioms Palindrome.length_count_upper
