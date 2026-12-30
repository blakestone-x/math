import Mathlib.Tactic

namespace ProbeMatching

inductive Vertex (A E : Type*) (k : ℕ)
  | ref : Fin k → Vertex A E k
  | term : A → Vertex A E k
  | non : E → Fin k → Bool → Vertex A E k
  deriving DecidableEq

open Vertex

abbrev Colour (k : ℕ) := Option (Fin k)

def vertexEquiv (A E : Type*) (k : ℕ) :
    Vertex A E k ≃ (Fin k ⊕ (A ⊕ (E × Fin k × Bool))) where
  toFun
    | ref i => Sum.inl i
    | term v => Sum.inr (Sum.inl v)
    | non e i b => Sum.inr (Sum.inr (e,i,b))
  invFun
    | Sum.inl i => ref i
    | Sum.inr (Sum.inl v) => term v
    | Sum.inr (Sum.inr (e,i,b)) => non e i b
  left_inv := by intro v; cases v <;> rfl
  right_inv := by rintro (i|v|⟨e,i,b⟩) <;> rfl

instance {A E : Type*} [Fintype A] [Fintype E] (k : ℕ) : Fintype (Vertex A E k) :=
  Fintype.ofEquiv _ (vertexEquiv A E k).symm

theorem vertex_count (A E : Type*) [Fintype A] [Fintype E] (k : ℕ) :
    Fintype.card (Vertex A E k)=Fintype.card A+k+2*k*Fintype.card E := by
  rw [Fintype.card_congr (vertexEquiv A E k)]
  simp
  ring

theorem colour_count (k : ℕ) : Fintype.card (Colour k)=k+1 := by simp [Colour]

def endpoint {A E : Type*} (u v : E → A) (e : E) : Bool → A
  | false => u e
  | true => v e

def Adj {A E : Type*} {k : ℕ} (u v : E → A) : Vertex A E k → Vertex A E k → Prop
  | ref i,ref j => i≠j
  | ref j,non _ i _ => j≠i
  | non _ i _,ref j => j≠i
  | term p,non e _ b => p=endpoint u v e b
  | non e _ b,term p => p=endpoint u v e b
  | non e i b,non f j c => e=f ∧ i=j ∧ b≠c
  | _,_ => False

def IsNon {A E : Type*} {k : ℕ} : Vertex A E k → Prop
  | non _ _ _ => True
  | _ => False

def CompleteAdj {A E : Type*} {k : ℕ} (u v : E → A) (a b : Vertex A E k) : Prop :=
  Adj u v a b ∨ (IsNon a ∧ IsNon b ∧ a≠b)

theorem adj_irrefl {A E : Type*} {k : ℕ} (u v : E → A) (a : Vertex A E k) :
    ¬Adj u v a a := by cases a <;> simp [Adj]

theorem adj_symm {A E : Type*} {k : ℕ} (u v : E → A) :
    Symmetric (@Adj A E k u v) := by
  intro a b h
  cases a <;> cases b <;> simp [Adj] at h ⊢
  all_goals tauto

theorem complete_irrefl {A E : Type*} {k : ℕ} (u v : E → A) (a : Vertex A E k) :
    ¬CompleteAdj u v a a := by simp [CompleteAdj,adj_irrefl]

theorem complete_symm {A E : Type*} {k : ℕ} (u v : E → A) :
    Symmetric (@CompleteAdj A E k u v) := by
  intro a b h
  rcases h with h|h
  · exact Or.inl (adj_symm u v h)
  · exact Or.inr ⟨h.2.1,h.1,Ne.symm h.2.2⟩

def Proper {A E : Type*} {k : ℕ} (u v : E → A) (c : Vertex A E k → Colour k) : Prop :=
  ∀ a b, Adj u v a b → c a≠c b

def HProper {A E : Type*} {k : ℕ} (u v : E → A) (c : A → Colour k) : Prop :=
  ∀ e, c (u e)≠c (v e)

