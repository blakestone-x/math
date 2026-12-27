import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Finset.Image
import Mathlib.Tactic
namespace DualIncidence
set_option linter.unusedSectionVars false
variable {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V] [DecidableEq E]
abbrev Node (V E : Type*) := E ⊕ (V ⊕ V)
abbrev Bag (V : Type*) := Unit ⊕ (V ⊕ V)
def p (f : E) : Node V E := Sum.inl f
def d (x : V) : Node V E := Sum.inr (Sum.inl x)
def e (x : V) : Node V E := Sum.inr (Sum.inr x)
def P : Bag V := Sum.inl ()
def L (x : V) : Bag V := Sum.inr (Sum.inl x)
def Q (x : V) : Bag V := Sum.inr (Sum.inr x)

def inc (ends : E → Finset V) (x : V) : Finset E :=
  Finset.univ.filter (fun f => x∈ends f)
def degree (ends : E → Finset V) (F : Finset E) (x : V) :=
  (F.filter (fun f => x∈ends f)).card

def K (ends : E → Finset V) : Bag V → Finset (Node V E)
  | Sum.inl _ => Finset.univ.image p
  | Sum.inr (Sum.inl x) => insert (d x) ((inc ends x).image p)
  | Sum.inr (Sum.inr x) => {d x,e x}

@[simp] theorem p_P (ends : E → Finset V) (f : E) : p f ∈ K ends P := by
  exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
@[simp] theorem d_P (ends : E → Finset V) (x : V) : d x ∉ K ends P := by
  simp [K,P,p,d]
@[simp] theorem e_P (ends : E → Finset V) (x : V) : e x ∉ K ends P := by
  simp [K,P,p,e]
@[simp] theorem p_L (ends : E → Finset V) (f : E) (x : V) :
    p f ∈ K ends (L x) ↔ x∈ends f := by
  simp [K,L,p,d,inc]
@[simp] theorem d_L (ends : E → Finset V) (x y : V) :
    d x ∈ K ends (L y) ↔ x=y := by simp [K,L,p,d]
@[simp] theorem e_L (ends : E → Finset V) (x y : V) : e x ∉ K ends (L y) := by
  simp [K,L,p,d,e]
@[simp] theorem p_Q (ends : E → Finset V) (f : E) (x : V) : p f ∉ K ends (Q x) := by
  simp [K,Q,p,d,e]
@[simp] theorem d_Q (ends : E → Finset V) (x y : V) :
    d x ∈ K ends (Q y) ↔ x=y := by simp [K,Q,d,e]
@[simp] theorem e_Q (ends : E → Finset V) (x y : V) :
    e x ∈ K ends (Q y) ↔ x=y := by simp [K,Q,d,e]

def Adj (ends : E → Finset V) (u v : Node V E) : Prop :=
  u≠v ∧ ∃ b, u∈K ends b ∧ v∈K ends b

def Clique (ends : E → Finset V) (S : Finset (Node V E)) : Prop :=
  ∀ u∈S, ∀ v∈S, u≠v → Adj ends u v

def MaxClique (ends : E → Finset V) (S : Finset (Node V E)) : Prop :=
  Clique ends S ∧ ∀ T, Clique ends T → S⊆T → T=S

theorem bag_clique (ends : E → Finset V) (b : Bag V) : Clique ends (K ends b) :=
  fun _ hu _ hv hne => ⟨hne,b,hu,hv⟩

theorem bag_cases (b : Bag V) : b=P ∨ (∃ x, b=L x) ∨ ∃ x, b=Q x := by
  rcases b with ⟨⟩|⟨x|x⟩
  · exact Or.inl rfl
  · exact Or.inr (Or.inl ⟨x,rfl⟩)
  · exact Or.inr (Or.inr ⟨x,rfl⟩)

theorem node_cases (u : Node V E) : (∃ f, u=p f) ∨ (∃ x, u=d x) ∨ ∃ x, u=e x := by
  rcases u with f|⟨x|x⟩
  · exact Or.inl ⟨f,rfl⟩
  · exact Or.inr (Or.inl ⟨x,rfl⟩)
  · exact Or.inr (Or.inr ⟨x,rfl⟩)

theorem leaf_bag_unique (ends : E → Finset V) (x : V) (b : Bag V)
    (he : e x ∈ K ends b) : b=Q x := by
  rcases bag_cases b with rfl|⟨y,rfl⟩|⟨y,rfl⟩
  · simp at he
  · simp at he
  · have h := (e_Q ends x y).mp he
    rw [h]

theorem clique_contained (ends : E → Finset V) (S : Finset (Node V E))
    (hc : Clique ends S) : ∃ b, S⊆K ends b := by
  classical
  by_cases hleaf : ∃ x, e x ∈ S
  · obtain ⟨x,hx⟩ := hleaf
    refine ⟨Q x,?_⟩
    intro z hz
    by_cases he : z=e x
    · rw [he]; simp
    · obtain ⟨_,b,heb,hzb⟩ := hc (e x) hx z hz (Ne.symm he)
      rwa [leaf_bag_unique ends x b heb] at hzb
  · by_cases hdummy : ∃ x, d x ∈ S
    · obtain ⟨x,hx⟩ := hdummy
      refine ⟨L x,?_⟩
      intro z hz
      by_cases he : z=d x
      · rw [he]; simp
      · obtain ⟨_,b,hdb,hzb⟩ := hc (d x) hx z hz (Ne.symm he)
        rcases bag_cases b with rfl|⟨y,rfl⟩|⟨y,rfl⟩
        · simp at hdb
        · have hxy := (d_L ends x y).mp hdb
          rwa [←hxy] at hzb
        · have hxy := (d_Q ends x y).mp hdb
          rw [←hxy] at hzb
          rcases node_cases z with ⟨f,rfl⟩|⟨v,rfl⟩|⟨v,rfl⟩
          · simp at hzb
          · simp at hzb
            exact (he (congrArg d hzb)).elim
          · exact (hleaf ⟨v,hz⟩).elim
    · refine ⟨P,?_⟩
      intro z hz
      rcases node_cases z with ⟨f,rfl⟩|⟨v,rfl⟩|⟨v,rfl⟩
      · simp
      · exact (hdummy ⟨v,hz⟩).elim
      · exact (hleaf ⟨v,hz⟩).elim

