import Quota
open scoped BigOperators
namespace PinwheelDyadic
variable {I : Type*} [Fintype I]

def deficit (T : ℚ) (b δ f : I→ℚ) (i : I) : ℚ := 1/(T*b i-δ i)-f i

theorem base_density (T w : ℚ) (b : I→ℚ) (hsat : ∑ i,1/b i=w) : ∑ i,1/(T*b i)=w/T := by
  calc
    _ = ∑ i,(1/b i)*T⁻¹ := by apply Finset.sum_congr rfl; intro i _; rw [div_mul_eq_div_div_swap,div_eq_mul_inv]
    _ = _ := by rw [←Finset.sum_mul,hsat,div_eq_mul_inv]

theorem deficit_total (T w : ℚ) (b δ f : I→ℚ) (hsat : ∑ i,1/b i=w) (hf : w/T≤∑ i,f i) :
    ∑ i,deficit T b δ f i≤slack T b δ := by
  unfold deficit slack
  rw [Finset.sum_sub_distrib,Finset.sum_sub_distrib,base_density T w b hsat]
  linarith

theorem forced_frequency (T w Δ bmax : ℚ) (b δ f : I→ℚ) (hT : 0<T) (hb : ∀ i,1≤b i) (hbmax : ∀ i,b i≤bmax)
    (hδ : ∀ i,0≤δ i) (hδΔ : ∀ i,δ i≤Δ) (hΔ : 2*Δ<T) (hsat : ∑ i,1/b i=w)
    (hf : w/T≤∑ i,f i) (hfup : ∀ i,f i≤1/(T*b i-δ i))
    (hlarge : 2*(Fintype.card I:ℚ)*Δ*bmax<T) (i : I) : 0<f i := by
  classical
  have hbmax0 : 0<bmax := by linarith [hb i,hbmax i]
  have htbi : 0<T*b i := mul_pos hT (by linarith [hb i])
  have hdi : 0<T*b i-δ i := by linarith [denominator_half T Δ (b i) (δ i) hT (hb i) (hδΔ i) hΔ]
  have hdef : deficit T b δ f i≤slack T b δ := (Finset.single_le_sum (f:=deficit T b δ f) (fun j _=>sub_nonneg.mpr (hfup j)) (Finset.mem_univ i)).trans (deficit_total T w b δ f hsat hf)
  have hD := (slack_bound T Δ b δ hT hb hδ hδΔ hΔ).2
  have hrec : 1/(T*bmax)≤1/(T*b i-δ i) := by
    apply (div_le_div_iff₀ (mul_pos hT hbmax0) hdi).mpr
    have hh := mul_le_mul_of_nonneg_left (hbmax i) (le_of_lt hT)
    linarith [hδ i]
  have hstrict : 2*(Fintype.card I:ℚ)*Δ/T^2<1/(T*bmax) := by
    apply (div_lt_div_iff₀ (by positivity : 0<T^2) (mul_pos hT hbmax0)).mpr
    have hh := mul_lt_mul_of_pos_right hlarge hT
    nlinarith
  unfold deficit at hdef
  linarith

theorem frequency_upper (T w Δ : ℚ) (b δ f : I→ℚ) (hT : 0<T) (hb : ∀ i,1≤b i)
    (hδΔ : ∀ i,δ i≤Δ) (hΔ : 2*Δ<T) (hsat : ∑ i,1/b i=w) (hfup : ∀ i,f i≤1/(T*b i-δ i)) : ∑ i,f i≤2*w/T := by
  have hh : ∀ i, f i≤2/(T*b i) := by
    intro i
    refine (hfup i).trans ?_
    have hdi := denominator_half T Δ (b i) (δ i) hT (hb i) (hδΔ i) hΔ
    have htb : 0<T*b i := mul_pos hT (by linarith [hb i])
    exact (div_le_div_iff₀ (by linarith [hdi]) htb).mpr (by linarith)
  calc
    _ ≤ ∑ i,2/(T*b i) := Finset.sum_le_sum (fun i _=>hh i)
    _ = 2*(∑ i,1/(T*b i)) := by rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _; ring
    _ = _ := by rw [base_density T w b hsat]; ring