theorem ref_injective {A E : Type*} {k : ℕ} {u v : E → A}
    {c : Vertex A E k → Colour k} (hc : Proper u v c) :
    Function.Injective (fun i => c (ref i)) := by
  intro i j he
  by_contra h
  exact hc (ref i) (ref j) h he

/-- Any injective reference palette can be extended to the entire colour set;
    the lone unused colour is the image of none. -/
theorem palette_equiv {k : ℕ} (f : Fin k → Colour k) (hf : Function.Injective f) :
    ∃ e : Colour k ≃ Colour k, ∀ i, e (some i)=f i := by
  classical
  have hns : ¬ Function.Surjective f := by
    intro h
    have hc := Fintype.card_le_of_surjective f h
    simp [Colour] at hc
  unfold Function.Surjective at hns
  push Not at hns
  obtain ⟨d,hd⟩ := hns
  let g : Colour k → Colour k := fun a => match a with
    | none => d
    | some i => f i
  have hg : Function.Injective g := by
    intro a b h
    cases a <;> cases b
    · rfl
    · exact (hd _ h.symm).elim
    · exact (hd _ h).elim
    · exact congrArg some (hf h)
  have hbij : Function.Bijective g :=
    (Fintype.bijective_iff_injective_and_card g).mpr ⟨hg,rfl⟩
  exact ⟨Equiv.ofBijective g hbij,fun i => rfl⟩

theorem normalize_colouring {A E : Type*} {k : ℕ} {u v : E → A}
    {c : Vertex A E k → Colour k} (hc : Proper u v c) :
    ∃ d : Vertex A E k → Colour k, Proper u v d ∧ ∀ i,d (ref i)=some i := by
  obtain ⟨e,he⟩ := palette_equiv _ (ref_injective hc)
  refine ⟨fun a => e.symm (c a),?_,?_⟩
  · intro a b h heq
    exact hc a b h (e.symm.injective heq)
  · intro i
    change e.symm (c (ref i))=some i
    rw [← he,Equiv.symm_apply_apply]

theorem non_palette {A E : Type*} {k : ℕ} {u v : E → A} {c : Vertex A E k → Colour k}
    (hc : Proper u v c) (href : ∀ i,c (ref i)=some i) (e : E) (i : Fin k) (b : Bool) :
    c (non e i b)=none ∨ c (non e i b)=some i := by
  cases h : c (non e i b) with
  | none => exact Or.inl rfl
  | some j =>
    right
    by_contra hne
    have hj : j≠i := fun h => hne (congrArg some h)
    have hh := hc (non e i b) (ref j) (by exact hj)
    rw [h,href] at hh
    exact hh rfl

theorem forward_normalized {A E : Type*} {k : ℕ} {u v : E → A}
    (hk : 0 < k) {c : Vertex A E k → Colour k}
    (hc : Proper u v c) (href : ∀ i,c (ref i)=some i) :
    HProper u v (fun p => c (term p)) := by
  intro e he
  change c (term (u e))=c (term (v e)) at he
  cases h : c (term (u e)) with
  | none =>
    let i : Fin k := ⟨0,hk⟩
    have h1 := hc (non e i false) (term (u e)) rfl
    have h2 := hc (non e i true) (term (v e)) rfl
    have hm := hc (non e i false) (non e i true) (by simp [Adj])
    rw [h] at h1
    rw [← he,h] at h2
    have ha := (non_palette hc href e i false).resolve_left h1
    have hb := (non_palette hc href e i true).resolve_left h2
    exact hm (ha.trans hb.symm)
  | some i =>
    have h1 := hc (non e i false) (term (u e)) rfl
    have h2 := hc (non e i true) (term (v e)) rfl
    have hm := hc (non e i false) (non e i true) (by simp [Adj])
    rw [h] at h1
    rw [← he,h] at h2
    have ha := (non_palette hc href e i false).resolve_right h1
    have hb := (non_palette hc href e i true).resolve_right h2
    exact hm (ha.trans hb.symm)

