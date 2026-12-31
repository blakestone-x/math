import CQ.Certificate
namespace CQ
set_option linter.unusedSectionVars false
open Finset
noncomputable section
variable {R V C:Type*} [DecidableEq R] [Fintype V] [DecidableEq V] [DecidableEq C]
abbrev UQuery (R V C:Type*) := Finset (R × (V ⊕ C))

def unary (q:UQuery R V C):Query R V C := q.image (fun a=>(a.1,[a.2]))

def privateRel (q:UQuery R V C) (x:V) (r:R):Prop :=
    (r,Sum.inl x)∈q ∧ ∀ y:V,(r,Sum.inl y)∈q→y=x

/-- Source condition: for each variable x the intersection of ground
    sets of its private relations is empty. -/
def unaryCriterion (q:UQuery R V C):Prop :=
  ∀ x:V,∀ a:C,∃ r:R,privateRel q x r ∧ (r,Sum.inr a)∉q

theorem unary_image (q:UQuery R V C) (h:V→C) (r:R) (a:C) :
    (r,[a])∈im (unary q) h ↔
      (r,Sum.inr a)∈q ∨ ∃ x:V,(r,Sum.inl x)∈q ∧ h x=a := by
  constructor
  · intro hm
    obtain ⟨u,hu,he⟩:=Finset.mem_image.mp hm
    obtain ⟨⟨s,t⟩,hst,heu⟩:=Finset.mem_image.mp hu
    subst u
    simp [ground,term] at he
    obtain ⟨rfl,he⟩:=he
    cases t with
    | inl x => exact Or.inr ⟨x,hst,he⟩
    | inr c => change c=a at he; subst c; exact Or.inl hst
  · rintro (ha|⟨x,hx,he⟩)
    · exact Finset.mem_image.mpr ⟨(r,[Sum.inr a]),Finset.mem_image.mpr ⟨(r,Sum.inr a),ha,rfl⟩,rfl⟩
    · exact Finset.mem_image.mpr ⟨(r,[Sum.inl x]),Finset.mem_image.mpr ⟨(r,Sum.inl x),hx,rfl⟩,by simp [ground,term,he]⟩

theorem unary_fact_shape (q:UQuery R V C) (h:V→C) (f:Fact R C)
    (hf:f∈im (unary q) h) : ∃ a:C,f=(f.1,[a]) := by
  obtain ⟨u,hu,he⟩:=Finset.mem_image.mp hf
  obtain ⟨t,_,hu'⟩:=Finset.mem_image.mp hu
  subst u
  subst f
  exact ⟨term h t.2,rfl⟩

theorem unary_sufficient (q:UQuery R V C) (hc:unaryCriterion q) :
    ComparableFree (unary q) := by
  intro h g hsub
  funext x
  by_contra hne
  obtain ⟨r,hr,hground⟩:=hc x (h x)
  have hf:(r,[h x])∈im (unary q) h:=(unary_image q h r (h x)).mpr (Or.inr ⟨x,hr.1,rfl⟩)
  rcases (unary_image q g r (h x)).mp (hsub hf) with hgr|⟨y,hy,hyg⟩
  · exact hground hgr
  · have he:=hr.2 y hy
    subst y
    exact hne hyg.symm

theorem unary_necessary (q:UQuery R V C) (hC:∀ a:C,∃ b:C,b≠a)
    (hf:ComparableFree (unary q)) : unaryCriterion q := by
  classical
  intro x a
  by_contra hn
  obtain ⟨b,hb⟩:=hC a
  let h:V→C:=fun _=>a
  let g:V→C:=Function.update h x b
  have hne:h≠g:=by
    intro he; have hh:=congrFun he x
    simp [h,g] at hh
    exact hb hh.symm
  apply hne
  apply hf
  intro f hf'
  obtain ⟨c,he⟩:=unary_fact_shape q h f hf'
  rw [he] at hf' ⊢
  rcases (unary_image q h f.1 c).mp hf' with hgr|⟨y,hy,hyc⟩
  · exact (unary_image q g f.1 c).mpr (Or.inl hgr)
  · change a=c at hyc
    subst c
    apply (unary_image q g f.1 a).mpr
    by_cases hyx:y=x
    · subst y
      by_cases hp:privateRel q x f.1
      · left
        by_contra hgr
        exact hn ⟨f.1,hp,hgr⟩
      · right
        have he:∃ y:V,(f.1,Sum.inl y)∈q ∧ y≠x := by
          unfold privateRel at hp
          push Not at hp
          exact hp hy
        obtain ⟨z,hz,hzx⟩:=he
        exact ⟨z,hz,by simp [g,h,Function.update_of_ne hzx]⟩
    · exact Or.inr ⟨y,hy,by simp [g,h,Function.update_of_ne hyx]⟩

theorem source_unary_iff (q:UQuery R V C) (ho:Occurs (unary q)) (hC:∀ a:C,∃ b:C,b≠a) :
    Property (unary q) ↔ unaryCriterion q := by
  rw [certificate_iff (unary q) ho]
  exact ⟨unary_necessary q hC,unary_sufficient q⟩

theorem criterion_intersection (q:UQuery R V C) [Nonempty C] :
    unaryCriterion q ↔
      ∀ x:V,(∃ r:R,privateRel q x r) ∧ ¬∃ a:C,∀ r:R,privateRel q x r→(r,Sum.inr a)∈q := by
  classical
  constructor
  · intro h x
    obtain ⟨r,hr,_⟩:=h x Classical.ofNonempty
    refine ⟨⟨r,hr⟩,?_⟩
    rintro ⟨a,ha⟩
    obtain ⟨s,hs,hs'⟩:=h x a
    exact hs' (ha s hs)
  · intro h x a
    by_contra hn
    apply (h x).2
    refine ⟨a,?_⟩
    intro r hr
    by_contra hn'
    exact hn ⟨r,hr,hn'⟩

end
end CQ

#print axioms CQ.unary_image
#print axioms CQ.unary_fact_shape
#print axioms CQ.unary_sufficient
#print axioms CQ.unary_necessary
#print axioms CQ.source_unary_iff
#print axioms CQ.criterion_intersection
