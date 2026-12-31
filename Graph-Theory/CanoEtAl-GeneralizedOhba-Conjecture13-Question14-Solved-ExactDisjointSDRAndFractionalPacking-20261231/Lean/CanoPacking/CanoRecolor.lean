import CanoPacking
open scoped BigOperators
namespace CanoRecolor
open CanoPacking
variable {β α : Type*} [DecidableEq β] [DecidableEq α] [Nonempty α]
omit [Nonempty α] [DecidableEq β] in
theorem image_disjoint_of_avoid (T : Finset β) (f : β→α) (S : Finset α)
    (h : ∀ i∈T,f i∉S) : Disjoint (T.image f) S := by
  apply Finset.disjoint_left.2
  intro x hx hxS
  obtain ⟨i,hi,rfl⟩ := Finset.mem_image.1 hx
  exact h i hi hxS
theorem greedy (T : Finset β) (C : β→Finset α) (hC : ∀ i∈T,T.card≤(C i).card) :
    ∃ f : β→α, (∀ i∈T,f i∈C i) ∧ Set.InjOn f ↑T := by
  classical
  induction T using Finset.induction_on with
  | empty => exact ⟨fun _=>Classical.choice (inferInstance : Nonempty α),by simp,by simp⟩
  | @insert i T hi ih =>
    have hcard := Finset.card_insert_of_notMem hi
    have hCT : ∀ j∈T,T.card≤(C j).card := fun j hj=> (by omega : T.card≤(insert i T).card).trans (hC j (Finset.mem_insert_of_mem hj))
    obtain ⟨f,hf,hinj⟩ := ih hCT
    have hc : (T.image f).card<(C i).card := by
      have h1 := Finset.card_image_le (s:=T) (f:=f)
      have h2 := hC i (Finset.mem_insert_self ..)
      omega
    have hnon : (C i\T.image f).Nonempty := by
      by_contra! hn
      exact (not_le_of_gt hc) (Finset.card_le_card (Finset.sdiff_eq_empty_iff_subset.1 hn))
    obtain ⟨a,ha⟩ := hnon
    obtain ⟨haC,han⟩ := Finset.mem_sdiff.1 ha
    refine ⟨Function.update f i a,?_,?_⟩
    · intro j hj
      rcases Finset.mem_insert.1 hj with rfl|hj
      · simpa using haC
      · have hji : j≠i := fun he=>hi (he ▸ hj)
        simpa [Function.update_of_ne hji] using hf j hj
    · intro j hj m hm he
      rcases Finset.mem_insert.1 hj with hji|hj <;> rcases Finset.mem_insert.1 hm with hmi|hm
      · exact hji.trans hmi.symm
      · subst j
        have hmi : m≠i := fun he=>hi (he ▸ hm)
        have hh : a=f m := by simpa [Function.update_of_ne hmi] using he
        exact False.elim (han (Finset.mem_image.2 ⟨m,hm,hh.symm⟩))
      · subst m
        have hji : j≠i := fun he=>hi (he ▸ hj)
        have hh : f j=a := by simpa [Function.update_of_ne hji] using he
        exact False.elim (han (Finset.mem_image.2 ⟨j,hj,hh⟩))
      · have hji : j≠i := fun he=>hi (he ▸ hj)
        have hmi : m≠i := fun he=>hi (he ▸ hm)
        exact hinj hj hm (by simpa [Function.update_of_ne hji,Function.update_of_ne hmi] using he)
theorem greedy_univ [Fintype β] (C : β→Finset α) (hC : ∀ i,Fintype.card β≤(C i).card) :
    ∃ f : β→α, (∀ i,f i∈C i) ∧ Function.Injective f := by
  obtain ⟨f,hf,hi⟩ := greedy (Finset.univ : Finset β) C (by simpa using hC)
  exact ⟨f,fun i=>hf i (Finset.mem_univ _),fun a b h=>hi (Finset.mem_univ _) (Finset.mem_univ _) h⟩
omit [Nonempty α] [DecidableEq β] in
theorem initial_clique_card [Fintype β] (f : β→α) (hf : Function.Injective f) :
    (used f).card=Fintype.card β := by
  rw [used,Finset.card_image_of_injective _ hf,Finset.card_univ]
