import CQ.Reduction
namespace CQ
open Finset
set_option linter.unusedSectionVars false
noncomputable section
variable {V E:Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]

abbrev LC (V E:Type*) := (V ⊕ (E×Bool)) ⊕ ℕ
abbrev FCode (V E:Type*) := V ⊕ (Bool ⊕ ((E×Bool×V) ⊕ (E×Bool)))
def vLabel (v:V):LC V E := Sum.inl (Sum.inl v)
def eLabel (e:E) (t:Bool):LC V E := Sum.inl (Sum.inr (e,t))

def fixedAtom : FCode V E→Atom Bool (RV V) (LC V E)
  | .inl v => (false,[.inr (vLabel v),.inl (.inr v)])
  | .inr (.inl s) => (true,[.inl (.inl s),.inl (.inl (!s))])
  | .inr (.inr (.inl (e,t,v))) => (false,[.inr (eLabel e t),.inl (.inr v)])
  | .inr (.inr (.inr (e,t))) => (false,[.inr (eLabel e t),.inl (.inl t)])

def fixedValid (edges:E→Finset V) : FCode V E→Prop
  | .inr (.inr (.inl (e,_,v))) => v∈edges e
  | _ => True

def fixedQuery (edges:E→Finset V):Query Bool (RV V) (LC V E) := by
  classical
  exact ((univ:Finset (FCode V E)).filter (fixedValid edges)).image fixedAtom

theorem fixed_schema (edges:E→Finset V) (a:Atom Bool (RV V) (LC V E)) (ha:a∈fixedQuery edges) :
    a.2.length=2 := by
  classical
  obtain ⟨z,hz,rfl⟩:=Finset.mem_image.mp ha
  rcases z with v|s|⟨e,t,v⟩|⟨e,t⟩ <;> simp [fixedAtom]

theorem fixed_code_mem (edges:E→Finset V) (h:RV V→LC V E) (f:Fact Bool (LC V E)) :
    f∈im (fixedQuery edges) h ↔ ∃ z:FCode V E,fixedValid edges z ∧ ground h (fixedAtom z)=f := by
  classical
  unfold im fixedQuery
  constructor
  · intro hf
    obtain ⟨u,hu,he⟩:=Finset.mem_image.mp hf
    obtain ⟨z,hz,he'⟩:=Finset.mem_image.mp hu
    subst u
    exact ⟨z,(Finset.mem_filter.mp hz).2,he⟩
  · rintro ⟨z,hz,he⟩
    exact Finset.mem_image.mpr ⟨fixedAtom z,Finset.mem_image.mpr ⟨z,Finset.mem_filter.mpr ⟨Finset.mem_univ z,hz⟩,rfl⟩,he⟩

theorem fixed_occurs (edges:E→Finset V) : Occurs (fixedQuery edges) := by
  classical
  intro x
  cases x with
  | inl s => exact ⟨fixedAtom (.inr (.inl s)),
      Finset.mem_image.mpr ⟨_,Finset.mem_filter.mpr ⟨Finset.mem_univ _,by trivial⟩,rfl⟩,by simp [fixedAtom]⟩
  | inr v => exact ⟨fixedAtom (.inl v),
      Finset.mem_image.mpr ⟨_,Finset.mem_filter.mpr ⟨Finset.mem_univ _,by trivial⟩,rfl⟩,by simp [fixedAtom]⟩

theorem fixed_vertex_fact (edges:E→Finset V) (h:RV V→LC V E) (v:V) (a:LC V E) :
    (false,[vLabel v,a])∈im (fixedQuery edges) h ↔ h (.inr v)=a := by
  rw [fixed_code_mem]
  constructor
  · rintro ⟨z,hz,he⟩
    rcases z with v'|s|⟨e,t,v'⟩|⟨e,t⟩ <;> simp [fixedAtom,ground,term,vLabel,eLabel] at he
    obtain ⟨rfl,he⟩:=he; exact he
  · intro he
    exact ⟨.inl v,by trivial,by simp [fixedAtom,ground,term,he]⟩

