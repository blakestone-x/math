import Mathlib.Tactic
namespace CutFree
set_option maxHeartbeats 0
variable {C S : Type*} [Fintype C]
variable (A : C→S→Prop) (l : S→Bool)
open Classical in
noncomputable def required (W : Finset S) (b : Bool) : Finset C :=
  Finset.univ.filter (fun x=>∃ y∈W,A x y ∧ l y=b)
def localFree (d : Nat) (W : Finset S) : Prop :=
  ∃ T : Finset C, required A l W true⊆T ∧ Disjoint (required A l W false) T ∧
    (T=∅ ∨ T=Finset.univ ∨ (T.card≤d ∧ (Fintype.card C)-T.card≤d))
theorem required_mem {W : Finset S} {b : Bool} {x : C} :
    x∈required A l W b↔∃ y∈W,A x y ∧ l y=b := by
  classical
  simp [required]
theorem required_mono {W W' : Finset S} (h:W⊆W') (b : Bool) :
    required A l W b⊆required A l W' b := by
  intro x hx
  obtain ⟨y,hy,ha,hb⟩ := (required_mem A l).mp hx
  exact (required_mem A l).mpr ⟨y,h hy,ha,hb⟩
theorem free_mono {d : Nat} {W W' : Finset S} (h : W⊆W') (hf : localFree A l d W') :
    localFree A l d W := by
  obtain ⟨T,hT,hD,hcap⟩ := hf
  exact ⟨T,(required_mono A l h true).trans hT,Finset.disjoint_of_subset_left (required_mono A l h false) hD,hcap⟩
theorem free_characterization {d : Nat} {W : Finset S} (hsmall : Fintype.card C≤2*d) :
    localFree A l d W ↔ Disjoint (required A l W true) (required A l W false) ∧
      ((required A l W true)=∅ ∨ (required A l W false)=∅ ∨
      ((required A l W true).card≤d ∧ (required A l W false).card≤d)) := by
  classical
  let P := required A l W true
  let Q := required A l W false
  constructor
  · rintro ⟨T,hP,hQ,hcap⟩
    have hD : Disjoint P Q := Finset.disjoint_of_subset_left hP hQ.symm
    refine ⟨hD,?_⟩
    rcases hcap with rfl|rfl|⟨h1,h2⟩
    · exact Or.inl (Finset.subset_empty.mp hP)
    · apply Or.inr; apply Or.inl
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro x hx
      exact Finset.disjoint_left.mp hQ hx (Finset.mem_univ _)
    · refine Or.inr (Or.inr ⟨(Finset.card_le_card hP).trans h1,?_⟩)
      have hu : (Q∪T).card≤Fintype.card C := by simpa using Finset.card_le_card (Finset.subset_univ (Q∪T))
      rw [Finset.card_union_of_disjoint hQ] at hu
      omega
  · rintro ⟨hD,hcap⟩
    rcases hcap with hP|hQ|⟨hP,hQ⟩
    · exact ⟨∅,by simp [hP],by simp,Or.inl rfl⟩
    · exact ⟨Finset.univ,Finset.subset_univ _,by simp [hQ],Or.inr (Or.inl rfl)⟩
    · change P.card≤d at hP
      change Q.card≤d at hQ
      let k := max P.card (Fintype.card C-d)
      have hkP : P.card≤k := le_max_left _ _
      have hkd : k≤d := max_le hP (by omega)
      let U := Finset.univ \ Q
      have hPU : P⊆U := by
        intro x hx
        exact Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,fun hq=>Finset.disjoint_left.mp hD hx hq⟩
      have hU : U.card=Fintype.card C-Q.card := by
        dsimp [U]
        rw [Finset.card_sdiff_of_subset (Finset.subset_univ _)]
        simp
      have hkU : k≤U.card := by
        apply max_le
        · exact Finset.card_le_card hPU
        · rw [hU]
          omega
      have hrem : k-P.card≤(U\P).card := by
        rw [Finset.card_sdiff_of_subset hPU]
        omega
      obtain ⟨R,hRU,hR⟩ := Finset.exists_subset_card_eq hrem
      let T := P∪R
      have hPR : Disjoint P R := by
        apply Finset.disjoint_left.mpr
        intro x hp hr
        exact (Finset.mem_sdiff.mp (hRU hr)).2 hp
      have hTU : T⊆U := Finset.union_subset hPU (hRU.trans Finset.sdiff_subset)
      have hcard : T.card=k := by
        rw [show T=P∪R from rfl,Finset.card_union_of_disjoint hPR,hR]
        omega
      refine ⟨T,Finset.subset_union_left,?_,Or.inr (Or.inr ⟨hcard ▸ hkd,?_⟩)⟩
      · apply Finset.disjoint_left.mpr
        intro x hq ht
        exact (Finset.mem_sdiff.mp (hTU ht)).2 hq
      · rw [hcard]
        have hh := le_max_right P.card (Fintype.card C-d)
        omega
theorem retain_requirements {W : Finset S} {b : Bool} (P : Finset C) (hP : P⊆required A l W b) :
    ∃ W' : Finset S,W'⊆W ∧ W'.card≤P.card ∧ P⊆required A l W' b := by
  classical
  have h (x : ↥P) : ∃ y∈W,A x.val y ∧ l y=b := (required_mem A l).mp (hP x.property)
  choose f hfW hfA hfl using h
  let W' := P.attach.image f
  refine ⟨W',?_,?_,?_⟩
  · intro y hy
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hy
    exact hfW x
  · exact (Finset.card_image_le).trans_eq Finset.card_attach
  · intro x hx
    let xx : ↥P := ⟨x,hx⟩
    exact (required_mem A l).mpr ⟨f xx,Finset.mem_image.mpr ⟨xx,Finset.mem_attach _ _,rfl⟩,hfA xx,hfl xx⟩
theorem conflicting_witness {W : Finset S} (h : ¬Disjoint (required A l W true) (required A l W false)) :
    ∃ W' : Finset S,W'⊆W ∧ W'.card≤2 ∧ ¬Disjoint (required A l W' true) (required A l W' false) := by
  classical
  rw [Finset.disjoint_left] at h
  push Not at h
  obtain ⟨x,hp,hq⟩ := h
  obtain ⟨y,hy,hay,hly⟩ := (required_mem A l).mp hp
  obtain ⟨z,hz,haz,hlz⟩ := (required_mem A l).mp hq
  let W' : Finset S := {y,z}
  refine ⟨W',?_,?_,?_⟩
  · intro t ht
    simp [W'] at ht
    rcases ht with rfl|rfl <;> assumption
  · exact (Finset.card_insert_le (a:=y) (s:={z})).trans (by simp)
  · intro hd
    apply Finset.disjoint_left.mp hd
      ((required_mem A l).mpr ⟨y,by simp [W'],hay,hly⟩)
      ((required_mem A l).mpr ⟨z,by simp [W'],haz,hlz⟩)
theorem capacity_witness {W : Finset S} {d : Nat} {b : Bool}
    (hP : d<(required A l W b).card) (hQ : (required A l W (!b)).Nonempty) :
    ∃ W' : Finset S,W'⊆W ∧ W'.card≤d+2 ∧
      d<(required A l W' b).card ∧ (required A l W' (!b)).Nonempty := by
  classical
  obtain ⟨P,hPs,hPc⟩ := Finset.exists_subset_card_eq (show d+1≤(required A l W b).card by omega)
  obtain ⟨x,hx⟩ := hQ
  obtain ⟨U,hUW,hUc,hUP⟩ := retain_requirements A l P hPs
  obtain ⟨y,hy,ha,hb⟩ := (required_mem A l).mp hx
  let W' := insert y U
  refine ⟨W',Finset.insert_subset hy hUW,?_,?_,?_⟩
  · have h := Finset.card_insert_le (a:=y) (s:=U)
    dsimp [W']
    omega
  · have h := Finset.card_le_card (hUP.trans (required_mono A l (Finset.subset_insert y U) b))
    change d<(required A l (insert y U) b).card
    omega
  · exact ⟨x,(required_mem A l).mpr ⟨y,Finset.mem_insert_self _ _,ha,hb⟩⟩
theorem small_obstruction {d : Nat} {W : Finset S} (hsmall : Fintype.card C≤2*d)
    (hf : ¬localFree A l d W) : ∃ W' : Finset S,W'⊆W ∧ W'.card≤d+2 ∧ ¬localFree A l d W' := by
  classical
  rw [free_characterization A l hsmall] at hf
  by_cases hD:Disjoint (required A l W true) (required A l W false)
  · have hcap : ¬((required A l W true)=∅ ∨ (required A l W false)=∅ ∨
      ((required A l W true).card≤d ∧ (required A l W false).card≤d)) := fun h=>hf ⟨hD,h⟩
    push Not at hcap
    obtain ⟨hP,hQ,hbad⟩ := hcap
    by_cases h:(required A l W true).card>d
    · obtain ⟨U,hUW,hUc,hUP,hUQ⟩ := capacity_witness A l (b:=true) h hQ
      refine ⟨U,hUW,hUc,?_⟩
      rw [free_characterization A l hsmall]
      rintro ⟨_,he|he|⟨he,_⟩⟩
      · rw [he,Finset.card_empty] at hUP; omega
      · exact (Finset.nonempty_iff_ne_empty.mp hUQ) he
      · omega
    · have hh : d<(required A l W false).card := hbad (le_of_not_gt h)
      obtain ⟨U,hUW,hUc,hUQ,hUP⟩ := capacity_witness A l (b:=false) hh hP
      refine ⟨U,hUW,hUc,?_⟩
      rw [free_characterization A l hsmall]
      rintro ⟨_,he|he|⟨_,he⟩⟩
      · exact (Finset.nonempty_iff_ne_empty.mp hUP) he
      · rw [he,Finset.card_empty] at hUQ; omega
      · omega
  · obtain ⟨U,hUW,hUc,hUD⟩ := conflicting_witness A l hD
    refine ⟨U,hUW,by omega,?_⟩
    rw [free_characterization A l hsmall]
    exact fun h=>hUD h.1
open Classical in
noncomputable def cliqueDegree (c : C→Bool) (x : C) : Nat :=
  (Finset.univ.filter (fun y=>x≠y ∧ c x≠c y)).card
def freeLabel (d : Nat) (W : Finset S) : Prop :=
  ∃ c : C→Bool,(∀ x,∀ y∈W,A x y→c x=l y) ∧ ∀ x,cliqueDegree c x≤d
open Classical in
noncomputable def side (T : Finset C) (x : C) : Bool := decide (x∈T)
open Classical in
theorem degree_side (T : Finset C) (x : C) :
    cliqueDegree (side T) x=if x∈T then Fintype.card C-T.card else T.card := by
  classical
  unfold cliqueDegree
  split
  · rename_i hx
    have he : Finset.univ.filter (fun y=>x≠y ∧ side T x≠side T y)=Finset.univ\T := by
      ext y
      simp [side,hx]
      exact fun hy hn=>hy (hn ▸ hx)
    rw [he,Finset.card_sdiff_of_subset (Finset.subset_univ _)]
    simp
  · rename_i hx
    have he : Finset.univ.filter (fun y=>x≠y ∧ side T x≠side T y)=T := by
      ext y
      simp [side,hx]
      exact fun hy hn=>hx (hn ▸ hy)
    rw [he]
theorem degree_cap_iff (d : Nat) (T : Finset C) :
    (∀ x,cliqueDegree (side T) x≤d) ↔
    (T=∅ ∨ T=Finset.univ ∨ (T.card≤d ∧ Fintype.card C-T.card≤d)) := by
  classical
  constructor
  · intro h
    by_cases he:T=∅
    · exact Or.inl he
    by_cases he':T=Finset.univ
    · exact Or.inr (Or.inl he')
    have hN : T.Nonempty := Finset.nonempty_iff_ne_empty.mpr he
    obtain ⟨x,hx⟩ := hN
    have hNu : (Finset.univ\T).Nonempty := by
      apply Finset.nonempty_iff_ne_empty.mpr
      intro heq
      exact he' (Finset.Subset.antisymm (Finset.subset_univ _) (Finset.sdiff_eq_empty_iff_subset.mp heq))
    obtain ⟨y,hy⟩ := hNu
    have hny := (Finset.mem_sdiff.mp hy).2
    have hx' := h x
    have hy' := h y
    rw [degree_side,if_pos hx] at hx'
    rw [degree_side,if_neg hny] at hy'
    exact Or.inr (Or.inr ⟨hy',hx'⟩)
  · intro h x
    rw [degree_side]
    rcases h with rfl|rfl|⟨h1,h2⟩
    · simp
    · simp
    · split <;> assumption
theorem freeLabel_iff (d : Nat) (W : Finset S) : freeLabel A l d W↔localFree A l d W := by
  classical
  constructor
  · rintro ⟨c,hA,hD⟩
    let T := Finset.univ.filter (fun x=>c x=true)
    have he : side T=c := by
      funext x
      cases h:c x <;> simp [side,T,h]
    refine ⟨T,?_,?_,(degree_cap_iff d T).mp (he.symm ▸ hD)⟩
    · intro x hx
      obtain ⟨y,hy,ha,hl⟩ := (required_mem A l).mp hx
      simp [T,hA x y hy ha,hl]
    · apply Finset.disjoint_left.mpr
      intro x hx ht
      obtain ⟨y,hy,ha,hl⟩ := (required_mem A l).mp hx
      simp [T,hA x y hy ha,hl] at ht
  · rintro ⟨T,hT,hQ,hcap⟩
    refine ⟨side T,?_,(degree_cap_iff d T).mpr hcap⟩
    intro x y hy ha
    cases h:l y
    · have hx : x∈required A l W false := (required_mem A l).mpr ⟨y,hy,ha,h⟩
      simp [side,fun ht=>Finset.disjoint_left.mp hQ hx ht]
    · have hx : x∈required A l W true := (required_mem A l).mpr ⟨y,hy,ha,h⟩
      simp [side,hT hx]
theorem small_free_label_obstruction {d : Nat} {W : Finset S} (hsmall : Fintype.card C≤2*d)
    (hf : ¬freeLabel A l d W) : ∃ W' : Finset S,W'⊆W ∧ W'.card≤d+2 ∧ ¬freeLabel A l d W' := by
  rw [freeLabel_iff] at hf
  obtain ⟨W',hsub,hcard,h⟩ := small_obstruction A l hsmall hf
  exact ⟨W',hsub,hcard,fun he=>h ((freeLabel_iff A l d W').mp he)⟩
theorem nonfree_consumes {d : Nat} {W : Finset S} (hf : ¬freeLabel A l d W)
    (c : C→Bool) (hvalid : ∀ x,cliqueDegree c x≤d) :
    ∃ x,∃ y∈W,A x y ∧ c x≠l y := by
  classical
  by_contra h
  push Not at h
  exact hf ⟨c,h,hvalid⟩
open Classical in
theorem marked_capacity_bound {V I : Type*} [Fintype V] (E : S→V→Prop) (component : V→I)
    (W : Finset S) (M : Finset I) (d : Nat)
    (hcapacity : ∀ x∈W,(Finset.univ.filter (E x)).card≤d)
    (hmarked : ∀ i∈M,∃ x∈W,∃ v,E x v ∧ component v=i) :
    M.card≤d*W.card := by
  classical
  let F (x : S) := (Finset.univ.filter (E x)).image component
  have hF (x : S) (hx : x∈W) : (F x).card≤d := Finset.card_image_le.trans (hcapacity x hx)
  have hsub : M⊆W.biUnion F := by
    intro i hi
    obtain ⟨x,hx,v,hE,hv⟩ := hmarked i hi
    exact Finset.mem_biUnion.mpr ⟨x,hx,Finset.mem_image.mpr ⟨v,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hE⟩,hv⟩⟩
  calc
    M.card≤(W.biUnion F).card := Finset.card_le_card hsub
    _≤∑ x∈W,(F x).card := Finset.card_biUnion_le
    _≤∑ x∈W,d := Finset.sum_le_sum hF
    _=d*W.card := by simp [Nat.mul_comm]
theorem large_clique_uniform {d : Nat} (hlarge : 2*d<Fintype.card C) (c : C→Bool)
    (hvalid : ∀ x,cliqueDegree c x≤d) : ∀ x y,c x=c y := by
  classical
  let T := Finset.univ.filter (fun x=>c x=true)
  have he : side T=c := by funext x; cases h:c x <;> simp [side,T,h]
  have hv := (degree_cap_iff d T).mp (he.symm ▸ hvalid)
  rcases hv with hv|hv|⟨h1,h2⟩
  · intro x y
    rw [←he,hv]
    simp [side]
  · intro x y
    rw [←he,hv]
    simp [side]
  · omega
theorem large_opposite_consume {d : Nat} (hlarge : 2*d<Fintype.card C) (c : C→Bool)
    (hvalid : ∀ x,cliqueDegree c x≤d) {x y : S} (hxy : l x≠l y)
    (hx : ∃ v,A v x) (hy : ∃ v,A v y) :
    (∃ v,A v x ∧ c v≠l x) ∨ (∃ v,A v y ∧ c v≠l y) := by
  obtain ⟨u,hu⟩ := hx
  obtain ⟨v,hv⟩ := hy
  by_cases h:c u=l x
  · right
    exact ⟨v,hv,fun he=>hxy (h.symm.trans ((large_clique_uniform hlarge c hvalid u v).trans he))⟩
  · exact Or.inl ⟨u,hu,h⟩
omit [Fintype C] in
open Classical in
theorem retained_tail_no_cross {d : Nat} (neighbors retained : Finset C)
    (hretain : neighbors.card≤d → retained=neighbors)
    (hmore : d<neighbors.card → d < retained.card)
    (b c : Bool) (hcap : b≠c → retained.card≤d) :
    ∀ v∈neighbors,v∉retained → b=c := by
  intro v hv hn
  by_contra h
  have hle := hcap h
  have hsmall : neighbors.card≤d := by
    by_contra hbad
    exact (not_lt_of_ge hle) (hmore (lt_of_not_ge hbad))
  exact hn (hretain hsmall ▸ hv)
open Classical in
theorem prefix_completion {I : Type*} (L : List I) (D : I→Type*) (cost : ∀ i,D i→S→Nat)
    (free : ∀ i,∃ a:D i,∀ x,cost i a x=0) (B : S→Nat) :
    ∃ f : ∀ i,D i,∀ x,(L.map (fun i=>cost i (f i) x)).sum≤B x := by
  choose f hf using free
  refine ⟨f,?_⟩
  intro x
  have h : L.map (fun i=>cost i (f i) x)=L.map (fun _=>0) := by
    apply List.map_congr_left
    intro i hi
    exact hf i x
  rw [h]
  simp
open Classical in
theorem marked_small_free {V I : Type*} [Fintype V] (component : V→I) (A : V→S→Prop)
    (l : S→Bool) (c : V→Bool) (d : Nat) (U : Finset S) (i : I)
    (hsmall : Fintype.card {v : V // component v=i}≤2*d)
    (hcap : ∀ y∈U,(Finset.univ.filter (fun v=>A v y ∧ c v≠l y)).card≤d)
    (hmark : ∀ W⊆U,W.card≤d+2→
       ¬freeLabel (C:={v : V // component v=i}) (fun v y=>A v.val y) l d W→
       ∃ M : Finset I,d*W.card<M.card ∧
         ∀ j∈M, (¬freeLabel (C:={v : V // component v=j}) (fun v y=>A v.val y) l d W) ∧
         (∀ v : {v : V // component v=j},cliqueDegree (fun x : {v : V // component v=j}=>c x.val) v≤d)) :
    freeLabel (C:={v : V // component v=i}) (fun v y=>A v.val y) l d U := by
  by_contra hn
  obtain ⟨W,hWU,hW,hbad⟩ := small_free_label_obstruction (fun v y=>A v.val y) l hsmall hn
  obtain ⟨M,hM,hmarked⟩ := hmark W hWU hW hbad
  have hc : M.card≤d*W.card := marked_capacity_bound
    (fun y v=>A v y ∧ c v≠l y) component W M d (by
      intro y hy
      convert hcap y (hWU hy) using 1
      congr 1
      ext v
      simp) (by
      intro j hj
      obtain ⟨hNF,hV⟩ := hmarked j hj
      obtain ⟨v,y,hy,hA,hneq⟩ := nonfree_consumes (fun (v : {v : V // component v=j}) y=>A v.val y) l hNF (fun v=>c v.val) hV
      exact ⟨y,hy,v.val,⟨hA,hneq⟩,v.property⟩)
  omega
open Classical in
theorem marked_large_free_pair {V I : Type*} [Fintype V] (component : V→I) (A : V→S→Prop)
    (l : S→Bool) (c : V→Bool) (d : Nat) (x y : S) (hxy : l x≠l y)
    (hcapx : (Finset.univ.filter (fun v=>A v x ∧ c v≠l x)).card≤d)
    (hcapy : (Finset.univ.filter (fun v=>A v y ∧ c v≠l y)).card≤d)
    (M : Finset I) (hmark : ∀ j∈M,
      2*d<Fintype.card {v : V // component v=j} ∧
      (∀ v : {v : V // component v=j},cliqueDegree (fun z : {v : V // component v=j}=>c z.val) v≤d) ∧
      (∃ v : {v : V // component v=j}, A v.val x) ∧
      (∃ v : {v : V // component v=j}, A v.val y)) : M.card≤2*d := by
  let W : Finset S := {x,y}
  have hW : W.card≤2 := (Finset.card_insert_le (a:=x) (s:={y})).trans (by simp)
  have hc := marked_capacity_bound (fun y v=>A v y ∧ c v≠l y) component W M d
    (by
      intro z hz
      have h : z=x ∨ z=y := by simpa [W] using hz
      rcases h with rfl|rfl
      · convert hcapx using 1
        congr 1
        ext v
        simp
      · convert hcapy using 1
        congr 1
        ext v
        simp)
    (by
      intro j hj
      obtain ⟨hL,hV,hx,hy⟩ := hmark j hj
      rcases large_opposite_consume (fun (v : {v : V // component v=j}) z=>A v.val z) l hL (fun v=>c v.val) hV hxy hx hy with h|h
      · obtain ⟨v,hv,he⟩ := h
        exact ⟨x,by simp [W],v.val,⟨hv,he⟩,v.property⟩
      · obtain ⟨v,hv,he⟩ := h
        exact ⟨y,by simp [W],v.val,⟨hv,he⟩,v.property⟩)
  exact hc.trans ((Nat.mul_le_mul_left d hW).trans_eq (Nat.mul_comm d 2))
end CutFree

#print axioms CutFree.required_mem
#print axioms CutFree.required_mono
#print axioms CutFree.free_mono
#print axioms CutFree.free_characterization
#print axioms CutFree.retain_requirements
#print axioms CutFree.conflicting_witness
#print axioms CutFree.capacity_witness
#print axioms CutFree.small_obstruction
#print axioms CutFree.degree_side
#print axioms CutFree.degree_cap_iff
#print axioms CutFree.freeLabel_iff
#print axioms CutFree.small_free_label_obstruction
#print axioms CutFree.nonfree_consumes
#print axioms CutFree.marked_capacity_bound
#print axioms CutFree.large_clique_uniform
#print axioms CutFree.large_opposite_consume
#print axioms CutFree.retained_tail_no_cross
#print axioms CutFree.prefix_completion
#print axioms CutFree.marked_small_free
#print axioms CutFree.marked_large_free_pair
