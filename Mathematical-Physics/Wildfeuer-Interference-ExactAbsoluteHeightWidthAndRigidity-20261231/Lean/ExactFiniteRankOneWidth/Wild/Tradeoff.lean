import Wild.Disk
open Real Complex
namespace Wild
noncomputable section

theorem disk_nested {u v theta : ℝ} (hu : |u| ≤ theta) (hth : theta≤π) (hv : |v|≤1) :
    ‖K u v-↑((1+Real.cos theta)/2)‖ ≤ (1-Real.cos theta)/2 := by
  have hc : Real.cos theta≤Real.cos u := by
    rw [←Real.cos_abs u]
    exact Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg u) hth hu
  have h := disk_weak (hu.trans hth) hv
  calc _ = ‖(K u v-↑((1+Real.cos u)/2))+(↑((1+Real.cos u)/2):ℂ)-↑((1+Real.cos theta)/2)‖ := by ring_nf
    _ = ‖(K u v-↑((1+Real.cos u)/2))+((↑((1+Real.cos u)/2):ℂ)-↑((1+Real.cos theta)/2))‖ := by ring_nf
    _ ≤ ‖K u v-↑((1+Real.cos u)/2)‖+‖(↑((1+Real.cos u)/2):ℂ)-↑((1+Real.cos theta)/2)‖ := norm_add_le _ _
    _ ≤ (1-Real.cos u)/2+‖(↑((1+Real.cos u)/2):ℂ)-↑((1+Real.cos theta)/2)‖ := add_le_add_left h _
    _ = _ := by rw [←Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (by linarith)]; ring

theorem K_weighted (u v : ℝ) :
    K u v= (↑((1+v)/2):ℂ)*Complex.exp ((↑(-(1-v)*u):ℂ)*I)+
      (↑((1-v)/2):ℂ)*Complex.exp ((↑((1+v)*u):ℂ)*I) := by
  unfold K
  have he1 : (↑(-(1-v)*u):ℂ)*I=(↑(v*u):ℂ)*I+ (↑(-u):ℂ)*I := by push_cast; ring
  have he2 : (↑((1+v)*u):ℂ)*I=(↑(v*u):ℂ)*I+ (↑u:ℂ)*I := by push_cast; ring
  rw [he1,he2,Complex.exp_add,Complex.exp_add,Complex.exp_mul_I (↑(-u)),Complex.exp_mul_I (↑u)]
  simp only [←Complex.ofReal_cos,←Complex.ofReal_sin,Real.cos_neg,Real.sin_neg]
  push_cast
  ring

theorem K_zero (u : ℝ) : K u 0=(↑(Real.cos u):ℂ) := by simp [K]

theorem K_one (u : ℝ) : K u 1=1 := by rw [K_weighted]; norm_num
theorem K_neg_one (u : ℝ) : K u (-1)=1 := by rw [K_weighted]; norm_num

def target (a beta : ℝ) := 1-2*a*(1-√beta)/(1+a)
theorem target_range {a beta : ℝ} (ha : 0<a) (ha1 : a≤1) (hb : 0<beta) (hb1 : beta<1) :
    0<target a beta ∧ target a beta<1 := by
  have hs : 0<√beta := sqrt_pos.mpr hb
  have hs1 : √beta<1 := by rw [sqrt_lt' (by norm_num)]; simpa using hb1
  have hden : 0<1+a := by linarith
  unfold target
  constructor
  · apply sub_pos.mpr
    apply (div_lt_iff₀ hden).2
    nlinarith [mul_pos ha hs]
  · exact sub_lt_self _ (div_pos (mul_pos (by positivity) (sub_pos.mpr hs1)) hden)

theorem angle_lower {a beta theta : ℝ} (ha : 0<a) (ha1 : a≤1) (hb : 0<beta) (hb1 : beta<1)
    (ht : 0≤theta) (hθ : (1+Real.cos theta)/2*a-(1-Real.cos theta)/2≤√beta*a) :
    arccos (target a beta)≤theta := by
  have hr := target_range ha ha1 hb hb1
  have hc : Real.cos theta≤target a beta := by
    unfold target
    rw [le_sub_iff_add_le, add_comm, ←le_sub_iff_add_le]
    have hd : 0<1+a := by linarith
    apply (div_le_iff₀ hd).2
    nlinarith
  by_cases hpi : theta≤π
  · have har : arccos (target a beta)∈Set.Icc 0 π := ⟨arccos_nonneg _,arccos_le_pi _⟩
    have hc' : Real.cos theta≤Real.cos (arccos (target a beta)) := by rwa [Real.cos_arccos (by linarith [hr.1]) hr.2.le]
    exact Real.strictAntiOn_cos.le_iff_ge ⟨ht,hpi⟩ har |>.mp hc'
  · exact (arccos_le_pi _).trans (le_of_lt (lt_of_not_ge hpi))

def amplitude (a theta : ℝ) := (1+a)*Real.cos theta/2-(1-a)/2
def prob (a theta : ℝ) := (amplitude a theta)^2

theorem amplitude_zero (a : ℝ) : amplitude a 0=a := by simp [amplitude]; ring

theorem amplitude_at_crossing {a beta : ℝ} (ha : 0<a) (ha1 : a≤1) (hb : 0<beta) (hb1 : beta<1) :
    amplitude a (arccos (target a beta))=√beta*a := by
  have hr := target_range ha ha1 hb hb1
  unfold amplitude
  rw [Real.cos_arccos (by linarith [hr.1]) hr.2.le]
  unfold target
  field_simp [show 1+a≠0 by linarith]
  ring

theorem prob_crossing {a beta : ℝ} (ha : 0<a) (ha1 : a≤1) (hb : 0<beta) (hb1 : beta<1) :
    prob a (arccos (target a beta))=beta*a^2 := by
  unfold prob
  rw [amplitude_at_crossing ha ha1 hb hb1,mul_pow,sq_sqrt hb.le]

theorem before_crossing {a beta theta : ℝ} (ha : 0<a) (ha1 : a≤1) (hb : 0<beta) (hb1 : beta<1)
    (ht : 0≤theta) (hc : theta<arccos (target a beta)) :
    beta*a^2<prob a theta := by
  have hcos := Real.cos_lt_cos_of_nonneg_of_le_pi ht (arccos_le_pi _) hc
  have hf := amplitude_at_crossing ha ha1 hb hb1
  have hl : amplitude a (arccos (target a beta))<amplitude a theta := by
    unfold amplitude
    nlinarith [mul_pos (show 0<1+a by linarith) (sub_pos.mpr hcos)]
  rw [hf] at hl
  have hp : 0<√beta*a := mul_pos (sqrt_pos.mpr hb) ha
  have hh := (sq_lt_sq₀ hp.le (hp.trans hl).le).mpr hl
  rw [mul_pow,sq_sqrt hb.le] at hh
  exact hh

end
end Wild

#print axioms Wild.disk_nested
#print axioms Wild.K_weighted
#print axioms Wild.K_zero
#print axioms Wild.K_one
#print axioms Wild.K_neg_one
#print axioms Wild.target
#print axioms Wild.target_range
#print axioms Wild.angle_lower
#print axioms Wild.amplitude
#print axioms Wild.prob
#print axioms Wild.amplitude_zero
#print axioms Wild.amplitude_at_crossing
#print axioms Wild.prob_crossing
#print axioms Wild.before_crossing
