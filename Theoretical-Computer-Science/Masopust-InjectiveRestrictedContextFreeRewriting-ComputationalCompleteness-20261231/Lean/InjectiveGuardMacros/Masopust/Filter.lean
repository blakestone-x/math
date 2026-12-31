import Masopust.Dispatch
namespace Masopust
set_option linter.unusedSectionVars false
variable {Q T : Type}
variable (keep : Sym Q T→Bool)
def filtered (u : List (Sym Q T)) := u.filter keep
def dropped (u : List (Sym Q T)) := u.filter (fun a=>!(keep a))

def compatible (P : Nonterminal Q→List (Sym Q T)→Prop) : Prop :=
  ∀ a rhs,P a rhs→keep (Sum.inl a)=true ∧ (∀ x∈rhs,keep x=true) ∧ keep (Sum.inl (guard a).2)=true

theorem guard_filter_iff (a : Nonterminal Q) (u : List (Sym Q T)) (h : keep (Sum.inl (guard a).2)=true) :
    guardAllows a (filtered keep u) ↔ guardAllows a u := by
  unfold guardAllows filtered
  simp only [List.mem_filter,h,and_true]
  
theorem source_filter_rewrite (P : Nonterminal Q→List (Sym Q T)→Prop) (hc : compatible keep P)
    {u v : List (Sym Q T)} (h : Rewrite P u v) :
    Rewrite P (filtered keep u) (filtered keep v) ∧ dropped keep v=dropped keep u := by
  obtain ⟨a,rhs,l,r,hp,rfl,rfl,hg⟩ := h
  obtain ⟨ha,hrhs,ht⟩ := hc a rhs hp
  have hf : rhs.filter keep=rhs := List.filter_eq_self.mpr hrhs
  have hd : rhs.filter (fun a=>!(keep a))=[] := List.filter_eq_nil_iff.mpr (fun x hx=>by simp [hrhs x hx])
  refine ⟨⟨a,rhs,filtered keep l,filtered keep r,hp,?_,?_,(guard_filter_iff keep _ _ ht).mpr hg⟩,?_⟩
  · simp [filtered,List.filter_append,ha]
  · simp [filtered,List.filter_append,hf]
  · simp [dropped,List.filter_append,hd,ha]

