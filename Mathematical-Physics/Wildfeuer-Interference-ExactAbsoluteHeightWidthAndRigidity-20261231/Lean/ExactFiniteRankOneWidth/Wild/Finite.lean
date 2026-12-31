import Wild.Tradeoff
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
open Real Complex
open scoped BigOperators
namespace Wild
noncomputable section
variable {ι : Type*} [Fintype ι]

def spectralAmplitude (g : ι→ℝ) (w : ι→ℂ) (t : ℝ) : ℂ :=
  ∑ i, w i*Complex.exp ((↑(-t*g i):ℂ)*I)

theorem finite_disk_average (g : ι→ℝ) (w : ι→ℂ) (a theta v : ℝ)
    (hw : ∑ i, ‖w i‖ ≤ 1) (hwa : ∑ i,w i=(↑a:ℂ))
    (hg : ∀ i, |g i|≤theta) (hp : theta≤π) (hv : |v|≤1) :
    ‖(∑ i,w i*K (g i) v)-↑((1+Real.cos theta)/2*a)‖ ≤ (1-Real.cos theta)/2 := by
  let C := (1+Real.cos theta)/2
  let D := (1-Real.cos theta)/2
  have hD : 0≤D := by dsimp [D]; linarith [Real.cos_le_one theta]
  have hsum : (∑ i,w i*K (g i) v)-↑(C*a) = ∑ i,w i*(K (g i) v-(↑C:ℂ)) := by
    simp only [mul_sub,Finset.sum_sub_distrib,←Finset.sum_mul,hwa]
    push_cast
    ring
  change ‖(∑ i,w i*K (g i) v)-↑(C*a)‖≤D
  rw [hsum]
  calc _ ≤ ∑ i, ‖w i*(K (g i) v-(↑C:ℂ))‖ := norm_sum_le _ _
    _ ≤ ∑ i, ‖w i‖*D := Finset.sum_le_sum (fun i _=>by
          rw [Complex.norm_mul]
          exact mul_le_mul_of_nonneg_left (disk_nested (hg i) hp hv) (norm_nonneg _))
    _ = (∑ i,‖w i‖)*D := Finset.sum_mul _ _ _ |>.symm
    _ ≤ D := by simpa using mul_le_mul_of_nonneg_right hw hD

theorem finite_spectral_width (g : ι→ℝ) (w : ι→ℂ) (a beta Delta s t : ℝ)
    (ha : 0<a) (ha1 : a≤1) (hb : 0<beta) (hb1 : beta<1)
    (hD : 0<Delta) (hs : 0<s) (ht : 0<t)
    (hg : ∀ i, |g i|≤Delta/2) (hw : ∑ i,‖w i‖≤1) (hwa : ∑ i,w i=(↑a:ℂ))
    (hleft : ‖spectralAmplitude g w (-s)‖≤√beta*a)
    (hright : ‖spectralAmplitude g w t‖≤√beta*a) :
    4/Delta*arccos (target a beta)≤s+t := by
  let W := s+t
  let theta := Delta*W/4
  let v := (s-t)/W
  have hW : 0<W := by dsimp [W]; positivity
  have htheta : 0<theta := by dsimp [theta]; positivity
  have hv : |v|≤1 := abs_le.mpr ⟨(le_div_iff₀ hW).2 (by dsimp [W]; linarith),(div_le_iff₀ hW).2 (by dsimp [W]; linarith)⟩
  have hangle : arccos (target a beta)≤theta := by
    by_cases hpi : theta≤π
    · have hm (i : ι) : |g i*W/2|≤theta := by
        rw [abs_div,abs_mul,abs_of_pos hW,abs_of_pos (show (0:ℝ)<2 by norm_num)]
        dsimp [theta]
        nlinarith [mul_le_mul_of_nonneg_right (hg i) hW.le]
      have h := finite_disk_average (fun i=>g i*W/2) w a theta v hw hwa hm hpi hv
      have h1 : (1+v)/2=s/W := by dsimp [v,W]; field_simp [show s+t≠0 by dsimp [W] at hW; linarith]; ring
      have h2 : (1-v)/2=t/W := by dsimp [v,W]; field_simp [show s+t≠0 by dsimp [W] at hW; linarith]; ring
      have hphase1 (i : ι) : -(1-v)*(g i*W/2)= -t*g i := by
        calc _= -((1-v)/2)*g i*W := by ring
          _=_:=by rw [h2]; field_simp [hW.ne']
      have hphase2 (i : ι) : (1+v)*(g i*W/2)= -(-s)*g i := by
        calc _=((1+v)/2)*g i*W := by ring
          _=_:=by rw [h1]; field_simp [hW.ne']
      have he : (∑ i,w i*K (g i*W/2) v)=
          (↑(s/W):ℂ)*spectralAmplitude g w t+(↑(t/W):ℂ)*spectralAmplitude g w (-s) := by
        simp only [K_weighted,h1,h2,hphase1,hphase2,spectralAmplitude,mul_add,Finset.sum_add_distrib,Finset.mul_sum]
        congr 1 <;> apply Finset.sum_congr rfl <;> intro i _ <;> ring
      rw [he] at h
      have hn : ‖(↑(s/W):ℂ)*spectralAmplitude g w t+(↑(t/W):ℂ)*spectralAmplitude g w (-s)‖≤√beta*a := by
        calc _≤‖(↑(s/W):ℂ)*spectralAmplitude g w t‖+‖(↑(t/W):ℂ)*spectralAmplitude g w (-s)‖ := norm_add_le _ _
          _=(s/W)*‖spectralAmplitude g w t‖+(t/W)*‖spectralAmplitude g w (-s)‖ := by
            rw [Complex.norm_mul,Complex.norm_mul,Complex.norm_real,Complex.norm_real,Real.norm_eq_abs,Real.norm_eq_abs,
              abs_of_nonneg (div_nonneg hs.le hW.le),abs_of_nonneg (div_nonneg ht.le hW.le)]
          _≤(s/W)*(√beta*a)+(t/W)*(√beta*a) := add_le_add (mul_le_mul_of_nonneg_left hright (div_nonneg hs.le hW.le)) (mul_le_mul_of_nonneg_left hleft (div_nonneg ht.le hW.le))
          _=√beta*a := by dsimp [W]; field_simp [show s+t≠0 by dsimp [W] at hW; linarith]
      have hr := (Complex.abs_re_le_norm _).trans h
      have hr' := (Complex.abs_re_le_norm _).trans hn
      simp only [Complex.sub_re,Complex.ofReal_re] at hr
      exact angle_lower ha ha1 hb hb1 htheta.le (by linarith [(abs_le.mp hr).1,(abs_le.mp hr').2])
    · exact (arccos_le_pi _).trans (le_of_lt (lt_of_not_ge hpi))
  change 4/Delta*arccos (target a beta)≤W
  rw [div_mul_eq_mul_div]
  apply (div_le_iff₀ hD).2
  dsimp [theta] at hangle
  linarith
end
end Wild

#print axioms Wild.spectralAmplitude
#print axioms Wild.finite_disk_average
#print axioms Wild.finite_spectral_width
