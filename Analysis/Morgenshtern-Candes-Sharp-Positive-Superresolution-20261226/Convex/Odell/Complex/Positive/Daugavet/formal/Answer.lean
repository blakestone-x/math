import Envelope
import Witness

namespace CubeFBL

theorem bound {g : Row → ℝ} (hg : Cap g 1) : ∃ k, Cap (tests k + g) (7/4) := by
  obtain ⟨c,hc,h1,hh⟩ := envelope a g a_nonneg (by
    intro n w U hw b hb
    simpa using hg n w U hw b hb)
  obtain ⟨k,hk⟩ := large c h1
  exact ⟨k,key c hc h1 hh k hk⟩

theorem sharp : (∀ i, Regular (tests i) ∧ Exact (tests i) 1) ∧
    (∀ g : Row → ℝ, Cap g 1 → ∃ k, Cap (tests k + g) (7/4)) ∧
    ∃ g : Row → ℝ, Regular g ∧ Exact g 1 ∧ ∀ k, Exact (tests k + g) (7/4) :=
  ⟨fun i => ⟨regular_tests i, test_exact i⟩, fun _ => bound,
    average, regular_average, average_exact, attain⟩

theorem negative : ¬ Octahedral := by
  intro h
  obtain ⟨g,_,hg,q⟩ := h 4 tests sharp.1 (1/4) (by norm_num)
  obtain ⟨k,hk⟩ := bound hg.1
  apply q k
  convert hk using 1
  norm_num

end CubeFBL

#print axioms CubeFBL.bound
#print axioms CubeFBL.sharp
#print axioms CubeFBL.negative