theorem forward {A E : Type*} {k : ℕ} {u v : E → A} (hk : 0 < k) :
    (∃ c, Proper (k:=k) u v c) → ∃ c, HProper (k:=k) u v c := by
  rintro ⟨c,hc⟩
  obtain ⟨d,hd,href⟩ := normalize_colouring hc
  exact ⟨_,forward_normalized hk hd href⟩

def leftColour {k : ℕ} (i : Fin k) (a b : Colour k) : Colour k :=
  if a=some i then none else if a=none then some i else if b=some i then some i else none

def rightColour {k : ℕ} (i : Fin k) (a b : Colour k) : Colour k :=
  if leftColour i a b=none then some i else none

theorem local_palette {k : ℕ} (i : Fin k) (a b : Colour k) (h : a≠b) :
    (leftColour i a b=none ∨ leftColour i a b=some i) ∧
    (rightColour i a b=none ∨ rightColour i a b=some i) ∧
    leftColour i a b≠a ∧ rightColour i a b≠b ∧ leftColour i a b≠rightColour i a b := by
  by_cases ha : a=some i
  · subst a
    simp [leftColour,rightColour,h]
  · by_cases h0 : a=none
    · subst a
      simp [leftColour,rightColour,h]
    · by_cases hb : b=some i
      · subst b
        simp [leftColour,rightColour,ha,h0,Ne.symm ha]
      · simp [leftColour,rightColour,ha,h0,hb,Ne.symm h0,Ne.symm hb]

def extension {A E : Type*} {k : ℕ} (u v : E → A) (c : A → Colour k) : Vertex A E k → Colour k
  | ref i => some i
  | term p => c p
  | non e i false => leftColour i (c (u e)) (c (v e))
  | non e i true => rightColour i (c (u e)) (c (v e))

theorem extension_ref {A E : Type*} {k : ℕ} (u v : E → A) (c : A → Colour k)
    (j : Fin k) (e : E) (i : Fin k) (b : Bool) (hij : j≠i) (hc : HProper u v c) :
    extension u v c (ref j)≠extension u v c (non e i b) := by
  have h := local_palette i (c (u e)) (c (v e)) (hc e)
  cases b
  · rcases h.1 with hv|hv <;> simp [extension,hv,hij]
  · rcases h.2.1 with hv|hv <;> simp [extension,hv,hij]

theorem extension_term {A E : Type*} {k : ℕ} (u v : E → A) (c : A → Colour k)
    (e : E) (i : Fin k) (b : Bool) (hc : HProper u v c) :
    extension u v c (non e i b)≠extension u v c (term (endpoint u v e b)) := by
  have h := local_palette i (c (u e)) (c (v e)) (hc e)
  cases b
  · exact h.2.2.1
  · exact h.2.2.2.1

theorem extension_proper {A E : Type*} {k : ℕ} (u v : E → A) (c : A → Colour k) (hc : HProper u v c) :
    Proper u v (extension u v c) := by
  intro a b h
  cases a <;> cases b <;> simp [Adj] at h
  · simpa [extension] using h
  · exact extension_ref _ _ _ _ _ _ _ h hc
  · subst_vars; exact Ne.symm (extension_term _ _ _ _ _ _ hc)
  · exact Ne.symm (extension_ref _ _ _ _ _ _ _ h hc)
  · subst_vars; exact extension_term _ _ _ _ _ _ hc
  · rcases h with ⟨rfl,rfl,hb⟩
    rename_i e i b d
    have hh := local_palette i (c (u e)) (c (v e)) (hc e)
    cases b <;> cases d
    · exact (hb rfl).elim
    · exact hh.2.2.2.2
    · exact Ne.symm hh.2.2.2.2
    · exact (hb rfl).elim

