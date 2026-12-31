import Lead.BothProperty
namespace Lead
open MeasureTheory Set
open scoped BigOperators ENNReal
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

def topAtomic (ν : Measure ℝ) : Prop := ∃ a : ℝ, ν (Ioi a)=0 ∧ 0<ν {a}

theorem strict_tail_small (ν : Measure ℝ) [IsProbabilityMeasure ν] (h : ¬topAtomic ν) (ε : ℝ≥0∞) (he : 0<ε) :
    ∃ x : ℝ, 0<ν (Ioi x) ∧ ν (Ioi x)<ε := by
  by_contra H
  push Not at H
  have Hpos (x : ℝ) : ν (Ioi x) ≠ 0 → ε≤ν (Ioi x) := fun h0 => H x (bot_lt_iff_ne_bot.mpr h0)
  let S : Set ℝ := {x | ν (Ioi x)=0}
  have hanti : Antitone (fun r : ℝ => Ioi r) := fun a b hab => Ioi_subset_Ioi_iff.mpr hab
  have hI : (⋂ r : ℝ, Ioi r) = ∅ := by ext x; simp; exact ⟨x,le_rfl⟩
  have hInf := hanti.measure_iInter (μ:=ν) (fun r => measurableSet_Ioi.nullMeasurableSet) ⟨0,measure_ne_top ν _⟩
  rw [hI,measure_empty] at hInf
  have hS : S.Nonempty := by
    by_contra h0
    have hh : ε≤⨅ r : ℝ, ν (Ioi r) := le_iInf (fun r => Hpos r (fun hr => h0 ⟨r,hr⟩))
    rw [←hInf] at hh
    exact (not_le_of_gt he) hh
  have hU : (⋃ r : ℝ, Ioi r) = univ := by ext x; simp
  have hSup := hanti.measure_iUnion (μ:=ν)
  rw [hU,measure_univ] at hSup
  have hex : ∃ r : ℝ, ν (Ioi r) ≠ 0 := by
    by_contra H0; push Not at H0
    simp [H0] at hSup
  obtain ⟨r,hr⟩ := hex
  have hSbdd : BddBelow S := by
    refine ⟨r,fun x hx => le_of_not_gt ?_⟩
    intro hx'
    exact hr (le_antisymm (le_trans (measure_mono (Ioi_subset_Ioi_iff.mpr hx'.le)) (le_of_eq hx)) bot_le)
  let b := sInf S
  have hzabove (x : ℝ) (hx : b<x) : ν (Ioi x)=0 := by
    obtain ⟨r,hr,hr'⟩ := (csInf_lt_iff hSbdd hS).mp hx
    exact le_antisymm (le_trans (measure_mono (Ioi_subset_Ioi_iff.mpr hr'.le)) (le_of_eq hr)) bot_le
  have hzb : ν (Ioi b)=0 := by
    let f : ℕ→Set ℝ := fun n => Ioi (b+1/((n:ℝ)+1))
    have hm : Monotone f := by
      intro n m hnm
      apply Ioi_subset_Ioi_iff.mpr
      have hh : (n:ℝ)+1≤(m:ℝ)+1 := by exact_mod_cast Nat.succ_le_succ hnm
      exact add_le_add_right (one_div_le_one_div_of_le (by positivity) hh) _
    have hU' : (⋃ n, f n) = Ioi b := by
      ext x; simp only [f,mem_iUnion,mem_Ioi]
      constructor
      · rintro ⟨n,hn⟩
        have hpos : 0<1/((n:ℝ)+1) := by positivity
        linarith
      · intro hx
        obtain ⟨n,hn⟩ := exists_nat_gt (1/(x-b))
        refine ⟨n,?_⟩
        have hh := (div_lt_iff₀ (sub_pos.mpr hx)).mp hn
        have h1 : 1/((n:ℝ)+1)<x-b := (div_lt_iff₀ (by positivity)).mpr (by nlinarith)
        linarith
    rw [←hU',hm.measure_iUnion]
    apply le_antisymm (iSup_le (fun n => by
      have hn : b<b+1/((n:ℝ)+1) := by
        have hpos : 0<1/((n:ℝ)+1) := by positivity
        linarith
      exact le_of_eq (hzabove _ hn))) bot_le
  have hposbelow (x : ℝ) (hx : x<b) : ε≤ν (Ioi x) := Hpos x (fun h0 => (not_le_of_gt hx) (csInf_le hSbdd h0))
  have hbI : ε≤ν (Ici b) := by
    let f : ℕ→Set ℝ := fun n => Ioi (b-1/((n:ℝ)+1))
    have ha : Antitone f := by
      intro n m hnm
      apply Ioi_subset_Ioi_iff.mpr
      have hh : (n:ℝ)+1≤(m:ℝ)+1 := by exact_mod_cast Nat.succ_le_succ hnm
      exact sub_le_sub_left (one_div_le_one_div_of_le (by positivity) hh) _
    have hI' : (⋂ n, f n) = Ici b := by
      ext x; simp only [f,mem_iInter,mem_Ioi,mem_Ici]
      constructor
      · intro hx; by_contra hh; push Not at hh
        obtain ⟨n,hn⟩ := exists_nat_gt (1/(b-x))
        have h1 : 1/((n:ℝ)+1)<b-x := (div_lt_iff₀ (by positivity)).mpr (by have H := (div_lt_iff₀ (sub_pos.mpr hh)).mp hn; nlinarith)
        have H := hx n; linarith
      · intro hx n; have hf : 0<1/((n:ℝ)+1) := by positivity
        linarith
    rw [←hI',ha.measure_iInter (fun n => measurableSet_Ioi.nullMeasurableSet) ⟨0,measure_ne_top ν _⟩]
    apply le_iInf
    intro n; apply hposbelow
    have hpos : 0<1/((n:ℝ)+1) := by positivity
    linarith
  have hb : ν (Ici b) ≤ ν {b} := by
    have heq : Ici b = {b} ∪ Ioi b := by
      ext x; simp only [mem_Ici,mem_union,mem_singleton_iff,mem_Ioi]
      exact le_iff_eq_or_lt.trans (by tauto)
    rw [heq]
    exact le_trans (measure_union_le _ _) (by rw [hzb,add_zero])
  exact h ⟨b,hzb,lt_of_lt_of_le he (le_trans hbI hb)⟩

end Lead

#print axioms Lead.topAtomic
#print axioms Lead.strict_tail_small
