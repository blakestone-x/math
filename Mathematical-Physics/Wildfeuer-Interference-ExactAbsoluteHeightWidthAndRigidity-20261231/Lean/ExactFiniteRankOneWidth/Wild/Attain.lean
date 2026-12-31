import Wild.Finite
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
open Real Complex
open scoped BigOperators
namespace Wild
noncomputable section
variable {ι : Type*} [Fintype ι]

theorem norm_weights {b psi : ι→ℂ} (hb : ∑ i,‖b i‖^2≤1) (hp : ∑ i,‖psi i‖^2≤1) :
    ∑ i,‖star (b i)*psi i‖≤1 := by
  simp only [Complex.norm_mul,norm_star]
  have h := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun i=>‖b i‖) (fun i=>‖psi i‖)
  have hn : 0≤∑ i,‖b i‖*‖psi i‖ := Finset.sum_nonneg (fun i _=>mul_nonneg (norm_nonneg _) (norm_nonneg _))
  have hm : (∑ i,‖b i‖^2)*(∑ i,‖psi i‖^2)≤1 := by
    have h0 : 0≤∑ i,‖psi i‖^2 := Finset.sum_nonneg (fun i _=>sq_nonneg _)
    nlinarith [mul_le_mul_of_nonneg_right hb h0]
  exact (sq_le_sq₀ hn zero_le_one).mp (by simpa using h.trans hm)

def probe (a : ℝ) (i : Fin 3) : ℂ :=
  if i=1 then ↑(√((1-a)/2)) else ↑(√((1+a)/4))
def accept (a : ℝ) (i : Fin 3) : ℂ :=
  if i=1 then -↑(√((1-a)/2)) else ↑(√((1+a)/4))
def rates (Delta : ℝ) (i : Fin 3) : ℝ :=
  if i=0 then -Delta/2 else if i=1 then 0 else Delta/2
def weights (a : ℝ) (i : Fin 3) : ℂ := star (accept a i)*probe a i

theorem probe_normalized {a : ℝ} (ha : 0<a) (ha1 : a≤1) :
    (∑ i,‖probe a i‖^2)=1 ∧ (∑ i,‖accept a i‖^2)=1 := by
  have h0 : 0≤(1-a)/2 := by linarith
  have h1 : 0≤(1+a)/4 := by linarith
  have hn (x : ℝ) (hx : 0≤x) : ‖(↑(√x):ℂ)‖^2=x := by
    rw [Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (sqrt_nonneg _),sq_sqrt hx]
  have h01 : (0:Fin 3)≠1 := by decide
  have h21 : (2:Fin 3)≠1 := by decide
  constructor
  · rw [Fin.sum_univ_three]
    simp only [probe,h01,h21,if_false,if_true,hn _ h0,hn _ h1]
    ring
  · rw [Fin.sum_univ_three]
    simp only [accept,h01,h21,if_false,if_true,norm_neg,hn _ h0,hn _ h1]
    ring

theorem weights_formula {a : ℝ} (ha : 0<a) (ha1 : a≤1) (i : Fin 3) :
    weights a i=if i=1 then ↑(-(1-a)/2) else ↑((1+a)/4) := by
  have h0 : 0≤(1-a)/2 := by linarith
  have h1 : 0≤(1+a)/4 := by linarith
  unfold weights accept probe
  split_ifs with h
  · simp only [star_neg,Complex.star_def,Complex.conj_ofReal,neg_mul]
    rw [←Complex.ofReal_mul,←sq,sq_sqrt h0]
    push_cast; ring
  · rw [Complex.star_def,Complex.conj_ofReal,←Complex.ofReal_mul,←sq,sq_sqrt h1]

theorem weights_sum {a : ℝ} (ha : 0<a) (ha1 : a≤1) :
    ∑ i,weights a i=(↑a:ℂ) := by
  rw [Fin.sum_univ_three]
  simp [weights_formula ha ha1]
  ring

theorem rates_bound {Delta : ℝ} (hd : 0<Delta) (i : Fin 3) : |rates Delta i|≤Delta/2 := by
  fin_cases i <;> simp [rates,abs_of_nonneg (show 0≤Delta/2 by positivity),abs_of_nonpos (show -Delta/2≤0 by linarith)] <;> linarith

theorem spectral_model_amplitude {a Delta t : ℝ} (ha : 0<a) (ha1 : a≤1) :
    spectralAmplitude (rates Delta) (weights a) t=(↑(amplitude a (Delta*t/2)):ℂ) := by
  unfold spectralAmplitude
  rw [Fin.sum_univ_three]
  simp [weights_formula ha ha1,rates,amplitude]
  rw [show -(↑t*(-↑Delta/2)*I)=((↑Delta*↑t/2):ℂ)*I by ring,
    show -(↑t*(↑Delta/2)*I)=-((↑Delta*↑t/2):ℂ)*I by ring]
  unfold Complex.cos
  ring
def spectralProb (g : ι→ℝ) (w : ι→ℂ) (t : ℝ) : ℝ := ‖spectralAmplitude g w t‖^2