theorem colouring_equivalence {A E : Type*} {k : ℕ} (u v : E → A) (hk : 0 < k) :
    (∃ c, Proper (k:=k) u v c) ↔ ∃ c, HProper (k:=k) u v c :=
  ⟨forward hk,fun ⟨c,hc⟩ => ⟨extension u v c,extension_proper u v c hc⟩⟩

theorem matching_non {A E : Type*} {k : ℕ} (u v : E → A)
    (e : E) (i : Fin k) (b : Bool) (w : Vertex A E k) (hw : IsNon w) :
    Adj u v (non e i b) w ↔ w=non e i (!b) := by
  cases w with
  | ref j => contradiction
  | term p => contradiction
  | non f j c =>
    simp only [Adj,Vertex.non.injEq]
    constructor
    · rintro ⟨rfl,rfl,hbc⟩
      refine ⟨rfl,rfl,?_⟩
      cases b <;> cases c <;> simp_all
    · rintro ⟨rfl,rfl,rfl⟩
      exact ⟨rfl,rfl,by cases b <;> decide⟩

theorem probe_edges {A E : Type*} {k : ℕ} (u v : E → A) (a b : Vertex A E k)
    (ha : ¬IsNon a) (hb : ¬IsNon b) :
    Adj u v a b ↔ ∃ i j : Fin k, a=ref i ∧ b=ref j ∧ i≠j := by
  cases a <;> cases b <;> simp [Adj,IsNon] at ha hb ⊢

theorem completion_only_non {A E : Type*} {k : ℕ} (u v : E → A) (a b : Vertex A E k)
    (h : ¬(IsNon a ∧ IsNon b)) : CompleteAdj u v a b ↔ Adj u v a b := by
  constructor
  · rintro (h'|h')
    · exact h'
    · exact (h ⟨h'.1,h'.2.1⟩).elim
  · exact Or.inl

theorem completion_clique {A E : Type*} {k : ℕ} (u v : E → A) (a b : Vertex A E k)
    (ha : IsNon a) (hb : IsNon b) (hne : a≠b) : CompleteAdj u v a b :=
  Or.inr ⟨ha,hb,hne⟩

theorem completion_probe_edges {A E : Type*} {k : ℕ} (u v : E → A) (a b : Vertex A E k)
    (ha : ¬IsNon a) (hb : ¬IsNon b) :
    CompleteAdj u v a b ↔ ∃ i j : Fin k, a=ref i ∧ b=ref j ∧ i≠j := by
  rw [completion_only_non u v a b (by tauto)]
  exact probe_edges u v a b ha hb

theorem missing_reference {A E : Type*} {k : ℕ} (u v : E → A)
    (e : E) (i j : Fin k) (b : Bool) :
    CompleteAdj u v (non e i b) (ref j) ↔ j≠i := by simp [CompleteAdj,Adj,IsNon]

theorem non_dominates_completed_edge {A E : Type*} {k : ℕ} (u v : E → A)
    (a b c : Vertex A E k) (hc : IsNon c) (hca : c≠a) (hcb : c≠b)
    (hab : CompleteAdj u v a b) : CompleteAdj u v c a ∨ CompleteAdj u v c b := by
  by_cases ha : IsNon a
  · exact Or.inl (completion_clique u v c a hc ha hca)
  by_cases hb : IsNon b
  · exact Or.inr (completion_clique u v c b hc hb hcb)
  obtain ⟨i,j,rfl,rfl,hij⟩ := (completion_probe_edges u v a b ha hb).mp hab
  cases c with
  | ref j => contradiction
  | term p => contradiction
  | non e l w =>
    rw [missing_reference,missing_reference]
    by_cases h : i=l
    · exact Or.inr (fun he => hij (h.trans he.symm))
    · exact Or.inl h

