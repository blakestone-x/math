import Benso.GroupImage
namespace Benso
universe u v
variable {V : Type u} {T : Type v}
inductive Step (P : Grammar V T) : List (V ⊕ T) → List (V ⊕ T) → Prop
  | rewrite (A : V) (l r rhs : List (V ⊕ T)) (h : P A rhs) :
      Step P (l ++ Sum.inl A :: r) (l ++ rhs ++ r)
abbrev Derives (P : Grammar V T) := Relation.ReflTransGen (Step P)
theorem derives_context (P : Grammar V T) (l r x y : List (V ⊕ T))
    (h : Derives P x y) : Derives P (l ++ x ++ r) (l ++ y ++ r) := by
  apply Relation.ReflTransGen.lift (fun z => l ++ z ++ r) _ h
  intro a b hstep
  cases hstep with
  | rewrite A l' r' rhs hp =>
    simpa [List.append_assoc] using Step.rewrite A (l++l') (r'++r) rhs hp
theorem derives_append (P : Grammar V T) (x x' y y' : List (V ⊕ T))
    (hx : Derives P x x') (hy : Derives P y y') : Derives P (x++y) (x'++y') :=
  (by simpa using derives_context P [] y x x' hx : Derives P (x++y) (x'++y)).trans
    (by simpa using derives_context P x' [] y y' hy)
theorem parse_derives (P : Grammar V T) (t : Tree V T) (h : valid P t) :
    Derives P [symbol t] ((yield t).map Sum.inr) := by
  cases t with
  | leaf a => simpa [symbol] using (Relation.ReflTransGen.refl : Derives P [Sum.inr a] [Sum.inr a])
  | node A ts =>
    have hv := (valid_node P A ts).1 h
    have hstep : Derives P [Sum.inl A] (ts.map symbol) := Relation.ReflTransGen.single
      (by simpa using Step.rewrite A [] [] (ts.map symbol) hv.1)
    have aux (ls : List (Tree V T)) (hsub : ∀ x ∈ ls, x ∈ ts) :
        Derives P (ls.map symbol) ((ls.flatMap yield).map Sum.inr) := by
      induction ls with
      | nil => exact Relation.ReflTransGen.refl
      | cons x ls ih =>
        have hx := hsub x (by simp)
        simpa using derives_append P [symbol x] ((yield x).map Sum.inr)
          (ls.map symbol) ((ls.flatMap yield).map Sum.inr)
          (parse_derives P x (hv.2 x hx)) (ih (fun y hy => hsub y (by simp [hy])))
    exact hstep.trans (by rw [yield_node]; exact aux ts (fun _ h => h))
termination_by sizeOf t
decreasing_by
  subst t
  exact subtree_size A ts hx
def forestParse (P : Grammar V T) (xs : List (V ⊕ T)) (w : List T) : Prop :=
  ∃ ts : List (Tree V T), ts.map symbol = xs ∧ (∀ t ∈ ts, valid P t) ∧ ts.flatMap yield = w
theorem terminal_forest (P : Grammar V T) (w : List T) : forestParse P (w.map Sum.inr) w := by
  refine ⟨w.map Tree.leaf,?_,?_,?_⟩
  · simp [List.map_map,Function.comp_def,symbol]
  · intro t ht
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp ht
    exact valid_leaf _ _
  · induction w <;> simp [*]
theorem forest_step_back (P : Grammar V T) (x y : List (V ⊕ T)) (w : List T)
    (h : Step P x y) (hf : forestParse P y w) : forestParse P x w := by
  cases h with
  | rewrite A l r rhs hp =>
    obtain ⟨ts,he,hv,hy⟩ := hf
    let ls := ts.take l.length
    let rest := ts.drop l.length
    let mid := rest.take rhs.length
    let rs := rest.drop rhs.length
    have hls : ls.map symbol = l := by
      dsimp [ls]; rw [List.map_take,he,List.append_assoc,List.take_left]
    have hrest : rest.map symbol = rhs ++ r := by
      dsimp [rest]; rw [List.map_drop,he,List.append_assoc,List.drop_left]
    have hm : mid.map symbol = rhs := by
      dsimp [mid]; rw [List.map_take,hrest,List.take_left]
    have hrs : rs.map symbol = r := by
      dsimp [rs]; rw [List.map_drop,hrest,List.drop_left]
    have hall : ls ++ mid ++ rs = ts := by
      rw [List.append_assoc]
      change ls ++ (rest.take rhs.length ++ rest.drop rhs.length) = ts
      rw [List.take_append_drop]
      exact List.take_append_drop _ _
    have hvalid : ∀ t ∈ ls ++ mid ++ rs, valid P t := by rw [hall]; exact hv
    refine ⟨ls ++ .node A mid :: rs,?_,?_,?_⟩
    · simp [List.map_append,hls,hrs,symbol]
    · intro t ht
      simp only [List.mem_append,List.mem_cons] at ht
      rcases ht with ht | rfl | ht
      · exact hvalid _ (by simp [ht])
      · exact (valid_node P A mid).2 ⟨by rwa [hm],fun t ht => hvalid _ (by simp [ht])⟩
      · exact hvalid _ (by simp [ht])
    · rw [← hall] at hy
      simpa [List.append_assoc] using hy
