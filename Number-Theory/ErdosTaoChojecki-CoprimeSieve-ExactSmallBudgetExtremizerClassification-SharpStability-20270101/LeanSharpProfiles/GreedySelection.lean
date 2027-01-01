import CriticalTail
open scoped BigOperators
open Finset
namespace Erdos783
noncomputable section
theorem greedy_mass_selection (A:Finset ℕ) (t e:ℝ) (ht:0≤t) (he:0≤e)
    (hp:∀ a∈A,0<a) (hw:∀ a∈A,(a:ℝ)⁻¹≤e) :
    ∃ B⊆A,mass B≤t ∧ min t (mass A)-e≤mass B := by
  classical
  let F := A.powerset.filter (fun B=>mass B≤t)
  have hF : F.Nonempty := ⟨∅,mem_filter.2 ⟨mem_powerset.2 (empty_subset _),by simpa [mass]⟩⟩
  obtain ⟨B,hBF,hmax⟩ := exists_max_image F mass hF
  have hBA := mem_powerset.1 (mem_filter.1 hBF).1
  have hbt := (mem_filter.1 hBF).2
  refine ⟨B,hBA,hbt,?_⟩
  by_cases hEq : B=A
  · rw [hEq]; linarith [min_le_right t (mass A)]
  · obtain ⟨a,haA,haB⟩ := exists_mem_notMem_of_card_lt_card (card_lt_card (ssubset_of_subset_of_ne hBA hEq))
    by_contra! H
    have ha' := hw a haA
    have hmass : mass (insert a B) = (a:ℝ)⁻¹+mass B := by unfold mass; rw [sum_insert haB]
    have hInsert : insert a B∈F := mem_filter.2 ⟨mem_powerset.2 (insert_subset haA hBA),by
      rw [hmass]
      linarith [min_le_left t (mass A)]⟩
    have Hmax := hmax (insert a B) hInsert
    have hpa : 0<(a:ℝ)⁻¹ := inv_pos.2 (by exact_mod_cast hp a haA)
    linarith
theorem strict_mass_selection (A:Finset ℕ) (t e:ℝ) (ht:0<t) (he:0≤e)
    (hp:∀ a∈A,0<a) (hw:∀ a∈A,(a:ℝ)⁻¹≤e) :
    ∃ B⊆A,mass B<t ∧ min t (mass A)-2*e≤mass B := by
  obtain ⟨B,hBA,hBt,hB⟩ := greedy_mass_selection A t e ht.le he hp hw
  rcases lt_or_eq_of_le hBt with H|H
  · exact ⟨B,hBA,H,by linarith⟩
  · have hne : B.Nonempty := by
      by_contra! hne
      have he : B=∅ := hne
      simp [he,mass] at H
      linarith
    obtain ⟨a,ha⟩ := hne
    have hh := sum_erase_add (s:=B) (f:=fun a:ℕ=>(a:ℝ)⁻¹) (a:=a) ha
    change mass (B.erase a)+(a:ℝ)⁻¹=mass B at hh
    have hpa : 0<(a:ℝ)⁻¹ := by exact inv_pos.2 (by exact_mod_cast hp a (hBA ha))
    exact ⟨B.erase a,(erase_subset _ _).trans hBA,by linarith,by linarith [hw a (hBA ha)]⟩
theorem finite_profile_selection {ι:Type*} [DecidableEq ι] (I:Finset ι)
    (A:ι→Finset ℕ) (t:ι→ℝ) (e:ℝ) (he:0≤e)
    (ht:∀ i∈I,0≤t i)
    (hp:∀ i∈I,∀ a∈A i,0<a)
    (hw:∀ i∈I,∀ a∈A i,(a:ℝ)⁻¹≤e) :
    ∃ B:ι→Finset ℕ, ∀ i∈I,B i⊆A i ∧ mass (B i)≤t i ∧
      min (t i) (mass (A i))-e≤mass (B i) := by
  classical
  have H : ∀ i:ι, ∃ B:Finset ℕ, i∈I → B⊆A i ∧ mass B≤t i ∧
      min (t i) (mass (A i))-e≤mass B := by
    intro i
    by_cases hi:i∈I
    · obtain ⟨B,h1,h2,h3⟩ := greedy_mass_selection (A i) (t i) e (ht i hi) he (hp i hi) (hw i hi)
      exact ⟨B,fun _=>⟨h1,h2,h3⟩⟩
    · exact ⟨∅,fun H=>(hi H).elim⟩
  choose B hB using H
  exact ⟨B,hB⟩
end
end Erdos783

#print axioms Erdos783.greedy_mass_selection
#print axioms Erdos783.strict_mass_selection
#print axioms Erdos783.finite_profile_selection
