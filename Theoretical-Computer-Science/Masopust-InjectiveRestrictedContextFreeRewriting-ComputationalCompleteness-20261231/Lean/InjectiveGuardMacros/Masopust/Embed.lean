import Masopust.Literal
namespace Masopust
set_option linter.unusedSectionVars false
variable {Q T : Type}

def localCore (c : Counter) : LocalSym→Core Q
  | .inl .P => .P c
  | .inl .R => .R c
  | .inl .S => .S c
  | .inl .K => .K c
  | .inl .L => .L c
  | .inl .H => .H c
  | .inr .C => .C c
  | .inr .A => .A c
  | .inr .B => .B c
  | .inr .D => .D c
  | .inr .other => .C (!c)

def liftLocalSym (c : Counter) (a : LocalSym) : Sym Q T := Sum.inl (active (localCore c a))

theorem localCore_injective (c : Counter) : Function.Injective (localCore (Q:=Q) c) := by
  intro a b h
  cases c <;> cases a <;> cases b <;> rename_i a b <;> cases a <;> cases b <;> simp_all [localCore]

theorem liftLocalSym_injective (c : Counter) : Function.Injective (liftLocalSym (Q:=Q) (T:=T) c) := by
  intro a b h
  exact localCore_injective c (Sum.inl.inj (Sum.inl.inj h))

def reserveProduction (c : Counter) (a : Nonterminal Q) (rhs : List (Sym Q T)) : Prop :=
  ∃ x xs,LocalRule x xs ∧ a=active (localCore c x) ∧ rhs=xs.map (liftLocalSym c)

theorem source_reserve_rhs_bound (c : Counter) (a : Nonterminal Q) (rhs : List (Sym Q T))
    (h : reserveProduction c a rhs) : rhs.length≤1 := by
  obtain ⟨x,xs,hx,_,rfl⟩ := h
  cases hx <;> simp

theorem source_guard_local_exact (c : Counter) (x : LocalSym) (xs : List LocalSym)
    (hr : LocalRule x xs) (w : List LocalSym) :
    guardAllows (T:=T) (active (localCore (Q:=Q) c x)) (w.map (liftLocalSym c)) ↔ localAllows x w := by
  have hmem (y : LocalSym) : liftLocalSym (Q:=Q) (T:=T) c y∈w.map (liftLocalSym c) ↔ y∈w := by
    rw [List.mem_map]
    constructor
    · rintro ⟨a,ha,he⟩; have h := liftLocalSym_injective c he; subst a; exact ha
    · intro h; exact ⟨y,h,rfl⟩
  cases hr <;> simp only [guardAllows,localCore,guard,Bool.false_eq_true,if_false,if_true,localAllows]
  · exact hmem (.inl .P)
  · exact not_congr (hmem (.inr .B))
  · exact not_congr (hmem (.inr .B))
  · constructor
    · intro _; trivial
    · intro _ hh
      obtain ⟨a,_,ha⟩ := List.mem_map.mp hh
      simp [liftLocalSym] at ha
  · exact hmem (.inr .B)
  · exact not_congr (hmem (.inr .A))
  · exact hmem (.inl .K)
  · exact hmem (.inr .D)
  · exact hmem (.inl .L)
  · exact not_congr (hmem (.inr .D))

theorem source_signed_to_literal (c : Counter) (u : List LocalSym) (v : List (Sym Q T))
    (h : Rewrite (reserveProduction c) (u.map (liftLocalSym c)) v) :
    ∃ w : List LocalSym,v=w.map (liftLocalSym c) ∧ LiteralStep u w := by
  obtain ⟨a,rhs,l,r,⟨x,xs,hx,rfl,rfl⟩,hu,rfl,hguard⟩ := h
  obtain ⟨ul,ur,rfl,hl,hr⟩ := List.map_eq_append_iff.mp hu
  obtain ⟨y,ut,rfl,hy,ht⟩ := List.map_eq_cons_iff.mp hr
  have he : y=x := liftLocalSym_injective c hy
  subst y
  refine ⟨ul++xs++ut,by simp [List.map_append,hl,ht],⟨x,xs,ul,ut,hx,rfl,rfl,?_⟩⟩
  exact (source_guard_local_exact (Q:=Q) (T:=T) c x xs hx _).mp hguard

