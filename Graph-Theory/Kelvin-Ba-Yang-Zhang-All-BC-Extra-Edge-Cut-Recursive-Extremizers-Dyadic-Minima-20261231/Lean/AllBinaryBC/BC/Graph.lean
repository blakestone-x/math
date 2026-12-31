import BC.Digital
namespace BC
open scoped BigOperators

abbrev Vertex (n : ℕ) := Fin (2^n)
abbrev Edge (n : ℕ) := Vertex n × Vertex n

/-- The graph family itself: arbitrary perfect matching at every binary merge. -/
inductive Graph : ℕ → Type
  | leaf : Graph 0
  | join {n : ℕ} : Graph n → Graph n → Equiv.Perm (Vertex n) → Graph (n+1)

theorem two_pow_succ (n : ℕ) : 2^(n+1)=2^n+2^n := by rw [pow_succ]; ring

def left (n : ℕ) : Vertex n ↪ Vertex (n+1) where
  toFun x := ⟨x.val,by rw [two_pow_succ]; omega⟩
  inj' := by
    intro a b h
    apply Fin.ext
    exact congrArg (fun v : Vertex (n+1) => v.val) h

def right (n : ℕ) : Vertex n ↪ Vertex (n+1) where
  toFun x := ⟨2^n+x.val,by rw [two_pow_succ]; omega⟩
  inj' := by intro a b h; apply Fin.ext; have he := congrArg Fin.val h; change 2^n+a.val=2^n+b.val at he; omega

@[simp] theorem left_val (n : ℕ) (x : Vertex n) : (left n x).val=x.val := rfl
@[simp] theorem right_val (n : ℕ) (x : Vertex n) : (right n x).val=2^n+x.val := rfl

theorem left_ne_right (n : ℕ) (x y : Vertex n) : left n x≠right n y := by
  intro he
  have h := congrArg Fin.val he
  simp only [left_val,right_val] at h
  omega

theorem vertex_cases (n : ℕ) (v : Vertex (n+1)) :
    (∃ x, left n x=v) ∨ ∃ y, right n y=v := by
  by_cases h : v.val<2^n
  · exact Or.inl ⟨⟨v.val,h⟩,Fin.ext rfl⟩
  · right
    have hv : v.val<2^n+2^n := by simpa only [← two_pow_succ] using v.isLt
    refine ⟨⟨v.val-2^n,by omega⟩,Fin.ext ?_⟩
    simp only [right_val]
    omega

def pairEmbed {α β : Type*} (f : α ↪ β) : (α×α) ↪ (β×β) where
  toFun e := (f e.1,f e.2)
  inj' := by intro a b h; exact Prod.ext (f.injective (congrArg Prod.fst h)) (f.injective (congrArg Prod.snd h))

def crossEmbed (n : ℕ) (σ : Equiv.Perm (Vertex n)) : Vertex n ↪ Edge (n+1) where
  toFun v := (left n v,right n (σ v))
  inj' := by intro a b h; exact (left n).injective (congrArg Prod.fst h)

def edgeSet : {n : ℕ} → Graph n → Finset (Edge n)
  | 0,Graph.leaf => ∅
  | n+1,Graph.join G H σ =>
    (edgeSet G).map (pairEmbed (left n)) ∪
    (edgeSet H).map (pairEmbed (right n)) ∪
    Finset.univ.map (crossEmbed n σ)

/-- Each undirected edge appears exactly once in its increasing orientation. -/
theorem edge_oriented {n : ℕ} (G : Graph n) (e : Edge n) (he : e∈edgeSet G) :
    e.1.val<e.2.val := by
  induction G with
  | leaf => simp [edgeSet] at he
  | @join n G H σ ihG ihH =>
    simp only [edgeSet,Finset.mem_union,Finset.mem_map] at he
    rcases he with (⟨a,ha,rfl⟩ | ⟨a,ha,rfl⟩) | ⟨x,_,rfl⟩
    · exact ihG a ha
    · have h := ihH a ha
      change 2^n+a.1.val<2^n+a.2.val
      omega
    · change x.val<2^n+(σ x).val
      omega

def childL {n : ℕ} (X : Finset (Vertex (n+1))) : Finset (Vertex n) :=
  Finset.univ.filter (fun v => left n v∈X)

def childR {n : ℕ} (X : Finset (Vertex (n+1))) : Finset (Vertex n) :=
  Finset.univ.filter (fun v => right n v∈X)

def joinX {n : ℕ} (A B : Finset (Vertex n)) : Finset (Vertex (n+1)) :=
  A.map (left n) ∪ B.map (right n)

