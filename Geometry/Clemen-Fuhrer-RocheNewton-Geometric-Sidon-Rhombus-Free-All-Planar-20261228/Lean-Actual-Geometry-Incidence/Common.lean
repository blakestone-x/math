import Geom
namespace Rhombus

-- A completion is an equal-side apex and its forced parallelogram fourth vertex.
def apex (a b c v : Pt) : Prop := d2 a b = d2 a c ∧ v = b+c-a

def completion (a b c v : Pt) : Prop := apex a b c v ∨ apex b a c v ∨ apex c a b v

theorem apex_swap {a b c v : Pt} (h : apex a b c v) : apex a c b v := by
  exact ⟨h.1.symm, by rw [h.2, add_comm b c]⟩

theorem apex_unique {a b c v w : Pt} (hv : apex a b c v) (hw : apex a b c w) : v = w := hv.2.trans hw.2.symm

theorem cyclic_apex {a b c v : Pt} (h : Cyclic a b c v) : apex b a c v := by
  exact ⟨(d2_symm b a).trans h.2.2.2.2.2.2.1, cyclic_parallelogram h⟩

theorem cyclic_rotate {a b c d : Pt} (h : Cyclic a b c d) : Cyclic b c d a := by
  rcases h with ⟨hab,hac,had,hbc,hbd,hcd,h1,h2,h3⟩
  exact ⟨hbc,hbd,hab.symm,hcd,hac.symm,had.symm,h2,h3,(h1.trans (h2.trans h3)).symm⟩

-- The two possible side-of-base positions; a common triple is determined by these positions.
def equiWitness (a b c v w : Pt) : Prop := d2 a b = d2 a c ∧ d2 a c = d2 b c ∧ v = a+b-c ∧ w = a+c-b

theorem dual_apex {a b c v w : Pt} (hv : apex c a b v) (hw : apex b a c w) : equiWitness a b c v w := by
  rcases hv with ⟨h1,h2⟩; rcases hw with ⟨h3,h4⟩
  unfold equiWitness
  rw [d2_symm c a, d2_symm c b] at h1
  rw [d2_symm b a] at h3
  exact ⟨h3.trans h1.symm, h1, h2,h4⟩

theorem common_order (a b c v w : Pt) (hvw : v ≠ w) (hv : completion a b c v) (hw : completion a b c w) :
    ∃ x y z : Pt, ({x,y,z} : Finset Pt) = {a,b,c} ∧ equiWitness x y z v w := by
  classical
  rcases hv with hv|hv|hv <;> rcases hw with hw|hw|hw
  · exact (hvw (apex_unique hv hw)).elim
  · exact ⟨c,b,a,by ext p; simp [or_comm,or_left_comm],dual_apex (apex_swap hv) (apex_swap hw)⟩
  · exact ⟨b,c,a,by ext p; simp [or_comm,or_left_comm],dual_apex hv (apex_swap hw)⟩
  · exact ⟨c,a,b,by ext p; simp [or_comm,or_left_comm],dual_apex (apex_swap hv) (apex_swap hw)⟩
  · exact (hvw (apex_unique hv hw)).elim
  · exact ⟨a,c,b,by ext p; simp [or_comm],dual_apex hv hw⟩
  · exact ⟨b,a,c,by ext p; simp [or_left_comm],dual_apex (apex_swap hv) hw⟩
  · exact ⟨a,b,c,rfl,dual_apex hv hw⟩
  · exact (hvw (apex_unique hv hw)).elim

-- The common vertex and directed base difference are fixed by the two completions.
theorem witness_fixed {a b c v w : Pt} (h : equiWitness a b c v w) : a = mid v w ∧ b-c = ((v.1-w.1)/2,(v.2-w.2)/2) := by
  rcases h with ⟨_,_,hv,hw⟩
  subst v; subst w
  constructor <;> apply Prod.ext <;> simp [mid] <;> ring

theorem witness_center {a b c v w : Pt} (h : equiWitness a b c v w) :
    dot (b-c) (mid b c-a) = 0 ∧ 4*sq (mid b c-a) = 3*sq (b-c) := by
  rcases h with ⟨h1,h2,_,_⟩
  unfold d2 sq dot mid at *
  simp only [Prod.fst_sub,Prod.snd_sub] at *
  constructor <;> nlinarith

-- Any two equilateral witnesses for the same v,w have equal or reflected center.
theorem witness_rigid {a b c a' b' c' v w : Pt} (hvw : v ≠ w)
    (h : equiWitness a b c v w) (h' : equiWitness a' b' c' v w) :
    a'=a ∧ b'-c'=b-c ∧ (mid b' c'-a' = mid b c-a ∨ mid b' c'-a' = -(mid b c-a)) := by
  obtain ⟨ha,hz⟩ := witness_fixed h
  obtain ⟨ha',hz'⟩ := witness_fixed h'
  have hza : b-c ≠ 0 := by
    intro he
    rcases h with ⟨_,_,hv,hw⟩
    have hb : b=c := sub_eq_zero.mp he
    subst c; exact hvw (hv.trans hw.symm)
  have ea : a'=a := ha'.trans ha.symm
  have ez : b'-c'=b-c := hz'.trans hz.symm
  obtain ⟨hp,hs⟩ := witness_center h
  obtain ⟨hp',hs'⟩ := witness_center h'
  rw [ez] at hp' hs'
  exact ⟨ea,ez,perp_same_sq hza hp' hp (by linarith)⟩
end Rhombus

#print axioms Rhombus.apex
#print axioms Rhombus.completion
#print axioms Rhombus.apex_swap
#print axioms Rhombus.apex_unique
#print axioms Rhombus.cyclic_apex
#print axioms Rhombus.cyclic_rotate
#print axioms Rhombus.equiWitness
#print axioms Rhombus.dual_apex
#print axioms Rhombus.common_order
#print axioms Rhombus.witness_fixed
#print axioms Rhombus.witness_center
#print axioms Rhombus.witness_rigid
