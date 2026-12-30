import CCCTwo
namespace CCC
set_option maxHeartbeats 0
variable {V : Type*} [Fintype V] [LinearOrder V]
def specialPair (z x u w : V) : Prop := (u=z ∧ w=x) ∨ (w=z ∧ u=x)
def leafIncident (z u w : V) : Prop := u=z ∨ w=z
omit [Fintype V] [LinearOrder V] in
theorem special_symm (z x u w : V) : specialPair z x u w↔specialPair z x w u := by
  unfold specialPair
  tauto
omit [Fintype V] [LinearOrder V] in
theorem incident_symm (z u w : V) : leafIncident z u w↔leafIncident z w u := by
  unfold leafIncident
  tauto
open Classical in
noncomputable def leafInput (G : Input V) (z x : V) (c : Nat) (r K : ℝ) (hr : 1≤r) (hK : 1≤K) : Input V where
  phi u w := if specialPair z x u w then c else if leafIncident z u w then 0 else G.phi u w
  weight u w := if specialPair z x u w then r else if leafIncident z u w then K else G.weight u w
  phi_symm := by intro u w; rw [special_symm z x u w,incident_symm z u w,G.phi_symm u w]
  weight_symm := by intro u w; rw [special_symm z x u w,incident_symm z u w,G.weight_symm u w]
  weight_ge := by
    intro u w
    split
    · exact hr
    · split
      · exact hK
      · exact G.weight_ge _ _
def retained (W : Finset V) (z : V) : Finset V := insert z (Finset.univ\W)
noncomputable def leafCost {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (z : V) : ℝ :=
  ∑ uv∈internalPairs (retained W z),pairCost G T uv
theorem retained_card (W : Finset V) {z : V} (hz : z∈W) :
    (retained W z).card=Fintype.card V-W.card+1 := by
  unfold retained
  rw [Finset.card_insert_of_notMem (by simp [hz]),Finset.card_sdiff_of_subset (Finset.subset_univ _)]
  simp
theorem retained_internal_decompose (W : Finset V) {z : V} (hz : z∈W) :
    internalPairs (retained W z)=outsidePairs W∪rect {z} (Finset.univ\W) := by
  classical
  ext uv
  constructor
  · intro hu
    obtain ⟨_,ho,hm⟩ := Finset.mem_filter.mp hu
    have h1 : uv.1=z ∨ uv.1∉W := by simpa [retained] using hm.1
    have h2 : uv.2=z ∨ uv.2∉W := by simpa [retained] using hm.2
    rcases h1 with h1|h1 <;> rcases h2 with h2|h2
    · exact False.elim ((ne_of_lt ho) (h1.trans h2.symm))
    · apply Finset.mem_union_right
      exact Finset.mem_image.mpr ⟨(uv.1,uv.2),Finset.mem_product.mpr ⟨by simp [h1],by simp [h2]⟩,by simp [pairKey,min_eq_left ho.le,max_eq_right ho.le]⟩
    · apply Finset.mem_union_right
      exact Finset.mem_image.mpr ⟨(uv.2,uv.1),Finset.mem_product.mpr ⟨by simp [h2],by simp [h1]⟩,by simp [pairKey,min_eq_right ho.le,max_eq_left ho.le]⟩
    · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _,ho,h1,h2⟩)
  · intro hu
    rcases Finset.mem_union.mp hu with hu|hu
    · obtain ⟨_,ho,h1,h2⟩ := Finset.mem_filter.mp hu
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,ho,by simp [retained,h1],by simp [retained,h2]⟩
    · obtain ⟨⟨a,b⟩,hm,rfl⟩ := Finset.mem_image.mp hu
      have ha : a=z := Finset.mem_singleton.mp (Finset.mem_product.mp hm).1
      have hb : b∉W := (Finset.mem_sdiff.mp (Finset.mem_product.mp hm).2).2
      subst a
      have hne : z≠b := fun he=>hb (he ▸ hz)
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,pairKey_order hne,?_⟩
      by_cases h:z≤b
      · simp [pairKey,min_eq_left h,max_eq_right h,retained,hb]
      · simp [pairKey,min_eq_right (le_of_not_ge h),max_eq_left (le_of_not_ge h),retained,hb]
