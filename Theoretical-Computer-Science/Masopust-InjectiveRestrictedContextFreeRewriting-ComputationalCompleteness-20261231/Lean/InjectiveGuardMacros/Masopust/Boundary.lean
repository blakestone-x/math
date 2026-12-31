import Masopust.IsolatedReach
namespace Masopust
set_option linter.unusedSectionVars false
variable {Q T : Type}

def boundaryWord (q : Q) (out : List T) (cs : List Counter) : List (Sym Q T) :=
  out.map Sum.inr++letter (.Qstate q)::cs.map (fun c=>letter (.C c))

theorem boundary_filter (q : Q) (out : List T) (cs : List Counter) :
    filtered dispatchKeep (boundaryWord q out cs)=[letter (.Qstate q)] := by
  unfold filtered boundaryWord
  simp only [List.filter_append,List.filter_cons,dispatchKeep,if_true]
  have h1 : (out.map (Sum.inr : T→Sym Q T)).filter dispatchKeep=[] := by
    apply List.filter_eq_nil_iff.mpr
    rintro _ h
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp h
    simp [dispatchKeep]
  have h2 : (cs.map (fun c=>letter (Q:=Q) (T:=T) (.C c))).filter dispatchKeep=[] := by
    apply List.filter_eq_nil_iff.mpr
    rintro _ h
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp h
    simp [dispatchKeep]
  rw [h1,h2]
  rfl

theorem boundary_active_mem (q : Q) (out : List T) (cs : List Counter) (a : Core Q)
    (hm : letter a∈boundaryWord q out cs) :
    a=.Qstate q ∨ ∃ c∈cs,a=.C c := by
  unfold boundaryWord at hm
  rcases List.mem_append.mp hm with hm|hm
  · obtain ⟨x,hx,he⟩ := List.mem_map.mp hm
    cases he
  · rcases List.mem_cons.mp hm with he|he
    · exact Or.inl (Sum.inl.inj (Sum.inl.inj he))
    · obtain ⟨c,hc,he⟩ := List.mem_map.mp he
      exact Or.inr ⟨c,hc,(Sum.inl.inj (Sum.inl.inj he)).symm⟩

theorem source_boundary_ordinary (M : Instr Q T→Prop) (halt : Q) (q : Q) (out : List T) (cs : List Counter)
    (v : List (Sym Q T)) (h : Rewrite (FullProduction M halt) (boundaryWord q out cs) v) :
    Rewrite (OrdinaryProduction M halt) (boundaryWord q out cs) v := by
  obtain ⟨a,rhs,l,r,hP,hu,hv,hg⟩ := h
  have hm : Sum.inl a∈boundaryWord q out cs := by rw [hu]; simp
  rcases hP with hP|⟨d,hP⟩|⟨d,hP⟩|⟨d,hP⟩
  · exact ⟨a,rhs,l,r,hP,hu,hv,hg⟩
  · obtain ⟨x,xs,hx,rfl,rfl⟩ := hP
    cases hx
    · have hp : letter (.P d)∈boundaryWord q out cs := by simpa [guardAllows,guard,localCore] using hg
      have he := boundary_active_mem q out cs _ hp
      simp at he
    all_goals
      have he := boundary_active_mem q out cs _ hm
      simp [localCore] at he
  · cases hP <;> have he := boundary_active_mem q out cs _ hm <;> simp at he
  · cases hP
    have he := boundary_active_mem q out cs _ hm
    simp at he