theorem fixed_switch_fact (edges:E→Finset V) (h:RV V→LC V E) (a b:LC V E) :
    (true,[a,b])∈im (fixedQuery edges) h ↔
      ∃ s:Bool,h (.inl s)=a ∧ h (.inl (!s))=b := by
  rw [fixed_code_mem]
  constructor
  · rintro ⟨z,hz,he⟩
    rcases z with v|s|⟨e,t,v⟩|⟨e,t⟩ <;> simp [fixedAtom,ground,term] at he
    exact ⟨s,he⟩
  · rintro ⟨s,hs,hs'⟩
    exact ⟨.inr (.inl s),by trivial,by simp [fixedAtom,ground,term,hs,hs']⟩

theorem fixed_edge_fact (edges:E→Finset V) (h:RV V→LC V E) (e:E) (t:Bool) (a:LC V E) :
    (false,[eLabel e t,a])∈im (fixedQuery edges) h ↔
      (∃ v∈edges e,h (.inr v)=a) ∨ h (.inl t)=a := by
  rw [fixed_code_mem]
  constructor
  · rintro ⟨z,hz,he⟩
    rcases z with v|s|⟨e',t',v⟩|⟨e',t'⟩ <;> simp [fixedAtom,ground,term,eLabel,vLabel] at he
    · obtain ⟨⟨rfl,rfl⟩,ha⟩:=he
      exact Or.inl ⟨v,hz,ha⟩
    · obtain ⟨⟨rfl,rfl⟩,ha⟩:=he
      exact Or.inr ha
  · rintro (⟨v,hv,ha⟩|ha)
    · exact ⟨.inr (.inr (.inl (e,t,v))),hv,by simp [fixedAtom,ground,term,ha]⟩
    · exact ⟨.inr (.inr (.inr (e,t))),by trivial,by simp [fixedAtom,ground,term,ha]⟩

theorem fixed_subset_shape (edges:E→Finset V) (h g:RV V→LC V E)
    (hvert:∀ v,h (.inr v)=g (.inr v))
    (hswap:∀ s:Bool,h (.inl s)=g (.inl (!s)))
    (hcover:∀ e s,∃ v∈edges e,g (.inr v)=h (.inl s)) :
    im (fixedQuery edges) h⊆im (fixedQuery edges) g := by
  intro f hf
  obtain ⟨z,hz,rfl⟩:=(fixed_code_mem edges h f).mp hf
  rcases z with v|s|⟨e,t,v⟩|⟨e,t⟩
  · exact (fixed_vertex_fact edges g _ _).mpr (hvert v).symm
  · apply (fixed_switch_fact edges g _ _).mpr
    exact ⟨!s,(hswap s).symm,(hswap (!s)).symm⟩
  · apply (fixed_edge_fact edges g _ _ _).mpr
    exact Or.inl ⟨v,hz,(hvert v).symm⟩
  · apply (fixed_edge_fact edges g _ _ _).mpr
    exact Or.inl (hcover e t)

theorem fixed_comparable_of_coloring (edges:E→Finset V) (hc:twoColorable edges) :
    ∃ h g:RV V→LC V E,h≠g ∧ im (fixedQuery edges) h⊆im (fixedQuery edges) g := by
  obtain ⟨c,hc⟩:=hc
  let f:Bool→LC V E:=fun s=>Sum.inr (if s then 1 else 0)
  let h:RV V→LC V E:=Sum.elim f (f∘c)
  let g:RV V→LC V E:=Sum.elim (fun s=>f (!s)) (f∘c)
  refine ⟨h,g,?_,?_⟩
  · intro he; have hh:=congrFun he (.inl false)
    simp [h,g,f] at hh
  · apply fixed_subset_shape edges h g
    · intro v; rfl
    · intro s; cases s <;> rfl
    · intro e s
      cases s
      · obtain ⟨v,hv,hf⟩:=(hc e).1
        exact ⟨v,hv,by simp [g,h,f,hf]⟩
      · obtain ⟨v,hv,hf⟩:=(hc e).2
        exact ⟨v,hv,by simp [g,h,f,hf]⟩

theorem fixed_coloring_of_comparable (edges:E→Finset V) (h g:RV V→LC V E) (hne:h≠g)
    (hsub:im (fixedQuery edges) h⊆im (fixedQuery edges) g) : twoColorable edges := by
  have hvert (v:V):h (.inr v)=g (.inr v) := by
    have hm := (fixed_vertex_fact edges h v (h (.inr v))).mpr rfl
    exact ((fixed_vertex_fact edges g v _).mp (hsub hm)).symm
  have hs := (fixed_switch_fact edges h (h (.inl false)) (h (.inl true))).mpr ⟨false,rfl,rfl⟩
  obtain ⟨s,hs1,hs2⟩:=(fixed_switch_fact edges g _ _).mp (hsub hs)
  have hsf:s=true := by
    cases s
    · exfalso; apply hne; funext x; cases x with
      | inr v => exact hvert v
      | inl t => cases t <;> first | exact hs1.symm | exact hs2.symm
    · rfl
  subst s
  have hd:h (.inl false)≠h (.inl true) := by
    intro he; apply hne; funext x; cases x with
    | inr v => exact hvert v
    | inl t =>
      cases t
      · exact he.trans hs2.symm
      · exact he.symm.trans hs1.symm
  let c:V→Bool:=fun v=>if g (.inr v)=h (.inl false) then false else true
  refine ⟨c,?_⟩
  intro e
  have hp := (fixed_edge_fact edges h e false (h (.inl false))).mpr (Or.inr rfl)
  have hm := (fixed_edge_fact edges h e true (h (.inl true))).mpr (Or.inr rfl)
  have hp' := (fixed_edge_fact edges g e false _).mp (hsub hp)
  have hm' := (fixed_edge_fact edges g e true _).mp (hsub hm)
  have hv0:∃ v∈edges e,g (.inr v)=h (.inl false) := by
    rcases hp' with he|he
    · exact he
    · exact False.elim (hd (he.symm.trans hs2))
  have hv1:∃ v∈edges e,g (.inr v)=h (.inl true) := by
    rcases hm' with he|he
    · exact he
    · exact False.elim (hd (hs1.symm.trans he))
  obtain ⟨v,hv,he⟩:=hv0
  obtain ⟨w,hw,he'⟩:=hv1
  exact ⟨⟨v,hv,by simp [c,he]⟩,⟨w,hw,by simp [c,he',Ne.symm hd]⟩⟩

theorem source_fixed_binary_reduction (edges:E→Finset V) :
    ¬Property (fixedQuery edges) ↔ twoColorable edges := by
  rw [failure_iff _ (fixed_occurs edges)]
  exact ⟨fun ⟨h,g,hne,hsub⟩=>fixed_coloring_of_comparable edges h g hne hsub,
    fixed_comparable_of_coloring edges⟩

end
end CQ

#print axioms CQ.fixed_schema
#print axioms CQ.fixed_code_mem
#print axioms CQ.fixed_occurs
#print axioms CQ.fixed_vertex_fact
#print axioms CQ.fixed_switch_fact
#print axioms CQ.fixed_edge_fact
#print axioms CQ.fixed_subset_shape
#print axioms CQ.fixed_comparable_of_coloring
#print axioms CQ.fixed_coloring_of_comparable
#print axioms CQ.source_fixed_binary_reduction
