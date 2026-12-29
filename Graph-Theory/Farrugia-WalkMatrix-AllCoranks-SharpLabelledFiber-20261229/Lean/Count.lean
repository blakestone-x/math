import Pivot
import Mathlib.Combinatorics.SimpleGraph.EdgeLabeling
namespace WalkFiber
open Finset SimpleGraph
open scoped BigOperators
variable {V I:Type*} [Fintype I] [DecidableEq I]

abbrev Label (I:Type*):=SimpleGraph.TopEdgeLabeling I Bool

noncomputable def matrixOfLabel (L:Label I):Mat I:=fun i j=>
  if h:i=j then 0 else if L.get i j (show (⊤:SimpleGraph I).Adj i j from h) then 1 else 0

omit [Fintype I] in theorem labelled_simple (L:Label I):Simple (matrixOfLabel L):=by
  refine ⟨?_,?_,?_⟩
  · intro i; simp [matrixOfLabel]
  · intro i j
    by_cases h:i=j
    · subst j; rfl
    · unfold matrixOfLabel
      rw [dif_neg h,dif_neg (Ne.symm h)]
      rw [SimpleGraph.EdgeLabeling.get_comm (C:=L) i j (Ne.symm h)]
  · intro i j
    unfold matrixOfLabel
    split
    · exact Or.inl rfl
    · split <;> simp

noncomputable def labelOfMatrix (R:Mat I) (h:Simple R):Label I:=
  fun e=>Sym2.lift ⟨fun i j=>if R i j=1 then true else false,
    fun i j=>by dsimp; rw [h.2.1 i j]⟩ e.val

omit [Fintype I] in theorem label_matrix_inverse (R:Mat I) (h:Simple R):matrixOfLabel (labelOfMatrix R h)=R:=by
  funext i j
  by_cases he:i=j
  · subst j; simp [matrixOfLabel,h.1]
  · unfold matrixOfLabel
    rw [dif_neg he]
    change (if (Sym2.lift ⟨fun i j=>if R i j=1 then true else false,_⟩ s(i,j)) then 1 else 0)=R i j
    rw [Sym2.lift_mk]
    rcases h.2.2 i j with hr|hr <;> simp [hr]

omit [Fintype I] in theorem matrix_label_injective :Function.Injective (matrixOfLabel : Label I→Mat I):=by
  intro L M h
  apply SimpleGraph.EdgeLabeling.ext_get
  intro i j hij
  have he:=congrFun (congrFun h i) j
  unfold matrixOfLabel at he
  rw [dif_neg hij,dif_neg hij] at he
  cases hL:L.get i j hij <;> cases hM:M.get i j hij <;> simp_all

noncomputable def goodLabels (Q:V→I→ℝ) (p:I→V) (A0:Mat V):Finset (Label I):=by
  classical
  exact univ.filter (fun L=>Simple (candidate Q p A0 (matrixOfLabel L)))

noncomputable def candidateFiber (Q:V→I→ℝ) (p:I→V) (A0:Mat V):Finset (Mat V):=by
  classical
  exact (goodLabels Q p A0).image (fun L=>candidate Q p A0 (matrixOfLabel L))

theorem mem_candidateFiber (Q:V→I→ℝ) (p:I→V) (A0:Mat V) (A:Mat V):
    A∈candidateFiber Q p A0 ↔ ∃ R:Mat I,Simple R ∧ Simple A ∧ A=candidate Q p A0 R:=by
  classical
  unfold candidateFiber goodLabels
  simp only [Finset.mem_image,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · rintro ⟨L,hL,hA⟩
    exact ⟨matrixOfLabel L,labelled_simple L,hA ▸ hL,hA.symm⟩
  · rintro ⟨R,hR,hA,h⟩
    exact ⟨labelOfMatrix R hR,by rw [label_matrix_inverse,←h]; exact hA,
      by rw [label_matrix_inverse,←h]⟩

theorem candidateFiber_card (Q:V→I→ℝ) (p:I→V) (hp:Pivot Q p) (A0:Mat V):
    (candidateFiber Q p A0).card≤2^(Fintype.card I).choose 2:=by
  classical
  unfold candidateFiber
  rw [Finset.card_image_of_injective _ (show Function.Injective (fun L:Label I=>candidate Q p A0 (matrixOfLabel L)) from (candidate_injective Q p hp A0).comp matrix_label_injective)]
  calc
    _≤Fintype.card (Label I):=Finset.card_le_univ _
    _=2^(Fintype.card I).choose 2:=by rw [SimpleGraph.card_topEdgeLabeling]; simp

theorem card_eq_iff_saturated (Q:V→I→ℝ) (p:I→V) (hp:Pivot Q p) (A0:Mat V):
    (candidateFiber Q p A0).card=2^(Fintype.card I).choose 2 ↔
      ∀ R:Mat I,Simple R→Simple (candidate Q p A0 R):=by
  classical
  unfold candidateFiber
  rw [Finset.card_image_of_injective _ (show Function.Injective (fun L:Label I=>candidate Q p A0 (matrixOfLabel L)) from (candidate_injective Q p hp A0).comp matrix_label_injective)]
  rw [←show Fintype.card (Label I)=2^(Fintype.card I).choose 2 by rw [SimpleGraph.card_topEdgeLabeling]; simp,
    Finset.card_eq_iff_eq_univ]
  constructor
  · intro h R hR
    have hm:labelOfMatrix R hR∈goodLabels Q p A0:=by rw [h]; exact mem_univ _
    unfold goodLabels at hm
    have hh:=(mem_filter.mp hm).2
    rwa [label_matrix_inverse] at hh
  · intro h
    apply eq_univ_of_forall
    intro L
    unfold goodLabels
    exact mem_filter.mpr ⟨mem_univ _,h (matrixOfLabel L) (labelled_simple L)⟩

end WalkFiber

#print axioms WalkFiber.labelled_simple
#print axioms WalkFiber.label_matrix_inverse
#print axioms WalkFiber.matrix_label_injective
#print axioms WalkFiber.mem_candidateFiber
#print axioms WalkFiber.candidateFiber_card
#print axioms WalkFiber.card_eq_iff_saturated
