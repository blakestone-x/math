import TokenWalk
namespace GelToken

variable {V : Type*} [DecidableEq V]

theorem token_self (es : List (V×V)) (v : V) : v∈tokens es v := by
  induction es with
  | nil=>simp [tokens]
  | cons e es ih=>
      rcases e with ⟨a,b⟩
      simp only [tokens]
      split
      · rename_i h
        rcases h with rfl|rfl
        · exact Or.inl ih
        · exact Or.inr ih
      · exact ih

theorem unseen_token (es : List (V×V)) (u : V)
    (h : ∀ e∈es,e.1≠u ∧ e.2≠u) (v : V) :
    u∈tokens es v ↔ u=v := by
  induction es generalizing v with
  | nil=>simp [tokens]
  | cons e es ih=>
      rcases e with ⟨a,b⟩
      obtain ⟨ha,hb⟩:=h (a,b) (by simp)
      have ht : ∀ e∈es,e.1≠u ∧ e.2≠u := fun e he=>h e (by simp [he])
      simp only [tokens]
      split
      · rename_i he
        rcases he with rfl|rfl
        · simp [ih ht v,ih ht b,ha.symm,hb.symm]
        · simp [ih ht a,ih ht v,ha.symm,hb.symm]
      · exact ih ht v

theorem unseen_vertex (es : List (V×V)) (v : V)
    (h : ∀ e∈es,e.1≠v ∧ e.2≠v) : tokens es v={v} := by
  induction es with
  | nil=>rfl
  | cons e es ih=>
      rcases e with ⟨a,b⟩
      obtain ⟨ha,hb⟩:=h (a,b) (by simp)
      simp [tokens,ha.symm,hb.symm,ih (fun e he=>h e (by simp [he]))]

/-- The occupied pattern of a fixed actual origin token, restricted to active
    vertices A; empty patterns can be dropped without altering collision tests. -/
def tokenPattern (es : List (V×V)) (A : Set V) (u : V) : Set V :=
  {v | v∈A ∧ u∈tokens es v}

def occupiedPatterns (es : List (V×V)) (A : Set V) : Set (Set V) :=
  {P | P.Nonempty ∧ ∃ u,P=tokenPattern es A u}

theorem tokenPattern_projection (es : List (V×V)) (A B : Set V) (u : V) (hBA:B⊆A) :
    tokenPattern es B u=tokenPattern es A u∩B := by
  ext v
  simp only [tokenPattern,Set.mem_setOf_eq,Set.mem_inter_iff]
  constructor
  · exact fun ⟨hb,ht⟩=>⟨⟨hBA hb,ht⟩,hb⟩
  · exact fun ⟨⟨_,ht⟩,hb⟩=>⟨hb,ht⟩

theorem occupiedPatterns_projection (es : List (V×V)) (A B : Set V) (hBA:B⊆A) :
    occupiedPatterns es B={P | P.Nonempty ∧ ∃ Q∈occupiedPatterns es A,P=Q∩B} := by
  ext P
  simp only [occupiedPatterns,Set.mem_setOf_eq]
  constructor
  · rintro ⟨hp,u,rfl⟩
    refine ⟨hp,tokenPattern es A u,⟨?_,u,rfl⟩,tokenPattern_projection es A B u hBA⟩
    obtain ⟨v,hv⟩:=hp
    exact ⟨v,hBA hv.1,hv.2⟩
  · rintro ⟨hp,Q,⟨_,u,rfl⟩,rfl⟩
    exact ⟨hp,u,(tokenPattern_projection es A B u hBA).symm⟩

theorem occupiedPatterns_collision (es : List (V×V)) (A : Set V) (a b : V)
    (ha:a∈A) (hb:b∈A) :
    (∃ P∈occupiedPatterns es A,a∈P ∧ b∈P) ↔ ¬Disjoint (tokens es a) (tokens es b) := by
  rw [Set.not_disjoint_iff]
  constructor
  · rintro ⟨P,⟨_,u,rfl⟩,ha',hb'⟩
    exact ⟨u,ha'.2,hb'.2⟩
  · rintro ⟨u,hu,hv⟩
    exact ⟨tokenPattern es A u,⟨⟨a,ha,hu⟩,u,rfl⟩,⟨ha,hu⟩,⟨hb,hv⟩⟩

noncomputable def mergePattern (a b : V) (P : Set V) : Set V := by
  classical
  exact if a∈P ∨ b∈P then P∪{a,b} else P

