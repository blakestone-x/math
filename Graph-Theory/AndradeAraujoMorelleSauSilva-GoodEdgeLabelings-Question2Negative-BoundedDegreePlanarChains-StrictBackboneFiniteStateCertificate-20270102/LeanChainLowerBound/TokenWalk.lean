import Mathlib.Data.Set.Basic
import Mathlib.Tactic

namespace GelToken

variable {V : Type*} [DecidableEq V]

/-- Reverse chronological event list; tokens arise from all (possibly empty)
    time-increasing walks, so uniqueness implies the simple-path criterion. -/
inductive Walk : List (V×V) → V → V → List (V×V) → Prop
  | nil (u : V) : Walk [] u u []
  | skip {es : List (V×V)} {u v : V} {p : List (V×V)} (e : V×V) :
      Walk es u v p → Walk (e::es) u v p
  | forward {es : List (V×V)} {u a b : V} {p : List (V×V)} :
      Walk es u a p → Walk ((a,b)::es) u b ((a,b)::p)
  | backward {es : List (V×V)} {u a b : V} {p : List (V×V)} :
      Walk es u b p → Walk ((a,b)::es) u a ((b,a)::p)

/-- Source-token set at each vertex after exactly the listed chronological events. -/
def tokens : List (V×V) → V → Set V
  | [],v=>{v}
  | (a,b)::es,v=>if v=a ∨ v=b then tokens es a ∪ tokens es b else tokens es v

def noCollision : List (V×V) → Prop
  | []=>True
  | (a,b)::es=>noCollision es ∧ a≠b ∧ Disjoint (tokens es a) (tokens es b)

theorem walk_token (es : List (V×V)) (u v : V) (p : List (V×V))
    (h : Walk es u v p) : u∈tokens es v := by
  induction h with
  | nil=>simp [tokens]
  | @skip es u v p e h ih=>
      rcases e with ⟨a,b⟩
      simp only [tokens]
      split
      · rename_i he
        rcases he with rfl|rfl
        · exact Or.inl ih
        · exact Or.inr ih
      · exact ih
  | @forward es u a b p h ih=>simp [tokens,ih]
  | @backward es u a b p h ih=>simp [tokens,ih]

theorem token_walk (es : List (V×V)) (u v : V) (h : u∈tokens es v) :
    ∃ p,Walk es u v p := by
  induction es generalizing v with
  | nil=>have he : u=v := by simpa [tokens] using h
         subst v
         exact ⟨[],Walk.nil u⟩
  | cons e es ih=>
      rcases e with ⟨a,b⟩
      by_cases hA:v=a
      · subst v
        simp only [tokens,true_or,ite_true] at h
        rcases h with h|h
        · obtain ⟨p,hp⟩:=ih a h
          exact ⟨p,Walk.skip (a,b) hp⟩
        · obtain ⟨p,hp⟩:=ih b h
          exact ⟨(b,a)::p,Walk.backward hp⟩
      · by_cases hB:v=b
        · subst v
          simp only [tokens,or_true,ite_true] at h
          rcases h with h|h
          · obtain ⟨p,hp⟩:=ih a h
            exact ⟨(a,b)::p,Walk.forward hp⟩
          · obtain ⟨p,hp⟩:=ih b h
            exact ⟨p,Walk.skip (a,b) hp⟩
        · have hh : u∈tokens es v := by simpa [tokens,hA,hB] using h
          obtain ⟨p,hp⟩:=ih v hh
          exact ⟨p,Walk.skip (a,b) hp⟩

theorem walk_unique (es : List (V×V)) (h : noCollision es)
    (u v : V) (p q : List (V×V)) (hp : Walk es u v p) (hq : Walk es u v q) :
    p=q := by
  induction es generalizing v p q with
  | nil=>cases hp; cases hq; rfl
  | cons e es ih=>
      rcases e with ⟨a,b⟩
      obtain ⟨h0,hn,hd⟩:=h
      have hdis : ∀ {u},u∈tokens es a → u∈tokens es b → False :=
        fun ha hb=>Set.disjoint_left.mp hd ha hb
      cases hp <;> cases hq
      all_goals first
        | exact ih h0 _ _ _ ‹Walk es u _ _› ‹Walk es u _ _›
        | congr 1; exact ih h0 _ _ _ ‹Walk es u _ _› ‹Walk es u _ _›
        | exfalso; apply hdis (u:=u) <;> exact walk_token _ _ _ _ (by assumption)

end GelToken

#print axioms GelToken.Walk
#print axioms GelToken.tokens
#print axioms GelToken.noCollision
#print axioms GelToken.walk_token
#print axioms GelToken.token_walk
#print axioms GelToken.walk_unique
