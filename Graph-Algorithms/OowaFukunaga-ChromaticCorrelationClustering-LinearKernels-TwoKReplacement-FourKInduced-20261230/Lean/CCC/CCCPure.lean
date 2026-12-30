import Mathlib.Tactic
namespace CCC
set_option maxHeartbeats 0
variable {V : Type*} [Fintype V] [LinearOrder V]
structure Input (V : Type*) where
  phi : V→V→Nat
  weight : V→V→ℝ
  phi_symm : ∀ u v,phi u v=phi v u
  weight_symm : ∀ u v,weight u v=weight v u
  weight_ge : ∀ u v,1≤weight u v
structure Target (V P : Type*) where
  part : V→P
  color : P→Nat
  positive : ∀ p,0<color p
open Classical in
noncomputable def targetLabel {P : Type*} (T : Target V P) (u v : V) : Nat :=
  if T.part u=T.part v then T.color (T.part u) else 0
omit [Fintype V] [LinearOrder V] in
theorem targetLabel_symm {P : Type*} (T : Target V P) (u v : V) :
    targetLabel T u v=targetLabel T v u := by
  classical
  unfold targetLabel
  by_cases h:T.part u=T.part v
  · simp [h]
  · simp [h,Ne.symm h]
open Classical in
noncomputable def pairCost {P : Type*} (G : Input V) (T : Target V P) (uv : V×V) : ℝ :=
  if G.phi uv.1 uv.2=targetLabel T uv.1 uv.2 then 0 else G.weight uv.1 uv.2
omit [Fintype V] [LinearOrder V] in
theorem pairCost_nonneg {P : Type*} (G : Input V) (T : Target V P) (uv : V×V) : 0≤pairCost G T uv := by
  unfold pairCost
  split
  · exact le_rfl
  · linarith [G.weight_ge uv.1 uv.2]
omit [Fintype V] [LinearOrder V] in
theorem pairCost_symm {P : Type*} (G : Input V) (T : Target V P) (u v : V) :
    pairCost G T (u,v)=pairCost G T (v,u) := by
  simp only [pairCost]
  rw [G.phi_symm u v,targetLabel_symm T u v,G.weight_symm u v]
def pairKey (u v : V) : V×V := (min u v,max u v)
omit [Fintype V] in
theorem pairKey_order {u v : V} (h : u≠v) : (pairKey u v).1<(pairKey u v).2 := by
  unfold pairKey
  rcases lt_or_gt_of_ne h with h|h
  · simp [min_eq_left h.le,max_eq_right h.le,h]
  · simp [min_eq_right h.le,max_eq_left h.le,h]
omit [Fintype V] in
theorem pairKey_cost {P : Type*} (G : Input V) (T : Target V P) (u v : V) :
    pairCost G T (pairKey u v)=pairCost G T (u,v) := by
  unfold pairKey
  by_cases h:u≤v
  · rw [min_eq_left h,max_eq_right h]
  · have h' := le_of_not_ge h
    rw [min_eq_right h',max_eq_left h',pairCost_symm]
def rect (A B : Finset V) : Finset (V×V) :=
  (A×ˢB).image (fun uv=>pairKey uv.1 uv.2)
omit [Fintype V] in
theorem rect_card {A B : Finset V} (hD : Disjoint A B) : (rect A B).card=A.card*B.card := by
  classical
  unfold rect
  rw [Finset.card_image_of_injOn,Finset.card_product]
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
def touching (W : Finset V) : Finset (V×V) :=
  Finset.univ.filter (fun uv=>uv.1<uv.2 ∧ (uv.1∈W ∨ uv.2∈W))
noncomputable def touchCost {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) : ℝ :=
  ∑ uv∈touching W,pairCost G T uv
theorem key_mem_touching {W : Finset V} {u v : V} (hne : u≠v) (hW : u∈W∨v∈W) :
    pairKey u v∈touching W := by
  have ho := pairKey_order hne
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_univ _,ho,?_⟩
  by_cases h:u≤v
  · simpa [pairKey,min_eq_left h,max_eq_right h] using hW
  · have he := le_of_not_ge h
    simpa [pairKey,min_eq_right he,max_eq_left he,or_comm] using hW
theorem rect_touching {W A B : Finset V} (hD : Disjoint A B) (hW : A⊆W) :
    rect A B⊆touching W := by
  intro uv huv
  obtain ⟨⟨u,v⟩,hm,rfl⟩ := Finset.mem_image.mp huv
  obtain ⟨hu,hv⟩ := Finset.mem_product.mp hm
  exact key_mem_touching (fun he=>Finset.disjoint_left.mp hD hu (he.symm ▸ hv)) (Or.inl (hW hu))
