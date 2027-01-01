import Sorting.LocalAutomorphism
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]
set_option linter.unusedSectionVars false

def componentSetoid (S T : Layer I) : Setoid I where
  r x y := y∈Orbit.component S T x
  iseqv := ⟨Orbit.component_refl S T,Orbit.component_symm S T,Orbit.component_trans S T⟩

noncomputable def rep (S T : Layer I) (x : I) : I :=
  (Quotient.mk (componentSetoid S T) x).out

theorem rep_mem (S T : Layer I) (x : I) : x∈Orbit.component S T (rep S T x) :=
  Quotient.mk_out (s:=componentSetoid S T) x

theorem rep_eq (S T : Layer I) {x y : I} (h : y∈Orbit.component S T x) :
    rep S T x=rep S T y := by
  unfold rep
  rw [Quotient.sound (s:=componentSetoid S T) h]

theorem rep_eq_of_mem (S T : Layer I) {x y : I} (h : y∈Orbit.component S T (rep S T x)) :
    rep S T x=rep S T y :=
  rep_eq S T (Orbit.component_trans S T (Orbit.component_symm S T (rep_mem S T x)) h)

theorem mem_of_rep_eq (S T : Layer I) {x y : I} (h : rep S T x=rep S T y) :
    y∈Orbit.component S T (rep S T x) := by rw [h];exact rep_mem S T y

noncomputable def glued (S T : Layer I) (f : I→(I≃I)) (x : I) : I := f (rep S T x) x
noncomputable def unglued (S T : Layer I) (f : I→(I≃I)) (x : I) : I := (f (rep S T x)).symm x

theorem local_inverse_mem (F S T : Layer I) (x : I) (e : I≃I)
    (h : localAlign F S T (Orbit.component S T x) e) (y : I)
    (hy : y∈Orbit.component S T x) : e.symm y∈Orbit.component S T x := by
  by_contra hn
  have hf := h.2.1 (e.symm y) hn
  rw [Equiv.apply_symm_apply] at hf
  exact hn (hf ▸ hy)

noncomputable def gluedEquiv (F S T : Layer I) (f : I→(I≃I))
    (hf : ∀ x,localAlign F S T (Orbit.component S T x) (f x)) : I≃I where
  toFun := glued S T f
  invFun := unglued S T f
  left_inv x := by
    have hmem := (hf (rep S T x)).1 x (rep_mem S T x)
    have he := rep_eq_of_mem S T hmem
    unfold glued unglued
    change (f (rep S T (f (rep S T x) x))).symm (f (rep S T x) x)=x
    rw [←he,Equiv.symm_apply_apply]
  right_inv x := by
    have hmem := local_inverse_mem F S T (rep S T x) (f (rep S T x)) (hf _) x (rep_mem S T x)
    have he := rep_eq_of_mem S T hmem
    unfold glued unglued
    change (f (rep S T ((f (rep S T x)).symm x))) ((f (rep S T x)).symm x)=x
    rw [←he,Equiv.apply_symm_apply]

theorem glued_mate (F S T : Layer I) (f : I→(I≃I))
    (hf : ∀ x,localAlign F S T (Orbit.component S T x) (f x)) (i : I) :
    gluedEquiv F S T f hf (S.mate i)=T.mate (gluedEquiv F S T f hf i) := by
  have hi := Orbit.component_closed_S S T (rep S T i) i (rep_mem S T i)
  have he := rep_eq_of_mem S T hi
  change f (rep S T (S.mate i)) (S.mate i)=T.mate (f (rep S T i) i)
  rw [←he]
  exact (hf (rep S T i)).2.2.2 i (rep_mem S T i)

theorem glued_graph (F S T : Layer I) (f : I→(I≃I))
    (hf : ∀ x,localAlign F S T (Orbit.component S T x) (f x)) :
    graphAuto F S (gluedEquiv F S T f hf) := by
  intro i j
  change strict F S (f (rep S T i) i) (f (rep S T j) j)↔strict F S i j
  by_cases h : rep S T i=rep S T j
  · rw [←h];exact (hf _).2.2.1 i j
  · have hji : j∉Orbit.component S T (rep S T i) := fun he => h (rep_eq_of_mem S T he)
    have hmem := (hf (rep S T i)).1 i (rep_mem S T i)
    have hij : f (rep S T i) i∉Orbit.component S T (rep S T j) := by
      intro hh
      have he := rep_eq_of_mem S T hmem
      have he' := rep_eq_of_mem S T hh
      exact h (he.trans he'.symm)
    have hfix := (hf (rep S T j)).2.1 _ hij
    have he' := (hf (rep S T j)).2.2.1 (f (rep S T i) i) j
    rw [hfix] at he'
    have hfix' := (hf (rep S T i)).2.1 j hji
    have he'' := (hf (rep S T i)).2.2.1 i j
    rw [hfix'] at he''
    exact he'.trans he''

theorem align_second_matching (F S G T : Layer I)
    (hnF : noRepeat F S) (haF : noAligned F S) (hnG : noRepeat G T) (haG : noAligned G T)
    (hfF : F.free.card≤1) (hfG : G.free.card≤1) (he : ∀ a b,strict F S a b↔strict G T a b) :
    ∃ e : I≃I,graphAuto F S e ∧ ∀ i,e (S.mate i)=T.mate (e i) := by
  classical
  have h := any_component_align F S G T hnF haF hnG haG hfF hfG he
  let f (x : I) := Classical.choose (h x)
  have hf (x : I) := Classical.choose_spec (h x)
  exact ⟨gluedEquiv F S T f hf,glued_graph F S T f hf,glued_mate F S T f hf⟩
end Sorting

#print axioms Sorting.componentSetoid
#print axioms Sorting.rep
#print axioms Sorting.rep_mem
#print axioms Sorting.rep_eq
#print axioms Sorting.rep_eq_of_mem
#print axioms Sorting.mem_of_rep_eq
#print axioms Sorting.glued
#print axioms Sorting.unglued
#print axioms Sorting.local_inverse_mem
#print axioms Sorting.gluedEquiv
#print axioms Sorting.glued_mate
#print axioms Sorting.glued_graph
#print axioms Sorting.align_second_matching