theorem spectral_model_prob {a Delta t : ℝ} (ha : 0<a) (ha1 : a≤1) :
    spectralProb (rates Delta) (weights a) t=prob a (Delta*t/2) := by
  rw [spectralProb,spectral_model_amplitude ha ha1,Complex.norm_real,Real.norm_eq_abs,sq_abs,prob]

theorem spectral_model_even (a x : ℝ) : prob a (-x)=prob a x := by simp [prob,amplitude,Real.cos_neg]

theorem exact_attaining_model {a beta Delta : ℝ} (ha : 0<a) (ha1 : a≤1)
    (hb : 0<beta) (hb1 : beta<1) (hD : 0<Delta) :
    let h := 2/Delta*arccos (target a beta)
    0<h ∧ spectralProb (rates Delta) (weights a) 0=a^2 ∧
    spectralProb (rates Delta) (weights a) h=beta*a^2 ∧
    spectralProb (rates Delta) (weights a) (-h)=beta*a^2 ∧
    (∀ t, |t|<h → beta*a^2<spectralProb (rates Delta) (weights a) t) ∧
    h+h=4/Delta*arccos (target a beta) := by
  dsimp only
  let h := 2/Delta*arccos (target a beta)
  have htheta : 0<arccos (target a beta) := arccos_pos.mpr (target_range ha ha1 hb hb1).2
  have hh : 0<h := by dsimp [h]; positivity
  have he : Delta*h/2=arccos (target a beta) := by dsimp [h]; field_simp [hD.ne']
  change 0<h ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ 
  refine ⟨hh,?_,?_,?_,?_,?_⟩
  · rw [spectral_model_prob ha ha1,mul_zero,zero_div,prob,amplitude_zero]
  · rw [spectral_model_prob ha ha1,he,prob_crossing ha ha1 hb hb1]
  · rw [spectral_model_prob ha ha1,mul_neg,neg_div,spectral_model_even,he,prob_crossing ha ha1 hb hb1]
  · intro t ht
    rw [spectral_model_prob ha ha1]
    have hθ : Delta*|t|/2<arccos (target a beta) := by rw [←he]; gcongr
    have hb0 := before_crossing ha ha1 hb hb1 (show 0≤Delta*|t|/2 by positivity) hθ
    rcases le_or_gt 0 t with hn|hn
    · rwa [abs_of_nonneg hn] at hb0
    · rwa [abs_of_neg hn,mul_neg,neg_div,spectral_model_even] at hb0
  · dsimp [h]; ring
theorem strict_local_peak {a beta Delta t : ℝ} (ha : 0<a) (ha1 : a≤1)
    (hb : 0<beta) (hb1 : beta<1) (hD : 0<Delta)
    (ht : t≠0) (hcross : |t|<2/Delta*arccos (target a beta)) :
    spectralProb (rates Delta) (weights a) t<a^2 := by
  let x := Delta*|t|/2
  have hx : 0<x := by dsimp [x]; positivity
  have hx1 : x<arccos (target a beta) := by
    dsimp [x]
    have hh : Delta*(2/Delta*arccos (target a beta))/2=arccos (target a beta) := by field_simp [hD.ne']
    rw [←hh]
    gcongr
  have hcos : Real.cos x<1 := by
    rw [←Real.cos_zero]
    exact Real.cos_lt_cos_of_nonneg_of_le_pi le_rfl (hx1.le.trans (arccos_le_pi _)) hx
  have ham : amplitude a x<a := by
    unfold amplitude
    nlinarith [mul_pos (show 0<1+a by linarith) (sub_pos.mpr hcos)]
  have hn : 0<prob a x := by
    have hh := before_crossing ha ha1 hb hb1 hx.le hx1
    nlinarith [mul_pos hb (sq_pos_of_pos ha)]
  have hapos : 0<amplitude a x := by
    have hcos' := Real.cos_lt_cos_of_nonneg_of_le_pi hx.le (arccos_le_pi _) hx1
    have hh := amplitude_at_crossing ha ha1 hb hb1
    have hamp : amplitude a (arccos (target a beta))<amplitude a x := by
      unfold amplitude
      nlinarith [mul_pos (show 0<1+a by linarith) (sub_pos.mpr hcos')]
    rw [hh] at hamp
    exact (mul_pos (sqrt_pos.mpr hb) ha).trans hamp
  have hp : prob a x<a^2 := (sq_lt_sq₀ hapos.le ha.le).mpr ham
  rw [spectral_model_prob ha ha1]
  dsimp [x] at hp
  rcases le_or_gt 0 t with h|h
  · rwa [abs_of_nonneg h] at hp
  · rwa [abs_of_neg h,mul_neg,neg_div,spectral_model_even] at hp

theorem finite_rank_one_width (g : ι→ℝ) (b psi : ι→ℂ) (P beta Delta s t : ℝ)
    (hP : 0<P) (hP1 : P≤1) (hb : 0<beta) (hb1 : beta<1)
    (hD : 0<Delta) (hs : 0<s) (ht : 0<t) (hg : ∀ i, |g i|≤Delta/2)
    (hn1 : ∑ i, ‖b i‖^2≤1) (hn2 : ∑ i,‖psi i‖^2≤1)
    (h0 : ∑ i,star (b i)*psi i=(↑(√P):ℂ))
    (hl : spectralProb g (fun i=>star (b i)*psi i) (-s)≤beta*P)
    (hr : spectralProb g (fun i=>star (b i)*psi i) t≤beta*P) :
    4/Delta*arccos (target (√P) beta)≤s+t := by
  have ha : 0<√P := sqrt_pos.mpr hP
  have ha1 : √P≤1 := by rw [sqrt_le_iff]; norm_num; exact hP1
  have hsq : (√beta*√P)^2=beta*P := by rw [mul_pow,sq_sqrt hb.le,sq_sqrt hP.le]
  have hleft : ‖spectralAmplitude g (fun i=>star (b i)*psi i) (-s)‖≤√beta*√P :=
    (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp (by rwa [hsq])
  have hright : ‖spectralAmplitude g (fun i=>star (b i)*psi i) t‖≤√beta*√P :=
    (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp (by rwa [hsq])
  exact finite_spectral_width g _ (√P) beta Delta s t ha ha1 hb hb1 hD hs ht hg
    (norm_weights hn1 hn2) h0 hleft hright
theorem finite_rank_one_width_phase_free (g : ι→ℝ) (b psi : ι→ℂ) (P beta Delta s t : ℝ)
    (hP : 0<P) (hP1 : P≤1) (hb : 0<beta) (hb1 : beta<1)
    (hD : 0<Delta) (hs : 0<s) (ht : 0<t) (hg : ∀ i, |g i|≤Delta/2)
    (hn1 : ∑ i, ‖b i‖^2≤1) (hn2 : ∑ i,‖psi i‖^2≤1)
    (h0 : ‖∑ i,star (b i)*psi i‖^2=P)
    (hl : spectralProb g (fun i=>star (b i)*psi i) (-s)≤beta*P)
    (hr : spectralProb g (fun i=>star (b i)*psi i) t≤beta*P) :
    4/Delta*arccos (target (√P) beta)≤s+t := by
  let z : ℂ := ∑ i,star (b i)*psi i
  have hz : ‖z‖=√P := by rw [←h0,sqrt_sq (norm_nonneg _)]
  have hzp : 0<‖z‖ := by rw [hz]; positivity
  let c : ℂ := star z/(↑‖z‖:ℂ)
  have hc : ‖c‖=1 := by
    change ‖star z/(↑‖z‖:ℂ)‖=1
    rw [norm_div,norm_star,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (norm_nonneg _),div_self hzp.ne']
  let p : ι→ℂ := fun i=>c*psi i
  have hp : ∑ i,‖p i‖^2≤1 := by
    simp only [p,Complex.norm_mul,hc,one_mul]
    exact hn2
  have hz' : c*z=(↑‖z‖:ℂ) := by
    change star z/(↑‖z‖:ℂ)*z=(↑‖z‖:ℂ)
    rw [div_mul_eq_mul_div,Complex.star_def,←Complex.normSq_eq_conj_mul_self,Complex.normSq_eq_norm_sq]
    push_cast
    field_simp [show (↑‖z‖:ℂ)≠0 by exact_mod_cast hzp.ne']
  have h0' : ∑ i,star (b i)*p i=(↑(√P):ℂ) := by
    calc _=c*z := by dsimp [z,p]; rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _; ring
      _=_ := by rw [hz',hz]
  have hprob (x : ℝ) : spectralProb g (fun i=>star (b i)*p i) x=
      spectralProb g (fun i=>star (b i)*psi i) x := by
    unfold spectralProb
    have he : spectralAmplitude g (fun i=>star (b i)*p i) x =
      c*spectralAmplitude g (fun i=>star (b i)*psi i) x := by
        unfold spectralAmplitude
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro i _
        dsimp [p]
        ring
    rw [he,Complex.norm_mul,hc,one_mul]
  exact finite_rank_one_width g b p P beta Delta s t hP hP1 hb hb1 hD hs ht hg hn1 hp h0'
    (by rwa [hprob]) (by rwa [hprob])
end
end Wild

#print axioms Wild.norm_weights
#print axioms Wild.probe
#print axioms Wild.accept
#print axioms Wild.rates
#print axioms Wild.weights
#print axioms Wild.probe_normalized
#print axioms Wild.weights_formula
#print axioms Wild.weights_sum
#print axioms Wild.rates_bound
#print axioms Wild.spectral_model_amplitude
#print axioms Wild.spectralProb
#print axioms Wild.spectral_model_prob
#print axioms Wild.spectral_model_even
#print axioms Wild.exact_attaining_model
#print axioms Wild.strict_local_peak
#print axioms Wild.finite_rank_one_width
#print axioms Wild.finite_rank_one_width_phase_free
