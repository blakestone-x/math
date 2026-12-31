import Benso.Finite
namespace Benso
universe u v w
variable {V : Type u} {T : Type v} {G : Type w} [Group G]
def eval (φ : T → G) (w : List T) : G := (w.map φ).prod
theorem eval_append (φ : T → G) (u v : List T) : eval φ (u ++ v) = eval φ u * eval φ v := by
  simp [eval,List.prod_append]
theorem eval_flatten (φ : T → G) (ws : List (List T)) : eval φ ws.flatten = (ws.map (eval φ)).prod := by
  induction ws with
  | nil => rfl
  | cons w ws ih => simp [eval_append,ih]
def pairImage (P : Grammar V T) (φ : T → G) (A : V) : Submonoid (G × G) where
  carrier := {z | ∃ u v, cycleContext P A u v ∧ z = (eval φ u,(eval φ v)⁻¹)}
  one_mem' := ⟨[],[],cycle_empty P A,by apply Prod.ext <;> simp [eval]⟩
  mul_mem' := by
    rintro x y ⟨u,v,hc,rfl⟩ ⟨u',v',hc',rfl⟩
    refine ⟨u++u',v'++v,cycle_comp P A u v u' v' hc hc',?_⟩
    simp [eval_append,mul_inv_rev]
inductive ValueDecorates (P : Grammar V T) (φ : T → G) : Tree V T → G → Prop
  | leaf (a : T) : ValueDecorates P φ (.leaf a) (φ a)
  | node (A : V) (ts : List (Tree V T)) (gs : List G) (z : G × G)
      (hz : z ∈ pairImage P φ A) (hw : List.Forall₂ (ValueDecorates P φ) ts gs) :
      ValueDecorates P φ (.node A ts) (z.1 * gs.prod * z.2⁻¹)
theorem decoration_eval (P : Grammar V T) (φ : T → G) (s : Tree V T) (w : List T)
    (h : Decorates P s w) : ValueDecorates P φ s (eval φ w) := by
  cases h with
  | leaf a => simpa [eval] using ValueDecorates.leaf (P := P) (φ := φ) a
  | node A ts ws u v hc hw =>
    have aux (ls : List (Tree V T)) (ms : List (List T)) (hsub : ∀ x ∈ ls, x ∈ ts)
        (hr : List.Forall₂ (Decorates P) ls ms) :
        List.Forall₂ (ValueDecorates P φ) ls (ms.map (eval φ)) := by
      induction hr with
      | nil => exact .nil
      | cons ht htail ih =>
        rename_i t w ls ms
        have hmem := hsub t (by simp)
        exact .cons (decoration_eval P φ t w ht) (ih (fun x hx => hsub x (by simp [hx])))
    rw [eval_append,eval_append,eval_flatten]
    simpa using ValueDecorates.node A ts (ws.map (eval φ)) (eval φ u,(eval φ v)⁻¹)
      (show (eval φ u,(eval φ v)⁻¹) ∈ pairImage P φ A from ⟨u,v,hc,rfl⟩)
      (aux ts ws (fun _ h => h) hw)
termination_by sizeOf s
decreasing_by
  subst s
  exact subtree_size A ts hmem
theorem choose_words (P : Grammar V T) (φ : T → G) (ts : List (Tree V T)) (gs : List G)
    (h : List.Forall₂ (fun t g => ∃ w, Decorates P t w ∧ eval φ w = g) ts gs) :
    ∃ ws : List (List T), List.Forall₂ (Decorates P) ts ws ∧ ws.map (eval φ) = gs := by
  induction h with
  | nil => exact ⟨[],.nil,rfl⟩
  | cons h htail ih =>
    obtain ⟨w,hd,he⟩ := h
    obtain ⟨ws,hr,hgs⟩ := ih
    exact ⟨w::ws,.cons hd hr,by simp [he,hgs]⟩
theorem eval_decoration (P : Grammar V T) (φ : T → G) (s : Tree V T) (g : G)
    (h : ValueDecorates P φ s g) : ∃ w, Decorates P s w ∧ eval φ w = g := by
  cases h with
  | leaf a => exact ⟨[a],.leaf a,by simp [eval]⟩
  | node A ts gs z hz hw =>
    obtain ⟨u,v,hc,rfl⟩ := hz
    have aux (ls : List (Tree V T)) (ms : List G) (hsub : ∀ x ∈ ls, x ∈ ts)
        (hr : List.Forall₂ (ValueDecorates P φ) ls ms) :
        List.Forall₂ (fun t g => ∃ w, Decorates P t w ∧ eval φ w = g) ls ms := by
      induction hr with
      | nil => exact .nil
      | cons ht htail ih =>
        rename_i t g ls ms
        have hmem := hsub t (by simp)
        exact .cons (eval_decoration P φ t g ht) (ih (fun x hx => hsub x (by simp [hx])))
    obtain ⟨ws,hws,hgs⟩ := choose_words P φ ts gs (aux ts gs (fun _ h => h) hw)
    exact ⟨u++ws.flatten++v,.node A ts ws u v hc hws,by simp [eval_append,eval_flatten,hgs,mul_assoc]⟩
termination_by sizeOf s
decreasing_by
  subst s
  exact subtree_size A ts hmem
theorem group_image_exact (P : Grammar V T) (φ : T → G) (A : V) (g : G) :
    (∃ w ∈ language P A, eval φ w = g) ↔
    ∃ s : Tree V T, symbol s = Sum.inl A ∧ valid P s ∧ noRepeat ∅ s ∧ ValueDecorates P φ s g := by
  constructor
  · rintro ⟨w,hw,rfl⟩
    obtain ⟨s,hs,hv,hn,hd⟩ := (skeleton_language P A w).1 hw
    exact ⟨s,hs,hv,hn,decoration_eval P φ s w hd⟩
  · rintro ⟨s,hs,hv,hn,hd⟩
    obtain ⟨w,hw,he⟩ := eval_decoration P φ s g hd
    exact ⟨w,(skeleton_language P A w).2 ⟨s,hs,hv,hn,hw⟩,he⟩
end Benso

#print axioms Benso.eval
#print axioms Benso.eval_append
#print axioms Benso.eval_flatten
#print axioms Benso.pairImage
#print axioms Benso.ValueDecorates
#print axioms Benso.decoration_eval
#print axioms Benso.choose_words
#print axioms Benso.eval_decoration
#print axioms Benso.group_image_exact