theorem reassign_clique [Fintype β] (C : β→Finset α) (f : β→α)
    (hf : Function.Injective f) (hC : ∀ i,f i∈C i)
    (Z : Finset α) (hZ : Z⊆used f) (hroom : ∀ i,Z.card≤(C i\used f).card) :
    ∃ g : β→α, ∃ B : Finset α, Function.Injective g ∧ (∀ i,g i∈C i) ∧
      B.card=Z.card ∧ Disjoint B (used f) ∧ used g=(used f\Z)∪B := by
  classical
  let T := (Finset.univ : Finset β).filter (fun i=>f i∈Z)
  have hTZ : T.image f=Z := by
    ext a
    constructor
    · intro ha
      obtain ⟨i,hi,rfl⟩ := Finset.mem_image.1 ha
      exact (Finset.mem_filter.1 hi).2
    · intro ha
      obtain ⟨i,hi,rfl⟩ := Finset.mem_image.1 (hZ ha)
      exact Finset.mem_image.2 ⟨i,Finset.mem_filter.2 ⟨hi,ha⟩,rfl⟩
  have hT : T.card=Z.card := by rw [←hTZ,Finset.card_image_of_injective _ hf]
  obtain ⟨g,hg,hgi⟩ := greedy T (fun i=>C i\used f) (fun i hi=>by rw [hT]; exact hroom i)
  let B := T.image g
  let g' : β→α := fun i=>if i∈T then g i else f i
  have hBd : Disjoint B (used f) := image_disjoint_of_avoid T g (used f) (fun i hi=>(Finset.mem_sdiff.1 (hg i hi)).2)
  refine ⟨g',B,?_,?_,?_,hBd,?_⟩
  · intro i j he
    by_cases hi : i∈T <;> by_cases hj : j∈T
    · exact hgi hi hj (by simpa [g',hi,hj] using he)
    · have h1 : g i=f j := by simpa [g',hi,hj] using he
      exact False.elim ((Finset.mem_sdiff.1 (hg i hi)).2 (h1 ▸ Finset.mem_image.2 ⟨j,Finset.mem_univ _,rfl⟩))
    · have h1 : f i=g j := by simpa [g',hi,hj] using he
      exact False.elim ((Finset.mem_sdiff.1 (hg j hj)).2 (h1 ▸ Finset.mem_image.2 ⟨i,Finset.mem_univ _,rfl⟩))
    · exact hf (by simpa [g',hi,hj] using he)
  · intro i
    by_cases hi : i∈T
    · simpa [g',hi] using (Finset.mem_sdiff.1 (hg i hi)).1
    · simpa [g',hi] using hC i
  · rw [←hT]
    exact Finset.card_image_iff.2 hgi
  · ext a
    constructor
    · intro ha
      obtain ⟨i,_,rfl⟩ := Finset.mem_image.1 ha
      by_cases hi : i∈T
      · apply Finset.mem_union_right
        change g' i∈B
        rw [show g' i=g i by simp [g',hi]]
        exact Finset.mem_image.2 ⟨i,hi,rfl⟩
      · have hnot : f i∉Z := by intro hz; exact hi (Finset.mem_filter.2 ⟨Finset.mem_univ _,hz⟩)
        apply Finset.mem_union_left
        simpa [g',hi] using (Finset.mem_sdiff.2 ⟨Finset.mem_image.2 ⟨i,Finset.mem_univ _,rfl⟩,hnot⟩ : f i∈used f\Z)
    · intro ha
      rcases Finset.mem_union.1 ha with ha|ha
      · obtain ⟨hS,hn⟩ := Finset.mem_sdiff.1 ha
        obtain ⟨j,_,rfl⟩ := Finset.mem_image.1 hS
        have hnot : j∉T := fun hj=>hn (Finset.mem_filter.1 hj).2
        exact Finset.mem_image.2 ⟨j,Finset.mem_univ _,by simp [g',hnot]⟩
      · obtain ⟨j,hj,rfl⟩ := Finset.mem_image.1 ha
        exact Finset.mem_image.2 ⟨j,Finset.mem_univ _,by simp [g',hj]⟩
variable {γ : Type*} [Fintype β] [Fintype γ] [DecidableEq γ]
def largeType (T : Finset γ) := {v : γ // v∉T}
instance (T : Finset γ) : Fintype (largeType T) := inferInstanceAs (Fintype {v : γ // v∉T})
instance (T : Finset γ) : DecidableEq (largeType T) := inferInstanceAs (DecidableEq {v : γ // v∉T})
def ProperCore (C : β→Finset α) (X : γ→Finset α) (E : Finset (γ×γ))
    (p : β→α) (t : γ→α) : Prop :=
  Function.Injective p ∧ (∀ i,p i∈C i) ∧ (∀ v,t v∈X v) ∧
    Disjoint (used p) (used t) ∧ ∀ e∈E,t e.1≠t e.2
structure PackingWitness (C : β→Finset α) (X : γ→Finset α) (E : Finset (γ×γ))
    (k r l a : ℕ) where
  S : Finset α
  G : Finset α
  T : Finset γ
  q : ℕ
  F : Finset α→Finset α
  A : Finset α→largeType T→Finset α
  El : Finset (largeType T×largeType T)
  hG : G⊆S
  hlG : l≤G.card
  hr : S.card=r
  ha : Fintype.card (largeType T)≤a
  hq : 0<q
  hGsz : (k:ℝ)/4≤(G.card:ℝ)+1-l
  hqsz : (k:ℝ)/(4*a)≤q
  hE : ∀ e∈El,e.1≠e.2
  hEq : 2*El.card≤q
  hF : ∀ I∈G.powersetCard l,(F I).card≤k-l ∧ Disjoint I (F I) ∧ (F I\S).card≤k-r
  hA : ∀ I∈G.powersetCard l,∀ i,q≤(A I i).card ∧ Disjoint S (A I i)
  realized : ∀ I∈G.powersetCard l,∀ f∈good (A I) El,
    ∃ p t, ProperCore C X E p t ∧ used p∪used t=F I∪used f
omit [Nonempty α] [Fintype β] [Fintype γ] [DecidableEq β] [DecidableEq γ] in
theorem sdiff_card_compare (S X : Finset α) (h : S.card≤X.card) : (S\X).card≤(X\S).card := by
  have h1 := Finset.card_sdiff_add_card_inter S X
  have h2 := Finset.card_sdiff_add_card_inter X S
  rw [Finset.inter_comm X S] at h2
  omega
omit [Nonempty α] [Fintype β] [Fintype γ] [DecidableEq β] [DecidableEq γ] in
theorem sdiff_card_lower (X S : Finset α) (k r : ℕ) (hX : X.card=k) (hS : S.card=r) :
    k-r≤(X\S).card := by
  have hh := Finset.card_sdiff_add_card_inter X S
  have h1 : (X∩S).card≤S.card := Finset.card_le_card Finset.inter_subset_right
  omega
omit [Nonempty α] [Fintype β] [Fintype γ] [DecidableEq β] [DecidableEq γ] in
theorem sdiff_union_lower (X S B : Finset α) :
    (X\S).card≤(X\(S∪B)).card+B.card := by
  have he : X\(S∪B)=(X\S)\B := by ext a; simp [Finset.mem_sdiff]; tauto
  rw [he]
  have hh := Finset.card_sdiff_add_card_inter (X\S) B
  have h1 : ((X\S)∩B).card≤B.card := Finset.card_le_card Finset.inter_subset_right
  omega
theorem construct_packing (C : β→Finset α) (X : γ→Finset α) (E : Finset (γ×γ))
    (k r c l a : ℕ) (hr : Fintype.card β=r) (ha : Fintype.card γ=a) (hk : k=r+c+l)
    (hc : 0<c) (hl : 0<l) (hap : 0<a)
    (hC : ∀ i,(C i).card=k) (hX : ∀ v,(X v).card=k)
    (col : γ→Fin c) (hcol : ∀ e∈E,col e.1≠col e.2)
    (hk₁ : 12*(c+l+2)≤k) (hk₂ : 4*a*(c+l)≤k) (hk₃ : 8*a^3≤k) :
    Nonempty (PackingWitness C X E k r l a) := by
  classical
  have hkpos : 0<k := by omega
  have kp : 0<(k:ℝ) := by exact_mod_cast hkpos
  have ap : 0<(a:ℝ) := by exact_mod_cast hap
  obtain ⟨f,hf,hfi⟩ := greedy_univ C (by intro i; rw [hr,hC i]; omega)
  let S := used f
  have hS : S.card=r := (initial_clique_card f hfi).trans hr
  let M := ⌊(k:ℝ)/(2*a)⌋₊
  let T := (Finset.univ : Finset γ).filter (fun v=>(X v\S).card≤M)
  have hM : ∀ v∈T,(S\X v).card≤M := by
    intro v hv
    exact (sdiff_card_compare S (X v) (by rw [hS,hX v]; omega)).trans (Finset.mem_filter.1 hv).2
  have hTcard : T.card≤a := by
    have h := Finset.card_le_univ T
    rwa [ha] at h
  have hMreal : (M:ℝ)≤(k:ℝ)/(2*a) := Nat.floor_le (by positivity)
  have hTreal : (T.card:ℝ)≤a := by exact_mod_cast hTcard
  have hTM : (T.card:ℝ)*(M:ℝ)≤(k:ℝ)/2 := by
    have h := mul_le_mul hTreal hMreal (by positivity) ap.le
    have he : (a:ℝ)*((k:ℝ)/(2*a))=k/2 := by field_simp
    rwa [he] at h
  have hkR : (k:ℝ)=(r:ℝ)+c+l := by exact_mod_cast hk
  have hk₁R : (12:ℝ)*(c+l+2)≤k := by exact_mod_cast hk₁
  have hroom : c+l+T.card*M≤S.card := by
    rw [hS]
    have h : (c:ℝ)+l+(T.card:ℝ)*M≤r := by linarith
    exact_mod_cast h
  obtain ⟨J,G,hJc,hGl,hJS,hGS,hJG,hJGlist,hbudget⟩ := reserve_room S T X M c l hM hroom
  have hGsz : (k:ℝ)/4≤(G.card:ℝ)+1-l := by
    have hb : (S.card:ℝ)≤(G.card:ℝ)+c+(T.card:ℝ)*M := by exact_mod_cast hbudget
    rw [hS] at hb
    linarith
  have hreassign : ∀ I : Finset α,∃ p : β→α,∃ B : Finset α, I∈G.powersetCard l →
      Function.Injective p ∧ (∀ i,p i∈C i) ∧ B.card=c+l ∧ Disjoint B S ∧
        used p=(S\(I∪J))∪B := by
    intro I
    by_cases hI : I∈G.powersetCard l
    · obtain ⟨hIG,hIc⟩ := Finset.mem_powersetCard.1 hI
      have hIS := hIG.trans hGS
      have hIJ : Disjoint I J := Disjoint.mono_left hIG hJG.symm
      have hZc : (I∪J).card=c+l := by rw [Finset.card_union_of_disjoint hIJ,hIc,hJc]; omega
      have hZ : I∪J⊆S := Finset.union_subset hIS hJS
      have hZroom : ∀ i,(I∪J).card≤(C i\S).card := by
        intro i
        rw [hZc]
        have hh := sdiff_card_lower (C i) S k r (hC i) hS
        omega
      obtain ⟨p,B,hp,hpc,hBc,hBd,hpr⟩ := reassign_clique C f hfi hf (I∪J) hZ hZroom
      exact ⟨p,B,fun _=>⟨hp,hpc,hZc ▸ hBc,hBd,hpr⟩⟩
    · exact ⟨f,∅,fun h=>False.elim (hI h)⟩
  choose p B hp using hreassign
  let eJ : J ≃ Fin c := J.equivFin.trans (finCongr hJc)
  let sc : γ→α := fun v=>(eJ.symm (col v)).val
  let U := T.image sc
  have hU : U⊆J := by
    intro x hx
    obtain ⟨v,hv,rfl⟩ := Finset.mem_image.1 hx
    exact (eJ.symm (col v)).property
  have hscX : ∀ v∈T,sc v∈X v := fun v hv=>(hJGlist v hv).1 (eJ.symm (col v)).property
  let F : Finset α→Finset α := fun I=>(S\(I∪J))∪B I∪U
  let A : Finset α→largeType T→Finset α := fun I v=>X v.val\(S∪B I)
  let El := (Finset.univ : Finset (largeType T×largeType T)).filter (fun e=>(e.1.val,e.2.val)∈E)
  let q := ⌈(k:ℝ)/(4*a)⌉₊
  have hlarge : Fintype.card (largeType T)≤a := (Fintype.card_le_of_injective (fun v : largeType T=>v.val) Subtype.val_injective).trans (by rw [ha])
  have hqsz : (k:ℝ)/(4*a)≤q := Nat.le_ceil _
  have hqpos : 0<q := by
    have h : 0<(q:ℝ) := (div_pos kp (by positivity)).trans_le hqsz
    exact_mod_cast h
  have hEq : 2*El.card≤q := by
    have h1 : El.card≤a^2 := by
      have hh := Finset.card_filter_le (Finset.univ : Finset (largeType T×largeType T)) (fun e=>(e.1.val,e.2.val)∈E)
      rw [Finset.card_univ,Fintype.card_prod] at hh
      exact hh.trans (by rw [pow_two]; exact Nat.mul_le_mul hlarge hlarge)
    have h2 : (8:ℝ)*(a:ℝ)^3≤k := by exact_mod_cast hk₃
    have h4 : 2*(a:ℝ)^2≤q := by
      apply le_trans _ hqsz
      apply (le_div_iff₀ (show 0<4*(a:ℝ) by positivity)).2
      nlinarith only [h2]
    have h5 : (El.card:ℝ)≤(a:ℝ)^2 := by exact_mod_cast h1
    have h6 : 2*(El.card:ℝ)≤q := by linarith
    exact_mod_cast h6
  have hEl : ∀ e∈El,e.1≠e.2 := by
    intro e he hn
    have hEE := (Finset.mem_filter.1 he).2
    exact hcol _ hEE (congrArg (fun v : largeType T=>col v.val) hn)
  have hA : ∀ I∈G.powersetCard l,∀ i,q≤(A I i).card ∧ Disjoint S (A I i) := by
    intro I hI i
    have hi : (k:ℝ)/(2*a)<((X i.val\S).card:ℝ) := by
      by_contra! hn
      have hh := (Nat.le_floor_iff (by positivity : 0≤(k:ℝ)/(2*a))).2 hn
      exact i.property (Finset.mem_filter.2 ⟨Finset.mem_univ _,hh⟩)
    have hb : (B I).card=c+l := (hp I hI).2.2.1
    have hdiff := sdiff_union_lower (X i.val) S (B I)
    have hdiffR : ((X i.val\S).card:ℝ)≤((A I i).card:ℝ)+(B I).card := by exact_mod_cast hdiff
    rw [hb,Nat.cast_add] at hdiffR
    have hk₂R : (4:ℝ)*(a:ℝ)*(c+l)≤k := by exact_mod_cast hk₂
    have hcl : (c:ℝ)+l≤(k:ℝ)/(4*a) := (le_div_iff₀ (by positivity : 0<4*(a:ℝ))).2 (by linarith only [hk₂R] )
    have he : (k:ℝ)/(2*a)=2*((k:ℝ)/(4*a)) := by ring
    rw [he] at hi
    refine ⟨Nat.ceil_le.2 (by linarith),?_⟩
    exact Finset.disjoint_left.2 (fun x hxS hxA=>(Finset.mem_sdiff.1 hxA).2 (Finset.mem_union_left _ hxS))
  have hF : ∀ I∈G.powersetCard l,(F I).card≤k-l ∧ Disjoint I (F I) ∧ (F I\S).card≤k-r := by
    intro I hI
    obtain ⟨hIG,hIc⟩ := Finset.mem_powersetCard.1 hI
    obtain ⟨_,_,hBc,hBd,_⟩ := hp I hI
    exact partial_range_structure S I J (B I) U k r c l hS hk (hIG.trans hGS) hJS
      (Disjoint.mono_left hIG hJG.symm) hIc hJc hBd hBc hU
  refine ⟨⟨S,G,T,q,F,A,El,hGS,hGl,hS,hlarge,hqpos,hGsz,hqsz,hEl,hEq,hF,hA,?_⟩⟩
  intro I hI g hg
  obtain ⟨hpi,hpc,hBc,hBd,hpr⟩ := hp I hI
  have hgA := (assignment_mem _ _).1 (Finset.mem_filter.1 hg).1
  have hgE := (Finset.mem_filter.1 hg).2
  let t : γ→α := fun v=>if hv:v∈T then sc v else g ⟨v,hv⟩
  have htX : ∀ v,t v∈X v := by
    intro v
    by_cases hv : v∈T
    · simpa [t,hv] using hscX v hv
    · simpa [t,hv] using (Finset.mem_sdiff.1 (hgA ⟨v,hv⟩)).1
  have htRange : used t=U∪used g := by
    ext x
    constructor
    · intro hx
      obtain ⟨v,_,rfl⟩ := Finset.mem_image.1 hx
      by_cases hv : v∈T
      · apply Finset.mem_union_left
        rw [show t v=sc v by simp [t,hv]]
        exact Finset.mem_image.2 ⟨v,hv,rfl⟩
      · apply Finset.mem_union_right
        rw [show t v=g ⟨v,hv⟩ by simp [t,hv]]
        exact Finset.mem_image.2 ⟨⟨v,hv⟩,Finset.mem_univ _,rfl⟩
    · intro hx
      rcases Finset.mem_union.1 hx with hx|hx
      · obtain ⟨v,hv,rfl⟩ := Finset.mem_image.1 hx
        exact Finset.mem_image.2 ⟨v,Finset.mem_univ _,by simp [t,hv]⟩
      · obtain ⟨v,_,rfl⟩ := Finset.mem_image.1 hx
        exact Finset.mem_image.2 ⟨v.val,Finset.mem_univ _,by simp [t,v.property]⟩
  have hd : Disjoint (used (p I)) (used t) := by
    rw [hpr,htRange]
    apply Finset.disjoint_left.2
    intro x hx hxT
    rcases Finset.mem_union.1 hxT with hxU|hxg
    · have hxJ := hU hxU
      rcases Finset.mem_union.1 hx with hxS|hxB
      · exact (Finset.mem_sdiff.1 hxS).2 (Finset.mem_union_right _ hxJ)
      · exact Finset.disjoint_left.1 hBd hxB (hJS hxJ)
    · obtain ⟨v,_,rfl⟩ := Finset.mem_image.1 hxg
      rcases Finset.mem_union.1 hx with hxS|hxB
      · exact (Finset.mem_sdiff.1 (hgA v)).2 (Finset.mem_union_left _ (Finset.mem_sdiff.1 hxS).1)
      · exact (Finset.mem_sdiff.1 (hgA v)).2 (Finset.mem_union_right _ hxB)
  have hte : ∀ edge∈E,t edge.1≠t edge.2 := by
    intro edge he
    by_cases h1 : edge.1∈T <;> by_cases h2 : edge.2∈T
    · intro hh
      have hsc : sc edge.1=sc edge.2 := by simpa [t,h1,h2] using hh
      exact hcol edge he (eJ.symm.injective (Subtype.ext hsc))
    · intro hh
      have hsc : sc edge.1=g ⟨edge.2,h2⟩ := by simpa [t,h1,h2] using hh
      have hS' : sc edge.1∈S := hJS (eJ.symm (col edge.1)).property
      exact (Finset.mem_sdiff.1 (hgA ⟨edge.2,h2⟩)).2 (Finset.mem_union_left _ (hsc ▸ hS'))
    · intro hh
      have hsc : g ⟨edge.1,h1⟩=sc edge.2 := by simpa [t,h1,h2] using hh
      have hS' : sc edge.2∈S := hJS (eJ.symm (col edge.2)).property
      exact (Finset.mem_sdiff.1 (hgA ⟨edge.1,h1⟩)).2 (Finset.mem_union_left _ (hsc.symm ▸ hS'))
    · have hEL : (⟨edge.1,h1⟩,⟨edge.2,h2⟩)∈El := Finset.mem_filter.2 ⟨Finset.mem_univ _,he⟩
      simpa [t,h1,h2] using hgE _ hEL
  refine ⟨p I,t,⟨hpi,hpc,htX,hd,hte⟩,?_⟩
  rw [hpr,htRange]
  exact (Finset.union_assoc ..).symm
theorem full_fractional_bound (C : β→Finset α) (X : γ→Finset α) (E : Finset (γ×γ))
    (k r c l a : ℕ) (hr : Fintype.card β=r) (ha : Fintype.card γ=a) (hk : k=r+c+l)
    (hc : 0<c) (hl : 0<l) (hap : 0<a) (hla : l≤a)
    (hC : ∀ i,(C i).card=k) (hX : ∀ v,(X v).card=k)
    (col : γ→Fin c) (hcol : ∀ e∈E,col e.1≠col e.2)
    (hk₁ : 12*(c+l+2)≤k) (hk₂ : 4*a*(c+l)≤k) (hk₃ : 8*a^3≤k)
    (Blocks : Finset (Finset α)) (w : Finset α→ℝ)
    (hB : ∀ H∈Blocks,H.card=k) (hw : ∀ H∈Blocks,0≤w H)
    (hcover : ∀ p t, ProperCore C X E p t →
      1≤∑ H∈Blocks,if H⊆used p∪used t then w H else 0) :
    (k:ℝ)^(2*l)/constant a l≤∑ H∈Blocks,w H := by
  obtain ⟨P⟩ := construct_packing C X E k r c l a hr ha hk hc hl hap hC hX col hcol hk₁ hk₂ hk₃
  apply source_fractional_bound P.G P.S k r l a P.q P.F P.A P.El Blocks w P.hG P.hlG P.hr (by omega) (by omega)
    (by omega) hap hla P.ha P.hq P.hGsz P.hqsz P.hE P.hEq P.hF P.hA hB hw
  intro I hI f hf
  obtain ⟨p,t,hpt,hrange⟩ := P.realized I hI f hf
  simpa [hrange] using hcover p t hpt
theorem full_unblocked_range (C : β→Finset α) (X : γ→Finset α) (E : Finset (γ×γ))
    (k r c l a : ℕ) (hr : Fintype.card β=r) (ha : Fintype.card γ=a) (hk : k=r+c+l)
    (hc : 0<c) (hl : 0<l) (hap : 0<a) (hla : l≤a)
    (hC : ∀ i,(C i).card=k) (hX : ∀ v,(X v).card=k)
    (col : γ→Fin c) (hcol : ∀ e∈E,col e.1≠col e.2)
    (hk₁ : 12*(c+l+2)≤k) (hk₂ : 4*a*(c+l)≤k) (hk₃ : 8*a^3≤k)
    (Blocks : Finset (Finset α)) (hB : ∀ H∈Blocks,H.card=k)
    (hsmall : (Blocks.card:ℝ)*constant a l<(k:ℝ)^(2*l)) :
    ∃ p t, ProperCore C X E p t ∧ ∀ H∈Blocks,¬ H⊆used p∪used t := by
  obtain ⟨P⟩ := construct_packing C X E k r c l a hr ha hk hc hl hap hC hX col hcol hk₁ hk₂ hk₃
  obtain ⟨I,hI,f,hf,hn⟩ := source_unblocked_range P.G P.S k r l a P.q P.F P.A P.El Blocks P.hG P.hlG P.hr (by omega) (by omega)
    (by omega) hap hla P.ha P.hq P.hGsz P.hqsz P.hE P.hEq P.hF P.hA hB hsmall
  obtain ⟨p,t,hpt,hrange⟩ := P.realized I hI f hf
  exact ⟨p,t,hpt,hrange ▸ hn⟩
theorem small_core_unblocked (C : β→Finset α) (X : γ→Finset α) (E : Finset (γ×γ))
    (k r a : ℕ) (hr : Fintype.card β=r) (ha : Fintype.card γ=a) (hk : r+a<k)
    (hC : ∀ i,(C i).card=k) (hX : ∀ v,(X v).card=k)
    (hE : ∀ e∈E,e.1≠e.2)
    (Blocks : Finset (Finset α)) (hB : ∀ H∈Blocks,H.card=k) :
    ∃ p t, ProperCore C X E p t ∧ ∀ H∈Blocks,¬ H⊆used p∪used t := by
  let D : β⊕γ→Finset α := Sum.elim C X
  have hD : ∀ i,Fintype.card (β⊕γ)≤(D i).card := by
    intro i
    rw [Fintype.card_sum,hr,ha]
    cases i with
    | inl i => change r+a≤(C i).card; rw [hC i]; omega
    | inr i => change r+a≤(X i).card; rw [hX i]; omega
  obtain ⟨f,hf,hfi⟩ := greedy_univ D hD
  let p : β→α := fun i=>f (.inl i)
  let t : γ→α := fun v=>f (.inr v)
  have hp : Function.Injective p := fun i j h=>Sum.inl.inj (hfi h)
  have hd : Disjoint (used p) (used t) := by
    apply Finset.disjoint_left.2
    intro x hx hx'
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.1 hx
    obtain ⟨v,_,he⟩ := Finset.mem_image.1 hx'
    have hh : (Sum.inr v : β⊕γ)=Sum.inl i := hfi he
    exact Sum.inr_ne_inl hh
  refine ⟨p,t,⟨hp,fun i=>hf (.inl i),fun v=>hf (.inr v),hd,?_⟩,?_⟩
  · intro e he he'
    exact hE e he (Sum.inr.inj (hfi he'))
  · intro H hH hsub
    have h1 := (used_card p).trans_eq hr
    have h2 := (used_card t).trans_eq ha
    have hh := (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)
    rw [hB H hH] at hh
    omega
variable {δ : Type*} [Fintype δ] [DecidableEq δ]
omit [DecidableEq δ] in
theorem actual_join_coloring (C : β→Finset α) (X : γ→Finset α) (Y : δ→Finset α) (E : Finset (γ×γ))
    (k r c l a b : ℕ) (hr : Fintype.card β=r) (ha : Fintype.card γ=a) (hb : Fintype.card δ=b) (hk : k=r+c+l)
    (hc : 0<c) (hl : 0<l) (hap : 0<a)
    (hC : ∀ i,(C i).card=k) (hX : ∀ v,(X v).card=k) (hY : ∀ v,(Y v).card=k)
    (col : γ→Fin c) (hcol : ∀ e∈E,col e.1≠col e.2)
    (hk₁ : 12*(c+l+2)≤k) (hk₂ : 4*a*(c+l)≤k) (hk₃ : 8*a^3≤k)
    (hsmall : (b:ℝ)*constant a l<(k:ℝ)^(2*l)) :
    ∃ (p : β→α) (t : γ→α) (u : δ→α), ProperCore C X E p t ∧ (∀ v,u v∈Y v) ∧
      Disjoint (used p) (used u) ∧ Disjoint (used t) (used u) := by
  classical
  let Blocks := Finset.univ.image Y
  have hB : ∀ H∈Blocks,H.card=k := by
    intro H hH
    obtain ⟨v,_,rfl⟩ := Finset.mem_image.1 hH
    exact hY v
  have hblocked : ∃ p t,ProperCore C X E p t ∧ ∀ H∈Blocks,¬H⊆used p∪used t := by
    by_cases hla : l≤a
    · have hbc : Blocks.card≤b := (Finset.card_image_le (s:=Finset.univ) (f:=Y)).trans_eq (by rw [Finset.card_univ,hb])
      have hbc' : (Blocks.card:ℝ)≤b := by exact_mod_cast hbc
      have hCpos : 0≤constant a l := by unfold constant; positivity
      exact full_unblocked_range C X E k r c l a hr ha hk hc hl hap hla hC hX col hcol hk₁ hk₂ hk₃ Blocks hB
        ((mul_le_mul_of_nonneg_right hbc' hCpos).trans_lt hsmall)
    · exact small_core_unblocked C X E k r a hr ha (by omega) hC hX
        (fun e he hn=>hcol e he (congrArg col hn)) Blocks hB
  obtain ⟨p,t,hpt,hno⟩ := hblocked
  have hpick : ∀ v,∃ a∈Y v,a∉used p∪used t := by
    intro v
    have hn := hno (Y v) (Finset.mem_image.2 ⟨v,Finset.mem_univ _,rfl⟩)
    by_contra! hh
    exact hn hh
  choose u hu hnu using hpick
  have hd : Disjoint (used u) (used p∪used t) := image_disjoint_of_avoid Finset.univ u _ (fun i _=>hnu i)
  obtain ⟨hup,hut⟩ := Finset.disjoint_union_right.1 hd
  exact ⟨p,t,u,hpt,hu,hup.symm,hut.symm⟩
def baseThreshold (a c l : ℕ) : ℕ := max (12*(c+l+2)) (max (4*a*(c+l)) (8*a^3))
noncomputable def choiceT (a c l b : ℕ) : ℕ :=
  baseThreshold a c l + ⌈((b:ℝ)*constant a l) ^ (1/((2*l:ℕ):ℝ))⌉₊ + 1
theorem choiceT_bound (a c l b : ℕ) (hl : 0<l) :
    let t := choiceT a c l b
    let k := t+c+l
    12*(c+l+2)≤k ∧ 4*a*(c+l)≤k ∧ 8*a^3≤k ∧
      (b:ℝ)*constant a l<(k:ℝ)^(2*l) ∧
      (t:ℝ)<(baseThreshold a c l:ℝ)+((b:ℝ)*constant a l)^(1/((2*l:ℕ):ℝ))+2 := by
  intro t k
  let z := (b:ℝ)*constant a l
  let d : ℕ := 2*l
  let y := z^(1/(d:ℝ))
  have hz : 0≤z := by dsimp [z,constant]; positivity
  have hy : 0≤y := Real.rpow_nonneg hz _
  have hd : d≠0 := by dsimp [d]; omega
  have hdR : (d:ℝ)≠0 := by exact_mod_cast hd
  have hpow : y^d=z := by
    dsimp [y]
    rw [← Real.rpow_natCast,← Real.rpow_mul hz]
    have he : (1/(d:ℝ))*(d:ℝ)=1 := by field_simp
    rw [he,Real.rpow_one]
  have ht : t=baseThreshold a c l+⌈y⌉₊+1 := rfl
  have htR : (t:ℝ)=(baseThreshold a c l:ℝ)+(⌈y⌉₊:ℝ)+1 := by exact_mod_cast ht
  have hk : k=t+c+l := rfl
  have hkR : (k:ℝ)=(t:ℝ)+c+l := by exact_mod_cast hk
  have hyt : y<(k:ℝ) := by
    have h := Nat.le_ceil y
    linarith
  have hlt := pow_lt_pow_left₀ hyt hy hd
  rw [hpow] at hlt
  have h1 : 12*(c+l+2)≤baseThreshold a c l := le_max_left ..
  have h2 : 4*a*(c+l)≤baseThreshold a c l := (le_max_left ..).trans (le_max_right ..)
  have h3 : 8*a^3≤baseThreshold a c l := (le_max_right ..).trans (le_max_right ..)
  have htupper := Nat.ceil_lt_add_one hy
  refine ⟨by omega,by omega,by omega,?_ ,?_⟩
  · exact hlt
  · change (t:ℝ)<(baseThreshold a c l:ℝ)+y+2
    linarith
omit [DecidableEq δ] in
theorem uniform_threshold_upper (X : γ→Finset α) (Y : δ→Finset α) (E : Finset (γ×γ))
    (c l a b : ℕ) (ha : Fintype.card γ=a) (hb : Fintype.card δ=b)
    (hc : 0<c) (hl : 0<l) (hap : 0<a) (col : γ→Fin c) (hcol : ∀ e∈E,col e.1≠col e.2)
    (C : Fin (choiceT a c l b)→Finset α)
    (hC : ∀ i,(C i).card=choiceT a c l b+c+l)
    (hX : ∀ v,(X v).card=choiceT a c l b+c+l)
    (hY : ∀ v,(Y v).card=choiceT a c l b+c+l) :
    ∃ (p : Fin (choiceT a c l b)→α) (t : γ→α) (u : δ→α),
      ProperCore C X E p t ∧ (∀ v,u v∈Y v) ∧ Disjoint (used p) (used u) ∧ Disjoint (used t) (used u) := by
  obtain ⟨h1,h2,h3,h4,h5⟩ := choiceT_bound a c l b hl
  exact actual_join_coloring C X Y E (choiceT a c l b+c+l) (choiceT a c l b) c l a b
    (Fintype.card_fin _) ha hb rfl hc hl hap hC hX hY col hcol h1 h2 h3 h4
def SourceQ14Colorable (s t a b : ℕ) : Prop :=
    ∀ (C : Fin t→Finset ℕ) (X : Fin a→Finset ℕ) (Y : Fin b→Finset ℕ),
      (∀ i,(C i).card=t+s+2) → (∀ v,(X v).card=t+s+2) → (∀ v,(Y v).card=t+s+2) →
      ∃ (p : Fin t→ℕ) (u : Fin a→ℕ) (v : Fin b→ℕ),
        Function.Injective p ∧ (∀ i,p i∈C i) ∧ (∀ i,u i∈X i) ∧ (∀ i,v i∈Y i) ∧
          Disjoint (used p) (used u) ∧ Disjoint (used p) (used v) ∧ Disjoint (used u) (used v)
theorem source_Q14_upper (s a b : ℕ) (ha : 0<a) :
    SourceQ14Colorable s (choiceT a 1 (s+1) b) a b := by
  intro C X Y hC hX hY
  let E : Finset (Fin a×Fin a) := ∅
  have hk : choiceT a 1 (s+1) b+1+(s+1)=choiceT a 1 (s+1) b+s+2 := by omega
  obtain ⟨p,t,u,hpt,hu,hd1,hd2⟩ := uniform_threshold_upper X Y E 1 (s+1) a b
    (Fintype.card_fin _) (Fintype.card_fin _) (by omega) (by omega) ha (fun _=>0) (by simp [E]) C
    (by simpa only [hk] using hC) (by simpa only [hk] using hX) (by simpa only [hk] using hY)
  exact ⟨p,t,u,hpt.1,hpt.2.1,hpt.2.2.1,hu,hpt.2.2.2.1,hd1,hd2⟩
noncomputable def tauQ14 (s a b : ℕ) (ha : 0<a) : ℕ := by
  classical
  have h : ∃ t,SourceQ14Colorable s t a b := ⟨choiceT a 1 (s+1) b,source_Q14_upper s a b ha⟩
  exact Nat.find h
theorem tauQ14_minimum (s a b : ℕ) (ha : 0<a) :
    SourceQ14Colorable s (tauQ14 s a b ha) a b ∧
      ∀ t,SourceQ14Colorable s t a b→tauQ14 s a b ha≤t := by
  classical
  have h : ∃ t,SourceQ14Colorable s t a b := ⟨choiceT a 1 (s+1) b,source_Q14_upper s a b ha⟩
  unfold tauQ14
  change SourceQ14Colorable s (Nat.find h) a b ∧ _
  refine ⟨Nat.find_spec h,?_⟩
  intro t ht
  exact Nat.find_min' h ht
theorem source_Q14_growth (s a b : ℕ) (ha : 0<a) :
    (tauQ14 s a b ha:ℝ)<(baseThreshold a 1 (s+1):ℝ)+
      ((b:ℝ)*constant a (s+1))^(1/((2*(s+1):ℕ):ℝ))+2 := by
  have hmin := (tauQ14_minimum s a b ha).2 (choiceT a 1 (s+1) b) (source_Q14_upper s a b ha)
  have hminR : (tauQ14 s a b ha:ℝ)≤choiceT a 1 (s+1) b := by exact_mod_cast hmin
  exact hminR.trans_lt (choiceT_bound a 1 (s+1) b (by omega)).2.2.2.2
theorem full_probability_packing (C : β→Finset α) (X : γ→Finset α) (E : Finset (γ×γ))
    (k r c l a : ℕ) (hr : Fintype.card β=r) (ha : Fintype.card γ=a) (hk : k=r+c+l)
    (hc : 0<c) (hl : 0<l) (hap : 0<a)
    (hC : ∀ i,(C i).card=k) (hX : ∀ v,(X v).card=k)
    (col : γ→Fin c) (hcol : ∀ e∈E,col e.1≠col e.2)
    (hk₁ : 12*(c+l+2)≤k) (hk₂ : 4*a*(c+l)≤k) (hk₃ : 8*a^3≤k) :
    ∃ P : PackingWitness C X E k r l a,
      (∀ I∈P.G.powersetCard l,(good (P.A I) P.El).Nonempty) ∧
      ∀ H : Finset α,H.card=k→blockProbability P.G H l P.F P.A P.El ≤ constant a l/(k:ℝ)^(2*l) := by
  obtain ⟨P⟩ := construct_packing C X E k r c l a hr ha hk hc hl hap hC hX col hcol hk₁ hk₂ hk₃
  refine ⟨P,fun I hI=>good_nonempty (P.A I) P.El P.q P.hq (fun i=>(P.hA I hI i).1) P.hE P.hEq,?_⟩
  intro H hH
  exact source_probability_packing P.G P.S H k r l a P.q P.F P.A P.El P.hG P.hlG hH P.hr (by omega) (by omega)
    (by omega) hap P.ha P.hq P.hGsz P.hqsz P.hE P.hEq P.hF P.hA
end CanoRecolor

#print axioms CanoRecolor.image_disjoint_of_avoid
#print axioms CanoRecolor.greedy
#print axioms CanoRecolor.greedy_univ
#print axioms CanoRecolor.initial_clique_card
#print axioms CanoRecolor.reassign_clique
#print axioms CanoRecolor.sdiff_card_compare
#print axioms CanoRecolor.sdiff_card_lower
#print axioms CanoRecolor.sdiff_union_lower
#print axioms CanoRecolor.construct_packing
#print axioms CanoRecolor.full_fractional_bound
#print axioms CanoRecolor.full_unblocked_range
#print axioms CanoRecolor.small_core_unblocked
#print axioms CanoRecolor.actual_join_coloring
#print axioms CanoRecolor.choiceT_bound
#print axioms CanoRecolor.uniform_threshold_upper
#print axioms CanoRecolor.source_Q14_upper
#print axioms CanoRecolor.tauQ14_minimum
#print axioms CanoRecolor.source_Q14_growth
#print axioms CanoRecolor.full_probability_packing
