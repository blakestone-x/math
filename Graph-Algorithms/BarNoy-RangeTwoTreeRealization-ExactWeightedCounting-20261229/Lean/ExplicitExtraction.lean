import LocalExtraction
namespace Grouped
variable {I G:Type*} [DecidableEq I]

noncomputable def outsideVector (R:I→I→Bool→Bool→Prop) (i:I):Assignment I:=by
  classical
  exact fun j=>if OutsideAllowed R i j false then false else true

omit [DecidableEq I] in theorem outsideVector_allowed (R:I→I→Bool→Bool→Prop) (i j:I)
    (h:∃ b:Bool,OutsideAllowed R i j b):OutsideAllowed R i j (outsideVector R i j):=by
  classical
  unfold outsideVector
  split
  · assumption
  · rename_i hfalse
    obtain ⟨b,hb⟩:=h
    cases b
    · contradiction
    · exact hb

omit [DecidableEq I] in theorem outsideVector_agrees (g:I→G) (R:I→I→Bool→Bool→Prop) (hn:Normal g R)
    (i j:I) (hg:g i≠g j) (x:Assignment I)
    (hx:OutsideAllowed R i j (x j)):outsideVector R i j=x j:=by
  classical
  exact outside_allowed_unique g R hn i j hg _ _ (outsideVector_allowed R i j ⟨x j,hx⟩) hx

omit [DecidableEq I] in theorem outsideOkay_congr (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (r:G) (x y:Assignment I) (h:∀ j,g j≠r→x j=y j):
    OutsideOkay g U R r x↔OutsideOkay g U R r y:=by
  constructor
  · intro h1
    exact ⟨fun j hj=>by rw [←h j hj];exact h1.1 j hj,
      fun j k hj hk=>by rw [←h j hj,←h k hk];exact h1.2 j k hj hk⟩
  · intro h1
    exact ⟨fun j hj=>by rw [h j hj];exact h1.1 j hj,
      fun j k hj hk=>by rw [h j hj,h k hk];exact h1.2 j k hj hk⟩

omit [DecidableEq I] in theorem localAllowed_congr (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (r:G) (x y:Assignment I) (h:∀ j,g j≠r→x j=y j) (i:I) (b:Bool):
    LocalAllowed g U R r x i b↔LocalAllowed g U R r y i b:=by
  constructor
  · intro h1
    refine ⟨h1.1,h1.2.1,?_⟩
    intro j hj
    rw [←h j hj]
    exact h1.2.2 j hj
  · intro h1
    refine ⟨h1.1,h1.2.1,?_⟩
    intro j hj
    rw [h j hj]
    exact h1.2.2 j hj

theorem deterministic_flippability_test (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (hn:Normal g R) (i:I):
    (∃ x:Assignment I,Flippable U R i x) ↔
      (∀ j,g j≠g i→∃ b:Bool,OutsideAllowed R i j b) ∧
      OutsideOkay g U R (g i) (outsideVector R i) ∧
      (∀ j,g j=g i→∃ b:Bool,LocalAllowed g U R (g i) (outsideVector R i) j b) ∧
      (∀ b:Bool,LocalAllowed g U R (g i) (outsideVector R i) i b):=by
  rw [local_flippability_criterion g U R hn i]
  constructor
  · rintro ⟨x,ho,h0,h1,h2⟩
    have he:∀ j,g j≠g i→ outsideVector R i j=x j:=by
      intro j hj
      exact outsideVector_agrees g R hn i j (Ne.symm hj) x (ho j hj)
    refine ⟨fun j hj=>⟨x j,ho j hj⟩,(outsideOkay_congr g U R _ _ _ he).2 h0,?_,?_⟩
    · intro j hj
      obtain ⟨b,hb⟩:=h1 j hj
      exact ⟨b,(localAllowed_congr g U R _ _ _ he j b).2 hb⟩
    · intro b
      exact (localAllowed_congr g U R _ _ _ he i b).2 (h2 b)
  · rintro ⟨ho,h0,h1,h2⟩
    exact ⟨outsideVector R i,fun j hj=>outsideVector_allowed R i j (ho j hj),h0,h1,h2⟩

end Grouped

#print axioms Grouped.outsideVector_allowed
#print axioms Grouped.outsideVector_agrees
#print axioms Grouped.outsideOkay_congr
#print axioms Grouped.localAllowed_congr
#print axioms Grouped.deterministic_flippability_test