omit [Fintype V] [LinearOrder V] in
theorem count_changed_bound {P : Type*} (G : Input V) (T : Target V P) (W E : Finset (V×V))
    (hE : E⊆W) (hbad : ∀ uv∈E,G.phi uv.1 uv.2≠targetLabel T uv.1 uv.2) :
    (E.card:ℝ)≤∑ uv∈W,pairCost G T uv := by
  classical
  calc
    (E.card:ℝ)=∑ uv∈E,(1:ℝ) := by simp
    _≤∑ uv∈E,pairCost G T uv := Finset.sum_le_sum (fun uv hu=>by rw [pairCost,if_neg (hbad uv hu)]; exact G.weight_ge _ _)
    _≤∑ uv∈W,pairCost G T uv := Finset.sum_le_sum_of_subset_of_nonneg hE (fun uv hu hn=>pairCost_nonneg G T uv)
theorem rect_cost_bound {P : Type*} (G : Input V) (T : Target V P) (W A B : Finset V)
    (hD : Disjoint A B) (hW : A⊆W)
    (hbad : ∀ u∈A,∀ v∈B,G.phi u v≠targetLabel T u v) :
    (A.card:ℝ)*B.card≤touchCost G T W := by
  classical
  have hc := count_changed_bound G T (touching W) (rect A B) (rect_touching hD hW) (by
    intro uv huv
    obtain ⟨⟨u,v⟩,hm,rfl⟩ := Finset.mem_image.mp huv
    obtain ⟨hu,hv⟩ := Finset.mem_product.mp hm
    have h := hbad u hu v hv
    by_cases he:u≤v
    · simpa [pairKey,min_eq_left he,max_eq_right he] using h
    · have hh := le_of_not_ge he
      simpa [pairKey,min_eq_right hh,max_eq_left hh,G.phi_symm v u,targetLabel_symm T v u] using h)
  rw [rect_card hD,Nat.cast_mul] at hc
  exact hc
def PureClique (G : Input V) (C W : Finset V) (c : Nat) : Prop :=
  C⊆W ∧ 0<c ∧ C.Nonempty ∧ (W\C).Nonempty ∧
  ∀ u∈C,∀ v,u≠v→G.phi u v=if v∈W then c else 0
open Classical in
noncomputable def isolate {P : Type*} (T : Target V P) (W : Finset V) (c : Nat) (hc : 0<c) : Target V (Option P) where
  part u := if u∈W then none else some (T.part u)
  color p := match p with
    | none => c
    | some p => T.color p
  positive := by intro p; cases p; exact hc; apply T.positive
omit [Fintype V] in
theorem isolate_outside {P : Type*} (T : Target V P) (W : Finset V) (c : Nat) (hc : 0<c)
    {u v : V} (hu : u∉W) (hv : v∉W) : targetLabel (isolate T W c hc) u v=targetLabel T u v := by
  classical
  simp [targetLabel,isolate,hu,hv]
omit [Fintype V] in
theorem isolate_touch {P : Type*} (T : Target V P) (W : Finset V) (c : Nat) (hc : 0<c)
    {u v : V} (h : u∈W∨v∈W) :
    targetLabel (isolate T W c hc) u v=if u∈W∧v∈W then c else 0 := by
  classical
  by_cases hu:u∈W <;> by_cases hv:v∈W <;> simp_all [targetLabel,isolate]
omit [Fintype V] [LinearOrder V] in
theorem same_part_label {P : Type*} (T : Target V P) {u v : V} (h : T.part u=T.part v) :
    targetLabel T u v=T.color (T.part u) := by simp [targetLabel,h]
omit [Fintype V] [LinearOrder V] in
theorem diff_part_label {P : Type*} (T : Target V P) {u v : V} (h : T.part u≠T.part v) :
    targetLabel T u v=0 := by simp [targetLabel,h]
