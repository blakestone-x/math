import MatrixGrammar.Decorated
import Mathlib.Data.Finset.Lattice.Basic
namespace MatrixGrammar
set_option linter.unusedSectionVars false
variable {N T : Type*}
def ntToken (d : Decor N T) : Option (N×List T) :=
  match d.1 with
  | Sum.inl x => some (x,d.2)
  | Sum.inr _ => none
def termToken (d : Decor N T) : Option T :=
  match d.1 with
  | Sum.inl _ => none
  | Sum.inr x => some x
def nts (d : DWord N T) : Multiset (N×List T) := ↑(d.filterMap ntToken)
variable [DecidableEq T]
def flags (d : DWord N T) : Finset T := (d.filterMap termToken).toFinset
abbrev Mark (N T : Type*) := Multiset (N×List T) × Finset T
def mark (d : DWord N T) : Mark N T := (nts d,flags d)

theorem nts_append (a b : DWord N T) : nts (a++b)=nts a+nts b := by
  simp [nts,List.filterMap_append,Multiset.coe_add]
theorem flags_append (a b : DWord N T) : flags (a++b)=flags a∪flags b := by
  simp [flags,List.filterMap_append,List.toFinset_append]
theorem nts_cons_nt (x : N) (s : List T) (b : DWord N T) :
    nts ((Sum.inl x,s)::b)={ (x,s) }+nts b := by
  simp [nts,ntToken,Multiset.singleton_add]
theorem flags_cons_nt (x : N) (s : List T) (b : DWord N T) :
    flags ((Sum.inl x,s)::b)=flags b := by simp [flags,termToken]
theorem nts_cons_term (x : T) (s : List T) (b : DWord N T) :
    nts ((Sum.inr x,s)::b)=nts b := by simp [nts,ntToken]
theorem flags_cons_term (x : T) (s : List T) (b : DWord N T) :
    flags ((Sum.inr x,s)::b)=insert x (flags b) := by simp [flags,termToken]

theorem nt_occurrence (d : DWord N T) (x : N) (s : List T) :
    (x,s)∈nts d ↔ (Sum.inl x,s)∈d := by
  unfold nts
  rw [Multiset.mem_coe,List.mem_filterMap]
  constructor
  · rintro ⟨a,ha,he⟩
    rcases a with ⟨a,b⟩
    cases a with
    | inl y => simp [ntToken] at he; obtain ⟨rfl,rfl⟩ := he; exact ha
    | inr y => simp [ntToken] at he
  · intro h; exact ⟨_,h,rfl⟩

theorem term_occurrence (d : DWord N T) (x : T) :
    x∈flags d ↔ Sum.inr x∈labels d := by
  unfold flags labels
  rw [List.mem_toFinset,List.mem_filterMap,List.mem_map]
  constructor
  · rintro ⟨a,ha,he⟩
    rcases a with ⟨a,b⟩
    cases a with
    | inl y => simp [termToken] at he
    | inr y => simp [termToken] at he; subst y; exact ⟨_,ha,rfl⟩
  · rintro ⟨a,ha,he⟩
    exact ⟨a,ha,by simp [termToken,he]⟩

theorem nt_label_occurrence (d : DWord N T) (x : N) :
    Sum.inl x∈labels d ↔ ∃ s,(x,s)∈nts d := by
  unfold labels
  rw [List.mem_map]
  constructor
  · rintro ⟨⟨a,s⟩,ha,h⟩
    change a=Sum.inl x at h
    subst a
    exact ⟨s,(nt_occurrence _ _ _).mpr ha⟩
  · rintro ⟨s,hs⟩
    exact ⟨_,(nt_occurrence _ _ _).mp hs,rfl⟩

def aCheck (r : Rule N T) (M : Mark N T) : Prop :=
  (∀ x,r.forbid=some (Sum.inl x)→∀ s,(x,s)∉M.1) ∧
  (∀ x,r.forbid=some (Sum.inr x)→x∉M.2)

theorem source_check_marking (r : Rule N T) (d : DWord N T) :
    aCheck r (mark d) ↔ allCheck r (labels d) := by
  constructor
  · rintro ⟨hn,ht⟩ x hx
    cases x with
    | inl x => rw [nt_label_occurrence]; rintro ⟨s,hs⟩; exact hn x hx s hs
    | inr x => exact fun h=>ht x hx ((term_occurrence d x).mpr h)
  · intro h
    refine ⟨?_,?_⟩
    · intro x hx s hs; exact h _ hx ((nt_label_occurrence d x).mpr ⟨s,hs⟩)
    · intro x hx hs; exact h _ hx ((term_occurrence d x).mp hs)