@[simp] theorem childL_mem {n : ℕ} (X : Finset (Vertex (n+1))) (v : Vertex n) :
    v∈childL X ↔ left n v∈X := by simp [childL]
@[simp] theorem childR_mem {n : ℕ} (X : Finset (Vertex (n+1))) (v : Vertex n) :
    v∈childR X ↔ right n v∈X := by simp [childR]

theorem halves_disjoint {n : ℕ} (A B : Finset (Vertex n)) :
    Disjoint (A.map (left n)) (B.map (right n)) := by
  rw [Finset.disjoint_left]
  intro v ha hb
  obtain ⟨a,_,rfl⟩ := Finset.mem_map.mp ha
  obtain ⟨b,_,he⟩ := Finset.mem_map.mp hb
  exact left_ne_right n a b he.symm

@[simp] theorem childL_join {n : ℕ} (A B : Finset (Vertex n)) : childL (joinX A B)=A := by
  ext v
  rw [childL_mem]
  unfold joinX
  simp only [Finset.mem_union,Finset.mem_map]
  constructor
  · rintro (⟨x,hx,he⟩ | ⟨y,hy,he⟩)
    · exact (left n).injective he ▸ hx
    · exact (left_ne_right n v y he.symm).elim
  · intro hv; exact Or.inl ⟨v,hv,rfl⟩

@[simp] theorem childR_join {n : ℕ} (A B : Finset (Vertex n)) : childR (joinX A B)=B := by
  ext v
  rw [childR_mem]
  unfold joinX
  simp only [Finset.mem_union,Finset.mem_map]
  constructor
  · rintro (⟨x,hx,he⟩ | ⟨y,hy,he⟩)
    · exact (left_ne_right n x v he).elim
    · exact (right n).injective he ▸ hy
  · intro hv; exact Or.inr ⟨v,hv,rfl⟩

theorem join_children {n : ℕ} (X : Finset (Vertex (n+1))) :
    joinX (childL X) (childR X)=X := by
  ext v
  unfold joinX
  simp only [Finset.mem_union,Finset.mem_map,childL_mem,childR_mem]
  constructor
  · rintro (⟨x,hx,rfl⟩ | ⟨x,hx,rfl⟩) <;> exact hx
  · intro hv
    rcases vertex_cases n v with ⟨x,rfl⟩ | ⟨x,rfl⟩
    · exact Or.inl ⟨x,hv,rfl⟩
    · exact Or.inr ⟨x,hv,rfl⟩

theorem join_card {n : ℕ} (A B : Finset (Vertex n)) :
    (joinX A B).card=A.card+B.card := by
  rw [joinX,Finset.card_union_of_disjoint (halves_disjoint A B),Finset.card_map,Finset.card_map]

theorem child_card {n : ℕ} (X : Finset (Vertex (n+1))) :
    X.card=(childL X).card+(childR X).card := by
  rw [← join_card,join_children]

/-- Actual cross edges present in the induced subgraph: parametrized by
their unique left endpoint in the perfect matching. -/
def cross {n : ℕ} (σ : Equiv.Perm (Vertex n)) (A B : Finset (Vertex n)) : Finset (Vertex n) :=
  A.filter (fun x => σ x∈B)

theorem cross_bound {n : ℕ} (σ : Equiv.Perm (Vertex n)) (A B : Finset (Vertex n)) :
    (cross σ A B).card≤min A.card B.card := by
  apply le_min
  · exact Finset.card_le_card (Finset.filter_subset _ _)
  · rw [← Finset.card_map σ.toEmbedding]
    apply Finset.card_le_card
    intro x hx
    obtain ⟨y,hy,rfl⟩ := Finset.mem_map.mp hx
    exact (Finset.mem_filter.mp hy).2

def induced {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) : Finset (Edge n) :=
  (edgeSet G).filter (fun e => e.1∈X ∧ e.2∈X)

def ed {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) : ℕ := (induced G X).card

