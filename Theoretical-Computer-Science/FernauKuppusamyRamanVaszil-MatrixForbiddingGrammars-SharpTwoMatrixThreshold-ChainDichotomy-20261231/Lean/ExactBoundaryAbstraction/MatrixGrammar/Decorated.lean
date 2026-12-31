import MatrixGrammar.Counts
namespace MatrixGrammar
variable {N T : Type*}
abbrev Decor (N T : Type*) := Sym N T × List T
abbrev DWord (N T : Type*) := List (Decor N T)
def labels (w : DWord N T) : Word N T := w.map Prod.fst
def payload (w : DWord N T) : List T := w.flatMap Prod.snd
def valid (w : DWord N T) : Prop := ∀ d∈w,∀ t,d.1=Sum.inr t→d.2=[t]

theorem labels_append (u v : DWord N T) : labels (u++v)=labels u++labels v := List.map_append
theorem payload_append (u v : DWord N T) : payload (u++v)=payload u++payload v := List.flatMap_append
theorem valid_append (u v : DWord N T) : valid (u++v)↔valid u∧valid v := by
  unfold valid
  simp only [List.mem_append]
  constructor
  · intro h; exact ⟨fun d hd=>h d (Or.inl hd),fun d hd=>h d (Or.inr hd)⟩
  · rintro ⟨h1,h2⟩ d (h|h); exact h1 d h; exact h2 d h

def dStep (r : Rule N T) (u v : DWord N T) : Prop :=
  ∃ a b m s,u=a++(Sum.inl r.lhs,s)::b ∧ v=a++m++b ∧
    labels m=r.rhs ∧ payload m=s ∧ valid m ∧ allCheck r (labels u)

inductive DRun : List (Rule N T)→DWord N T→DWord N T→Prop
  | nil (u) : DRun [] u u
  | cons {r rs u v w} : dStep r u v→DRun rs v w→DRun (r::rs) u w

theorem source_decorated_step (r : Rule N T) (u v : DWord N T) (h : dStep r u v) :
    Step allCheck r (labels u) (labels v) ∧ payload v=payload u ∧ (valid u→valid v) := by
  obtain ⟨a,b,m,s,rfl,rfl,hm,hs,hvalid,hcheck⟩ := h
  refine ⟨⟨?_,hcheck⟩,?_,?_⟩
  · exact ⟨labels a,labels b,by simp [labels],by simp [labels_append,hm]⟩
  · simp [payload,←hs]
  · intro h
    have ha := (valid_append _ _).mp h |>.1
    have hb : valid b := by
      intro d hd
      exact h d (by simp [hd])
    exact (valid_append _ _).mpr ⟨(valid_append _ _).mpr ⟨ha,hvalid⟩,hb⟩

theorem source_decorated_run {m : List (Rule N T)} {u v : DWord N T} (h : DRun m u v) :
    Run allCheck m (labels u) (labels v) ∧ payload v=payload u ∧ (valid u→valid v) := by
  induction h with
  | nil u => exact ⟨Run.nil _,rfl,id⟩
  | cons hs ht ih =>
    obtain ⟨h1,h2,h3⟩ := source_decorated_step _ _ _ hs
    exact ⟨Run.cons h1 ih.1,ih.2.1.trans h2,fun hu=>ih.2.2 (h3 hu)⟩