theorem unique_split {α : Type*} (a : α) (pre post l r : List α)
    (hpre : a∉pre) (hpost : a∉post) (h : pre++a::post=l++a::r) :
    l=pre ∧ r=post := by
  rcases List.append_eq_append_iff.mp h with ⟨as,hl,hp⟩|⟨bs,hpre',hr⟩
  · cases as with
    | nil => simp at hl hp; exact ⟨hl,hp.symm⟩
    | cons x xs =>
      obtain ⟨he,hs⟩ := List.cons.inj hp
      subst x
      exact False.elim (hpost (by rw [hs]; simp))
  · cases bs with
    | nil => simp at hpre' hr; exact ⟨hpre'.symm,hr⟩
    | cons x xs =>
      obtain ⟨he,hs⟩ := List.cons.inj hr
      subst x
      exact False.elim (hpre (by rw [hpre']; simp))

theorem source_boundary_rule_exact (M : Instr Q T→Prop) (halt : Q) (q : Q) (out : List T)
    (cs : List Counter) (v : List (Sym Q T))
    (h : Rewrite (FullProduction M halt) (boundaryWord q out cs) v) :
    (∃ q',M (.jump q q') ∧ v=boundaryWord q' out cs) ∨
    (∃ a q',M (.emit q a q') ∧ v=boundaryWord q' (out++[a]) cs) ∨
    (∃ c q',M (.inc q c q') ∧ v=boundaryWord q' out (c::cs)) ∨
    (∃ c q',M (.dec q c q') ∧ v=out.map Sum.inr++letter (.P c)::letter (.M c q')::cs.map (fun d=>letter (.C d))) ∨
    (∃ c q',M (.zero q c q') ∧ v=out.map Sum.inr++letter (.Z c)::letter (.M c q')::cs.map (fun d=>letter (.C d))) ∨
    (q=halt ∧ v=out.map Sum.inr++cs.map (fun d=>letter (.C d))) := by
  obtain ⟨a,rhs,l,r,hP,hu,rfl,hg⟩ := source_boundary_ordinary M halt q out cs v h
  have hm : Sum.inl a∈boundaryWord q out cs := by rw [hu]; simp
  have hq : a=active (.Qstate q) := by
    cases hP <;> have he := boundary_active_mem q out cs _ hm <;> simp at he <;> simp [he]
  subst a
  have hpre : letter (T:=T) (.Qstate q)∉out.map Sum.inr := by simp
  have hpost : letter (T:=T) (.Qstate q)∉cs.map (fun d=>letter (.C d)) := by simp
  obtain ⟨rfl,rfl⟩ := unique_split _ _ _ _ _ hpre hpost hu
  cases hP with
  | jump qq vv hInst => exact Or.inl ⟨vv,hInst,by simp [boundaryWord,List.append_assoc]⟩
  | emit qq aa vv hInst => exact Or.inr (Or.inl ⟨aa,vv,hInst,by simp [boundaryWord,List.map_append,List.append_assoc]⟩)
  | inc qq cc vv hInst => exact Or.inr (Or.inr (Or.inl ⟨cc,vv,hInst,by simp [boundaryWord,List.append_assoc]⟩))
  | dec qq cc vv hInst => exact Or.inr (Or.inr (Or.inr (Or.inl ⟨cc,vv,hInst,by simp [List.append_assoc]⟩)))
  | zero qq cc vv hInst => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨cc,vv,hInst,by simp [List.append_assoc]⟩))))
  | stop => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl,by simp⟩))))

end Masopust

namespace Masopust
variable {Q T : Type}
set_option linter.unusedSectionVars false

theorem source_no_control_deadlock (M : Instr Q T→Prop) (halt : Q) (out : List T) (cs : List Counter)
    (v : List (Sym Q T)) :
    ¬Rewrite (FullProduction M halt)
      (out.map Sum.inr++cs.map (fun c=>letter (.C c))) v := by
  intro h
  obtain ⟨a,rhs,l,r,hP,hu,hv,hg⟩ := h
  have hm : Sum.inl a∈out.map Sum.inr++cs.map (fun c=>letter (.C c)) := by rw [hu]; simp
  have hc (x : Core Q) (h : letter x∈out.map Sum.inr++cs.map (fun c=>letter (.C c))) :
      ∃ c,x=.C c := by
    rcases List.mem_append.mp h with h|h
    · obtain ⟨a,ha,he⟩ := List.mem_map.mp h
      cases he
    · obtain ⟨c,hc,he⟩ := List.mem_map.mp h
      exact ⟨c,(Sum.inl.inj (Sum.inl.inj he)).symm⟩
  rcases hP with hP|⟨d,hP⟩|⟨d,hP⟩|⟨d,hP⟩
  · cases hP <;> have he := hc _ hm <;> simp at he
  · obtain ⟨x,xs,hx,rfl,rfl⟩ := hP
    cases hx
    · simp [guardAllows,guard,localCore] at hg
    all_goals
      have he := hc _ hm
      simp [localCore] at he
  · cases hP <;> have he := hc _ hm <;> simp at he
  · cases hP
    have he := hc _ hm
    simp at he

theorem source_halt_terminals_iff (out : List T) (cs : List Counter) :
    (∃ w : List T,out.map Sum.inr++cs.map (fun c=>letter (Q:=Q) (.C c))=w.map Sum.inr) ↔ cs=[] := by
  constructor
  · rintro ⟨w,h⟩
    cases cs with
    | nil => rfl
    | cons c cs =>
      have hm : letter (Q:=Q) (T:=T) (.C c)∈w.map Sum.inr := by rw [←h]; simp
      simp at hm
  · rintro rfl; exact ⟨out,by simp⟩

end Masopust

#print axioms Masopust.boundary_filter
#print axioms Masopust.boundary_active_mem
#print axioms Masopust.source_boundary_ordinary
#print axioms Masopust.unique_split
#print axioms Masopust.source_boundary_rule_exact
#print axioms Masopust.source_no_control_deadlock
#print axioms Masopust.source_halt_terminals_iff
