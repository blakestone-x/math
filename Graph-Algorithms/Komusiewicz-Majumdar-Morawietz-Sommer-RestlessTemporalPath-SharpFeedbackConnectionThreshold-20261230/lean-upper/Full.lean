import Mathlib.Tactic

namespace RTPTwoToken
variable {A B V : Type*}

def Valid {S : Type*} (step : S→S→Prop) (s : S) (l : List S) : Prop :=
  List.IsChain step (s::l)

def Complete {S : Type*} (step : S→S→Prop) (finish : S→Prop) (s : S) (l : List S) : Prop :=
  Valid step s l ∧ ∃ z, (s::l).getLast?=some z ∧ finish z

def route {S : Type*} (pos : S→V) (s : S) (l : List S) : List V :=
  pos s::l.map pos

def Reach {S : Type*} (step : S→S→Prop) (pos : S→V) (s : S) (x : V) : Prop :=
  ∃ l : List S, Valid step s l ∧ x∈route pos s l

def Separated (p q : List V) : Prop := ∀ v∈p, v∉q

theorem sep_sym {p q : List V} (h : Separated p q) : Separated q p :=
  fun v hv hu => h v hu hv

theorem sep_cons_left {p q : List V} {x : V} :
    Separated (x::p) q ↔ x∉q ∧ Separated p q := by
  constructor
  · intro h
    exact ⟨h x (by simp),fun v hv => h v (by simp [hv])⟩
  · rintro ⟨hx,h⟩ v hv
    rcases List.mem_cons.mp hv with rfl|hv
    · exact hx
    · exact h v hv

theorem sep_cons_right {p q : List V} {x : V} :
    Separated p (x::q) ↔ x∉p ∧ Separated p q := by
  constructor
  · intro h
    have hh := sep_cons_left.mp (sep_sym h)
    exact ⟨hh.1,sep_sym hh.2⟩
  · rintro ⟨hx,h⟩
    exact sep_sym (sep_cons_left.mpr ⟨hx,sep_sym h⟩)

theorem sep_heads {p q : List V} {x y : V} (h : Separated (x::p) (y::q)) : x≠y :=
  fun he => h x (by simp) (by simp [he])

theorem valid_prepend {S : Type*} {step : S→S→Prop} {s t : S} {l : List S}
    (h : step s t) (hl : Valid step t l) : Valid step s (t::l) :=
  List.isChain_cons_cons.mpr ⟨h,hl⟩

theorem complete_prepend {S : Type*} {step : S→S→Prop} {finish : S→Prop} {s t : S} {l : List S}
    (h : step s t) (hl : Complete step finish t l) : Complete step finish s (t::l) := by
  refine ⟨valid_prepend h hl.1,?_⟩
  simpa only [List.getLast?_cons_cons] using hl.2

theorem complete_tail {S : Type*} {step : S→S→Prop} {finish : S→Prop} {s t : S} {l : List S}
    (h : Complete step finish s (t::l)) : step s t ∧ Complete step finish t l := by
  have hc := List.isChain_cons_cons.mp h.1
  exact ⟨hc.1,⟨hc.2,by simpa only [List.getLast?_cons_cons] using h.2⟩⟩

theorem complete_nil_iff {S : Type*} {step : S→S→Prop} {finish : S→Prop} {s : S} :
    Complete step finish s [] ↔ finish s := by
  simp [Complete,Valid]

theorem route_prepend {S : Type*} (pos : S→V) (s t : S) (l : List S) :
    route pos s (t::l)=pos s::route pos t l := rfl

theorem finish_not_reachable {S : Type*} {step : S→S→Prop} {finish : S→Prop}
    (pos : S→V) (habs : ∀ s, finish s → ∀ t, ¬step s t)
    {s : S} (hs : finish s) (x : V) (hx : x≠pos s) : ¬Reach step pos s x := by
  rintro ⟨l,hl,hmem⟩
  cases l with
  | nil => exact hx (by simpa [route] using hmem)
  | cons t l => exact habs s hs t (List.isChain_cons_cons.mp hl).1

