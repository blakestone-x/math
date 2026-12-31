import Anisimov.Representatives
open Benso
namespace Anisimov
universe u v w
variable {V : Type u} {T : Type v} {G : Type w} [Group G]
noncomputable section
def identityLanguage (P : Grammar V T) (S : V) (φ : T → G) : Prop :=
  ∀ w ∈ language P S, eval φ w = 1
def ruleOK (P : Grammar V T) (S : V) (φ : T → G) : Prop :=
  ∀ A rhs, P A rhs → useful P S A → rhsProductive P rhs →
    eval φ (repWord P A) = eval φ (rhsWord P rhs)
theorem sandwich_cancel (x y l r : G) (h : l*x*r = l*y*r) : x = y :=
  mul_left_cancel (mul_right_cancel h)
theorem accepted_equal (P : Grammar V T) (S A : V) (φ : T → G)
    (h : identityLanguage P S φ) (hu : useful P S A)
    (t t' : Tree V T) (hs : symbol t = Sum.inl A) (hs' : symbol t' = Sum.inl A)
    (hv : valid P t) (hv' : valid P t') : eval φ (yield t) = eval φ (yield t') := by
  have h1 := h _ (wrapped_accepted P S A hu t hs hv)
  have h2 := h _ (wrapped_accepted P S A hu t' hs' hv')
  have he := h1.trans h2.symm
  simp only [wrapWord,eval_append] at he
  exact sandwich_cancel _ _ _ _ he
theorem necessity (P : Grammar V T) (S : V) (φ : T → G) (hprod : productive P S)
    (h : identityLanguage P S φ) : eval φ (repWord P S) = 1 ∧ ruleOK P S φ := by
  refine ⟨h _ ⟨representative P S,representative_symbol P S,representative_valid P S hprod,rfl⟩,?_⟩
  intro A rhs hp hu hpr
  obtain ⟨t,hsy,hv,hy⟩ := rhs_tree P A rhs hp hpr
  have he := accepted_equal P S A φ h hu (representative P A) t
    (representative_symbol P A) hsy (representative_valid P A hu.1) hv
  simpa [repWord,hy] using he
theorem eval_flatMap (φ : T → G) {X : Type*} (xs : List X) (f : X → List T) :
    eval φ (xs.flatMap f) = (xs.map (eval φ ∘ f)).prod := by
  rw [List.flatMap_def,eval_flatten,List.map_map]
theorem tree_eval (P : Grammar V T) (S : V) (φ : T → G) (hr : ruleOK P S φ)
    (t : Tree V T) (ht : valid P t) (A : V) (hsy : symbol t = Sum.inl A)
    (hu : useful P S A) : eval φ (yield t) = eval φ (repWord P A) := by
  cases t with
  | leaf a => simp [symbol] at hsy
  | node B ts =>
    have he : B = A := by simpa [symbol] using hsy
    subst B
    have hprod := productive_rhs_of_tree P A ts ht
    have hchildren (x : Tree V T) (hx : x ∈ ts) :
        eval φ (yield x) = eval φ (yield (repSymbol P (symbol x))) := by
      cases x with
      | leaf a => rfl
      | node B ss =>
        have hs : symbol (Benso.Tree.node B ss) = Sum.inl B := rfl
        have hB := child_useful P S A B ts hu ht (.node B ss) hx hs
        exact tree_eval P S φ hr (.node B ss) ((valid_node P A ts).1 ht |>.2 _ hx) B hs hB
    have hmid : eval φ (yield (.node A ts)) = eval φ (rhsWord P (ts.map symbol)) := by
      simp only [yield_node,rhsWord,eval_flatMap,List.map_map]
      congr 1
      apply List.map_congr_left
      intro x hx
      exact hchildren x hx
    exact hmid.trans (hr A (ts.map symbol) ((valid_node P A ts).1 ht).1 hu hprod).symm
termination_by sizeOf t
decreasing_by
  subst t
  exact subtree_size _ ts hx
theorem sufficiency (P : Grammar V T) (S : V) (φ : T → G)
    (hprod : productive P S) (hstart : eval φ (repWord P S) = 1) (hr : ruleOK P S φ) :
    identityLanguage P S φ := by
  rintro w ⟨t,hsy,hv,rfl⟩
  exact (tree_eval P S φ hr t hv S hsy (useful_start P S hprod)).trans hstart
theorem inclusion_iff_local (P : Grammar V T) (S : V) (φ : T → G) :
    identityLanguage P S φ ↔ ¬ productive P S ∨ (eval φ (repWord P S) = 1 ∧ ruleOK P S φ) := by
  classical
  by_cases h : productive P S
  · constructor
    · intro hi; exact Or.inr (necessity P S φ h hi)
    · rintro (hn | ⟨hs,hr⟩)
      · exact False.elim (hn h)
      · exact sufficiency P S φ h hs hr
  · constructor
    · intro; exact Or.inl h
    · intro _ w hw
      obtain ⟨t,hs,hv,_⟩ := hw
      exact False.elim (h ⟨t,hs,hv⟩)
theorem inclusion_iff_derivation_local (P : Grammar V T) (S : V) (φ : T → G) :
    (∀ w, Derives P [Sum.inl S] (w.map Sum.inr) → eval φ w = 1) ↔
      ¬ productive P S ∨ (eval φ (repWord P S) = 1 ∧ ruleOK P S φ) := by
  simpa only [identityLanguage,language_iff_derives] using inclusion_iff_local P S φ
end
end Anisimov

#print axioms Anisimov.identityLanguage
#print axioms Anisimov.ruleOK
#print axioms Anisimov.sandwich_cancel
#print axioms Anisimov.accepted_equal
#print axioms Anisimov.necessity
#print axioms Anisimov.eval_flatMap
#print axioms Anisimov.tree_eval
#print axioms Anisimov.sufficiency
#print axioms Anisimov.inclusion_iff_local
#print axioms Anisimov.inclusion_iff_derivation_local