-- Exact per-occurrence deviation inequality and aggregate gap-density arithmetic.
theorem deviation_term (g t δ : ℚ) (hδ : 0≤δ) (hg : t-δ≤g) : |g-t|≤g-(t-δ)+δ := by
  rw [abs_le]; constructor <;> linarith

theorem gap_deviation_sum {K : Type*} [Fintype K] (g : K→ℚ) (t δ P : ℚ) (hδ : 0≤δ)
    (hgap : ∀ j,t-δ≤g j) (hP : ∑ j,g j=P) :
    ∑ j,|g j-t|≤P-(Fintype.card K:ℚ)*(t-δ)+(Fintype.card K:ℚ)*δ := by
  have hh : ∑ j,|g j-t|≤∑ j,(g j-(t-δ)+δ) := Finset.sum_le_sum (fun j _=>deviation_term (g j) t δ hδ (hgap j))
  simp [Finset.sum_add_distrib,Finset.sum_sub_distrib,hP,nsmul_eq_mul] at hh; linarith

theorem deviation_density_bound (T w Δ bmax : ℚ) (b δ f : I→ℚ) (hT : 0<T) (hb : ∀ i,1≤b i) (hbmax : ∀ i,b i≤bmax)
    (hδ : ∀ i,0≤δ i) (hδΔ : ∀ i,δ i≤Δ) (hΔ : 2*Δ<T) (hsat : ∑ i,1/b i=w)
    (hf : w/T≤∑ i,f i) (hf0 : ∀ i,0≤f i) (hfup : ∀ i,f i≤1/(T*b i-δ i))
    (hbmax0 : 0≤bmax) (hΔ0 : 0≤Δ) :
    ∑ i,(1-f i*(T*b i-δ i)+δ i*f i)≤2*Δ*((Fintype.card I:ℚ)*bmax+w)/T := by
  have hh : ∀ i,1-f i*(T*b i-δ i)+δ i*f i ≤ T*bmax*deficit T b δ f i+Δ*f i := by
    intro i
    have htbi : 0<T*b i := mul_pos hT (by linarith [hb i])
    have hdi : 0<T*b i-δ i := by linarith [denominator_half T Δ (b i) (δ i) hT (hb i) (hδΔ i) hΔ]
    have hz : 0≤deficit T b δ f i := sub_nonneg.mpr (hfup i)
    have he : (T*b i-δ i)*deficit T b δ f i=1-f i*(T*b i-δ i) := by unfold deficit; field_simp [ne_of_gt hdi]
    have h1 : T*b i-δ i≤T*bmax := by have hh:=mul_le_mul_of_nonneg_left (hbmax i) (le_of_lt hT); linarith [hδ i]
    have h2 := mul_le_mul_of_nonneg_right h1 hz
    have h3 := mul_le_mul_of_nonneg_right (hδΔ i) (hf0 i)
    linarith
  have hdef := (deficit_total T w b δ f hsat hf).trans (slack_bound T Δ b δ hT hb hδ hδΔ hΔ).2
  have hfreq := frequency_upper T w Δ b δ f hT hb hδΔ hΔ hsat hfup
  calc
    _ ≤ ∑ i,(T*bmax*deficit T b δ f i+Δ*f i) := Finset.sum_le_sum (fun i _=>hh i)
    _ = T*bmax*(∑ i,deficit T b δ f i)+Δ*(∑ i,f i) := by rw [Finset.sum_add_distrib,←Finset.mul_sum,←Finset.mul_sum]
    _ ≤ T*bmax*(2*(Fintype.card I:ℚ)*Δ/T^2)+Δ*(2*w/T) := add_le_add (mul_le_mul_of_nonneg_left hdef (mul_nonneg (le_of_lt hT) hbmax0)) (mul_le_mul_of_nonneg_left hfreq hΔ0)
    _ = _ := by field_simp [ne_of_gt hT]
end PinwheelDyadic

#print axioms PinwheelDyadic.deficit
#print axioms PinwheelDyadic.base_density
#print axioms PinwheelDyadic.deficit_total
#print axioms PinwheelDyadic.forced_frequency
#print axioms PinwheelDyadic.frequency_upper
#print axioms PinwheelDyadic.deviation_term
#print axioms PinwheelDyadic.gap_deviation_sum
#print axioms PinwheelDyadic.deviation_density_bound
