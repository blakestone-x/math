import RawOccupancy
namespace GelChain

theorem row_endpoint_range (r : Row) (hr : r∈rows) :
    (-4≤r.delta+r.aOffset ∧ r.delta+r.aOffset≤3) ∧
    (-4≤r.delta+r.bOffset ∧ r.delta+r.bOffset≤3) := by
  simp only [rows,List.mem_cons,List.not_mem_nil,or_false] at hr
  rcases hr with h|h|h|h|h|h|h|h|h <;> subst r <;> decide

theorem safe_forgetting (r : Row) (hr : r∈rows) (t t' j : Int) (htt : t<t') (hj:j≤t-4) :
    j≠t'+r.delta+r.aOffset ∧ j≠t'+r.delta+r.bOffset := by
  obtain ⟨⟨ha,_⟩,⟨hb,_⟩⟩:=row_endpoint_range r hr
  omega

theorem phases_distinct : (rows.map Row.phase).Nodup := by decide

theorem phases_range (r : Row) (hr : r∈rows) : r.phase<40 := by
  simp only [rows,List.mem_cons,List.not_mem_nil,or_false] at hr
  rcases hr with h|h|h|h|h|h|h|h|h <;> subst r <;> decide

def phaseLabel (t : Int) (r : Row) : Int := 40*t+r.phase

theorem phase_label_order (t t' : Int) (r r' : Row) (hr : r∈rows) (hr' : r'∈rows) (h : t<t') :
    phaseLabel t r<phaseLabel t' r' := by
  have h1:=phases_range r hr
  have h2:=phases_range r' hr'
  unfold phaseLabel
  omega

theorem phase_label_within (t : Int) (r r' : Row) (h : r.phase<r'.phase) :
    phaseLabel t r<phaseLabel t r' := by unfold phaseLabel; omega

theorem slot_injective_on_range {a b : Nat} {i j : Int}
    (ha : a < 5) (hb : b < 5) (hi : -5 ≤ i) (hj : -5 ≤ j)
    (h : slot a i=slot b j) : a=b ∧ i=j := by
  unfold slot at h
  omega

theorem normalized_slot_shift (tag : Nat) (i : Int) (hi : -4 ≤ i) :
    slot tag (i-1)+5=slot tag i := by unfold slot; omega

end GelChain

#print axioms GelChain.row_endpoint_range
#print axioms GelChain.safe_forgetting
#print axioms GelChain.phases_distinct
#print axioms GelChain.phases_range
#print axioms GelChain.phaseLabel
#print axioms GelChain.phase_label_order
#print axioms GelChain.phase_label_within
#print axioms GelChain.slot_injective_on_range
#print axioms GelChain.normalized_slot_shift
