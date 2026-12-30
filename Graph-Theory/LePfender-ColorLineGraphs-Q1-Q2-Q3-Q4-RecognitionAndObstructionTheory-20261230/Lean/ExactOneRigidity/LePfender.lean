import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Union
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic

open scoped BigOperators
namespace LePfender

variable {V C L : Type*} [Fintype C] [DecidableEq V] [DecidableEq C] [DecidableEq L]

def linear (cl : C→Finset V) : Prop :=
  ∀ a b x y, a≠b → x∈cl a → y∈cl a → x∈cl b → y∈cl b → x=y

def uniform3 (cl : C→Finset V) : Prop := ∀ a,(cl a).card=3

def adj (cl : C→Finset V) (a b : C) : Prop :=
  a≠b ∧ ∃ x,x∈cl a ∧ x∈cl b

def Q (cl : C→Finset V) (x : V) : Finset C := Finset.univ.filter (fun a=>x∈cl a)

def LC (lab : C→Finset L) (labid : L) : Finset C := Finset.univ.filter (fun a=>labid∈lab a)

def labelsRep (cl : C→Finset V) (lab : C→Finset L) : Prop :=
  (∀ a,(lab a).card=3) ∧
  ∀ a b,a≠b → (adj cl a b ↔ ∃ labid,labid∈lab a ∧ labid∈lab b)

omit [DecidableEq C] in
theorem mem_Q (cl : C→Finset V) (a : C) (x : V) : a∈Q cl x ↔ x∈cl a := by simp [Q]
omit [DecidableEq C] in
theorem mem_LC (lab : C→Finset L) (a : C) (labid : L) : a∈LC lab labid ↔ labid∈lab a := by simp [LC]

omit [DecidableEq C] in
theorem Q_clique (cl : C→Finset V) (x : V) {a b : C}
    (ha : a∈Q cl x) (hb : b∈Q cl x) (hne : a≠b) : adj cl a b :=
  ⟨hne,x,(mem_Q cl a x).1 ha,(mem_Q cl b x).1 hb⟩

omit [DecidableEq V] [DecidableEq C] in
theorem LC_clique (cl : C→Finset V) (lab : C→Finset L) (h : labelsRep cl lab) (labid : L)
    {a b : C} (ha : a∈LC lab labid) (hb : b∈LC lab labid) (hne : a≠b) : adj cl a b :=
  (h.2 a b hne).2 ⟨labid,(mem_LC lab a labid).1 ha,(mem_LC lab b labid).1 hb⟩

theorem cooccur_unique (cl : C→Finset V) (hl : linear cl) (x y : V) (hxy : x≠y)
    {a b : C} (hax : a∈Q cl x) (hay : a∈Q cl y) (hbx : b∈Q cl x) (hby : b∈Q cl y) : a=b := by
  by_contra! hab
  exact hxy (hl a b x y hab ((mem_Q cl a x).1 hax) ((mem_Q cl a y).1 hay)
    ((mem_Q cl b x).1 hbx) ((mem_Q cl b y).1 hby))

-- Any outsider has at most three neighbors in a variable clique: choose
-- one shared variable in the outsider clause, then use linearity.
theorem outsider_bound (cl : C→Finset V) (hl : linear cl) (hu : uniform3 cl)
    (x : V) (a : C) (ha : a∉Q cl x) (T : Finset C)
    (hT : T⊆Q cl x) (hAdj : ∀ b∈T,adj cl a b) : T.card≤3 := by
  classical
  have hchoose : ∀ b : T, ∃ y : cl a, y.val∈cl b.val := by
    intro b
    obtain ⟨_,y,hay,hby⟩ := hAdj b.val b.property
    exact ⟨⟨y,hay⟩,hby⟩
  choose f hf using hchoose
  have hinj : Function.Injective f := by
    intro b c he
    apply Subtype.ext
    apply cooccur_unique cl hl x (f b).val
    · intro h
      apply ha
      rw [mem_Q,h]
      exact (f b).property
    · exact hT b.property
    · exact (mem_Q _ _ _).2 (hf b)
    · exact hT c.property
    · rw [he]
      exact (mem_Q _ _ _).2 (hf c)
  have hh := Fintype.card_le_of_injective f hinj
  simpa [hu a] using hh

-- Every variable clique meeting v contains at least three other members
-- with one of v's labels.  The union bound directly implements pigeonhole.
theorem shared_label_large (cl : C→Finset V) (lab : C→Finset L) (hrep : labelsRep cl lab)
    (x : V) (v : C) (hv : v∈Q cl x) (hsize : 8≤(Q cl x).card) :
    ∃ labid∈lab v, 4≤((Q cl x)∩LC lab labid).card := by
  classical
  let T := (Q cl x).erase v
  let S := fun labid : L => T.filter (fun a=>labid∈lab a)
  have hcover : T⊆(lab v).biUnion S := by
    intro a ha
    obtain ⟨hne,hax⟩ := Finset.mem_erase.mp ha
    obtain ⟨labid,hvlabid,halabid⟩ := (hrep.2 v a hne.symm).1 (Q_clique cl x hv hax hne.symm)
    exact Finset.mem_biUnion.mpr ⟨labid,hvlabid,Finset.mem_filter.mpr ⟨ha,halabid⟩⟩
  have hT : 7≤T.card := by
    dsimp [T]
    rw [Finset.card_erase_of_mem hv]
    omega
  have hex : ∃ labid∈lab v,3≤(S labid).card := by
    by_contra! hh
    have h1 := (Finset.card_le_card hcover).trans (Finset.card_biUnion_le)
    have h2 : (∑ labid∈lab v,(S labid).card)≤6 := by
      calc
        _ ≤ ∑ labid∈lab v,2 := Finset.sum_le_sum fun labid hlabid=>by have := hh labid hlabid; omega
        _ = 6 := by simp [hrep.1 v]
    omega
  obtain ⟨labid,hlabid,hc⟩ := hex
  refine ⟨labid,hlabid,?_⟩
  have hsub : insert v (S labid) ⊆ (Q cl x)∩LC lab labid := by
    intro a ha
    rcases Finset.mem_insert.mp ha with rfl|ha
    · exact Finset.mem_inter.mpr ⟨hv,(mem_LC _ _ _).2 hlabid⟩
    · obtain ⟨haT,halabid⟩ := Finset.mem_filter.mp ha
      exact Finset.mem_inter.mpr ⟨(Finset.mem_erase.mp haT).2,(mem_LC _ _ _).2 halabid⟩
  have hnot : v∉S labid := by simp [S,T]
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_insert_of_notMem hnot] at hcard
  omega