theorem split_filter (u l r : List (Sym Q T)) (a : Sym Q T) (h : filtered keep u=l++a::r) :
    ∃ l' r',u=l'++a::r' ∧ filtered keep l'=l ∧ filtered keep r'=r := by
  induction u generalizing l r with
  | nil => simp [filtered] at h
  | cons b u ih =>
    cases hb : keep b with
    | false =>
      have h' : filtered keep u=l++a::r := by simpa [filtered,hb] using h
      obtain ⟨l',r',hu,hl,hr⟩ := ih _ _ h'
      exact ⟨b::l',r',by rw [hu];rfl,by simpa [filtered,hb] using hl,hr⟩
    | true =>
      have h' : b::filtered keep u=l++a::r := by simpa [filtered,hb] using h
      cases l with
      | nil =>
        obtain ⟨he1,he2⟩ := List.cons.inj h'
        subst b
        exact ⟨[],u,rfl,rfl,he2⟩
      | cons x l =>
        obtain ⟨he1,he2⟩ := List.cons.inj h'
        subst x
        obtain ⟨l',r',hu,hl,hr⟩ := ih _ _ he2
        exact ⟨b::l',r',by rw [hu];rfl,by simp [filtered,hb,show l'.filter keep=l from hl],hr⟩

theorem source_filter_rewrite_lift (P : Nonterminal Q→List (Sym Q T)→Prop) (hc : compatible keep P)
    (u w : List (Sym Q T)) (h : Rewrite P (filtered keep u) w) :
    ∃ v,Rewrite P u v ∧ filtered keep v=w ∧ dropped keep v=dropped keep u := by
  obtain ⟨a,rhs,l,r,hp,hu,rfl,hg⟩ := h
  obtain ⟨ha,hrhs,ht⟩ := hc a rhs hp
  obtain ⟨l',r',rfl,hl,hr⟩ := split_filter keep u l r (Sum.inl a) hu
  let v := l'++rhs++r'
  have hs : Rewrite P (l'++Sum.inl a::r') v :=
    ⟨a,rhs,l',r',hp,rfl,rfl,(guard_filter_iff keep _ _ ht).mp hg⟩
  have hf : rhs.filter keep=rhs := List.filter_eq_self.mpr hrhs
  refine ⟨v,hs,?_,(source_filter_rewrite keep P hc hs).2⟩
  simp [v,filtered,List.filter_append,hf,show l'.filter keep=l from hl,show r'.filter keep=r from hr]

theorem source_filter_reach (P : Nonterminal Q→List (Sym Q T)→Prop) (hc : compatible keep P)
    {u v : List (Sym Q T)} (h : Reach (Rewrite P) u v) :
    Reach (Rewrite P) (filtered keep u) (filtered keep v) ∧ dropped keep v=dropped keep u := by
  induction h with
  | refl => exact ⟨Reach.refl _,rfl⟩
  | tail hr hs ih =>
    obtain ⟨h1,h2⟩ := source_filter_rewrite keep P hc hs
    exact ⟨Reach.tail ih.1 h1,h2.trans ih.2⟩

theorem source_filter_reach_lift (P : Nonterminal Q→List (Sym Q T)→Prop) (hc : compatible keep P)
    (u w : List (Sym Q T)) (h : Reach (Rewrite P) (filtered keep u) w) :
    ∃ v,Reach (Rewrite P) u v ∧ filtered keep v=w ∧ dropped keep v=dropped keep u := by
  induction h with
  | refl => exact ⟨u,Reach.refl _,rfl,rfl⟩
  | tail hr hs ih =>
    obtain ⟨v,hv,hf,hd⟩ := ih
    rw [←hf] at hs
    obtain ⟨v',hv',hf',hd'⟩ := source_filter_rewrite_lift keep P hc v _ hs
    exact ⟨v',Reach.tail hv hv',hf',hd'.trans hd⟩

def reserveKeep : Sym Q T→Bool
  | .inr _ => false
  | .inl (.inl (.M _ _)) => false
  | _ => true

def dispatchKeep : Sym Q T→Bool
  | .inr _ => false
  | .inl (.inl (.C _)) => false
  | _ => true

theorem source_reserve_compatible (c : Counter) :
    compatible (Q:=Q) (T:=T) reserveKeep (reserveProduction c) := by
  rintro a rhs ⟨x,xs,hx,rfl,rfl⟩
  cases hx <;> simp [reserveKeep,localCore,liftLocalSym,guard]

theorem source_dispatch_compatible (c : Counter) :
    compatible (Q:=Q) (T:=T) dispatchKeep (DispatchProduction c) := by
  intro a rhs h
  cases h <;> simp [dispatchKeep,guard]

theorem source_padded_signed_decrement_sound (c : Counter) (s t : List Token) (u v : List (Sym Q T))
    (hclean : clean s)
    (hu : filtered reserveKeep u=(encodeLocal (.P,s)).map (liftLocalSym c))
    (hv : filtered reserveKeep v=(encodeLocal (.H,t)).map (liftLocalSym c))
    (h : Reach (Rewrite (reserveProduction c)) u v) :
    clean t ∧ cnt t .C+1=cnt s .C ∧ cnt t .other=cnt s .other ∧ dropped reserveKeep v=dropped reserveKeep u := by
  obtain ⟨hr,hd⟩ := source_filter_reach reserveKeep _ (source_reserve_compatible c) h
  rw [hu,hv] at hr
  obtain ⟨h1,h2,h3⟩ := source_signed_decrement_sound c s t hclean hr
  exact ⟨h1,h2,h3,hd⟩

theorem source_padded_dispatch_sound (c : Counter) (q w : Q) (u v : List (Sym Q T))
    (hu : filtered dispatchKeep u=[letter (.H c),letter (.M c q)])
    (hv : filtered dispatchKeep v=[letter (.Qstate w)])
    (h : Reach (Rewrite (DispatchProduction c)) u v) :
    w=q ∧ dropped dispatchKeep v=dropped dispatchKeep u := by
  obtain ⟨hr,hd⟩ := source_filter_reach dispatchKeep _ (source_dispatch_compatible c) h
  rw [hu,hv] at hr
  exact ⟨source_dispatch_sound c q w hr,hd⟩

end Masopust

#print axioms Masopust.guard_filter_iff
#print axioms Masopust.source_filter_rewrite
#print axioms Masopust.split_filter
#print axioms Masopust.source_filter_rewrite_lift
#print axioms Masopust.source_filter_reach
#print axioms Masopust.source_filter_reach_lift
#print axioms Masopust.source_reserve_compatible
#print axioms Masopust.source_dispatch_compatible
#print axioms Masopust.source_padded_signed_decrement_sound
#print axioms Masopust.source_padded_dispatch_sound
