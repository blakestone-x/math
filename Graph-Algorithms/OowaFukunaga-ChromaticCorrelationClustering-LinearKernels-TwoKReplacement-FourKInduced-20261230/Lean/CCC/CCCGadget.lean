import CCCTwo
namespace CCC
set_option maxHeartbeats 0
variable {V : Type*} [Fintype V] [LinearOrder V]
def gadgetIncident (R : Finset V) (u w : V) : Prop := u∈R∨w∈R
def gadgetPositive (R : Finset V) (x u w : V) : Prop :=
  (u∈R ∧ (w∈R∨w=x)) ∨ (w∈R ∧ u=x)
open Classical in
noncomputable def gadgetInput (G : Input V) (R : Finset V) (x : V) (c : Nat) : Input V where
  phi u w := if gadgetPositive R x u w then c else if gadgetIncident R u w then 0 else G.phi u w
  weight u w := if gadgetIncident R u w then 1 else G.weight u w
  phi_symm := by
    intro u w
    have h1 : gadgetPositive R x u w↔gadgetPositive R x w u := by unfold gadgetPositive;tauto
    have h2 : gadgetIncident R u w↔gadgetIncident R w u := by unfold gadgetIncident;tauto
    rw [h1,h2,G.phi_symm u w]
  weight_symm := by
    intro u w
    rw [show gadgetIncident R u w↔gadgetIncident R w u by unfold gadgetIncident;tauto,G.weight_symm u w]
  weight_ge := by intro u w; split; exact le_rfl; exact G.weight_ge _ _
def gadgetRetained (W R : Finset V) : Finset V := R∪(Finset.univ\W)
noncomputable def gadgetCost {P : Type*} (G : Input V) (T : Target V P) (W R : Finset V) : ℝ :=
  ∑ uv∈internalPairs (gadgetRetained W R),pairCost G T uv
theorem gadget_retained_card {W R : Finset V} (hRW : R⊆W) :
    (gadgetRetained W R).card=R.card+(Fintype.card V-W.card) := by
  unfold gadgetRetained
  have hD : Disjoint R (Finset.univ\W) := Finset.disjoint_left.mpr (fun u hu hv=>(Finset.mem_sdiff.mp hv).2 (hRW hu))
  rw [Finset.card_union_of_disjoint hD,Finset.card_sdiff_of_subset (Finset.subset_univ _)]
  simp
theorem gadget_retained_strict {W R : Finset V} (hRW : R⊆W) (hlt : R.card<W.card) :
    (gadgetRetained W R).card<Fintype.card V := by
  rw [gadget_retained_card hRW]
  have hW : W.card≤Fintype.card V := by simpa using Finset.card_le_card (Finset.subset_univ W)
  omega
theorem gadget_pairs {W R : Finset V} (hRW : R⊆W) :
    internalPairs (gadgetRetained W R)=
      (outsidePairs W∪internalPairs R)∪rect R (Finset.univ\W) := by
  classical
  ext uv
  constructor
  · intro hu
    obtain ⟨_,ho,hm⟩ := Finset.mem_filter.mp hu
    have h1 : uv.1∈R ∨ uv.1∉W := by simpa [gadgetRetained] using hm.1
    have h2 : uv.2∈R ∨ uv.2∉W := by simpa [gadgetRetained] using hm.2
    rcases h1 with h1|h1 <;> rcases h2 with h2|h2
    · exact Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _,ho,h1,h2⟩))
    · exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨(uv.1,uv.2),Finset.mem_product.mpr ⟨h1,by simp [h2]⟩,by simp [pairKey,min_eq_left ho.le,max_eq_right ho.le]⟩)
    · exact Finset.mem_union_right _ (Finset.mem_image.mpr ⟨(uv.2,uv.1),Finset.mem_product.mpr ⟨h2,by simp [h1]⟩,by simp [pairKey,min_eq_right ho.le,max_eq_left ho.le]⟩)
    · exact Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _,ho,h1,h2⟩))
  · intro hu
    rcases Finset.mem_union.mp hu with hu|hu
    · rcases Finset.mem_union.mp hu with hu|hu
      · obtain ⟨_,ho,h1,h2⟩ := Finset.mem_filter.mp hu
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,ho,by simp [gadgetRetained,h1],by simp [gadgetRetained,h2]⟩
      · obtain ⟨_,ho,h1,h2⟩ := Finset.mem_filter.mp hu
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,ho,by simp [gadgetRetained,h1],by simp [gadgetRetained,h2]⟩
    · obtain ⟨⟨a,b⟩,hm,rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨ha,hb⟩ := Finset.mem_product.mp hm
      have hbn := (Finset.mem_sdiff.mp hb).2
      have hne : a≠b := fun he=>hbn (he ▸ hRW ha)
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,pairKey_order hne,?_⟩
      by_cases h:a≤b
      · simp [pairKey,min_eq_left h,max_eq_right h,gadgetRetained,ha,hbn]
      · simp [pairKey,min_eq_right (le_of_not_ge h),max_eq_left (le_of_not_ge h),gadgetRetained,ha,hbn]