theorem induced_join {n : ℕ} (G H : Graph n) (σ : Equiv.Perm (Vertex n))
    (X : Finset (Vertex (n+1))) :
    induced (Graph.join G H σ) X =
      (induced G (childL X)).map (pairEmbed (left n)) ∪
      (induced H (childR X)).map (pairEmbed (right n)) ∪
      (cross σ (childL X) (childR X)).map (crossEmbed n σ) := by
  ext e
  simp only [induced,edgeSet,Finset.mem_union,Finset.mem_filter,Finset.mem_map,
    childL_mem,childR_mem,cross,Finset.mem_univ,true_and,pairEmbed,crossEmbed,
    Function.Embedding.coeFn_mk]
  constructor
  · rintro ⟨(⟨a,ha,rfl⟩ | ⟨a,ha,rfl⟩) | ⟨x,rfl⟩,h1,h2⟩
    · exact Or.inl (Or.inl ⟨a,⟨ha,h1,h2⟩,rfl⟩)
    · exact Or.inl (Or.inr ⟨a,⟨ha,h1,h2⟩,rfl⟩)
    · exact Or.inr ⟨x,⟨h1,h2⟩,rfl⟩
  · rintro ((⟨a,⟨ha,h1,h2⟩,rfl⟩ | ⟨a,⟨ha,h1,h2⟩,rfl⟩) | ⟨x,⟨h1,h2⟩,rfl⟩)
    · exact ⟨Or.inl (Or.inl ⟨a,ha,rfl⟩),h1,h2⟩
    · exact ⟨Or.inl (Or.inr ⟨a,ha,rfl⟩),h1,h2⟩
    · exact ⟨Or.inr ⟨x,rfl⟩,h1,h2⟩

theorem edge_families_disjoint {n : ℕ} (A B : Finset (Edge n)) (C : Finset (Vertex n))
    (σ : Equiv.Perm (Vertex n)) :
    Disjoint (A.map (pairEmbed (left n))) (B.map (pairEmbed (right n))) ∧
    Disjoint (A.map (pairEmbed (left n)) ∪ B.map (pairEmbed (right n)))
      (C.map (crossEmbed n σ)) := by
  constructor
  · rw [Finset.disjoint_left]
    intro e ha hb
    obtain ⟨a,_,rfl⟩ := Finset.mem_map.mp ha
    obtain ⟨b,_,he⟩ := Finset.mem_map.mp hb
    exact left_ne_right n a.1 b.1 (congrArg Prod.fst he).symm
  · rw [Finset.disjoint_left]
    intro e he hc
    obtain ⟨c,_,rfl⟩ := Finset.mem_map.mp hc
    rcases Finset.mem_union.mp he with ha | hb
    · obtain ⟨a,_,he⟩ := Finset.mem_map.mp ha
      exact left_ne_right n a.2 (σ c) (congrArg Prod.snd he)
    · obtain ⟨b,_,he⟩ := Finset.mem_map.mp hb
      exact left_ne_right n c b.1 (congrArg Prod.fst he).symm

theorem ed_join {n : ℕ} (G H : Graph n) (σ : Equiv.Perm (Vertex n))
    (X : Finset (Vertex (n+1))) :
    ed (Graph.join G H σ) X =
      ed G (childL X)+ed H (childR X)+(cross σ (childL X) (childR X)).card := by
  unfold ed
  rw [induced_join]
  have hd := edge_families_disjoint (induced G (childL X)) (induced H (childR X))
    (cross σ (childL X) (childR X)) σ
  rw [Finset.card_union_of_disjoint hd.2,Finset.card_union_of_disjoint hd.1,
    Finset.card_map,Finset.card_map,Finset.card_map]

@[simp] theorem ed_empty {n : ℕ} (G : Graph n) : ed G ∅=0 := by simp [ed,induced]
@[simp] theorem cross_empty_left {n : ℕ} (σ : Equiv.Perm (Vertex n)) (B : Finset (Vertex n)) :
    cross σ ∅ B=∅ := by simp [cross]
@[simp] theorem cross_full_left_card {n : ℕ} (σ : Equiv.Perm (Vertex n)) (B : Finset (Vertex n)) :
    (cross σ Finset.univ B).card=B.card := by
  have he : cross σ Finset.univ B=B.map σ.symm.toEmbedding := by
    ext x
    simp only [cross,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_map,
      Equiv.toEmbedding_apply]
    constructor
    · intro hx; exact ⟨σ x,hx,σ.symm_apply_apply x⟩
    · rintro ⟨y,hy,rfl⟩; simpa using hy
  rw [he,Finset.card_map]

#print axioms BC.two_pow_succ
#print axioms BC.left_val
#print axioms BC.right_val
#print axioms BC.left_ne_right
#print axioms BC.vertex_cases
#print axioms BC.edge_oriented
#print axioms BC.childL_mem
#print axioms BC.childR_mem
#print axioms BC.halves_disjoint
#print axioms BC.childL_join
#print axioms BC.childR_join
#print axioms BC.join_children
#print axioms BC.join_card
#print axioms BC.child_card
#print axioms BC.cross_bound
#print axioms BC.induced_join
#print axioms BC.edge_families_disjoint
#print axioms BC.ed_join
#print axioms BC.ed_empty
#print axioms BC.cross_empty_left
#print axioms BC.cross_full_left_card

end BC
