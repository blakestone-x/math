import Mathlib.Tactic
namespace BISTOverlap
set_option linter.unusedSectionVars false
noncomputable section
open Classical
variable {G H : Type*} [Group G] [Group H] [Fintype G] [Fintype H]
def countOn (s : Finset G) (f : G→H) (z : H) : ℕ := (s.filter (fun x=>f x=z)).card
def count (f : G→H) (z : H) : ℕ := countOn Finset.univ f z
def good (f h : G→H) : Finset G := Finset.univ.filter (fun x=>f x=h x)
def bad (f h : G→H) : Finset G := Finset.univ.filter (fun x=>f x≠h x)
def overlap (f : G→H) (r : H) : ℕ := ∑ z : H,min (count f z) (count f (r⁻¹*z))
theorem sum_countOn (s : Finset G) (f : G→H) : ∑ z : H,countOn s f z=s.card := by
  symm
  exact Finset.card_eq_sum_card_fiberwise (fun _ _=>Finset.mem_univ _)
theorem sum_count_shift (s : Finset G) (f : G→H) (r : H) :
    (∑ z : H,countOn s f (r⁻¹*z))=s.card := by
  calc
    _ = ∑ z : H,countOn s f z := Equiv.sum_comp (Equiv.mulLeft r⁻¹) (countOn s f)
    _ = _ := sum_countOn s f
theorem good_bad_card (f h : G→H) : (good f h).card+(bad f h).card=Fintype.card G := by
  exact Finset.card_filter_add_card_filter_not (fun x=>f x=h x)
theorem count_split (f h k : G→H) (z : H) :
    count k z=countOn (good f h) k z+countOn (bad f h) k z := by
  unfold count countOn good bad
  have hh := Finset.card_filter_add_card_filter_not (s:=Finset.univ.filter (fun x : G=>k x=z)) (fun x=>f x=h x)
  rw [Finset.filter_filter,Finset.filter_filter] at hh
  rw [Finset.filter_filter,Finset.filter_filter]
  simpa [and_comm] using hh.symm
theorem good_counts (f h : G→H) (z : H) :
    countOn (good f h) f z=countOn (good f h) h z := by
  unfold countOn good
  congr 1
  ext x
  simp only [Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · rintro ⟨h1,h2⟩; exact ⟨h1,h1.symm.trans h2⟩
  · rintro ⟨h1,h2⟩; exact ⟨h1,h1.trans h2⟩
theorem hom_count_translation (h : G→*H) (r : H) (hr : r∈h.range) (z : H) :
    count h z=count h (r⁻¹*z) := by
  obtain ⟨a,ha⟩ := MonoidHom.mem_range.mp hr
  unfold count countOn
  apply Finset.card_bij (fun x _=>a⁻¹*x)
  · intro x hx
    simp only [Finset.mem_filter,Finset.mem_univ,true_and] at hx ⊢
    rw [map_mul,map_inv,ha,hx]
  · intro x hx y hy he
    exact mul_left_cancel he
  · intro y hy
    simp only [Finset.mem_filter,Finset.mem_univ,true_and] at hy
    refine ⟨a*y,?_,by group⟩
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,map_mul,ha,hy]
    group
theorem count_zero_outside (h : G→*H) (z : H) (hz : z∉h.range) : count h z=0 := by
  unfold count countOn
  apply Finset.card_eq_zero.mpr
  apply Finset.filter_eq_empty_iff.mpr
  intro x _ he
  exact hz (MonoidHom.mem_range.mpr ⟨x,he⟩)
theorem disjoint_coset_count (h : G→*H) (r : H) (hr : r∉h.range) (z : H) :
    count h z=0 ∨ count h (r⁻¹*z)=0 := by
  by_cases hz : z∈h.range
  · right
    apply count_zero_outside
    intro hw
    have he : z*(r⁻¹*z)⁻¹=r := by group
    exact hr (he ▸ h.range.mul_mem hz (h.range.inv_mem hw))
  · exact Or.inl (count_zero_outside h z hz)
