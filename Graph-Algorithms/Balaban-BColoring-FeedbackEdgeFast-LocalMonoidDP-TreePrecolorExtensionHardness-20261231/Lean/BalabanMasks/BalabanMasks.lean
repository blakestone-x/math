import Mathlib.Tactic
namespace BalabanMasks
section Endpoint
variable {V C : Type*} [Fintype V] [DecidableEq V] [Fintype C] [DecidableEq C]
def restriction (U : Finset V) (f : V→C) : {v // v∈U}→C := fun v => f v
def neighborColors (G : V→V→Bool) (f : V→C) (v : V) : Finset C :=
  (Finset.univ.filter (fun u => G v u=true)).image f
def fixedExtra (D : V→V→Bool) (U : Finset V) (σ : {v // v∈U}→C) (v : V) : Finset C :=
  (Finset.univ.filter (fun u : {v // v∈U} => D v u=true)).image σ
omit [DecidableEq V] [Fintype C] in
theorem neighbor_split (G F D : V→V→Bool) (U : Finset V)
    (hG : ∀ v u,G v u=(F v u || D v u))
    (hU : ∀ v u,D v u=true → u∈U)
    (f : V→C) (σ : {v // v∈U}→C) (hf : restriction U f=σ) (v : V) :
    neighborColors G f v=neighborColors F f v∪fixedExtra D U σ v := by
  ext c
  simp only [neighborColors,fixedExtra,Finset.mem_image,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_union,hG]
  constructor
  · rintro ⟨u,hu,hc⟩
    rw [Bool.or_eq_true] at hu
    rcases hu with h|h
    · exact Or.inl ⟨u,h,hc⟩
    · right
      refine ⟨⟨u,hU v u h⟩,h,?_⟩
      rw [← hf]
      exact hc
  · rintro (⟨u,hu,hc⟩|⟨u,hu,hc⟩)
    · exact ⟨u,by rw [Bool.or_eq_true]; exact Or.inl hu,hc⟩
    · refine ⟨u,by rw [Bool.or_eq_true]; exact Or.inr hu,?_⟩
      rw [← hf] at hc
      exact hc
omit [Fintype V] in
theorem endpoint_partition (U : Finset V) (A : Finset (V→C)) :
    A.card=∑ σ : ({v // v∈U}→C),(A.filter (fun f => restriction U f=σ)).card := by
  classical
  exact Finset.card_eq_sum_card_fiberwise (f:=restriction U) (t:=Finset.univ)
    (by intro a _; exact Finset.mem_univ _)
omit [DecidableEq C] in
theorem endpoint_branch_count (U : Finset V) :
    Fintype.card ({v // v∈U}→C)=(Fintype.card C)^U.card := by
  rw [Fintype.card_fun,Fintype.card_subtype]
  simp
omit [Fintype V] [DecidableEq V] [Fintype C] in
theorem endpoint_branch_disjoint (U : Finset V) (A : Finset (V→C))
    (σ τ : {v // v∈U}→C) (hne : σ≠τ) :
    Disjoint (A.filter (fun f => restriction U f=σ)) (A.filter (fun f => restriction U f=τ)) := by
  apply Finset.disjoint_left.mpr
  intro f hf ht
  exact hne ((Finset.mem_filter.mp hf).2.symm.trans (Finset.mem_filter.mp ht).2)
omit [DecidableEq V] [Fintype C] in
theorem proper_neighbor_iff (G : V→V→Bool) (f : V→C) (v : V) :
    f v∉neighborColors G f v ↔ ∀ u,G v u=true → f v≠f u := by
  unfold neighborColors
  simp only [Finset.mem_image,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · intro h u hu he
    exact h ⟨u,hu,he.symm⟩
  · rintro h ⟨u,hu,he⟩
    exact h u hu he.symm
end Endpoint
section Count
variable {A B S : Type*} [Fintype S] [DecidableEq S]
def countBy (P : Finset A) (f : A→S) (s : S) : ℕ := (P.filter (fun a => f a=s)).card
def convolve (μ : S→S→S) (u v : S→ℕ) (s : S) : ℕ :=
  ∑ p : S×S, if μ p.1 p.2=s then u p.1*v p.2 else 0
omit [Fintype S] in
theorem countBy_map (P : Finset A) (e : A↪B) (f : B→S) (s : S) :
    countBy (P.map e) f s=countBy P (fun a => f (e a)) s := by
  unfold countBy
  rw [Finset.filter_map,Finset.card_map]
  rfl
theorem countBy_product (PA : Finset A) (PB : Finset B) (f : A→S) (g : B→S)
    (μ : S→S→S) (s : S) :
    countBy (PA×ˢPB) (fun p => μ (f p.1) (g p.2)) s =
      convolve μ (countBy PA f) (countBy PB g) s := by
  classical
  unfold countBy convolve
  let W := (PA×ˢPB).filter (fun p => μ (f p.1) (g p.2)=s)
  change W.card=_
  have h := Finset.card_eq_sum_card_fiberwise (s:=W) (t:=Finset.univ)
    (f:=fun p : A×B => (f p.1,g p.2)) (by intro p _; exact Finset.mem_univ _)
  rw [h]
  apply Finset.sum_congr rfl
  intro p _
  obtain ⟨a,b⟩ := p
  by_cases hs : μ a b=s
  · rw [if_pos hs]
    have he : W.filter (fun p => (f p.1,g p.2)=(a,b)) =
      (PA.filter (fun p => f p=a))×ˢ(PB.filter (fun p => g p=b)) := by
      ext p
      simp only [W,Finset.mem_filter,Finset.mem_product,Prod.mk.injEq]
      constructor
      · rintro ⟨⟨⟨hp,hq⟩,_⟩,rfl,rfl⟩
        exact ⟨⟨hp,rfl⟩,⟨hq,rfl⟩⟩
      · rintro ⟨⟨hp,hfp⟩,⟨hq,hgq⟩⟩
        exact ⟨⟨⟨hp,hq⟩,by rw [hfp,hgq]; exact hs⟩,hfp,hgq⟩
    rw [he,Finset.card_product]
  · rw [if_neg hs]
    have he : W.filter (fun p => (f p.1,g p.2)=(a,b)) = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro p hp
      simp only [W,Finset.mem_filter,Prod.mk.injEq] at hp
      exact hs (by rw [← hp.2.1,← hp.2.2]; exact hp.1.2)
    rw [he,Finset.card_empty]
def consEmbedding (A : Type*) : A×List A ↪ List A :=
  ⟨fun p => p.1::p.2,by intro p q h; simpa [Prod.ext_iff] using h⟩
def population : List (Finset A)→Finset (List A)
  | [] => {[]}
  | P::Ps => (P×ˢpopulation Ps).map (consEmbedding A)
def summary (μ : S→S→S) (e : S) (f : A→S) : List A→S
  | [] => e
  | a::as => μ (f a) (summary μ e f as)
def dp (μ : S→S→S) (e : S) (f : A→S) : List (Finset A)→S→ℕ
  | [],s => if e=s then 1 else 0
  | P::Ps,s => convolve μ (countBy P f) (dp μ e f Ps) s
theorem population_semantics (Ps : List (Finset A)) (xs : List A) :
    xs∈population Ps ↔ List.Forall₂ (fun P a => a∈P) Ps xs := by
  induction Ps generalizing xs with
  | nil => cases xs <;> simp [population]
  | cons P Ps ih =>
    cases xs with
    | nil => simp [population,consEmbedding]
    | cons a as =>
      simp [population,consEmbedding,ih,Finset.mem_map,Finset.mem_product]
theorem dp_exact (μ : S→S→S) (e : S) (f : A→S) (Ps : List (Finset A)) (s : S) :
    dp μ e f Ps s=countBy (population Ps) (summary μ e f) s := by
  induction Ps generalizing s with
  | nil =>
    rw [dp,countBy,population,Finset.filter_singleton,summary]
    split_ifs <;> simp
  | cons P Ps ih =>
    rw [dp,population,countBy_map]
    rw [show (fun a : A×List A => summary μ e f ((consEmbedding A) a)) =
      (fun a => μ (f a.1) (summary μ e f a.2)) by rfl,countBy_product]
    rw [funext ih]
theorem population_total_count (Ps : List (Finset A)) :
    (population Ps).card=(Ps.map Finset.card).prod := by
  induction Ps with
  | nil => simp [population]
  | cons P Ps ih => simp [population,ih,Finset.card_product]
theorem countBy_partition (P : Finset A) (f : A→S) :
    P.card=∑ s : S,countBy P f s :=
  Finset.card_eq_sum_card_fiberwise (f:=f) (t:=Finset.univ) (by intro a _; exact Finset.mem_univ _)
theorem dp_total (μ : S→S→S) (e : S) (f : A→S) (Ps : List (Finset A)) :
    ∑ s : S,dp μ e f Ps s=(Ps.map Finset.card).prod := by
  simp_rw [dp_exact]
  rw [← countBy_partition,population_total_count]
end Count
section Finish
variable {A S T : Type*} [Fintype S] [DecidableEq S] [DecidableEq T]
def finishCount (ok : S→Bool) (finish : S→T) (u : S→ℕ) (t : T) : ℕ :=
  ∑ s : S, if ok s=true ∧ finish s=t then u s else 0
theorem count_finish (P : Finset A) (f : A→S) (ok : S→Bool) (finish : S→T) (t : T) :
    countBy (P.filter (fun a => ok (f a)=true)) (fun a => finish (f a)) t =
      finishCount ok finish (countBy P f) t := by
  classical
  unfold countBy finishCount
  let W := (P.filter (fun a => ok (f a)=true)).filter (fun a => finish (f a)=t)
  change W.card=_
  rw [Finset.card_eq_sum_card_fiberwise (s:=W) (f:=f) (t:=Finset.univ)
    (by intro a _; exact Finset.mem_univ _)]
  apply Finset.sum_congr rfl
  intro s _
  by_cases hs : ok s=true ∧ finish s=t
  · rw [if_pos hs]
    congr 1
    ext a
    simp only [W,Finset.mem_filter]
    constructor
    · rintro ⟨⟨⟨hP,_⟩,_⟩,hf⟩
      exact ⟨hP,hf⟩
    · rintro ⟨hP,hf⟩
      exact ⟨⟨⟨hP,by rw [hf]; exact hs.1⟩,by rw [hf]; exact hs.2⟩,hf⟩
  · rw [if_neg hs]
    have he : W.filter (fun a => f a=s)=∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro a ha
      simp only [W,Finset.mem_filter] at ha
      apply hs
      rw [← ha.2]
      exact ⟨ha.1.1.2,ha.1.2⟩
    rw [he,Finset.card_empty]
end Finish
section Masks
variable {C Q A : Type*} [Fintype C] [DecidableEq C] [Fintype Q] [DecidableEq Q]
abbrev Mask (C Q : Type*) := Finset C × Finset Q
def merge (s t : Mask C Q) : Mask C Q := (s.1∪t.1,s.2∪t.2)
def emptyMask : Mask C Q := (∅,∅)
def childMask (own : A→C) (features : A→Finset Q) (a : A) : Mask C Q :=
  ({own a},features a)
def childColors (own : A→C) (xs : List A) : Finset C := (xs.map own).toFinset
def childFeatures (features : A→Finset Q) (xs : List A) : Finset Q :=
  xs.foldr (fun a acc => features a∪acc) ∅
omit [DecidableEq C] [DecidableEq Q] in
theorem mask_card :
    Fintype.card (Mask C Q)=2^(Fintype.card C+Fintype.card Q) := by
  simp [Mask,Fintype.card_prod,Fintype.card_finset,pow_add]
omit [Fintype C] [Fintype Q] in
theorem summary_mask (own : A→C) (features : A→Finset Q) (xs : List A) :
    summary merge emptyMask (childMask own features) xs=(childColors own xs,childFeatures features xs) := by
  induction xs with
  | nil => simp [summary,emptyMask,childColors,childFeatures]
  | cons a xs ih =>
    rw [summary,ih]
    simp [merge,childMask,childColors,childFeatures]
def parentMask (d : Option C) : Finset C :=
  match d with
  | none => ∅
  | some c => {c}
def fullColors (extra : Finset C) (d : Option C) (s : Mask C Q) : Finset C :=
  extra∪s.1∪parentMask d
def nodeOK (P : C→Finset C→Bool) (c : C) (d : Option C)
    (extra : Finset C) (s : Mask C Q) : Bool := P c (fullColors extra d s)
def nodeFinish (F : C→Finset C→Finset Q) (c : C) (d : Option C)
    (extra : Finset C) (s : Mask C Q) : Finset Q :=
  s.2∪F c (fullColors extra d s)
omit [Fintype C] [Fintype Q] in
theorem fullColors_exact (own : A→C) (features : A→Finset Q) (xs : List A)
    (extra : Finset C) (d : Option C) :
    fullColors extra d (summary merge emptyMask (childMask own features) xs) =
      extra∪childColors own xs∪parentMask d := by rw [summary_mask]; rfl
theorem node_count_exact (own : A→C) (features : A→Finset Q) (Ps : List (Finset A))
    (P : C→Finset C→Bool) (F : C→Finset C→Finset Q) (c : C) (d : Option C)
    (extra : Finset C) (target : Finset Q) :
    ((population Ps).filter (fun xs =>
      P c (extra∪childColors own xs∪parentMask d)=true ∧
      childFeatures features xs∪F c (extra∪childColors own xs∪parentMask d)=target)).card =
    finishCount (nodeOK P c d extra) (nodeFinish F c d extra)
      (dp merge emptyMask (childMask own features) Ps) target := by
  classical
  rw [show dp merge emptyMask (childMask own features) Ps =
    countBy (population Ps) (summary merge emptyMask (childMask own features)) by funext s; exact dp_exact _ _ _ _ _]
  rw [← count_finish]
  unfold countBy
  rw [Finset.filter_filter]
  congr 1
  ext xs
  simp only [Finset.mem_filter, nodeOK,nodeFinish,fullColors,summary_mask]
end Masks
section BColor
variable {V C : Type*} [Fintype V] [Fintype C] [DecidableEq C]
def bFeature (c : C) (s : Finset C) : Finset C :=
  if s=Finset.univ.erase c then {c} else ∅
theorem b_feature_iff (c t : C) (s : Finset C) (hp : c∉s) :
    t∈bFeature c s ↔ t=c ∧ ∀ d:C,d≠c → d∈s := by
  unfold bFeature
  by_cases hs : s=Finset.univ.erase c
  · rw [if_pos hs]
    simp [hs]
  · rw [if_neg hs]
    simp only [Finset.notMem_empty, false_iff]
    rintro ⟨rfl,h⟩
    apply hs
    ext d
    by_cases hd : d=t
    · subst d; simp [hp]
    · simp [hd,h d hd]
theorem b_global_iff (G : V→V→Bool) (f : V→C)
    (hp : ∀ v,f v∉neighborColors G f v) :
    (Finset.univ.biUnion (fun v => bFeature (f v) (neighborColors G f v)))=Finset.univ ↔
      ∀ t:C,∃ v:V,f v=t ∧ ∀ d:C,d≠t → d∈neighborColors G f v := by
  classical
  constructor
  · intro h t
    have hh : t∈Finset.univ.biUnion (fun v => bFeature (f v) (neighborColors G f v)) := by rw [h]; simp
    obtain ⟨v,_,hv⟩ := Finset.mem_biUnion.mp hh
    obtain ⟨he,hcov⟩ := (b_feature_iff (f v) t _ (hp v)).mp hv
    exact ⟨v,he.symm,by rw [he]; exact hcov⟩
  · intro h
    apply Finset.eq_univ_of_forall
    intro t
    obtain ⟨v,he,hcov⟩ := h t
    exact Finset.mem_biUnion.mpr ⟨v,Finset.mem_univ _,(b_feature_iff _ _ _ (hp v)).mpr
      ⟨he.symm,by rw [he]; exact hcov⟩⟩
end BColor
section Minimum
variable {A B S T : Type*} [DecidableEq S]
def IsBest (P : Finset A) (f : A→S) (cost : A→ℚ) (s : S) (m : ℚ) : Prop :=
  (∃ a∈P, f a=s ∧ cost a=m) ∧ (∀ a∈P,f a=s → m≤cost a)
theorem best_exists (P : Finset A) (f : A→S) (cost : A→ℚ) (s : S)
    (h : ∃ a∈P,f a=s) : ∃ m,IsBest P f cost s m := by
  classical
  let W := (P.filter (fun a => f a=s)).image cost
  have hW : W.Nonempty := by
    obtain ⟨a,ha,hf⟩ := h
    exact ⟨cost a,Finset.mem_image.mpr ⟨a,Finset.mem_filter.mpr ⟨ha,hf⟩,rfl⟩⟩
  let m := W.min' hW
  obtain ⟨a,ha,he⟩ := Finset.mem_image.mp (Finset.min'_mem W hW)
  have ha' := Finset.mem_filter.mp ha
  exact ⟨m,⟨a,ha'.1,ha'.2,he⟩,fun a ha hf =>
    Finset.min'_le W _ (Finset.mem_image.mpr ⟨a,Finset.mem_filter.mpr ⟨ha,hf⟩,rfl⟩)⟩
omit [DecidableEq S] in
theorem best_unique (P : Finset A) (f : A→S) (cost : A→ℚ) (s : S) (m n : ℚ)
    (hm : IsBest P f cost s m) (hn : IsBest P f cost s n) : m=n := by
  obtain ⟨a,ha,hfa,hca⟩ := hm.1
  obtain ⟨b,hb,hfb,hcb⟩ := hn.1
  exact le_antisymm (hcb ▸ hm.2 b hb hfb) (hca ▸ hn.2 a ha hfa)
omit [DecidableEq S] in
theorem best_fixed_pair (PA : Finset A) (PB : Finset B) (f : A→S) (g : B→S)
    (ca : A→ℚ) (cb : B→ℚ) (s t : S) (m n : ℚ)
    (hm : IsBest PA f ca s m) (hn : IsBest PB g cb t n) :
    IsBest (PA×ˢPB) (fun p => (f p.1,g p.2)) (fun p => ca p.1+cb p.2) (s,t) (m+n) := by
  obtain ⟨a,ha,hfa,hca⟩ := hm.1
  obtain ⟨b,hb,hgb,hcb⟩ := hn.1
  refine ⟨⟨(a,b),Finset.mem_product.mpr ⟨ha,hb⟩,Prod.ext hfa hgb,by simp [hca,hcb]⟩,?_⟩
  intro p hp hstate
  exact add_le_add (hm.2 p.1 (Finset.mem_product.mp hp).1 (congrArg Prod.fst hstate))
    (hn.2 p.2 (Finset.mem_product.mp hp).2 (congrArg Prod.snd hstate))
theorem best_product_iff (PA : Finset A) (PB : Finset B) (f : A→S) (g : B→S)
    (ca : A→ℚ) (cb : B→ℚ) (μ : S→S→S) (s : S) (m : ℚ) :
    IsBest (PA×ˢPB) (fun p => μ (f p.1) (g p.2)) (fun p => ca p.1+cb p.2) s m ↔
    (∃ x y a b, μ x y=s ∧ IsBest PA f ca x a ∧ IsBest PB g cb y b ∧ m=a+b) ∧
    (∀ x y a b, μ x y=s → IsBest PA f ca x a → IsBest PB g cb y b → m≤a+b) := by
  constructor
  · intro hm
    obtain ⟨p,hp,hs,hcost⟩ := hm.1
    obtain ⟨hp1,hp2⟩ := Finset.mem_product.mp hp
    have ha : IsBest PA f ca (f p.1) (ca p.1) := by
      refine ⟨⟨p.1,hp1,rfl,rfl⟩,?_⟩
      intro a ha he
      have hh := hm.2 (a,p.2) (Finset.mem_product.mpr ⟨ha,hp2⟩) (by simpa [he] using hs)
      dsimp at hh hcost
      linarith
    have hb : IsBest PB g cb (g p.2) (cb p.2) := by
      refine ⟨⟨p.2,hp2,rfl,rfl⟩,?_⟩
      intro b hb he
      have hh := hm.2 (p.1,b) (Finset.mem_product.mpr ⟨hp1,hb⟩) (by simpa [he] using hs)
      dsimp at hh hcost
      linarith
    refine ⟨⟨f p.1,g p.2,ca p.1,cb p.2,hs,ha,hb,hcost.symm⟩,?_⟩
    intro x y a b hμ hA hB
    obtain ⟨u,hu,hfu,hcu⟩ := hA.1
    obtain ⟨v,hv,hgv,hcv⟩ := hB.1
    have hh := hm.2 (u,v) (Finset.mem_product.mpr ⟨hu,hv⟩) (by simpa [hfu,hgv] using hμ)
    simpa [hcu,hcv] using hh
  · rintro ⟨⟨x,y,a,b,hμ,hA,hB,hm⟩,hmin⟩
    obtain ⟨u,hu,hfu,hcu⟩ := hA.1
    obtain ⟨v,hv,hgv,hcv⟩ := hB.1
    refine ⟨⟨(u,v),Finset.mem_product.mpr ⟨hu,hv⟩,by simp [hfu,hgv,hμ],by simp [hcu,hcv,hm]⟩,?_⟩
    intro p hp hs
    obtain ⟨hp1,hp2⟩ := Finset.mem_product.mp hp
    obtain ⟨a',ha'⟩ := best_exists PA f ca (f p.1) ⟨p.1,hp1,rfl⟩
    obtain ⟨b',hb'⟩ := best_exists PB g cb (g p.2) ⟨p.2,hp2,rfl⟩
    exact (hmin _ _ _ _ hs ha' hb').trans (add_le_add (ha'.2 _ hp1 rfl) (hb'.2 _ hp2 rfl))
omit [DecidableEq S] in
theorem best_map (P : Finset A) (e : A↪B) (f : B→S) (cost : B→ℚ) (s : S) (m : ℚ) :
    IsBest (P.map e) f cost s m ↔ IsBest P (fun a => f (e a)) (fun a => cost (e a)) s m := by
  constructor
  · intro h
    obtain ⟨b,hb,hfb,hcb⟩ := h.1
    obtain ⟨a,ha,rfl⟩ := Finset.mem_map.mp hb
    exact ⟨⟨a,ha,hfb,hcb⟩,fun a ha hf => h.2 (e a) (Finset.mem_map.mpr ⟨a,ha,rfl⟩) hf⟩
  · intro h
    obtain ⟨a,ha,hfa,hca⟩ := h.1
    refine ⟨⟨e a,Finset.mem_map.mpr ⟨a,ha,rfl⟩,hfa,hca⟩,?_⟩
    intro b hb hf
    obtain ⟨a,ha,rfl⟩ := Finset.mem_map.mp hb
    exact h.2 a ha hf
def listCost (cost : A→ℚ) (xs : List A) : ℚ := (xs.map cost).sum
theorem best_step (μ : S→S→S) (e : S) (f : A→S) (cost : A→ℚ)
    (P : Finset A) (Ps : List (Finset A)) (s : S) (m : ℚ) :
    IsBest (population (P::Ps)) (summary μ e f) (listCost cost) s m ↔
    (∃ x y a b, μ x y=s ∧ IsBest P f cost x a ∧
        IsBest (population Ps) (summary μ e f) (listCost cost) y b ∧ m=a+b) ∧
    (∀ x y a b, μ x y=s → IsBest P f cost x a →
      IsBest (population Ps) (summary μ e f) (listCost cost) y b → m≤a+b) := by
  rw [population,best_map]
  exact best_product_iff P (population Ps) f (summary μ e f) cost (listCost cost) μ s m
theorem best_finish [DecidableEq T] (P : Finset A) (f : A→S) (cost : A→ℚ)
    (ok : S→Bool) (finish : S→T) (w : S→ℚ) (t : T) (m : ℚ) :
    IsBest (P.filter (fun a => ok (f a)=true)) (fun a => finish (f a))
      (fun a => cost a+w (f a)) t m ↔
    (∃ s b,ok s=true ∧ finish s=t ∧ IsBest P f cost s b ∧ m=b+w s) ∧
      (∀ s b,ok s=true → finish s=t → IsBest P f cost s b → m≤b+w s) := by
  constructor
  · intro h
    obtain ⟨a,ha,hfa,hca⟩ := h.1
    dsimp only at hfa hca
    obtain ⟨haP,haok⟩ := Finset.mem_filter.mp ha
    have hb : IsBest P f cost (f a) (cost a) := by
      refine ⟨⟨a,haP,rfl,rfl⟩,?_⟩
      intro b hb hf
      have hh := h.2 b (Finset.mem_filter.mpr ⟨hb,by rwa [hf]⟩) (by change finish (f b)=t; rwa [hf])
      change m≤cost b+w (f b) at hh
      rw [hf] at hh
      linarith
    refine ⟨⟨f a,cost a,haok,hfa,hb,hca.symm⟩,?_⟩
    intro s b hok ht hb
    obtain ⟨a,ha,hfa,hca⟩ := hb.1
    have hh := h.2 a (Finset.mem_filter.mpr ⟨ha,by rwa [hfa]⟩) (by change finish (f a)=t; rwa [hfa])
    change m≤cost a+w (f a) at hh
    rwa [hfa,hca] at hh
  · rintro ⟨⟨s,b,hok,hfinish,hb,hm⟩,hmin⟩
    obtain ⟨a,ha,hfa,hca⟩ := hb.1
    refine ⟨⟨a,Finset.mem_filter.mpr ⟨ha,by rwa [hfa]⟩,by change finish (f a)=t; rwa [hfa],by change cost a+w (f a)=m; rw [hfa,hca,hm]⟩,?_⟩
    intro a ha hfa
    obtain ⟨haP,haok⟩ := Finset.mem_filter.mp ha
    obtain ⟨b',hb'⟩ := best_exists P f cost (f a) ⟨a,haP,rfl⟩
    exact (hmin (f a) b' haok hfa hb').trans (add_le_add (hb'.2 a haP rfl) (le_refl _))
end Minimum
section TreeModel
universe u
mutual
inductive RTree (V : Type u) where
  | node : V → RForest V → RTree V
inductive RForest (V : Type u) where
  | nil
  | cons : RTree V → RForest V → RForest V
end
inductive Painted (V C Q : Type*) where
  | node : V→C→Finset Q→List (Painted V C Q)→Painted V C Q
def Painted.own {V C Q : Type*} : Painted V C Q→C
  | .node _ c _ _ => c
def Painted.features {V C Q : Type*} : Painted V C Q→Finset Q
  | .node _ _ M _ => M
variable {V : Type u} {C Q : Type*} [Fintype C] [DecidableEq C] [Fintype Q] [DecidableEq Q]
structure Rule (V C Q : Type*) where
  allowed : V→C→Finset C→Bool
  features : V→C→Finset C→Finset Q
  extra : V→Finset C
def paintEmbedding (rule : Rule V C Q) (v : V) (c : C) (d : Option C) :
    List (Painted V C Q) ↪ Painted V C Q :=
  ⟨fun xs => Painted.node v c
    (nodeFinish (rule.features v) c d (rule.extra v) (summary merge emptyMask (childMask Painted.own Painted.features) xs)) xs,
    by intro xs ys h; exact (Painted.node.inj h).2.2.2⟩
def paintOK (rule : Rule V C Q) (v : V) (c : C) (d : Option C) (xs : List (Painted V C Q)) : Bool :=
  nodeOK (rule.allowed v) c d (rule.extra v) (summary merge emptyMask (childMask Painted.own Painted.features) xs)
mutual
noncomputable def treePopulation (rule : Rule V C Q) : RTree V→Option C→Finset (Painted V C Q)
  | .node v fs,d => by
    classical
    exact Finset.univ.biUnion (fun c =>
      ((population (forestPopulations rule fs (some c))).filter (fun xs => paintOK rule v c d xs=true)).map (paintEmbedding rule v c d))
noncomputable def forestPopulations (rule : Rule V C Q) :
    RForest V→Option C→List (Finset (Painted V C Q))
  | .nil,_ => []
  | .cons t fs,d => treePopulation rule t d::forestPopulations rule fs d
end
mutual
def validTree (rule : Rule V C Q) : RTree V→Painted V C Q→Option C→Prop
  | .node v fs,.node w c M xs,d =>
    w=v ∧ validForest rule fs xs (some c) ∧ paintOK rule v c d xs=true ∧
      M=nodeFinish (rule.features v) c d (rule.extra v) (summary merge emptyMask (childMask Painted.own Painted.features) xs)
def validForest (rule : Rule V C Q) : RForest V→List (Painted V C Q)→Option C→Prop
  | .nil,[],_ => True
  | .nil,_::_,_ => False
  | .cons _ _,[],_ => False
  | .cons t fs,x::xs,d => validTree rule t x d ∧ validForest rule fs xs d
end
set_option linter.unusedSectionVars false in
mutual
theorem tree_population_semantics (rule : Rule V C Q) (t : RTree V) (p : Painted V C Q) (d : Option C) :
    p∈treePopulation rule t d ↔ validTree rule t p d := by
  classical
  cases t with
  | node v fs =>
    cases p with
    | node w c M xs =>
      rw [treePopulation,validTree]
      simp only [Finset.mem_biUnion,Finset.mem_univ,true_and,Finset.mem_map,Finset.mem_filter,paintEmbedding,
        Function.Embedding.coeFn_mk,Painted.node.injEq]
      constructor
      · rintro ⟨e,ys,⟨hy,hok⟩,rfl,rfl,he,rfl⟩
        exact ⟨rfl,(forest_population_semantics rule fs ys (some e)).mp hy,hok,he.symm⟩
      · rintro ⟨rfl,hvalid,hok,he⟩
        refine ⟨c,xs,⟨(forest_population_semantics rule fs xs (some c)).mpr hvalid,hok⟩,rfl,rfl,he.symm,rfl⟩
theorem forest_population_semantics (rule : Rule V C Q) (fs : RForest V) (ps : List (Painted V C Q)) (d : Option C) :
    ps∈population (forestPopulations rule fs d) ↔ validForest rule fs ps d := by
  classical
  cases fs with
  | nil => cases ps <;> simp [forestPopulations,population,validForest]
  | cons t fs =>
    cases ps with
    | nil => simp [forestPopulations,population,consEmbedding,validForest]
    | cons p ps =>
      rw [forestPopulations,validForest,population]
      simp only [Finset.mem_map,Finset.mem_product,consEmbedding,Function.Embedding.coeFn_mk,List.cons.injEq]
      constructor
      · rintro ⟨⟨x,xs⟩,⟨hx,hxs⟩,rfl,rfl⟩
        exact ⟨(tree_population_semantics rule t x d).mp hx,(forest_population_semantics rule fs xs d).mp hxs⟩
      · rintro ⟨hp,hps⟩
        exact ⟨(p,ps),⟨(tree_population_semantics rule t p d).mpr hp,(forest_population_semantics rule fs ps d).mpr hps⟩,rfl,rfl⟩
end
noncomputable def nodeSlice (rule : Rule V C Q) (v : V) (fs : RForest V) (d : Option C) (c : C) :
    Finset (Painted V C Q) := by
  classical
  exact ((population (forestPopulations rule fs (some c))).filter (fun xs => paintOK rule v c d xs=true)).map
    (paintEmbedding rule v c d)
omit [Fintype Q] in
theorem slice_own (rule : Rule V C Q) (v : V) (fs : RForest V) (d : Option C) (c : C) (p : Painted V C Q)
    (hp : p∈nodeSlice rule v fs d c) : p.own=c := by
  classical
  obtain ⟨xs,_,rfl⟩ := Finset.mem_map.mp hp
  rfl
omit [Fintype Q] in
theorem tree_own_slice (rule : Rule V C Q) (v : V) (fs : RForest V) (d : Option C) (c : C) :
    (treePopulation rule (.node v fs) d).filter (fun p => p.own=c)=nodeSlice rule v fs d c := by
  classical
  ext p
  rw [Finset.mem_filter]
  rw [treePopulation]
  change (p∈Finset.univ.biUnion (nodeSlice rule v fs d) ∧ p.own=c) ↔ p∈nodeSlice rule v fs d c
  constructor
  · rintro ⟨hp,hc⟩
    obtain ⟨e,_,he⟩ := Finset.mem_biUnion.mp hp
    have hown := slice_own rule v fs d e p he
    have hec : e=c := hown.symm.trans hc
    rwa [hec] at he
  · intro hp
    exact ⟨Finset.mem_biUnion.mpr ⟨c,Finset.mem_univ _,hp⟩,slice_own rule v fs d c p hp⟩
theorem tree_count_node (rule : Rule V C Q) (v : V) (fs : RForest V) (d : Option C) (c : C) (M : Finset Q) :
    countBy (treePopulation rule (.node v fs) d) (fun p => (p.own,p.features)) (c,M) =
      finishCount (nodeOK (rule.allowed v) c d (rule.extra v)) (nodeFinish (rule.features v) c d (rule.extra v))
        (dp merge emptyMask (childMask Painted.own Painted.features) (forestPopulations rule fs (some c))) M := by
  classical
  unfold countBy
  have hf : (treePopulation rule (.node v fs) d).filter (fun p => (p.own,p.features)=(c,M)) =
    ((treePopulation rule (.node v fs) d).filter (fun p => p.own=c)).filter (fun p => p.features=M) := by
    ext p
    simp only [Finset.mem_filter,Prod.mk.injEq,and_assoc]
  rw [hf,tree_own_slice]
  change countBy (nodeSlice rule v fs d c) Painted.features M=_
  unfold nodeSlice
  rw [countBy_map]
  rw [show dp merge emptyMask (childMask Painted.own Painted.features) (forestPopulations rule fs (some c)) =
    countBy (population (forestPopulations rule fs (some c))) (summary merge emptyMask (childMask Painted.own Painted.features)) by funext s; exact dp_exact _ _ _ _ _]
  exact count_finish (population (forestPopulations rule fs (some c)))
    (summary merge emptyMask (childMask Painted.own Painted.features))
    (nodeOK (rule.allowed v) c d (rule.extra v)) (nodeFinish (rule.features v) c d (rule.extra v)) M
omit [Fintype Q] in
theorem child_mask_count (W : Finset (Painted V C Q)) (s : Mask C Q) :
    countBy W (childMask Painted.own Painted.features) s =
      ∑ c : C, if ({c}:Finset C)=s.1 then countBy W (fun p => (p.own,p.features)) (c,s.2) else 0 := by
  classical
  obtain ⟨sm,sf⟩ := s
  unfold countBy
  let Z := W.filter (fun p => childMask Painted.own Painted.features p=(sm,sf))
  change Z.card=_
  rw [Finset.card_eq_sum_card_fiberwise (s:=Z) (f:=Painted.own) (t:=Finset.univ) (by intro p _; exact Finset.mem_univ _)]
  apply Finset.sum_congr rfl
  intro c _
  by_cases hc : ({c}:Finset C)=sm
  · rw [if_pos hc]
    have he : Z.filter (fun p => p.own=c)=W.filter (fun p => (p.own,p.features)=(c,sf)) := by
      ext p
      simp only [Z,childMask,Finset.mem_filter,Prod.mk.injEq]
      constructor
      · rintro ⟨⟨hw,_,hf⟩,ho⟩
        exact ⟨hw,ho,hf⟩
      · rintro ⟨hw,ho,hf⟩
        exact ⟨⟨hw,by rw [ho]; exact hc,hf⟩,ho⟩
    rw [he]
  · rw [if_neg hc]
    have he : Z.filter (fun p => p.own=c)=∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro p hp
      simp only [Z,childMask,Finset.mem_filter,Prod.mk.injEq] at hp
      apply hc
      rw [← hp.2]
      exact hp.1.2.1
    rw [he,Finset.card_empty]
mutual
def treeTable (rule : Rule V C Q) : RTree V→Option C→C→Finset Q→ℕ
  | .node v fs,d,c,M => finishCount (nodeOK (rule.allowed v) c d (rule.extra v))
    (nodeFinish (rule.features v) c d (rule.extra v)) (forestTable rule fs (some c)) M
def forestTable (rule : Rule V C Q) : RForest V→Option C→Mask C Q→ℕ
  | .nil,_,s => if emptyMask=s then 1 else 0
  | .cons t fs,d,s => convolve merge
    (fun s' => ∑ c : C, if ({c}:Finset C)=s'.1 then treeTable rule t d c s'.2 else 0)
    (forestTable rule fs d) s
end
mutual
theorem tree_table_exact (rule : Rule V C Q) (t : RTree V) (d : Option C) (c : C) (M : Finset Q) :
    treeTable rule t d c M=countBy (treePopulation rule t d) (fun p => (p.own,p.features)) (c,M) := by
  cases t with
  | node v fs =>
    rw [treeTable,tree_count_node]
    rw [funext (forest_table_exact rule fs (some c))]
theorem forest_table_exact (rule : Rule V C Q) (fs : RForest V) (d : Option C) (s : Mask C Q) :
    forestTable rule fs d s=dp merge emptyMask (childMask Painted.own Painted.features)
      (forestPopulations rule fs d) s := by
  cases fs with
  | nil => rw [forestTable,forestPopulations,dp]
  | cons t fs =>
    rw [forestTable,forestPopulations,dp]
    rw [funext (forest_table_exact rule fs d)]
    congr 1
    funext s'
    rw [child_mask_count]
    apply Finset.sum_congr rfl
    intro c _
    rw [tree_table_exact rule t d c s'.2]
end
theorem tree_table_feasible_iff (rule : Rule V C Q) (t : RTree V) (d : Option C) (c : C) (M : Finset Q) :
    0<treeTable rule t d c M ↔ ∃ p : Painted V C Q, validTree rule t p d ∧ p.own=c ∧ p.features=M := by
  rw [tree_table_exact]
  unfold countBy
  rw [Finset.card_pos]
  simp only [Finset.Nonempty,Finset.mem_filter,Prod.mk.injEq,tree_population_semantics]
mutual
inductive SamePaint {V : Type u} {C : Type v} {Q : Type w} :
    Painted V C Q→Painted V C Q→Prop
  | node (v : V) (c : C) (M N : Finset Q) (xs ys : List (Painted V C Q)) :
      SamePaintList xs ys → SamePaint (.node v c M xs) (.node v c N ys)
inductive SamePaintList {V : Type u} {C : Type v} {Q : Type w} :
    List (Painted V C Q)→List (Painted V C Q)→Prop
  | nil : SamePaintList [] []
  | cons {x y : Painted V C Q} {xs ys : List (Painted V C Q)} :
      SamePaint x y → SamePaintList xs ys → SamePaintList (x::xs) (y::ys)
end
set_option linter.unusedSectionVars false in
mutual
theorem valid_paint_unique (rule : Rule V C Q) (t : RTree V) (d : Option C) (p p' : Painted V C Q)
    (hp : validTree rule t p d) (hp' : validTree rule t p' d) (he : SamePaint p p') : p=p' := by
  cases t with
  | node a fs =>
    cases he with
    | node v c M N xs ys h =>
      simp only [validTree] at hp hp'
      have hxy := valid_list_unique rule fs (some c) xs ys hp.2.1 hp'.2.1 h
      subst ys
      have hMN := hp.2.2.2.trans hp'.2.2.2.symm
      rw [hMN]
theorem valid_list_unique (rule : Rule V C Q) (fs : RForest V) (d : Option C) (ps qs : List (Painted V C Q))
    (hp : validForest rule fs ps d) (hq : validForest rule fs qs d) (he : SamePaintList ps qs) : ps=qs := by
  cases fs with
  | nil =>
    cases he with
    | nil => rfl
    | cons h1 h2 => simp [validForest] at hp
  | cons t fs =>
    cases he with
    | nil => simp [validForest] at hp
    | cons h1 h2 =>
      simp only [validForest] at hp hq
      congr 1
      · exact valid_paint_unique rule t d _ _ hp.1 hq.1 h1
      · exact valid_list_unique rule fs d _ _ hp.2 hq.2 h2
end
end TreeModel
end BalabanMasks

#print axioms BalabanMasks.neighbor_split
#print axioms BalabanMasks.endpoint_partition
#print axioms BalabanMasks.endpoint_branch_count
#print axioms BalabanMasks.endpoint_branch_disjoint
#print axioms BalabanMasks.proper_neighbor_iff
#print axioms BalabanMasks.countBy_map
#print axioms BalabanMasks.countBy_product
#print axioms BalabanMasks.population_semantics
#print axioms BalabanMasks.dp_exact
#print axioms BalabanMasks.population_total_count
#print axioms BalabanMasks.countBy_partition
#print axioms BalabanMasks.dp_total
#print axioms BalabanMasks.count_finish
#print axioms BalabanMasks.mask_card
#print axioms BalabanMasks.summary_mask
#print axioms BalabanMasks.fullColors_exact
#print axioms BalabanMasks.node_count_exact
#print axioms BalabanMasks.b_feature_iff
#print axioms BalabanMasks.b_global_iff
#print axioms BalabanMasks.best_exists
#print axioms BalabanMasks.best_unique
#print axioms BalabanMasks.best_fixed_pair
#print axioms BalabanMasks.best_product_iff
#print axioms BalabanMasks.best_map
#print axioms BalabanMasks.best_step
#print axioms BalabanMasks.best_finish
#print axioms BalabanMasks.tree_population_semantics
#print axioms BalabanMasks.forest_population_semantics
#print axioms BalabanMasks.slice_own
#print axioms BalabanMasks.tree_own_slice
#print axioms BalabanMasks.tree_count_node
#print axioms BalabanMasks.child_mask_count
#print axioms BalabanMasks.tree_table_exact
#print axioms BalabanMasks.forest_table_exact
#print axioms BalabanMasks.tree_table_feasible_iff
#print axioms BalabanMasks.valid_paint_unique
#print axioms BalabanMasks.valid_list_unique
