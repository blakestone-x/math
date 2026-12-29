import Mathlib.Tactic.NormNum
import Word
import Mathlib.Data.Rat.Lemmas
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FieldSimp
open scoped BigOperators
namespace PinwheelDyadic

theorem geometric_clock_sum (k : ℕ) : (∑ h∈Finset.range k,1/(2:ℚ)^(h+1))=1-1/(2:ℚ)^k := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    rw [Finset.sum_range_succ,ih,pow_succ]
    have hn : (2:ℚ)^k≠0 := pow_ne_zero _ (by decide)
    field_simp [hn,pow_succ]
    ring

theorem exact_clock_density (w k : ℕ) (hw : 0<w) :
    (∑ j : Fin k × Fin w,1/((w:ℚ)*2^(j.1.val+1)))=1-1/(2:ℚ)^k := by
  rw [Fintype.sum_prod_type]
  have hw' : (w:ℚ)≠0 := by exact_mod_cast hw.ne'
  have hh : ∀ j : Fin k,(∑ _r : Fin w,1/((w:ℚ)*2^(j.val+1)))=1/(2:ℚ)^(j.val+1) := by
    intro j
    simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
    field_simp [hw',pow_ne_zero _ (by decide : (2:ℚ)≠0)]
  simp_rw [hh]
  rw [←geometric_clock_sum k]
  exact Fin.sum_univ_eq_sum_range (fun h=>1/(2:ℚ)^(h+1)) k

variable {I : Type*} [Fintype I]
def slack (T : ℚ) (b δ : I→ℚ) : ℚ := ∑ i, (1/(T*b i-δ i)-1/(T*b i))

theorem denominator_half (T Δ b δ : ℚ) (hT : 0<T) (hb : 1≤b) (hδ : δ≤Δ) (hΔ : 2*Δ<T) : T*b/2≤T*b-δ := by
  have hm := mul_le_mul_of_nonneg_left hb (le_of_lt hT)
  linarith

theorem slack_term (T b δ : ℚ) (hT : 0<T) (hb : 0<b) (hd : 0<T*b-δ) :
    1/(T*b-δ)-1/(T*b)=δ/((T*b)*(T*b-δ)) := by
  have htb := mul_pos hT hb
  field_simp [ne_of_gt htb,ne_of_gt hd,ne_of_gt hT,ne_of_gt hb]
  ring

theorem slack_term_bound (T Δ b δ : ℚ) (hT : 0<T) (hb : 1≤b) (hδ : 0≤δ) (hδΔ : δ≤Δ) (hΔ : 2*Δ<T) :
    0≤1/(T*b-δ)-1/(T*b) ∧ 1/(T*b-δ)-1/(T*b)≤2*Δ/T^2 := by
  have hh := denominator_half T Δ b δ hT hb hδΔ hΔ
  have htb : 0<T*b := mul_pos hT (by linarith)
  have hd : 0<T*b-δ := by linarith
  rw [slack_term T b δ hT (by linarith) hd]
  constructor
  · exact div_nonneg hδ (le_of_lt (mul_pos htb hd))
  · have hden : T^2≤2*((T*b)*(T*b-δ)) := by
      have hm := mul_le_mul_of_nonneg_left hb (le_of_lt hT)
      have h1 := mul_le_mul_of_nonneg_left hm (le_of_lt hT)
      have h2 := mul_le_mul_of_nonneg_right hm (le_of_lt htb)
      have h3 := mul_le_mul_of_nonneg_left hh (le_of_lt htb)
      nlinarith
    apply (div_le_div_iff₀ (mul_pos htb hd) (by positivity : 0<T^2)).mpr
    have hΔ0 : 0≤Δ := hδ.trans hδΔ
    have h1 := mul_le_mul_of_nonneg_right hδΔ (by positivity : 0≤T^2)
    have h2 := mul_le_mul_of_nonneg_left hden hΔ0
    nlinarith

theorem slack_bound (T Δ : ℚ) (b δ : I→ℚ) (hT : 0<T) (hb : ∀ i,1≤b i) (hδ : ∀ i,0≤δ i)
    (hδΔ : ∀ i,δ i≤Δ) (hΔ : 2*Δ<T) : 0≤slack T b δ ∧ slack T b δ≤2*(Fintype.card I:ℚ)*Δ/T^2 := by
  unfold slack
  constructor
  · exact Finset.sum_nonneg (fun i _ => (slack_term_bound T Δ (b i) (δ i) hT (hb i) (hδ i) (hδΔ i) hΔ).1)
  · calc
      _ ≤ ∑ _i : I,2*Δ/T^2 := Finset.sum_le_sum (fun i _=>(slack_term_bound T Δ (b i) (δ i) hT (hb i) (hδ i) (hδΔ i) hΔ).2)
      _ = _ := by simp; ring

theorem slack_positive (T Δ : ℚ) (b δ : I→ℚ) (hT : 0<T) (hb : ∀ i,1≤b i) (hδ : ∀ i,0≤δ i)
    (hδΔ : ∀ i,δ i≤Δ) (hΔ : 2*Δ<T) (hpos : ∃ i,0<δ i) : 0<slack T b δ := by
  classical
  obtain ⟨i,hi⟩ := hpos
  have hh : 0<T*b i-δ i := by
    have hh1 := denominator_half T Δ (b i) (δ i) hT (hb i) (hδΔ i) hΔ
    have hh2 : 0<T*b i := mul_pos hT (by linarith [hb i])
    linarith
  have hp : 0<1/(T*b i-δ i)-1/(T*b i) := by
    rw [slack_term T (b i) (δ i) hT (by linarith [hb i]) hh]
    exact div_pos hi (mul_pos (mul_pos hT (by linarith [hb i])) hh)
  exact hp.trans_le (Finset.single_le_sum (f:=fun i=>1/(T*b i-δ i)-1/(T*b i))
    (fun j _=>(slack_term_bound T Δ (b j) (δ j) hT (hb j) (hδ j) (hδΔ j) hΔ).1) (Finset.mem_univ i))

-- Exact total density including all w*k clock labels and every payload label.
def totalDensity (w k : ℕ) (b δ : I→ℚ) : ℚ :=
    (∑ i,1/((w:ℚ)*2^k*b i-δ i))+(∑ j : Fin k×Fin w,1/((w:ℚ)*2^(j.1.val+1)))

theorem density_identity (w k : ℕ) (hw : 0<w) (b δ : I→ℚ) (hsat : ∑ i,1/b i=(w:ℚ)) :
    totalDensity w k b δ=1+slack ((w:ℚ)*2^k) b δ := by
  have hw' : (w:ℚ)≠0 := by exact_mod_cast hw.ne'
  have hp : (2:ℚ)^k≠0 := pow_ne_zero _ (by decide)
  have hbase : ∑ i,1/((w:ℚ)*2^k*b i)=1/(2:ℚ)^k := by
    calc
      _ = ∑ i,(1/b i)*(((w:ℚ)*2^k)⁻¹) := by
        apply Finset.sum_congr rfl
        intro i _
        rw [div_mul_eq_div_div_swap,div_eq_mul_inv]
      _ = _ := by rw [←Finset.sum_mul,hsat]; field_simp [hw',hp]
  unfold totalDensity slack
  rw [exact_clock_density w k hw,Finset.sum_sub_distrib,hbase]
  ring

theorem density_near_one (w k : ℕ) (hw : 0<w) (b δ : I→ℚ) (Δ ε : ℚ)
    (hsat : ∑ i,1/b i=(w:ℚ)) (hb : ∀ i,1≤b i) (hδ : ∀ i,0≤δ i) (hδΔ : ∀ i,δ i≤Δ)
    (hΔ : 2*Δ<(w:ℚ)*2^k) (hpos : ∃ i,0<δ i)
    (hε : 2*(Fintype.card I:ℚ)*Δ/((w:ℚ)*2^k)^2<ε) : 1<totalDensity w k b δ ∧ totalDensity w k b δ<1+ε := by
  have hT : 0<(w:ℚ)*2^k := by positivity
  rw [density_identity w k hw b δ hsat]
  have hl := slack_positive _ _ b δ hT hb hδ hδΔ hΔ hpos
  have hu := (slack_bound _ _ b δ hT hb hδ hδΔ hΔ).2
  constructor <;> linarith
end PinwheelDyadic

#print axioms PinwheelDyadic.geometric_clock_sum
#print axioms PinwheelDyadic.exact_clock_density
#print axioms PinwheelDyadic.slack
#print axioms PinwheelDyadic.denominator_half
#print axioms PinwheelDyadic.slack_term
#print axioms PinwheelDyadic.slack_term_bound
#print axioms PinwheelDyadic.slack_bound
#print axioms PinwheelDyadic.slack_positive
#print axioms PinwheelDyadic.totalDensity
#print axioms PinwheelDyadic.density_identity
#print axioms PinwheelDyadic.density_near_one
