import CompositeCount
open scoped BigOperators Filter
open Finset
namespace Erdos783
noncomputable section
def Admissible (A : Finset ℕ) (N : ℕ) (C : ℝ) : Prop :=
  (∀ a∈A, 2≤a ∧ a≤N) ∧ (∀ a ∈ A, ∀ b ∈ A, a≠b → a.Coprime b) ∧ mass A≤C
def logError (N:ℕ) : ℝ := (Real.log (N:ℝ))⁻¹
/-- Uniform elementary number-theoretic input from the Chebyshev prime-count bound
and partial summation. The broad-tail estimate is needed only for anchors < 2 log N. -/
def ClassicalTailInput (C:ℝ) : Prop :=
  ∃ K0:ℝ, 0<K0 ∧ ∀ ε:ℝ, 0<ε → ∃ N0:ℕ, 2≤N0 ∧ ∀ N≥N0,
    0<logError N ∧ logError N≤ε ∧
    ∀ A:Finset ℕ, Admissible A N C →
      mass (largeComposite A N)≤K0*logError N ∧
      (∀ a∈small A N, (a:ℝ)<2/logError N →
        mass (A.filter (fun b=>N<a*b))≤ε) ∧
      (∀ a∈small A N, (a:ℝ)≤2/C →
        mass (A.filter (fun b=>N<a*b))≤K0*logError N)
theorem deficit_le_budget (A:Finset ℕ) (N:ℕ) (C:ℝ) (hN:0<N) :
    deficit A N C≤C := by
  unfold deficit uncovered
  have hc : ((sample N).filter (fun m=>active A m=∅)).card≤N := by
    simpa [sample] using card_filter_le (s:=sample N) (p:=fun m=>active A m=∅)
  have hdiv : (((sample N).filter (fun m=>active A m=∅)).card:ℝ)/(N:ℝ)≤1 :=
    (div_le_iff₀ (by exact_mod_cast hN)).2 (by simpa using (show (((sample N).filter (fun m=>active A m=∅)).card:ℝ)≤N by exact_mod_cast hc))
  linarith