theorem pure_normalization {P : Type*} (G : Input V) (T : Target V P) (C W : Finset V) (c : Nat)
    (hp : PureClique G C W c) :
    (C.card:ℝ)≤touchCost G T W ∨
    ∀ uv∈touching W,targetLabel T uv.1 uv.2=targetLabel (isolate T W c hp.2.1) uv.1 uv.2 := by
  classical
  obtain ⟨hCW,hc,hC,hX,hpure⟩ := hp
  obtain ⟨x,hx⟩ := hX
  have hxW := (Finset.mem_sdiff.mp hx).1
  have hxC := (Finset.mem_sdiff.mp hx).2
  let X := C.filter (fun u=>T.part u=T.part x)
  let Y := C\X
  have hXC : X⊆C := Finset.filter_subset _ _
  have hYC : Y⊆C := Finset.sdiff_subset
  have hYCW := hYC.trans hCW
  have hxne (u : V) (hu : u∈C) : u≠x := fun h=>hxC (h ▸ hu)
  by_cases hcol:T.color (T.part x)=c
  · by_cases hY:Y.Nonempty
    · left
      have hD : Disjoint Y (insert x X) := by
        apply Finset.disjoint_left.mpr
        intro u hu hv
        rcases Finset.mem_insert.mp hv with rfl|hv
        · exact hxC (hYC hu)
        · exact (Finset.mem_sdiff.mp hu).2 hv
      have hbad (u : V) (hu : u∈Y) (v : V) (hv : v∈insert x X) :
          G.phi u v≠targetLabel T u v := by
        have huC := hYC hu
        have hune : T.part u≠T.part x := by
          intro he
          exact (Finset.mem_sdiff.mp hu).2 (Finset.mem_filter.mpr ⟨huC,he⟩)
        have hvpart : T.part v=T.part x := by
          rcases Finset.mem_insert.mp hv with rfl|hv
          · rfl
          · exact (Finset.mem_filter.mp hv).2
        have huv : T.part u≠T.part v := fun he=>hune (he.trans hvpart)
        have hvW : v∈W := by
          rcases Finset.mem_insert.mp hv with rfl|hv
          · exact hxW
          · exact hCW (hXC hv)
        rw [hpure u huC v (fun he=>huv (congrArg T.part he)),if_pos hvW,diff_part_label T huv]
        exact Nat.ne_of_gt hc
      have hbound := rect_cost_bound G T W Y (insert x X) hD hYCW hbad
      have hxX : x∉X := fun h=>hxC (hXC h)
      rw [Finset.card_insert_of_notMem hxX] at hbound
      have hcard : Y.card+X.card=C.card := by
        dsimp [Y]
        rw [Finset.card_sdiff_of_subset hXC]
        exact Nat.sub_add_cancel (Finset.card_le_card hXC)
      have hYpos : 1≤Y.card := Finset.card_pos.mpr hY
      have hcard' : (Y.card:ℝ)+(X.card:ℝ)=C.card := by exact_mod_cast hcard
      have hY' : 1≤(Y.card:ℝ) := by exact_mod_cast hYpos
      push_cast at hbound
      nlinarith [mul_nonneg (sub_nonneg.mpr hY') (Nat.cast_nonneg (α:=ℝ) X.card)]
    · have hY0 : Y=∅ := Finset.not_nonempty_iff_eq_empty.mp hY
      have hwhole (u : V) (hu : u∈C) : T.part u=T.part x := by
        have hUX : u∈X := (Finset.sdiff_eq_empty_iff_subset.mp hY0) hu
        exact (Finset.mem_filter.mp hUX).2
      by_cases hpart:∀ u:V,T.part u=T.part x↔u∈W
      · right
        intro uv huv
        have htouch := (Finset.mem_filter.mp huv).2.2
        rw [isolate_touch T W c hc htouch]
        rcases uv with ⟨u,v⟩
        by_cases hu:u∈W <;> by_cases hv:v∈W
        · have he : T.part u=T.part v := ((hpart u).mpr hu).trans ((hpart v).mpr hv).symm
          rw [same_part_label T he, (hpart u).mpr hu,hcol]
          simp [hu,hv]
        · have he : T.part u≠T.part v := fun he=>hv ((hpart v).mp (he.symm.trans ((hpart u).mpr hu)))
          simp [diff_part_label T he,hu,hv]
        · have he : T.part u≠T.part v := fun he=>hu ((hpart u).mp (he.trans ((hpart v).mpr hv)))
          simp [diff_part_label T he,hu,hv]
        · exact False.elim (htouch.elim hu hv)
      · left
        obtain ⟨z,hz⟩ := not_forall.mp hpart
        have hzC : z∉C := by
          intro hzC
          exact hz ⟨fun _=>hCW hzC,fun _=>hwhole z hzC⟩
        have hD : Disjoint C ({z}:Finset V) := by simp [hzC]
        have hbad (u : V) (hu : u∈C) (v : V) (hv : v∈({z}:Finset V)) :
            G.phi u v≠targetLabel T u v := by
          have he:v=z := Finset.mem_singleton.mp hv
          subst v
          have hune : u≠z := fun h=>hzC (h ▸ hu)
          rw [hpure u hu z hune]
          by_cases hzw:z∈W
          · have hzp : T.part z≠T.part x := fun h=>hz ⟨fun _=>hzw,fun _=>h⟩
            have huv : T.part u≠T.part z := fun he=>hzp (he.symm.trans (hwhole u hu))
            rw [if_pos hzw,diff_part_label T huv]
            exact Nat.ne_of_gt hc
          · have hzp : T.part z=T.part x := by
              by_contra h
              exact hz ⟨fun he=>False.elim (h he),fun hw=>False.elim (hzw hw)⟩
            rw [if_neg hzw,same_part_label T ((hwhole u hu).trans hzp.symm),hwhole u hu,hcol]
            exact Ne.symm (Nat.ne_of_gt hc)
        simpa using rect_cost_bound G T W C {z} hD hCW hbad
  · left
    have hD : Disjoint C ({x}:Finset V) := by simp [hxC]
    have hbad (u : V) (hu : u∈C) (v : V) (hv : v∈({x}:Finset V)) :
        G.phi u v≠targetLabel T u v := by
      have he:v=x := Finset.mem_singleton.mp hv
      subst v
      rw [hpure u hu x (hxne u hu),if_pos hxW]
      by_cases h:T.part u=T.part x
      · rw [same_part_label T h,h]
        exact Ne.symm hcol
      · rw [diff_part_label T h]
        exact Nat.ne_of_gt hc
    simpa using rect_cost_bound G T W C {x} hD hCW hbad
theorem pure_isolation_safe {P : Type*} (G : Input V) (T : Target V P) (C W : Finset V) (c : Nat)
    (hp : PureClique G C W c) (hB : touchCost G (isolate T W c hp.2.1) W≤C.card) :
    touchCost G (isolate T W c hp.2.1) W≤touchCost G T W := by
  rcases pure_normalization G T C W c hp with h|h
  · exact hB.trans h
  · apply le_of_eq
    unfold touchCost
    apply Finset.sum_congr rfl
    intro uv huv
    simp only [pairCost]
    rw [←h uv huv]
def outsidePairs (W : Finset V) : Finset (V×V) :=
  Finset.univ.filter (fun uv=>uv.1<uv.2 ∧ uv.1∉W ∧ uv.2∉W)
noncomputable def outsideCost {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) : ℝ :=
  ∑ uv∈outsidePairs W,pairCost G T uv
noncomputable def totalCost {P : Type*} (G : Input V) (T : Target V P) : ℝ := touchCost G T Finset.univ
theorem total_cost_split {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) :
    totalCost G T=touchCost G T W+outsideCost G T W := by
  classical
  have hU : touching (Finset.univ : Finset V)=touching W∪outsidePairs W := by
    ext uv
    simp [touching,outsidePairs]
    tauto
  have hD : Disjoint (touching W) (outsidePairs W) := by
    apply Finset.disjoint_left.mpr
    intro uv huv hv
    simp [touching,outsidePairs] at huv hv
    tauto
  unfold totalCost touchCost outsideCost
  rw [hU,Finset.sum_union hD]
theorem isolate_outside_cost {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (c : Nat) (hc : 0<c) :
    outsideCost G (isolate T W c hc) W=outsideCost G T W := by
  unfold outsideCost
  apply Finset.sum_congr rfl
  intro uv huv
  have h := (Finset.mem_filter.mp huv).2.2
  simp only [pairCost]
  rw [isolate_outside T W c hc h.1 h.2]
theorem isolate_fixed_touch_cost {P Q : Type*} (G : Input V) (T : Target V P) (U : Target V Q)
    (W : Finset V) (c : Nat) (hc : 0<c) :
    touchCost G (isolate T W c hc) W=touchCost G (isolate U W c hc) W := by
  unfold touchCost
  apply Finset.sum_congr rfl
  intro uv huv
  have h := (Finset.mem_filter.mp huv).2.2
  simp only [pairCost]
  rw [isolate_touch T W c hc h,isolate_touch U W c hc h]
theorem pure_total_safe {P : Type*} (G : Input V) (T : Target V P) (C W : Finset V) (c : Nat)
    (hp : PureClique G C W c) (hB : touchCost G (isolate T W c hp.2.1) W≤C.card) :
    totalCost G (isolate T W c hp.2.1)≤totalCost G T := by
  rw [total_cost_split G T W,total_cost_split G (isolate T W c hp.2.1) W,isolate_outside_cost]
  exact add_le_add_left (pure_isolation_safe G T C W c hp hB) _
theorem exact_pure_budget {P Q : Type*} (G : Input V) (T : Target V P) (U : Target V Q)
    (C W : Finset V) (c : Nat) (hp : PureClique G C W c)
    (hB : touchCost G (isolate T W c hp.2.1) W≤C.card) (k : ℝ) :
    (totalCost G U≤k → outsideCost G U W≤k-touchCost G (isolate T W c hp.2.1) W) ∧
    (outsideCost G U W≤k-touchCost G (isolate T W c hp.2.1) W →
      totalCost G (isolate U W c hp.2.1)≤k) := by
  have hfix := isolate_fixed_touch_cost G U T W c hp.2.1
  have hsafe := pure_total_safe G U C W c hp (hfix.trans_le hB)
  have he := total_cost_split G (isolate U W c hp.2.1) W
  rw [hfix,isolate_outside_cost] at he
  constructor <;> intro h <;> linarith
def internalPairs (W : Finset V) : Finset (V×V) :=
  Finset.univ.filter (fun uv=>uv.1<uv.2 ∧ uv.1∈W ∧ uv.2∈W)
def crossingPairs (W : Finset V) : Finset (V×V) :=
  Finset.univ.filter (fun uv=>uv.1<uv.2 ∧ ((uv.1∈W ∧ uv.2∉W)∨(uv.2∈W∧uv.1∉W)))
noncomputable def deficiency (G : Input V) (W : Finset V) (c : Nat) : ℝ :=
  ∑ uv∈internalPairs W,if G.phi uv.1 uv.2=c then 0 else G.weight uv.1 uv.2
noncomputable def cutDeletion (G : Input V) (W : Finset V) : ℝ :=
  ∑ uv∈crossingPairs W,if G.phi uv.1 uv.2=0 then 0 else G.weight uv.1 uv.2
theorem isolate_cost_formula {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (c : Nat) (hc : 0<c) :
    touchCost G (isolate T W c hc) W=deficiency G W c+cutDeletion G W := by
  classical
  have he : touching W=internalPairs W ∪ crossingPairs W := by
    ext uv
    simp [touching,internalPairs,crossingPairs]
    tauto
  have hD : Disjoint (internalPairs W) (crossingPairs W) := by
    apply Finset.disjoint_left.mpr
    intro uv hu hv
    simp [internalPairs,crossingPairs] at hu hv
    tauto
  unfold touchCost deficiency cutDeletion
  rw [he,Finset.sum_union hD]
  congr 1
  · apply Finset.sum_congr rfl
    intro uv huv
    have h := (Finset.mem_filter.mp huv).2.2
    simp only [pairCost,isolate_touch T W c hc (Or.inl h.1),if_pos h]
  · apply Finset.sum_congr rfl
    intro uv huv
    have h := (Finset.mem_filter.mp huv).2.2
    have htouch : uv.1∈W∨uv.2∈W := by tauto
    have hnot : ¬(uv.1∈W∧uv.2∈W) := by tauto
    simp only [pairCost,isolate_touch T W c hc htouch,if_neg hnot]
theorem pure_budget_formula {P Q : Type*} (G : Input V) (T : Target V P) (U : Target V Q)
    (C W : Finset V) (c : Nat) (hp : PureClique G C W c)
    (hB : deficiency G W c+cutDeletion G W≤C.card) (k : ℝ) :
    (totalCost G U≤k → outsideCost G U W≤k-(deficiency G W c+cutDeletion G W)) ∧
    (outsideCost G U W≤k-(deficiency G W c+cutDeletion G W) →
      totalCost G (isolate U W c hp.2.1)≤k) := by
  have he := isolate_cost_formula G T W c hp.2.1
  have hb : touchCost G (isolate T W c hp.2.1) W≤C.card := he.trans_le hB
  have h := exact_pure_budget G T U C W c hp hb k
  rwa [he] at h
open Classical in
noncomputable def edits {P : Type*} (G : Input V) (T : Target V P) : Finset (V×V) :=
  (touching Finset.univ).filter (fun uv=>G.phi uv.1 uv.2≠targetLabel T uv.1 uv.2)
noncomputable def touched {P : Type*} (G : Input V) (T : Target V P) : Finset V :=
  (edits G T).image Prod.fst ∪ (edits G T).image Prod.snd
theorem touched_iff {P : Type*} (G : Input V) (T : Target V P) (u : V) :
    u∈touched G T↔∃ v,u≠v ∧ G.phi u v≠targetLabel T u v := by
  classical
  constructor
  · intro hu
    rcases Finset.mem_union.mp hu with hu|hu
    · obtain ⟨⟨x,y⟩,h,rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨hm,hc⟩ := Finset.mem_filter.mp h
      exact ⟨y,ne_of_lt (Finset.mem_filter.mp hm).2.1,hc⟩
    · obtain ⟨⟨x,y⟩,h,rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨hm,hc⟩ := Finset.mem_filter.mp h
      refine ⟨x,ne_of_gt (Finset.mem_filter.mp hm).2.1,?_⟩
      rwa [G.phi_symm y x,targetLabel_symm T y x]
  · rintro ⟨v,hne,hbad⟩
    rcases lt_or_gt_of_ne hne with h|h
    · exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨(u,v),by simp [edits,touching,h,hbad],rfl⟩)
    · exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨(v,u),by simp [edits,touching,h,G.phi_symm v u,targetLabel_symm T v u,hbad],rfl⟩)
theorem touched_count {P : Type*} (G : Input V) (T : Target V P) :
    ((touched G T).card:ℝ)≤2*totalCost G T := by
  classical
  have he := count_changed_bound G T (touching Finset.univ) (edits G T)
    (Finset.filter_subset _ _) (fun uv huv=>(Finset.mem_filter.mp huv).2)
  have hcard : (touched G T).card≤2*(edits G T).card := by
    unfold touched
    exact (Finset.card_union_le _ _).trans (by
      have h1 : ((edits G T).image Prod.fst).card≤(edits G T).card := Finset.card_image_le
      have h2 : ((edits G T).image Prod.snd).card≤(edits G T).card := Finset.card_image_le
      omega)
  have hh : ((touched G T).card:ℝ)≤2*(edits G T).card := by exact_mod_cast hcard
  unfold totalCost touchCost
  linarith
open Classical in
noncomputable def block {P : Type*} (T : Target V P) (p : P) : Finset V :=
  Finset.univ.filter (fun u=>T.part u=p)
noncomputable def untouchedBlock {P : Type*} (G : Input V) (T : Target V P) (p : P) : Finset V :=
  block T p\touched G T
theorem untouched_pure {P : Type*} (G : Input V) (T : Target V P) (p : P)
    (hC : (untouchedBlock G T p).Nonempty) (hW : (block T p\untouchedBlock G T p).Nonempty) :
    PureClique G (untouchedBlock G T p) (block T p) (T.color p) := by
  classical
  refine ⟨Finset.sdiff_subset,T.positive p,hC,hW,?_⟩
  intro u hu v hne
  obtain ⟨huB,huN⟩ := Finset.mem_sdiff.mp hu
  have hp : T.part u=p := (Finset.mem_filter.mp huB).2
  have he : G.phi u v=targetLabel T u v := by
    by_contra h
    exact huN ((touched_iff G T u).mpr ⟨v,hne,h⟩)
  rw [he,targetLabel,hp]
  by_cases h:T.part v=p
  · simp [h,block]
  · simp [h,Ne.symm h,block]
theorem isolate_block_labels {P : Type*} (T : Target V P) (p : P) {u v : V}
    (ht : u∈block T p∨v∈block T p) :
    targetLabel T u v=targetLabel (isolate T (block T p) (T.color p) (T.positive p)) u v := by
  classical
  rw [isolate_touch T _ _ _ ht]
  have hb (u : V) : u∈block T p↔T.part u=p := by simp [block]
  by_cases hu:u∈block T p <;> by_cases hv:v∈block T p
  · simp [targetLabel,(hb u).mp hu,(hb v).mp hv,hu,hv]
  · have hne:T.part u≠T.part v := fun he=>hv ((hb v).mpr (he.symm.trans ((hb u).mp hu)))
    simp [targetLabel,hne,hu,hv]
  · have hne:T.part u≠T.part v := fun he=>hu ((hb u).mpr (he.trans ((hb v).mp hv)))
    simp [targetLabel,hne,hu,hv]
  · exact False.elim (ht.elim hu hv)
theorem block_cost_formula {P : Type*} (G : Input V) (T : Target V P) (p : P) :
    touchCost G T (block T p)=deficiency G (block T p) (T.color p)+cutDeletion G (block T p) := by
  have he := isolate_cost_formula G T (block T p) (T.color p) (T.positive p)
  rw [←he]
  unfold touchCost
  apply Finset.sum_congr rfl
  intro uv huv
  simp only [pairCost]
  rw [isolate_block_labels T p (Finset.mem_filter.mp huv).2.2]
def NoGood (G : Input V) : Prop :=
  ∀ W : Finset V,W.Nonempty→∀ c:Nat,0<c→
    ∃ uv∈touching W,G.phi uv.1 uv.2≠if uv.1∈W∧uv.2∈W then c else 0
def PureExhausted (G : Input V) : Prop :=
  ∀ C W : Finset V,∀ c:Nat,2≤C.card→PureClique G C W c→(C.card:ℝ)<deficiency G W c+cutDeletion G W
theorem block_good_witness {P : Type*} (G : Input V) (T : Target V P) (p : P) (hg : NoGood G)
    (hB : (block T p).Nonempty) :
    ∃ uv∈touching (block T p),G.phi uv.1 uv.2≠targetLabel T uv.1 uv.2 := by
  classical
  obtain ⟨uv,hu,hbad⟩ := hg (block T p) hB (T.color p) (T.positive p)
  have ht := (Finset.mem_filter.mp hu).2.2
  rw [←isolate_touch T (block T p) (T.color p) (T.positive p) ht,←isolate_block_labels T p ht] at hbad
  exact ⟨uv,hu,hbad⟩
theorem untouched_block_charge {P : Type*} (G : Input V) (T : Target V P) (p : P)
    (hg : NoGood G) (he : PureExhausted G) :
    ((untouchedBlock G T p).card:ℝ)≤touchCost G T (block T p) := by
  classical
  by_cases hC:(untouchedBlock G T p).Nonempty
  · have hB : (block T p).Nonempty := hC.mono Finset.sdiff_subset
    obtain ⟨uv,hu,hbad⟩ := block_good_witness G T p hg hB
    have hord := (Finset.mem_filter.mp hu).2.1
    have ht := (Finset.mem_filter.mp hu).2.2
    have h1 : 1≤touchCost G T (block T p) := by
      have h := count_changed_bound G T (touching (block T p)) {uv} (Finset.singleton_subset_iff.mpr hu) (by
        intro z hz
        rwa [Finset.mem_singleton.mp hz])
      simpa [touchCost] using h
    have hW : (block T p\untouchedBlock G T p).Nonempty := by
      rcases ht with ht|ht
      · refine ⟨uv.1,Finset.mem_sdiff.mpr ⟨ht,?_⟩⟩
        intro h
        exact (Finset.mem_sdiff.mp h).2 ((touched_iff G T uv.1).mpr ⟨uv.2,ne_of_lt hord,hbad⟩)
      · refine ⟨uv.2,Finset.mem_sdiff.mpr ⟨ht,?_⟩⟩
        intro h
        apply (Finset.mem_sdiff.mp h).2
        apply (touched_iff G T uv.2).mpr
        refine ⟨uv.1,ne_of_gt hord,?_⟩
        rwa [G.phi_symm uv.2 uv.1,targetLabel_symm T uv.2 uv.1]
    by_cases h:(untouchedBlock G T p).card≤1
    · exact (by exact_mod_cast h : ((untouchedBlock G T p).card:ℝ)≤1).trans h1
    · have hr := he _ _ _ (by omega) (untouched_pure G T p hC hW)
      rw [←block_cost_formula G T p] at hr
      exact hr.le
  · rw [Finset.not_nonempty_iff_eq_empty.mp hC,Finset.card_empty,Nat.cast_zero]
    exact Finset.sum_nonneg (fun uv hu=>pairCost_nonneg G T uv)
theorem sum_block_touch_bound {P : Type*} [Fintype P] (G : Input V) (T : Target V P) :
    (∑ p: P,touchCost G T (block T p))≤2*totalCost G T := by
  classical
  let E := touching (Finset.univ : Finset V)
  have hre (p : P) : touchCost G T (block T p)=∑ uv∈E,
      if uv∈touching (block T p) then pairCost G T uv else 0 := by
    have hsub : touching (block T p)⊆E := by
      intro uv hu
      simp [E,touching] at hu ⊢
      exact hu.1
    unfold touchCost
    rw [←Finset.sum_filter]
    congr 1
    ext uv
    simp only [Finset.mem_filter]
    exact ⟨fun h=>⟨hsub h,h⟩,fun h=>h.2⟩
  simp_rw [hre]
  rw [Finset.sum_comm]
  unfold totalCost touchCost
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro uv huv
  have he : ∀ p:P,uv∈touching (block T p)↔p=T.part uv.1∨p=T.part uv.2 := by
    intro p
    have ho := (Finset.mem_filter.mp huv).2.1
    simp [touching,block,ho,eq_comm]
  have hp : (∑ p:P,if uv∈touching (block T p) then pairCost G T uv else 0)=
      (({T.part uv.1,T.part uv.2}:Finset P).card:ℝ)*pairCost G T uv := by
    rw [←Finset.sum_filter]
    have hh : Finset.univ.filter (fun p:P=>uv∈touching (block T p))={T.part uv.1,T.part uv.2} := by
      ext p
      simp [he]
    rw [hh,Finset.sum_const,nsmul_eq_mul]
  rw [hp]
  have hcard : ({T.part uv.1,T.part uv.2}:Finset P).card≤2 :=
    (Finset.card_insert_le (a:=T.part uv.1) (s:={T.part uv.2})).trans (by simp)
  exact mul_le_mul_of_nonneg_right (by exact_mod_cast hcard) (pairCost_nonneg G T uv)
theorem untouched_count_sum {P : Type*} [Fintype P] (G : Input V) (T : Target V P) :
    (∑ p:P,(untouchedBlock G T p).card)=Fintype.card V-(touched G T).card := by
  classical
  let U := Finset.univ\touched G T
  have hU : (Finset.univ : Finset P).biUnion (untouchedBlock G T)=U := by
    ext u
    simp [U,untouchedBlock,block]
  have hD : ∀ p∈(Finset.univ:Finset P),∀ q∈(Finset.univ:Finset P),p≠q→
      Disjoint (untouchedBlock G T p) (untouchedBlock G T q) := by
    intro p hp q hq hne
    apply Finset.disjoint_left.mpr
    intro u hu hv
    have h1 := (Finset.mem_filter.mp (Finset.mem_sdiff.mp hu).1).2
    have h2 := (Finset.mem_filter.mp (Finset.mem_sdiff.mp hv).1).2
    exact hne (h1.symm.trans h2)
  rw [←Finset.card_biUnion hD,hU]
  dsimp [U]
  rw [Finset.card_sdiff_of_subset (Finset.subset_univ _)]
  simp
theorem four_k_vertex_bound {P : Type*} [Fintype P] (G : Input V) (T : Target V P) (k : ℝ)
    (hg : NoGood G) (he : PureExhausted G) (hk : totalCost G T≤k) :
    (Fintype.card V:ℝ)≤4*k := by
  classical
  have h1 := touched_count G T
  have h2 := sum_block_touch_bound G T
  have h3 : (∑ p:P,((untouchedBlock G T p).card:ℝ))≤∑ p:P,touchCost G T (block T p) :=
    Finset.sum_le_sum (fun p hp=>untouched_block_charge G T p hg he)
  have h4 := untouched_count_sum G T
  have hs : (touched G T).card≤Fintype.card V := by
    simpa using Finset.card_le_card (Finset.subset_univ (touched G T))
  have h4' : (∑ p:P,((untouchedBlock G T p).card:ℝ))+(touched G T).card=Fintype.card V := by
    exact_mod_cast (show (∑ p:P,(untouchedBlock G T p).card)+(touched G T).card=Fintype.card V by omega)
  linarith
def trueTwin (G : Input V) (u v : V) : Prop :=
  u=v ∨ (0<G.phi u v ∧ ∀ z,z≠u→z≠v→G.phi u z=G.phi v z)
open Classical in
noncomputable def twinClass (G : Input V) (u : V) : Finset V :=
  Finset.univ.filter (trueTwin G u)
theorem pure_extends_twins (G : Input V) (C W : Finset V) (c : Nat)
    (hp : PureClique G C W c) {u : V} (hu : u∈C) :
    C⊆twinClass G u ∧ twinClass G u⊆W ∧
      ∀ v∈twinClass G u,∀ z,v≠z→G.phi v z=if z∈W then c else 0 := by
  classical
  obtain ⟨hCW,hc,hC,hX,hpure⟩ := hp
  have hrow (v : V) (hv : v∈twinClass G u) (z : V) (hvz : v≠z) :
      G.phi v z=if z∈W then c else 0 := by
    rcases (Finset.mem_filter.mp hv).2 with h|⟨hpos,ht⟩
    · subst v; exact hpure u hu z hvz
    · by_cases he:z=u
      · subst z
        have hvW : v∈W := by
          by_contra h
          rw [hpure u hu v (Ne.symm hvz),if_neg h] at hpos
          omega
        rw [G.phi_symm v u,hpure u hu v (Ne.symm hvz),if_pos hvW,if_pos (hCW hu)]
      · rw [←ht z he (Ne.symm hvz),hpure u hu z (Ne.symm he)]
  refine ⟨?_,?_,hrow⟩
  · intro v hv
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _,?_⟩
    by_cases h:u=v
    · exact Or.inl h
    · refine Or.inr ⟨?_,?_⟩
      · rwa [hpure u hu v h,if_pos (hCW hv)]
      · intro z hzu hzv
        rw [hpure u hu z (Ne.symm hzu),hpure v hv z (Ne.symm hzv)]
  · intro v hv
    rcases (Finset.mem_filter.mp hv).2 with h|⟨hpos,ht⟩
    · exact h ▸ hCW hu
    · by_contra hn
      have hne : u≠v := fun h=>hn (h ▸ hCW hu)
      rw [hpure u hu v hne,if_neg hn] at hpos
      omega
theorem maximal_exhaustion_implies_pure (G : Input V) (hg : NoGood G)
    (he : ∀ u W c,2≤(twinClass G u).card→PureClique G (twinClass G u) W c→
      ((twinClass G u).card:ℝ)<deficiency G W c+cutDeletion G W) :
    PureExhausted G := by
  classical
  intro C W c hC hp
  obtain ⟨u,hu⟩ := hp.2.2.1
  obtain ⟨hsub,hW,hrow⟩ := pure_extends_twins G C W c hp hu
  have hcard := Finset.card_le_card hsub
  have hD : (twinClass G u).Nonempty := hp.2.2.1.mono hsub
  have hnon : (W\twinClass G u).Nonempty := by
    by_contra hnot
    have hWsub := Finset.sdiff_eq_empty_iff_subset.mp (Finset.not_nonempty_iff_eq_empty.mp hnot)
    have hEq := Finset.Subset.antisymm hW hWsub
    obtain ⟨uv,hp,hbad⟩ := hg W (hD.mono hW) c hp.2.1
    have hord := (Finset.mem_filter.mp hp).2.1
    rcases (Finset.mem_filter.mp hp).2.2 with he|he
    · exact hbad (by rw [hrow uv.1 (hWsub he) uv.2 (ne_of_lt hord)]; simp [he])
    · exact hbad (by rw [G.phi_symm uv.1 uv.2,hrow uv.2 (hWsub he) uv.1 (ne_of_gt hord)]; simp [he])
  have hp' : PureClique G (twinClass G u) W c := ⟨hW,hp.2.1,hD,hnon,hrow⟩
  exact (by exact_mod_cast hcard : (C.card:ℝ)≤(twinClass G u).card).trans_lt
    (he u W c (by omega) hp')
theorem four_k_maximal_vertex_bound {P : Type*} [Fintype P] (G : Input V) (T : Target V P) (k : ℝ)
    (hg : NoGood G)
    (he : ∀ u W c,2≤(twinClass G u).card→PureClique G (twinClass G u) W c→
      ((twinClass G u).card:ℝ)<deficiency G W c+cutDeletion G W)
    (hk : totalCost G T≤k) : (Fintype.card V:ℝ)≤4*k :=
  four_k_vertex_bound G T k hg (maximal_exhaustion_implies_pure G hg he) hk
end CCC

#print axioms CCC.targetLabel_symm
#print axioms CCC.pairCost_nonneg
#print axioms CCC.pairCost_symm
#print axioms CCC.pairKey_order
#print axioms CCC.pairKey_cost
#print axioms CCC.rect_card
#print axioms CCC.key_mem_touching
#print axioms CCC.rect_touching
#print axioms CCC.count_changed_bound
#print axioms CCC.rect_cost_bound
#print axioms CCC.isolate_outside
#print axioms CCC.isolate_touch
#print axioms CCC.same_part_label
#print axioms CCC.diff_part_label
#print axioms CCC.pure_normalization
#print axioms CCC.pure_isolation_safe
#print axioms CCC.total_cost_split
#print axioms CCC.isolate_outside_cost
#print axioms CCC.isolate_fixed_touch_cost
#print axioms CCC.pure_total_safe
#print axioms CCC.exact_pure_budget
#print axioms CCC.isolate_cost_formula
#print axioms CCC.pure_budget_formula
#print axioms CCC.touched_iff
#print axioms CCC.touched_count
#print axioms CCC.untouched_pure
#print axioms CCC.isolate_block_labels
#print axioms CCC.block_cost_formula
#print axioms CCC.block_good_witness
#print axioms CCC.untouched_block_charge
#print axioms CCC.sum_block_touch_bound
#print axioms CCC.untouched_count_sum
#print axioms CCC.four_k_vertex_bound
#print axioms CCC.pure_extends_twins
#print axioms CCC.maximal_exhaustion_implies_pure
#print axioms CCC.four_k_maximal_vertex_bound