theorem shared_label_contained (cl : C→Finset V) (lab : C→Finset L) (hl : linear cl)
    (hu : uniform3 cl) (hrep : labelsRep cl lab) (x : V) (labid : L)
    (hsize : 4≤((Q cl x)∩LC lab labid).card) : LC lab labid⊆Q cl x := by
  intro a ha
  by_contra! hn
  have h := outsider_bound cl hl hu x a hn ((Q cl x)∩LC lab labid)
    Finset.inter_subset_left (fun b hb=>LC_clique cl lab hrep labid ha (Finset.mem_inter.mp hb).2 (by
      intro he; subst b; exact hn (Finset.mem_inter.mp hb).1))
  omega

-- At every clause the three intended variable cliques are precisely
-- its three label classes, by a bijection of the actual finite sets.
theorem local_rigidity (cl : C→Finset V) (lab : C→Finset L) (hl : linear cl)
    (hu : uniform3 cl) (hrep : labelsRep cl lab) (hsize : ∀ x,8≤(Q cl x).card)
    (v : C) :
    ∃ e : cl v ≃ lab v, ∀ x : cl v,LC lab (e x).val=Q cl x.val := by
  classical
  have hchoose (x : cl v) : ∃ l : lab v,4≤((Q cl x.val)∩LC lab l.val).card :=
    by
      obtain ⟨l,hlv,hc⟩ := shared_label_large cl lab hrep x.val v ((mem_Q cl v x.val).2 x.property) (hsize x.val)
      exact ⟨⟨l,hlv⟩,hc⟩
  choose f hf using hchoose
  have hsub (x : cl v) : LC lab (f x).val⊆Q cl x.val :=
    shared_label_contained cl lab hl hu hrep x.val (f x).val (hf x)
  have hinj : Function.Injective f := by
    intro x y heq
    by_contra! hxy
    have hxy' : x.val≠y.val := fun h=>hxy (Subtype.ext h)
    have hcard : (LC lab (f x).val).card≤1 := by
      apply Finset.card_le_one.mpr
      intro a ha b hb
      apply cooccur_unique cl hl x.val y.val hxy'
      · exact hsub x ha
      · have hh : a∈LC lab (f y).val := by rw [←heq]; exact ha
        exact hsub y hh
      · exact hsub x hb
      · have hh : b∈LC lab (f y).val := by rw [←heq]; exact hb
        exact hsub y hh
    have hh : ((Q cl x.val)∩LC lab (f x).val).card≤(LC lab (f x).val).card :=
      Finset.card_le_card Finset.inter_subset_right
    have hLarge := hf x
    omega
  have hcard : Fintype.card (cl v)=Fintype.card (lab v) := by rw [Fintype.card_coe,Fintype.card_coe,hu v,hrep.1 v]
  have hbij := (Fintype.bijective_iff_injective_and_card f).2 ⟨hinj,hcard⟩
  let e := Equiv.ofBijective f hbij
  refine ⟨e,?_⟩
  intro x
  change LC lab (f x).val=Q cl x.val
  apply Finset.Subset.antisymm (hsub x)
  intro a ha
  by_cases he : a=v
  · subst a
    exact (mem_LC _ _ _).2 (f x).property
  · have hvx : v∈Q cl x.val := (mem_Q _ _ _).2 x.property
    obtain ⟨l,hlv,hla⟩ := (hrep.2 v a (Ne.symm he)).1 (Q_clique cl x.val hvx ha (Ne.symm he))
    obtain ⟨y,hy⟩ := hbij.2 ⟨l,hlv⟩
    have hay : a∈Q cl y.val := hsub y (by rw [hy]; exact (mem_LC _ _ _).2 hla)
    have hyx : y=x := by
      apply Subtype.ext
      by_contra! hne
      exact he (cooccur_unique cl hl y.val x.val hne hay ha ((mem_Q _ _ _).2 y.property) hvx)
    subst y
    rw [hy]
    exact (mem_LC _ _ _).2 hla

theorem Q_injective (cl : C→Finset V) (hl : linear cl)
    (hsize : ∀ x,8≤(Q cl x).card) : Function.Injective (Q cl) := by
  intro x y he
  by_contra! hxy
  have hc : 1<(Q cl x).card := by have := hsize x; omega
  obtain ⟨a,ha,b,hb,hab⟩ := Finset.one_lt_card.mp hc
  exact hab (cooccur_unique cl hl x y hxy ha (he ▸ ha) hb (he ▸ hb))