def InputGood (ends : E → Finset V) : Prop :=
  (∃ _f : E, True) ∧ (∀ x, ∃ f, x∈ends f) ∧ (∀ x, ∃ f, x∉ends f)

theorem good_from_min_degree (ends : E → Finset V) (hV : Nonempty V)
    (hcard : ∀ f, (ends f).card=2) (hinj : Function.Injective ends)
    (hdeg : ∀ x, 2≤(inc ends x).card) : InputGood ends := by
  have hin (x : V) : ∃ f, x∈ends f := by
    obtain ⟨f,hf⟩ := Finset.card_pos.mp (show 0<(inc ends x).card by have := hdeg x; omega)
    exact ⟨f,(Finset.mem_filter.mp hf).2⟩
  constructor
  · obtain ⟨x⟩ := hV
    obtain ⟨f,_⟩ := hin x
    exact ⟨f,trivial⟩
  · refine ⟨hin,?_⟩
    intro x
    obtain ⟨f,hf⟩ := hin x
    obtain ⟨u,v,huv,he⟩ := Finset.card_eq_two.mp (hcard f)
    rw [he] at hf
    simp at hf
    obtain ⟨y,hy,hyne⟩ : ∃ y, y∈ends f ∧ y≠x := by
      rcases hf with rfl|rfl
      · exact ⟨v,by simp [he],huv.symm⟩
      · exact ⟨u,by simp [he],huv⟩
    have hmem : f∈inc ends y := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hy⟩
    have hnon : ((inc ends y).erase f).Nonempty := by
      apply Finset.card_pos.mp
      rw [Finset.card_erase_of_mem hmem]
      have := hdeg y
      omega
    obtain ⟨g,hg⟩ := hnon
    have hgf := (Finset.mem_erase.mp hg).1
    have hyg := (Finset.mem_filter.mp (Finset.mem_of_mem_erase hg)).2
    refine ⟨g,?_⟩
    intro hxg
    have he1 : ({x,y}:Finset V)⊆ends f := by
      intro z hz
      have hxf : x∈ends f := by
        rw [he]
        simp [hf]
      simp at hz
      rcases hz with rfl|rfl <;> assumption
    have he2 : ({x,y}:Finset V)⊆ends g := by
      intro z hz
      simp at hz
      rcases hz with rfl|rfl <;> assumption
    have hpair : ({x,y}:Finset V).card=2 := by simp [Finset.card_insert_of_notMem,Ne.symm hyne]
    have hF := Finset.eq_of_subset_of_card_le he1 (by rw [hcard f,hpair])
    have hG := Finset.eq_of_subset_of_card_le he2 (by rw [hcard g,hpair])
    exact hgf (hinj (hG.symm.trans hF))

theorem bags_nonsubset (ends : E → Finset V) (hg : InputGood ends)
    (a b : Bag V) (hsub : K ends a ⊆ K ends b) : a=b := by
  rcases bag_cases a with rfl|⟨x,rfl⟩|⟨x,rfl⟩ <;>
    rcases bag_cases b with rfl|⟨y,rfl⟩|⟨y,rfl⟩
  · rfl
  · obtain ⟨f,hf⟩ := hg.2.2 y
    have hh := hsub (p_P ends f)
    exact (hf ((p_L ends f y).mp hh)).elim
  · obtain ⟨f,_⟩ := hg.1
    have hh := hsub (p_P ends f)
    simp at hh
  · have hh := hsub ((d_L ends x x).mpr rfl)
    simp at hh
  · have hh := (d_L ends x y).mp (hsub ((d_L ends x x).mpr rfl))
    rw [hh]
  · obtain ⟨f,hf⟩ := hg.2.1 x
    have hh := hsub ((p_L ends f x).mpr hf)
    simp at hh
  · have hh := hsub ((e_Q ends x x).mpr rfl)
    simp at hh
  · have hh := hsub ((e_Q ends x x).mpr rfl)
    simp at hh
  · have hh := (e_Q ends x y).mp (hsub ((e_Q ends x x).mpr rfl))
    rw [hh]

theorem exact_max_cliques (ends : E → Finset V) (hg : InputGood ends) (S : Finset (Node V E)) :
    MaxClique ends S ↔ ∃ b, S=K ends b := by
  constructor
  · intro hS
    obtain ⟨b,hb⟩ := clique_contained ends S hS.1
    exact ⟨b,(hS.2 _ (bag_clique ends b) hb).symm⟩
  · rintro ⟨b,rfl⟩
    refine ⟨bag_clique ends b,?_⟩
    intro T hT hsub
    obtain ⟨a,ha⟩ := clique_contained ends T hT
    have he := bags_nonsubset ends hg b a (hsub.trans ha)
    subst a
    exact Finset.Subset.antisymm ha hsub

def Hits (ends : E → Finset V) (S : Finset (Node V E)) : Prop :=
    ∀ b, ∃ z∈S, z∈K ends b
def Minimal (ends : E → Finset V) (S : Finset (Node V E)) : Prop :=
    Hits ends S ∧ ∀ z∈S, ¬Hits ends (S.erase z)