def InducedTwoP2 {V : Type*} (g : V → V → Prop) (a b c d : V) : Prop :=
  a≠b ∧ a≠c ∧ a≠d ∧ b≠c ∧ b≠d ∧ c≠d ∧
    g a b ∧ g c d ∧ ¬g a c ∧ ¬g a d ∧ ¬g b c ∧ ¬g b d

theorem completion_no_twoP2 {A E : Type*} {k : ℕ} (u v : E → A)
    (a b c d : Vertex A E k) : ¬InducedTwoP2 (CompleteAdj u v) a b c d := by
  rintro ⟨hab,hac,had,hbc,hbd,hcd,heab,hecd,hnac,hnad,hnbc,hnbd⟩
  by_cases ha : IsNon a
  · rcases non_dominates_completed_edge u v c d a ha hac had hecd with h|h
    · exact hnac h
    · exact hnad h
  by_cases hb : IsNon b
  · rcases non_dominates_completed_edge u v c d b hb hbc hbd hecd with h|h
    · exact hnbc h
    · exact hnbd h
  by_cases hc : IsNon c
  · rcases non_dominates_completed_edge u v a b c hc (Ne.symm hac) (Ne.symm hbc) heab with h|h
    · exact hnac (complete_symm u v h)
    · exact hnbc (complete_symm u v h)
  by_cases hd : IsNon d
  · rcases non_dominates_completed_edge u v a b d hd (Ne.symm had) (Ne.symm hbd) heab with h|h
    · exact hnad (complete_symm u v h)
    · exact hnbd (complete_symm u v h)
  obtain ⟨i,j,rfl,rfl,hij⟩ := (completion_probe_edges u v a b ha hb).mp heab
  obtain ⟨l,p,rfl,rfl,hlp⟩ := (completion_probe_edges u v c d hc hd).mp hecd
  exact hnac (Or.inl (fun h => hac (congrArg ref h)))

def InducedP5 {V : Type*} (g : V → V → Prop) (p : Fin 5 → V) : Prop :=
  Function.Injective p ∧ ∀ i j : Fin 5, i < j → (g (p i) (p j) ↔ j.val=i.val+1)

theorem completion_no_p5 {A E : Type*} {k : ℕ} (u v : E → A) (p : Fin 5 → Vertex A E k) :
    ¬InducedP5 (CompleteAdj u v) p := by
  rintro ⟨hinj,h⟩
  apply completion_no_twoP2 u v (p 0) (p 1) (p 3) (p 4)
  refine ⟨fun he => ?_,fun he => ?_,fun he => ?_,fun he => ?_,fun he => ?_,fun he => ?_,?_,?_,?_,?_,?_,?_⟩
  · have hh := hinj he; omega
  · have hh := hinj he; omega
  · have hh := hinj he; omega
  · have hh := hinj he; omega
  · have hh := hinj he; omega
  · have hh := hinj he; omega
  · exact (h 0 1 (by decide)).2 rfl
  · exact (h 3 4 (by decide)).2 rfl
  · intro hh; have ht := (h 0 3 (by decide)).1 hh; omega
  · intro hh; have ht := (h 0 4 (by decide)).1 hh; omega
  · intro hh; have ht := (h 1 3 (by decide)).1 hh; omega
  · intro hh; have ht := (h 1 4 (by decide)).1 hh; omega

noncomputable def degree {A E : Type*} [Fintype A] [Fintype E] {k : ℕ} (u v : E → A)
    (a : Vertex A E k) : ℕ := by
  classical
  exact ∑ w : Vertex A E k, (if Adj u v a w then 1 else 0)