theorem global_label_unique (cl : C→Finset V) (lab : C→Finset L) (hl : linear cl)
    (hu : uniform3 cl) (hrep : labelsRep cl lab) (hsize : ∀ x,8≤(Q cl x).card)
    (x : V) : ∃! l : L,LC lab l=Q cl x := by
  classical
  have hne : (Q cl x).Nonempty := Finset.card_pos.mp (by have := hsize x; omega)
  obtain ⟨v,hv⟩ := hne
  obtain ⟨e,he⟩ := local_rigidity cl lab hl hu hrep hsize v
  let z : cl v := ⟨x,(mem_Q _ _ _).1 hv⟩
  refine ⟨(e z).val,he z,?_⟩
  intro l h
  have hlv : l∈lab v := (mem_LC _ _ _).1 (h.symm ▸ hv)
  let y : cl v := e.symm ⟨l,hlv⟩
  have hy : e y=⟨l,hlv⟩ := e.apply_symm_apply _
  have hQ : Q cl y.val=Q cl x := (he y).symm.trans (by rw [hy]; exact h)
  have hyz : y=z := Subtype.ext (Q_injective cl hl hsize hQ)
  have hh := congrArg Subtype.val (hyz ▸ hy : e z=⟨l,hlv⟩)
  exact hh.symm

section Root
variable {E K : Type*} [DecidableEq E] [DecidableEq K]

def incident (e₁ e₂ : C→E) (v w : C) : Prop :=
  e₁ v=e₁ w ∨ e₁ v=e₂ w ∨ e₂ v=e₁ w ∨ e₂ v=e₂ w

def parallel (e₁ e₂ : C→E) (v w : C) : Prop :=
  (e₁ v=e₁ w ∧ e₂ v=e₂ w) ∨ (e₁ v=e₂ w ∧ e₂ v=e₁ w)

def RootRep (cl : C→Finset V) (e₁ e₂ : C→E) (col : C→K) : Prop :=
  (∀ v,e₁ v≠e₂ v) ∧
  (∀ v w,v≠w→¬parallel e₁ e₂ v w) ∧
  (∀ v w,v≠w→(adj cl v w ↔ incident e₁ e₂ v w ∨ col v=col w))

def Proper (e₁ e₂ : C→E) (col : C→K) : Prop :=
  ∀ v w,v≠w→col v=col w→¬incident e₁ e₂ v w

def typedLabels (e₁ e₂ : C→E) (col : C→K) (v : C) : Finset (E⊕K) :=
  {Sum.inl (e₁ v),Sum.inl (e₂ v),Sum.inr (col v)}

omit [Fintype C] [DecidableEq C] in
theorem typed_labels_card (e₁ e₂ : C→E) (col : C→K) (v : C) (h : e₁ v≠e₂ v) :
    (typedLabels e₁ e₂ col v).card=3 := by
  unfold typedLabels
  simp [h]