theorem gadget_pairs_disjoint {W R : Finset V} (hRW : R⊆W) :
    Disjoint (outsidePairs W) (internalPairs R) ∧
      Disjoint (outsidePairs W∪internalPairs R) (rect R (Finset.univ\W)) := by
  classical
  refine ⟨?_,?_⟩
  · apply Finset.disjoint_left.mpr
    intro uv hu hv
    exact (Finset.mem_filter.mp hu).2.2.1 (hRW (Finset.mem_filter.mp hv).2.2.1)
  · apply Finset.disjoint_left.mpr
    intro uv hu hr
    obtain ⟨⟨a,b⟩,hm,rfl⟩ := Finset.mem_image.mp hr
    obtain ⟨ha,hb⟩ := Finset.mem_product.mp hm
    have hbn := (Finset.mem_sdiff.mp hb).2
    rcases Finset.mem_union.mp hu with hu|hu
    · have h := (Finset.mem_filter.mp hu).2.2
      by_cases hle:a≤b
      · exact h.1 (by simpa [pairKey,min_eq_left hle] using hRW ha)
      · exact h.2 (by simpa [pairKey,max_eq_left (le_of_not_ge hle)] using hRW ha)
    · have h := (Finset.mem_filter.mp hu).2.2
      by_cases hle:a≤b
      · exact hbn (hRW (by simpa [pairKey,max_eq_right hle] using h.2))
      · exact hbn (hRW (by simpa [pairKey,min_eq_right (le_of_not_ge hle)] using h.1))
theorem gadget_cost_decompose {P : Type*} (G : Input V) (T : Target V P) (W R : Finset V) (x : V) (c : Nat)
    (hRW : R⊆W) :
    gadgetCost (gadgetInput G R x c) T W R=outsideCost G T W+
      (∑ uv∈internalPairs R,pairCost (gadgetInput G R x c) T uv)+
      ∑ u∈R,∑ y∈(Finset.univ\W),pairCost (gadgetInput G R x c) T (u,y) := by
  classical
  let H := gadgetInput G R x c
  unfold gadgetCost outsideCost
  rw [gadget_pairs hRW,Finset.sum_union (gadget_pairs_disjoint hRW).2,Finset.sum_union (gadget_pairs_disjoint hRW).1]
  congr 1
  · congr 1
    apply Finset.sum_congr rfl
    intro uv hu
    have hh := (Finset.mem_filter.mp hu).2.2
    have h1 : uv.1∉R := fun he=>hh.1 (hRW he)
    have h2 : uv.2∉R := fun he=>hh.2 (hRW he)
    simp [pairCost,gadgetInput,gadgetPositive,gadgetIncident,h1,h2]
  · have hD : Disjoint R (Finset.univ\W) := Finset.disjoint_left.mpr (fun u hu hv=>(Finset.mem_sdiff.mp hv).2 (hRW hu))
    exact rect_sum_symmetric _ _ hD (fun u y=>pairCost H T (u,y)) (pairCost_symm H T)