theorem degree_non {A E : Type*} [Fintype A] [Fintype E] {k : ℕ}
    (u v : E → A) (e : E) (i : Fin k) (b : Bool) :
    degree u v (non e i b)=k+1 := by
  classical
  unfold degree
  rw [← (vertexEquiv A E k).symm.sum_comp]
  rw [Fintype.sum_sum_type,Fintype.sum_sum_type]
  have h1 : (∑ j : Fin k, (if Adj u v (non e i b) ((vertexEquiv A E k).symm (Sum.inl j)) then 1 else 0 : ℕ))=k-1 := by
    have hA (j : Fin k) : Adj u v (non e i b) ((vertexEquiv A E k).symm (Sum.inl j)) ↔ j≠i := Iff.rfl
    simp only [hA]
    rw [← Finset.card_filter]
    have hh : (Finset.univ.filter fun j : Fin k => j≠i)=Finset.univ.erase i := by ext j; simp
    rw [hh,Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ,Fintype.card_fin]
  have h2 : (∑ a : A, (if Adj u v (non e i b) ((vertexEquiv A E k).symm (Sum.inr (Sum.inl a))) then 1 else 0 : ℕ))=1 := by
    change (∑ a : A, (if a=endpoint u v e b then 1 else 0 : ℕ))=1
    rw [Finset.sum_eq_single (endpoint u v e b)] <;> simp_all
  have h3 : (∑ w : E × Fin k × Bool, (if Adj u v (non e i b) ((vertexEquiv A E k).symm (Sum.inr (Sum.inr w))) then 1 else 0 : ℕ))=1 := by
    rw [Finset.sum_eq_single (e,i,!b)]
    · simp [vertexEquiv,Adj]
    · intro w _ hne
      rcases w with ⟨f,j,c⟩
      have h : ¬ (e=f ∧ i=j ∧ b≠c) := by
        rintro ⟨rfl,rfl,hbc⟩
        apply hne
        congr 2
        cases b <;> cases c <;> simp_all
      simp [vertexEquiv,Adj,h]
    · simp
  rw [h1,h2,h3]
  have hk := i.isLt
  omega