def Witness (ends : E → Finset V) (S : Finset (Node V E)) (z : Node V E) (b : Bag V) :=
    z∈K ends b ∧ ∀ u∈S, u∈K ends b → u=z

theorem hit_max_cliques (ends : E → Finset V) (hg : InputGood ends) (S : Finset (Node V E)) :
    Hits ends S ↔ ∀ K', MaxClique ends K' → ∃ z∈S, z∈K' := by
  constructor
  · intro h K' hk
    obtain ⟨b,rfl⟩ := (exact_max_cliques ends hg K').mp hk
    exact h b
  · intro h b
    exact h _ ((exact_max_cliques ends hg _).mpr ⟨b,rfl⟩)

theorem minimal_witness (ends : E → Finset V) (S : Finset (Node V E)) :
    Minimal ends S ↔ Hits ends S ∧ ∀ z∈S, ∃ b, Witness ends S z b := by
  classical
  constructor
  · intro h
    refine ⟨h.1,?_⟩
    intro z hz
    have hn := h.2 z hz
    unfold Hits at hn
    push Not at hn
    obtain ⟨b,hb⟩ := hn
    obtain ⟨u,hu,huk⟩ := h.1 b
    have he : u=z := by
      by_contra hne
      exact hb u (Finset.mem_erase.mpr ⟨hne,hu⟩) huk
    subst u
    refine ⟨b,huk,?_⟩
    intro v hv hvk
    by_contra hne
    exact hb v (Finset.mem_erase.mpr ⟨hne,hv⟩) hvk
  · intro h
    refine ⟨h.1,?_⟩
    intro z hz herase
    obtain ⟨b,hb⟩ := h.2 z hz
    obtain ⟨u,hu,huk⟩ := herase b
    exact (Finset.mem_erase.mp hu).1 (hb.2 u (Finset.mem_of_mem_erase hu) huk)

def selected (S : Finset (Node V E)) : Finset E :=
  Finset.univ.filter (fun f => p f ∈ S)

@[simp] theorem mem_selected (S : Finset (Node V E)) (f : E) :
    f∈selected S ↔ p f∈S := by simp [selected]

def PairOne (S : Finset (Node V E)) : Prop :=
    ∀ x, (d x∈S ∧ e x∉S) ∨ (d x∉S ∧ e x∈S)

theorem minimal_one_pair (ends : E → Finset V) (S : Finset (Node V E)) (h : Minimal ends S) :
    PairOne S := by
  intro x
  obtain ⟨u,hu,huk⟩ := h.1 (Q x)
  have hno : ¬(d x∈S ∧ e x∈S) := by
    intro hh
    obtain ⟨b,hb⟩ := ((minimal_witness ends S).mp h).2 (e x) hh.2
    have he := leaf_bag_unique ends x b hb.1
    subst b
    have heq := hb.2 (d x) hh.1 ((d_Q ends x x).mpr rfl)
    simp [d,e] at heq
  have hhit : d x∈S ∨ e x∈S := by
    simp [K,Q] at huk
    rcases huk with rfl|rfl
    · exact Or.inl hu
    · exact Or.inr hu
  tauto

def choicePair (S : Finset (Node V E)) (x : V) : Node V E :=
    if d x∈S then d x else e x

theorem choicePair_injective (S : Finset (Node V E)) : Function.Injective (choicePair S) := by
  intro x y he
  unfold choicePair at he
  split at he <;> split at he <;> simp [d,e] at he <;> exact he

theorem cardinal_exact (S : Finset (Node V E)) (h : PairOne S) :
    S.card = Fintype.card V+(selected S).card := by
  let C : Finset (Node V E) := (selected S).image p
  let X : Finset (Node V E) := (Finset.univ : Finset V).image (choicePair S)
  have hc : S=C∪X := by
    ext u
    rcases node_cases u with ⟨f,rfl⟩|⟨x,rfl⟩|⟨x,rfl⟩
    · constructor
      · intro hu
        exact Finset.mem_union_left _ (Finset.mem_image_of_mem _ ((mem_selected S f).mpr hu))
      · intro hu
        rcases Finset.mem_union.mp hu with hh|hh
        · obtain ⟨g,hg,he⟩ := Finset.mem_image.mp hh
          have he' : g=f := by simpa [p] using he
          subst g
          exact (mem_selected S f).mp hg
        · obtain ⟨x,_,he⟩ := Finset.mem_image.mp hh
          unfold choicePair at he
          split at he <;> simp [p,d,e] at he
    · constructor
      · intro hu
        exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨x,Finset.mem_univ _,by simp [choicePair,hu]⟩)
      · intro hu
        rcases Finset.mem_union.mp hu with hc|hx
        · simp [C,p,d] at hc
        · obtain ⟨y,_,hy⟩ := Finset.mem_image.mp hx
          unfold choicePair at hy
          split at hy
          · have hxy : y=x := by simpa [d] using hy
            subst y
            assumption
          · simp [d,e] at hy
    · constructor
      · intro hu
        have hn : d x∉S := by rcases h x with hh|hh <;> tauto
        exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨x,Finset.mem_univ _,by simp [choicePair,hn]⟩)
      · intro hu
        rcases Finset.mem_union.mp hu with hc|hx
        · simp [C,p,e] at hc
        · obtain ⟨y,_,hy⟩ := Finset.mem_image.mp hx
          unfold choicePair at hy
          split at hy
          · simp [d,e] at hy
          · have hxy : y=x := by simpa [e] using hy
            subst y
            rcases h x with hh|hh <;> tauto
  have hd : Disjoint C X := by
    apply Finset.disjoint_left.mpr
    intro u hu hv
    obtain ⟨f,hf,rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨x,_,hx⟩ := Finset.mem_image.mp hv
    unfold choicePair at hx
    split at hx <;> simp [p,d,e] at hx
  have hC : C.card = (selected S).card := Finset.card_image_of_injective _ Sum.inl_injective
  have hX : X.card = Fintype.card V := by
    rw [show X.card=(Finset.univ : Finset V).card from
      Finset.card_image_of_injective _ (choicePair_injective S),Finset.card_univ]
  calc
    S.card=(C∪X).card := congrArg Finset.card hc
    _ = Fintype.card V+(selected S).card := by rw [Finset.card_union_of_disjoint hd,hC,hX,Nat.add_comm]

