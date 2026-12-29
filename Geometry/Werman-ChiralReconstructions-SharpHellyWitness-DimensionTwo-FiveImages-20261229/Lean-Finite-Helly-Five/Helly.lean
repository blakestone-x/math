import Exceptional
namespace Werman2
open Finset

abbrev Type2 := Bool × Bool
def mass (b : Bool) (x : ℝ) : ℝ := if b then 1-x else x
noncomputable def typedExceptional (t : Type2) (r x y : ℝ) : Prop :=
  exceptional r (mass t.1 x) (mass t.2 y)

def opposite (t u : Type2) : Prop := t.1≠u.1 ∧ t.2≠u.2

theorem mass_nonneg (b : Bool) (x : ℝ) (hx : 0≤x) (hx1 : x≤1) :
    0≤mass b x := by cases b <;> simp [mass] <;> linarith

theorem mass_complement (b c : Bool) (h : b≠c) (x : ℝ) :
    mass c x=1-mass b x := by cases b <;> cases c <;> simp_all [mass]

theorem typed_nested (t : Type2) (r s x y : ℝ) (hrs : r≤s) (hxy : inside x y) :
    typedExceptional t s x y → typedExceptional t r x y :=
  exceptional_nested r s _ _ hrs
    (mass_nonneg t.1 x hxy.1.le hxy.2.1.le)
    (mass_nonneg t.2 y hxy.2.2.1.le hxy.2.2.2.le)

theorem typed_opposite_disjoint (t u : Type2) (r s x y : ℝ)
    (h : opposite t u) (hr : 0<r) (hs : 0<s) :
    ¬(typedExceptional t r x y ∧ typedExceptional u s x y) := by
  unfold typedExceptional
  rw [mass_complement t.1 u.1 h.1 x,mass_complement t.2 u.2 h.2 y]
  exact opposite_disjoint r s _ _ hr hs

instance (t u : Type2) : Decidable (opposite t u) :=
  inferInstanceAs (Decidable (t.1≠u.1 ∧ t.2≠u.2))

theorem third_type : ∀ t u v : Type2, t≠u → ¬opposite t u →
    v=t ∨ v=u ∨ opposite t v ∨ opposite u v := by decide

/- Literal finite family Helly number two. Pairwise feasibility includes
   i=j, so it also asserts each set individually nonempty. -/
theorem finite_helly_two {ι : Type*} [DecidableEq ι] (S : Finset ι)
    (t : ι→Type2) (r : ι→ℝ) (hr : ∀i∈S,0<r i)
    (hp : ∀i∈S,∀j∈S,∃x y,inside x y ∧
      typedExceptional (t i) (r i) x y ∧ typedExceptional (t j) (r j) x y) :
    ∃x y,inside x y ∧ ∀i∈S,typedExceptional (t i) (r i) x y := by
  classical
  by_cases h0 : S.Nonempty
  · obtain ⟨i0,hi0⟩ := h0
    have hno : ∀ i∈S,∀j∈S,¬opposite (t i) (t j) := by
      intro i hi j hj hop
      obtain ⟨x,y,_,h1,h2⟩ := hp i hi j hj
      exact typed_opposite_disjoint (t i) (t j) (r i) (r j) x y hop (hr i hi) (hr j hj) ⟨h1,h2⟩
    let F := S.filter (fun i => t i=t i0)
    have hF : F.Nonempty := ⟨i0,mem_filter.mpr ⟨hi0,rfl⟩⟩
    obtain ⟨a,ha,hamax⟩ := Finset.exists_max_image F r hF
    have ha' := mem_filter.mp ha
    by_cases he : ∃j∈S,t j≠t i0
    · obtain ⟨j0,hj0,hjdiff⟩ := he
      let G := S.filter (fun i => t i=t j0)
      have hG : G.Nonempty := ⟨j0,mem_filter.mpr ⟨hj0,rfl⟩⟩
      obtain ⟨b,hb,hbmax⟩ := Finset.exists_max_image G r hG
      have hb' := mem_filter.mp hb
      obtain ⟨x,y,hxy,hA,hB⟩ := hp a ha'.1 b hb'.1
      refine ⟨x,y,hxy,?_⟩
      intro i hi
      have ht := third_type (t i0) (t j0) (t i) (Ne.symm hjdiff) (hno i0 hi0 j0 hj0)
      rcases ht with ht|ht|ht|ht
      · have hia : r i≤r a := hamax i (mem_filter.mpr ⟨hi,ht⟩)
        rw [ha'.2] at hA
        rw [ht]
        exact typed_nested _ _ _ _ _ hia hxy hA
      · have hib : r i≤r b := hbmax i (mem_filter.mpr ⟨hi,ht⟩)
        rw [hb'.2] at hB
        rw [ht]
        exact typed_nested _ _ _ _ _ hib hxy hB
      · exact False.elim (hno i0 hi0 i hi ht)
      · exact False.elim (hno j0 hj0 i hi ht)
    · push Not at he
      obtain ⟨x,y,hxy,hA,_⟩ := hp a ha'.1 a ha'.1
      refine ⟨x,y,hxy,?_⟩
      intro i hi
      have ht := he i hi
      have hia : r i≤r a := hamax i (mem_filter.mpr ⟨hi,ht⟩)
      rw [ha'.2] at hA
      rw [ht]
      exact typed_nested _ _ _ _ _ hia hxy hA
  · refine ⟨1/2,1/2,by norm_num [inside],?_⟩
    intro i hi
    exact False.elim (h0 ⟨i,hi⟩)

end Werman2

#print axioms Werman2.mass_nonneg
#print axioms Werman2.mass_complement
#print axioms Werman2.typed_nested
#print axioms Werman2.typed_opposite_disjoint
#print axioms Werman2.third_type
#print axioms Werman2.finite_helly_two
