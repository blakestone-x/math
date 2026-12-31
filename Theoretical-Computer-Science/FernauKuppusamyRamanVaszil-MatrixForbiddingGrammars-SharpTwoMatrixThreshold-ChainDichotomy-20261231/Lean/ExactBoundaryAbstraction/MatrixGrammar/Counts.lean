import Mathlib.Data.List.Count
import Mathlib.Data.Multiset.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Tactic
namespace MatrixGrammar
abbrev Sym (N T : Type*) := N ⊕ T
abbrev Word (N T : Type*) := List (Sym N T)
structure Rule (N T : Type*) where
  lhs : N
  rhs : Word N T
  forbid : Option (Sym N T)

variable {N T : Type*}
def ordinary (r : Rule N T) (u v : Word N T) : Prop :=
  ∃ a b,u=a++Sum.inl r.lhs::b ∧ v=a++r.rhs++b

def allCheck (r : Rule N T) (u : Word N T) : Prop :=
  ∀ x,r.forbid=some x→x∉u

def termCheck (r : Rule N T) (u : Word N T) : Prop :=
  ∀ x,r.forbid=some (Sum.inr x)→Sum.inr x∉u

def Step (check : Rule N T→Word N T→Prop) (r : Rule N T) (u v : Word N T) : Prop :=
  ordinary r u v ∧ check r u

inductive Run (check : Rule N T→Word N T→Prop) : List (Rule N T)→Word N T→Word N T→Prop
  | nil (u) : Run check [] u u
  | cons {r rs u v w} : Step check r u v→Run check rs v w→Run check (r::rs) u w

variable [DecidableEq N] [DecidableEq T]
local instance : BEq (Sym N T) := instBEqOfDecidableEq
local instance : LawfulBEq (Sym N T) := by infer_instance
def ntCount (w : Word N T) (x : N) : ℤ := w.count (Sum.inl x)

def delta (r : Rule N T) (x : N) : ℤ :=
  ntCount r.rhs x - if r.lhs=x then 1 else 0

theorem source_count_step (r : Rule N T) (u v : Word N T) (h : ordinary r u v) (x : N) :
    ntCount v x=ntCount u x+delta r x := by
  obtain ⟨a,b,rfl,rfl⟩ := h
  by_cases he : r.lhs=x <;> simp [ntCount,delta,List.count_append,he]
  all_goals omega

def prefixDelta (m : List (Rule N T)) (x : N) : ℤ := (m.map (fun r=>delta r x)).sum

theorem source_prefix_count {check : Rule N T→Word N T→Prop}
    {m : List (Rule N T)} {u v : Word N T} (h : Run check m u v) (x : N) :
    ntCount v x=ntCount u x+prefixDelta m x := by
  induction h with
  | nil u => simp [prefixDelta]
  | cons hs hr ih =>
    rw [ih,source_count_step _ _ _ hs.1]
    simp [prefixDelta]
    ring

theorem ntCount_zero_iff (w : Word N T) (x : N) : ntCount w x=0 ↔ Sum.inl x∉w := by
  exact Int.natCast_eq_zero.trans List.count_eq_zero

def headReq (r : Rule N T) : List (N×ℤ) :=
  match r.forbid with
  | some (Sum.inl x) => [(x,0)]
  | _ => []

def requirements : List (Rule N T)→List (N×ℤ)
  | [] => []
  | r::rs => headReq r ++ (requirements rs).map (fun p=>(p.1,p.2-delta r p.1))

def satisfies (m : List (Rule N T)) (u : Word N T) : Prop :=
  ∀ p∈requirements m,ntCount u p.1=p.2

theorem headReq_check (r : Rule N T) (u : Word N T) :
    allCheck r u ↔ termCheck r u ∧ ∀ p∈headReq r,ntCount u p.1=p.2 := by
  cases h : r.forbid with
  | none => simp [headReq,allCheck,termCheck,h]
  | some v =>
    cases v with
    | inl x => simp [headReq,allCheck,termCheck,h,ntCount_zero_iff]
    | inr x => simp [headReq,allCheck,termCheck,h]

theorem source_initial_profile_cons (r : Rule N T) (rs : List (Rule N T))
    (u v : Word N T) (h : ordinary r u v) :
    satisfies (r::rs) u ↔ (∀ p∈headReq r,ntCount u p.1=p.2) ∧ satisfies rs v := by
  unfold satisfies
  rw [requirements]
  simp only [List.mem_append,List.mem_map]
  constructor
  · intro hp
    refine ⟨fun p hh=>hp p (Or.inl hh),?_⟩
    intro p hp'
    have he := hp (p.1,p.2-delta r p.1) (Or.inr ⟨p,hp',rfl⟩)
    rw [source_count_step _ _ _ h]
    change ntCount u p.1=p.2-delta r p.1 at he
    omega
  · rintro ⟨hh,ht⟩ p (hp|hp)
    · exact hh p hp
    · obtain ⟨q,hq,rfl⟩ := hp
      have he := ht q hq
      rw [source_count_step _ _ _ h] at he
      change ntCount u q.1=q.2-delta r q.1
      omega

theorem source_matrix_initial_counts (m : List (Rule N T)) (u v : Word N T) :
    Run allCheck m u v ↔ Run termCheck m u v ∧ satisfies m u := by
  induction m generalizing u v with
  | nil =>
    constructor
    · intro h; cases h; exact ⟨Run.nil _,by simp [satisfies,requirements]⟩
    · rintro ⟨h,_⟩; cases h; exact Run.nil _
  | cons r rs ih =>
    constructor
    · intro h
      cases h with
      | cons hs ht =>
        obtain ⟨hterm,hh⟩ := (headReq_check r u).mp hs.2
        obtain ⟨hrest,hreq⟩ := (ih _ _).mp ht
        exact ⟨Run.cons ⟨hs.1,hterm⟩ hrest,(source_initial_profile_cons r rs _ _ hs.1).mpr ⟨hh,hreq⟩⟩
    · rintro ⟨h,hreq⟩
      cases h with
      | cons hs ht =>
        obtain ⟨hh,hr⟩ := (source_initial_profile_cons r rs _ _ hs.1).mp hreq
        exact Run.cons ⟨hs.1,(headReq_check r u).mpr ⟨hs.2,hh⟩⟩ ((ih _ _).mpr ⟨ht,hr⟩)

theorem source_negative_or_conflicting_impossible (m : List (Rule N T)) (u v : Word N T)
    (h : Run allCheck m u v) :
    (∀ p∈requirements m,0≤p.2) ∧
      (∀ p∈requirements m,∀ q∈requirements m,p.1=q.1→p.2=q.2) := by
  have hreq := (source_matrix_initial_counts m u v).mp h |>.2
  refine ⟨?_,?_⟩
  · intro p hp
    rw [←hreq p hp]
    exact Int.natCast_nonneg _
  · intro p hp q hq he
    rw [←hreq p hp,←hreq q hq,he]

end MatrixGrammar

#print axioms MatrixGrammar.source_count_step
#print axioms MatrixGrammar.source_prefix_count
#print axioms MatrixGrammar.ntCount_zero_iff
#print axioms MatrixGrammar.headReq_check
#print axioms MatrixGrammar.source_initial_profile_cons
#print axioms MatrixGrammar.source_matrix_initial_counts
#print axioms MatrixGrammar.source_negative_or_conflicting_impossible
