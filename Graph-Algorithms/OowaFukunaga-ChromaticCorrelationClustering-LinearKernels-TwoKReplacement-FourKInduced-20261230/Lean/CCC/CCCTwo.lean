import CCCPure
namespace CCC
set_option maxHeartbeats 0
variable {V : Type*} [Fintype V] [LinearOrder V]
def PureNeighborhood (G : Input V) (v : V) (W : Finset V) (c : Nat) : Prop :=
  v∈W ∧ 2≤W.card ∧ 0<c ∧ ∀ u,u≠v→G.phi v u=if u∈W then c else 0
def Together {P : Type*} (T : Target V P) (W : Finset V) (v : V) (c : Nat) : Prop :=
  (∀ u∈W,T.part u=T.part v) ∧ T.color (T.part v)=c
theorem rect_internal {W A B : Finset V} (hD : Disjoint A B) (hA : A⊆W) (hB : B⊆W) :
    rect A B⊆internalPairs W := by
  intro uv huv
  obtain ⟨⟨u,v⟩,hm,rfl⟩ := Finset.mem_image.mp huv
  obtain ⟨hu,hv⟩ := Finset.mem_product.mp hm
  have hne: u≠v := fun he=>Finset.disjoint_left.mp hD hu (he.symm ▸ hv)
  refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,pairKey_order hne,?_⟩
  by_cases h:u≤v
  · simpa [pairKey,min_eq_left h,max_eq_right h] using And.intro (hA hu) (hB hv)
  · have he:=le_of_not_ge h
    simpa [pairKey,min_eq_right he,max_eq_left he] using And.intro (hB hv) (hA hu)
theorem split_cost_lower {P : Type*} (G : Input V) (T : Target V P) (W A B : Finset V) (c : Nat)
    (hc : 0<c) (hD : Disjoint A B) (hA : A⊆W) (hB : B⊆W)
    (hsplit : ∀ u∈A,∀ v∈B,T.part u≠T.part v) :
    (A.card:ℝ)*B.card≤touchCost G T W+deficiency G W c := by
  classical
  let E := rect A B
  let dcost (uv : V×V) : ℝ := if G.phi uv.1 uv.2=c then 0 else G.weight uv.1 uv.2
  have hE : E⊆touching W := rect_touching hD hA
  have hI : E⊆internalPairs W := rect_internal hD hA hB
  have hb (uv : V×V) (hu : uv∈E) : 1≤pairCost G T uv+dcost uv := by
    obtain ⟨⟨u,v⟩,hm,rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨hu,hv⟩ := Finset.mem_product.mp hm
    have hp := hsplit u hu v hv
    rw [pairKey_cost]
    by_cases hkey:u≤v
    · simp only [dcost,pairKey,min_eq_left hkey,max_eq_right hkey]
      rw [pairCost,diff_part_label T hp]
      split <;> split <;> simp_all <;> linarith [G.weight_ge u v]
    · have hkey' := le_of_not_ge hkey
      simp only [dcost,pairKey,min_eq_right hkey',max_eq_left hkey']
      rw [G.phi_symm v u,G.weight_symm v u,pairCost,diff_part_label T hp]
      split <;> split <;> simp_all <;> linarith [G.weight_ge u v]
  have hsum : ((A.card:ℝ)*B.card)≤∑ uv∈E,(pairCost G T uv+dcost uv) := by
    rw [←Nat.cast_mul,←rect_card hD]
    change (E.card:ℝ)≤_
    simpa using Finset.sum_le_sum (s:=E) (f:=fun _=>(1:ℝ)) hb
  rw [Finset.sum_add_distrib] at hsum
  apply hsum.trans
  apply add_le_add
  · exact Finset.sum_le_sum_of_subset_of_nonneg hE (fun uv _ _=>pairCost_nonneg G T uv)
  · exact Finset.sum_le_sum_of_subset_of_nonneg hI (fun uv _ _=>by dsimp [dcost]; split <;> linarith [G.weight_ge uv.1 uv.2])
