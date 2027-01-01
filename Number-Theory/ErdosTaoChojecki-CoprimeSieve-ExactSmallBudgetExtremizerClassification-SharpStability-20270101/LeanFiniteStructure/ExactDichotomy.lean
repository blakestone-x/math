import FiniteStructure
open scoped BigOperators
open Finset
namespace Erdos783
noncomputable section
theorem concentrated_anchor (A : Finset ℕ) (N : ℕ) (E r : ℝ)
    (hE : 0≤E) (hr : 0≤r) (hpair : pairMass A N≤E)
    (hm : 2*Real.sqrt E+r<mass (small A N)) :
    ∃ a∈small A N, mass (small A N)/2 < (a:ℝ)⁻¹ ∧
      Real.sqrt E+r/2 < (a:ℝ)⁻¹ := by
  by_contra! H
  have hw : ∀ a∈small A N, (a:ℝ)⁻¹≤mass (small A N)/2 := by
    intro a ha
    by_contra! H'
    linarith [H a ha H']
  have hh := small_mass_concentration A (small A N) N (mass (small A N)/2)
    (filter_subset _ _) (small_pair A N) hw
  have hsq := Real.sq_sqrt hE
  have hn := Real.sqrt_nonneg E
  nlinarith [mul_pos (show 0<mass (small A N)-2*Real.sqrt E by linarith)
    (show 0<mass (small A N)+2*Real.sqrt E by linarith)]
theorem reciprocal_gap (C : ℝ) (hC : 0<C) :
    ∃ d:ℝ, 0<d ∧ ∀ a:ℕ, C/2≤(a:ℝ)⁻¹ → 0≤C-(a:ℝ)⁻¹ →
      C-(a:ℝ)⁻¹<d → (a:ℝ)⁻¹=C := by
  classical
  let T : Finset ℕ := (range (⌊2/C⌋₊+1)).filter (fun (a:ℕ) => 0<C-(a:ℝ)⁻¹)
  by_cases hn : T.Nonempty
  · obtain ⟨a,ha,hle⟩ := exists_min_image T (fun (a:ℕ) => C-(a:ℝ)⁻¹) hn
    refine ⟨C-(a:ℝ)⁻¹,(mem_filter.1 ha).2,?_⟩
    intro b hb hb' hclose
    by_contra! hne
    have hp : 0<b := by
      by_contra! H
      have he : b=0 := by omega
      simp [he] at hb
      linarith
    have hbc : (b:ℝ)≤2/C := by
      have H := (le_div_iff₀ (by exact_mod_cast hp : 0<(b:ℝ))).1 (show C/2≤1/(b:ℝ) by rw [one_div]; exact hb)
      apply (le_div_iff₀ hC).2
      linarith
    have hbf : b≤⌊2/C⌋₊ := (Nat.le_floor_iff (by positivity)).2 hbc
    have hbm : b∈T := mem_filter.2 ⟨mem_range.2 (by omega),by
      rcases lt_or_gt_of_ne hne with h|h <;> linarith⟩
    linarith [hle b hbm]
  · refine ⟨1,by norm_num,?_⟩
    intro b hb hb' _
    by_contra! hne
    have hp : 0<b := by
      by_contra! H
      have he : b=0 := by omega
      simp [he] at hb
      linarith
    have hbc : (b:ℝ)≤2/C := by
      have H := (le_div_iff₀ (by exact_mod_cast hp : 0<(b:ℝ))).1 (show C/2≤1/(b:ℝ) by rw [one_div]; exact hb)
      apply (le_div_iff₀ hC).2
      linarith
    have hbf : b≤⌊2/C⌋₊ := (Nat.le_floor_iff (by positivity)).2 hbc
    have hbm : b∈T := mem_filter.2 ⟨mem_range.2 (by omega),by
      rcases lt_or_gt_of_ne hne with h|h <;> linarith⟩
    exact hn ⟨b,hbm⟩
theorem exact_small_budget_dichotomy (A : Finset ℕ) (N : ℕ) (C r η B : ℝ)
    (h : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → a.Coprime b)
    (hp : ∀ a∈A, 2≤a) (hN : 0<N) (hC : mass A≤C) (hC3:C<3)
    (hr : 0<r) (hB : mass (largeComposite A N)≤B)
    (hTail : ∀ a∈small A N, (a:ℝ)<2/r → mass (A.filter (fun b => N<a*b))≤η) :
    let D := deficit A N C
    let E := 2*D/(1-C/3)
    D+Real.sqrt E+η < C/2 →
    ∀ d>0, (∀ a:ℕ, C/2≤(a:ℝ)⁻¹ → 0≤C-(a:ℝ)⁻¹ → C-(a:ℝ)⁻¹<d → (a:ℝ)⁻¹=C) →
      (∀ a∈small A N, C/2≤(a:ℝ)⁻¹ → D+(a:ℝ)*E+mass (A.filter (fun b=>N<a*b))<d) →
    (mass (A \ primeTail A N)≤2*Real.sqrt E+r+B ∧
      C-mass (primeTail A N)≤D+2*Real.sqrt E+r+B) ∨
    ∃ a∈A, (a:ℝ)⁻¹=C ∧ A={a} := by
  dsimp only
  let D := deficit A N C
  let E := 2*D/(1-C/3)
  intro hsmall d hd hgap hclose
  have hpos : ∀ a∈A, 0<a := fun a ha => by have := hp a ha; omega
  have hh := main_pair_deficit A N C h hpos hN hC hC3
  have hE : 0≤E := div_nonneg (by linarith [hh.1]) (by linarith)
  have hpair : pairMass A N≤E := pairMass_bound A N C h hpos hN hC hC3
  by_cases H : mass (small A N)≤2*Real.sqrt E+r
  · left
    have he := mass_partition A N
    have hsplit : mass (A \ primeTail A N)+mass (primeTail A N)=mass A := by
      unfold mass
      exact sum_sdiff (filter_subset _ _)
    refine ⟨by linarith,by linarith [hh.2.1]⟩
  · right
    obtain ⟨a,ha,_,haw⟩ := concentrated_anchor A N E r hE hr.le hpair (lt_of_not_ge H)
    have haA : a∈A := (mem_filter.1 ha).1
    have ha0 : 0<(a:ℝ) := by exact_mod_cast hpos a haA
    have hs := Real.sqrt_nonneg E
    have ht : (a:ℝ)<2/r := by
      apply (lt_div_iff₀ hr).2
      have H' : r/2 < 1/(a:ℝ) := by rw [one_div]; linarith
      have H'' := (lt_div_iff₀ ha0).1 H'
      linarith
    have hu : (a:ℝ)*E ≤ Real.sqrt E := by
      have H' : Real.sqrt E ≤ 1/(a:ℝ) := by rw [one_div]; linarith
      have H'' := (le_div_iff₀ ha0).1 H'
      have Hi := mul_le_mul_of_nonneg_right H'' hs
      nlinarith [Real.sq_sqrt hE]
    have htail := hTail a ha ht
    have Hanchor := anchor_tail_mass A N a haA (hpos a haA)
    have hm := mul_le_mul_of_nonneg_left hpair ha0.le
    have hw : C/2≤(a:ℝ)⁻¹ := by linarith [hh.2.1]
    have hwC : (a:ℝ)⁻¹≤C := by
      have hp' := mass_mono {a} A (singleton_subset_iff.2 haA)
      simp [mass] at hp'
      exact hp'.trans (by simpa [mass] using hC)
    have heq := hgap a hw (by linarith) (by linarith [hclose a ha hw,hh.2.1])
    refine ⟨a,haA,heq,?_⟩
    apply Subset.antisymm ?_ (singleton_subset_iff.2 haA)
    intro b hb
    by_contra! H'
    have hab : a≠b := Ne.symm (by simpa using H')
    have hmass := mass_mono {a,b} A (insert_subset haA (singleton_subset_iff.2 hb))
    have he : mass {a,b}=(a:ℝ)⁻¹+(b:ℝ)⁻¹ := by simp [mass,hab]
    have hb0 : 0<(b:ℝ)⁻¹ := inv_pos.2 (by exact_mod_cast hpos b hb)
    linarith
end
end Erdos783

#print axioms Erdos783.concentrated_anchor
#print axioms Erdos783.reciprocal_gap
#print axioms Erdos783.exact_small_budget_dichotomy