theorem overlap_lower (f : G→H) (h : G→*H) (r : H) (hr : r∈h.range) :
    Fintype.card G ≤ overlap f r+2*(bad f h).card := by
  have hpoint (z : H) :
      count h z≤min (count f z) (count f (r⁻¹*z))+
        countOn (bad f h) h z+countOn (bad f h) h (r⁻¹*z) := by
    have h1 := count_split f h f z
    have h2 := count_split f h h z
    have h3 := count_split f h f (r⁻¹*z)
    have h4 := count_split f h h (r⁻¹*z)
    have he1 := good_counts f h z
    have he2 := good_counts f h (r⁻¹*z)
    have h5 := hom_count_translation h r hr z
    omega
  have hs := Finset.sum_le_sum (fun z _=>hpoint z : ∀ z∈(Finset.univ : Finset H), _)
  simp only [Finset.sum_add_distrib] at hs
  change (∑ z : H,countOn Finset.univ h z) ≤ overlap f r+
    (∑ z : H,countOn (bad f h) h z)+(∑ z : H,countOn (bad f h) h (r⁻¹*z)) at hs
  rw [sum_countOn,sum_countOn,sum_count_shift] at hs
  simpa [two_mul,add_assoc] using hs
theorem overlap_upper (f : G→H) (h : G→*H) (r : H) (hr : r∉h.range) :
    overlap f r≤2*(bad f h).card := by
  have hpoint (z : H) :
      min (count f z) (count f (r⁻¹*z))≤
        countOn (bad f h) f z+countOn (bad f h) f (r⁻¹*z) := by
    have h1 := count_split f h f z
    have h2 := count_split f h h z
    have h3 := count_split f h f (r⁻¹*z)
    have h4 := count_split f h h (r⁻¹*z)
    have he1 := good_counts f h z
    have he2 := good_counts f h (r⁻¹*z)
    rcases disjoint_coset_count h r hr z with hzero|hzero <;> omega
  have hs := Finset.sum_le_sum (fun z _=>hpoint z : ∀ z∈(Finset.univ : Finset H), _)
  rw [Finset.sum_add_distrib,sum_countOn,sum_count_shift] at hs
  simpa [overlap,two_mul] using hs
theorem overlap_threshold (f : G→H) (h : G→*H) (hb : 4*(bad f h).card < Fintype.card G)
    (r : H) : 2*overlap f r > Fintype.card G ↔ r∈h.range := by
  constructor
  · intro ho
    by_contra hr
    have := overlap_upper f h r hr
    omega
  · intro hr
    have := overlap_lower f h r hr
    omega
def retained (f : G→H) : Set H :=
  {r | (∃ x, f x=r) ∧ 2*overlap f r > Fintype.card G}

theorem retained_subgroup_le (f : G→H) (h : G→*H) (hb : 4*(bad f h).card < Fintype.card G) :
    Subgroup.closure (retained f) ≤ h.range := by
  apply (Subgroup.closure_le _).mpr
  intro r hr
  exact (overlap_threshold f h hb r).mp hr.2

theorem good_image_retained (f : G→H) (h : G→*H) (hb : 4*(bad f h).card < Fintype.card G)
    (x : G) (hx : f x=h x) : h x∈retained f := by
  refine ⟨⟨x,hx⟩,?_⟩
  exact (overlap_threshold f h hb (h x)).mpr (MonoidHom.mem_range.mpr ⟨x,rfl⟩)

theorem subgroup_more_than_half (J : Subgroup G) (hj : Fintype.card G < 2*Nat.card J) :
    J=⊤ := by
  by_contra hJ
  have hi := J.card_mul_index
  rw [Nat.card_eq_fintype_card (α:=G)] at hi
  have hp : 0 < Fintype.card G := Fintype.card_pos
  have hn0 : J.index≠0 := by
    intro h0
    rw [h0,mul_zero] at hi
    omega
  have hn1 : J.index≠1 := fun h1=>hJ (Subgroup.index_eq_one.mp h1)
  have h2 : 2≤J.index := by omega
  have hh : Nat.card J*2≤Nat.card J*J.index := Nat.mul_le_mul_left _ h2
  rw [hi,mul_comm] at hh
  omega

