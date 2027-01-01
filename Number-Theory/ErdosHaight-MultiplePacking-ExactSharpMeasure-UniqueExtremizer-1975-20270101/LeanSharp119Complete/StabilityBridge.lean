import StabilityProfile
import Primal
noncomputable section
namespace HaightStability

open Set MeasureTheory ENNReal
theorem term_cell_numerator (cert:Certified) (k:Fin 343) (n:ℕ) (hn:n<72) (j:Fin 9) {s:ℝ}
    (hl:(cellLo k:ℝ)<720*s) (hu:720*s<(cellHi k:ℝ)) :
    (termNumerator (n+1) j (cellLo k) (cellHi k):ℝ)=
        (3540:ℝ)*(Nat.factorial 72:ℝ)*termR n j s := by
  classical
  let n':Fin 72 := ⟨n,hn⟩
  have H := cell_test_constant cert k n' j.castSucc hl hu
  have H' := cell_test_constant cert k n' j.succ hl hu
  have hiff : s∈scaledDualInterval n j ↔ 2*(n+1)*bps j.castSucc<cellLo k+cellHi k ∧
      cellLo k+cellHi k<2*(n+1)*bps j.succ := by
    unfold scaledDualInterval
    change _/720<s ∧ s<_/720 ↔ _
    rw [div_lt_iff₀ (by norm_num : (0:ℝ)<720),lt_div_iff₀ (by norm_num : (0:ℝ)<720),mul_comm s 720]
    exact and_congr H.1 H'.2
  unfold termNumerator termR
  rw [hiff]
  split <;> rename_i h
  · push_cast
    have hnpos:0<n+1:=by omega
    have hdiv : n+1∣Nat.factorial 72 := Nat.dvd_factorial hnpos (by omega)
    rw [Nat.cast_div hdiv (by exact_mod_cast hnpos.ne' : ((n+1:ℕ):ℝ)≠0)]
    unfold coeffR
    have hnr : ((n+1:ℕ):ℝ)≠0 := by exact_mod_cast hnpos.ne'
    field_simp
  · simp

theorem numerator_identity (cert:Certified) (k:Fin 343) {s:ℝ}
    (hl:(cellLo k:ℝ)<720*s) (hu:720*s<(cellHi k:ℝ)) :
    (profileNumerator (cellLo k) (cellHi k):ℝ)=
       (3540:ℝ)*(Nat.factorial 72:ℝ)*(∑ n∈Finset.range 72, ∑ j:Fin 9,termR n j s) := by
  unfold profileNumerator
  push_cast
  simp only [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro n hn
  apply Finset.sum_congr rfl
  intro j hj
  exact term_cell_numerator cert k n (Finset.mem_range.mp hn) j hl hu
theorem cell_comparison (k:Fin 343) (r:ℕ) (hr:r∈points) {s:ℝ}
    (hl:(cellLo k:ℝ)<720*s) (hu:720*s<(cellHi k:ℝ)) :
    ((r:ℝ)<720*s ↔ 2*r<cellLo k+cellHi k) ∧
    (720*s<(r:ℝ) ↔ cellLo k+cellHi k<2*r) := by
  rw [points,List.mem_ofFn'] at hr
  obtain ⟨j,hj⟩:=hr
  rw [←hj]
  have H:=no_breakpoint_inside k j
  have H' : breakpoints j≤cellLo k ∨ cellHi k≤breakpoints j := by omega
  have hh := cells_strict k
  rcases H' with h|h
  · have h' : (breakpoints j:ℝ)≤cellLo k := by exact_mod_cast h
    constructor <;> constructor
    · intro _; omega
    · intro _; linarith
    · intro H; linarith
    · intro H; omega
  · have h' : (cellHi k:ℝ)≤breakpoints j := by exact_mod_cast h
    constructor <;> constructor
    · intro H; linarith
    · intro H; omega
    · intro _; omega
    · intro _; linarith
def exchangeHoles : Set ℝ := Ioo (5/3) (27/16) ∪ Ioo (20/9) (9/4) ∪ Ioo (8/3) (27/10)
theorem finite_profile_bounds (cert:Certified) {s:ℝ} (hs:1<s) (hs72:s<72)
    (havoid:∀ i:Fin 344,720*s≠(breakpoints i:ℝ)) :
    (1≤profile s) ∧ (s∉Haight.extremizer → ENNReal.ofReal (60/59:ℝ)≤profile s) ∧
    (s∉Haight.extremizer → s∉exchangeHoles → ENNReal.ofReal (60/59:ℝ)<profile s) := by
  obtain ⟨k,hl,hu⟩:=open_cell_cover hs hs72 havoid
  have H:=cert.cells k
  have he:=numerator_identity cert k hl hu
  have hpos : 0<(3540:ℝ)*(Nat.factorial 72:ℝ) := by positivity
  have hext : s∈Haight.extremizer ↔
      (1215<720*s ∧ 720*s<1600) ∨ (1800<720*s ∧ 720*s<1920) ∨
      (1944<720*s ∧ 720*s<2160) ∨ (3240<720*s ∧ 720*s<3600) ∨
      (4800<720*s ∧ 720*s<4860) := by
    constructor
    · intro h
      obtain ⟨i,hi⟩:=mem_iUnion.mp h
      fin_cases i <;> norm_num [Haight.lo,Haight.hi,Set.mem_Ioo,Matrix.cons_val,Fin.succ] at hi
      all_goals rcases hi with ⟨h1,h2⟩
      · exact Or.inl ⟨by linarith,by linarith⟩
      · exact Or.inr (Or.inl ⟨by linarith,by linarith⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨by linarith,by linarith⟩))
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by linarith,by linarith⟩)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨by linarith,by linarith⟩)))
    · rintro (h|h|h|h|h)
      all_goals rcases h with ⟨h1,h2⟩
      all_goals apply mem_iUnion.mpr
      · refine ⟨0,?_⟩; rw [show Haight.lo 0=(27/16:ℚ) by decide +kernel,show Haight.hi 0=(20/9:ℚ) by decide +kernel]; norm_num [Set.mem_Ioo]; constructor <;> linarith
      · refine ⟨1,?_⟩; rw [show Haight.lo 1=(5/2:ℚ) by decide +kernel,show Haight.hi 1=(8/3:ℚ) by decide +kernel]; norm_num [Set.mem_Ioo]; constructor <;> linarith
      · refine ⟨2,?_⟩; rw [show Haight.lo 2=(27/10:ℚ) by decide +kernel,show Haight.hi 2=(3:ℚ) by decide +kernel]; norm_num [Set.mem_Ioo]; constructor <;> linarith
      · refine ⟨3,?_⟩; rw [show Haight.lo 3=(9/2:ℚ) by decide +kernel,show Haight.hi 3=(5:ℚ) by decide +kernel]; norm_num [Set.mem_Ioo]; constructor <;> linarith
      · refine ⟨4,?_⟩; rw [show Haight.lo 4=(20/3:ℚ) by decide +kernel,show Haight.hi 4=(27/4:ℚ) by decide +kernel]; norm_num [Set.mem_Ioo]; constructor <;> linarith
  have h1215:=cell_comparison k 1215 (by decide +kernel) hl hu
  have h1600:=cell_comparison k 1600 (by decide +kernel) hl hu
  have h1800:=cell_comparison k 1800 (by decide +kernel) hl hu
  have h1920:=cell_comparison k 1920 (by decide +kernel) hl hu
  have h1944:=cell_comparison k 1944 (by decide +kernel) hl hu
  have h2160:=cell_comparison k 2160 (by decide +kernel) hl hu
  have h3240:=cell_comparison k 3240 (by decide +kernel) hl hu
  have h3600:=cell_comparison k 3600 (by decide +kernel) hl hu
  have h4800:=cell_comparison k 4800 (by decide +kernel) hl hu
  have h4860:=cell_comparison k 4860 (by decide +kernel) hl hu
  have h1200:=cell_comparison k 1200 (by decide +kernel) hl hu
  have h1620:=cell_comparison k 1620 (by decide +kernel) hl hu
  have hin : inside (cellLo k+cellHi k) ↔ s∈Haight.extremizer := by
    rw [hext,inside]
    simp only [←h1215.1,←h1600.2,←h1800.1,←h1920.2,←h1944.1,←h2160.2,
      ←h3240.1,←h3600.2,←h4800.1,←h4860.2]
    norm_num
  have hex : exchangeCell (cellLo k+cellHi k) ↔ s∈exchangeHoles := by
    rw [exchangeCell]
    simp only [←h1200.1,←h1215.2,←h1600.1,←h1620.2,←h1920.1,←h1944.2]
    simp only [exchangeHoles,Set.mem_union,Set.mem_Ioo]
    norm_num
    constructor
    · rintro (h|h|h)
      · exact Or.inl (Or.inl ⟨by linarith [h.1],by linarith [h.2]⟩)
      · exact Or.inl (Or.inr ⟨by linarith [h.1],by linarith [h.2]⟩)
      · exact Or.inr ⟨by linarith [h.1],by linarith [h.2]⟩
    · rintro ((h|h)|h)
      · exact Or.inl ⟨by linarith [h.1],by linarith [h.2]⟩
      · exact Or.inr (Or.inl ⟨by linarith [h.1],by linarith [h.2]⟩)
      · exact Or.inr (Or.inr ⟨by linarith [h.1],by linarith [h.2]⟩)
  have lower (r:ℝ) (hr:r≤∑ n∈Finset.range 72,∑ j:Fin 9,termR n j s) :
      ENNReal.ofReal r≤profile s := (ENNReal.ofReal_le_ofReal hr).trans (profile_lower_partial s 72)
  have lowerOff (ho:s∉Haight.extremizer) := (H.2 (fun h=>ho (hin.mp h))).1
  have hoReal (ho:s∉Haight.extremizer) :
      60/59≤∑ n∈Finset.range 72,∑ j:Fin 9,termR n j s := by
    have hh : (3600:ℝ)*(Nat.factorial 72:ℝ)≤(profileNumerator (cellLo k) (cellHi k):ℝ) := by exact_mod_cast lowerOff ho
    rw [he] at hh
    apply (le_of_mul_le_mul_left _ hpos)
    calc
      (3540:ℝ)*(Nat.factorial 72:ℝ)*(60/59)=3600*(Nat.factorial 72:ℝ) := by ring
      _ ≤ _ := hh
  refine ⟨?_,fun ho=>lower _ (hoReal ho),?_⟩
  · by_cases hs:s∈Haight.extremizer
    · have hh : (profileNumerator (cellLo k) (cellHi k):ℝ)=3540*(Nat.factorial 72:ℝ) := by exact_mod_cast H.1 (hin.mpr hs)
      rw [he] at hh
      have hh' : (1:ℝ)≤∑ n∈Finset.range 72,∑ j:Fin 9,termR n j s := by nlinarith
      simpa using lower _ hh'
    · exact (by norm_num : (1:ℝ≥0∞)≤ENNReal.ofReal (60/59:ℝ)).trans (lower _ (hoReal hs))
  · intro ho hx
    have hne : profileNumerator (cellLo k) (cellHi k)≠3600*Nat.factorial 72 :=
      fun h=>hx (hex.mp ((H.2 (fun h=>ho (hin.mp h))).2.mp h))
    have hh : (3600:ℝ)*(Nat.factorial 72:ℝ)<(profileNumerator (cellLo k) (cellHi k):ℝ) := by
      exact_mod_cast lt_of_le_of_ne (lowerOff ho) hne.symm
    rw [he] at hh
    have hh' : 60/59<∑ n∈Finset.range 72,∑ j:Fin 9,termR n j s := by
      apply (lt_of_mul_lt_mul_left _ hpos.le)
      calc
        (3540:ℝ)*(Nat.factorial 72:ℝ)*(60/59)=3600*(Nat.factorial 72:ℝ) := by ring
        _ < _ := hh
    exact ((ENNReal.ofReal_lt_ofReal_iff_of_nonneg (by norm_num : (0:ℝ)≤60/59)).mpr hh').trans_le (profile_lower_partial s 72)
end HaightStability

#print axioms HaightStability.term_cell_numerator
#print axioms HaightStability.numerator_identity
#print axioms HaightStability.cell_comparison
#print axioms HaightStability.exchangeHoles
#print axioms HaightStability.finite_profile_bounds