omit [Fintype V] in
theorem gadget_cross_pair {P : Type*} (G : Input V) (T : Target V P) (R : Finset V) (x u y : V) (c : Nat)
    (hu : u∈R) (hy : y∉R) :
    pairCost (gadgetInput G R x c) T (u,y)=if (if y=x then c else 0)=targetLabel T u y then 0 else 1 := by
  classical
  simp [pairCost,gadgetInput,gadgetPositive,gadgetIncident,hu,hy]
omit [Fintype V] in
theorem gadget_internal_pair {P : Type*} (G : Input V) (T : Target V P) (R : Finset V) (x u y : V) (c : Nat)
    (hu : u∈R) (hy : y∈R) :
    pairCost (gadgetInput G R x c) T (u,y)=if c=targetLabel T u y then 0 else 1 := by
  classical
  simp [pairCost,gadgetInput,gadgetPositive,gadgetIncident,hu,hy]
open Classical in
theorem gadget_lower {P : Type*} (G : Input V) (T : Target V P) (W R : Finset V) (x : V) (c : Nat)
    (hRW : R⊆W) (hx : x∉W) (hc : 0<c) :
    outsideCost G T W+(if outsideSingleton T W x then 0 else (R.card:ℝ))≤
      gadgetCost (gadgetInput G R x c) T W R := by
  classical
  rw [gadget_cost_decompose G T W R x c hRW]
  let H := gadgetInput G R x c
  have hI : 0≤∑ uv∈internalPairs R,pairCost H T uv := Finset.sum_nonneg (fun uv _=>pairCost_nonneg H T uv)
  by_cases hS:outsideSingleton T W x
  · rw [if_pos hS]
    have hC : 0≤∑ u∈R,∑ y∈Finset.univ\W,pairCost H T (u,y) :=
      Finset.sum_nonneg (fun u _=>Finset.sum_nonneg (fun y _=>pairCost_nonneg H T (u,y)))
    change outsideCost G T W+0≤outsideCost G T W+_+_
    linarith
  · rw [if_neg hS]
    unfold outsideSingleton at hS
    push Not at hS
    obtain ⟨y,hy,hyx,he⟩ := hS
    have hxR : x∉R := fun h=>hx (hRW h)
    have hyR : y∉R := fun h=>hy (hRW h)
    have hsub : ({x,y}:Finset V)⊆Finset.univ\W := by intro v hv; simp at hv; rcases hv with rfl|rfl <;> simp_all
    have hrow (u : V) (hu : u∈R) : 1≤∑ v∈Finset.univ\W,pairCost H T (u,v) := by
      have hsum := Finset.sum_le_sum_of_subset_of_nonneg hsub (f:=fun v=>pairCost H T (u,v)) (fun v _ _=>pairCost_nonneg H T (u,v))
      rw [Finset.sum_insert (by simp [Ne.symm hyx]),Finset.sum_singleton] at hsum
      have hEq : targetLabel T u x=targetLabel T u y := by simp [targetLabel,he]
      have h1 := gadget_cross_pair G T R x u x c hu hxR
      have h2 := gadget_cross_pair G T R x u y c hu hyR
      rw [if_pos rfl] at h1
      rw [if_neg hyx] at h2
      change pairCost H T (u,x)=_ at h1
      change pairCost H T (u,y)=_ at h2
      rw [h1,h2] at hsum
      rw [hEq] at hsum
      by_cases h:c=targetLabel T u y
      · rw [if_pos h,←h,if_neg (Ne.symm (Nat.ne_of_gt hc))] at hsum
        linarith
      · rw [if_neg h] at hsum
        split at hsum <;> linarith
    have hC : (R.card:ℝ)≤∑ u∈R,∑ v∈Finset.univ\W,pairCost H T (u,v) := by
      simpa using Finset.sum_le_sum (f:=fun _=>(1:ℝ)) hrow
    change outsideCost G T W+(R.card:ℝ)≤outsideCost G T W+_+_
    linarith
