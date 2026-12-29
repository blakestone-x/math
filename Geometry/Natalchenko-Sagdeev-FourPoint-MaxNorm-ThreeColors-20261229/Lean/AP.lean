import Coloring
import Mathlib.Algebra.Order.Floor.Ring
namespace FourPoint

noncomputable def apColor (a x:ℝ):Color:=
  ⟨(⌊x/a⌋ % 3).toNat,by
    have h:=Int.emod_lt_of_pos ⌊x/a⌋ (by decide : (0:ℤ)<3)
    omega⟩

theorem apColor_step (a p ε:ℝ) (ha:0<a) (hε:ε=1 ∨ ε= -1) (n:ℤ):
    (apColor a (p+ε*(n:ℝ)*a)).val=((⌊p/a⌋ + (if ε=1 then n else -n)) % 3).toNat:=by
  unfold apColor
  have hn:a≠0:=ha.ne'
  rcases hε with h|h
  · subst ε
    simp only [if_true,one_mul]
    have he:(p+(n:ℝ)*a)/a=p/a+n:=by field_simp
    rw [he,Int.floor_add_intCast]
  · subst ε
    have hn1:(-1:ℝ)≠1:=by norm_num
    simp only [if_neg hn1]
    have he:(p+(-1:ℝ)*(n:ℝ)*a)/a=p/a+((-n:ℤ):ℝ):=by push_cast; field_simp
    rw [he,Int.floor_add_intCast]

theorem apColor_all (a:ℝ) (ha:0<a):Poly (apColor a) (S3 a (2*a)):=by
  intro p ε hε k
  have h0:=apColor_step a p ε ha hε 0
  have h1:=apColor_step a p ε ha hε 1
  have h2:=apColor_step a p ε ha hε 2
  have hk:k.val<3:=k.isLt
  have hn:0≤⌊p/a⌋%3:=Int.emod_nonneg _ (by decide)
  have hm:⌊p/a⌋%3<3:=Int.emod_lt_of_pos _ (by decide)
  have h0':(apColor a p).val=(⌊p/a⌋%3).toNat:=by simpa using h0
  have h1':(apColor a (p+ε*a)).val=((⌊p/a⌋+(if ε=1 then 1 else -1))%3).toNat:=by simpa using h1
  have h2':(apColor a (p+ε*(2*a))).val=((⌊p/a⌋+(if ε=1 then 2 else -2))%3).toNat:=by simpa [mul_assoc] using h2
  have hcover:(apColor a p).val=k.val ∨ (apColor a (p+ε*a)).val=k.val ∨ (apColor a (p+ε*(2*a))).val=k.val:=by
    rw [h0',h1',h2']
    rcases hε with he|he
    · rw [he]
      simp only [if_true]
      omega
    · rw [he]
      have hh:(-1:ℝ)≠1:=by norm_num
      simp only [if_neg hh]
      omega
  rcases hcover with h|h|h
  · exact ⟨0,by simp [S3],by simpa using Fin.ext h⟩
  · exact ⟨a,by simp [S3],Fin.ext h⟩
  · exact ⟨2*a,by simp [S3],Fin.ext h⟩

theorem midpoint_polychromatic (a L:ℝ) (ha:0<a) (hm:a=L/2):
    ∃ c:ℝ→Color,Poly c (S3 a L):=by
  have he:L=2*a:=by linarith
  rw [he]
  exact ⟨apColor a,apColor_all a ha⟩

end FourPoint

#print axioms FourPoint.apColor_step
#print axioms FourPoint.apColor_all
#print axioms FourPoint.midpoint_polychromatic
