import Translation
namespace Tutte
open Complex Matrix

def Exceptional (x y:ℂ):Prop :=
  (x-1)*(y-1)=1 ∨
  (x=-1 ∧ (y=-1 ∨ y=0)) ∨ (x=0 ∧ y=-1) ∨
  (x^2= -1 ∧ y= -x) ∨ (x^2+x+1=0 ∧ y=x^2)

inductive Allowed (x y:ℂ) : M2→Prop
| identity : Allowed x y 1
| series : Allowed x y (S x)
| parallel (k:ℕ) (hk:3≤k) : Allowed x y (P (geom x k) y)
| special (hx:x=0) : Allowed x y (R y)
| comp {M N:M2} : Allowed x y M→Allowed x y N→Allowed x y (M*N)

theorem allowed_pow {x y:ℂ} {M:M2} (h:Allowed x y M) (j:ℕ):Allowed x y (M^j) := by
  induction j with
  | zero=>simpa using Allowed.identity (x:=x) (y:=y)
  | succ j ih=>rw [pow_succ]; exact Allowed.comp ih h

theorem norm_one_real (y:ℂ) (hn:normSq y=1) (h:y.im=0):y=1∨y=-1 := by
  have he:y.re^2=1:=by simp [normSq_apply,h,pow_two] at hn ⊢; exact hn
  have he':y.re^2=(1:ℝ)^2:=by simpa using he
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp he' with h1|h2
  · left; exact Complex.ext (by simpa using h1) (by simpa using h)
  · right; exact Complex.ext (by simpa using h2) (by simpa using h)

theorem zero_allowed (y:ℂ) (hy:y≠0) (hy1:y≠-1):
    ∃ M:M2,Allowed 0 y M ∧ Lox M := by
  have hP:Allowed 0 y (P 1 y):=by
    have h:=Allowed.parallel (x:=0) (y:=y) 3 (by decide)
    simpa [geom3] using h
  have hR:Allowed 0 y (R y):=Allowed.special rfl
  rcases zero_x_case y hy hy1 with h|h|h
  · exact ⟨_,hP,h⟩
  · exact ⟨_,hR,h⟩
  · exact ⟨_,Allowed.comp hP hR,h⟩

theorem one_allowed (y:ℂ):∃ M:M2,Allowed 1 y M ∧ Lox M := by
  by_cases hy:y=1
  · subst y
    have hP:Allowed 1 1 (P 3 1):=by
      have h:=Allowed.parallel (x:=1) (y:=1) 3 (by decide)
      norm_num [geom3] at h ⊢; exact h
    exact ⟨_,Allowed.comp hP Allowed.series,one_one⟩
  · obtain ⟨k,hk,h⟩:=x_one_case y hy
    exact ⟨_,Allowed.parallel k hk,h⟩

theorem translation_allowed (x:ℂ) (hn:normSq x=1):
    ∃ M:M2,Allowed x 1 M ∧ Lox M := by
  obtain ⟨k,hk,hkn⟩:=geom_nonzero x
  obtain ⟨j,hj⟩:=translation_case x (geom x k) hn hkn
  exact ⟨_,Allowed.comp (allowed_pow (Allowed.parallel k hk) j) Allowed.series,hj⟩

theorem minus_one_allowed (y:ℂ) (hy:y≠1) (hy0:y≠0) (hyN:y≠-1):
    ∃ M:M2,Allowed (-1) y M ∧ Lox M := by
  have hP:Allowed (-1) y (P 1 y):=by
    have h:=Allowed.parallel (x:=-1) (y:=y) 3 (by decide)
    simpa [geom3] using h
  by_cases hny:normSq y=1
  · have hi:y.im≠0:=fun h=>(norm_one_real y hny h).elim hy hyN
    exact ⟨_,Allowed.comp hP Allowed.series,mixed_minus_one y hy0 hi⟩
  · have h:=P_lox 1 y one_ne_zero (by simpa using hy0) (by simpa using Ne.symm hny)
    exact ⟨_,hP,h⟩