/-- Canonically orient each edge once using the finite input's index labels. -/
noncomputable def Edge {A : Type*} [Fintype A] (H : A → A → Prop) :=
  {p : A×A // H p.1 p.2 ∧ (Fintype.equivFin A p.1).val < (Fintype.equivFin A p.2).val}

noncomputable instance {A : Type*} [Fintype A] (H : A → A → Prop) : Fintype (Edge H) := by
  classical
  unfold Edge
  infer_instance

def source {A : Type*} [Fintype A] {H : A → A → Prop} (e : Edge H) : A := e.val.1

def target {A : Type*} [Fintype A] {H : A → A → Prop} (e : Edge H) : A := e.val.2

def GraphColouring {A : Type*} (H : A → A → Prop) {k : ℕ} (c : A → Colour k) : Prop :=
  ∀ a b, H a b → c a≠c b

theorem graph_colouring_iff {A : Type*} [Fintype A] (H : A → A → Prop)
    (hsym : Symmetric H) (hirr : Std.Irrefl H) {k : ℕ} (c : A → Colour k) :
    GraphColouring H c ↔ HProper (source (H:=H)) target c := by
  constructor
  · intro h e
    exact h _ _ e.property.1
  · intro h a b hab
    have hne : a≠b := fun he => by subst b; exact hirr.irrefl a hab
    have he : (Fintype.equivFin A a).val≠(Fintype.equivFin A b).val := fun he =>
      hne ((Fintype.equivFin A).injective (Fin.ext he))
    rcases lt_or_gt_of_ne he with hl|hl
    · let e : Edge H := ⟨(a,b),hab,hl⟩
      exact h e
    · let e : Edge H := ⟨(b,a),hsym hab,hl⟩
      exact Ne.symm (h e)

theorem actual_reduction {A : Type*} [Fintype A] (H : A → A → Prop)
    (hsym : Symmetric H) (hirr : Std.Irrefl H) (k : ℕ) (hk : 2 ≤ k) :
    let u : Edge H → A := source
    let v : Edge H → A := target
    ((∃ c : A → Colour k, GraphColouring H c) ↔ ∃ c, Proper (k:=k) u v c) ∧
    Fintype.card (Vertex A (Edge H) k)=Fintype.card A+k+2*k*Fintype.card (Edge H) ∧
    (∀ e : Edge H, ∀ i : Fin k, ∀ b : Bool, degree u v (non e i b)=k+1) ∧
    (∀ e : Edge H, ∀ i : Fin k, ∀ b : Bool, ∀ w : Vertex A (Edge H) k,
      IsNon w → (Adj u v (non e i b) w ↔ w=non e i (!b))) ∧
    (∀ a b : Vertex A (Edge H) k, ¬IsNon a → ¬IsNon b →
      (Adj u v a b ↔ ∃ i j : Fin k, a=ref i ∧ b=ref j ∧ i≠j)) ∧
    (∀ a b : Vertex A (Edge H) k, ¬(IsNon a ∧ IsNon b) →
      (CompleteAdj u v a b ↔ Adj u v a b)) ∧
    (∀ a b : Vertex A (Edge H) k, IsNon a → IsNon b → a≠b → CompleteAdj u v a b) ∧
    (∀ a b c d : Vertex A (Edge H) k, ¬InducedTwoP2 (CompleteAdj u v) a b c d) ∧
    (∀ p : Fin 5 → Vertex A (Edge H) k, ¬InducedP5 (CompleteAdj u v) p) := by
  dsimp
  refine ⟨?_,vertex_count _ _ _,degree_non _ _,matching_non _ _,probe_edges _ _,
    completion_only_non _ _,completion_clique _ _,completion_no_twoP2 _ _,completion_no_p5 _ _⟩
  have hh : (∃ c : A → Colour k, GraphColouring H c) ↔ ∃ c : A → Colour k, HProper (source (H:=H)) target c := by
    constructor
    · rintro ⟨c,hc⟩
      exact ⟨c,(graph_colouring_iff H hsym hirr c).mp hc⟩
    · rintro ⟨c,hc⟩
      exact ⟨c,(graph_colouring_iff H hsym hirr c).mpr hc⟩
  exact hh.trans (colouring_equivalence _ _ (by omega)).symm

theorem original_ref_neighbor {A E : Type*} {k : ℕ} (u v : E → A)
    (e : E) (i j : Fin k) (b : Bool) :
    Adj u v (non e i b) (ref j) ↔ j≠i := Iff.rfl

theorem original_terminal_neighbor {A E : Type*} {k : ℕ} (u v : E → A)
    (e : E) (i : Fin k) (b : Bool) (p : A) :
    Adj u v (non e i b) (term p) ↔ p=endpoint u v e b := Iff.rfl

/-- Ordinary K-colourability, with no lists or precolouring. -/
def FinColourable {V : Type*} (g : V → V → Prop) (K : ℕ) : Prop :=
  ∃ c : V → Fin K, ∀ a b, g a b → c a≠c b

noncomputable def colourEquiv (k : ℕ) : Colour k ≃ Fin (k+1) :=
  Fintype.equivOfCardEq (by rw [colour_count,Fintype.card_fin])

theorem ordinary_colour_equiv {V : Type*} (g : V → V → Prop) (k : ℕ) :
    FinColourable g (k+1) ↔ ∃ c : V → Colour k, ∀ a b, g a b → c a≠c b := by
  constructor
  · rintro ⟨c,hc⟩
    exact ⟨fun a => (colourEquiv k).symm (c a),fun a b h he => hc a b h ((colourEquiv k).symm.injective he)⟩
  · rintro ⟨c,hc⟩
    exact ⟨fun a => colourEquiv k (c a),fun a b h he => hc a b h ((colourEquiv k).injective he)⟩

theorem ordinary_k_colouring_reduction {A : Type*} [Fintype A] (H : A → A → Prop)
    (hsym : Symmetric H) (hirr : Std.Irrefl H) (K : ℕ) (hK : 3 ≤ K) :
    FinColourable H K ↔ FinColourable (@Adj A (Edge H) (K-1) source target) K := by
  have h : K-1+1=K := by omega
  have hh := (actual_reduction H hsym hirr (K-1) (by omega)).1
  have ha := ordinary_colour_equiv H (K-1)
  have hb := ordinary_colour_equiv (@Adj A (Edge H) (K-1) source target) (K-1)
  rw [h] at ha hb
  exact ha.trans (hh.trans hb.symm)

theorem exact_added_edge {A E : Type*} {k : ℕ} (u v : E → A) (a b : Vertex A E k) :
    CompleteAdj u v a b ∧ ¬Adj u v a b ↔
      IsNon a ∧ IsNon b ∧ a≠b ∧ ¬Adj u v a b := by
  unfold CompleteAdj
  tauto

theorem reference_neighbour_count {A E : Type*} {k : ℕ} (u v : E → A)
    (e : E) (i : Fin k) (b : Bool) :
    (Finset.univ.erase i).card=k-1 ∧ ∀ j : Fin k,
      j∈Finset.univ.erase i ↔ Adj u v (non e i b) (ref j) := by
  refine ⟨by rw [Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ,Fintype.card_fin],?_⟩
  intro j
  simp [Adj]

theorem input_edge_oriented_once {A : Type*} [Fintype A] (H : A → A → Prop)
    (hsym : Symmetric H) (hirr : Std.Irrefl H) (a b : A) (hab : H a b) :
    ∃! e : Edge H, (source e=a ∧ target e=b) ∨ (source e=b ∧ target e=a) := by
  have hne : a≠b := fun h => by subst b; exact hirr.irrefl a hab
  have he : (Fintype.equivFin A a).val≠(Fintype.equivFin A b).val := fun he =>
    hne ((Fintype.equivFin A).injective (Fin.ext he))
  rcases lt_or_gt_of_ne he with hl|hl
  · let e : Edge H := ⟨(a,b),hab,hl⟩
    refine ⟨e,Or.inl ⟨rfl,rfl⟩,?_⟩
    intro f hf
    rcases hf with h|h
    · apply Subtype.ext
      exact Prod.ext h.1 h.2
    · have hh := f.property.2
      change (Fintype.equivFin A (source f)).val < (Fintype.equivFin A (target f)).val at hh
      rw [h.1,h.2] at hh
      omega
  · let e : Edge H := ⟨(b,a),hsym hab,hl⟩
    refine ⟨e,Or.inr ⟨rfl,rfl⟩,?_⟩
    intro f hf
    rcases hf with h|h
    · have hh := f.property.2
      change (Fintype.equivFin A (source f)).val < (Fintype.equivFin A (target f)).val at hh
      rw [h.1,h.2] at hh
      omega
    · apply Subtype.ext
      exact Prod.ext h.1 h.2

#print axioms vertex_count
#print axioms colour_count
#print axioms adj_irrefl
#print axioms adj_symm
#print axioms complete_irrefl
#print axioms complete_symm
#print axioms ref_injective
#print axioms palette_equiv
#print axioms normalize_colouring
#print axioms non_palette
#print axioms forward_normalized
#print axioms forward
#print axioms local_palette
#print axioms extension_ref
#print axioms extension_term
#print axioms extension_proper
#print axioms colouring_equivalence
#print axioms matching_non
#print axioms probe_edges
#print axioms completion_only_non
#print axioms completion_clique
#print axioms completion_probe_edges
#print axioms missing_reference
#print axioms non_dominates_completed_edge
#print axioms completion_no_twoP2
#print axioms completion_no_p5
#print axioms degree_non
#print axioms graph_colouring_iff
#print axioms actual_reduction
#print axioms original_ref_neighbor
#print axioms original_terminal_neighbor
#print axioms ordinary_colour_equiv
#print axioms ordinary_k_colouring_reduction
#print axioms exact_added_edge
#print axioms reference_neighbour_count
#print axioms input_edge_oriented_once

end ProbeMatching