set_option maxHeartbeats 1000000 in
theorem uniform_quantitative_small_budget (C:ℝ) (hC0:0<C) (hC1:C≤1)
    (hinput:ClassicalTailInput C) :
    ∃ K δ:ℝ, 0<K ∧ 0<δ ∧ ∃ N0:ℕ, ∀ N≥N0,
      ∀ A:Finset ℕ, Admissible A N C →
      let D := deficit A N C
      (mass (A \ primeTail A N)≤K*(Real.sqrt D+logError N) ∧
        0≤C-mass (primeTail A N) ∧ C-mass (primeTail A N)≤K*(Real.sqrt D+logError N)) ∨
      (D<δ ∧ ∃ a:ℕ, 2≤a ∧ (a:ℝ)⁻¹=C ∧ A={a}) := by
  obtain ⟨K0,hK0,hinput⟩ := hinput
  obtain ⟨d,hd,hgap⟩ := reciprocal_gap C hC0
  let L := 2/(1-C/3)
  have hL:0<L := div_pos (by norm_num) (by linarith)
  let δ := min 1 (min (C/8) (min ((C/8)^2/L) (d/(2*(1+2/C*L)))))
  have hδ:0<δ := by dsimp [δ]; positivity
  have hδ1:δ≤1 := min_le_left _ _
  have hδ2:δ≤C/8 := (min_le_right _ _).trans (min_le_left _ _)
  have hδ3:δ≤(C/8)^2/L := (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
  have hδ4:δ≤d/(2*(1+2/C*L)) := (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
  let ε := min (C/8) (d/(4*K0))
  have hε:0<ε := by dsimp [ε]; positivity
  obtain ⟨N0,hN0,hN⟩ := hinput ε hε
  let K := 2*Real.sqrt L+K0+2+C/Real.sqrt δ
  have hK:0<K := by dsimp [K]; positivity
  refine ⟨K,δ,hK,hδ,N0,?_⟩
  intro N hN' A ha
  have hNp:0<N := by omega
  have h := ha.2.1
  have hp : ∀ a∈A,0<a := fun a ha' => by have := (ha.1 a ha').1; omega
  have hc := ha.2.2
  have h3 : C<3 := by linarith
  obtain ⟨hr,hr',Htail⟩ := hN N hN'
  obtain ⟨hB,hTail,hFixed⟩ := Htail A ha
  let D := deficit A N C
  let E := 2*D/(1-C/3)
  change (mass (A \ primeTail A N)≤K*(Real.sqrt D+logError N) ∧
      0≤C-mass (primeTail A N) ∧ C-mass (primeTail A N)≤K*(Real.sqrt D+logError N)) ∨
    (D<δ ∧ ∃ a:ℕ, 2≤a ∧ (a:ℝ)⁻¹=C ∧ A={a})
  have Hdef := main_pair_deficit A N C h hp hNp hc h3
  have hD : 0≤D := Hdef.1
  have hDC : D≤C := deficit_le_budget A N C hNp
  have hPM : mass (primeTail A N)≤mass A := mass_mono _ _ (filter_subset _ _)
  have hDiff : mass (A \ primeTail A N)≤mass A := mass_mono _ _ sdiff_subset
  have hDs : D≤Real.sqrt D := by
    nlinarith [Real.sq_sqrt hD, Real.sqrt_nonneg D, Real.sqrt_le_one.2 (show D≤1 by linarith)]
  have hEL : E=L*D := by dsimp [E,L]; ring
  have hsE : Real.sqrt E = Real.sqrt L * Real.sqrt D := by rw [hEL,Real.sqrt_mul hL.le]
  have hK' : 2*Real.sqrt L+K0+2≤K := by
    change _≤2*Real.sqrt L+K0+2+C/Real.sqrt δ
    linarith [div_nonneg hC0.le (Real.sqrt_nonneg δ)]
  have hbasic : D+2*Real.sqrt E+logError N+K0*logError N≤K*(Real.sqrt D+logError N) := by
    rw [hsE]
    have h1 := mul_le_mul_of_nonneg_right hK' (Real.sqrt_nonneg D)
    have h2 := mul_le_mul_of_nonneg_right hK' hr.le
    nlinarith [Real.sqrt_nonneg L, mul_nonneg (Real.sqrt_nonneg L) hr.le,
      mul_nonneg hK0.le (Real.sqrt_nonneg D)]
  by_cases hsmall : D<δ
  · have hd1 : D<C/8 := hsmall.trans_le hδ2
    have hEsmall : E<(C/8)^2 := by
      rw [hEL]
      have H := (lt_div_iff₀ hL).1 (hsmall.trans_le hδ3)
      nlinarith
    have hEs : Real.sqrt E≤C/8 := by
      have hh : 0≤E := by rw [hEL]; positivity
      exact (Real.sqrt_le_iff).2 ⟨by positivity,hEsmall.le⟩
    have he1 : ε≤C/8 := min_le_left _ _
    have he2 : ε≤d/(4*K0) := min_le_right _ _
    have Hsmall : D+Real.sqrt E+ε<C/2 := by linarith
    have hclose : ∀ a∈small A N, C/2≤(a:ℝ)⁻¹ →
        D+(a:ℝ)*E+mass (A.filter (fun b=>N<a*b))<d := by
      intro a ha' haw
      have ha0 : 0<(a:ℝ) := by exact_mod_cast hp a (mem_filter.1 ha').1
      have hab : (a:ℝ)≤2/C := by
        have H := (le_div_iff₀ ha0).1 (show C/2≤1/(a:ℝ) by rwa [one_div])
        apply (le_div_iff₀ hC0).2
        linarith
      have htail := hFixed a ha' hab
      have hmx := mul_le_mul_of_nonneg_left hr' hK0.le
      have hεx := (le_div_iff₀ (by positivity : 0<4*K0)).1 he2
      have hproduct := mul_le_mul_of_nonneg_right hab (show 0≤E by rw [hEL]; positivity)
      have hd4 := (lt_div_iff₀ (by positivity : 0<2*(1+2/C*L))).1 (hsmall.trans_le hδ4)
      rw [hEL] at hproduct
      nlinarith
    rcases exact_small_budget_dichotomy A N C (logError N) ε (K0*logError N)
      h (fun a ha' => (ha.1 a ha').1) hNp hc h3 hr hB hTail Hsmall d hd hgap hclose with H|H
    · left
      refine ⟨by linarith [H.1],by linarith,by linarith [H.2]⟩
    · right
      obtain ⟨a,ha',heq,hset⟩ := H
      exact ⟨hsmall,a,(ha.1 a ha').1,heq,hset⟩
  · left
    have hδs : Real.sqrt δ≤Real.sqrt D := Real.sqrt_le_sqrt (le_of_not_gt hsmall)
    have hδp:0<Real.sqrt δ := Real.sqrt_pos.2 hδ
    have HK : C≤K*(Real.sqrt D+logError N) := by
      have hh := mul_le_mul_of_nonneg_left hδs (show 0≤C/Real.sqrt δ by positivity)
      have hh' : C/Real.sqrt δ * Real.sqrt δ = C := div_mul_cancel₀ _ hδp.ne'
      have hk : C/Real.sqrt δ≤K := by
        change C/Real.sqrt δ≤2*Real.sqrt L+K0+2+C/Real.sqrt δ
        linarith [Real.sqrt_nonneg L]
      nlinarith [mul_le_mul_of_nonneg_right hk (Real.sqrt_nonneg D),
        mul_nonneg hK.le hr.le]
    exact ⟨by linarith,by linarith,by linarith [mass_nonneg (primeTail A N)]⟩
end
end Erdos783

#print axioms Erdos783.Admissible
#print axioms Erdos783.logError
#print axioms Erdos783.ClassicalTailInput
#print axioms Erdos783.deficit_le_budget
#print axioms Erdos783.uniform_quantitative_small_budget