theorem source_step_backward_lift (r : Rule N T) (u v : Word N T) (h : Step allCheck r u v)
    (dv : DWord N T) (hv : labels dv=v) (hvalid : valid dv) :
    ∃ du : DWord N T,labels du=u ∧ valid du ∧ payload du=payload dv ∧ dStep r du dv := by
  obtain ⟨⟨a,b,rfl,rfl⟩,hcheck⟩ := h
  obtain ⟨dam,db,rfl,ham,hb⟩ := List.map_eq_append_iff.mp hv
  obtain ⟨da,dm,rfl,ha,hm⟩ := List.map_eq_append_iff.mp ham
  have hda := (valid_append _ _).mp ((valid_append _ _).mp hvalid |>.1) |>.1
  have hdm := (valid_append _ _).mp ((valid_append _ _).mp hvalid |>.1) |>.2
  have hdb := (valid_append _ _).mp hvalid |>.2
  let du : DWord N T := da++(Sum.inl r.lhs,payload dm)::db
  have hlabels : labels du=a++Sum.inl r.lhs::b := by
    simp only [du,labels,List.map_append,List.map_cons]
    rw [ha,hb]
  have hdu : valid du := by
    apply (valid_append _ _).mpr
    refine ⟨hda,?_⟩
    intro d hd t ht
    rcases List.mem_cons.mp hd with hd|hd
    · subst d; simp at ht
    · exact hdb d hd t ht
  refine ⟨du,hlabels,hdu,?_,⟨da,db,dm,payload dm,rfl,rfl,hm,rfl,hdm,?_⟩⟩
  · simp [du,payload,List.flatMap_append]
  · rwa [hlabels]

theorem source_run_backward_lift {m : List (Rule N T)} {u v : Word N T} (h : Run allCheck m u v)
    (dv : DWord N T) (hv : labels dv=v) (hvalid : valid dv) :
    ∃ du : DWord N T,labels du=u ∧ valid du ∧ payload du=payload dv ∧ DRun m du dv := by
  induction h generalizing dv with
  | nil u => exact ⟨dv,hv,hvalid,rfl,DRun.nil _⟩
  | cons hs ht ih =>
    obtain ⟨dw,hw,hvw,hpayload,hrest⟩ := ih dv hv hvalid
    obtain ⟨du,hu,hdu,hp,hstep⟩ := source_step_backward_lift _ _ _ hs dw hw hvw
    exact ⟨du,hu,hdu,hp.trans hpayload,DRun.cons hstep hrest⟩

def targetDecor (w : List T) : DWord N T := w.map (fun t=>(Sum.inr t,[t]))

theorem targetDecor_labels (w : List T) : labels (targetDecor (N:=N) w)=w.map Sum.inr := by
  simp [labels,targetDecor,List.map_map,Function.comp_def]

theorem targetDecor_payload (w : List T) : payload (targetDecor (N:=N) w)=w := by
  induction w with
  | nil => rfl
  | cons a w ih => simpa [targetDecor,payload] using ih

theorem targetDecor_valid (w : List T) : valid (targetDecor (N:=N) w) := by
  intro d hd t ht
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hd
  simp at ht
  subst t
  rfl

theorem source_literal_target_decorated (S : N) (m : List (Rule N T)) (w : List T) :
    Run allCheck m [Sum.inl S] (w.map Sum.inr) ↔
      DRun m [(Sum.inl S,w)] (targetDecor w) := by
  constructor
  · intro h
    obtain ⟨du,hu,_,hp,hr⟩ := source_run_backward_lift h (targetDecor w) (targetDecor_labels w) (targetDecor_valid w)
    obtain ⟨d,dr,rfl,hd,hdr⟩ := List.map_eq_cons_iff.mp hu
    have he := List.map_eq_nil_iff.mp hdr
    subst dr
    rw [targetDecor_payload] at hp
    have hw : d.2=w := by simpa [payload] using hp
    have hD : d=(Sum.inl S,w) := Prod.ext hd hw
    simpa [hD] using hr
  · intro h
    have hh := (source_decorated_run h).1
    rw [targetDecor_labels] at hh
    exact hh

end MatrixGrammar

#print axioms MatrixGrammar.labels_append
#print axioms MatrixGrammar.payload_append
#print axioms MatrixGrammar.valid_append
#print axioms MatrixGrammar.source_decorated_step
#print axioms MatrixGrammar.source_decorated_run
#print axioms MatrixGrammar.source_step_backward_lift
#print axioms MatrixGrammar.source_run_backward_lift
#print axioms MatrixGrammar.targetDecor_labels
#print axioms MatrixGrammar.targetDecor_payload
#print axioms MatrixGrammar.targetDecor_valid
#print axioms MatrixGrammar.source_literal_target_decorated