theorem retained_generates_range (f : G→H) (h : G→*H)
    (hb : 4*(bad f h).card < Fintype.card G) :
    Subgroup.closure (retained f)=h.range := by
  let K : Subgroup H := Subgroup.closure (retained f)
  let J : Subgroup G := K.comap h
  have hJ : ∀ x∈good f h,x∈J := by
    intro x hx
    have he : f x=h x := (Finset.mem_filter.mp hx).2
    exact Subgroup.subset_closure (good_image_retained f h hb x he)
  have hcard : (good f h).card≤Nat.card J := by
    rw [Nat.card_eq_fintype_card,← Fintype.card_coe (good f h)]
    exact Fintype.card_le_of_injective (fun x : good f h=> (⟨x.1,hJ x.1 x.2⟩:J))
      (fun x y he=>Subtype.ext (congrArg (fun z:J=>z.val) he))
  have hsum := good_bad_card f h
  have hhalf : Fintype.card G < 2*Nat.card J := by omega
  have ht : J=⊤ := subgroup_more_than_half J hhalf
  apply le_antisymm (retained_subgroup_le f h hb)
  intro y hy
  obtain ⟨x,rfl⟩ := MonoidHom.mem_range.mp hy
  change x∈J
  rw [ht]
  exact Subgroup.mem_top x

theorem robust_reconstruction (f : G→H) (h : G→*H)
    (hb : 4*(bad f h).card < Fintype.card G) :
    (∀ r,2*overlap f r > Fintype.card G ↔ r∈h.range) ∧
    Subgroup.closure (retained f)=h.range :=
  ⟨overlap_threshold f h hb,retained_generates_range f h hb⟩

def Stopping (Q : Finset (G×G)) (D : Finset G) : Prop :=
  ∀ a∈Q, (a.1∈D → a.2∈D ∨ a.1*a.2∈D) ∧
    (a.2∈D → a.1∈D ∨ a.1*a.2∈D) ∧
    (a.1*a.2∈D → a.1∈D ∨ a.2∈D)

def Consistent (Q : Finset (G×G)) (f : G→H) : Prop :=
  ∀ a∈Q, f (a.1*a.2)=f a.1*f a.2

theorem disagreement_stopping (Q : Finset (G×G)) (f : G→H) (h : G→*H)
    (hf : Consistent Q f) : Stopping Q (bad f h) := by
  intro a ha
  have hEq := hf a ha
  have hh := h.map_mul a.1 a.2
  simp only [bad,Finset.mem_filter,Finset.mem_univ,true_and]
  refine ⟨?_,?_,?_⟩
  · intro hx
    by_contra hn
    push Not at hn
    obtain ⟨hy,hxy⟩ := hn
    rw [hy,hxy,hh] at hEq
    exact hx (mul_right_cancel hEq.symm)
  · intro hy
    by_contra hn
    push Not at hn
    obtain ⟨hx,hxy⟩ := hn
    rw [hx,hxy,hh] at hEq
    exact hy (mul_left_cancel hEq.symm)
  · intro hxy
    by_contra hn
    push Not at hn
    obtain ⟨hx,hy⟩ := hn
    rw [hx,hy,← hh] at hEq
    exact hxy hEq

theorem stopping_union (Q : Finset (G×G)) (D E : Finset G)
    (hd : Stopping Q D) (he : Stopping Q E) : Stopping Q (D∪E) := by
  intro a ha
  obtain ⟨hd1,hd2,hd3⟩ := hd a ha
  obtain ⟨he1,he2,he3⟩ := he a ha
  simp only [Finset.mem_union]
  refine ⟨?_,?_,?_⟩
  · rintro (hx|hx)
    · exact (hd1 hx).elim (fun hy=>Or.inl (Or.inl hy)) (fun hz=>Or.inr (Or.inl hz))
    · exact (he1 hx).elim (fun hy=>Or.inl (Or.inr hy)) (fun hz=>Or.inr (Or.inr hz))
  · rintro (hy|hy)
    · exact (hd2 hy).elim (fun hx=>Or.inl (Or.inl hx)) (fun hz=>Or.inr (Or.inl hz))
    · exact (he2 hy).elim (fun hx=>Or.inl (Or.inr hx)) (fun hz=>Or.inr (Or.inr hz))
  · rintro (hz|hz)
    · exact (hd3 hz).elim (fun hx=>Or.inl (Or.inl hx)) (fun hy=>Or.inr (Or.inl hy))
    · exact (he3 hz).elim (fun hx=>Or.inl (Or.inr hx)) (fun hy=>Or.inr (Or.inr hy))