theorem small_order_allowed (x y:ℂ) (hx1:x≠1) (hxN:x≠-1) (hn:normSq x=1)
    (hQ:(x-1)*(y-1)≠0) (hE:¬Exceptional x y)
    (d:ℕ) (hd1:0 < d) (hd2:d≤4) (he:x^d=1) :
    ∃ M:M2,Allowed x y M ∧ Lox M := by
  have hd:d=1∨d=2∨d=3∨d=4:=by omega
  rcases hd with rfl|rfl|rfl|rfl
  · exact False.elim (hx1 (by simpa using he))
  · have hh:(x-1)*(x+1)=0:=by linear_combination he
    have hn':x+1=0:=(mul_eq_zero.mp hh).resolve_left (sub_ne_zero.mpr hx1)
    exact False.elim (hxN (eq_neg_of_add_eq_zero_left hn'))
  · have hh:(x-1)*(x^2+x+1)=0:=by linear_combination he
    have hc:x^2+x+1=0:=(mul_eq_zero.mp hh).resolve_left (sub_ne_zero.mpr hx1)
    have hex:y≠x^2:=fun h=>hE (Or.inr (Or.inr (Or.inr (Or.inr ⟨hc,h⟩))))
    rcases third_case x y hc hn hQ hex with ⟨k,hk,hl⟩|⟨k,hk,hl⟩
    · exact ⟨_,Allowed.parallel k hk,hl⟩
    · exact ⟨_,Allowed.comp (Allowed.parallel k hk) Allowed.series,hl⟩
  · have hh:(x-1)*(x+1)*(x^2+1)=0:=by linear_combination he
    have hn':x+1≠0:=fun h=>hxN (eq_neg_of_add_eq_zero_left h)
    have hc:x^2+1=0:=(mul_eq_zero.mp hh).resolve_left (mul_ne_zero (sub_ne_zero.mpr hx1) hn')
    have hc':x^2= -1:=eq_neg_of_add_eq_zero_left hc
    have hex:y≠-x:=fun h=>hE (Or.inr (Or.inr (Or.inr (Or.inl ⟨hc',h⟩))))
    obtain ⟨k,hk,hl⟩:=fourth_case x y hc' hn hQ hex
    exact ⟨_,Allowed.parallel k hk,hl⟩

theorem all_nonexceptional_spectral (x y:ℂ) (hE:¬Exceptional x y):
    ∃ M:M2,Allowed x y M ∧ Lox M := by
  have hQ1:(x-1)*(y-1)≠1:=fun h=>hE (Or.inl h)
  by_cases hx:x=0
  · subst x
    have hy:y≠0:=by intro h; subst y; apply hQ1; norm_num
    have hy1:y≠-1:=fun h=>hE (Or.inr (Or.inr (Or.inl ⟨rfl,h⟩)))
    exact zero_allowed y hy hy1
  by_cases hn:normSq x=1
  · by_cases hx1:x=1
    · subst x; exact one_allowed y
    · by_cases hy:y=1
      · subst y; exact translation_allowed x hn
      · by_cases hxN:x=-1
        · subst x
          have hy0:y≠0:=fun h=>hE (Or.inr (Or.inl ⟨rfl,Or.inr h⟩))
          have hyN:y≠-1:=fun h=>hE (Or.inr (Or.inl ⟨rfl,Or.inl h⟩))
          exact minus_one_allowed y hy hy0 hyN
        · have hQ:(x-1)*(y-1)≠0:=mul_ne_zero (sub_ne_zero.mpr hx1) (sub_ne_zero.mpr hy)
          by_cases h:∀ d:ℕ,0 < d→d≤4→x^d≠1
          · obtain ⟨k,hk,hl⟩:=high_order_case x y hx hx1 hQ hn h
            exact ⟨_,Allowed.parallel k hk,hl⟩
          · push Not at h
            obtain ⟨d,hd1,hd2,he⟩:=h
            exact small_order_allowed x y hx1 hxN hn hQ hE d hd1 hd2 he
  · exact ⟨_,Allowed.series,S_lox x hx hn⟩

end Tutte

#print axioms Tutte.Exceptional
#print axioms Tutte.Allowed
#print axioms Tutte.allowed_pow
#print axioms Tutte.norm_one_real
#print axioms Tutte.zero_allowed
#print axioms Tutte.one_allowed
#print axioms Tutte.translation_allowed
#print axioms Tutte.minus_one_allowed
#print axioms Tutte.small_order_allowed
#print axioms Tutte.all_nonexceptional_spectral
