import Family
namespace Grouped
variable {I G:Type*} [DecidableEq I]

def OutsideOkay (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (region:G) (x:Assignment I):Prop:=
  (∀ i,g i≠region→U i (x i)) ∧
  (∀ i j,g i≠region→g j≠region→R i j (x i) (x j))

def LocalAllowed (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (region:G) (x:Assignment I) (i:I) (a:Bool):Prop:=
  U i a ∧ R i i a a ∧ ∀ j,g j≠region→R i j a (x j) ∧ R j i (x j) a

theorem fiber_local_iff (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (hn:Normal g R) (region:G) (x y:Assignment I):
    Fiber g U R region x y ↔ OutsideOkay g U R region x ∧
      (∀ i,g i=region→LocalAllowed g U R region x i (y i)) ∧
      (∀ i,g i≠region→y i=x i):=by
  constructor
  · intro h
    refine ⟨⟨?_,?_⟩,?_,h.2⟩
    · intro i hi
      rw [←h.2 i hi]
      exact h.1.1 i
    · intro i j hi hj
      rw [←h.2 i hi,←h.2 j hj]
      exact h.1.2 i j
    · intro i hi
      refine ⟨h.1.1 i,h.1.2 i i,?_⟩
      intro j hj
      rw [←h.2 j hj]
      exact ⟨h.1.2 i j,h.1.2 j i⟩
  · rintro ⟨hout,hin,he⟩
    refine ⟨⟨?_,?_⟩,he⟩
    · intro i
      by_cases hi:g i=region
      · exact (hin i hi).1
      · rw [he i hi]; exact hout.1 i hi
    · intro i j
      by_cases hi:g i=region
      · by_cases hj:g j=region
        · by_cases hij:i=j
          · subst j; exact (hin i hi).2.1
          · exact hn.1 i j hij (hi.trans hj.symm) _ _
        · rw [he j hj]
          exact ((hin i hi).2.2 j hj).1
      · by_cases hj:g j=region
        · rw [he i hi]
          exact ((hin j hj).2.2 i hi).2
        · rw [he i hi,he j hj]
          exact hout.2 i j hi hj

def OutsideAllowed (R:I→I→Bool→Bool→Prop) (i j:I) (b:Bool):Prop:=
  ∀ a:Bool,R i j a b ∧ R j i b a

omit [DecidableEq I] in theorem outside_allowed_unique (g:I→G) (R:I→I→Bool→Bool→Prop) (hn:Normal g R)
    (i j:I) (hg:g i≠g j) (a b:Bool) (ha:OutsideAllowed R i j a)
    (hb:OutsideAllowed R i j b):a=b:=by
  obtain ⟨c,d,hcd⟩:=hn.2 i j hg
  by_contra h
  have hd:d=a∨d=b:=by cases d <;> cases a <;> cases b <;> simp_all
  rcases hd with hd|hd
  · rw [hd] at hcd; exact hcd (ha c).1
  · rw [hd] at hcd; exact hcd (hb c).1

theorem flippable_outside_allowed (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (i j:I) (hg:g i≠g j) (x:Assignment I) (hx:Flippable U R i x):
    OutsideAllowed R i j (x j):=by
  intro a
  have hji:j≠i:=by intro h; subst j; exact hg rfl
  have h1:=hx.1.2 i j
  have h2:=hx.2.2 i j
  have h3:=hx.1.2 j i
  have h4:=hx.2.2 j i
  rw [flip_self,flip_other _ _ _ hji] at h2 h4
  cases a <;> cases hi:x i <;> simp_all

-- Exact deterministic local condition for a nonempty flippable cube.
-- Outside values are uniquely prescribed by two-state pair tables.
theorem local_flippability_criterion (g:I→G) (U:I→Bool→Prop) (R:I→I→Bool→Bool→Prop)
    (hn:Normal g R) (i:I):
    (∃ x:Assignment I,Flippable U R i x) ↔
      ∃ x:Assignment I,
        (∀ j,g j≠g i→OutsideAllowed R i j (x j)) ∧
        OutsideOkay g U R (g i) x ∧
        (∀ j,g j=g i→∃ b:Bool,LocalAllowed g U R (g i) x j b) ∧
        (∀ b:Bool,LocalAllowed g U R (g i) x i b):=by
  classical
  constructor
  · rintro ⟨x,hx⟩
    have hf:Fiber g U R (g i) x x:=⟨hx.1,fun _ _=>rfl⟩
    have hF:Fiber g U R (g i) x (flip x i):=⟨hx.2,
      fun j hj=>flip_other x i j (by intro he; subst j; exact hj rfl)⟩
    have h1:=(fiber_local_iff g U R hn (g i) x x).1 hf
    have h2:=(fiber_local_iff g U R hn (g i) x (flip x i)).1 hF
    refine ⟨x,fun j hj=>flippable_outside_allowed g U R i j (Ne.symm hj) x hx,
      h1.1,fun j hj=>⟨x j,h1.2.1 j hj⟩,?_⟩
    intro b
    have h3:=h1.2.1 i rfl
    have h4:=h2.2.1 i rfl
    rw [flip_self] at h4
    cases b <;> cases hi:x i <;> simp_all
  · rintro ⟨x,ho,hok,hin,hi⟩
    let y (j:I):Bool:=if hj:g j=g i then Classical.choose (hin j hj) else x j
    have hyout:∀ j,g j≠g i→y j=x j:=by intro j hj; simp [y,hj]
    have hyin:∀ j,g j=g i→LocalAllowed g U R (g i) x j (y j):=by
      intro j hj
      unfold y
      rw [dif_pos hj]
      exact Classical.choose_spec (hin j hj)
    have hyf: Fiber g U R (g i) x y:=(fiber_local_iff g U R hn _ _ _).2 ⟨hok,hyin,hyout⟩
    have hfy: Fiber g U R (g i) x (flip y i):=by
      apply (fiber_local_iff g U R hn _ _ _).2
      refine ⟨hok,?_,?_⟩
      · intro j hj
        by_cases he:j=i
        · subst j; exact hi _
        · rw [flip_other _ _ _ he]; exact hyin j hj
      · intro j hj
        rw [flip_other _ _ _ (by intro he; subst j; exact hj rfl)]
        exact hyout j hj
    exact ⟨y,hyf.1,hfy.1⟩

end Grouped

#print axioms Grouped.fiber_local_iff
#print axioms Grouped.outside_allowed_unique
#print axioms Grouped.flippable_outside_allowed
#print axioms Grouped.local_flippability_criterion
