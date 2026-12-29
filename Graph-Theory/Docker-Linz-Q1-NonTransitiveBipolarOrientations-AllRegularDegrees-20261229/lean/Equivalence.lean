import Extension
namespace PrismNT
open Relation

variable {V : Type*} {G : SimpleGraph V} {R : V × Bool → V × Bool → Prop} {A : V → V → Prop}

def Bipolar {W : Type*} (D : W → W → Prop) (s t : W) :=
  Source D s ∧ Sink D t ∧ (∀ x, Source D x → x=s) ∧ (∀ x, Sink D x → x=t)

def HasBipolar {W : Type*} (G : SimpleGraph W) (s t : W) : Prop :=
  ∃ D : W → W → Prop, Orientation G D ∧ Good D ∧ Bipolar D s t

theorem source_tail_iff (ho : Orientation (prism G) R) (hg : Good R)
    {i : Bool} (ht : ∀ x, Tail R x i) (x : V) :
    Source R (x,i) ↔ Source (layer R i) x := by
  constructor
  · intro h y
    exact h (y,i)
  · intro h z hz
    have he := incoming_tail ho hg (ht x) hz
    rcases z with ⟨y,j⟩
    obtain rfl := he.1
    exact h y hz

theorem sink_head_iff (ho : Orientation (prism G) R) (hg : Good R)
    {i : Bool} (ht : ∀ x, Tail R x i) (x : V) :
    Sink R (x,!i) ↔ Sink (layer R i) x := by
  constructor
  · intro h y hy
    exact h (y,!i) ((horizontal_agree ho hg (ht x) (ht y)).mp hy)
  · intro h z hz
    rcases z with ⟨y,j⟩
    rcases arc_cases ho hz with he|he
    · obtain ⟨rfl,hne⟩ := he
      have hj : j=i := by cases j <;> cases i <;> simp_all
      subst j
      exact ho.2 _ _ (ht x) hz
    · obtain ⟨rfl,_⟩ := he
      exact h y ((horizontal_agree ho hg (ht x) (ht y)).mpr hz)

theorem source_layer {i : Bool}
    (ht : ∀ x, Tail R x i) {z : V × Bool} (hz : Source R z) : z.2=i := by
  rcases z with ⟨x,j⟩
  cases i <;> cases j
  · rfl
  · exact (hz (x,false) (ht x)).elim
  · exact (hz (x,true) (ht x)).elim
  · rfl

theorem sink_layer {i : Bool} (ht : ∀ x, Tail R x i) {z : V × Bool}
    (hz : Sink R z) : z.2 = !i := by
  rcases z with ⟨x,j⟩
  cases i <;> cases j
  · exact (hz (x,true) (ht x)).elim
  · rfl
  · rfl
  · exact (hz (x,false) (ht x)).elim

theorem lower_bipolar [Finite V] (ho : Orientation (prism G) R) (hg : Good R)
    {s t : V × Bool} (hb : Bipolar R s t) :
    Bipolar (layer R s.2) s.1 t.1 := by
  have ht := uniform_vertical ho hg hb.1 hb.2.2.1
  have htl := sink_layer ht hb.2.1
  have hsource : Source R (s.1,s.2) := hb.1
  have hsink : Sink R (t.1,!s.2) := by
    rw [←htl]
    exact hb.2.1
  refine ⟨(source_tail_iff ho hg ht s.1).mp hsource,
    (sink_head_iff ho hg ht t.1).mp hsink,?_,?_⟩
  · intro x hx
    have he := hb.2.2.1 (x,s.2) ((source_tail_iff ho hg ht x).mpr hx)
    exact congrArg Prod.fst he
  · intro x hx
    have he := hb.2.2.2 (x,!s.2) ((sink_head_iff ho hg ht x).mpr hx)
    exact congrArg Prod.fst he

theorem lift_source (x : V) : Source (Lift A) (x,false) ↔ Source A x := by
  constructor
  · intro h y hy
    exact h (y,false) (Or.inl ⟨rfl,hy⟩)
  · intro h z hz
    rcases hz with hz|hz
    · exact h _ hz.2
    · simp at hz

theorem lift_sink (x : V) : Sink (Lift A) (x,true) ↔ Sink A x := by
  constructor
  · intro h y hy
    exact h (y,true) (Or.inl ⟨rfl,hy⟩)
  · intro h z hz
    rcases hz with hz|hz
    · exact h _ hz.2
    · simp at hz

theorem lift_bipolar {s t : V} (hb : Bipolar A s t) : Bipolar (Lift A) (s,false) (t,true) := by
  refine ⟨(lift_source s).mpr hb.1,(lift_sink t).mpr hb.2.1,?_,?_⟩
  · rintro ⟨x,i⟩ hx
    cases i
    · have he := hb.2.2.1 x ((lift_source x).mp hx)
      simp [he]
    · exact (hx (x,false) (Or.inr ⟨rfl,rfl,rfl⟩)).elim
  · rintro ⟨x,i⟩ hx
    cases i
    · exact (hx (x,true) (Or.inr ⟨rfl,rfl,rfl⟩)).elim
    · have he := hb.2.2.2 x ((lift_sink x).mp hx)
      simp [he]

theorem designated_prism_equiv [Finite V] (G : SimpleGraph V) (s t : V) :
    HasBipolar G s t ↔ HasBipolar (prism G) (s,false) (t,true) := by
  constructor
  · rintro ⟨A,ho,hg,hb⟩
    exact ⟨Lift A,lift_orientation ho,lift_good hg,lift_bipolar hb⟩
  · rintro ⟨R,ho,hg,hb⟩
    exact ⟨layer R false,layer_orientation ho false,layer_good hg false,lower_bipolar ho hg hb⟩

theorem relaxed_prism_equiv [Finite V] (G : SimpleGraph V) :
    (∃ s t, HasBipolar G s t) ↔ ∃ s t, HasBipolar (prism G) s t := by
  constructor
  · rintro ⟨s,t,h⟩
    exact ⟨(s,false),(t,true),(designated_prism_equiv G s t).mp h⟩
  · rintro ⟨s,t,R,ho,hg,hb⟩
    exact ⟨s.1,t.1,layer R s.2,layer_orientation ho _,layer_good hg _,lower_bipolar ho hg hb⟩

end PrismNT

#print axioms PrismNT.source_tail_iff
#print axioms PrismNT.sink_head_iff
#print axioms PrismNT.source_layer
#print axioms PrismNT.sink_layer
#print axioms PrismNT.lower_bipolar
#print axioms PrismNT.lift_source
#print axioms PrismNT.lift_sink
#print axioms PrismNT.lift_bipolar
#print axioms PrismNT.designated_prism_equiv
#print axioms PrismNT.relaxed_prism_equiv