omit [Fintype C] [DecidableEq C] in
theorem typed_labels_adj (e₁ e₂ : C→E) (col : C→K) (v w : C) :
    (∃ l,l∈typedLabels e₁ e₂ col v ∧ l∈typedLabels e₁ e₂ col w) ↔
      incident e₁ e₂ v w ∨ col v=col w := by
  constructor
  · rintro ⟨l,hv,hw⟩
    rcases l with l|l
    · simp [typedLabels] at hv hw
      unfold incident
      rcases hv with h|h <;> rcases hw with h'|h'
      · exact Or.inl (Or.inl (h.symm.trans h'))
      · exact Or.inl (Or.inr (Or.inl (h.symm.trans h')))
      · exact Or.inl (Or.inr (Or.inr (Or.inl (h.symm.trans h'))))
      · exact Or.inl (Or.inr (Or.inr (Or.inr (h.symm.trans h'))))
    · simp [typedLabels] at hv hw
      exact Or.inr (hv.symm.trans hw)
  · intro h
    rcases h with h|h
    · rcases h with h|h|h|h
      · exact ⟨Sum.inl (e₁ v),by simp [typedLabels],by simp [typedLabels,h]⟩
      · exact ⟨Sum.inl (e₁ v),by simp [typedLabels],by simp [typedLabels,h]⟩
      · exact ⟨Sum.inl (e₂ v),by simp [typedLabels],by simp [typedLabels,h]⟩
      · exact ⟨Sum.inl (e₂ v),by simp [typedLabels],by simp [typedLabels,h]⟩
    · exact ⟨Sum.inr (col v),by simp [typedLabels],by simp [typedLabels,h]⟩

omit [DecidableEq V] [Fintype C] [DecidableEq C] in
theorem root_labels_rep (cl : C→Finset V) (e₁ e₂ : C→E) (col : C→K)
    (h : RootRep cl e₁ e₂ col) : labelsRep cl (typedLabels e₁ e₂ col) := by
  refine ⟨fun v=>typed_labels_card _ _ _ _ (h.1 v),?_⟩
  intro v w hne
  exact (h.2.2 v w hne).trans (typed_labels_adj e₁ e₂ col v w).symm

def isColor : E⊕K→Bool
  | .inl _=>false
  | .inr _=>true

omit [Fintype C] [DecidableEq C] in
theorem only_color_label (e₁ e₂ : C→E) (col : C→K) (v : C)
    (l : E⊕K) (hl : l∈typedLabels e₁ e₂ col v) (hc : isColor l=true) : l=Sum.inr (col v) := by
  cases l with
  | inl x => simp [isColor] at hc
  | inr x => simpa [typedLabels] using hl

def exactOne (cl : C→Finset V) (T : V→Bool) : Prop :=
  ∀ v,∃! x,x∈cl v ∧ T x=true

-- Necessity uses ANY root coloring, including an improper coloring.
theorem ordinary_implies_exact_one (cl : C→Finset V) (hl : linear cl) (hu : uniform3 cl)
    (hsize : ∀ x,8≤(Q cl x).card)
    (e₁ e₂ : C→E) (col : C→K) (hre : RootRep cl e₁ e₂ col) :
    ∃ T : V→Bool,exactOne cl T := by
  classical
  let lab := typedLabels e₁ e₂ col
  have hrep := root_labels_rep cl e₁ e₂ col hre
  have hg (x : V) := global_label_unique cl lab hl hu hrep hsize x
  let f : V→E⊕K := fun x=>Classical.choose (hg x)
  have hf (x : V) : LC lab (f x)=Q cl x := (Classical.choose_spec (hg x)).1
  have huniq (x : V) (l : E⊕K) (h : LC lab l=Q cl x) : l=f x :=
    (Classical.choose_spec (hg x)).2 l h
  refine ⟨fun x=>isColor (f x),?_⟩
  intro v
  obtain ⟨e,he⟩ := local_rigidity cl lab hl hu hrep hsize v
  have hfe (x : cl v) : (e x).val=f x.val := huniq x.val (e x).val (he x)
  let l : lab v := ⟨Sum.inr (col v),by simp [lab,typedLabels]⟩
  let x : cl v := e.symm l
  have hx : e x=l := e.apply_symm_apply l
  refine ⟨x.val,⟨x.property,?_⟩,?_⟩
  · have hfx := hfe x
    rw [hx] at hfx
    change isColor (f x.val)=true
    rw [←hfx]
    rfl
  · intro y hy
    let y' : cl v := ⟨y,hy.1⟩
    have hy' : isColor (f y)=true := hy.2
    have hcol : (e y').val=Sum.inr (col v) := by
      apply only_color_label e₁ e₂ col v _ (e y').property
      rw [hfe y']
      exact hy'
    have hey : e y'=l := Subtype.ext hcol
    have heq : y'=x := e.injective (hey.trans hx.symm)
    exact congrArg Subtype.val heq

end Root

-- Exact-one assignment produces two distinct false variables and one true
-- variable in every clause, with literal clause membership equality.
omit [Fintype C] [DecidableEq C] in
theorem exactOne_decompose (cl : C→Finset V) (hu : uniform3 cl) (T : V→Bool)
    (h : exactOne cl T) :
    ∃ e₁ e₂ col : C→V, (∀ v,e₁ v≠e₂ v) ∧
      (∀ v,T (e₁ v)=false ∧ T (e₂ v)=false ∧ T (col v)=true) ∧
      (∀ v,cl v={e₁ v,e₂ v,col v}) := by
  classical
  have htrue (v : C) : ∃ x, (cl v).filter (fun x=>T x=true)={x} ∧ T x=true := by
    obtain ⟨x,hx,huniq⟩ := h v
    refine ⟨x,?_,hx.2⟩
    ext y
    simp only [Finset.mem_filter,Finset.mem_singleton]
    exact ⟨huniq y,fun hy=>hy ▸ hx⟩
  choose col hcol hct using htrue
  have hfcard (v : C) : ((cl v).filter (fun x=>¬T x=true)).card=2 := by
    have hh := Finset.card_filter_add_card_filter_not (s:=cl v) (fun x=>T x=true)
    rw [hcol v,Finset.card_singleton,hu v] at hh
    omega
  have hfalse (v : C) : ∃ x y,x≠y ∧ (cl v).filter (fun x=>¬T x=true)={x,y} := Finset.card_eq_two.mp (hfcard v)
  choose e₁ e₂ hne hfalse using hfalse
  have h1 (v : C) : e₁ v∈cl v ∧ T (e₁ v)=false := by
    have hh : e₁ v∈(cl v).filter (fun x=>¬T x=true) := by rw [hfalse]; simp
    obtain ⟨h,h'⟩ := Finset.mem_filter.mp hh
    exact ⟨h,by cases hT : T (e₁ v) <;> simp_all⟩
  have h2 (v : C) : e₂ v∈cl v ∧ T (e₂ v)=false := by
    have hh : e₂ v∈(cl v).filter (fun x=>¬T x=true) := by rw [hfalse]; simp
    obtain ⟨h,h'⟩ := Finset.mem_filter.mp hh
    exact ⟨h,by cases hT : T (e₂ v) <;> simp_all⟩
  have h3 (v : C) : col v∈cl v := by
    have hh : col v∈(cl v).filter (fun x=>T x=true) := by rw [hcol]; simp
    exact (Finset.mem_filter.mp hh).1
  refine ⟨e₁,e₂,col,hne,fun v=>⟨(h1 v).2,(h2 v).2,hct v⟩,?_⟩
  intro v
  ext x
  simp only [Finset.mem_insert,Finset.mem_singleton]
  constructor
  · intro hx
    by_cases ht : T x=true
    · have hh : x∈(cl v).filter (fun x=>T x=true) := Finset.mem_filter.mpr ⟨hx,ht⟩
      rw [hcol] at hh
      exact Or.inr (Or.inr (Finset.mem_singleton.mp hh))
    · have hh : x∈(cl v).filter (fun x=>¬T x=true) := Finset.mem_filter.mpr ⟨hx,ht⟩
      rw [hfalse] at hh
      rcases Finset.mem_insert.mp hh with he|he
      · exact Or.inl he
      · exact Or.inr (Or.inl (Finset.mem_singleton.mp he))
  · rintro (rfl|rfl|rfl)
    · exact (h1 v).1
    · exact (h2 v).1
    · exact h3 v

omit [Fintype C] [DecidableEq C] in
theorem exact_one_implies_proper (cl : C→Finset V) (hl : linear cl) (hu : uniform3 cl)
    (T : V→Bool) (h : exactOne cl T) :
    ∃ e₁ e₂ col : C→V,RootRep cl e₁ e₂ col ∧ Proper e₁ e₂ col := by
  obtain ⟨e₁,e₂,col,hne,hT,hcl⟩ := exactOne_decompose cl hu T h
  have hm1 (v : C) : e₁ v∈cl v := by rw [hcl]; simp
  have hm2 (v : C) : e₂ v∈cl v := by rw [hcl]; simp
  have hm3 (v : C) : col v∈cl v := by rw [hcl]; simp
  refine ⟨e₁,e₂,col,⟨hne,?_,?_⟩,?_⟩
  · intro v w hvw hp
    rcases hp with ⟨h1,h2⟩|⟨h1,h2⟩
    · exact hne v (hl v w _ _ hvw (hm1 v) (hm2 v) (h1.symm ▸ hm1 w) (h2.symm ▸ hm2 w))
    · exact hne v (hl v w _ _ hvw (hm1 v) (hm2 v) (h1.symm ▸ hm2 w) (h2.symm ▸ hm1 w))
  · intro v w hvw
    constructor
    · rintro ⟨_,x,hv,hw⟩
      rw [hcl v] at hv
      rw [hcl w] at hw
      simp only [Finset.mem_insert,Finset.mem_singleton] at hv hw
      have htV := hT v
      have htW := hT w
      unfold incident
      rcases hv with rfl|rfl|rfl <;> rcases hw with h|h|h
      · exact Or.inl (Or.inl h)
      · exact Or.inl (Or.inr (Or.inl h))
      · rw [h,htW.2.2] at htV; simp at htV
      · exact Or.inl (Or.inr (Or.inr (Or.inl h)))
      · exact Or.inl (Or.inr (Or.inr (Or.inr h)))
      · rw [h,htW.2.2] at htV; simp at htV
      · rw [h,htW.1] at htV; simp at htV
      · rw [h,htW.2.1] at htV; simp at htV
      · exact Or.inr h
    · rintro (h|h)
      · rcases h with h|h|h|h
        · exact ⟨hvw,e₁ v,hm1 v,h.symm ▸ hm1 w⟩
        · exact ⟨hvw,e₁ v,hm1 v,h.symm ▸ hm2 w⟩
        · exact ⟨hvw,e₂ v,hm2 v,h.symm ▸ hm1 w⟩
        · exact ⟨hvw,e₂ v,hm2 v,h.symm ▸ hm2 w⟩
      · exact ⟨hvw,col v,hm3 v,h.symm ▸ hm3 w⟩
  · intro v w hvw hc hi
    have hh (x : V) (hx : T x=false) (hv : x∈cl v) (hw : x∈cl w) : False := by
      have hEq := hl v w x (col v) hvw hv (hm3 v) hw (hc.symm ▸ hm3 w)
      rw [hEq,(hT v).2.2] at hx
      contradiction
    rcases hi with h|h|h|h
    · exact hh (e₁ v) (hT v).1 (hm1 v) (h.symm ▸ hm1 w)
    · exact hh (e₁ v) (hT v).1 (hm1 v) (h.symm ▸ hm2 w)
    · exact hh (e₂ v) (hT v).2.1 (hm2 v) (h.symm ▸ hm1 w)
    · exact hh (e₂ v) (hT v).2.1 (hm2 v) (h.symm ▸ hm2 w)

-- On the promised linear 3-uniform intersection graphs, ordinary and
-- proper representations exist exactly for the exact-one assignments.
theorem exact_structural_equivalence (cl : C→Finset V) (hl : linear cl) (hu : uniform3 cl)
    (hsize : ∀ x,8≤(Q cl x).card) :
    ((∃ e₁ e₂ col : C→V,RootRep cl e₁ e₂ col) ↔ ∃ T : V→Bool,exactOne cl T) ∧
    ((∃ e₁ e₂ col : C→V,RootRep cl e₁ e₂ col ∧ Proper e₁ e₂ col) ↔ ∃ T : V→Bool,exactOne cl T) := by
  have h1 : (∃ e₁ e₂ col : C→V,RootRep cl e₁ e₂ col) → ∃ T : V→Bool,exactOne cl T := by
    rintro ⟨e₁,e₂,col,h⟩
    exact ordinary_implies_exact_one cl hl hu hsize e₁ e₂ col h
  have h2 : (∃ T : V→Bool,exactOne cl T) → ∃ e₁ e₂ col : C→V,RootRep cl e₁ e₂ col ∧ Proper e₁ e₂ col := by
    rintro ⟨T,h⟩
    exact exact_one_implies_proper cl hl hu T h
  have h3 : (∃ e₁ e₂ col : C→V,RootRep cl e₁ e₂ col ∧ Proper e₁ e₂ col) →
    ∃ e₁ e₂ col : C→V,RootRep cl e₁ e₂ col := by rintro ⟨e₁,e₂,col,h,_⟩; exact ⟨e₁,e₂,col,h⟩
  exact ⟨⟨h1,h3.comp h2⟩,⟨h1.comp h3,h2⟩⟩

noncomputable def neighbors (cl : C→Finset V) (v : C) : Finset C := by
  classical
  exact Finset.univ.filter (adj cl v)

theorem degree_bound (cl : C→Finset V) (hu : uniform3 cl)
    (maxocc : ℕ) (hm : ∀ x,(Q cl x).card≤maxocc) (v : C) :
    (neighbors cl v).card≤3*(maxocc-1) := by
  classical
  let S := fun x=>(Q cl x).erase v
  have hsub : neighbors cl v ⊆ (cl v).biUnion S := by
    intro w hw
    unfold neighbors at hw
    obtain ⟨hne,x,hx,hwx⟩ := (Finset.mem_filter.mp hw).2
    exact Finset.mem_biUnion.mpr ⟨x,hx,Finset.mem_erase.mpr ⟨hne.symm,(mem_Q _ _ _).2 hwx⟩⟩
  calc
    _ ≤ ((cl v).biUnion S).card := Finset.card_le_card hsub
    _ ≤ ∑ x∈cl v,(S x).card := Finset.card_biUnion_le
    _ ≤ ∑ x∈cl v,(maxocc-1) := Finset.sum_le_sum fun x hx=>by
      change ((Q cl x).erase v).card≤maxocc-1
      rw [Finset.card_erase_of_mem ((mem_Q _ _ _).2 hx)]
      have hh := hm x
      omega
    _ = _ := by simp [hu v]

section Latin
variable (base : C→Fin 3→V)

def baseClause (v : C) : Finset V := Finset.univ.image (base v)

omit [Fintype C] [DecidableEq C] in
theorem base_uniform3 (hinj : ∀ v,Function.Injective (base v)) :
    uniform3 (baseClause base) := by
  intro v
  unfold baseClause
  rw [Finset.card_image_of_injective _ (hinj v),Finset.card_univ,Fintype.card_fin]

variable (t : ℕ) [NeZero t]
abbrev LiftC := C×ZMod t×ZMod t

def latinIndex (i j : ZMod t) : Fin 3→ZMod t := ![i,j,i+j]

def liftSlot (a : LiftC (C:=C) t) (k : Fin 3) : V×ZMod t :=
  (base a.1 k,latinIndex t a.2.1 a.2.2 k)

def liftClause (a : LiftC (C:=C) t) : Finset (V×ZMod t) := Finset.univ.image (liftSlot base t a)

omit [Fintype C] [DecidableEq V] [DecidableEq C] [NeZero t] in
theorem lift_slot_injective (hinj : ∀ v,Function.Injective (base v)) (a : LiftC (C:=C) t) :
    Function.Injective (liftSlot base t a) := by
  intro i j h
  apply hinj a.1
  exact congrArg Prod.fst h

omit [Fintype C] [DecidableEq C] [NeZero t] in
theorem lift_uniform3 (hinj : ∀ v,Function.Injective (base v)) :
    uniform3 (liftClause base t) := by
  intro v
  unfold liftClause
  rw [Finset.card_image_of_injective _ (lift_slot_injective base t hinj v),Finset.card_univ,Fintype.card_fin]

omit [Fintype C] [DecidableEq C] [NeZero t] in
theorem lift_primary_mem {a : LiftC (C:=C) t} {x : V×ZMod t}
    (hx : x∈liftClause base t a) : x.1∈baseClause base a.1 := by
  obtain ⟨s,_,he⟩ := Finset.mem_image.mp hx
  exact Finset.mem_image.mpr ⟨s,Finset.mem_univ _,congrArg Prod.fst he⟩

omit [Fintype C] [DecidableEq C] [NeZero t] in
theorem lift_primary_inj (hinj : ∀ v,Function.Injective (base v)) (a : LiftC (C:=C) t)
    {x y : V×ZMod t} (hx : x∈liftClause base t a) (hy : y∈liftClause base t a)
    (he : x.1=y.1) : x=y := by
  obtain ⟨k,_,hk⟩ := Finset.mem_image.mp hx
  obtain ⟨l,_,hl⟩ := Finset.mem_image.mp hy
  have hkl : k=l := hinj a.1 (by rw [←congrArg Prod.fst hk,←congrArg Prod.fst hl] at he; exact he)
  subst l
  exact hk.symm.trans hl

omit [NeZero t] in
theorem latin_two_determine (i j i' j' : ZMod t) (k l : Fin 3) (hkl : k≠l)
    (hk : latinIndex t i j k=latinIndex t i' j' k)
    (hl : latinIndex t i j l=latinIndex t i' j' l) :
    i=i' ∧ j=j' := by
  fin_cases k <;> fin_cases l <;> simp [latinIndex] at hk hl hkl ⊢
  · exact ⟨hk,hl⟩
  · exact ⟨hk,add_left_cancel (hk ▸ hl)⟩
  · exact ⟨hl,hk⟩
  · exact ⟨add_right_cancel (hk ▸ hl),hk⟩
  · exact ⟨hl,add_left_cancel (hl ▸ hk)⟩
  · exact ⟨add_right_cancel (hl ▸ hk),hl⟩

omit [Fintype C] [NeZero t] in
theorem latin_lift_linear (hinj : ∀ v,Function.Injective (base v))
    (hlinear : linear (baseClause base)) :
    linear (liftClause base t) := by
  intro a b x y hab hax hay hbx hby
  by_contra! hxy
  have hxy' : x.1≠y.1 := fun h=>hxy (lift_primary_inj base t hinj a hax hay h)
  have hab' : a.1=b.1 := by
    by_contra! hh
    exact hxy' (hlinear a.1 b.1 x.1 y.1 hh (lift_primary_mem base t hax) (lift_primary_mem base t hay)
      (lift_primary_mem base t hbx) (lift_primary_mem base t hby))
  obtain ⟨a,i,j⟩ := a
  obtain ⟨b,i',j'⟩ := b
  change a=b at hab'
  subst b
  obtain ⟨k,_,hk⟩ := Finset.mem_image.mp hax
  obtain ⟨l,_,hl⟩ := Finset.mem_image.mp hay
  obtain ⟨k',_,hk'⟩ := Finset.mem_image.mp hbx
  obtain ⟨l',_,hl'⟩ := Finset.mem_image.mp hby
  have hkk' : k=k' := hinj a (congrArg Prod.fst (hk.trans hk'.symm))
  have hll' : l=l' := hinj a (congrArg Prod.fst (hl.trans hl'.symm))
  subst k'
  subst l'
  have hkl : k≠l := by
    intro h; subst l
    exact hxy (hk.symm.trans hl)
  have hindices := latin_two_determine t i j i' j' k l hkl
    (congrArg Prod.snd (hk.trans hk'.symm)) (congrArg Prod.snd (hl.trans hl'.symm))
  exact hab (by rw [hindices.1,hindices.2])

omit [Fintype C] [DecidableEq C] in
theorem base_member_iff (a : C) (x : V) :
    x∈baseClause base a ↔ ∃ k : Fin 3,base a k=x := by simp [baseClause]

omit [Fintype C] [DecidableEq C] [NeZero t] in
theorem lift_member_iff (a : LiftC (C:=C) t) (x : V×ZMod t) :
    x∈liftClause base t a ↔ ∃ k : Fin 3,liftSlot base t a k=x := by simp [liftClause]

omit [Fintype C] [DecidableEq C] [NeZero t] in
theorem latin_lift_exactOne (hinj : ∀ v,Function.Injective (base v)) :
    (∃ T : V→Bool,exactOne (baseClause base) T) ↔
      ∃ T : V×ZMod t→Bool,exactOne (liftClause base t) T := by
  constructor
  · rintro ⟨T,hT⟩
    refine ⟨fun x=>T x.1,?_⟩
    intro a
    obtain ⟨x,hx,huniq⟩ := hT a.1
    obtain ⟨k,hk⟩ := (base_member_iff base a.1 x).1 hx.1
    let z := liftSlot base t a k
    have hz : z∈liftClause base t a := Finset.mem_image.mpr ⟨k,Finset.mem_univ _,rfl⟩
    have hzx : z.1=x := hk
    refine ⟨z,⟨hz,by simpa [hzx] using hx.2⟩,?_⟩
    intro y hy
    have hyx := huniq y.1 ⟨lift_primary_mem base t hy.1,hy.2⟩
    exact lift_primary_inj base t hinj a hy.1 hz (hyx.trans hzx.symm)
  · rintro ⟨T,hT⟩
    refine ⟨fun x=>T (x,0),?_⟩
    intro a
    let v : LiftC (C:=C) t := (a,0,0)
    have hzero (x : V) : x∈baseClause base a ↔ (x,0)∈liftClause base t v := by
      rw [base_member_iff,lift_member_iff]
      constructor
      · rintro ⟨k,hk⟩
        refine ⟨k,Prod.ext hk ?_⟩
        fin_cases k <;> simp [v,liftSlot,latinIndex]
      · rintro ⟨k,hk⟩
        exact ⟨k,congrArg Prod.fst hk⟩
    obtain ⟨z,hz,huniq⟩ := hT v
    obtain ⟨k,hk⟩ := (lift_member_iff base t v z).1 hz.1
    have hz0 : z.2=0 := by
      rw [←hk]
      fin_cases k <;> simp [v,liftSlot,latinIndex]
    have he : (z.1,0)=z := Prod.ext rfl hz0.symm
    refine ⟨z.1,⟨?_,?_⟩,?_⟩
    · exact (hzero z.1).2 (he.symm ▸ hz.1)
    · change T (z.1,0)=true; rw [he]; exact hz.2
    · intro x hx
      exact congrArg Prod.fst (huniq (x,0) ⟨(hzero x).1 hx.1,hx.2⟩)

def slotPair (k : Fin 3) (z w : ZMod t) : ZMod t×ZMod t := ![(z,w),(w,z),(w,z-w)] k

def freeIndex (k : Fin 3) (i j : ZMod t) : ZMod t := if k=0 then j else i

omit [NeZero t] in
theorem slotPair_target (k : Fin 3) (z w : ZMod t) :
    latinIndex t (slotPair t k z w).1 (slotPair t k z w).2 k=z := by
  fin_cases k <;> simp [slotPair,latinIndex]

omit [NeZero t] in
theorem slotPair_free (k : Fin 3) (z w : ZMod t) :
    freeIndex t k (slotPair t k z w).1 (slotPair t k z w).2=w := by
  fin_cases k <;> simp [slotPair,freeIndex]

omit [NeZero t] in
theorem slotPair_recover (k : Fin 3) (i j : ZMod t) :
    slotPair t k (latinIndex t i j k) (freeIndex t k i j)=(i,j) := by
  fin_cases k <;> simp [slotPair,freeIndex,latinIndex]

noncomputable def chosenSlot (x : V) (v : Q (baseClause base) x) : Fin 3 :=
  Classical.choose ((base_member_iff base v.val x).1 ((mem_Q _ _ _).1 v.property))

omit [DecidableEq C] in
theorem chosenSlot_eq (x : V) (v : Q (baseClause base) x) :
    base v.val (chosenSlot base x v)=x :=
  Classical.choose_spec ((base_member_iff base v.val x).1 ((mem_Q _ _ _).1 v.property))

noncomputable def occurrenceMap (x : V) (z : ZMod t) :
    (Q (baseClause base) x)×ZMod t → Q (liftClause base t) (x,z) :=
  fun w=>⟨(w.1.val,slotPair t (chosenSlot base x w.1) z w.2), (mem_Q _ _ _).2
    ((lift_member_iff base t _ _).2 ⟨chosenSlot base x w.1,
      Prod.ext (chosenSlot_eq base x w.1) (slotPair_target t _ _ _)⟩)⟩

omit [DecidableEq C] in
theorem occurrenceMap_injective (x : V) (z : ZMod t) :
    Function.Injective (occurrenceMap base t x z) := by
  rintro ⟨a,w⟩ ⟨b,w'⟩ he
  have hv := congrArg (fun q : Q (liftClause base t) (x,z)=>q.val.1) he
  change a.val=b.val at hv
  have hab : a=b := Subtype.ext hv
  subst b
  have hh := congrArg (fun q : Q (liftClause base t) (x,z)=>q.val.2) he
  change slotPair t (chosenSlot base x a) z w=slotPair t (chosenSlot base x a) z w' at hh
  have hh' := congrArg (fun q : ZMod t×ZMod t=>freeIndex t (chosenSlot base x a) q.1 q.2) hh
  dsimp only at hh'
  rw [slotPair_free,slotPair_free] at hh'
  subst w'
  rfl

omit [DecidableEq C] in
theorem occurrenceMap_surjective (hinj : ∀ v,Function.Injective (base v)) (x : V) (z : ZMod t) :
    Function.Surjective (occurrenceMap base t x z) := by
  rintro ⟨⟨a,i,j⟩,ha⟩
  have hmem := (mem_Q _ _ _).1 ha
  have ha' : a∈Q (baseClause base) x := (mem_Q _ _ _).2 (lift_primary_mem base t hmem)
  let v : Q (baseClause base) x := ⟨a,ha'⟩
  obtain ⟨k,hk⟩ := (lift_member_iff base t (a,i,j) (x,z)).1 hmem
  have hk1 : base a k=x := congrArg Prod.fst hk
  have hk2 : latinIndex t i j k=z := congrArg Prod.snd hk
  have hslot : chosenSlot base x v=k := hinj a ((chosenSlot_eq base x v).trans hk1.symm)
  refine ⟨(v,freeIndex t k i j),Subtype.ext ?_⟩
  change (a,slotPair t (chosenSlot base x v) z (freeIndex t k i j))=(a,i,j)
  rw [hslot,←hk2,slotPair_recover]

omit [DecidableEq C] in
theorem latin_occurrence_count (hinj : ∀ v,Function.Injective (base v)) (x : V) (z : ZMod t) :
    (Q (liftClause base t) (x,z)).card=(Q (baseClause base) x).card*t := by
  let e := Equiv.ofBijective (occurrenceMap base t x z)
    ⟨occurrenceMap_injective base t x z,occurrenceMap_surjective base t hinj x z⟩
  have h := Fintype.card_congr e
  simpa [Fintype.card_prod,ZMod.card] using h.symm

-- Complete bounded occurrence lift and proper/ordinary recognition equivalence
-- for every base linear 3-clause family with 1..4 occurrences.
theorem eight_lift_theorem (hinj : ∀ v,Function.Injective (base v))
    (hl : linear (baseClause base))
    (hlo : ∀ x,1≤(Q (baseClause base) x).card)
    (hhi : ∀ x,(Q (baseClause base) x).card≤4) :
    letI : NeZero (8:ℕ) := ⟨by decide⟩
    linear (liftClause base 8) ∧ uniform3 (liftClause base 8) ∧
    (∀ x,8≤(Q (liftClause base 8) x).card ∧ (Q (liftClause base 8) x).card≤32) ∧
    (∀ v,(neighbors (liftClause base 8) v).card≤93) ∧
    ((∃ T : V→Bool,exactOne (baseClause base) T) ↔
      ∃ e₁ e₂ col : LiftC (C:=C) 8→V×ZMod 8,RootRep (liftClause base 8) e₁ e₂ col ∧ Proper e₁ e₂ col) := by
  letI : NeZero (8:ℕ) := ⟨by decide⟩
  have hlin := latin_lift_linear base 8 hinj hl
  have huni := lift_uniform3 base 8 hinj
  have hh (x : V×ZMod 8) : 8≤(Q (liftClause base 8) x).card ∧ (Q (liftClause base 8) x).card≤32 := by
    rcases x with ⟨x,z⟩
    rw [latin_occurrence_count base 8 hinj x z]
    have h1 := hlo x
    have h2 := hhi x
    omega
  refine ⟨hlin,huni,hh,?_,?_⟩
  · intro v
    exact degree_bound (liftClause base 8) huni 32 (fun x=>(hh x).2) v
  · exact (latin_lift_exactOne base 8 hinj).trans
      (exact_structural_equivalence (liftClause base 8) hlin huni (fun x=>(hh x).1)).2.symm

end Latin

-- The six retained Fano lines; omitted line {0,1,2}.
def fano : Fin 6→Finset (Fin 7) :=
  ![{0,3,4},{0,5,6},{1,3,5},{1,4,6},{2,3,6},{2,4,5}]

theorem fano_linear : linear fano := by unfold linear; decide +kernel

theorem fano_uniform3 : uniform3 fano := by unfold uniform3; decide +kernel

theorem fano_degrees : ∀ x : Fin 7,(Q fano x).card=if x.val<3 then 2 else 3 := by decide +kernel

def fanoTruth (x : Fin 7) : Bool := decide (x.val<3)

theorem fano_forcing : ∀ T : Fin 7→Bool, exactOne fano T ↔ T=fanoTruth := by
  unfold exactOne ExistsUnique
  decide +kernel

end LePfender

#print axioms LePfender.mem_Q
#print axioms LePfender.mem_LC
#print axioms LePfender.Q_clique
#print axioms LePfender.LC_clique
#print axioms LePfender.cooccur_unique
#print axioms LePfender.outsider_bound
#print axioms LePfender.shared_label_large
#print axioms LePfender.shared_label_contained
#print axioms LePfender.local_rigidity
#print axioms LePfender.Q_injective
#print axioms LePfender.global_label_unique
#print axioms LePfender.typed_labels_card
#print axioms LePfender.typed_labels_adj
#print axioms LePfender.root_labels_rep
#print axioms LePfender.only_color_label
#print axioms LePfender.ordinary_implies_exact_one
#print axioms LePfender.exactOne_decompose
#print axioms LePfender.exact_one_implies_proper
#print axioms LePfender.exact_structural_equivalence
#print axioms LePfender.degree_bound
#print axioms LePfender.base_uniform3
#print axioms LePfender.lift_slot_injective
#print axioms LePfender.lift_uniform3
#print axioms LePfender.lift_primary_mem
#print axioms LePfender.lift_primary_inj
#print axioms LePfender.latin_two_determine
#print axioms LePfender.latin_lift_linear
#print axioms LePfender.base_member_iff
#print axioms LePfender.lift_member_iff
#print axioms LePfender.latin_lift_exactOne
#print axioms LePfender.slotPair_target
#print axioms LePfender.slotPair_free
#print axioms LePfender.slotPair_recover
#print axioms LePfender.chosenSlot_eq
#print axioms LePfender.occurrenceMap_injective
#print axioms LePfender.occurrenceMap_surjective
#print axioms LePfender.latin_occurrence_count
#print axioms LePfender.eight_lift_theorem
#print axioms LePfender.fano_linear
#print axioms LePfender.fano_uniform3
#print axioms LePfender.fano_degrees
#print axioms LePfender.fano_forcing
