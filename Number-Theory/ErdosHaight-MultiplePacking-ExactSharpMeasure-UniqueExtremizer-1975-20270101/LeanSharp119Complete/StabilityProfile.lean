import StabilityCertBase
import Mathlib.MeasureTheory.Integral.Lebesgue.Add
noncomputable section
namespace HaightStability

open Set MeasureTheory ENNReal
open scoped BigOperators
def dualInterval (j:Fin 9) : Set ℝ := Ioo ((bps j.castSucc:ℝ)/720) ((bps j.succ:ℝ)/720)
def scaledDualInterval (n:ℕ) (j:Fin 9) : Set ℝ :=
    Ioo ((n+1:ℕ)*(bps j.castSucc:ℝ)/720) ((n+1:ℕ)*(bps j.succ:ℝ)/720)
def coeffR (n:ℕ) (j:Fin 9) : ℝ := (weights j:ℝ)/(3540*(n+1:ℕ))
def termR (n:ℕ) (j:Fin 9) (s:ℝ) : ℝ := by
  classical
  exact if s∈scaledDualInterval n j then coeffR n j else 0
def profile (s:ℝ) : ℝ≥0∞ := ∑ j:Fin 9, ∑' n:ℕ, ENNReal.ofReal (termR n j s)
theorem coeff_nonneg (n:ℕ) (j:Fin 9) : 0≤coeffR n j := by unfold coeffR; positivity
theorem term_nonneg (n:ℕ) (j:Fin 9) (s:ℝ) : 0≤termR n j s := by
  classical
  unfold termR
  split <;> simp [coeff_nonneg]
theorem profile_lower_partial (s:ℝ) (N:ℕ) :
    ENNReal.ofReal (∑ n∈Finset.range N, ∑ j:Fin 9,termR n j s)≤profile s := by
  rw [ENNReal.ofReal_sum_of_nonneg (fun n hn=>Finset.sum_nonneg fun j hj=>term_nonneg n j s)]
  simp_rw [ENNReal.ofReal_sum_of_nonneg (fun j hj=>term_nonneg _ j s)]
  rw [Finset.sum_comm]
  exact Finset.sum_le_sum (fun j hj=> ENNReal.sum_le_tsum _)
theorem breakpoints_monotone : StrictMono breakpoints := (Fin.strictMono_iff_lt_succ).mpr cells_strict
theorem open_cell_cover {s:ℝ} (hs:1<s) (hs72:s<72) (havoid:∀ i:Fin 344,720*s≠(breakpoints i:ℝ)) :
    ∃ k:Fin 343, (cellLo k:ℝ)<720*s ∧ 720*s<(cellHi k:ℝ) := by
  classical
  let L := Finset.univ.filter (fun i:Fin 344 => 720*s<(breakpoints i:ℝ))
  have hL : L.Nonempty := ⟨343,Finset.mem_filter.mpr ⟨Finset.mem_univ _,by rw [breaks_endpoints.2]; norm_num; linarith⟩⟩
  let j:=L.min' hL
  have hj : j∈L:=Finset.min'_mem L hL
  have hj' : 720*s<(breakpoints j:ℝ) := (Finset.mem_filter.mp hj).2
  have hj0 : 0<j.val := by
    by_contra! H
    have he:j=0 := Fin.ext (by omega)
    rw [he,breaks_endpoints.1] at hj'
    norm_num at hj'
    linarith
  let k:Fin 343 := ⟨j.val-1,by omega⟩
  have hks : k.succ=j := Fin.ext (by dsimp [k]; omega)
  have hkc : k.castSucc<j := by change k.val<j.val; dsimp [k]; omega
  have H : ¬ k.castSucc∈L := by
    intro H
    exact (not_le_of_gt hkc) (Finset.min'_le L _ H)
  have H' : (breakpoints k.castSucc:ℝ)≤720*s := by
    by_contra! H'
    exact H (Finset.mem_filter.mpr ⟨Finset.mem_univ _,H'⟩)
  refine ⟨k,lt_of_le_of_ne H' (Ne.symm (havoid _)),?_⟩
  rwa [cellHi,hks]
theorem no_breakpoint_inside (k:Fin 343) (j:Fin 344) :
    ¬(cellLo k<breakpoints j ∧ breakpoints j<cellHi k) := by
  intro h
  have h1: k.castSucc<j := (breakpoints_monotone.lt_iff_lt).mp h.1
  have h2: j<k.succ := (breakpoints_monotone.lt_iff_lt).mp h.2
  change k.val<j.val at h1
  change j.val<k.val+1 at h2
  omega
theorem no_scaled_break_inside (cert:Certified) (k:Fin 343) (n:Fin 72) (j:Fin 10) :
    ¬(cellLo k<(n.val+1)*bps j ∧ (n.val+1)*bps j<cellHi k) := by
  intro h
  have hhigh : cellHi k≤51840 := by
    rw [← breaks_endpoints.2]
    exact breakpoints_monotone.monotone (Fin.le_last _)
  have H := cert.grid n j (lt_of_lt_of_le h.2 hhigh).le
  rw [points,List.mem_ofFn'] at H
  obtain ⟨i,hi⟩:=H
  exact no_breakpoint_inside k i (by rwa [hi])
theorem cell_test_constant (cert:Certified) (k:Fin 343) (n:Fin 72) (j:Fin 10) {s:ℝ}
    (hl:(cellLo k:ℝ)<720*s) (hu:720*s<(cellHi k:ℝ)) :
    ((n.val+1:ℕ)*(bps j:ℝ)<720*s ↔ 2*(n.val+1)*bps j<cellLo k+cellHi k) ∧
    (720*s<(n.val+1:ℕ)*(bps j:ℝ) ↔ cellLo k+cellHi k<2*(n.val+1)*bps j) := by
  simp only [mul_assoc]
  have H:=no_scaled_break_inside cert k n j
  have H' : (n.val+1)*bps j≤cellLo k ∨ cellHi k≤(n.val+1)*bps j := by omega
  have hh := cells_strict k
  rcases H' with h|h
  · have h' : (n.val+1:ℕ)*(bps j:ℝ)≤cellLo k := by exact_mod_cast h
    constructor <;> constructor
    · intro _; omega
    · intro _; linarith
    · intro H; linarith
    · intro H; omega
  · have h' : (cellHi k:ℝ)≤(n.val+1:ℕ)*(bps j:ℝ) := by exact_mod_cast h
    constructor <;> constructor
    · intro H; linarith
    · intro H; omega
    · intro _; omega
    · intro _; linarith
end HaightStability

#print axioms HaightStability.dualInterval
#print axioms HaightStability.scaledDualInterval
#print axioms HaightStability.coeffR
#print axioms HaightStability.termR
#print axioms HaightStability.profile
#print axioms HaightStability.coeff_nonneg
#print axioms HaightStability.term_nonneg
#print axioms HaightStability.profile_lower_partial
#print axioms HaightStability.breakpoints_monotone
#print axioms HaightStability.open_cell_cover
#print axioms HaightStability.no_breakpoint_inside
#print axioms HaightStability.no_scaled_break_inside
#print axioms HaightStability.cell_test_constant