theorem gadget_isolated_cost {P : Type*} (G : Input V) (T : Target V P) (W R : Finset V) (x : V) (c : Nat)
    (hRW : R⊆W) (hx : x∉W) (hc : 0<c) :
    gadgetCost (gadgetInput G R x c) (isolate T W c hc) W R=outsideCost G T W+R.card := by
  classical
  rw [gadget_cost_decompose G (isolate T W c hc) W R x c hRW,isolate_outside_cost]
  let H := gadgetInput G R x c
  have hI : ∑ uv∈internalPairs R,pairCost H (isolate T W c hc) uv=0 := by
    apply Finset.sum_eq_zero
    intro uv hu
    have h := (Finset.mem_filter.mp hu).2.2
    have h1 := gadget_internal_pair G (isolate T W c hc) R x uv.1 uv.2 c h.1 h.2
    have h2 := isolate_touch T W c hc (u:=uv.1) (v:=uv.2) (Or.inl (hRW h.1))
    change pairCost H (isolate T W c hc) uv=_ at h1
    have hl : targetLabel (isolate T W c hc) uv.1 uv.2=c := h2.trans (if_pos ⟨hRW h.1,hRW h.2⟩)
    rw [h1,hl,if_pos rfl]
  have hC (u : V) (hu : u∈R) : ∑ y∈Finset.univ\W,pairCost H (isolate T W c hc) (u,y)=1 := by
    have hrow : ∀ y∈Finset.univ\W,pairCost H (isolate T W c hc) (u,y)=if y=x then 1 else 0 := by
      intro y hy
      have hyW := (Finset.mem_sdiff.mp hy).2
      have h1 := gadget_cross_pair G (isolate T W c hc) R x u y c hu (fun h=>hyW (hRW h))
      have h2 : targetLabel (isolate T W c hc) u y=0 := by
        rw [isolate_touch T W c hc (u:=u) (v:=y) (Or.inl (hRW hu)),if_neg (fun h=>hyW h.2)]
      change pairCost H (isolate T W c hc) (u,y)=_ at h1
      rw [h1,h2]
      by_cases h:y=x <;> simp [h,Nat.ne_of_gt hc]
    rw [Finset.sum_congr rfl hrow]
    simp [hx]
  change outsideCost G T W+ (∑ uv∈internalPairs R,pairCost H (isolate T W c hc) uv)+
      (∑ u∈R,∑ y∈Finset.univ\W,pairCost H (isolate T W c hc) (u,y))=_
  rw [hI,Finset.sum_congr rfl hC]
  simp
theorem gadget_attached_cost {P : Type*} (G : Input V) (T : Target V P) (W R : Finset V) (x : V) (c : Nat)
    (hRW : R⊆W) (hx : x∉W) (hc : 0<c) (hS : outsideSingleton T W x) :
    gadgetCost (gadgetInput G R x c) (isolate T (insert x W) c hc) W R=outsideCost G T W := by
  classical
  rw [gadget_cost_decompose G (isolate T (insert x W) c hc) W R x c hRW,attach_outside_cost G T W x c hc hx hS]
  let H := gadgetInput G R x c
  let U := isolate T (insert x W) c hc
  have hI : ∑ uv∈internalPairs R,pairCost H U uv=0 := by
    apply Finset.sum_eq_zero
    intro uv hu
    have h := (Finset.mem_filter.mp hu).2.2
    have hu1 : uv.1∈insert x W := Finset.mem_insert_of_mem (hRW h.1)
    have hu2 : uv.2∈insert x W := Finset.mem_insert_of_mem (hRW h.2)
    have h1 := gadget_internal_pair G U R x uv.1 uv.2 c h.1 h.2
    have h2 : targetLabel U uv.1 uv.2=c := by
      exact (isolate_touch T _ c hc (Or.inl hu1)).trans (if_pos ⟨hu1,hu2⟩)
    change pairCost H U uv=_ at h1
    rw [h1,h2,if_pos rfl]
  have hC : ∑ u∈R,∑ y∈Finset.univ\W,pairCost H U (u,y)=0 := by
    apply Finset.sum_eq_zero
    intro u hu
    apply Finset.sum_eq_zero
    intro y hy
    have huI : u∈insert x W := Finset.mem_insert_of_mem (hRW hu)
    have hyW := (Finset.mem_sdiff.mp hy).2
    have h1 := gadget_cross_pair G U R x u y c hu (fun h=>hyW (hRW h))
    have h2 : targetLabel U u y=if y=x then c else 0 := by
      change targetLabel (isolate T (insert x W) c hc) u y=_
      rw [isolate_touch T _ c hc (Or.inl huI)]
      simp [huI,hyW]
    change pairCost H U (u,y)=_ at h1
    rw [h1,h2,if_pos rfl]
  change outsideCost G T W+(∑ uv∈internalPairs R,pairCost H U uv)+(∑ u∈R,∑ y∈Finset.univ\W,pairCost H U (u,y))=_
  rw [hI,hC]
  ring