theorem tokenPattern_merge (es : List (V×V)) (A : Set V) (u a b : V)
    (ha:a∈A) (hb:b∈A) :
    tokenPattern ((a,b)::es) A u=mergePattern a b (tokenPattern es A u) := by
  classical
  have h : a∈tokenPattern es A u ∨ b∈tokenPattern es A u ↔ u∈tokens es a ∨ u∈tokens es b :=
    by simp [tokenPattern,ha,hb]
  ext v
  by_cases hv : v=a ∨ v=b
  · rcases hv with rfl|rfl
    · by_cases h1 : u∈tokens es v ∨ u∈tokens es b
      · simp [mergePattern,tokenPattern,tokens,ha,hb,h1]
      · have hv' : u∉tokens es v := fun hh=>h1 (Or.inl hh)
        have hb' : u∉tokens es b := fun hh=>h1 (Or.inr hh)
        simp [mergePattern,tokenPattern,tokens,ha,hb,hv',hb']
    · by_cases h1 : u∈tokens es a ∨ u∈tokens es v
      · simp [mergePattern,tokenPattern,tokens,ha,hb,h1]
      · have hv' : u∉tokens es v := fun hh=>h1 (Or.inr hh)
        have ha' : u∉tokens es a := fun hh=>h1 (Or.inl hh)
        simp [mergePattern,tokenPattern,tokens,ha,hb,hv',ha']
  · have hva : v≠a := fun h=>hv (Or.inl h)
    have hvb : v≠b := fun h=>hv (Or.inr h)
    by_cases h1 : u∈tokens es a ∨ u∈tokens es b <;> simp [mergePattern,tokenPattern,tokens,ha,hb,hva,hvb,h1]

theorem occupiedPatterns_merge (es : List (V×V)) (A : Set V) (a b : V)
    (ha:a∈A) (hb:b∈A) :
    occupiedPatterns ((a,b)::es) A=(mergePattern a b) '' occupiedPatterns es A := by
  classical
  ext P
  constructor
  · rintro ⟨hp,u,rfl⟩
    refine ⟨tokenPattern es A u,⟨?_,u,rfl⟩,(tokenPattern_merge es A u a b ha hb).symm⟩
    by_contra! hn
    rw [tokenPattern_merge es A u a b ha hb,hn] at hp
    simp [mergePattern] at hp
  · rintro ⟨Q,⟨hq,u,rfl⟩,rfl⟩
    refine ⟨?_,u,(tokenPattern_merge es A u a b ha hb).symm⟩
    obtain ⟨v,hv⟩:=hq
    refine ⟨v,?_⟩
    unfold mergePattern
    split
    · exact Or.inl hv
    · exact hv

theorem introduce_fresh_patterns (es : List (V×V)) (A : Set V) (w : V)
    (hw:w∉A) (hseen : ∀ e∈es,e.1≠w ∧ e.2≠w) :
    occupiedPatterns es (insert w A)=insert {w} (occupiedPatterns es A) := by
  classical
  have hwset := unseen_vertex es w hseen
  have htoken := unseen_token es w hseen
  have hwpat : tokenPattern es (insert w A) w={w} := by
    ext v
    simp [tokenPattern,htoken v,eq_comm]
    tauto
  have hother (u : V) (hu:u≠w) : tokenPattern es (insert w A) u=tokenPattern es A u := by
    ext v
    by_cases hv:v=w
    · subst v; simp [tokenPattern,hwset,hu,hw]
    · simp [tokenPattern,hv]
  ext P
  constructor
  · rintro ⟨hp,u,rfl⟩
    by_cases h:u=w
    · subst u; rw [hwpat]; exact Or.inl rfl
    · right; rw [hother u h] at hp ⊢; exact ⟨hp,u,rfl⟩
  · rintro (rfl|⟨hp,u,rfl⟩)
    · exact ⟨⟨w,rfl⟩,w,hwpat.symm⟩
    · have hu : u≠w := by
        intro he; subst u
        obtain ⟨v,hv⟩:=hp
        have he := (htoken v).mp hv.2
        exact hw (by simpa [he] using hv.1)
      rw [← hother u hu]
      exact ⟨by simpa [hother u hu] using hp,u,rfl⟩

end GelToken

#print axioms GelToken.token_self
#print axioms GelToken.unseen_token
#print axioms GelToken.unseen_vertex
#print axioms GelToken.tokenPattern
#print axioms GelToken.occupiedPatterns
#print axioms GelToken.tokenPattern_projection
#print axioms GelToken.occupiedPatterns_projection
#print axioms GelToken.occupiedPatterns_collision
#print axioms GelToken.mergePattern
#print axioms GelToken.tokenPattern_merge
#print axioms GelToken.occupiedPatterns_merge
#print axioms GelToken.introduce_fresh_patterns