def StarForest (ends : E → Finset V) (F : Finset E) : Prop :=
    ∀ f∈F, ∃ x∈ends f, degree ends F x=1

theorem degree_one (ends : E → Finset V) (F : Finset E) (f : E) (x : V)
    (hf : f∈F) (hx : x∈ends f)
    (huniq : ∀ g∈F, x∈ends g → g=f) : degree ends F x=1 := by
  have he : F.filter (fun g => x∈ends g) = {f} := by
    ext g
    simp only [Finset.mem_filter,Finset.mem_singleton]
    constructor
    · intro hh
      exact huniq g hh.1 hh.2
    · intro he
      subst g
      exact ⟨hf,hx⟩
  rw [degree,he]
  simp

theorem minimal_extract (ends : E → Finset V) (hcard : ∀ f, (ends f).card=2)
    (S : Finset (Node V E)) (h : Minimal ends S) :
    (selected S).Nonempty ∧ StarForest ends (selected S) ∧
      S.card=Fintype.card V+(selected S).card := by
  have hnon : (selected S).Nonempty := by
    obtain ⟨z,hz,hzk⟩ := h.1 P
    obtain ⟨f,_,rfl⟩ := Finset.mem_image.mp hzk
    exact ⟨f,(mem_selected S f).mpr hz⟩
  refine ⟨hnon,?_,cardinal_exact S (minimal_one_pair ends S h)⟩
  intro f hf
  have hfp := (mem_selected S f).mp hf
  obtain ⟨b,hb⟩ := ((minimal_witness ends S).mp h).2 (p f) hfp
  rcases bag_cases b with rfl|⟨x,rfl⟩|⟨x,rfl⟩
  · obtain ⟨x,hx⟩ := Finset.card_pos.mp (by rw [hcard f]; decide)
    refine ⟨x,hx,degree_one ends _ f x hf hx ?_⟩
    intro g hg _
    have heq := hb.2 (p g) ((mem_selected S g).mp hg) (p_P ends g)
    simpa [p] using heq
  · have hx := (p_L ends f x).mp hb.1
    refine ⟨x,hx,degree_one ends _ f x hf hx ?_⟩
    intro g hg hxg
    have heq := hb.2 (p g) ((mem_selected S g).mp hg) ((p_L ends g x).mpr hxg)
    simpa [p] using heq
  · have hh := hb.1
    simp at hh

def covered (ends : E → Finset V) (F : Finset E) (x : V) : Prop :=
  ∃ f∈F, x∈ends f

instance (ends : E → Finset V) (F : Finset E) (x : V) : Decidable (covered ends F x) :=
  inferInstanceAs (Decidable (∃ f∈F, x∈ends f))

def buildPair (ends : E → Finset V) (F : Finset E) (x : V) : Node V E :=
  if covered ends F x then e x else d x

def build (ends : E → Finset V) (F : Finset E) : Finset (Node V E) :=
  F.image p ∪ Finset.univ.image (buildPair ends F)