def Bridge (sa : A→A→Prop) (sb : B→B→Prop) (pa : A→V) (pb : B→V)
    (a : A) (b : B) (u v : V) : Prop :=
  ∃ R : List V, ∃ t w : List V,
    R=pa a::u::t ∧ R.reverse=pb b::v::w ∧
    (∀ l, Valid sa a l → pb b∈route pa a l → R <+: route pa a l) ∧
    (∀ l, Valid sb b l → pa a∈route pb b l → R.reverse <+: route pb b l)

theorem bridge_left_guard {sa : A→A→Prop} {sb : B→B→Prop} {pa : A→V} {pb : B→V}
    {a : A} {b : B} {u v : V} (h : Bridge sa sb pa pb a b u v)
    {l : List B} (hl : Valid sb b l) (hx : pa a∈route pb b l) : u∈route pb b l := by
  obtain ⟨R,t,w,hR,_,_,hr⟩ := h
  have hm : u∈R.reverse := by simp [hR]
  exact List.IsPrefix.mem hm (hr l hl hx)

theorem bridge_right_guard {sa : A→A→Prop} {sb : B→B→Prop} {pa : A→V} {pb : B→V}
    {a : A} {b : B} {u v : V} (h : Bridge sa sb pa pb a b u v)
    {l : List A} (hl : Valid sa a l) (hx : pb b∈route pa a l) : v∈route pa a l := by
  obtain ⟨R,t,w,_,hR,hr,_⟩ := h
  have hm : v∈R := List.mem_reverse.mp (by simp [hR])
  exact List.IsPrefix.mem hm (hr l hl hx)