def aStep (r : Rule N T) (M M' : Mark N T) : Prop :=
  ∃ s : List T,∃ rest : Multiset (N×List T),∃ m : DWord N T,
    M.1={(r.lhs,s)}+rest ∧ M'.1=rest+nts m ∧ M'.2=M.2∪flags m ∧
    labels m=r.rhs ∧ payload m=s ∧ valid m ∧ aCheck r M

inductive ARun : List (Rule N T)→Mark N T→Mark N T→Prop
  | nil (M) : ARun [] M M
  | cons {r rs M M' M''} : aStep r M M'→ARun rs M' M''→ARun (r::rs) M M''

theorem source_decorated_to_abstract_step (r : Rule N T) (u v : DWord N T)
    (h : dStep r u v) : aStep r (mark u) (mark v) := by
  obtain ⟨a,b,m,s,rfl,rfl,hm,hs,hvalid,hcheck⟩ := h
  refine ⟨s,nts a+nts b,m,?_,?_,?_,hm,hs,hvalid,(source_check_marking _ _).mpr hcheck⟩
  · change nts _=_
    simp only [nts_append,nts_cons_nt]
    ac_rfl
  · change nts _=_
    simp only [nts_append]
    ac_rfl
  · change flags _=flags _∪_
    simp only [flags_append,flags_cons_nt]
    ac_rfl

theorem source_abstract_step_lift (r : Rule N T) (u : DWord N T) (M' : Mark N T)
    (h : aStep r (mark u) M') :
    ∃ v : DWord N T,dStep r u v ∧ mark v=M' := by
  obtain ⟨s,rest,m,hnt,hnt',hflag,hm,hs,hvalid,hcheck⟩ := h
  have hmemb : (r.lhs,s)∈nts u := by
    change nts u=_ at hnt
    rw [hnt]
    simp
  obtain ⟨a,b,rfl⟩ := List.mem_iff_append.mp ((nt_occurrence u r.lhs s).mp hmemb)
  have hrest : rest=nts a+nts b := by
    change nts _=_ at hnt
    simp only [nts_append,nts_cons_nt] at hnt
    have he : {(r.lhs,s)}+(nts a+nts b)={(r.lhs,s)}+rest := by
      calc
        _ = nts a+({(r.lhs,s)}+nts b) := by ac_rfl
        _ = _ := hnt
    exact (add_left_cancel he).symm
  refine ⟨a++m++b,⟨a,b,m,s,rfl,rfl,hm,hs,hvalid,(source_check_marking _ _).mp hcheck⟩,?_⟩
  apply Prod.ext
  · change nts _=M'.1
    rw [hnt',hrest]
    simp only [nts_append]
    ac_rfl
  · change flags _=M'.2
    rw [hflag]
    change flags _=flags _∪flags m
    simp only [flags_append,flags_cons_nt]
    ac_rfl

theorem source_decorated_to_abstract_run {m : List (Rule N T)} {u v : DWord N T}
    (h : DRun m u v) : ARun m (mark u) (mark v) := by
  induction h with
  | nil u => exact ARun.nil _
  | cons hs ht ih => exact ARun.cons (source_decorated_to_abstract_step _ _ _ hs) ih

theorem source_abstract_run_lift {m : List (Rule N T)} {M M' : Mark N T}
    (h : ARun m M M') (u : DWord N T) (hu : mark u=M) :
    ∃ v,DRun m u v ∧ mark v=M' := by
  induction h generalizing u with
  | nil M => exact ⟨u,DRun.nil _,hu⟩
  | cons hs ht ih =>
    rw [←hu] at hs
    obtain ⟨v,hv,hm⟩ := source_abstract_step_lift _ _ _ hs
    obtain ⟨w,hw,hwM⟩ := ih v hm
    exact ⟨w,DRun.cons hv hw,hwM⟩

theorem no_nt_labels (u : DWord N T) (hu : nts u=0) (hv : valid u) :
    labels u=(payload u).map Sum.inr := by
  induction u with
  | nil => rfl
  | cons d u ih =>
    rcases d with ⟨x,s⟩
    cases x with
    | inl x =>
      have hh : (x,s)∈nts ((Sum.inl x,s)::u) := (nt_occurrence _ _ _).mpr (List.mem_cons_self)
      rw [hu] at hh
      simp at hh
    | inr x =>
      have hs := hv (Sum.inr x,s) List.mem_cons_self x rfl
      have htail : valid u := fun d hd=>hv d (List.mem_cons_of_mem _ hd)
      rw [nts_cons_term] at hu
      have hi := ih hu htail
      change s=[x] at hs
      subst s
      change Sum.inr x::labels u=Sum.inr x::(payload u).map Sum.inr
      rw [hi]

theorem targetDecor_nts (w : List T) : nts (targetDecor (N:=N) w)=0 := by
  induction w with
  | nil => rfl
  | cons a w ih => exact (nts_cons_term a [a] (targetDecor w)).trans ih

theorem source_target_marking_exact (S : N) (m : List (Rule N T)) (w : List T) :
    Run allCheck m [Sum.inl S] (w.map Sum.inr) ↔
    ARun m (mark [(Sum.inl S,w)]) (mark (targetDecor w)) := by
  constructor
  · intro h; exact source_decorated_to_abstract_run ((source_literal_target_decorated S m w).mp h)
  · intro h
    obtain ⟨v,hv,hM⟩ := source_abstract_run_lift h _ rfl
    obtain ⟨hr,hp,hvalid⟩ := source_decorated_run hv
    have hN : nts v=0 := by
      have hh := congrArg Prod.fst hM
      exact hh.trans (targetDecor_nts w)
    have hV : valid v := hvalid (by intro d hd t ht; simp at hd; subst d; simp at ht)
    rw [no_nt_labels _ hN hV] at hr
    have hP : payload v=w := by simpa [payload] using hp
    rw [hP] at hr
    exact hr

end MatrixGrammar

#print axioms MatrixGrammar.nts_append
#print axioms MatrixGrammar.flags_append
#print axioms MatrixGrammar.nts_cons_nt
#print axioms MatrixGrammar.flags_cons_nt
#print axioms MatrixGrammar.nts_cons_term
#print axioms MatrixGrammar.flags_cons_term
#print axioms MatrixGrammar.nt_occurrence
#print axioms MatrixGrammar.term_occurrence
#print axioms MatrixGrammar.nt_label_occurrence
#print axioms MatrixGrammar.source_check_marking
#print axioms MatrixGrammar.source_decorated_to_abstract_step
#print axioms MatrixGrammar.source_abstract_step_lift
#print axioms MatrixGrammar.source_decorated_to_abstract_run
#print axioms MatrixGrammar.source_abstract_run_lift
#print axioms MatrixGrammar.no_nt_labels
#print axioms MatrixGrammar.targetDecor_nts
#print axioms MatrixGrammar.source_target_marking_exact
