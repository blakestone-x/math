import Lee.Recovery
import Lee.Orbit
import Lee.Closed
import Lee.Shapes
namespace Lee
open scoped BigOperators
open Function
noncomputable section
open Classical
set_option linter.unusedSimpArgs false

theorem coord_trans {a b c : Cell} (hab : coordLE a b) (hbc : coordLE b c) :
    coordLE a c := ⟨hab.1.trans hbc.1,hab.2.trans hbc.2⟩

theorem coord_anti {a b : Cell} (hab : coordLE a b) (hba : coordLE b a) :
    a=b := by
  exact Prod.ext (le_antisymm hab.1 hba.1) (le_antisymm hab.2 hba.2)

theorem antichain_rowmotion_exact {n : ℕ} {lam x : State}
    (hx : admissible n lam x) (hm : ∀ i j, i≤j → lam j≤lam i) (a : Cell) :
    a ∈ maximalCells n (row n lam x) ↔ minimalOutside n lam x a := by
  have hr := row_admissible n lam x hm
  rw [maximalCells_iff hr]
  constructor
  · intro ha
    obtain ⟨b,hb,hab⟩ := (row_ideal_generated hx hm a).mp ha.1
    have hbr := (row_ideal_generated hx hm b).mpr ⟨b,hb,coord_refl b⟩
    have he := ha.2 b hbr hab
    rwa [← he]
  · intro ha
    refine ⟨(row_ideal_generated hx hm a).mpr ⟨a,ha,coord_refl a⟩,?_⟩
    intro b hb hab
    obtain ⟨c,hc,hbc⟩ := (row_ideal_generated hx hm b).mp hb
    have hac := coord_trans hab hbc
    have he : a=c := by
      by_contra hn
      exact ha.2.1 (hc.2.2 a ha.1 hac hn)
    subst c
    exact coord_anti hbc hab

theorem orbit_valid_state (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1)
    (x : State) (hx : x∈trace r b h) : admissible (2*r) (cap r b h) x := by
  have he := (trace_segment r b h hr hb hh).1
  rw [he] at hx
  unfold orbitList at hx
  obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hx
  exact trace_valid r b h hr hb hh j

theorem maximal_in_shape (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b)
    (x : State) (hx : admissible (2*r) (cap r b h) x) :
    maximalCells (2*r) x ∈ antis (young r b h) := by
  rw [mem_antis]
  constructor
  · intro a ha
    have hm := ((maximalCells_iff hx a).mp ha).1
    rw [young_mem _ _ _ _ hr hb]
    exact ⟨hm.1,lt_of_lt_of_le hm.2 (hx.1 _ hm.1)⟩
  · intro a ha b hb hne hab
    have hma := (maximalCells_iff hx a).mp ha
    have hmb := (maximalCells_iff hx b).mp hb
    exact hne (hma.2 b hmb.1 hab).symm

def actualAntichainOrbit (r b h : ℕ) : List (Finset Cell) :=
  (trace r b h).map (maximalCells (2*r))

theorem actual_orbit_states (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    actualAntichainOrbit r b h =
      (List.range (3*b+3*r-1)).map
        (fun t => maximalCells (2*r) ((F r b h)^[t] (initRamp r 0))) := by
  unfold actualAntichainOrbit
  have he := (trace_segment r b h hr hb hh).1
  nth_rewrite 1 [he]
  rw [trace_length r b h hr hb hh]
  simp only [orbitList,List.map_map]
  rfl

theorem actual_orbit_nodup (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    (actualAntichainOrbit r b h).Nodup := by
  unfold actualAntichainOrbit
  apply List.Nodup.map_on
  · intro a ha y hy he
    exact maximal_injective (orbit_valid_state r b h hr hb hh a ha)
      (orbit_valid_state r b h hr hb hh y hy) he
  · exact (trace_first_return r b h hr hb hh).2.2

theorem actual_orbit_valid (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1)
    (A : Finset Cell) (hA : A∈actualAntichainOrbit r b h) :
    A∈antis (young r b h) := by
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hA
  exact maximal_in_shape r b h hr hb x (orbit_valid_state r b h hr hb hh x hx)

def emptyOrbitPoly {R : Type*} [CommSemiring R] (r b h : ℕ) (q : R) : R :=
  ((actualAntichainOrbit r b h).map (fun A => q^A.card)).sum

theorem empty_poly_eq {R : Type*} [CommSemiring R] (r b h : ℕ) (q : R) :
    emptyOrbitPoly r b h q = polySum (2*r) q (trace r b h) := by
  unfold emptyOrbitPoly actualAntichainOrbit polySum
  rw [List.map_map]
  congr 1
  apply List.map_congr_left
  intro x hx
  simp only [Function.comp_apply,maximalCells_card]

theorem empty_poly_exact {R : Type*} [CommSemiring R] (r b h : ℕ)
    (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) (q : R) :
    emptyOrbitPoly r b h q =
      (∑ j ∈ Finset.range (2*r), q^j) +
      2 • (∑ j ∈ Finset.Ico r (2*r), q^j) + r • q^r + q^(r+1) +
      2 • (∑ j ∈ Finset.Ico (r+2) (2*r), q^j) +
      (∑ j ∈ Finset.Ico 1 r, q^(2*r-2*j+1)) + (3*b-5*r+3) • q^(2*r) := by
  rw [empty_poly_eq]
  have he : h=0 ∨ h=1 := by omega
  rcases he with rfl | rfl
  · exact trace_poly_closed0 r b hr hb q
  · rw [← trace_poly_equal r b hr hb q]
    exact trace_poly_closed0 r b hr hb q

end
#print axioms Lee.coord_trans
#print axioms Lee.coord_anti
#print axioms Lee.antichain_rowmotion_exact
#print axioms Lee.orbit_valid_state
#print axioms Lee.maximal_in_shape
#print axioms Lee.actual_orbit_states
#print axioms Lee.actual_orbit_nodup
#print axioms Lee.actual_orbit_valid
#print axioms Lee.empty_poly_eq
#print axioms Lee.empty_poly_exact

end Lee
