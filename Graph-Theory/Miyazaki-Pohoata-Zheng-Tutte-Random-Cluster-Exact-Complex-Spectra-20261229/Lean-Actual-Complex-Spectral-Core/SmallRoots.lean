import PowerSelection
namespace Tutte
open Complex Matrix
open scoped BigOperators

theorem fourth_case (x y:ℂ) (hx:x^2= -1) (hn:normSq x=1)
    (hQ:(x-1)*(y-1)≠0) (he:y≠ -x):
    ∃ k:ℕ,3≤k ∧ Lox (P (geom x k) y) := by
  let Q:ℂ:=(x-1)*(y-1)
  have hx1:x≠1:=by intro h; rw [h] at hx; norm_num at hx
  have hxN:x≠-1:=by intro h; rw [h] at hx; norm_num at hx
  have hx0:x≠0:=by intro h; rw [h] at hx; norm_num at hx
  have hx3:x^3= -x:=by linear_combination x*hx
  have hx4:x^4=1:=by linear_combination (x^2-1)*hx
  have hx5:x^5=x:=by linear_combination x*(x^2-1)*hx
  have hx6:x^6= -1:=by linear_combination (x^4-x^2+1)*hx
  have hre:x.re=0:=by
    have hr:=congrArg Complex.re hx
    simp [pow_two,Complex.mul_re] at hr
    simp [normSq_apply] at hn
    nlinarith
  have hnormneg:normSq (-x)=1:=by simp [hn]
  have hneg:x≠ -x:=by intro h; apply hx0; linear_combination h/2
  have hneg1:(-x:ℂ)≠1:=by intro h; apply hxN; linear_combination -h
  have hsneg:(-1:ℂ)+Q-1≠0:=by
    intro hh
    apply he
    dsimp [Q] at hh
    have hh':(x-1)*(y+x)=0:=by linear_combination hh+hx
    exact (mul_eq_zero.mp hh').resolve_left (sub_ne_zero.mpr hx1) |> eq_neg_of_add_eq_zero_left
  by_cases hsingx:x+Q-1=0
  · refine ⟨6,by decide,?_⟩
    rw [geom_closed x 6 hx1,hx6]
    apply P_power_lox x y (-1) hx1 (by norm_num) hsneg
    have hQ':Q=1-x:=by linear_combination hsingx
    change normSq (-1-1)≠normSq (-1+Q-1)
    rw [hQ']
    have hh:normSq (-1+(1-x)-1)=2:=by simp [normSq_apply,hre] at hn ⊢; nlinarith
    rw [hh]
    norm_num [normSq_apply]
  · by_cases hsingN:(-x)+Q-1=0
    · refine ⟨6,by decide,?_⟩
      rw [geom_closed x 6 hx1,hx6]
      apply P_power_lox x y (-1) hx1 (by norm_num) hsneg
      have hQ':Q=1+x:=by linear_combination hsingN
      change normSq (-1-1)≠normSq (-1+Q-1)
      rw [hQ']
      have hh:normSq (-1+(1+x)-1)=2:=by simp [normSq_apply,hre] at hn ⊢; nlinarith
      rw [hh]
      norm_num [normSq_apply]
    · have ht:=exists_lox_three_powers x y 5 6 3 hx1 hQ hn
          (by simpa [hx5] using hx1) (by rw [hx6]; norm_num) (by simpa [hx3] using hneg1)
          (by simpa [hx5] using hsingx) (by simpa [hx6] using hsneg) (by simpa [hx3] using hsingN)
          (by simpa [hx5,hx6] using hxN) (by simpa [hx5,hx3] using hneg)
          (by rw [hx6,hx3]; intro h; apply hx1; linear_combination h)
      rcases ht with h|h|h
      · exact ⟨5,by decide,h⟩
      · exact ⟨6,by decide,h⟩
      · exact ⟨3,by decide,h⟩

theorem third_case (x y:ℂ) (hc:x^2+x+1=0) (hn:normSq x=1)
    (hQ:(x-1)*(y-1)≠0) (he:y≠x^2):
    (∃ k:ℕ,3≤k ∧ Lox (P (geom x k) y)) ∨
      (∃ k:ℕ,3≤k ∧ Lox (P (geom x k) y*S x)) := by
  let Q:ℂ:=(x-1)*(y-1)
  have hx0:x≠0:=by intro h; rw [h] at hc; norm_num at hc
  have hx1:x≠1:=by intro h; rw [h] at hc; norm_num at hc
  have hx3:x^3=1:=by linear_combination (x-1)*hc
  have hx4:x^4=x:=by linear_combination x*(x-1)*hc
  have hx5:x^5=x^2:=by linear_combination x^2*(x-1)*hc
  have hx2:x^2≠1:=by intro h; apply hx1; linear_combination hx3-x*h
  have hre:x.re=-(1/2):=by
    have h1:normSq (x^2)=1:=by simp [map_pow,hn]
    have he:x^2= -(1+x):=by linear_combination hc
    rw [he, normSq_neg] at h1
    simp [normSq_apply] at h1 hn
    nlinarith
  have hi:x.im≠0:=by
    intro h
    simp [normSq_apply,hre,h] at hn
    norm_num at hn
  have hx2r:(x^2).re=x.re:=by
    have h:=congrArg Complex.re hc
    simp [hre] at h ⊢
    linarith
  have hx2i:(x^2).im= -x.im:=by have h:=congrArg Complex.im hc; simp at h; linarith
  by_cases hs1:x+Q-1=0
  · have hy:y=0:=by
      dsimp [Q] at hs1
      have hm:(x-1)*y=0:=by linear_combination hs1
      exact (mul_eq_zero.mp hm).resolve_left (sub_ne_zero.mpr hx1)
    right; refine ⟨5,by decide,?_⟩
    have hgeom:geom x 5=1+x:=by rw [geom5,hx4,hx3]; linear_combination hc
    rw [hy,hgeom]
    exact cubic_singular_first x hc hx0 hi
  · by_cases hs2:x^2+Q-1=0
    · have hy:y= -x:=by
        dsimp [Q] at hs2
        have hm:(x-1)*(y+x)=0:=by linear_combination hs2
        exact eq_neg_of_add_eq_zero_left ((mul_eq_zero.mp hm).resolve_left (sub_ne_zero.mpr hx1))
      right; refine ⟨4,by decide,?_⟩
      have hgeom:geom x 4=1:=by rw [geom4,hx3]; linear_combination hc
      rw [hy,hgeom]
      exact cubic_singular_second x hc hx0 hi
    · by_cases ht1:normSq (x-1)=normSq (x+Q-1)
      · have ht2:normSq (x^2-1)≠normSq (x^2+Q-1):=by
          intro h
          have ha:=tie_line x Q
          have hb:=tie_line (x^2) Q
          rw [←ht1,sub_self] at ha
          rw [←h,sub_self] at hb
          simp [Complex.mul_re,hx2r,hx2i] at ha hb
          have him:x.im*Q.im=0:=by linarith
          have hQi:Q.im=0:=(mul_eq_zero.mp him).resolve_left hi
          have ha':Q.re*(Q.re-3)=0:=by
            simp [normSq_apply,hQi,hre] at ha
            nlinarith
          have hQr:Q.re≠0:=by
            intro hh
            apply hQ
            exact Complex.ext (by change Q.re=0; exact hh) (by change Q.im=0; exact hQi)
          have hQ3:Q=3:=by
            apply Complex.ext
            · have hh:Q.re-3=0:=(mul_eq_zero.mp ha').resolve_left hQr
              simp; linarith
            · simpa using hQi
          apply he
          have hm:(x-1)*(y-x^2)=0:=by
            dsimp [Q] at hQ3
            linear_combination hQ3-hx3+hc
          exact sub_eq_zero.mp ((mul_eq_zero.mp hm).resolve_left (sub_ne_zero.mpr hx1))
        left; refine ⟨5,by decide,?_⟩
        rw [geom_closed x 5 hx1,hx5]
        exact P_power_lox x y _ hx1 hx2 hs2 ht2
      · left; refine ⟨4,by decide,?_⟩
        rw [geom_closed x 4 hx1,hx4]
        exact P_power_lox x y _ hx1 hx1 hs1 ht1

end Tutte

#print axioms Tutte.fourth_case
#print axioms Tutte.third_case
