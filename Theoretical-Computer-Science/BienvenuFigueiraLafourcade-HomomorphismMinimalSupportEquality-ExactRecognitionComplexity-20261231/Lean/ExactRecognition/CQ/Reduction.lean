import CQ.Certificate
namespace CQ
open Finset
set_option linter.unusedSectionVars false
noncomputable section
variable {V E C:Type*} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] [DecidableEq C]

abbrev RV (V:Type*) := Bool ⊕ V
abbrev CR (V E:Type*) := V ⊕ (Unit ⊕ (E×Bool))
abbrev Code (V E:Type*) := V ⊕ (Bool ⊕ ((E×Bool×Bool×V) ⊕ (E×Bool)))

def twoColorable (edges:E→Finset V):Prop :=
  ∃ c:V→Bool,∀ e, (∃ v∈edges e,c v=false) ∧ ∃ v∈edges e,c v=true

def cfAtom : Code V E→Atom (CR V E) (RV V) C
  | .inl v => (.inl v,[.inl (.inr v)])
  | .inr (.inl s) => (.inr (.inl ()),[.inl (.inl s),.inl (.inl (!s))])
  | .inr (.inr (.inl (e,t,s,v))) => (.inr (.inr (e,t)),[.inl (.inl s),.inl (.inr v)])
  | .inr (.inr (.inr (e,t))) => (.inr (.inr (e,t)),[.inl (.inl false),.inl (.inl t)])

def cfValid (edges:E→Finset V) : Code V E→Prop
  | .inr (.inr (.inl (e,_,_,v))) => v∈edges e
  | _ => True

def cfQuery (edges:E→Finset V):Query (CR V E) (RV V) C := by
  classical
  exact ((univ:Finset (Code V E)).filter (cfValid edges)).image cfAtom

def cfArity : CR V E→ℕ
  | .inl _ => 1
  | .inr _ => 2

theorem cf_schema (edges:E→Finset V) (a:Atom (CR V E) (RV V) C) (ha:a∈cfQuery edges) :
    a.2.length=cfArity a.1 ∧ a.2.length≤2 ∧ ∀ c:C,Sum.inr c∉a.2 := by
  obtain ⟨z,hz,rfl⟩:=Finset.mem_image.mp ha
  rcases z with v|s|⟨e,t,s,v⟩|⟨e,t⟩ <;> simp [cfAtom,cfArity]

theorem cf_code_mem (edges:E→Finset V) (h:RV V→C) (f:Fact (CR V E) C) :
    f∈im (cfQuery edges) h ↔ ∃ z:Code V E,cfValid edges z ∧ ground h (cfAtom z)=f := by
  classical
  unfold im cfQuery
  constructor
  · intro hf
    obtain ⟨u,hu,he⟩:=Finset.mem_image.mp hf
    obtain ⟨z,hz,he'⟩:=Finset.mem_image.mp hu
    subst u
    exact ⟨z,(Finset.mem_filter.mp hz).2,he⟩
  · rintro ⟨z,hz,he⟩
    exact Finset.mem_image.mpr ⟨cfAtom z,Finset.mem_image.mpr ⟨z,Finset.mem_filter.mpr ⟨Finset.mem_univ z,hz⟩,rfl⟩,he⟩

theorem cf_occurs (edges:E→Finset V) : Occurs (cfQuery (C:=C) edges) := by
  classical
  intro x
  cases x with
  | inl s => exact ⟨cfAtom (.inr (.inl s)),
      Finset.mem_image.mpr ⟨_,Finset.mem_filter.mpr ⟨Finset.mem_univ _,by trivial⟩,rfl⟩,by simp [cfAtom]⟩
  | inr v => exact ⟨cfAtom (.inl v),
      Finset.mem_image.mpr ⟨_,Finset.mem_filter.mpr ⟨Finset.mem_univ _,by trivial⟩,rfl⟩,by simp [cfAtom]⟩