theorem stopping_empty (Q : Finset (G×G)) : Stopping Q ∅ := by
  intro a ha
  simp

theorem stopping_small_union (Q : Finset (G×G)) (k : ℕ) (hk : 0 < k)
    (hforbid : ∀ D, Stopping Q D → k≤D.card → D.card≤2*k → False)
    (A : Finset (Finset G)) (ha : ∀ D∈A,Stopping Q D ∧ D.card < k) :
    Stopping Q (A.biUnion id) ∧ (A.biUnion id).card < k := by
  classical
  induction A using Finset.induction_on with
  | empty => simpa [Finset.biUnion_empty] using (And.intro (stopping_empty Q) hk)
  | insert D A hD ih =>
    have hd := ha D (Finset.mem_insert_self _ _)
    have hA := ih (fun E hE=>ha E (Finset.mem_insert_of_mem hE))
    rw [Finset.biUnion_insert]
    change Stopping Q (D∪A.biUnion id) ∧ (D∪A.biUnion id).card < k
    have hstop := stopping_union Q D (A.biUnion id) hd.1 hA.1
    refine ⟨hstop,?_⟩
    by_contra hlarge
    have hc := Finset.card_union_le D (A.biUnion id)
    apply hforbid _ hstop <;> omega

def commonBad (Q : Finset (G×G)) (k : ℕ) : Finset G :=
  ((Finset.univ : Finset (Finset G)).filter (fun D=>Stopping Q D ∧ D.card < k)).biUnion id

theorem common_bad_small (Q : Finset (G×G)) (k : ℕ) (hk : 0 < k)
    (hforbid : ∀ D, Stopping Q D → k≤D.card → D.card≤2*k → False) :
    Stopping Q (commonBad Q k) ∧ (commonBad Q k).card < k := by
  apply stopping_small_union Q k hk hforbid
  intro D hD
  exact (Finset.mem_filter.mp hD).2

theorem disagreement_in_common_bad (Q : Finset (G×G)) (k : ℕ)
    (f : G→H) (h : G→*H) (hf : Consistent Q f) (hb : (bad f h).card < k) :
    bad f h ⊆ commonBad Q k := by
  intro x hx
  apply Finset.mem_biUnion.mpr
  exact ⟨bad f h,Finset.mem_filter.mpr ⟨Finset.mem_univ _,disagreement_stopping Q f h hf,hb⟩,hx⟩

theorem equalizer_card (h₁ h₂ : G→*H) :
    (good h₁ h₂).card=Nat.card (h₁.eqLocus h₂) := by
  rw [Nat.card_eq_fintype_card,← Fintype.card_coe (good h₁ h₂)]
  apply Fintype.card_congr
  refine ⟨fun x=>⟨x.1,(Finset.mem_filter.mp x.2).2⟩,
    fun x=>⟨x.1,Finset.mem_filter.mpr ⟨Finset.mem_univ _,x.2⟩⟩,?_ ,?_⟩
  · intro x; rfl
  · intro x; rfl

theorem distinct_hom_disagree_half (h₁ h₂ : G→*H) (hne : h₁≠h₂) :
    Fintype.card G≤2*(bad h₁ h₂).card := by
  have hnot : ¬ Fintype.card G < 2*(good h₁ h₂).card := by
    intro hh
    rw [equalizer_card] at hh
    have htop := subgroup_more_than_half (h₁.eqLocus h₂) hh
    apply hne
    ext x
    have hx : x∈h₁.eqLocus h₂ := by rw [htop]; exact Subgroup.mem_top _
    exact hx
  have hsum := good_bad_card h₁ h₂
  omega