theorem neighborhood_normalize {P : Type*} (G : Input V) (T : Target V P) (v : V) (W : Finset V) (c : Nat)
    (hp : PureNeighborhood G v W c)
    (hr : 2*deficiency G W c+cutDeletion G W≤(W.card:ℝ)-1) :
    Together T W v c ∨ totalCost G (isolate T W c hp.2.2.1)≤totalCost G T := by
  classical
  obtain ⟨hv,hm,hc,hpure⟩ := hp
  let A := W.filter (fun u=>T.part u=T.part v)
  let B := W\A
  have hAW : A⊆W := Finset.filter_subset _ _
  have hBW : B⊆W := Finset.sdiff_subset
  have hvA : v∈A := Finset.mem_filter.mpr ⟨hv,rfl⟩
  have hcardA : 1≤A.card := Finset.card_pos.mpr ⟨v,hvA⟩
  have hcard : B.card+A.card=W.card := by
    dsimp [B]
    rw [Finset.card_sdiff_of_subset hAW,Nat.sub_add_cancel (Finset.card_le_card hAW)]
  have hD : Disjoint A B := by
    apply Finset.disjoint_left.mpr
    intro u hu hv
    exact (Finset.mem_sdiff.mp hv).2 hu
  have hsuff (h : deficiency G W c+cutDeletion G W≤touchCost G T W) :
      totalCost G (isolate T W c hc)≤totalCost G T := by
    rw [total_cost_split G T W,total_cost_split G (isolate T W c hc) W,isolate_outside_cost,isolate_cost_formula]
    exact add_le_add_left h _
  by_cases hB:B.Nonempty
  · right
    have hsplit : ∀ u∈A,∀ z∈B,T.part u≠T.part z := by
      intro u hu z hz he
      exact (Finset.mem_sdiff.mp hz).2 (Finset.mem_filter.mpr ⟨hBW hz,he.symm.trans (Finset.mem_filter.mp hu).2⟩)
    have hbound := split_cost_lower G T W A B c hc hD hAW hBW hsplit
    have hA1 : (1:ℝ)≤A.card := by exact_mod_cast hcardA
    have hB1 : (1:ℝ)≤B.card := by exact_mod_cast Finset.card_pos.mpr hB
    have hc' : (B.card:ℝ)+A.card=W.card := by exact_mod_cast hcard
    apply hsuff
    nlinarith [mul_nonneg (sub_nonneg.mpr hA1) (sub_nonneg.mpr hB1)]
  · have ht (u : V) (hu : u∈W) : T.part u=T.part v := by
      have he : W⊆A := Finset.sdiff_eq_empty_iff_subset.mp (Finset.not_nonempty_iff_eq_empty.mp hB)
      exact (Finset.mem_filter.mp (he hu)).2
    by_cases hcol:T.color (T.part v)=c
    · exact Or.inl ⟨ht,hcol⟩
    · right
      have hsingle : Disjoint ({v}:Finset V) (W.erase v) := by simp
      have hbad u (hu : u∈({v}:Finset V)) z (hz : z∈W.erase v) : G.phi u z≠targetLabel T u z := by
        have he:u=v := Finset.mem_singleton.mp hu
        subst u
        have hz' := Finset.mem_erase.mp hz
        rw [hpure z hz'.1,if_pos hz'.2,same_part_label T (ht z hz'.2).symm]
        exact Ne.symm hcol
      have hbound := rect_cost_bound G T W {v} (W.erase v) hsingle (Finset.singleton_subset_iff.mpr hv) hbad
      simp only [Finset.card_singleton,Nat.cast_one,one_mul,Finset.card_erase_of_mem hv] at hbound
      rw [Nat.cast_sub (show 1≤W.card by omega),Nat.cast_one] at hbound
      have hdef : 0≤deficiency G W c := Finset.sum_nonneg (fun uv _=>by split <;> linarith [G.weight_ge uv.1 uv.2])
      apply hsuff
      linarith
noncomputable def vertexCharge {P : Type*} (G : Input V) (T : Target V P) (u : V) : ℝ :=
  ∑ uv∈touching (Finset.univ : Finset V),
    ((if u=uv.1 then pairCost G T uv/2 else 0)+(if u=uv.2 then pairCost G T uv/2 else 0))
theorem charge_sum_on {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) :
    (∑ u∈W,vertexCharge G T u)=
    ∑ uv∈touching (Finset.univ : Finset V),
      ((if uv.1∈W then pairCost G T uv/2 else 0)+(if uv.2∈W then pairCost G T uv/2 else 0)) := by
  classical
  unfold vertexCharge
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro uv huv
  rw [Finset.sum_add_distrib]
  simp
theorem charge_sum_total {P : Type*} (G : Input V) (T : Target V P) :
    (∑ u:V,vertexCharge G T u)=totalCost G T := by
  rw [charge_sum_on]
  unfold totalCost touchCost
  apply Finset.sum_congr rfl
  intro uv huv
  simp
theorem charge_touched {P : Type*} (G : Input V) (T : Target V P) {u : V}
    (hu : u∈touched G T) : (1:ℝ)/2≤vertexCharge G T u := by
  classical
  obtain ⟨v,hne,hbad⟩ := (touched_iff G T u).mp hu
  let e := pairKey u v
  have he : e∈touching (Finset.univ : Finset V) := key_mem_touching hne (Or.inl (Finset.mem_univ _))
  have hc : 1≤pairCost G T e := by
    rw [show e=pairKey u v from rfl,pairKey_cost,pairCost,if_neg hbad]
    exact G.weight_ge _ _
  unfold vertexCharge
  have hsum := Finset.single_le_sum (s:=touching (Finset.univ : Finset V))
    (f:=fun uv=>(if u=uv.1 then pairCost G T uv/2 else 0)+(if u=uv.2 then pairCost G T uv/2 else 0))
    (fun uv _=>by dsimp only; have hh:=pairCost_nonneg G T uv; split <;> split <;> linarith) he
  dsimp only at hsum
  by_cases h:u≤v
  · have heu : u=e.1 := by simp [e,pairKey,min_eq_left h]
    rw [if_pos heu] at hsum
    split at hsum <;> linarith [pairCost_nonneg G T e]
  · have heu : u=e.2 := by simp [e,pairKey,max_eq_left (le_of_not_ge h)]
    rw [if_pos heu] at hsum
    split at hsum <;> linarith [pairCost_nonneg G T e]
theorem charge_block_formula {P : Type*} (G : Input V) (T : Target V P) (p : P) :
    (∑ u∈block T p,vertexCharge G T u)=deficiency G (block T p) (T.color p)+cutDeletion G (block T p)/2 := by
  classical
  let W := block T p
  let E := touching (Finset.univ : Finset V)
  let f (uv : V×V) := if uv.1∈W then pairCost G T uv/2 else 0
  let g (uv : V×V) := if uv.2∈W then pairCost G T uv/2 else 0
  have hI : internalPairs W⊆E := by intro uv hu; simp [internalPairs,E,touching] at hu ⊢; exact hu.1
  have hX : crossingPairs W⊆E := by intro uv hu; simp [crossingPairs,E,touching] at hu ⊢; exact hu.1
  have hD : Disjoint (internalPairs W) (crossingPairs W) := by
    apply Finset.disjoint_left.mpr
    intro uv hu hv
    simp [internalPairs,crossingPairs] at hu hv
    tauto
  have he : touching W=internalPairs W∪crossingPairs W := by
    ext uv
    simp [touching,internalPairs,crossingPairs]
    tauto
  rw [charge_sum_on]
  change (∑ uv∈E,(f uv+g uv))=_
  have hF : ∑ uv∈E,(f uv+g uv) = ∑ uv∈touching W,(f uv+g uv) := by
    symm
    apply Finset.sum_subset (by rw [he]; exact Finset.union_subset hI hX)
    intro uv huv hn
    have ho := (Finset.mem_filter.mp huv).2.1
    have hh : ¬(uv.1∈W∨uv.2∈W) := fun h=>hn (Finset.mem_filter.mpr ⟨Finset.mem_univ _,ho,h⟩)
    push Not at hh
    simp [f,g,hh.1,hh.2]
  rw [hF,he,Finset.sum_union hD]
  unfold deficiency cutDeletion
  congr 1
  · apply Finset.sum_congr rfl
    intro uv hu
    have hh := (Finset.mem_filter.mp hu).2.2
    have ht := isolate_block_labels T p (u:=uv.1) (v:=uv.2) (Or.inl hh.1)
    have ht' := isolate_touch T W (T.color p) (T.positive p) (u:=uv.1) (v:=uv.2) (Or.inl hh.1)
    have ht'' : targetLabel T uv.1 uv.2=T.color p := ht.trans (by simpa [hh] using ht')
    simp only [f,g,if_pos hh.1,if_pos hh.2,pairCost,ht'']
    ring
  · rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro uv hu
    have hh := (Finset.mem_filter.mp hu).2.2
    have htouch : uv.1∈W∨uv.2∈W := by tauto
    have hnot : ¬(uv.1∈W∧uv.2∈W) := by tauto
    have ht := isolate_block_labels T p htouch
    have ht' := isolate_touch T W (T.color p) (T.positive p) htouch
    have ht'' : targetLabel T uv.1 uv.2=0 := ht.trans (by simpa [hnot] using ht')
    rcases hh with ⟨h1,h2⟩|⟨h2,h1⟩ <;> simp [f,g,h1,h2,pairCost,ht'']
def NeighborhoodExhausted (G : Input V) : Prop :=
  ∀ v W c,PureNeighborhood G v W c→(W.card:ℝ)≤2*deficiency G W c+cutDeletion G W
theorem untouched_neighborhood {P : Type*} (G : Input V) (T : Target V P) (p : P)
    (hg : NoGood G) {u : V} (hu : u∈untouchedBlock G T p) :
    PureNeighborhood G u (block T p) (T.color p) := by
  classical
  obtain ⟨huB,huN⟩ := Finset.mem_sdiff.mp hu
  have hp := (Finset.mem_filter.mp huB).2
  have hcard : 2≤(block T p).card := by
    by_contra hn
    have h1 : (block T p).card≤1 := by omega
    have hsingle : block T p={u} := Finset.eq_of_subset_of_card_le (Finset.singleton_subset_iff.mpr huB) (by simpa using h1) |>.symm
    obtain ⟨uv,hv,hbad⟩ := block_good_witness G T p hg ⟨u,huB⟩
    have hord := (Finset.mem_filter.mp hv).2.1
    have he : uv.1=u ∨ uv.2=u := by
      have hh := (Finset.mem_filter.mp hv).2.2
      rwa [hsingle,Finset.mem_singleton,Finset.mem_singleton] at hh
    rcases he with h|h
    · exact huN ((touched_iff G T u).mpr ⟨uv.2,by simpa [h] using ne_of_lt hord,by simpa [h] using hbad⟩)
    · exact huN ((touched_iff G T u).mpr ⟨uv.1,by simpa [h] using ne_of_gt hord,by rwa [G.phi_symm u uv.1,targetLabel_symm T u uv.1,←h]⟩)
  refine ⟨huB,hcard,T.positive p,?_⟩
  intro v hv
  have he : G.phi u v=targetLabel T u v := by
    by_contra h
    exact huN ((touched_iff G T u).mpr ⟨v,Ne.symm hv,h⟩)
  rw [he,targetLabel,hp]
  by_cases h:T.part v=p
  · simp [h,block]
  · simp [h,Ne.symm h,block]
theorem charge_block_half {P : Type*} (G : Input V) (T : Target V P) (p : P)
    (hg : NoGood G) (he : NeighborhoodExhausted G) :
    ((block T p).card:ℝ)/2≤∑ u∈block T p,vertexCharge G T u := by
  classical
  by_cases h:(untouchedBlock G T p).Nonempty
  · obtain ⟨u,hu⟩ := h
    have hN := untouched_neighborhood G T p hg hu
    have hC := he u (block T p) (T.color p) hN
    rw [charge_block_formula]
    linarith
  · have hall (u : V) (hu : u∈block T p) : u∈touched G T := by
      by_contra hn
      exact h ⟨u,Finset.mem_sdiff.mpr ⟨hu,hn⟩⟩
    have hh := Finset.sum_le_sum (s:=block T p) (f:=fun _=>(1:ℝ)/2) (g:=vertexCharge G T)
      (fun u hu=>charge_touched G T (hall u hu))
    simpa [div_eq_mul_inv,mul_comm] using hh
theorem sum_blocks {P : Type*} [Fintype P] (T : Target V P) (f : V→ℝ) :
    (∑ p:P,∑ u∈block T p,f u)=∑ u:V,f u := by
  classical
  have hU : (Finset.univ:Finset P).biUnion (block T)=Finset.univ := by ext u; simp [block]
  have hD : ∀ p∈(Finset.univ:Finset P),∀ q∈(Finset.univ:Finset P),p≠q→Disjoint (block T p) (block T q) := by
    intro p hp q hq hne
    apply Finset.disjoint_left.mpr
    intro u hu hv
    exact hne ((Finset.mem_filter.mp hu).2.symm.trans (Finset.mem_filter.mp hv).2)
  rw [←Finset.sum_biUnion hD,hU]
theorem two_k_vertex_bound {P : Type*} [Fintype P] (G : Input V) (T : Target V P) (k : ℝ)
    (hg : NoGood G) (he : NeighborhoodExhausted G) (hk : totalCost G T≤k) :
    (Fintype.card V:ℝ)≤2*k := by
  classical
  have h := Finset.sum_le_sum (s:=(Finset.univ:Finset P)) (f:=fun p=>((block T p).card:ℝ)/2)
    (g:=fun p=>∑ u∈block T p,vertexCharge G T u) (fun p hp=>charge_block_half G T p hg he)
  rw [sum_blocks T,charge_sum_total] at h
  have h1 : (∑ p:P,((block T p).card:ℝ)/2)=(Fintype.card V:ℝ)/2 := by
    have h2 := sum_blocks T (fun _=>(1:ℝ)/2)
    simpa [div_eq_mul_inv,mul_comm] using h2
  rw [h1] at h
  linarith
omit [Fintype V] in
theorem rect_injOn {A B : Finset V} (hD : Disjoint A B) :
    Set.InjOn (fun uv:V×V=>pairKey uv.1 uv.2) ↑(A×ˢB) := by
  intro uv huv xy hxy he
  rcases uv with ⟨u,v⟩
  rcases xy with ⟨x,y⟩
  have hu := (Finset.mem_product.mp huv).1
  have hv := (Finset.mem_product.mp huv).2
  have hx := (Finset.mem_product.mp hxy).1
  have hy := (Finset.mem_product.mp hxy).2
  by_cases h:u≤v <;> by_cases g:x≤y
  · simpa [pairKey,min_eq_left h,max_eq_right h,min_eq_left g,max_eq_right g] using he
  · simp [pairKey,min_eq_left h,max_eq_right h,min_eq_right (le_of_not_ge g),max_eq_left (le_of_not_ge g)] at he
    exact False.elim (Finset.disjoint_left.mp hD hu (he.1.symm ▸ hy))
  · simp [pairKey,min_eq_right (le_of_not_ge h),max_eq_left (le_of_not_ge h),min_eq_left g,max_eq_right g] at he
    exact False.elim (Finset.disjoint_left.mp hD hu (he.2.symm ▸ hy))
  · simp [pairKey,min_eq_right (le_of_not_ge h),max_eq_left (le_of_not_ge h),min_eq_right (le_of_not_ge g),max_eq_left (le_of_not_ge g)] at he
    exact Prod.ext he.2 he.1
omit [Fintype V] in
theorem rect_sum_symmetric (A B : Finset V) (hD : Disjoint A B) (f : V→V→ℝ)
    (hf : ∀ u v,f u v=f v u) :
    (∑ uv∈rect A B,f uv.1 uv.2)=∑ u∈A,∑ v∈B,f u v := by
  unfold rect
  rw [Finset.sum_image (rect_injOn hD)]
  rw [Finset.sum_product]
  apply Finset.sum_congr rfl
  intro u hu
  apply Finset.sum_congr rfl
  intro v hv
  by_cases h:u≤v
  · simp [pairKey,min_eq_left h,max_eq_right h]
  · simp [pairKey,min_eq_right (le_of_not_ge h),max_eq_left (le_of_not_ge h),hf v u]
theorem crossing_eq_rect (W : Finset V) :
    crossingPairs W=rect (Finset.univ\W) W := by
  classical
  ext uv
  constructor
  · intro h
    obtain ⟨_,ho,hh⟩ := Finset.mem_filter.mp h
    rcases hh with ⟨h1,h2⟩|⟨h1,h2⟩
    · exact Finset.mem_image.mpr ⟨(uv.2,uv.1),Finset.mem_product.mpr
        ⟨Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,h2⟩,h1⟩,by simp [pairKey,min_eq_right ho.le,max_eq_left ho.le]⟩
    · exact Finset.mem_image.mpr ⟨(uv.1,uv.2),Finset.mem_product.mpr
        ⟨Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,h2⟩,h1⟩,by simp [pairKey,min_eq_left ho.le,max_eq_right ho.le]⟩
  · intro h
    obtain ⟨⟨u,v⟩,hm,rfl⟩ := Finset.mem_image.mp h
    obtain ⟨hu,hv⟩ := Finset.mem_product.mp hm
    have hnu := (Finset.mem_sdiff.mp hu).2
    have hne : u≠v := fun he=>hnu (he.symm ▸ hv)
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,pairKey_order hne,?_⟩
    by_cases h:u≤v
    · simp [pairKey,min_eq_left h,max_eq_right h,hv,hnu]
    · simp [pairKey,min_eq_right (le_of_not_ge h),max_eq_left (le_of_not_ge h),hv,hnu]
noncomputable def sepCost (G : Input V) (W : Finset V) (x : V) : ℝ :=
  ∑ u∈W,if G.phi x u=0 then 0 else G.weight x u
noncomputable def joinCost (G : Input V) (W : Finset V) (x : V) (c : Nat) : ℝ :=
  ∑ u∈W,if G.phi x u=c then 0 else G.weight x u
omit [Fintype V] [LinearOrder V] in
theorem sep_nonneg (G : Input V) (W : Finset V) (x : V) : 0≤sepCost G W x :=
  Finset.sum_nonneg (fun u _=>by split <;> linarith [G.weight_ge x u])
omit [Fintype V] [LinearOrder V] in
theorem join_nonneg (G : Input V) (W : Finset V) (x : V) (c : Nat) : 0≤joinCost G W x c :=
  Finset.sum_nonneg (fun u _=>by split <;> linarith [G.weight_ge x u])
omit [Fintype V] [LinearOrder V] in
theorem join_sep_bound (G : Input V) (W : Finset V) (x : V) (c : Nat) (hc : 0<c) :
    (W.card:ℝ)≤joinCost G W x c+sepCost G W x := by
  unfold joinCost sepCost
  rw [←Finset.sum_add_distrib]
  simpa using Finset.sum_le_sum (s:=W) (f:=fun _=>(1:ℝ))
    (g:=fun u=>(if G.phi x u=c then 0 else G.weight x u)+(if G.phi x u=0 then 0 else G.weight x u))
    (fun u _=>by
      dsimp only
      by_cases h1:G.phi x u=c <;> by_cases h2:G.phi x u=0 <;> simp [h1,h2,Nat.ne_of_gt hc,Ne.symm (Nat.ne_of_gt hc)] <;> linarith [G.weight_ge x u])
theorem cutDeletion_sep (G : Input V) (W : Finset V) :
    cutDeletion G W=∑ x∈(Finset.univ\W),sepCost G W x := by
  unfold cutDeletion sepCost
  rw [crossing_eq_rect]
  apply rect_sum_symmetric (Finset.univ\W) W (Finset.disjoint_left.mpr (fun z hz hw=>(Finset.mem_sdiff.mp hz).2 hw)) (fun x u=>if G.phi x u=0 then 0 else G.weight x u)
  intro u v
  rw [G.phi_symm u v,G.weight_symm u v]
theorem beneficial_unique (G : Input V) (W : Finset V) (c : Nat) (hc:0<c)
    (hγ : cutDeletion G W<W.card) {x y : V} (hx : x∉W) (hy : y∉W)
    (hbx : joinCost G W x c<sepCost G W x) (hby : joinCost G W y c<sepCost G W y) : x=y := by
  classical
  by_contra hne
  have hsub : ({x,y}:Finset V)⊆Finset.univ\W := by intro z hz; simp at hz; rcases hz with rfl|rfl <;> simp_all
  have hsum := Finset.sum_le_sum_of_subset_of_nonneg hsub (f:=sepCost G W) (fun z _ _=>sep_nonneg G W z)
  rw [Finset.sum_insert (by simp [hne]),Finset.sum_singleton,←cutDeletion_sep] at hsum
  linarith [join_sep_bound G W x c hc,join_sep_bound G W y c hc]
open Classical in
theorem together_cross_cost {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (v : V) (c : Nat)
    (hT : Together T W v c) :
    touchCost G T W=deficiency G W c+
      ∑ x∈(Finset.univ\W),if T.part x=T.part v then joinCost G W x c else sepCost G W x := by
  classical
  have he : touching W=internalPairs W∪crossingPairs W := by ext uv; simp [touching,internalPairs,crossingPairs]; tauto
  have hD : Disjoint (internalPairs W) (crossingPairs W) := by
    apply Finset.disjoint_left.mpr
    intro uv hu hv
    simp [internalPairs,crossingPairs] at hu hv
    tauto
  unfold touchCost deficiency
  rw [he,Finset.sum_union hD,crossing_eq_rect]
  congr 1
  · apply Finset.sum_congr rfl
    intro uv hu
    have h := (Finset.mem_filter.mp hu).2.2
    simp [pairCost,targetLabel,hT.1 uv.1 h.1,hT.1 uv.2 h.2,hT.2]
  · rw [rect_sum_symmetric _ _ (Finset.disjoint_left.mpr (fun z hz hw=>(Finset.mem_sdiff.mp hz).2 hw)) (fun u v=>pairCost G T (u,v)) (pairCost_symm G T)]
    apply Finset.sum_congr rfl
    intro x hx
    by_cases h:T.part x=T.part v
    · rw [if_pos h]
      unfold joinCost
      apply Finset.sum_congr rfl
      intro u hu
      simp [pairCost,targetLabel,h,hT.1 u hu,hT.2]
    · rw [if_neg h]
      unfold sepCost
      apply Finset.sum_congr rfl
      intro u hu
      simp [pairCost,targetLabel,hT.1 u hu,h]
open Classical in
theorem normal_attachment {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (v : V) (c : Nat) (hc:0<c)
    (hγ : cutDeletion G W<W.card) (hT : Together T W v c) :
    totalCost G (isolate T W c hc)≤totalCost G T ∨
    ∃ x,x∉W ∧ joinCost G W x c<sepCost G W x ∧
      (∀ y,y∉W→(T.part y=T.part v↔y=x)) ∧
      (∀ y,y∉W→joinCost G W y c<sepCost G W y→y=x) := by
  classical
  let U := Finset.univ\W
  let J := U.filter (fun x=>T.part x=T.part v)
  let f (x : V) := if T.part x=T.part v then joinCost G W x c else sepCost G W x
  have hcross : touchCost G T W=deficiency G W c+∑ x∈U,f x := together_cross_cost G T W v c hT
  have hsep : cutDeletion G W=∑ x∈U,sepCost G W x := cutDeletion_sep G W
  have hf0 (x : V) : 0≤f x := by dsimp [f]; split; apply join_nonneg; apply sep_nonneg
  by_cases hcost : cutDeletion G W≤∑ x∈U,f x
  · left
    rw [total_cost_split G T W,total_cost_split G (isolate T W c hc) W,isolate_outside_cost,isolate_cost_formula,hcross]
    linarith
  · right
    have hlt : ∑ x∈U,f x<cutDeletion G W := lt_of_not_ge hcost
    have hJsub : J⊆U := Finset.filter_subset _ _
    have hj (x : V) (hx : x∈J) : (W.card:ℝ)≤f x+sepCost G W x := by
      rw [show f x=joinCost G W x c from if_pos (Finset.mem_filter.mp hx).2]
      exact join_sep_bound G W x c hc
    have hbound : (J.card:ℝ)*W.card≤(∑ x∈U,f x)+cutDeletion G W := by
      calc
        (J.card:ℝ)*W.card = ∑ x∈J,(W.card:ℝ) := by simp
        _≤∑ x∈J,(f x+sepCost G W x) := Finset.sum_le_sum hj
        _≤∑ x∈U,(f x+sepCost G W x) := Finset.sum_le_sum_of_subset_of_nonneg hJsub (fun x _ _=>add_nonneg (hf0 x) (sep_nonneg G W x))
        _=(∑ x∈U,f x)+cutDeletion G W := by rw [Finset.sum_add_distrib,hsep]
    have hJcard : J.card≤1 := by
      by_contra hh
      have hh' : (2:ℝ)≤J.card := by exact_mod_cast (show 2≤J.card by omega)
      have hW : 0≤(W.card:ℝ) := by positivity
      nlinarith [mul_le_mul_of_nonneg_right hh' hW]
    have hbenef : ∃ x∈U,f x<sepCost G W x := by
      by_contra hn
      push Not at hn
      have hh := Finset.sum_le_sum (s:=U) hn
      rw [←hsep] at hh
      linarith
    obtain ⟨x,hx,hbx⟩ := hbenef
    have hxW := (Finset.mem_sdiff.mp hx).2
    have hp : T.part x=T.part v := by
      by_contra hn
      dsimp [f] at hbx
      rw [if_neg hn] at hbx
      exact (lt_irrefl _) hbx
    have hxJ : x∈J := Finset.mem_filter.mpr ⟨hx,hp⟩
    have hjoin : joinCost G W x c<sepCost G W x := by
      simpa [f,hp] using hbx
    refine ⟨x,hxW,hjoin,?_,?_⟩
    · intro y hy
      constructor
      · intro he
        have hyJ : y∈J := Finset.mem_filter.mpr ⟨Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,hy⟩,he⟩
        exact Finset.card_le_one.mp hJcard y hyJ x hxJ
      · rintro rfl
        exact hp
    · intro y hy hb
      exact beneficial_unique G W c hc hγ hy hxW hb hjoin
theorem neighborhood_two_choices {P : Type*} (G : Input V) (T : Target V P) (v : V) (W : Finset V) (c : Nat)
    (hp : PureNeighborhood G v W c)
    (hr : 2*deficiency G W c+cutDeletion G W≤(W.card:ℝ)-1) :
    totalCost G (isolate T W c hp.2.2.1)≤totalCost G T ∨
    Together T W v c ∧
    ∃ x,x∉W ∧ joinCost G W x c<sepCost G W x ∧
      (∀ y,y∉W→(T.part y=T.part v↔y=x)) ∧
      (∀ y,y∉W→joinCost G W y c<sepCost G W y→y=x) := by
  have hdef : 0≤deficiency G W c := Finset.sum_nonneg (fun uv _=>by split <;> linarith [G.weight_ge uv.1 uv.2])
  have hγ : cutDeletion G W<W.card := by linarith
  rcases neighborhood_normalize G T v W c hp hr with hT|h
  · rcases normal_attachment G T W v c hp.2.2.1 hγ hT with h|h
    · exact Or.inl h
    · exact Or.inr ⟨hT,h⟩
  · exact Or.inl h
omit [Fintype V] [LinearOrder V] in
theorem sum_nat_values {α : Type*} (E : Finset α) (f : α→ℝ)
    (hf : ∀ x∈E,∃ n:Nat,f x=n) : ∃ n:Nat,(∑ x∈E,f x)=n := by
  classical
  induction E using Finset.induction_on with
  | empty => exact ⟨0,by simp⟩
  | @insert a E ha ih =>
    obtain ⟨n,hn⟩ := hf a (Finset.mem_insert_self _ _)
    obtain ⟨m,hm⟩ := ih (fun x hx=>hf x (Finset.mem_insert_of_mem hx))
    exact ⟨n+m,by rw [Finset.sum_insert ha,hn,hm,Nat.cast_add]⟩
theorem integral_exhaustion (G : Input V) (hi : ∀u v,∃n:Nat,G.weight u v=n)
    (hfail : ∀ v W c,PureNeighborhood G v W c→¬(2*deficiency G W c+cutDeletion G W≤(W.card:ℝ)-1)) :
    NeighborhoodExhausted G := by
  intro v W c hp
  obtain ⟨n,hn⟩ : ∃ n:Nat,deficiency G W c=n := sum_nat_values _ _ (fun uv _=>by
    split
    · exact ⟨0,by simp⟩
    · exact hi uv.1 uv.2)
  obtain ⟨m,hm⟩ : ∃ m:Nat,cutDeletion G W=m := sum_nat_values _ _ (fun uv _=>by
    split
    · exact ⟨0,by simp⟩
    · exact hi uv.1 uv.2)
  have h := hfail v W c hp
  rw [hn,hm] at h ⊢
  have hW := hp.2.1
  have hW1 : 1≤W.card := by omega
  have h' : ¬(2*n+m≤W.card-1) := by
    intro hh
    apply h
    exact_mod_cast hh
  have hh : W.card≤2*n+m := by omega
  exact_mod_cast hh
theorem integer_two_k_vertex_bound {P : Type*} [Fintype P] (G : Input V) (T : Target V P) (k : ℝ)
    (hg : NoGood G) (hi : ∀u v,∃n:Nat,G.weight u v=n)
    (hfail : ∀ v W c,PureNeighborhood G v W c→¬(2*deficiency G W c+cutDeletion G W≤(W.card:ℝ)-1))
    (hk : totalCost G T≤k) : (Fintype.card V:ℝ)≤2*k :=
  two_k_vertex_bound G T k hg (integral_exhaustion G hi hfail) hk
theorem attachment_cost_offset {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (v x : V) (c : Nat)
    (hT : Together T W v c) (hx : x∉W)
    (hone : ∀ y,y∉W→(T.part y=T.part v↔y=x)) :
    touchCost G T W=deficiency G W c+cutDeletion G W-(sepCost G W x-joinCost G W x c) := by
  classical
  let U := Finset.univ\W
  have hxU : x∈U := Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,hx⟩
  let f (y : V) := if T.part y=T.part v then joinCost G W y c else sepCost G W y
  have hfx : f x=joinCost G W x c := if_pos ((hone x hx).mpr rfl)
  have hrest : ∑ y∈U.erase x,f y=∑ y∈U.erase x,sepCost G W y := by
    apply Finset.sum_congr rfl
    intro y hy
    have hyx := (Finset.mem_erase.mp hy).1
    have hyW := (Finset.mem_sdiff.mp (Finset.mem_erase.mp hy).2).2
    exact if_neg (fun h=>hyx ((hone y hyW).mp h))
  have hsum := Finset.sum_erase_add U f hxU
  have hsum' := Finset.sum_erase_add U (sepCost G W) hxU
  rw [together_cross_cost G T W v c hT,cutDeletion_sep]
  change deficiency G W c+(∑ y∈U,f y)=deficiency G W c+(∑ y∈U,sepCost G W y)-(sepCost G W x-joinCost G W x c)
  rw [hrest,hfx] at hsum
  linarith
theorem beneficial_offset_nonneg (G : Input V) (W : Finset V) (x : V) (c : Nat) (hx : x∉W)
    (hb : joinCost G W x c<sepCost G W x) :
    0<sepCost G W x-joinCost G W x c ∧
      0≤deficiency G W c+cutDeletion G W-(sepCost G W x-joinCost G W x c) := by
  classical
  have hD : sepCost G W x≤cutDeletion G W := by
    rw [cutDeletion_sep]
    exact Finset.single_le_sum (fun y _=>sep_nonneg G W y) (Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,hx⟩)
  have hδ : 0≤deficiency G W c := Finset.sum_nonneg (fun uv _=>by split <;> linarith [G.weight_ge uv.1 uv.2])
  exact ⟨sub_pos.mpr hb,by linarith [join_nonneg G W x c]⟩
theorem beneficial_gain_lt_card (G : Input V) (W : Finset V) (x : V) (c : Nat)
    (hx : x∉W) (hγ : cutDeletion G W<W.card) :
    sepCost G W x-joinCost G W x c<W.card := by
  classical
  have hD : sepCost G W x≤cutDeletion G W := by
    rw [cutDeletion_sep]
    exact Finset.single_le_sum (fun y _=>sep_nonneg G W y) (Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,hx⟩)
  linarith [join_nonneg G W x c]
def outsideSingleton {P : Type*} (T : Target V P) (W : Finset V) (x : V) : Prop :=
  ∀ y,y∉W→y≠x→T.part y≠T.part x
theorem attach_outside_cost {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (x : V) (c : Nat)
    (hc : 0<c) (_hx : x∉W) (hS : outsideSingleton T W x) :
    outsideCost G (isolate T (insert x W) c hc) W=outsideCost G T W := by
  classical
  unfold outsideCost
  apply Finset.sum_congr rfl
  intro uv hu
  have ho := (Finset.mem_filter.mp hu).2.1
  have hN := (Finset.mem_filter.mp hu).2.2
  simp only [pairCost]
  congr 1
  have he : targetLabel (isolate T (insert x W) c hc) uv.1 uv.2=targetLabel T uv.1 uv.2 := by
    by_cases h1:uv.1=x <;> by_cases h2:uv.2=x
    · exact False.elim ((ne_of_lt ho) (h1.trans h2.symm))
    · have h2' : uv.2∉insert x W := by simp [h2,hN.2]
      rw [isolate_touch T _ c hc (u:=uv.1) (v:=uv.2) (Or.inl (by simp [h1])),if_neg (fun h=>h2' h.2),
        diff_part_label T (by rw [h1]; exact Ne.symm (hS uv.2 hN.2 h2))]
    · have h1' : uv.1∉insert x W := by simp [h1,hN.1]
      rw [isolate_touch T _ c hc (u:=uv.1) (v:=uv.2) (Or.inr (by simp [h2])),if_neg (fun h=>h1' h.1),
        diff_part_label T (by rw [h2]; exact hS uv.1 hN.1 h1)]
    · exact isolate_outside T _ c hc (by simp [h1,hN.1]) (by simp [h2,hN.2])
  rw [he]
theorem attach_total_formula {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (x : V) (c : Nat)
    (hc : 0<c) (hx : x∉W) (hS : outsideSingleton T W x) :
    totalCost G (isolate T (insert x W) c hc)=outsideCost G T W+
      (deficiency G W c+cutDeletion G W-(sepCost G W x-joinCost G W x c)) := by
  classical
  let U := isolate T (insert x W) c hc
  have hT : Together U W x c := by
    constructor
    · intro u hu
      simp [U,isolate,hu]
    · simp [U,isolate]
  have h1 : ∀ y,y∉W→(U.part y=U.part x↔y=x) := by
    intro y hy
    simp [U,isolate,hy]
  have ho := attachment_cost_offset G U W x x c hT hx h1
  rw [total_cost_split G U W,ho,attach_outside_cost G T W x c hc hx hS]
  ring
open Classical in
noncomputable def leafObjective {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (x : V) (c : Nat) : ℝ :=
  outsideCost G T W+if outsideSingleton T W x
    then deficiency G W c+cutDeletion G W-(sepCost G W x-joinCost G W x c)
    else deficiency G W c+cutDeletion G W
theorem beneficial_leaf_objective {P : Type*} (G : Input V) (T : Target V P) (v x : V) (W : Finset V) (c : Nat)
    (hp : PureNeighborhood G v W c)
    (hr : 2*deficiency G W c+cutDeletion G W≤(W.card:ℝ)-1)
    (hx : x∉W) (hb : joinCost G W x c<sepCost G W x) :
    leafObjective G T W x c≤totalCost G T ∧
    ((outsideSingleton T W x→totalCost G (isolate T (insert x W) c hp.2.2.1)=leafObjective G T W x c) ∧
     (¬outsideSingleton T W x→totalCost G (isolate T W c hp.2.2.1)=leafObjective G T W x c)) := by
  classical
  have hIso : totalCost G (isolate T W c hp.2.2.1)=outsideCost G T W+(deficiency G W c+cutDeletion G W) := by
    rw [total_cost_split G _ W,isolate_outside_cost,isolate_cost_formula]
    ring
  have hIso' : leafObjective G T W x c≤totalCost G (isolate T W c hp.2.2.1) := by
    rw [hIso,leafObjective]
    split <;> linarith
  refine ⟨?_,?_,?_⟩
  · rcases neighborhood_two_choices G T v W c hp hr with h|⟨hT,y,hy,hby,hone,hunique⟩
    · exact hIso'.trans h
    · have he : x=y := hunique x hx hb
      subst y
      have hS : outsideSingleton T W x := by
        intro y hy hyx he
        exact hyx ((hone y hy).mp (he.trans ((hone x hx).mpr rfl)))
      rw [leafObjective,if_pos hS,total_cost_split G T W,attachment_cost_offset G T W v x c hT hx hone]
      ring_nf
      rfl
  · intro hS
    rw [attach_total_formula G T W x c hp.2.2.1 hx hS,leafObjective,if_pos hS]
  · intro hS
    rw [hIso,leafObjective,if_neg hS]
theorem no_beneficial_exact {P : Type*} (G : Input V) (T : Target V P) (v : V) (W : Finset V) (c : Nat)
    (hp : PureNeighborhood G v W c)
    (hr : 2*deficiency G W c+cutDeletion G W≤(W.card:ℝ)-1)
    (hn : ∀ x,x∉W→sepCost G W x≤joinCost G W x c) :
    totalCost G (isolate T W c hp.2.2.1)≤totalCost G T := by
  rcases neighborhood_two_choices G T v W c hp hr with h|⟨hT,x,hx,hb,_,_⟩
  · exact h
  · exact False.elim (not_lt_of_ge (hn x hx) hb)
end CCC

#print axioms CCC.rect_internal
#print axioms CCC.split_cost_lower
#print axioms CCC.neighborhood_normalize
#print axioms CCC.charge_sum_on
#print axioms CCC.charge_sum_total
#print axioms CCC.charge_touched
#print axioms CCC.charge_block_formula
#print axioms CCC.untouched_neighborhood
#print axioms CCC.charge_block_half
#print axioms CCC.sum_blocks
#print axioms CCC.two_k_vertex_bound
#print axioms CCC.rect_injOn
#print axioms CCC.rect_sum_symmetric
#print axioms CCC.crossing_eq_rect
#print axioms CCC.sep_nonneg
#print axioms CCC.join_nonneg
#print axioms CCC.join_sep_bound
#print axioms CCC.cutDeletion_sep
#print axioms CCC.beneficial_unique
#print axioms CCC.together_cross_cost
#print axioms CCC.normal_attachment
#print axioms CCC.neighborhood_two_choices
#print axioms CCC.sum_nat_values
#print axioms CCC.integral_exhaustion
#print axioms CCC.integer_two_k_vertex_bound
#print axioms CCC.attachment_cost_offset
#print axioms CCC.beneficial_offset_nonneg
#print axioms CCC.beneficial_gain_lt_card
#print axioms CCC.attach_outside_cost
#print axioms CCC.attach_total_formula
#print axioms CCC.beneficial_leaf_objective
#print axioms CCC.no_beneficial_exact