theorem bridge_right_first {sa : A→A→Prop} {sb : B→B→Prop} {pa : A→V} {pb : B→V}
    {a : A} {b b' : B} {u v : V} (h : Bridge sa sb pa pb a b u v)
    {l : List B} (hl : Valid sb b (b'::l)) (hx : pa a∈route pb b (b'::l)) : pb b'=v := by
  obtain ⟨R,t,w,_,hR,_,hr⟩ := h
  obtain ⟨q,hq⟩ := hr _ hl hx
  rw [hR,route_prepend] at hq
  have he := (List.cons.inj (List.cons.inj hq).2).1
  exact he.symm

theorem bridge_left_first {sa : A→A→Prop} {sb : B→B→Prop} {pa : A→V} {pb : B→V}
    {a a' : A} {b : B} {u v : V} (h : Bridge sa sb pa pb a b u v)
    {l : List A} (hl : Valid sa a (a'::l)) (hx : pb b∈route pa a (a'::l)) : pa a'=u := by
  obtain ⟨R,t,w,hR,_,hr,_⟩ := h
  obtain ⟨q,hq⟩ := hr _ hl hx
  rw [hR,route_prepend] at hq
  have he := (List.cons.inj (List.cons.inj hq).2).1
  exact he.symm

def PairComplete (sa : A→A→Prop) (sb : B→B→Prop) (fa : A→Prop) (fb : B→Prop)
    (pa : A→V) (pb : B→V) (a : A) (b : B) (l : List A) (m : List B) : Prop :=
  Complete sa fa a l ∧ Complete sb fb b m ∧ Separated (route pa a l) (route pb b m)

def LeftAllowed (sa : A→A→Prop) (sb : B→B→Prop) (pa : A→V) (pb : B→V)
    (a a' : A) (b : B) : Prop :=
  pa a≠pb b ∧ pa a'≠pb b ∧ sa a a' ∧
  (¬Reach sb pb b (pa a) ∨ ∃ u v, Bridge sa sb pa pb a b u v ∧ pa a'=u)

def RightAllowed (sa : A→A→Prop) (sb : B→B→Prop) (pa : A→V) (pb : B→V)
    (a : A) (b b' : B) : Prop :=
  pa a≠pb b ∧ pa a≠pb b' ∧ sb b b' ∧
  (¬Reach sa pa a (pb b) ∨ ∃ u v, Bridge sa sb pa pb a b u v ∧ pb b'=v)

def BothAllowed (sa : A→A→Prop) (sb : B→B→Prop) (pa : A→V) (pb : B→V)
    (a a' : A) (b b' : B) : Prop :=
  pa a≠pb b ∧ pa a'≠pb b ∧ pa a≠pb b' ∧ pa a'≠pb b' ∧ sa a a' ∧ sb b b' ∧
  ∃ u v, Bridge sa sb pa pb a b u v ∧ pa a'≠u ∧ pb b'≠v

def Permitted (sa : A→A→Prop) (sb : B→B→Prop) (pa : A→V) (pb : B→V)
    (s t : A×B) : Prop :=
  (t.2=s.2 ∧ LeftAllowed sa sb pa pb s.1 t.1 s.2) ∨
  (t.1=s.1 ∧ RightAllowed sa sb pa pb s.1 s.2 t.2) ∨
  BothAllowed sa sb pa pb s.1 t.1 s.2 t.2

theorem left_prepend_sound {sa : A→A→Prop} {sb : B→B→Prop} {fa : A→Prop} {fb : B→Prop}
    {pa : A→V} {pb : B→V} {a a' : A} {b : B} {l : List A} {m : List B}
    (h : LeftAllowed sa sb pa pb a a' b) (hc : PairComplete sa sb fa fb pa pb a' b l m) :
    PairComplete sa sb fa fb pa pb a b (a'::l) m := by
  obtain ⟨_,_,hstep,hh⟩ := h
  obtain ⟨hla,hlb,hsep⟩ := hc
  refine ⟨complete_prepend hstep hla,hlb,?_⟩
  rw [route_prepend,sep_cons_left]
  refine ⟨?_,hsep⟩
  intro hx
  rcases hh with hreach|⟨u,v,hbridge,hu⟩
  · exact hreach ⟨m,hlb.1,hx⟩
  · have hm := bridge_left_guard hbridge hlb.1 hx
    exact hsep (pa a') (by simp [route]) (hu.symm ▸ hm)

theorem right_prepend_sound {sa : A→A→Prop} {sb : B→B→Prop} {fa : A→Prop} {fb : B→Prop}
    {pa : A→V} {pb : B→V} {a : A} {b b' : B} {l : List A} {m : List B}
    (h : RightAllowed sa sb pa pb a b b') (hc : PairComplete sa sb fa fb pa pb a b' l m) :
    PairComplete sa sb fa fb pa pb a b l (b'::m) := by
  obtain ⟨_,_,hstep,hh⟩ := h
  obtain ⟨hla,hlb,hsep⟩ := hc
  refine ⟨hla,complete_prepend hstep hlb,?_⟩
  rw [route_prepend,sep_cons_right]
  refine ⟨?_,hsep⟩
  intro hx
  rcases hh with hreach|⟨u,v,hbridge,hv⟩
  · exact hreach ⟨l,hla.1,hx⟩
  · have hm := bridge_right_guard hbridge hla.1 hx
    exact sep_sym hsep (pb b') (by simp [route]) (hv.symm ▸ hm)

theorem both_prepend_sound {sa : A→A→Prop} {sb : B→B→Prop} {fa : A→Prop} {fb : B→Prop}
    {pa : A→V} {pb : B→V} {a a' : A} {b b' : B} {l : List A} {m : List B}
    (h : BothAllowed sa sb pa pb a a' b b') (hc : PairComplete sa sb fa fb pa pb a' b' l m) :
    PairComplete sa sb fa fb pa pb a b (a'::l) (b'::m) := by
  obtain ⟨hne,_,_,_,ha,hb,u,v,hbridge,hu,hv⟩ := h
  obtain ⟨hla,hlb,hsep⟩ := hc
  have hca := complete_prepend ha hla
  have hcb := complete_prepend hb hlb
  refine ⟨hca,hcb,?_⟩
  rw [route_prepend,route_prepend,sep_cons_left,sep_cons_right]
  refine ⟨?_,?_,hsep⟩
  · intro hm
    change pa a∈route pb b (b'::m) at hm
    exact hv (bridge_right_first hbridge hcb.1 hm)
  · intro hm
    have hm' : pb b∈route pa a (a'::l) := by rw [route_prepend]; exact List.mem_cons_of_mem _ hm
    exact hu (bridge_left_first hbridge hca.1 hm')

theorem permitted_backward {sa : A→A→Prop} {sb : B→B→Prop} {fa : A→Prop} {fb : B→Prop}
    {pa : A→V} {pb : B→V} {s t : A×B}
    (h : Permitted sa sb pa pb s t)
    (hc : ∃ l m, PairComplete sa sb fa fb pa pb t.1 t.2 l m) :
    ∃ l m, PairComplete sa sb fa fb pa pb s.1 s.2 l m := by
  obtain ⟨l,m,hc⟩ := hc
  rcases h with ⟨he,h⟩|⟨he,h⟩|h
  · rw [he] at hc
    exact ⟨t.1::l,m,left_prepend_sound h hc⟩
  · rw [he] at hc
    exact ⟨l,t.2::m,right_prepend_sound h hc⟩
  · exact ⟨t.1::l,t.2::m,both_prepend_sound h hc⟩

def Accept (fa : A→Prop) (fb : B→Prop) (pa : A→V) (pb : B→V) (s : A×B) : Prop :=
  fa s.1 ∧ fb s.2 ∧ pa s.1≠pb s.2

theorem accept_completion {sa : A→A→Prop} {sb : B→B→Prop} {fa : A→Prop} {fb : B→Prop}
    {pa : A→V} {pb : B→V} {s : A×B} (h : Accept fa fb pa pb s) :
    ∃ l m, PairComplete sa sb fa fb pa pb s.1 s.2 l m := by
  refine ⟨[],[],(complete_nil_iff).mpr h.1,(complete_nil_iff).mpr h.2.1,?_⟩
  intro v hv hvm
  have h1 : v=pa s.1 := by simpa [route] using hv
  have h2 : v=pb s.2 := by simpa [route] using hvm
  exact h.2.2 (h1.symm.trans h2)

theorem scheduler_sound {sa : A→A→Prop} {sb : B→B→Prop} {fa : A→Prop} {fb : B→Prop}
    {pa : A→V} {pb : B→V} {s t : A×B}
    (h : Relation.ReflTransGen (Permitted sa sb pa pb) s t) (ha : Accept fa fb pa pb t) :
    ∃ l m, PairComplete sa sb fa fb pa pb s.1 s.2 l m := by
  have hc : ∃ l m, PairComplete sa sb fa fb pa pb t.1 t.2 l m := accept_completion ha
  clear ha
  induction h with
  | refl => exact hc
  | tail _ hstep ih => exact ih (permitted_backward hstep hc)

theorem scheduler_progress {sa : A→A→Prop} {sb : B→B→Prop} {fa : A→Prop} {fb : B→Prop}
    {pa : A→V} {pb : B→V}
    (habsA : ∀ a, fa a → ∀ a', ¬sa a a') (habsB : ∀ b, fb b → ∀ b', ¬sb b b')
    (hBridge : ∀ a b, pa a≠pb b → Reach sa pa a (pb b) → Reach sb pb b (pa a) →
      ∃ u v, Bridge sa sb pa pb a b u v)
    (s : A×B) (l : List A) (m : List B) (hc : PairComplete sa sb fa fb pa pb s.1 s.2 l m) :
    Accept fa fb pa pb s ∨
      ∃ t l' m', Permitted sa sb pa pb s t ∧
        PairComplete sa sb fa fb pa pb t.1 t.2 l' m' ∧ l'.length+m'.length<l.length+m.length := by
  rcases s with ⟨a,b⟩
  obtain ⟨hla,hlb,hsep⟩ := hc
  have hne : pa a≠pb b := sep_heads hsep
  cases l with
  | nil =>
    have hfa := complete_nil_iff.mp hla
    cases m with
    | nil => exact Or.inl ⟨hfa,complete_nil_iff.mp hlb,hne⟩
    | cons b' m =>
      obtain ⟨hb,hb'⟩ := complete_tail hlb
      have hsep' : Separated (route pa a []) (route pb b' m) :=
        (sep_cons_right.mp (show Separated (route pa a []) (pb b::route pb b' m) from hsep)).2
      have hne' : pa a≠pb b' := sep_heads hsep'
      have hunreach := finish_not_reachable pa habsA hfa (pb b) hne.symm
      exact Or.inr ⟨(a,b'),[],m,Or.inr (Or.inl ⟨rfl,hne,hne',hb,Or.inl hunreach⟩),
        ⟨hla,hb',hsep'⟩,by simp⟩
  | cons a' l =>
    obtain ⟨ha,ha'⟩ := complete_tail hla
    cases m with
    | nil =>
      have hfb := complete_nil_iff.mp hlb
      have hsep' : Separated (route pa a' l) (route pb b []) :=
        (sep_cons_left.mp (show Separated (pa a::route pa a' l) (route pb b []) from hsep)).2
      have hne' : pa a'≠pb b := sep_heads hsep'
      have hunreach := finish_not_reachable pb habsB hfb (pa a) hne
      exact Or.inr ⟨(a',b),l,[],Or.inl ⟨rfl,hne,hne',ha,Or.inl hunreach⟩,
        ⟨ha',hlb,hsep'⟩,by simp⟩
    | cons b' m =>
      obtain ⟨hb,hb'⟩ := complete_tail hlb
      have hsepA : Separated (route pa a' l) (route pb b (b'::m)) :=
        (sep_cons_left.mp (show Separated (pa a::route pa a' l) _ from hsep)).2
      have hsepB : Separated (route pa a (a'::l)) (route pb b' m) :=
        (sep_cons_right.mp (show Separated _ (pb b::route pb b' m) from hsep)).2
      have hsepAB : Separated (route pa a' l) (route pb b' m) :=
        (sep_cons_right.mp (show Separated _ (pb b::route pb b' m) from hsepA)).2
      have hneA : pa a'≠pb b := sep_heads hsepA
      have hneB : pa a≠pb b' := sep_heads hsepB
      have hneAB : pa a'≠pb b' := sep_heads hsepAB
      by_cases hreachB : Reach sb pb b (pa a)
      · by_cases hreachA : Reach sa pa a (pb b)
        · obtain ⟨u,v,hbridge⟩ := hBridge a b hne hreachA hreachB
          by_cases hu : pa a'=u
          · exact Or.inr ⟨(a',b),l,b'::m,Or.inl ⟨rfl,hne,hneA,ha,Or.inr ⟨u,v,hbridge,hu⟩⟩,
              ⟨ha',hlb,hsepA⟩,by simp⟩
          · by_cases hv : pb b'=v
            · exact Or.inr ⟨(a,b'),a'::l,m,Or.inr (Or.inl ⟨rfl,hne,hneB,hb,Or.inr ⟨u,v,hbridge,hv⟩⟩),
                ⟨hla,hb',hsepB⟩,by simp⟩
            · exact Or.inr ⟨(a',b'),l,m,Or.inr (Or.inr ⟨hne,hneA,hneB,hneAB,ha,hb,u,v,hbridge,hu,hv⟩),
                ⟨ha',hb',hsepAB⟩,by simp; omega⟩
        · exact Or.inr ⟨(a,b'),a'::l,m,Or.inr (Or.inl ⟨rfl,hne,hneB,hb,Or.inl hreachA⟩),
            ⟨hla,hb',hsepB⟩,by simp⟩
      · exact Or.inr ⟨(a',b),l,b'::m,Or.inl ⟨rfl,hne,hneA,ha,Or.inl hreachB⟩,
          ⟨ha',hlb,hsepA⟩,by simp⟩

theorem scheduler_complete {sa : A→A→Prop} {sb : B→B→Prop} {fa : A→Prop} {fb : B→Prop}
    {pa : A→V} {pb : B→V}
    (habsA : ∀ a, fa a → ∀ a', ¬sa a a') (habsB : ∀ b, fb b → ∀ b', ¬sb b b')
    (hBridge : ∀ a b, pa a≠pb b → Reach sa pa a (pb b) → Reach sb pb b (pa a) →
      ∃ u v, Bridge sa sb pa pb a b u v)
    (s : A×B) (l : List A) (m : List B) (hc : PairComplete sa sb fa fb pa pb s.1 s.2 l m) :
    ∃ t, Relation.ReflTransGen (Permitted sa sb pa pb) s t ∧ Accept fa fb pa pb t := by
  generalize hn : l.length+m.length=n
  induction n using Nat.strong_induction_on generalizing s l m with
  | h n ih =>
    rcases scheduler_progress habsA habsB hBridge s l m hc with ha|⟨t,l',m',hstep,hc',hlt⟩
    · exact ⟨s,Relation.ReflTransGen.refl,ha⟩
    · obtain ⟨u,hreach,hu⟩ := ih (l'.length+m'.length) (by omega) t l' m' hc' rfl
      exact ⟨u,Relation.ReflTransGen.head hstep hreach,hu⟩

theorem scheduler_iff {sa : A→A→Prop} {sb : B→B→Prop} {fa : A→Prop} {fb : B→Prop}
    {pa : A→V} {pb : B→V}
    (habsA : ∀ a, fa a → ∀ a', ¬sa a a') (habsB : ∀ b, fb b → ∀ b', ¬sb b b')
    (hBridge : ∀ a b, pa a≠pb b → Reach sa pa a (pb b) → Reach sb pb b (pa a) →
      ∃ u v, Bridge sa sb pa pb a b u v)
    (s : A×B) :
    (∃ l m,PairComplete sa sb fa fb pa pb s.1 s.2 l m) ↔
      ∃ t, Relation.ReflTransGen (Permitted sa sb pa pb) s t ∧ Accept fa fb pa pb t := by
  constructor
  · rintro ⟨l,m,hc⟩
    exact scheduler_complete habsA habsB hBridge s l m hc
  · rintro ⟨t,hr,ha⟩
    exact scheduler_sound hr ha

end RTPTwoToken

#print axioms RTPTwoToken.sep_sym
#print axioms RTPTwoToken.sep_cons_left
#print axioms RTPTwoToken.sep_cons_right
#print axioms RTPTwoToken.sep_heads
#print axioms RTPTwoToken.valid_prepend
#print axioms RTPTwoToken.complete_prepend
#print axioms RTPTwoToken.complete_tail
#print axioms RTPTwoToken.complete_nil_iff
#print axioms RTPTwoToken.route_prepend
#print axioms RTPTwoToken.finish_not_reachable
#print axioms RTPTwoToken.bridge_left_guard
#print axioms RTPTwoToken.bridge_right_guard
#print axioms RTPTwoToken.bridge_right_first
#print axioms RTPTwoToken.bridge_left_first
#print axioms RTPTwoToken.left_prepend_sound
#print axioms RTPTwoToken.right_prepend_sound
#print axioms RTPTwoToken.both_prepend_sound
#print axioms RTPTwoToken.permitted_backward
#print axioms RTPTwoToken.accept_completion
#print axioms RTPTwoToken.scheduler_sound
#print axioms RTPTwoToken.scheduler_progress
#print axioms RTPTwoToken.scheduler_complete
#print axioms RTPTwoToken.scheduler_iff