@[simp] theorem p_build (ends : E → Finset V) (F : Finset E) (f : E) :
    p f∈build ends F ↔ f∈F := by
  constructor
  · intro hh
    rcases Finset.mem_union.mp hh with hh|hh
    · obtain ⟨g,hg,he⟩ := Finset.mem_image.mp hh
      have he' : g=f := by simpa [p] using he
      rwa [he'] at hg
    · obtain ⟨x,_,he⟩ := Finset.mem_image.mp hh
      unfold buildPair at he
      split at he <;> simp [p,d,e] at he
  · intro hf
    exact Finset.mem_union_left _ (Finset.mem_image_of_mem _ hf)

@[simp] theorem d_build (ends : E → Finset V) (F : Finset E) (x : V) :
    d x∈build ends F ↔ ¬covered ends F x := by
  simp only [build,Finset.mem_union,Finset.mem_image]
  constructor
  · rintro (⟨f,hf,he⟩|⟨y,hy,he⟩)
    · simp [p,d] at he
    · unfold buildPair at he
      split at he
      · simp [e,d] at he
      · have hxy : y=x := by simpa [d] using he
        subst y
        assumption
  · intro hn
    exact Or.inr ⟨x,Finset.mem_univ _,by simp [buildPair,hn]⟩

@[simp] theorem e_build (ends : E → Finset V) (F : Finset E) (x : V) :
    e x∈build ends F ↔ covered ends F x := by
  simp only [build,Finset.mem_union,Finset.mem_image]
  constructor
  · rintro (⟨f,hf,he⟩|⟨y,hy,he⟩)
    · simp [p,e] at he
    · unfold buildPair at he
      split at he
      · have hxy : y=x := by simpa [e] using he
        subst y
        assumption
      · simp [d,e] at he
  · intro hn
    exact Or.inr ⟨x,Finset.mem_univ _,by simp [buildPair,hn]⟩

theorem build_selected (ends : E → Finset V) (F : Finset E) : selected (build ends F)=F := by
  ext f
  simp

theorem build_pair_one (ends : E → Finset V) (F : Finset E) : PairOne (build ends F) := by
  intro x
  simp
  tauto

theorem build_hits (ends : E → Finset V) (F : Finset E) (hF : F.Nonempty) : Hits ends (build ends F) := by
  intro b
  rcases bag_cases b with rfl|⟨x,rfl⟩|⟨x,rfl⟩
  · obtain ⟨f,hf⟩ := hF
    exact ⟨p f,(p_build ends F f).mpr hf,p_P ends f⟩
  · by_cases hc : covered ends F x
    · obtain ⟨f,hf,hx⟩ := hc
      exact ⟨p f,(p_build ends F f).mpr hf,(p_L ends f x).mpr hx⟩
    · exact ⟨d x,(d_build ends F x).mpr hc,(d_L ends x x).mpr rfl⟩
  · rcases build_pair_one ends F x with hh|hh
    · exact ⟨d x,hh.1,(d_Q ends x x).mpr rfl⟩
    · exact ⟨e x,hh.2,(e_Q ends x x).mpr rfl⟩

theorem degree_one_unique (ends : E → Finset V) (F : Finset E) (f g : E) (x : V)
    (hf : f∈F) (hx : x∈ends f) (hg : g∈F) (hxg : x∈ends g)
    (hd : degree ends F x=1) : g=f := by
  have he : (F.filter (fun f => x∈ends f)).card=1 := hd
  obtain ⟨k,hk⟩ := Finset.card_eq_one.mp he
  have hf' : f∈F.filter (fun f => x∈ends f) := Finset.mem_filter.mpr ⟨hf,hx⟩
  have hg' : g∈F.filter (fun f => x∈ends f) := Finset.mem_filter.mpr ⟨hg,hxg⟩
  rw [hk] at hf' hg'
  simpa using (Finset.mem_singleton.mp hg').trans (Finset.mem_singleton.mp hf').symm

theorem build_minimal (ends : E → Finset V) (F : Finset E) (hF : F.Nonempty)
    (hstar : StarForest ends F) : Minimal ends (build ends F) := by
  apply (minimal_witness ends _).mpr
  refine ⟨build_hits ends F hF,?_⟩
  intro z hz
  rcases node_cases z with ⟨f,rfl⟩|⟨x,rfl⟩|⟨x,rfl⟩
  · have hf := (p_build ends F f).mp hz
    obtain ⟨x,hx,hd⟩ := hstar f hf
    refine ⟨L x,(p_L ends f x).mpr hx,?_⟩
    intro u hu huk
    rcases node_cases u with ⟨g,rfl⟩|⟨y,rfl⟩|⟨y,rfl⟩
    · have hg := (p_build ends F g).mp hu
      have hy := (p_L ends g x).mp huk
      rw [degree_one_unique ends F f g x hf hx hg hy hd]
    · have he := (d_L ends y x).mp huk
      subst y
      exact ((d_build ends F x).mp hu ⟨f,hf,hx⟩).elim
    · simp at huk
  · refine ⟨Q x,(d_Q ends x x).mpr rfl,?_⟩
    intro u hu huk
    rcases node_cases u with ⟨g,rfl⟩|⟨y,rfl⟩|⟨y,rfl⟩
    · simp at huk
    · rw [(d_Q ends y x).mp huk]
    · have he := (e_Q ends y x).mp huk
      subst y
      exact ((d_build ends F x).mp hz ((e_build ends F x).mp hu)).elim
  · refine ⟨Q x,(e_Q ends x x).mpr rfl,?_⟩
    intro u hu huk
    rcases node_cases u with ⟨g,rfl⟩|⟨y,rfl⟩|⟨y,rfl⟩
    · simp at huk
    · have he := (d_Q ends y x).mp huk
      subst y
      exact ((d_build ends F x).mp hu ((e_build ends F x).mp hz)).elim
    · rw [(e_Q ends y x).mp huk]

theorem exact_extraction_build (ends : E → Finset V) (hcard : ∀ f, (ends f).card=2)
    (F : Finset E) : (∃ S, Minimal ends S ∧ selected S=F) ↔ F.Nonempty ∧ StarForest ends F := by
  constructor
  · rintro ⟨S,hS,hF⟩
    obtain ⟨hn,hs,_⟩ := minimal_extract ends hcard S hS
    rw [hF] at hn hs
    exact ⟨hn,hs⟩
  · rintro ⟨hn,hs⟩
    exact ⟨build ends F,build_minimal ends F hn hs,build_selected ends F⟩

theorem threshold_equivalence (ends : E → Finset V) (hcard : ∀ f, (ends f).card=2)
    (k : ℕ) : (∃ S, Minimal ends S ∧ Fintype.card V+k≤S.card) ↔
      ∃ F, F.Nonempty ∧ StarForest ends F ∧ k≤F.card := by
  constructor
  · rintro ⟨S,hS,hk⟩
    obtain ⟨hn,hs,hc⟩ := minimal_extract ends hcard S hS
    exact ⟨selected S,hn,hs,by omega⟩
  · rintro ⟨F,hn,hs,hk⟩
    have hS := build_minimal ends F hn hs
    have hc := cardinal_exact (build ends F) (build_pair_one ends F)
    rw [build_selected ends F] at hc
    exact ⟨build ends F,hS,by omega⟩

def OrientedStars (ends : E → Finset V) (F : Finset E) : Prop :=
  ∃ center leaf : F → V, Function.Injective leaf ∧
    (∀ f g, center f≠leaf g) ∧ ∀ f, ends f.val={center f,leaf f}

theorem star_orientation (ends : E → Finset V) (hcard : ∀ f, (ends f).card=2)
    (F : Finset E) (hs : StarForest ends F) : OrientedStars ends F := by
  classical
  have hchoice (f : F) : ∃ l c, l≠c ∧ ends f.val={c,l} ∧ degree ends F l=1 := by
    obtain ⟨l,hl,hd⟩ := hs f.val f.property
    obtain ⟨a,b,hab,he⟩ := Finset.card_eq_two.mp (hcard f.val)
    rw [he] at hl
    simp at hl
    rcases hl with rfl|rfl
    · exact ⟨l,b,hab,by rw [he]; ext x; simp [or_comm],hd⟩
    · exact ⟨l,a,hab.symm,he,hd⟩
  choose leaf center hn he hd using hchoice
  have hleaf (f : F) : leaf f∈ends f.val := by rw [he]; simp
  refine ⟨center,leaf,?_,?_,he⟩
  · intro f g hfg
    have hlf := hleaf f
    have hlg := hleaf g
    rw [←hfg] at hlg
    exact Subtype.ext (degree_one_unique ends F g.val f.val (leaf f) g.property hlg
      f.property hlf (hd f))
  · intro f g hcg
    have hlf : leaf g∈ends f.val := by rw [he,hcg]; simp
    have hfg : f=g := Subtype.ext (degree_one_unique ends F g.val f.val (leaf g)
      g.property (hleaf g) f.property hlf (hd g))
    subst f
    exact (hn g).symm hcg

theorem orientation_star (ends : E → Finset V) (F : Finset E) (hs : OrientedStars ends F) :
    StarForest ends F := by
  obtain ⟨center,leaf,hinj,hdisj,he⟩ := hs
  intro f hf
  let ff : F := ⟨f,hf⟩
  have hx : leaf ff∈ends f := by change leaf ff∈ends ff.val; rw [he]; simp
  refine ⟨leaf ff,hx,degree_one ends F f (leaf ff) hf hx ?_⟩
  intro g hg hxg
  let gg : F := ⟨g,hg⟩
  change leaf ff∈ends gg.val at hxg
  rw [he] at hxg
  simp at hxg
  rcases hxg with hh|hh
  · exact (hdisj gg ff hh.symm).elim
  · exact congrArg Subtype.val (hinj hh.symm)

def Dominates (ends : E → Finset V) (D : Finset V) : Prop :=
  ∀ x∉D, ∃ y∈D, ∃ f, ends f={x,y}

theorem star_to_dom (ends : E → Finset V) (hcard : ∀ f, (ends f).card=2)
    (F : Finset E) (hs : StarForest ends F) :
    ∃ D, Dominates ends D ∧ D.card+F.card=Fintype.card V := by
  classical
  obtain ⟨center,leaf,hinj,hdisj,he⟩ := star_orientation ends hcard F hs
  let leaves : Finset V := Finset.univ.image leaf
  let D := Finset.univ \ leaves
  have hcardL : leaves.card=F.card := by
    rw [show leaves.card=(Finset.univ : Finset F).card from Finset.card_image_of_injective _ hinj,
      Finset.card_univ,Fintype.card_coe]
  refine ⟨D,?_,?_⟩
  · intro x hx
    have hxL : x∈leaves := by
      by_contra hn
      exact hx (Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,hn⟩)
    obtain ⟨f,_,rfl⟩ := Finset.mem_image.mp hxL
    have hc : center f∈D := by
      apply Finset.mem_sdiff.mpr
      refine ⟨Finset.mem_univ _,?_⟩
      intro hh
      obtain ⟨g,_,hg⟩ := Finset.mem_image.mp hh
      exact hdisj f g hg.symm
    refine ⟨center f,hc,f.val,?_⟩
    rw [he]
    ext z
    simp [or_comm]
  · have hd := Finset.card_sdiff_of_subset (Finset.subset_univ leaves)
    have hle := Finset.card_le_card (Finset.subset_univ leaves)
    simp only [Finset.card_univ] at hd hle
    change (Finset.univ \ leaves).card+F.card=Fintype.card V
    omega

theorem dom_to_star (ends : E → Finset V) (D : Finset V) (hD : Dominates ends D) :
    ∃ F, StarForest ends F ∧ D.card+F.card=Fintype.card V := by
  classical
  let O : Finset V := Finset.univ \ D
  have hchoice (x : O) : ∃ y∈D, ∃ f, ends f={x.val,y} :=
    hD x.val (Finset.mem_sdiff.mp x.property).2
  choose center hc edge he using hchoice
  have hinj : Function.Injective edge := by
    intro x y hxy
    have hh : x.val∈ends (edge y) := by rw [←hxy,he]; simp
    rw [he] at hh
    simp at hh
    rcases hh with hh|hh
    · exact hh
    · exact ((Finset.mem_sdiff.mp x.property).2 (hh ▸ hc y)).elim
  let F : Finset E := Finset.univ.image edge
  refine ⟨F,?_,?_⟩
  · intro f hf
    obtain ⟨x,_,rfl⟩ := Finset.mem_image.mp hf
    have hx : x.val∈ends (edge x) := by rw [he]; simp
    refine ⟨x.val,hx,degree_one ends F (edge x) x.val
      (Finset.mem_image_of_mem _ (Finset.mem_univ _)) hx ?_⟩
    intro g hg hxg
    obtain ⟨y,_,rfl⟩ := Finset.mem_image.mp hg
    rw [he] at hxg
    simp at hxg
    rcases hxg with hh|hh
    · rw [hh]
    · exact ((Finset.mem_sdiff.mp x.property).2 (hh ▸ hc y)).elim
  · have hF : F.card=O.card := by
      rw [show F.card=(Finset.univ : Finset O).card from Finset.card_image_of_injective _ hinj,
        Finset.card_univ,Fintype.card_coe]
    have hO := Finset.card_sdiff_of_subset (Finset.subset_univ D)
    have hle := Finset.card_le_card (Finset.subset_univ D)
    simp only [Finset.card_univ] at hO hle
    change (Finset.univ \ D).card=Fintype.card V-D.card at hO
    dsimp [O] at hF
    omega

abbrev Host (V : Type*) := Unit ⊕ (V × Fin 3)
def o : Host V := Sum.inl ()
def t (x : V) : Host V := Sum.inr (x,0)
def a (x : V) : Host V := Sum.inr (x,1)
def b (x : V) : Host V := Sum.inr (x,2)
def support (ends : E → Finset V) : Node V E → Finset (Host V)
  | Sum.inl f => insert o ((ends f).image t)
  | Sum.inr (Sum.inl x) => {t x,a x}
  | Sum.inr (Sum.inr x) => {a x,b x}

theorem host_o_bag (ends : E → Finset V) (u : Node V E) :
    o∈support ends u ↔ u∈K ends P := by
  rcases node_cases u with ⟨f,rfl⟩|⟨x,rfl⟩|⟨x,rfl⟩ <;> simp [support,p,d,e,o,t,a,b,K,P]

theorem host_t_bag (ends : E → Finset V) (u : Node V E) (x : V) :
    t x∈support ends u ↔ u∈K ends (L x) := by
  rcases node_cases u with ⟨f,rfl⟩|⟨y,rfl⟩|⟨y,rfl⟩ <;> simp [support,p,d,e,o,t,a,b,K,L,inc,eq_comm]

theorem host_a_bag (ends : E → Finset V) (u : Node V E) (x : V) :
    a x∈support ends u ↔ u∈K ends (Q x) := by
  rcases node_cases u with ⟨f,rfl⟩|⟨y,rfl⟩|⟨y,rfl⟩ <;> simp [support,p,d,e,o,t,a,b,K,Q,eq_comm]

theorem host_b_single (ends : E → Finset V) (u : Node V E) (x : V) :
    b x∈support ends u ↔ u=e x := by
  rcases node_cases u with ⟨f,rfl⟩|⟨y,rfl⟩|⟨y,rfl⟩ <;> simp [support,p,d,e,o,t,a,b,eq_comm]

theorem host_intersection (ends : E → Finset V) (u v : Node V E) :
    Adj ends u v ↔ u≠v ∧ ∃ z∈support ends u, z∈support ends v := by
  constructor
  · rintro ⟨hne,k,huk,hvk⟩
    refine ⟨hne,?_⟩
    rcases bag_cases k with rfl|⟨x,rfl⟩|⟨x,rfl⟩
    · exact ⟨o,(host_o_bag ends u).mpr huk,(host_o_bag ends v).mpr hvk⟩
    · exact ⟨t x,(host_t_bag ends u x).mpr huk,(host_t_bag ends v x).mpr hvk⟩
    · exact ⟨a x,(host_a_bag ends u x).mpr huk,(host_a_bag ends v x).mpr hvk⟩
  · rintro ⟨hne,z,hu,hv⟩
    refine ⟨hne,?_⟩
    rcases z with ⟨⟩|⟨x,j⟩
    · exact ⟨P,(host_o_bag ends u).mp hu,(host_o_bag ends v).mp hv⟩
    · fin_cases j
      · exact ⟨L x,(host_t_bag ends u x).mp hu,(host_t_bag ends v x).mp hv⟩
      · exact ⟨Q x,(host_a_bag ends u x).mp hu,(host_a_bag ends v x).mp hv⟩
      · exact (hne (((host_b_single ends u x).mp hu).trans ((host_b_single ends v x).mp hv).symm)).elim

def inward (x : V) (u v : Host V) : Prop :=
  (u=t x ∧ v=o) ∨ (u=a x ∧ v=t x) ∨ (u=b x ∧ v=a x)

def Arc (shore : V → Bool) (u v : Host V) : Prop :=
  ∃ x, if shore x then inward x u v else inward x v u

theorem inward_arc (shore : V → Bool) (x : V) (u v : Host V) (hx : shore x=true)
    (h : inward x u v) : Arc shore u v := ⟨x,by simp [hx,h]⟩
theorem outward_arc (shore : V → Bool) (x : V) (u v : Host V) (hx : shore x=false)
    (h : inward x v u) : Arc shore u v := ⟨x,by simp [hx,h]⟩

theorem directed_representatives (ends : E → Finset V) (shore : V → Bool)
    (hbip : ∀ f, ∃ x y, ends f={x,y} ∧ shore x=true ∧ shore y=false)
    (u : Node V E) :
    ∃ l : List (Host V), l.toFinset=support ends u ∧ l.Nodup ∧
      l.IsChain (Arc shore) ∧ 2≤l.length ∧ l.length≤3 := by
  rcases node_cases u with ⟨f,rfl⟩|⟨x,rfl⟩|⟨x,rfl⟩
  · obtain ⟨x,y,he,hx,hy⟩ := hbip f
    have hne : x≠y := by intro h; subst y; simp_all
    refine ⟨[t x,o,t y],?_,?_,?_,by simp,by simp⟩
    · ext z
      simp [p,support,he,or_left_comm]
    · simp [t,o,hne]
    · simp only [List.isChain_cons_cons,List.isChain_singleton,and_true]
      exact ⟨inward_arc shore x _ _ hx (Or.inl ⟨rfl,rfl⟩),
        outward_arc shore y _ _ hy (Or.inl ⟨rfl,rfl⟩)⟩
  · cases hx : shore x
    · refine ⟨[t x,a x],?_,by simp [t,a],?_,by simp,by simp⟩
      · simp [support,d]
      · simp only [List.isChain_cons_cons,List.isChain_singleton,and_true]
        exact outward_arc shore x _ _ hx (Or.inr (Or.inl ⟨rfl,rfl⟩))
    · refine ⟨[a x,t x],?_,by simp [t,a],?_,by simp,by simp⟩
      · ext z; simp [support,d,or_comm]
      · simp only [List.isChain_cons_cons,List.isChain_singleton,and_true]
        exact inward_arc shore x _ _ hx (Or.inr (Or.inl ⟨rfl,rfl⟩))
  · cases hx : shore x
    · refine ⟨[a x,b x],?_,by simp [a,b],?_,by simp,by simp⟩
      · simp [support,e]
      · simp only [List.isChain_cons_cons,List.isChain_singleton,and_true]
        exact outward_arc shore x _ _ hx (Or.inr (Or.inr ⟨rfl,rfl⟩))
    · refine ⟨[b x,a x],?_,by simp [a,b],?_,by simp,by simp⟩
      · ext z; simp [support,e,or_comm]
      · simp only [List.isChain_cons_cons,List.isChain_singleton,and_true]
        exact inward_arc shore x _ _ hx (Or.inr (Or.inr ⟨rfl,rfl⟩))

theorem domination_threshold (ends : E → Finset V) (hcard : ∀ f, (ends f).card=2)
    (k : ℕ) (hk : 0<k) :
    (∃ S, Minimal ends S ∧ Fintype.card V+k≤S.card) ↔
      ∃ D, Dominates ends D ∧ D.card+k≤Fintype.card V := by
  rw [threshold_equivalence ends hcard]
  constructor
  · rintro ⟨F,_,hs,hF⟩
    obtain ⟨D,hD,he⟩ := star_to_dom ends hcard F hs
    exact ⟨D,hD,by omega⟩
  · rintro ⟨D,hD,hcardD⟩
    obtain ⟨F,hF,he⟩ := dom_to_star ends D hD
    have hnon : F.Nonempty := Finset.card_pos.mp (by omega)
    exact ⟨F,hnon,hF,by omega⟩

end DualIncidence

#print axioms DualIncidence.Node
#print axioms DualIncidence.Bag
#print axioms DualIncidence.p
#print axioms DualIncidence.d
#print axioms DualIncidence.e
#print axioms DualIncidence.P
#print axioms DualIncidence.L
#print axioms DualIncidence.Q
#print axioms DualIncidence.inc
#print axioms DualIncidence.degree
#print axioms DualIncidence.K
#print axioms DualIncidence.p_P
#print axioms DualIncidence.d_P
#print axioms DualIncidence.e_P
#print axioms DualIncidence.p_L
#print axioms DualIncidence.d_L
#print axioms DualIncidence.e_L
#print axioms DualIncidence.p_Q
#print axioms DualIncidence.d_Q
#print axioms DualIncidence.e_Q
#print axioms DualIncidence.Adj
#print axioms DualIncidence.Clique
#print axioms DualIncidence.MaxClique
#print axioms DualIncidence.bag_clique
#print axioms DualIncidence.bag_cases
#print axioms DualIncidence.node_cases
#print axioms DualIncidence.leaf_bag_unique
#print axioms DualIncidence.clique_contained
#print axioms DualIncidence.InputGood
#print axioms DualIncidence.good_from_min_degree
#print axioms DualIncidence.bags_nonsubset
#print axioms DualIncidence.exact_max_cliques
#print axioms DualIncidence.Hits
#print axioms DualIncidence.Minimal
#print axioms DualIncidence.Witness
#print axioms DualIncidence.hit_max_cliques
#print axioms DualIncidence.minimal_witness
#print axioms DualIncidence.selected
#print axioms DualIncidence.mem_selected
#print axioms DualIncidence.PairOne
#print axioms DualIncidence.minimal_one_pair
#print axioms DualIncidence.choicePair
#print axioms DualIncidence.choicePair_injective
#print axioms DualIncidence.cardinal_exact
#print axioms DualIncidence.StarForest
#print axioms DualIncidence.degree_one
#print axioms DualIncidence.minimal_extract
#print axioms DualIncidence.covered
#print axioms DualIncidence.buildPair
#print axioms DualIncidence.build
#print axioms DualIncidence.p_build
#print axioms DualIncidence.d_build
#print axioms DualIncidence.e_build
#print axioms DualIncidence.build_selected
#print axioms DualIncidence.build_pair_one
#print axioms DualIncidence.build_hits
#print axioms DualIncidence.degree_one_unique
#print axioms DualIncidence.build_minimal
#print axioms DualIncidence.exact_extraction_build
#print axioms DualIncidence.threshold_equivalence
#print axioms DualIncidence.OrientedStars
#print axioms DualIncidence.star_orientation
#print axioms DualIncidence.orientation_star
#print axioms DualIncidence.Dominates
#print axioms DualIncidence.star_to_dom
#print axioms DualIncidence.dom_to_star
#print axioms DualIncidence.Host
#print axioms DualIncidence.o
#print axioms DualIncidence.t
#print axioms DualIncidence.a
#print axioms DualIncidence.b
#print axioms DualIncidence.support
#print axioms DualIncidence.host_o_bag
#print axioms DualIncidence.host_t_bag
#print axioms DualIncidence.host_a_bag
#print axioms DualIncidence.host_b_single
#print axioms DualIncidence.host_intersection
#print axioms DualIncidence.inward
#print axioms DualIncidence.Arc
#print axioms DualIncidence.inward_arc
#print axioms DualIncidence.outward_arc
#print axioms DualIncidence.directed_representatives
#print axioms DualIncidence.domination_threshold