theorem gain_subset (G : Input V) (W : Finset V) (x : V) (c : Nat)
    (hi : ∀ u v,∃ n:Nat,G.weight u v=n) (hx : x∉W) (hγ : cutDeletion G W<W.card)
    (hb : joinCost G W x c<sepCost G W x) :
    ∃ R : Finset V,R⊆W ∧ 0<R.card ∧ R.card<W.card ∧
      (R.card:ℝ)=sepCost G W x-joinCost G W x c := by
  classical
  obtain ⟨n,hn⟩ : ∃ n:Nat,sepCost G W x=n := sum_nat_values _ _ (fun u _=>by
    split
    · exact ⟨0,by simp⟩
    · exact hi x u)
  obtain ⟨m,hm⟩ : ∃ m:Nat,joinCost G W x c=m := sum_nat_values _ _ (fun u _=>by
    split
    · exact ⟨0,by simp⟩
    · exact hi x u)
  have hmn : m<n := by rw [hm,hn] at hb; exact_mod_cast hb
  have hg := beneficial_gain_lt_card G W x c hx hγ
  rw [hn,hm,←Nat.cast_sub hmn.le] at hg
  have hg' : n-m<W.card := by exact_mod_cast hg
  obtain ⟨R,hRW,hRc⟩ := Finset.exists_subset_card_eq hg'.le
  refine ⟨R,hRW,by omega,by omega,?_⟩
  rw [hRc,hn,hm,Nat.cast_sub hmn.le]
omit [Fintype V] in
theorem gadget_preserves_unweighted (G : Input V) (R : Finset V) (x : V) (c : Nat)
    (h : ∀ u v,G.weight u v=1) : ∀ u v,(gadgetInput G R x c).weight u v=1 := by
  intro u v
  simp [gadgetInput,h]
theorem unweighted_gadget_budget {P : Type*} (G : Input V) (T : Target V P) (W R : Finset V) (z x : V) (c : Nat)
    (hp : PureNeighborhood G z W c)
    (hred : 2*deficiency G W c+cutDeletion G W≤(W.card:ℝ)-1)
    (hx : x∉W) (hb : joinCost G W x c<sepCost G W x)
    (hRW : R⊆W) (hRc : (R.card:ℝ)=sepCost G W x-joinCost G W x c) (k : ℝ) :
    let h := deficiency G W c+cutDeletion G W-(sepCost G W x-joinCost G W x c)
    let H := gadgetInput G R x c
    (totalCost G T≤k→
      (gadgetCost H (isolate T W c hp.2.2.1) W R≤k-h ∨
       gadgetCost H (isolate T (insert x W) c hp.2.2.1) W R≤k-h)) ∧
    (gadgetCost H T W R≤k-h→
      (totalCost G (isolate T W c hp.2.2.1)≤k ∨
       totalCost G (isolate T (insert x W) c hp.2.2.1)≤k)) := by
  classical
  dsimp only
  let r := sepCost G W x-joinCost G W x c
  let h := deficiency G W c+cutDeletion G W-r
  let H := gadgetInput G R x c
  have hobj := beneficial_leaf_objective G T z x W c hp hred hx hb
  have hc := hp.2.2.1
  have hleaf0 := gadget_isolated_cost G T W R x c hRW hx hc
  have hIso : totalCost G (isolate T W c hc)=outsideCost G T W+deficiency G W c+cutDeletion G W := by
    rw [total_cost_split G _ W,isolate_outside_cost,isolate_cost_formula]; ring
  change (totalCost G T≤k→
      (gadgetCost H (isolate T W c hc) W R≤k-h ∨ gadgetCost H (isolate T (insert x W) c hc) W R≤k-h)) ∧
    (gadgetCost H T W R≤k-h→
      (totalCost G (isolate T W c hc)≤k ∨ totalCost G (isolate T (insert x W) c hc)≤k))
  constructor
  · intro hk
    have hobjle := hobj.1.trans hk
    rw [leafObjective] at hobjle
    by_cases hS:outsideSingleton T W x
    · right
      have hleaf := gadget_attached_cost G T W R x c hRW hx hc hS
      change gadgetCost H (isolate T (insert x W) c hc) W R=outsideCost G T W at hleaf
      rw [hleaf]
      rw [if_pos hS] at hobjle
      dsimp [h,r]
      linarith
    · left
      change gadgetCost H (isolate T W c hc) W R=outsideCost G T W+R.card at hleaf0
      rw [hleaf0]
      rw [if_neg hS] at hobjle
      dsimp [h,r]
      linarith
  · intro hf
    have hl := gadget_lower G T W R x c hRW hx hc
    change outsideCost G T W+(if outsideSingleton T W x then 0 else (R.card:ℝ))≤gadgetCost H T W R at hl
    by_cases hS:outsideSingleton T W x
    · right
      rw [if_pos hS] at hl
      rw [attach_total_formula G T W x c hc hx hS]
      dsimp [h,r] at hf
      linarith
    · left
      rw [if_neg hS] at hl
      rw [hIso]
      dsimp [h,r] at hf
      linarith