theorem source_literal_to_signed (c : Counter) {u v : List LocalSym} (h : LiteralStep u v) :
    Rewrite (Q:=Q) (T:=T) (reserveProduction c) (u.map (liftLocalSym c)) (v.map (liftLocalSym c)) := by
  obtain ⟨x,xs,l,r,hx,rfl,rfl,hguard⟩ := h
  exact ⟨_,_,l.map (liftLocalSym c),r.map (liftLocalSym c),⟨x,xs,hx,rfl,rfl⟩,
    by simp [List.map_append,liftLocalSym],by simp [List.map_append],
    (source_guard_local_exact (Q:=Q) (T:=T) c x xs hx _).mpr hguard⟩

theorem source_signed_reach (c : Counter) (u : List LocalSym) (v : List (Sym Q T))
    (h : Reach (Rewrite (reserveProduction c)) (u.map (liftLocalSym c)) v) :
    ∃ w : List LocalSym,v=w.map (liftLocalSym c) ∧ Reach LiteralStep u w := by
  induction h with
  | refl => exact ⟨_,rfl,Reach.refl _⟩
  | tail hr hs ih =>
    obtain ⟨b,rfl,hb⟩ := ih
    obtain ⟨a,rfl,ha⟩ := source_signed_to_literal c b _ hs
    exact ⟨a,rfl,Reach.tail hb ha⟩

theorem source_literal_reach_signed (c : Counter) {u v : List LocalSym} (h : Reach LiteralStep u v) :
    Reach (Rewrite (Q:=Q) (T:=T) (reserveProduction c)) (u.map (liftLocalSym c)) (v.map (liftLocalSym c)) := by
  induction h with
  | refl => exact Reach.refl _
  | tail hr hs ih => exact Reach.tail ih (source_literal_to_signed c hs)

theorem source_signed_decrement_sound (c : Counter) (s t : List Token) (hclean : clean s)
    (h : Reach (Rewrite (Q:=Q) (T:=T) (reserveProduction c))
      ((encodeLocal (.P,s)).map (liftLocalSym c)) ((encodeLocal (.H,t)).map (liftLocalSym c))) :
    clean t ∧ cnt t .C+1=cnt s .C ∧ cnt t .other=cnt s .other := by
  obtain ⟨w,hw,hr⟩ := source_signed_reach c _ _ h
  have he := (List.map_injective_iff.mpr (liftLocalSym_injective (Q:=Q) (T:=T) c)) hw
  subst w
  exact source_literal_decrement_sound _ _ hclean hr

theorem source_signed_decrement_iff (c : Counter) (s : List Token) (hclean : clean s) :
    (∃ t,Reach (Rewrite (Q:=Q) (T:=T) (reserveProduction c))
      ((encodeLocal (.P,s)).map (liftLocalSym c)) ((encodeLocal (.H,t)).map (liftLocalSym c))) ↔ 0<cnt s .C := by
  constructor
  · rintro ⟨t,ht⟩; have h := source_signed_decrement_sound c s t hclean ht; omega
  · intro h
    obtain ⟨t,ht,_⟩ := source_decrement_complete s hclean h
    exact ⟨t,source_literal_reach_signed c (source_local_macro_reach ht)⟩

end Masopust

#print axioms Masopust.localCore_injective
#print axioms Masopust.liftLocalSym_injective
#print axioms Masopust.source_reserve_rhs_bound
#print axioms Masopust.source_guard_local_exact
#print axioms Masopust.source_signed_to_literal
#print axioms Masopust.source_literal_to_signed
#print axioms Masopust.source_signed_reach
#print axioms Masopust.source_literal_reach_signed
#print axioms Masopust.source_signed_decrement_sound
#print axioms Masopust.source_signed_decrement_iff