theorem hamming_cluster_iff (f₁ f₂ : G→H) (h₁ h₂ : G→*H) (U : Finset G)
    (hu : 4*U.card < Fintype.card G)
    (hf₁ : ∀ x,x∉U→f₁ x=h₁ x) (hf₂ : ∀ x,x∉U→f₂ x=h₂ x) :
    4*(bad f₁ f₂).card < Fintype.card G ↔ h₁=h₂ := by
  constructor
  · intro hf
    by_contra hne
    have hh := distinct_hom_disagree_half h₁ h₂ hne
    have hsub : bad h₁ h₂ ⊆ U∪bad f₁ f₂ := by
      intro x hx
      have he : h₁ x≠h₂ x := (Finset.mem_filter.mp hx).2
      by_cases hu' : x∈U
      · exact Finset.mem_union.mpr (Or.inl hu')
      · apply Finset.mem_union.mpr; right
        apply Finset.mem_filter.mpr
        refine ⟨Finset.mem_univ _,?_⟩
        rw [hf₁ x hu',hf₂ x hu']
        exact he
    have hcard := Finset.card_le_card hsub
    have hu2 := Finset.card_union_le U (bad f₁ f₂)
    omega
  · intro hh
    have hsub : bad f₁ f₂ ⊆ U := by
      intro x hx
      by_contra hn
      have he : f₁ x≠f₂ x := (Finset.mem_filter.mp hx).2
      rw [hf₁ x hn,hf₂ x hn,hh] at he
      exact he rfl
    have hc := Finset.card_le_card hsub
    omega

def observed (f : G→H) : Finset H := Finset.univ.image f
def retainedRows (f : G→H) : Finset H :=
  (observed f).filter (fun r=>2*overlap f r > Fintype.card G)

theorem count_zero_not_observed (f : G→H) (z : H) (hz : z∉observed f) : count f z=0 := by
  unfold count countOn
  apply Finset.card_eq_zero.mpr
  apply Finset.filter_eq_empty_iff.mpr
  intro x hx he
  apply hz
  exact Finset.mem_image.mpr ⟨x,hx,he⟩

theorem overlap_on_observed (f : G→H) (r : H) :
    overlap f r=∑ z∈observed f,min (count f z) (count f (r⁻¹*z)) := by
  symm
  apply Finset.sum_subset (Finset.subset_univ _) 
  intro z hz hno
  rw [count_zero_not_observed f z hno,zero_min]

theorem retainedRows_eq (f : G→H) : (retainedRows f : Set H)=retained f := by
  ext r
  simp [retainedRows,observed,retained]

theorem deterministic_observed_recovery (f : G→H) (h : G→*H)
    (hb : 4*(bad f h).card < Fintype.card G) :
    Subgroup.closure (retainedRows f : Set H)=h.range := by
  rw [retainedRows_eq,retained_generates_range f h hb]

section Product
variable {I : Type*} [Fintype I] [DecidableEq I]
variable {T : I→Type*} [(i:I)→Group (T i)] [(i:I)→Fintype (T i)]

def combinedHom (h : (i:I)→G→*T i) : G→*((i:I)→T i) where
  toFun x i := h i x
  map_one' := by funext i; exact map_one (h i)
  map_mul' x y := by funext i; exact map_mul (h i) x y

theorem combined_kernel (h : (i:I)→G→*T i) :
    (combinedHom h).ker=⨅ i,(h i).ker := by
  ext x
  rw [MonoidHom.mem_ker,Subgroup.mem_iInf]
  constructor
  · intro hx i
    apply MonoidHom.mem_ker.mpr
    exact congrFun hx i
  · intro hx
    funext i
    exact MonoidHom.mem_ker.mp (hx i)

def combinedRows (f : (i:I)→G→T i) (x : G) (i:I) : T i := f i x

theorem combined_bad_subset (f : (i:I)→G→T i) (h : (i:I)→G→*T i)
    (U : Finset G) (hf : ∀ i x,x∉U→f i x=h i x) :
    bad (combinedRows f) (combinedHom h) ⊆ U := by
  intro x hx
  by_contra hn
  have he : combinedRows f x≠combinedHom h x := by simpa [bad] using hx
  apply he
  funext i
  exact hf i x hn

theorem combined_recovered_range (f : (i:I)→G→T i) (h : (i:I)→G→*T i)
    (U : Finset G) (hu : 4*U.card < Fintype.card G)
    (hf : ∀ i x,x∉U→f i x=h i x) :
    Subgroup.closure (retained (combinedRows f))=(combinedHom h).range := by
  apply retained_generates_range _ (combinedHom h)
  have hc := Finset.card_le_card (combined_bad_subset f h U hf)
  omega

noncomputable def combined_recovered_quotient (f : (i:I)→G→T i) (h : (i:I)→G→*T i)
    (U : Finset G) (hu : 4*U.card < Fintype.card G)
    (hf : ∀ i x,x∉U→f i x=h i x) :
    G ⧸ (combinedHom h).ker ≃* ↥(Subgroup.closure (retained (combinedRows f))) := by
  rw [combined_recovered_range f h U hu hf]
  exact QuotientGroup.quotientKerEquivRange (combinedHom h)

theorem simultaneous_common_exception (Q : Finset (G×G)) (k : ℕ) (hk : 0 < k)
    (hforbid : ∀ D, Stopping Q D → k≤D.card → D.card≤2*k → False)
    (f : (i:I)→G→T i) (h : (i:I)→G→*T i)
    (hf : ∀ i,Consistent Q (f i)) (hh : ∀ i,(bad (f i) (h i)).card < k) :
    Stopping Q (commonBad Q k) ∧ (commonBad Q k).card < k ∧
      ∀ i x,x∉commonBad Q k→f i x=h i x := by
  have hU := common_bad_small Q k hk hforbid
  refine ⟨hU.1,hU.2,?_⟩
  intro i x hx
  by_contra hne
  apply hx
  apply disagreement_in_common_bad Q k (f i) (h i) (hf i) (hh i)
  simpa [bad] using hne

theorem simultaneous_residual_recovered (Q : Finset (G×G)) (k : ℕ) (hk : 0 < k)
    (hforbid : ∀ D, Stopping Q D → k≤D.card → D.card≤2*k → False)
    (hsize : 4*k≤Fintype.card G)
    (f : (i:I)→G→T i) (h : (i:I)→G→*T i)
    (hf : ∀ i,Consistent Q (f i)) (hh : ∀ i,(bad (f i) (h i)).card < k) :
    Subgroup.closure (retainedRows (combinedRows f) : Set ((i:I)→T i))=(combinedHom h).range := by
  obtain ⟨_,hU,hgood⟩ := simultaneous_common_exception Q k hk hforbid f h hf hh
  rw [retainedRows_eq]
  apply combined_recovered_range f h (commonBad Q k) (by omega) hgood

end Product
end
end BISTOverlap

#print axioms BISTOverlap.sum_countOn
#print axioms BISTOverlap.sum_count_shift
#print axioms BISTOverlap.good_bad_card
#print axioms BISTOverlap.count_split
#print axioms BISTOverlap.good_counts
#print axioms BISTOverlap.hom_count_translation
#print axioms BISTOverlap.count_zero_outside
#print axioms BISTOverlap.disjoint_coset_count
#print axioms BISTOverlap.overlap_lower
#print axioms BISTOverlap.overlap_upper
#print axioms BISTOverlap.overlap_threshold
#print axioms BISTOverlap.retained_subgroup_le
#print axioms BISTOverlap.good_image_retained
#print axioms BISTOverlap.subgroup_more_than_half
#print axioms BISTOverlap.retained_generates_range
#print axioms BISTOverlap.robust_reconstruction
#print axioms BISTOverlap.disagreement_stopping
#print axioms BISTOverlap.stopping_union
#print axioms BISTOverlap.stopping_empty
#print axioms BISTOverlap.stopping_small_union
#print axioms BISTOverlap.common_bad_small
#print axioms BISTOverlap.disagreement_in_common_bad
#print axioms BISTOverlap.equalizer_card
#print axioms BISTOverlap.distinct_hom_disagree_half
#print axioms BISTOverlap.hamming_cluster_iff
#print axioms BISTOverlap.count_zero_not_observed
#print axioms BISTOverlap.overlap_on_observed
#print axioms BISTOverlap.retainedRows_eq
#print axioms BISTOverlap.deterministic_observed_recovery
#print axioms BISTOverlap.combined_kernel
#print axioms BISTOverlap.combined_bad_subset
#print axioms BISTOverlap.combined_recovered_range
#print axioms BISTOverlap.combined_recovered_quotient
#print axioms BISTOverlap.simultaneous_common_exception
#print axioms BISTOverlap.simultaneous_residual_recovered
