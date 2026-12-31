import Lee.ActualOrbit
import Lee.ShapeSize
namespace Lee
open scoped BigOperators
noncomputable section
open Classical

def globalNarayana (r b h : ℕ) : Polynomial ℤ :=
  globalPoly (young r b h) Polynomial.X

def emptyNarayana (r b h : ℕ) : Polynomial ℤ :=
  emptyOrbitPoly r b h Polynomial.X

def closedNarayana (r b : ℕ) : Polynomial ℤ :=
  (∑ j ∈ Finset.range (2*r), Polynomial.X^j) +
  2 • (∑ j ∈ Finset.Ico r (2*r), Polynomial.X^j) +
  r • Polynomial.X^r + Polynomial.X^(r+1) +
  2 • (∑ j ∈ Finset.Ico (r+2) (2*r), Polynomial.X^j) +
  (∑ j ∈ Finset.Ico 1 r, Polynomial.X^(2*r-2*j+1)) +
  (3*b-5*r+3) • Polynomial.X^(2*r)

def HasWidth (S : Finset Cell) (w : ℕ) : Prop :=
  (∀ A∈antis S, A.card≤w) ∧ ∃ A∈antis S, A.card=w

theorem source_width (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    HasWidth (young r b h) (2*r) :=
  ⟨young_width_upper r b h hr hb,⟨diagonal r,(diag_antichain r b h hr hb hh).1,
    (diag_antichain r b h hr hb hh).2⟩⟩

/-- Exact source Theorem 1, the whole all-even-width family. The two
actual finite Ferrers shapes have the same full antichain enumerator
and the same empty-rowmotion-orbit enumerator, with the displayed formula. -/
theorem source_lee_collision (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) :
    young r b 0 ≠ young r b 1 ∧
    young r b 0 ≠ (young r b 1).image (fun a => (a.2,a.1)) ∧
    (young r b 0).card=3*r*b-1 ∧ (young r b 1).card=3*r*b-1 ∧
    HasWidth (young r b 0) (2*r) ∧ HasWidth (young r b 1) (2*r) ∧
    globalNarayana r b 0 = globalNarayana r b 1 ∧
    emptyNarayana r b 0 = emptyNarayana r b 1 ∧
    emptyNarayana r b 0 = closedNarayana r b :=
  ⟨young_distinct r b hr hb,young_nontranspose r b hr hb,
    young_card r b 0 hr hb (by omega),young_card r b 1 hr hb (by omega),
    source_width r b 0 hr hb (by omega),source_width r b 1 hr hb (by omega),
    global_equal r b hr hb Polynomial.X,
    (empty_poly_exact r b 0 hr hb (by omega) Polynomial.X).trans
      (empty_poly_exact r b 1 hr hb (by omega) Polynomial.X).symm,
    empty_poly_exact r b 0 hr hb (by omega) Polynomial.X⟩

end
#print axioms Lee.source_width
#print axioms Lee.source_lee_collision

end Lee