theorem derives_forest (P : Grammar V T) (xs : List (V ⊕ T)) (w : List T)
    (h : Derives P xs (w.map Sum.inr)) : forestParse P xs w := by
  induction h using Relation.ReflTransGen.head_induction_on with
  | refl => exact terminal_forest P w
  | head hstep _ ih => exact forest_step_back P _ _ w hstep ih
theorem language_iff_derives (P : Grammar V T) (A : V) (w : List T) :
    w ∈ language P A ↔ Derives P [Sum.inl A] (w.map Sum.inr) := by
  constructor
  · rintro ⟨t,hsy,hv,rfl⟩
    rw [← hsy]; exact parse_derives P t hv
  · intro h
    obtain ⟨ts,he,hv,hy⟩ := derives_forest P [Sum.inl A] w h
    cases ts with
    | nil => simp at he
    | cons t ts =>
      simp only [List.map_cons,List.cons.injEq,List.map_eq_nil_iff] at he
      obtain ⟨hsy,rfl⟩ := he
      exact ⟨t,hsy,hv t (by simp),by simpa using hy⟩
theorem forest_derives (P : Grammar V T) (ts : List (Tree V T)) (h : ∀ t ∈ ts, valid P t) :
    Derives P (ts.map symbol) ((ts.flatMap yield).map Sum.inr) := by
  induction ts with
  | nil => exact Relation.ReflTransGen.refl
  | cons t ts ih =>
    simpa using derives_append P [symbol t] ((yield t).map Sum.inr)
      (ts.map symbol) ((ts.flatMap yield).map Sum.inr)
      (parse_derives P t (h t (by simp))) (ih (fun s hs => h s (by simp [hs])))
theorem context_derives (P : Grammar V T) (c : Context V T) (h : validContext P c) :
    Derives P [Sum.inl (outer c)] ((leftYield c).map Sum.inr ++ Sum.inl (inner c) :: (rightYield c).map Sum.inr) := by
  induction c with
  | hole A => exact Relation.ReflTransGen.refl
  | branch A l c r ih =>
    rcases h with ⟨hp,hl,hc,hr⟩
    have hstep : Derives P [Sum.inl A] (l.map symbol ++ Sum.inl (outer c) :: r.map symbol) :=
      Relation.ReflTransGen.single (by simpa using Step.rewrite A [] [] _ hp)
    have hl' := forest_derives P l hl
    have hr' := forest_derives P r hr
    have hmid := ih hc
    have hmr := derives_append P [Sum.inl (outer c)]
      ((leftYield c).map Sum.inr ++ Sum.inl (inner c) :: (rightYield c).map Sum.inr)
      (r.map symbol) ((r.flatMap yield).map Sum.inr) hmid hr'
    have hfull := derives_append P (l.map symbol) ((l.flatMap yield).map Sum.inr)
      ([Sum.inl (outer c)] ++ r.map symbol)
      (((leftYield c).map Sum.inr ++ Sum.inl (inner c) :: (rightYield c).map Sum.inr) ++ (r.flatMap yield).map Sum.inr)
      hl' hmr
    exact hstep.trans (by simpa [leftYield,rightYield,outer,inner,List.append_assoc] using hfull)
theorem derived_group_image_exact (P : Grammar V T) {G : Type*} [Group G] (φ : T → G) (A : V) (g : G) :
    (∃ w, Derives P [Sum.inl A] (w.map Sum.inr) ∧ eval φ w = g) ↔
    ∃ s : Tree V T, symbol s = Sum.inl A ∧ valid P s ∧ noRepeat ∅ s ∧ ValueDecorates P φ s g := by
  simpa only [language_iff_derives] using group_image_exact P φ A g
end Benso

#print axioms Benso.Step
#print axioms Benso.Derives
#print axioms Benso.derives_context
#print axioms Benso.derives_append
#print axioms Benso.parse_derives
#print axioms Benso.forestParse
#print axioms Benso.terminal_forest
#print axioms Benso.forest_step_back
#print axioms Benso.derives_forest
#print axioms Benso.language_iff_derives
#print axioms Benso.forest_derives
#print axioms Benso.context_derives
#print axioms Benso.derived_group_image_exact