theorem retained_internal_disjoint (W : Finset V) {z : V} (hz : z∈W) :
    Disjoint (outsidePairs W) (rect {z} (Finset.univ\W)) := by
  classical
  apply Finset.disjoint_left.mpr
  intro uv ho hr
  obtain ⟨⟨a,b⟩,hm,rfl⟩ := Finset.mem_image.mp hr
  have ha : a=z := Finset.mem_singleton.mp (Finset.mem_product.mp hm).1
  subst a
  have h := (Finset.mem_filter.mp ho).2.2
  by_cases h1:z≤b
  · exact h.1 (by simpa [pairKey,min_eq_left h1] using hz)
  · exact h.2 (by simpa [pairKey,max_eq_left (le_of_not_ge h1)] using hz)
theorem leaf_cost_decomposition {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (z x : V) (c : Nat)
    (r K : ℝ) (hr : 1≤r) (hK : 1≤K) (hz : z∈W) :
    leafCost (leafInput G z x c r K hr hK) T W z=outsideCost G T W+
      ∑ u∈(Finset.univ\W),pairCost (leafInput G z x c r K hr hK) T (z,u) := by
  classical
  let H := leafInput G z x c r K hr hK
  unfold leafCost outsideCost
  rw [retained_internal_decompose W hz,Finset.sum_union (retained_internal_disjoint W hz)]
  congr 1
  · apply Finset.sum_congr rfl
    intro uv hu
    have h := (Finset.mem_filter.mp hu).2.2
    have h1 : uv.1≠z := fun he=>h.1 (he.symm ▸ hz)
    have h2 : uv.2≠z := fun he=>h.2 (he.symm ▸ hz)
    simp [pairCost,leafInput,specialPair,leafIncident,h1,h2]
  · have hD : Disjoint ({z}:Finset V) (Finset.univ\W) := by simp [hz]
    rw [rect_sum_symmetric _ _ hD (fun u w=>pairCost H T (u,w)) (pairCost_symm H T),Finset.sum_singleton]
omit [Fintype V] in
theorem leaf_pair_formula {P : Type*} (G : Input V) (T : Target V P) (z x u : V) (c : Nat)
    (r K : ℝ) (hr : 1≤r) (hK : 1≤K) (hu : u≠z) :
    pairCost (leafInput G z x c r K hr hK) T (z,u)=
      if u=x then (if c=targetLabel T z u then 0 else r)
      else (if targetLabel T z u=0 then 0 else K) := by
  classical
  by_cases h:u=x
  · subst u
    simp [pairCost,leafInput,specialPair]
  · have hs : ¬specialPair z x z u := by simp [specialPair,hu,h]
    simp [pairCost,leafInput,hs,leafIncident,h,eq_comm]
theorem feasible_leaf_no_extra {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (z x : V) (c : Nat)
    (r K B : ℝ) (hr : 1≤r) (hK : 1≤K) (hz : z∈W) (hB : B<K)
    (hf : leafCost (leafInput G z x c r K hr hK) T W z≤B) :
    ∀ y,y∉W→y≠x→T.part z≠T.part y := by
  classical
  let H := leafInput G z x c r K hr hK
  intro y hy hyx hsame
  have hyz : y≠z := fun h=>hy (h.symm ▸ hz)
  have hc : pairCost H T (z,y)=K := by
    rw [show H=leafInput G z x c r K hr hK from rfl,leaf_pair_formula G T z x y c r K hr hK hyz,if_neg hyx,same_part_label T hsame,if_neg (Nat.ne_of_gt (T.positive _))]
  have hle := Finset.single_le_sum (s:=Finset.univ\W) (f:=fun u=>pairCost H T (z,u))
    (fun u _=>pairCost_nonneg H T (z,u)) (Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,hy⟩)
  have ho : 0≤outsideCost G T W := Finset.sum_nonneg (fun uv _=>pairCost_nonneg G T uv)
  rw [leaf_cost_decomposition G T W z x c r K hr hK hz] at hf
  change pairCost H T (z,y)≤_ at hle
  rw [hc] at hle
  change outsideCost G T W+(∑ u∈Finset.univ\W,pairCost H T (z,u))≤B at hf
  linarith
open Classical in
theorem feasible_leaf_lower {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (z x : V) (c : Nat)
    (r K B : ℝ) (hr : 1≤r) (hK : 1≤K) (hz : z∈W) (hx : x∉W) (hc : 0<c) (hB : B<K)
    (hf : leafCost (leafInput G z x c r K hr hK) T W z≤B) :
    outsideCost G T W+(if outsideSingleton T W x then 0 else r)≤leafCost (leafInput G z x c r K hr hK) T W z := by
  classical
  let H := leafInput G z x c r K hr hK
  rw [leaf_cost_decomposition G T W z x c r K hr hK hz]
  apply add_le_add_right
  by_cases hS:outsideSingleton T W x
  · rw [if_pos hS]
    exact Finset.sum_nonneg (fun u _=>pairCost_nonneg H T (z,u))
  · rw [if_neg hS]
    have hn : T.part z≠T.part x := by
      intro he
      apply hS
      intro y hy hyx he'
      exact feasible_leaf_no_extra G T W z x c r K B hr hK hz hB hf y hy hyx (he.trans he'.symm)
    have hxz : x≠z := fun he=>hx (he.symm ▸ hz)
    have he : pairCost H T (z,x)=r := by
      rw [show H=leafInput G z x c r K hr hK from rfl,leaf_pair_formula G T z x x c r K hr hK hxz,if_pos rfl,diff_part_label T hn,if_neg (Nat.ne_of_gt hc)]
    calc
      r=pairCost H T (z,x) := he.symm
      _≤_ := Finset.single_le_sum (fun u _=>pairCost_nonneg H T (z,u))
        (Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,hx⟩)
theorem leaf_isolated_cost {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (z x : V) (c : Nat)
    (r K : ℝ) (hr : 1≤r) (hK : 1≤K) (hz : z∈W) (hx : x∉W) (hc : 0<c) :
    leafCost (leafInput G z x c r K hr hK) (isolate T W c hc) W z=outsideCost G T W+r := by
  classical
  rw [leaf_cost_decomposition G (isolate T W c hc) W z x c r K hr hK hz,isolate_outside_cost]
  congr 1
  have he : ∀ u∈(Finset.univ\W),pairCost (leafInput G z x c r K hr hK) (isolate T W c hc) (z,u)=if u=x then r else 0 := by
    intro u hu
    have huW := (Finset.mem_sdiff.mp hu).2
    have hne : u≠z := fun he=>huW (he.symm ▸ hz)
    have hlabel : targetLabel (isolate T W c hc) z u=0 := by
      rw [isolate_touch T W c hc (u:=z) (v:=u) (Or.inl hz),if_neg (fun h=>huW h.2)]
    rw [leaf_pair_formula G (isolate T W c hc) z x u c r K hr hK hne,hlabel]
    simp [Nat.ne_of_gt hc]
  rw [Finset.sum_congr rfl he]
  simp [hx]
theorem leaf_attached_cost {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (z x : V) (c : Nat)
    (r K : ℝ) (hr : 1≤r) (hK : 1≤K) (hz : z∈W) (hx : x∉W) (hc : 0<c)
    (hS : outsideSingleton T W x) :
    leafCost (leafInput G z x c r K hr hK) (isolate T (insert x W) c hc) W z=outsideCost G T W := by
  classical
  rw [leaf_cost_decomposition G (isolate T (insert x W) c hc) W z x c r K hr hK hz,attach_outside_cost G T W x c hc hx hS]
  have he : ∀ u∈(Finset.univ\W),pairCost (leafInput G z x c r K hr hK) (isolate T (insert x W) c hc) (z,u)=0 := by
    intro u hu
    have huW := (Finset.mem_sdiff.mp hu).2
    have hne : u≠z := fun he=>huW (he.symm ▸ hz)
    have hzI : z∈insert x W := Finset.mem_insert_of_mem hz
    rw [leaf_pair_formula G (isolate T (insert x W) c hc) z x u c r K hr hK hne,
      isolate_touch T (insert x W) c hc (u:=z) (v:=u) (Or.inl hzI)]
    by_cases h:u=x <;> simp [h,hzI,huW]
  rw [Finset.sum_congr rfl he]
  simp
omit [Fintype V] [LinearOrder V] in
theorem integral_beneficial_gain (G : Input V) (W : Finset V) (x : V) (c : Nat)
    (hi : ∀ u v,∃ n:Nat,G.weight u v=n) (hb : joinCost G W x c<sepCost G W x) :
    1≤sepCost G W x-joinCost G W x c := by
  obtain ⟨n,hn⟩ : ∃ n:Nat,sepCost G W x=n := sum_nat_values _ _ (fun u _=>by
    split
    · exact ⟨0,by simp⟩
    · exact hi x u)
  obtain ⟨m,hm⟩ : ∃ m:Nat,joinCost G W x c=m := sum_nat_values _ _ (fun u _=>by
    split
    · exact ⟨0,by simp⟩
    · exact hi x u)
  rw [hn,hm] at hb ⊢
  have h : m<n := by exact_mod_cast hb
  have h' : (m:ℝ)+1≤n := by exact_mod_cast (show m+1≤n by omega)
  linarith
theorem weighted_leaf_budget {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (z x : V) (c : Nat)
    (hp : PureNeighborhood G z W c)
    (hred : 2*deficiency G W c+cutDeletion G W≤(W.card:ℝ)-1)
    (hx : x∉W) (hb : joinCost G W x c<sepCost G W x)
    (hi : ∀ u v,∃ n:Nat,G.weight u v=n)
    (k K : ℝ) (hK : 1≤K)
    (hforbid : k-(deficiency G W c+cutDeletion G W-(sepCost G W x-joinCost G W x c))<K) :
    let r := sepCost G W x-joinCost G W x c
    let h := deficiency G W c+cutDeletion G W-r
    let H := leafInput G z x c r K (integral_beneficial_gain G W x c hi hb) hK
    (totalCost G T≤k→
      (leafCost H (isolate T W c hp.2.2.1) W z≤k-h ∨
       leafCost H (isolate T (insert x W) c hp.2.2.1) W z≤k-h)) ∧
    (leafCost H T W z≤k-h→
      (totalCost G (isolate T W c hp.2.2.1)≤k ∨
       totalCost G (isolate T (insert x W) c hp.2.2.1)≤k)) := by
  classical
  dsimp only
  let r := sepCost G W x-joinCost G W x c
  let h := deficiency G W c+cutDeletion G W-r
  have hr : 1≤r := integral_beneficial_gain G W x c hi hb
  let H := leafInput G z x c r K hr hK
  have hobj := beneficial_leaf_objective G T z x W c hp hred hx hb
  have hc := hp.2.2.1
  have hz := hp.1
  have hleaf0 := leaf_isolated_cost G T W z x c r K hr hK hz hx hc
  have hIso : totalCost G (isolate T W c hc)=outsideCost G T W+deficiency G W c+cutDeletion G W := by
    rw [total_cost_split G _ W,isolate_outside_cost,isolate_cost_formula]; ring
  change (totalCost G T≤k→
      (leafCost H (isolate T W c hc) W z≤k-h ∨ leafCost H (isolate T (insert x W) c hc) W z≤k-h)) ∧
    (leafCost H T W z≤k-h→
      (totalCost G (isolate T W c hc)≤k ∨ totalCost G (isolate T (insert x W) c hc)≤k))
  constructor
  · intro hk
    have hobjle := hobj.1.trans hk
    rw [leafObjective] at hobjle
    by_cases hS:outsideSingleton T W x
    · right
      have hleaf := leaf_attached_cost G T W z x c r K hr hK hz hx hc hS
      change leafCost H (isolate T (insert x W) c hc) W z=outsideCost G T W at hleaf
      rw [hleaf]
      rw [if_pos hS] at hobjle
      dsimp [h,r]
      linarith
    · left
      change leafCost H (isolate T W c hc) W z=outsideCost G T W+r at hleaf0
      rw [hleaf0]
      rw [if_neg hS] at hobjle
      dsimp [h,r]
      linarith
  · intro hf
    have hl := feasible_leaf_lower G T W z x c r K (k-h) hr hK hz hx hc hforbid hf
    change outsideCost G T W+(if outsideSingleton T W x then 0 else r)≤leafCost H T W z at hl
    by_cases hS:outsideSingleton T W x
    · right
      rw [if_pos hS] at hl
      rw [attach_total_formula G T W x c hc hx hS]
      dsimp [h,r] at hf
      linarith
    · left
      rw [if_neg hS] at hl
      rw [hIso]
      dsimp [h,r] at hf hl
      linarith
theorem leaf_strict_decrease (W : Finset V) {z : V} (hz : z∈W) (hW : 2≤W.card) :
    (retained W z).card<Fintype.card V := by
  rw [retained_card W hz]
  have hc : W.card≤Fintype.card V := by simpa using Finset.card_le_card (Finset.subset_univ W)
  omega
end CCC

#print axioms CCC.special_symm
#print axioms CCC.incident_symm
#print axioms CCC.retained_card
#print axioms CCC.retained_internal_decompose
#print axioms CCC.retained_internal_disjoint
#print axioms CCC.leaf_cost_decomposition
#print axioms CCC.leaf_pair_formula
#print axioms CCC.feasible_leaf_no_extra
#print axioms CCC.feasible_leaf_lower
#print axioms CCC.leaf_isolated_cost
#print axioms CCC.leaf_attached_cost
#print axioms CCC.integral_beneficial_gain
#print axioms CCC.weighted_leaf_budget
#print axioms CCC.leaf_strict_decrease
