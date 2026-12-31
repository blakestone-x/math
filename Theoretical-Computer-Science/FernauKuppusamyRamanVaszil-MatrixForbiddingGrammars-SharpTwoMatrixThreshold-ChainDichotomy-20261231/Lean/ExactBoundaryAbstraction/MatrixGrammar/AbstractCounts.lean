import MatrixGrammar.Finite
namespace MatrixGrammar
set_option linter.unusedSectionVars false
variable {N T : Type*} [DecidableEq N] [DecidableEq T]
local instance : BEq (Sym N T) := instBEqOfDecidableEq
local instance : LawfulBEq (Sym N T) := by infer_instance

theorem countName_single (x y : N) (s : List T) :
    countName ({(y,s)} : Multiset (N×List T)) x=if y=x then 1 else 0 := by
  change Multiset.countP (fun a : N×List T=>a.1=x) ((y,s)::ₘ0)=_
  rw [Multiset.countP_cons]
  simp

theorem source_countName_labels (d : DWord N T) (x : N) :
    (countName (nts d) x : ℤ)=ntCount (labels d) x := by
  induction d with
  | nil => rfl
  | cons a d ih =>
    rcases a with ⟨a,s⟩
    cases a with
    | inl y =>
      rw [nts_cons_nt,countName_add,countName_single,Int.natCast_add,ih]
      by_cases h : y=x <;> simp [h,ntCount,labels]; ring
    | inr y =>
      rw [nts_cons_term,ih]
      simp [ntCount,labels]

def aTermStep (r : Rule N T) (M M' : Mark N T) : Prop :=
  ∃ s : List T,∃ rest : Multiset (N×List T),∃ m : DWord N T,
    M.1={(r.lhs,s)}+rest ∧ M'.1=rest+nts m ∧ M'.2=M.2∪flags m ∧
    labels m=r.rhs ∧ payload m=s ∧ valid m ∧
    (∀ x,r.forbid=some (Sum.inr x)→x∉M.2)

theorem countName_zero (m : Multiset (N×List T)) (x : N) :
    countName m x=0 ↔ ∀ s,(x,s)∉m := by
  unfold countName
  rw [Multiset.countP_eq_zero]
  constructor
  · intro h s hs; exact h _ hs rfl
  · intro h a ha he; rcases a with ⟨y,s⟩; change y=x at he; subst y; exact h s ha

theorem source_aStep_profile (r : Rule N T) (M M' : Mark N T) :
    aStep r M M' ↔ aTermStep r M M' ∧ (∀ p∈headReq r,(countName M.1 p.1 : ℤ)=p.2) := by
  have hh : aCheck r M ↔ (∀ x,r.forbid=some (Sum.inr x)→x∉M.2) ∧
      ∀ p∈headReq r,(countName M.1 p.1 : ℤ)=p.2 := by
    cases he : r.forbid with
    | none => simp [aCheck,headReq,he]
    | some x =>
      cases x with
      | inl x => simp [aCheck,headReq,he,countName_zero]
      | inr x => simp [aCheck,headReq,he]
  constructor
  · rintro ⟨s,rest,m,h1,h2,h3,h4,h5,h6,h7⟩
    obtain ⟨hterm,hnt⟩ := hh.mp h7
    exact ⟨⟨s,rest,m,h1,h2,h3,h4,h5,h6,hterm⟩,hnt⟩
  · rintro ⟨⟨s,rest,m,h1,h2,h3,h4,h5,h6,hterm⟩,hnt⟩
    exact ⟨s,rest,m,h1,h2,h3,h4,h5,h6,hh.mpr ⟨hterm,hnt⟩⟩

theorem source_aTerm_count (r : Rule N T) (M M' : Mark N T) (h : aTermStep r M M')
    (x : N) : (countName M'.1 x : ℤ)=(countName M.1 x : ℤ)+delta r x := by
  obtain ⟨s,rest,m,h1,h2,_,hm,_,_,_⟩ := h
  rw [h1,h2,countName_add,countName_add,countName_single,Int.natCast_add,Int.natCast_add,source_countName_labels,hm]
  unfold delta
  by_cases hx : r.lhs=x <;> simp [hx]; ring

inductive ATermRun : List (Rule N T)→Mark N T→Mark N T→Prop
  | nil (M) : ATermRun [] M M
  | cons {r rs M M' M''} : aTermStep r M M'→ATermRun rs M' M''→ATermRun (r::rs) M M''

def aSatisfies (m : List (Rule N T)) (M : Mark N T) : Prop :=
  ∀ p∈requirements m,(countName M.1 p.1 : ℤ)=p.2

theorem source_abstract_profile_cons (r : Rule N T) (rs : List (Rule N T))
    (M M' : Mark N T) (h : aTermStep r M M') :
    aSatisfies (r::rs) M ↔ (∀ p∈headReq r,(countName M.1 p.1 : ℤ)=p.2) ∧ aSatisfies rs M' := by
  unfold aSatisfies
  rw [requirements]
  simp only [List.mem_append,List.mem_map]
  constructor
  · intro hp
    refine ⟨fun p hh=>hp p (Or.inl hh),?_⟩
    intro p hp'
    have he := hp (p.1,p.2-delta r p.1) (Or.inr ⟨p,hp',rfl⟩)
    rw [source_aTerm_count _ _ _ h]
    change (countName M.1 p.1 : ℤ)=p.2-delta r p.1 at he
    omega
  · rintro ⟨hh,ht⟩ p (hp|hp)
    · exact hh p hp
    · obtain ⟨q,hq,rfl⟩ := hp
      have he := ht q hq
      rw [source_aTerm_count _ _ _ h] at he
      change (countName M.1 q.1 : ℤ)=q.2-delta r q.1
      omega

theorem source_abstract_matrix_counts (m : List (Rule N T)) (M M' : Mark N T) :
    ARun m M M' ↔ ATermRun m M M' ∧ aSatisfies m M := by
  induction m generalizing M M' with
  | nil =>
    constructor
    · intro h; cases h; exact ⟨ATermRun.nil _,by simp [aSatisfies,requirements]⟩
    · rintro ⟨h,_⟩; cases h; exact ARun.nil _
  | cons r rs ih =>
    constructor
    · intro h
      cases h with
      | cons hs ht =>
        obtain ⟨hterm,hh⟩ := (source_aStep_profile r _ _).mp hs
        obtain ⟨hrest,hreq⟩ := (ih _ _).mp ht
        exact ⟨ATermRun.cons hterm hrest,(source_abstract_profile_cons r rs _ _ hterm).mpr ⟨hh,hreq⟩⟩
    · rintro ⟨h,hreq⟩
      cases h with
      | cons hs ht =>
        obtain ⟨hh,hr⟩ := (source_abstract_profile_cons r rs _ _ hs).mp hreq
        exact ARun.cons ((source_aStep_profile r _ _).mpr ⟨hs,hh⟩) ((ih _ _).mpr ⟨ht,hr⟩)

end MatrixGrammar

#print axioms MatrixGrammar.countName_single
#print axioms MatrixGrammar.source_countName_labels
#print axioms MatrixGrammar.countName_zero
#print axioms MatrixGrammar.source_aStep_profile
#print axioms MatrixGrammar.source_aTerm_count
#print axioms MatrixGrammar.source_abstract_profile_cons
#print axioms MatrixGrammar.source_abstract_matrix_counts