theorem unweighted_gadget_exists {P : Type*} (G : Input V) (T : Target V P) (W : Finset V) (z x : V) (c : Nat)
    (hp : PureNeighborhood G z W c)
    (hred : 2*deficiency G W c+cutDeletion G W≤(W.card:ℝ)-1)
    (hx : x∉W) (hb : joinCost G W x c<sepCost G W x)
    (hunit : ∀ u v,G.weight u v=1) (k : ℝ) :
    ∃ R : Finset V,R⊆W ∧ 0<R.card ∧ (gadgetRetained W R).card<Fintype.card V ∧
      (∀ u v,(gadgetInput G R x c).weight u v=1) ∧
      (R.card:ℝ)=sepCost G W x-joinCost G W x c ∧
      let h := deficiency G W c+cutDeletion G W-(sepCost G W x-joinCost G W x c)
      let H := gadgetInput G R x c
      (totalCost G T≤k→
        (gadgetCost H (isolate T W c hp.2.2.1) W R≤k-h ∨
         gadgetCost H (isolate T (insert x W) c hp.2.2.1) W R≤k-h)) ∧
      (gadgetCost H T W R≤k-h→
        (totalCost G (isolate T W c hp.2.2.1)≤k ∨
         totalCost G (isolate T (insert x W) c hp.2.2.1)≤k)) := by
  have hδ : 0≤deficiency G W c := Finset.sum_nonneg (fun uv _=>by split <;> linarith [G.weight_ge uv.1 uv.2])
  have hγ : cutDeletion G W<W.card := by linarith
  obtain ⟨R,hRW,hR,hlt,he⟩ := gain_subset G W x c (fun u v=>⟨1,by simpa using hunit u v⟩) hx hγ hb
  exact ⟨R,hRW,hR,gadget_retained_strict hRW hlt,gadget_preserves_unweighted G R x c hunit,he,
    unweighted_gadget_budget G T W R z x c hp hred hx hb hRW he k⟩
end CCC

#print axioms CCC.gadget_retained_card
#print axioms CCC.gadget_retained_strict
#print axioms CCC.gadget_pairs
#print axioms CCC.gadget_pairs_disjoint
#print axioms CCC.gadget_cost_decompose
#print axioms CCC.gadget_cross_pair
#print axioms CCC.gadget_internal_pair
#print axioms CCC.gadget_lower
#print axioms CCC.gadget_isolated_cost
#print axioms CCC.gadget_attached_cost
#print axioms CCC.gain_subset
#print axioms CCC.gadget_preserves_unweighted
#print axioms CCC.unweighted_gadget_budget
#print axioms CCC.unweighted_gadget_exists
