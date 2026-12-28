import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

open scoped BigOperators
namespace MixedPivot
variable {I : Type*} [Fintype I] [DecidableEq I]

abbrev Row (I : Type*) := I → ℝ

def unit (i : I) : Row I := fun j => if j=i then 1 else 0

def mixed (i j : I) (a b : ℝ) : Row I := fun k => a*unit i k-b*unit j k

def dot (r x : Row I) : ℝ := ∑ k,r k*x k

def ones : Row I := fun _ => 1

def move (i : I) (s : ℝ) : Row I := fun k => if k=i then s else 1

theorem dot_unit (i : I) (x : Row I) : dot (unit i) x=x i := by
  simp [dot,unit,ite_mul,Finset.sum_ite_eq']

theorem dot_mixed (i j : I) (a b : ℝ) (x : Row I) :
    dot (mixed i j a b) x=a*x i-b*x j := by
  unfold dot mixed
  simp only [sub_mul,Finset.sum_sub_distrib,mul_assoc,← Finset.mul_sum]
  change a*dot (unit i) x-b*dot (unit j) x=_
  rw [dot_unit,dot_unit]

theorem dot_move (r : Row I) (i : I) (s : ℝ) :
    dot r (move i s)=dot r ones+(s-1)*r i := by
  unfold dot move ones
  have h : ∀ k : I, r k*(if k=i then s else 1) = r k + (if k=i then (s-1)*r k else 0) := by
    intro k
    by_cases hk : k=i <;> simp [hk]
    ring
  simp_rw [h,Finset.sum_add_distrib]
  simp

def Shape (r : Row I) : Prop :=
  (∃ i, r=unit i ∨ r= -unit i) ∨
  ∃ i j a b, i≠j ∧ 0<a ∧ 0<b ∧ 1<a+b ∧ r=mixed i j a b

def feasible (R : Finset (Row I)) (x : Row I) : Prop :=
  ∀ r∈R, dot r x≤1

def endpointVertex (R : Finset (Row I)) (x : Row I) : Prop :=
  feasible R x ∧ ∀ y z, feasible R y → feasible R z →
    (∀ k,x k=(y k+z k)/2) → y=z

def ActiveBasis (R : Finset (Row I)) (x : Row I) (B : I → Row I) : Prop :=
  feasible R x ∧ (∀ i,B i∈R ∧ dot (B i) x=1) ∧
  Function.Injective (fun y : Row I => fun i => dot (B i) y)

def combine (B : I → Row I) (c : Row I) : Row I :=
  fun k => ∑ i,c i*B i k

def OneNegative (c : Row I) : Prop :=
  ∀ i j, c i<0 → c j<0 → i=j

def VertexSignRule (R : Finset (Row I)) : Prop :=
  ∀ x B, endpointVertex R x → ActiveBasis R x B →
    ∀ r∈R, ∀ c, combine B c=r → OneNegative c

omit [DecidableEq I] in
theorem activeBasis_vertex (R : Finset (Row I)) (x : Row I) (B : I → Row I)
    (hB : ActiveBasis R x B) : endpointVertex R x := by
  refine ⟨hB.1,?_⟩
  intro y z hy hz hmid
  apply hB.2.2
  funext i
  have hyi := hy (B i) (hB.2.1 i).1
  have hzi := hz (B i) (hB.2.1 i).1
  have hxi := (hB.2.1 i).2
  have h : dot (B i) x = (dot (B i) y + dot (B i) z)/2 := by
    unfold dot
    calc
      _ = ∑ k,(B i k*y k+B i k*z k)/2 := by
        apply Finset.sum_congr rfl
        intro k _
        rw [hmid k]
        ring
      _ = _ := by simp only [div_eq_mul_inv,add_mul,Finset.sum_add_distrib,← Finset.sum_mul]
  linarith

-- Finite supports are actual rows, not a graph supplied independently.
def Edge (R : Finset (Row I)) (i j : I) : Prop :=
  i≠j ∧ ∃ a b, 0<a ∧ 0<b ∧ 1<a+b ∧ mixed i j a b∈R

noncomputable def threshold (r : Row I) (i : I) : ℝ :=
  1+(1-dot r ones)/r i

omit [DecidableEq I] in
theorem threshold_lt_one (r : Row I) (i : I) (hi : r i<0)
    (hstrict : dot r ones<1) : threshold r i<1 := by
  unfold threshold
  have h := div_neg_of_pos_of_neg (show 0<1-dot r ones by linarith) hi
  linarith

theorem dot_threshold (r : Row I) (i : I) (hi : r i<0) :
    dot r (move i (threshold r i))=1 := by
  rw [dot_move]
  unfold threshold
  field_simp [ne_of_lt hi]
  ring

theorem threshold_le_feasible (r : Row I) (i : I) (s : ℝ) (hi : r i<0)
    (hs : threshold r i≤s) : dot r (move i s)≤1 := by
  rw [dot_move]
  have h := dot_threshold r i hi
  rw [dot_move] at h
  have hh := mul_le_mul_of_nonpos_right (show threshold r i-1≤s-1 by linarith) hi.le
  linarith

theorem nonneg_row_move_feasible (r : Row I) (i : I) (s : ℝ) (hi : 0≤r i)
    (hs : s≤1) (h0 : dot r ones≤1) : dot r (move i s)≤1 := by
  rw [dot_move]
  have hh := mul_nonpos_of_nonpos_of_nonneg (show s-1≤0 by linarith) hi
  linarith

omit [Fintype I] in
theorem mixed_neg_at_right (i j : I) (a b : ℝ) (hij : i≠j) :
    mixed i j a b j = -b := by simp [mixed,unit,hij.symm]

omit [Fintype I] in
theorem mixed_pos_at_left (i j : I) (a b : ℝ) (hij : i≠j) :
    mixed i j a b i = a := by simp [mixed,unit,hij]

omit [Fintype I] in
theorem neg_mixed (i j : I) (a b : ℝ) :
    -mixed i j a b=mixed j i b a := by funext k; simp [mixed]

theorem threshold_mixed_gt_neg_one (i j : I) (a b : ℝ) (hij : i≠j)
    (ha : 0<a) (hab : 1<a+b) :
    -1<threshold (mixed j i b a) i := by
  unfold threshold
  rw [dot_mixed,mixed_neg_at_right j i b a hij.symm]
  simp only [ones,mul_one]
  have h : -1<(b-1)/a := (lt_div_iff₀ ha).mpr (by linarith)
  have he : 1+(1-(b-a))/(-a)=(b-1)/a := by field_simp [ne_of_gt ha]; ring
  rwa [he]

omit [Fintype I] in
theorem neg_row_mixed_or_neg_unit (r : Row I) (i : I) (hshape : Shape r) (hi : r i<0) :
    r= -unit i ∨ ∃ j a b, j≠i ∧ 0<a ∧ 0<b ∧ 1<a+b ∧ r=mixed j i a b := by
  rcases hshape with ⟨j,hj | hj⟩ | ⟨j,k,a,b,hjk,ha,hb,hab,hr⟩
  · rw [hj] at hi
    by_cases h : i=j <;> simp [unit,h] at hi
    linarith
  · have he : i=j := by
      by_contra h
      rw [hj] at hi
      simp [unit,h] at hi
    subst j
    exact Or.inl hj
  · have he : i=k := by
      by_contra h
      rw [hr] at hi
      by_cases hj : i=j
      · simp [mixed,unit,hj,hjk] at hi
        linarith
      · simp [mixed,unit,h,hj] at hi
    subst k
    exact Or.inr ⟨j,a,b,hjk,ha,hb,hab,hr⟩

theorem threshold_neg_unit (i : I) : threshold (-unit i) i = -1 := by
  unfold threshold dot
  simp [unit,ones,Finset.sum_ite_eq']
  norm_num

structure Initial (R : Finset (Row I)) : Prop where
  feasible_one : feasible R ones
  units : ∀ i, unit i∈R
  shapes : ∀ r∈R, Shape r
  symmetric : ∀ r∈R, -r∈R
  active_only_units : ∀ r∈R, dot r ones=1 → ∃ i,r=unit i

theorem negative_row_strict (R : Finset (Row I)) (H : Initial R)
    (r : Row I) (hr : r∈R) (i : I) (hi : r i<0) : dot r ones<1 := by
  have h := H.feasible_one r hr
  by_contra hn
  obtain ⟨j,hj⟩ := H.active_only_units r hr (by linarith)
  rw [hj] at hi
  by_cases he : i=j <;> simp [unit,he] at hi
  linarith

def pivotBasis (i : I) (c : Row I) : I → Row I :=
  fun k => if k=i then c else unit k

theorem pivot_basis_active (R : Finset (Row I)) (H : Initial R)
    (i j : I) (a b s : ℝ) (hji : j≠i) (hb : 0<b)
    (hc : mixed j i a b∈R) (hfeas : feasible R (move i s))
    (htight : dot (mixed j i a b) (move i s)=1) :
    ActiveBasis R (move i s) (pivotBasis i (mixed j i a b)) := by
  refine ⟨hfeas,?_,?_⟩
  · intro k
    by_cases hk : k=i
    · simp [pivotBasis,hk,hc,htight]
    · simp [pivotBasis,hk,H.units k,dot_unit,move]
  · intro x y he
    funext k
    by_cases hk : k=i
    · have hji' := congrFun he j
      simp [pivotBasis,hji,dot_unit] at hji'
      have hii := congrFun he i
      simp [pivotBasis,dot_mixed] at hii
      rw [hk]
      rw [hji'] at hii
      have hm : b*x i = b*y i := by linarith
      exact mul_left_cancel₀ hb.ne' hm
    · have hh := congrFun he k
      simpa [pivotBasis,hk,dot_unit] using hh

theorem finite_pivot_exists (R : Finset (Row I)) (H : Initial R) (i k : I)
    (he : Edge R i k) :
    ∃ j a b s, j≠i ∧ 0<a ∧ 0<b ∧ 1<a+b ∧ -1<s ∧ s<1 ∧
      mixed j i a b∈R ∧
      ActiveBasis R (move i s) (pivotBasis i (mixed j i a b)) ∧
      endpointVertex R (move i s) := by
  classical
  obtain ⟨hik,a₀,b₀,ha₀,hb₀,hab₀,hr₀⟩ := he
  have hnegmem : mixed k i b₀ a₀∈R := by
    rw [← neg_mixed]
    exact H.symmetric _ hr₀
  have hneg : mixed k i b₀ a₀ i<0 := by
    rw [mixed_neg_at_right k i b₀ a₀ hik.symm]
    linarith
  let lower := R.filter (fun r => r i<0)
  let caps := lower.image (fun r => threshold r i)
  have hmem : threshold (mixed k i b₀ a₀) i∈caps :=
    Finset.mem_image.mpr ⟨_,Finset.mem_filter.mpr ⟨hnegmem,hneg⟩,rfl⟩
  have hne : caps.Nonempty := ⟨_,hmem⟩
  let s := caps.max' hne
  have hsmem : s∈caps := Finset.max'_mem caps hne
  obtain ⟨c,hclower,hcs⟩ := Finset.mem_image.mp hsmem
  have hcinfo : c∈R ∧ c i<0 := Finset.mem_filter.mp hclower
  have hsupper : s<1 := by
    rw [← hcs]
    exact threshold_lt_one c i hcinfo.2 (negative_row_strict R H c hcinfo.1 i hcinfo.2)
  have hslower : -1<s :=
    lt_of_lt_of_le (threshold_mixed_gt_neg_one i k a₀ b₀ hik ha₀ hab₀)
      (Finset.le_max' caps _ hmem)
  have hfeas : feasible R (move i s) := by
    intro r hr
    by_cases hin : r i<0
    · have hm : threshold r i∈caps :=
        Finset.mem_image.mpr ⟨_,Finset.mem_filter.mpr ⟨hr,hin⟩,rfl⟩
      exact threshold_le_feasible r i s hin (Finset.le_max' caps _ hm)
    · exact nonneg_row_move_feasible r i s (le_of_not_gt hin) hsupper.le (H.feasible_one r hr)
  have hctight : dot c (move i s)=1 := by
    rw [← hcs]
    exact dot_threshold c i hcinfo.2
  rcases neg_row_mixed_or_neg_unit c i (H.shapes c hcinfo.1) hcinfo.2 with hunit | hm
  · rw [hunit,threshold_neg_unit] at hcs
    linarith
  · obtain ⟨j,a,b,hji,ha,hb,hab,hc⟩ := hm
    rw [hc] at hcinfo hctight
    have hB := pivot_basis_active R H i j a b s hji hb hcinfo.1 hfeas hctight
    exact ⟨j,a,b,s,hji,ha,hb,hab,hslower,hsupper,hcinfo.1,hB,activeBasis_vertex R _ _ hB⟩


noncomputable def pivotCoeffs (i j k : I) (a b α β : ℝ) : Row I :=
  fun p => (-α/b)*unit i p+(α*a/b)*unit j p-β*unit k p

theorem combine_scaled_unit (B : I → Row I) (i k : I) (t : ℝ) :
    (∑ p, t*unit i p*B p k)=t*B i k := by
  simp [unit,mul_ite,ite_mul,Finset.sum_ite_eq']

theorem pivot_coefficient_identity (i j k : I) (a b α β : ℝ)
    (hji : j≠i) (hki : k≠i) (hb : 0<b) :
    combine (pivotBasis i (mixed j i a b)) (pivotCoeffs i j k a b α β) =
      mixed i k α β := by
  funext l
  unfold combine pivotCoeffs
  simp only [sub_mul,add_mul,Finset.sum_add_distrib,Finset.sum_sub_distrib]
  rw [combine_scaled_unit,combine_scaled_unit,combine_scaled_unit]
  simp only [pivotBasis,if_true,if_neg hji,if_neg hki,mixed]
  field_simp [ne_of_gt hb]
  ring

omit [Fintype I] in
theorem pivot_coeff_negative_i (i j k : I) (a b α β : ℝ) (hji : j≠i) (hki : k≠i)
    (ha : 0<α) (hb : 0<b) : pivotCoeffs i j k a b α β i<0 := by
  simp [pivotCoeffs,unit,hji.symm,hki.symm]
  exact div_neg_of_neg_of_pos (neg_neg_of_pos ha) hb

omit [Fintype I] in
theorem pivot_coeff_negative_k (i j k : I) (a b α β : ℝ) (hki : k≠i) (hkj : k≠j)
    (hb : 0<β) : pivotCoeffs i j k a b α β k<0 := by
  simp [pivotCoeffs,unit,hki,hkj,hb]

theorem pivot_forces_neighbor (R : Finset (Row I)) (S : VertexSignRule R)
    (i j k : I) (a b s : ℝ) (hji : j≠i) (hb : 0<b)
    (hB : ActiveBasis R (move i s) (pivotBasis i (mixed j i a b)))
    (hV : endpointVertex R (move i s)) (hE : Edge R i k) : k=j := by
  by_contra hkj
  obtain ⟨hik,α,β,hα,hβ,_,hmem⟩ := hE
  have hsign := S _ _ hV hB _ hmem _ (pivot_coefficient_identity i j k a b α β hji hik.symm hb)
  exact hik (hsign i k
    (pivot_coeff_negative_i i j k a b α β hji hik.symm hα hb)
    (pivot_coeff_negative_k i j k a b α β hik.symm hkj hβ))

theorem mixed_graph_matching (R : Finset (Row I)) (H : Initial R) (S : VertexSignRule R)
    (i j k : I) (hj : Edge R i j) (hk : Edge R i k) : j=k := by
  obtain ⟨p,a,b,s,hpi,ha,hb,hab,hsl,hsu,hmem,hB,hV⟩ := finite_pivot_exists R H i j hj
  have h1 := pivot_forces_neighbor R S i p j a b s hpi hb hB hV hj
  have h2 := pivot_forces_neighbor R S i p k a b s hpi hb hB hV hk
  exact h1.trans h2.symm

theorem edge_symmetric (R : Finset (Row I)) (H : Initial R) (i j : I) (h : Edge R i j) :
    Edge R j i := by
  obtain ⟨hij,a,b,ha,hb,hab,hmem⟩ := h
  refine ⟨hij.symm,b,a,hb,ha,by linarith,?_⟩
  rw [← neg_mixed]
  exact H.symmetric _ hmem

def BlockRel (R : Finset (Row I)) (i j : I) : Prop := i=j ∨ Edge R i j

theorem block_rel_equivalence (R : Finset (Row I)) (H : Initial R) (S : VertexSignRule R) :
    Equivalence (BlockRel R) := by
  refine ⟨fun _ => Or.inl rfl,?_ ,?_⟩
  · intro i j h
    rcases h with h | h
    · exact Or.inl h.symm
    · exact Or.inr (edge_symmetric R H i j h)
  · intro i j k h1 h2
    rcases h1 with h1 | h1
    · subst j
      exact h2
    · rcases h2 with h2 | h2
      · subst k
        exact Or.inr h1
      · have he := mixed_graph_matching R H S j i k (edge_symmetric R H i j h1) h2
        exact Or.inl he

noncomputable def block (R : Finset (Row I)) (i : I) : Finset I := by
  classical
  exact Finset.univ.filter (BlockRel R i)

theorem mem_block (R : Finset (Row I)) (i j : I) :
    j∈block R i ↔ BlockRel R i j := by
  classical
  simp [block]

theorem block_card_le_two (R : Finset (Row I)) (H : Initial R) (S : VertexSignRule R) (i : I) :
    (block R i).card≤2 := by
  classical
  by_cases h : ∃ j, Edge R i j
  · obtain ⟨j,hj⟩ := h
    have hh : block R i⊆{i,j} := by
      intro k hk
      rcases (mem_block R i k).mp hk with he | he
      · simp [he]
      · have hh := mixed_graph_matching R H S i k j he hj
        simp [hh]
    exact (Finset.card_le_card hh).trans Finset.card_le_two
  · have hh : block R i⊆{i} := by
      intro k hk
      rcases (mem_block R i k).mp hk with he | he
      · simp [he]
      · exact False.elim (h ⟨k,he⟩)
    exact (Finset.card_le_card hh).trans (by simp)

theorem row_supported_one_block (R : Finset (Row I)) (H : Initial R) (r : Row I) (hr : r∈R) :
    ∃ i, ∀ k, r k≠0 → k∈block R i := by
  obtain ⟨i,hi | hi⟩ | ⟨i,j,a,b,hij,ha,hb,hab,he⟩ := H.shapes r hr
  · refine ⟨i,?_⟩
    intro k hk
    by_cases h : k=i
    · subst k
      exact (mem_block R i i).mpr (Or.inl rfl)
    · exact False.elim (hk (by simp [hi,unit,h]))
  · refine ⟨i,?_⟩
    intro k hk
    by_cases h : k=i
    · subst k
      exact (mem_block R i i).mpr (Or.inl rfl)
    · exact False.elim (hk (by simp [hi,unit,h]))
  · refine ⟨i,?_⟩
    intro k hk
    by_cases hki : k=i
    · subst k
      exact (mem_block R i i).mpr (Or.inl rfl)
    · by_cases hkj : k=j
      · subst k
        exact (mem_block R i j).mpr (Or.inr ⟨hij,a,b,ha,hb,hab,he ▸ hr⟩)
      · exact False.elim (hk (by simp [he,mixed,unit,hki,hkj]))


noncomputable def projectBlock (R : Finset (Row I)) (i : I) (x : Row I) : Row I := by
  classical
  exact fun k => if k∈block R i then x k else 0

theorem dot_project_supported (R : Finset (Row I)) (i : I) (r x : Row I)
    (hs : ∀ k, r k≠0 → k∈block R i) :
    dot r (projectBlock R i x)=dot r x := by
  classical
  unfold dot projectBlock
  apply Finset.sum_congr rfl
  intro k _
  by_cases hk : k∈block R i
  · simp [hk]
  · have h0 : r k=0 := by
      by_contra hn
      exact hk (hs k hn)
    simp [hk,h0]

theorem feasible_iff_block_constraints (R : Finset (Row I)) (H : Initial R) (x : Row I) :
    feasible R x ↔
    ∀ i r, r∈R → (∀ k, r k≠0 → k∈block R i) → dot r (projectBlock R i x)≤1 := by
  constructor
  · intro h i r hr hs
    rw [dot_project_supported R i r x hs]
    exact h r hr
  · intro h r hr
    obtain ⟨i,hi⟩ := row_supported_one_block R H r hr
    have hlocal := h i r hr hi
    rwa [dot_project_supported R i r x hi] at hlocal

theorem blocks_equal_of_related (R : Finset (Row I)) (H : Initial R) (S : VertexSignRule R)
    (i j : I) (h : BlockRel R i j) : block R i=block R j := by
  have he := block_rel_equivalence R H S
  ext k
  rw [mem_block,mem_block]
  exact ⟨fun hi => he.trans (he.symm h) hi,fun hj => he.trans h hj⟩

theorem blocks_disjoint_of_unrelated (R : Finset (Row I)) (H : Initial R) (S : VertexSignRule R)
    (i j : I) (h : ¬BlockRel R i j) : Disjoint (block R i) (block R j) := by
  have he := block_rel_equivalence R H S
  apply Finset.disjoint_left.mpr
  intro k hi hj
  exact h (he.trans ((mem_block R i k).mp hi) (he.symm ((mem_block R j k).mp hj)))

-- The finite block product assertion, with no choice of pivot assumed.
theorem finite_block_classification (R : Finset (Row I)) (H : Initial R) (S : VertexSignRule R) :
    Equivalence (BlockRel R) ∧ (∀ i,(block R i).card≤2) ∧
    (∀ r∈R, ∃ i, ∀ k,r k≠0 → k∈block R i) ∧
    (∀ x, feasible R x ↔ ∀ i r, r∈R → (∀ k,r k≠0 → k∈block R i) →
      dot r (projectBlock R i x)≤1) :=
  ⟨block_rel_equivalence R H S,block_card_le_two R H S,
    row_supported_one_block R H,feasible_iff_block_constraints R H⟩

def OnePositive (r : Row I) : Prop :=
  ∀ i j, 0<r i → 0<r j → i=j

noncomputable def coordinateMax (x y : Row I) : Row I := fun i=>max (x i) (y i)

omit [DecidableEq I] in
theorem dot_max_le_of_one_positive (r x y : Row I) (h : OnePositive r) :
    dot r (coordinateMax x y) ≤ max (dot r x) (dot r y) := by
  classical
  by_cases hp : ∃ i, 0<r i
  · obtain ⟨i,hi⟩ := hp
    by_cases hxy : y i≤x i
    · apply le_trans _ (le_max_left _ _)
      unfold dot coordinateMax
      apply Finset.sum_le_sum
      intro k _
      by_cases hk : k=i
      · subst k
        rw [max_eq_left hxy]
      · have hneg : r k≤0 := by
          by_contra hpos
          exact hk (h k i (lt_of_not_ge hpos) hi)
        exact mul_le_mul_of_nonpos_left (le_max_left _ _) hneg
    · apply le_trans _ (le_max_right _ _)
      unfold dot coordinateMax
      apply Finset.sum_le_sum
      intro k _
      by_cases hk : k=i
      · subst k
        rw [max_eq_right (le_of_not_ge hxy)]
      · have hneg : r k≤0 := by
          by_contra hpos
          exact hk (h k i (lt_of_not_ge hpos) hi)
        exact mul_le_mul_of_nonpos_left (le_max_right _ _) hneg
  · apply le_trans _ (le_max_left _ _)
    unfold dot coordinateMax
    apply Finset.sum_le_sum
    intro k _
    have hneg : r k≤0 := le_of_not_gt (fun h => hp ⟨k,h⟩)
    exact mul_le_mul_of_nonpos_left (le_max_left _ _) hneg

omit [DecidableEq I] in
theorem strict_intersection_closed_max (R : Finset (Row I)) (c : Row I → ℝ)
    (h : ∀ r∈R,OnePositive r) (x y : Row I)
    (hx : ∀ r∈R,dot r x<c r) (hy : ∀ r∈R,dot r y<c r) :
    ∀ r∈R,dot r (coordinateMax x y)<c r := by
  intro r hr
  exact lt_of_le_of_lt (dot_max_le_of_one_positive r x y (h r hr)) (max_lt (hx r hr) (hy r hr))


-- Finite intersection witnesses can be merged to one common strict point.
theorem common_threshold_witness (R : Finset (Row I)) (c : Row I → ℝ)
    (h : ∀ r∈R, OnePositive r) (x₀ : Row I) (h₀ : ∀ r∈R,dot r x₀<c r)
    (J : Finset I) (w : I → Row I) (t : Row I)
    (hw : ∀ j∈J, (∀ r∈R,dot r (w j)<c r) ∧ t j<w j j) :
    ∃ z : Row I, (∀ r∈R,dot r z<c r) ∧ ∀ j∈J,t j<z j := by
  classical
  induction J using Finset.induction_on with
  | empty => exact ⟨x₀,h₀,by simp⟩
  | @insert j J hj ih =>
    obtain ⟨z,hz,hjz⟩ := ih (fun k hk => hw k (Finset.mem_insert_of_mem hk))
    have hwj := hw j (Finset.mem_insert_self _ _)
    refine ⟨coordinateMax (w j) z,strict_intersection_closed_max R c h _ _ hwj.1 hz,?_⟩
    intro k hk
    rcases Finset.mem_insert.mp hk with he | he
    · subst k
      exact lt_of_lt_of_le hwj.2 (le_max_left _ _)
    · exact lt_of_lt_of_le (hjz k he) (le_max_right _ _)

-- An explicit gluing property of the block partition: families of local
-- coordinates constant on each block assemble a global feasible point.
theorem block_glue (R : Finset (Row I)) (H : Initial R)
    (y : I → Row I)
    (hcompat : ∀ i j, BlockRel R i j → y i j=y j j)
    (hlocal : ∀ i r, r∈R → (∀ k,r k≠0 → k∈block R i) → dot r (projectBlock R i (y i))≤1) :
    feasible R (fun k=>y k k) := by
  apply (feasible_iff_block_constraints R H _).mpr
  intro i r hr hs
  have he : projectBlock R i (fun k=>y k k)=projectBlock R i (y i) := by
    classical
    funext k
    by_cases hk : k∈block R i
    · simp [projectBlock,hk,hcompat i k ((mem_block R i k).mp hk)]
    · simp [projectBlock,hk]
  rw [he]
  exact hlocal i r hr hs


end MixedPivot

#print axioms MixedPivot.Row
#print axioms MixedPivot.unit
#print axioms MixedPivot.mixed
#print axioms MixedPivot.dot
#print axioms MixedPivot.ones
#print axioms MixedPivot.move
#print axioms MixedPivot.dot_unit
#print axioms MixedPivot.dot_mixed
#print axioms MixedPivot.dot_move
#print axioms MixedPivot.Shape
#print axioms MixedPivot.feasible
#print axioms MixedPivot.endpointVertex
#print axioms MixedPivot.ActiveBasis
#print axioms MixedPivot.combine
#print axioms MixedPivot.OneNegative
#print axioms MixedPivot.VertexSignRule
#print axioms MixedPivot.activeBasis_vertex
#print axioms MixedPivot.Edge
#print axioms MixedPivot.threshold
#print axioms MixedPivot.threshold_lt_one
#print axioms MixedPivot.dot_threshold
#print axioms MixedPivot.threshold_le_feasible
#print axioms MixedPivot.nonneg_row_move_feasible
#print axioms MixedPivot.mixed_neg_at_right
#print axioms MixedPivot.mixed_pos_at_left
#print axioms MixedPivot.neg_mixed
#print axioms MixedPivot.threshold_mixed_gt_neg_one
#print axioms MixedPivot.neg_row_mixed_or_neg_unit
#print axioms MixedPivot.threshold_neg_unit
#print axioms MixedPivot.Initial
#print axioms MixedPivot.negative_row_strict
#print axioms MixedPivot.pivotBasis
#print axioms MixedPivot.pivot_basis_active
#print axioms MixedPivot.finite_pivot_exists
#print axioms MixedPivot.pivotCoeffs
#print axioms MixedPivot.combine_scaled_unit
#print axioms MixedPivot.pivot_coefficient_identity
#print axioms MixedPivot.pivot_coeff_negative_i
#print axioms MixedPivot.pivot_coeff_negative_k
#print axioms MixedPivot.pivot_forces_neighbor
#print axioms MixedPivot.mixed_graph_matching
#print axioms MixedPivot.edge_symmetric
#print axioms MixedPivot.BlockRel
#print axioms MixedPivot.block_rel_equivalence
#print axioms MixedPivot.block
#print axioms MixedPivot.mem_block
#print axioms MixedPivot.block_card_le_two
#print axioms MixedPivot.row_supported_one_block
#print axioms MixedPivot.projectBlock
#print axioms MixedPivot.dot_project_supported
#print axioms MixedPivot.feasible_iff_block_constraints
#print axioms MixedPivot.blocks_equal_of_related
#print axioms MixedPivot.blocks_disjoint_of_unrelated
#print axioms MixedPivot.finite_block_classification
#print axioms MixedPivot.OnePositive
#print axioms MixedPivot.coordinateMax
#print axioms MixedPivot.dot_max_le_of_one_positive
#print axioms MixedPivot.strict_intersection_closed_max
#print axioms MixedPivot.common_threshold_witness
#print axioms MixedPivot.block_glue
#print axioms MixedPivot.Initial.mk
#print axioms MixedPivot.Initial.feasible_one
#print axioms MixedPivot.Initial.units
#print axioms MixedPivot.Initial.shapes
#print axioms MixedPivot.Initial.symmetric
#print axioms MixedPivot.Initial.active_only_units
