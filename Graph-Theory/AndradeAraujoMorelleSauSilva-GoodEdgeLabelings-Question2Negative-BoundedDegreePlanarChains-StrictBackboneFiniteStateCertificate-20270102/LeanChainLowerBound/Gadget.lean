import LocalRigidity
namespace GelLower

/-- u=0,v=1,x=2,y=3,a1=4,b1=5,a2=6,b2=7. -/
def gadgetEdges : List (Fin 8×Fin 8) :=
  [(0,4),(0,6),(4,5),(5,6),(6,7),(1,5),(1,7),(0,2),(2,1),(1,3),(3,0)]

abbrev gadget (a b : Fin 8) : Prop := (a,b)∈gadgetEdges ∨ (b,a)∈gadgetEdges

theorem gadget_symm (a b : Fin 8) : gadget a b↔gadget b a := by
  simp [gadget,or_comm]

theorem gadget_port_strict (l : Fin 8→Fin 8→ℝ) (hl : ∀ a b,l a b=l b a)
    (hg : Good gadget l) :
    (l 4 0<l 0 6 ∧ l 0 6<l 6 7) ∨ (l 4 0>l 0 6 ∧ l 0 6>l 6 7) := by
  have h1:=four_cycle_alternates gadget l hg gadget_symm hl 0 4 5 6
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide)
  rw [hl 6 0] at h1
  have h2:=four_cycle_alternates gadget l hg gadget_symm hl 1 5 6 7
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide)
  rw [hl 7 1] at h2
  have h3:=return_blocks_other gadget l hg gadget_symm hl 1 2 0 3
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide) [5,6] (by decide) (by decide)
  have h4:=return_blocks_other gadget l hg gadget_symm hl 0 2 1 3
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide) [6,5] (by decide) (by decide)
  have h5:=return_blocks_other gadget l hg gadget_symm hl 1 2 0 3
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide) [7,6] (by decide) (by decide)
  have h6:=return_blocks_other gadget l hg gadget_symm hl 0 2 1 3
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide) [6,7] (by decide) (by decide)
  have h3' : ¬(l 1 5≤l 5 6 ∧ l 5 6≤l 0 6) := by
    intro h
    apply h3
    rw [← hl 6 0] at h
    simp [monotonePath,labels,gadget,gadgetEdges,h.1,h.2]
  have h4' : ¬(l 0 6≤l 5 6 ∧ l 5 6≤l 1 5) := by
    intro h
    apply h4
    rw [← hl 6 5,← hl 5 1] at h
    simp [monotonePath,labels,gadget,gadgetEdges,h.1,h.2]
  have h5' : ¬(l 1 7≤l 6 7 ∧ l 6 7≤l 0 6) := by
    intro h
    apply h5
    rw [← hl 7 6,← hl 6 0] at h
    simp [monotonePath,labels,gadget,gadgetEdges,h.1,h.2]
  have h6' : ¬(l 0 6≤l 6 7 ∧ l 6 7≤l 1 7) := by
    intro h
    apply h6
    rw [← hl 7 1] at h
    simp [monotonePath,labels,gadget,gadgetEdges,h.1,h.2]
  rw [hl 4 0]
  exact port_monotonic_arithmetic _ _ _ _ _ _ _ h1 h2 h3' h4' h5' h6'

end GelLower

#print axioms GelLower.gadgetEdges
#print axioms GelLower.gadget
#print axioms GelLower.gadget_symm
#print axioms GelLower.gadget_port_strict
