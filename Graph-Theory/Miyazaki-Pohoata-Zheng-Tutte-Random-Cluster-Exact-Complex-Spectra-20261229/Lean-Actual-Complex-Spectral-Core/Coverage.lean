import Spectral
namespace Tutte
open Complex Matrix
open scoped BigOperators

theorem geom_closed (x:ℂ) (k:ℕ) (hx:x≠1):geom x k=(x^k-1)/(x-1) := by
  apply (eq_div_iff (sub_ne_zero.mpr hx)).2
  have h:=geom_mul x k
  linear_combination h

theorem P_power_lox (x y z:ℂ) (hx:x≠1) (hz:z≠1) (ht:z+(x-1)*(y-1)-1≠0)
    (hn:normSq (z-1)≠normSq (z+(x-1)*(y-1)-1)) :
    Lox (P ((z-1)/(x-1)) y) := by
  let s:ℂ:=(z-1)/(x-1)
  have hs:s≠0:=div_ne_zero (sub_ne_zero.mpr hz) (sub_ne_zero.mpr hx)
  have he:s+y-1=(z+(x-1)*(y-1)-1)/(x-1):=by dsimp [s]; field_simp [sub_ne_zero.mpr hx]; ring
  apply P_lox s y hs
  · rw [he]; exact div_ne_zero ht (sub_ne_zero.mpr hx)
  · rw [he]
    dsimp [s]
    rw [normSq_div,normSq_div]
    exact fun h=>hn ((div_left_inj' (mt normSq_eq_zero.mp (sub_ne_zero.mpr hx))).mp h)

theorem tie_line (z Q:ℂ) :
    normSq (z+Q-1)-normSq (z-1)=normSq (Q-1)-1+2*(z*star Q).re := by
  simp only [normSq_apply,add_re,sub_re,one_re,add_im,sub_im,one_im,mul_re]
  simp
  ring

theorem same_norm_re_im (a b:ℂ) (h1:a.re=b.re) (h2:normSq a=normSq b) :
    a.im=b.im ∨ a.im= -b.im := by
  simp only [normSq_apply] at h2
  rw [h1] at h2
  have hs:a.im^2=b.im^2:=by nlinarith
  exact sq_eq_sq_iff_eq_or_eq_neg.mp hs

theorem three_ties (Q z1 z2 z3:ℂ) (hQ:Q≠0)
    (h1:normSq z1=1) (h2:normSq z2=1) (h3:normSq z3=1)
    (t1:normSq (z1+Q-1)=normSq (z1-1))
    (t2:normSq (z2+Q-1)=normSq (z2-1))
    (t3:normSq (z3+Q-1)=normSq (z3-1)) :
    z1=z2 ∨ z1=z3 ∨ z2=z3 := by
  let a:=z1*star Q
  let b:=z2*star Q
  let c:=z3*star Q
  have hq:star Q≠0:=star_ne_zero.mpr hQ
  have hla:=tie_line z1 Q
  have hlb:=tie_line z2 Q
  have hlc:=tie_line z3 Q
  rw [t1,sub_self] at hla
  rw [t2,sub_self] at hlb
  rw [t3,sub_self] at hlc
  have hab:a.re=b.re:=by change (z1*star Q).re=(z2*star Q).re; linarith only [hla,hlb]
  have hac:a.re=c.re:=by change (z1*star Q).re=(z3*star Q).re; linarith only [hla,hlc]
  have hna:normSq a=normSq b:=by simp [a,b,normSq_mul,h1,h2]
  have hnc:normSq a=normSq c:=by simp [a,c,normSq_mul,h1,h3]
  obtain h|h:=same_norm_re_im a b hab hna
  · left; exact mul_right_cancel₀ hq (Complex.ext hab h)
  · obtain h'|h':=same_norm_re_im a c hac hnc
    · right; left; exact mul_right_cancel₀ hq (Complex.ext hac h')
    · right; right
      exact mul_right_cancel₀ hq (Complex.ext (hab.symm.trans hac) (by linarith))

theorem exists_lox_three_powers (x y:ℂ) (k1 k2 k3:ℕ) (hx:x≠1)
    (hQ:(x-1)*(y-1)≠0) (hn:normSq x=1)
    (h1:x^k1≠1) (h2:x^k2≠1) (h3:x^k3≠1)
    (hs1:x^k1+(x-1)*(y-1)-1≠0) (hs2:x^k2+(x-1)*(y-1)-1≠0) (hs3:x^k3+(x-1)*(y-1)-1≠0)
    (h12:x^k1≠x^k2) (h13:x^k1≠x^k3) (h23:x^k2≠x^k3):
    Lox (P (geom x k1) y) ∨ Lox (P (geom x k2) y) ∨ Lox (P (geom x k3) y) := by
  let Q:ℂ:=(x-1)*(y-1)
  by_cases ht1:normSq (x^k1-1)=normSq (x^k1+Q-1)
  · by_cases ht2:normSq (x^k2-1)=normSq (x^k2+Q-1)
    · have ht3:normSq (x^k3-1)≠normSq (x^k3+Q-1) := by
        intro hh
        have ht:=three_ties Q (x^k1) (x^k2) (x^k3) hQ
          (by simp [map_pow,hn]) (by simp [map_pow,hn]) (by simp [map_pow,hn])
          ht1.symm ht2.symm hh.symm
        rcases ht with h|h|h <;> contradiction
      right; right
      rw [geom_closed x k3 hx]
      exact P_power_lox x y _ hx h3 hs3 ht3
    · right; left
      rw [geom_closed x k2 hx]
      exact P_power_lox x y _ hx h2 hs2 ht2
  · left
    rw [geom_closed x k1 hx]
    exact P_power_lox x y _ hx h1 hs1 ht1

theorem one_geom (k:ℕ):geom 1 k = k := by
  induction k with
  | zero=>simp [geom]
  | succ k ih=>simp [geom,ih]

theorem x_one_case (y:ℂ) (hy:y≠1):
    ∃ k:ℕ,3≤k ∧ Lox (P (geom 1 k) y) := by
  let w:=y-1
  have hw:w≠0:=sub_ne_zero.mpr hy
  -- Among k=3,4,5 at most one is singular and at most one ties.
  have hdiff (a:ℝ) : normSq ((a:ℂ)+w)-a^2=normSq w+2*a*w.re:=by
    simp [normSq_apply]; ring
  have hpair (a b:ℝ) (hne:a≠b) (ha:normSq ((a:ℂ)+w)=a^2) (hb:normSq ((b:ℂ)+w)=b^2):False := by
    have ha' := hdiff a
    have hb' := hdiff b
    have hzero:(a-b)*w.re=0:=by nlinarith
    have hre:w.re=0:=(mul_eq_zero.mp hzero).resolve_left (sub_ne_zero.mpr hne)
    have hn:normSq w=0:=by rw [hre] at ha'; linarith
    exact hw (normSq_eq_zero.mp hn)
  have htest (k:ℕ) (hk:0<k) (hd:(k:ℂ)+y-1≠0)
      (ht:normSq ((k:ℂ)+w)≠(k:ℝ)^2) : Lox (P (geom 1 k) y) := by
    rw [one_geom]
    apply P_lox _ _ (by exact_mod_cast Nat.ne_of_gt hk) hd
    have he:(k:ℂ)+y-1=(k:ℂ)+w:=by dsimp [w]; ring
    rw [he]
    simpa [normSq_apply,pow_two] using ht.symm
  by_cases h3:(3:ℂ)+y-1=0
  · have h4:(4:ℂ)+y-1≠0 := by
      intro h
      have he:(1:ℂ)=0:=by linear_combination h-h3
      exact one_ne_zero he
    have h5:(5:ℂ)+y-1≠0 := by
      intro h
      have he:(2:ℂ)=0:=by linear_combination h-h3
      exact two_ne_zero he
    by_cases t4:normSq ((4:ℂ)+w)=(4:ℝ)^2
    · refine ⟨5,by decide,htest 5 (by decide) h5 ?_⟩
      intro t5; exact hpair 4 5 (by norm_num) t4 t5
    · exact ⟨4,by decide,htest 4 (by decide) h4 t4⟩
  · by_cases t3:normSq ((3:ℂ)+w)=(3:ℝ)^2
    · by_cases h4:(4:ℂ)+y-1=0
      · have h5:(5:ℂ)+y-1≠0:=by
          intro h
          have he:(1:ℂ)=0:=by linear_combination h-h4
          exact one_ne_zero he
        refine ⟨5,by decide,htest 5 (by decide) h5 ?_⟩
        intro t5; exact hpair 3 5 (by norm_num) t3 t5
      · refine ⟨4,by decide,htest 4 (by decide) h4 ?_⟩
        intro t4; exact hpair 3 4 (by norm_num) t3 t4
    · exact ⟨3,by decide,htest 3 (by decide) h3 t3⟩

theorem zero_x_case (y:ℂ) (hy:y≠0) (hy1:y≠-1) :
    Lox (P 1 y) ∨ Lox (R y) ∨ Lox (P 1 y*R y) := by
  by_cases h:normSq y=1
  · by_cases h':normSq (1+y)=1
    · right; right
      have hre:y.re=-(1/2):=by simp [normSq_apply] at h h'; nlinarith
      have him:y.im≠0:=by intro hi; simp [normSq_apply,hre,hi] at h; norm_num at h
      have hc:y^2+y+1=0:=by
        apply Complex.ext
        · simp [pow_two,Complex.mul_re,hre]
          simp [normSq_apply,hre] at h
          nlinarith
        · simp [pow_two,Complex.mul_im,hre]; ring
      exact cubic_zero_x y hc hy him
    · right; left
      apply R_lox y hy (by intro hz; apply hy1; linear_combination hz)
      rw [h]; exact Ne.symm h'
  · left
    apply P_lox 1 y one_ne_zero (by simpa using hy)
    simpa using Ne.symm h

end Tutte

#print axioms Tutte.geom_closed
#print axioms Tutte.P_power_lox
#print axioms Tutte.tie_line
#print axioms Tutte.same_norm_re_im
#print axioms Tutte.three_ties
#print axioms Tutte.exists_lox_three_powers
#print axioms Tutte.one_geom
#print axioms Tutte.x_one_case
#print axioms Tutte.zero_x_case