theorem cf_vertex_fact (edges:E→Finset V) (h:RV V→C) (v:V) (a:C) :
    ((Sum.inl v),[a])∈im (cfQuery edges) h ↔ h (.inr v)=a := by
  rw [cf_code_mem]
  constructor
  · rintro ⟨z,hz,he⟩
    rcases z with v'|s|⟨e,t,s,v'⟩|⟨e,t⟩ <;> simp [cfAtom,ground,term] at he
    obtain ⟨rfl,he⟩:=he; exact he
  · intro he
    exact ⟨.inl v,by trivial,by simp [cfAtom,ground,term,he]⟩

theorem cf_switch_fact (edges:E→Finset V) (h:RV V→C) (a b:C) :
    ((Sum.inr (Sum.inl ())),[a,b])∈im (cfQuery edges) h ↔
      ∃ s:Bool,h (.inl s)=a ∧ h (.inl (!s))=b := by
  rw [cf_code_mem]
  constructor
  · rintro ⟨z,hz,he⟩
    rcases z with v|s|⟨e,t,s,v⟩|⟨e,t⟩ <;> simp [cfAtom,ground,term] at he
    exact ⟨s,he⟩
  · rintro ⟨s,hs,hs'⟩
    exact ⟨.inr (.inl s),by trivial,by simp [cfAtom,ground,term,hs,hs']⟩

theorem cf_edge_fact (edges:E→Finset V) (h:RV V→C) (e:E) (t:Bool) (a b:C) :
    ((Sum.inr (Sum.inr (e,t))),[a,b])∈im (cfQuery edges) h ↔
      (∃ s:Bool,∃ v∈edges e,h (.inl s)=a ∧ h (.inr v)=b) ∨
      (h (.inl false)=a ∧ h (.inl t)=b) := by
  rw [cf_code_mem]
  constructor
  · rintro ⟨z,hz,he⟩
    rcases z with v|s|⟨e',t',s,v⟩|⟨e',t'⟩ <;> simp [cfAtom,ground,term] at he
    · obtain ⟨⟨rfl,rfl⟩,ha,hb⟩:=he
      exact Or.inl ⟨s,v,hz,ha,hb⟩
    · obtain ⟨⟨rfl,rfl⟩,ha,hb⟩:=he
      exact Or.inr ⟨ha,hb⟩
  · rintro (⟨s,v,hv,ha,hb⟩|⟨ha,hb⟩)
    · exact ⟨.inr (.inr (.inl (e,t,s,v))),hv,by simp [cfAtom,ground,term,ha,hb]⟩
    · exact ⟨.inr (.inr (.inr (e,t))),by trivial,by simp [cfAtom,ground,term,ha,hb]⟩

theorem cf_subset_shape (edges:E→Finset V) (h g:RV V→C)
    (hvert:∀ v,h (.inr v)=g (.inr v))
    (hswap:∀ s:Bool,h (.inl s)=g (.inl (!s)))
    (hcover:∀ e s,∃ v∈edges e,g (.inr v)=h (.inl s)) :
    im (cfQuery edges) h⊆im (cfQuery edges) g := by
  intro f hf
  obtain ⟨z,hz,rfl⟩:=(cf_code_mem edges h f).mp hf
  rcases z with v|s|⟨e,t,s,v⟩|⟨e,t⟩
  · exact (cf_vertex_fact edges g _ _).mpr (hvert v).symm
  · apply (cf_switch_fact edges g _ _).mpr
    exact ⟨!s,(hswap s).symm,(hswap (!s)).symm⟩
  · apply (cf_edge_fact edges g _ _ _ _).mpr
    exact Or.inl ⟨!s,v,hz,(hswap s).symm,(hvert v).symm⟩
  · apply (cf_edge_fact edges g _ _ _ _).mpr
    obtain ⟨v,hv,he⟩:=hcover e t
    exact Or.inl ⟨true,v,hv,(hswap false).symm,he⟩

theorem cf_comparable_of_coloring (edges:E→Finset V) (a b:C) (hab:a≠b)
    (hc:twoColorable edges) :
    ∃ h g:RV V→C,h≠g ∧ im (cfQuery edges) h⊆im (cfQuery edges) g := by
  obtain ⟨c,hc⟩:=hc
  let f:Bool→C:=fun s=>if s then b else a
  let h:RV V→C:=Sum.elim f (f∘c)
  let g:RV V→C:=Sum.elim (fun s=>f (!s)) (f∘c)
  refine ⟨h,g,?_,?_⟩
  · intro he; have hh:=congrFun he (.inl false)
    exact hab (by simpa [h,g,f] using hh)
  · apply cf_subset_shape edges h g
    · intro v; rfl
    · intro s; cases s <;> rfl
    · intro e s
      cases s
      · obtain ⟨v,hv,hf⟩:=(hc e).1
        exact ⟨v,hv,by simp [g,h,f,hf]⟩
      · obtain ⟨v,hv,hf⟩:=(hc e).2
        exact ⟨v,hv,by simp [g,h,f,hf]⟩

theorem cf_coloring_of_comparable (edges:E→Finset V) (h g:RV V→C) (hne:h≠g)
    (hsub:im (cfQuery edges) h⊆im (cfQuery edges) g) : twoColorable edges := by
  have hvert (v:V):h (.inr v)=g (.inr v) := by
    have hm := (cf_vertex_fact edges h v (h (.inr v))).mpr rfl
    exact ((cf_vertex_fact edges g v _).mp (hsub hm)).symm
  have hs := (cf_switch_fact edges h (h (.inl false)) (h (.inl true))).mpr ⟨false,rfl,rfl⟩
  obtain ⟨s,hs1,hs2⟩:=(cf_switch_fact edges g _ _).mp (hsub hs)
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
  have hp := (cf_edge_fact edges h e false (h (.inl false)) (h (.inl false))).mpr (Or.inr ⟨rfl,rfl⟩)
  have hm := (cf_edge_fact edges h e true (h (.inl false)) (h (.inl true))).mpr (Or.inr ⟨rfl,rfl⟩)
  have hp' := (cf_edge_fact edges g e false _ _).mp (hsub hp)
  have hm' := (cf_edge_fact edges g e true _ _).mp (hsub hm)
  have hv0:∃ v∈edges e,g (.inr v)=h (.inl false) := by
    rcases hp' with ⟨s,v,hv,_,he⟩|he
    · exact ⟨v,hv,he⟩
    · exact False.elim (hd (he.1.symm.trans hs2))
  have hv1:∃ v∈edges e,g (.inr v)=h (.inl true) := by
    rcases hm' with ⟨s,v,hv,_,he⟩|he
    · exact ⟨v,hv,he⟩
    · exact False.elim (hd (he.1.symm.trans hs2))
  obtain ⟨v,hv,he⟩:=hv0
  obtain ⟨w,hw,he'⟩:=hv1
  exact ⟨⟨v,hv,by simp [c,he]⟩,⟨w,hw,by simp [c,he',Ne.symm hd]⟩⟩

theorem source_constant_free_reduction (edges:E→Finset V) (a b:C) (hab:a≠b) :
    ¬Property (cfQuery (C:=C) edges) ↔ twoColorable edges := by
  rw [failure_iff _ (cf_occurs edges)]
  exact ⟨fun ⟨h,g,hne,hsub⟩=>cf_coloring_of_comparable edges h g hne hsub,
    cf_comparable_of_coloring edges a b hab⟩

end
end CQ

#print axioms CQ.cf_schema
#print axioms CQ.cf_code_mem
#print axioms CQ.cf_occurs
#print axioms CQ.cf_vertex_fact
#print axioms CQ.cf_switch_fact
#print axioms CQ.cf_edge_fact
#print axioms CQ.cf_subset_shape
#print axioms CQ.cf_comparable_of_coloring
#print axioms CQ.cf_coloring_of_comparable
#print axioms CQ.source_constant_free_reduction
