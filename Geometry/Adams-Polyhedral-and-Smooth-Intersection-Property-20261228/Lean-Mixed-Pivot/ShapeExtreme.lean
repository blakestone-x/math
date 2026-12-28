import MixedPivot
import Mathlib.Analysis.Convex.Extreme
import Mathlib.Analysis.Convex.Hull

namespace MixedPivot
variable {I : Type*} [Fintype I] [DecidableEq I]

def hullMinus (R : Finset (Row I)) (r : Row I) : Set (Row I) :=
  convexHull ℝ (↑R : Set (Row I)) \ {r}

def AxisRows (R : Finset (Row I)) : Prop := ∀ i, unit i∈R ∧ -unit i∈R

def PolarExtremeRows (R : Finset (Row I)) : Prop :=
  ∀ r∈R, r∈Set.extremePoints ℝ (convexHull ℝ (↑R : Set (Row I)))

omit [Fintype I] [DecidableEq I] in
theorem hullMinus_convex (R : Finset (Row I)) (H : PolarExtremeRows R) (r : Row I) (hr : r∈R) :
    Convex ℝ (hullMinus R r) :=
  ((convex_convexHull ℝ (↑R : Set (Row I))).mem_extremePoints_iff_convex_diff.mp (H r hr)).2

omit [Fintype I] [DecidableEq I] in
theorem row_mem_hullMinus (R : Finset (Row I)) (r u : Row I) (hu : u∈R) (hne : u≠r) :
    u∈hullMinus R r := ⟨subset_convexHull ℝ _ hu,hne⟩

omit [Fintype I] in
theorem zero_mem_hullMinus (R : Finset (Row I)) (H : PolarExtremeRows R) (Axes : AxisRows R)
    (r : Row I) (hr : r∈R) (i : I) (h1 : unit i≠r) (h2 : -unit i≠r) :
    (0:Row I)∈hullMinus R r := by
  have hC := hullMinus_convex R H r hr
  have hU := row_mem_hullMinus R r (unit i) (Axes i).1 h1
  have hN := row_mem_hullMinus R r (-unit i) (Axes i).2 h2
  have h := hC hU hN (show (0:ℝ)≤1/2 by norm_num) (show (0:ℝ)≤1/2 by norm_num)
    (show (1:ℝ)/2+1/2=1 by norm_num)
  convert h using 1
  funext k
  simp [Pi.smul_apply]

theorem extreme_axis_scalar (R : Finset (Row I)) (H : PolarExtremeRows R) (Axes : AxisRows R)
    (r : Row I) (hr : r∈R) (i : I) (t : ℝ) (htl : -1≤t) (htu : t≤1)
    (he : r=fun k=>t*unit i k) : r=unit i ∨ r= -unit i := by
  by_contra hbad
  have hbad1 : r≠unit i := fun h => hbad (Or.inl h)
  have hbad2 : r≠ -unit i := fun h => hbad (Or.inr h)
  have hC := hullMinus_convex R H r hr
  have hU := row_mem_hullMinus R r (unit i) (Axes i).1 hbad1.symm
  have hN := row_mem_hullMinus R r (-unit i) (Axes i).2 hbad2.symm
  have h := hC hU hN (show 0≤(1+t)/2 by linarith) (show 0≤(1-t)/2 by linarith)
    (show (1+t)/2+(1-t)/2=1 by ring)
  have hrh : r∈hullMinus R r := by
    convert h using 1
    rw [he]
    funext k
    simp [Pi.smul_apply]
    ring
  exact hrh.2 rfl

omit [Fintype I] in
theorem extreme_mixed_l1 (R : Finset (Row I)) (H : PolarExtremeRows R) (Axes : AxisRows R)
    (r : Row I) (hr : r∈R) (i j : I) (a b : ℝ) (hij : i≠j)
    (ha : 0<a) (hb : 0<b) (he : r=mixed i j a b) : 1<a+b := by
  by_contra h
  have hle : a+b≤1 := le_of_not_gt h
  have hU : unit i≠r := by
    intro e
    have hh := congrFun (e.trans he) j
    simp [mixed,unit,hij.symm] at hh
    linarith
  have hN : -unit i≠r := by
    intro e
    have hh := congrFun (e.trans he) j
    simp [mixed,unit,hij.symm] at hh
    linarith
  have hNj : -unit j≠r := by
    intro e
    have hh := congrFun (e.trans he) i
    simp [mixed,unit,hij] at hh
    linarith
  have hC := hullMinus_convex R H r hr
  have hZero := zero_mem_hullMinus R H Axes r hr i hU hN
  have hu := row_mem_hullMinus R r (unit i) (Axes i).1 hU
  have hn := row_mem_hullMinus R r (-unit j) (Axes j).2 hNj
  have hab : 0<a+b := by linarith
  have hsum : a/(a+b)+b/(a+b)=1 := by field_simp [ne_of_gt hab]
  have hinner := hC hu hn (div_nonneg ha.le hab.le) (div_nonneg hb.le hab.le) hsum
  have houter := hC hinner hZero hab.le (show 0≤1-(a+b) by linarith)
    (show a+b+(1-(a+b))=1 by ring)
  have hrh : r∈hullMinus R r := by
    convert houter using 1
    rw [he]
    funext k
    simp [mixed,Pi.smul_apply]
    field_simp [ne_of_gt hab]
    ring
  exact hrh.2 rfl

omit [Fintype I] in
theorem zero_no_extreme (R : Finset (Row I)) (H : PolarExtremeRows R) (Axes : AxisRows R)
    (r : Row I) (hr : r∈R) (i : I) (he : r=0) : False := by
  have hU : unit i≠r := by
    intro h
    have hh := congrFun (h.trans he) i
    simp [unit] at hh
  have hN : -unit i≠r := by
    intro h
    have hh := congrFun (h.trans he) i
    simp [unit] at hh
  have hz := zero_mem_hullMinus R H Axes r hr i hU hN
  rw [← he] at hz
  exact hz.2 rfl

theorem shape_from_extreme_sign [Nonempty I] (R : Finset (Row I)) (H : PolarExtremeRows R)
    (Axes : AxisRows R) (symm : ∀ r∈R,-r∈R) (hf : feasible R ones)
    (r : Row I) (hr : r∈R) (hp : OnePositive r) (hn : OneNegative r) : Shape r := by
  classical
  by_cases hpos : ∃ i,0<r i
  · obtain ⟨i,hi⟩ := hpos
    by_cases hneg : ∃ j,r j<0
    · obtain ⟨j,hj⟩ := hneg
      have hij : i≠j := fun h => by rw [h] at hi; linarith
      have he : r=mixed i j (r i) (-r j) := by
        funext k
        by_cases hki : k=i
        · subst k
          simp [mixed,unit,hij]
        · by_cases hkj : k=j
          · subst k
            simp [mixed,unit,hij.symm]
          · have h0 : r k=0 := by
              apply le_antisymm
              · by_contra hp'
                exact hki (hp k i (lt_of_not_ge hp') hi)
              · by_contra hn'
                exact hkj (hn k j (lt_of_not_ge hn') hj)
            simp [mixed,unit,hki,hkj,h0]
      exact Or.inr ⟨i,j,r i,-r j,hij,hi,neg_pos.mpr hj,extreme_mixed_l1 R H Axes r hr i j _ _ hij hi (neg_pos.mpr hj) he,he⟩
    · have he : r=fun k => r i*unit i k := by
        funext k
        by_cases hk : k=i
        · subst k; simp [unit]
        · have h0 : r k=0 := by
            apply le_antisymm
            · by_contra hp'
              exact hk (hp k i (lt_of_not_ge hp') hi)
            · exact le_of_not_gt (fun h => hneg ⟨k,h⟩)
          simp [unit,hk,h0]
      have hb : r i≤1 := by
        have h := hf r hr
        rw [he] at h
        unfold dot ones at h
        simp [unit,mul_ite,Finset.sum_ite_eq'] at h
        exact h
      exact Or.inl ⟨i,extreme_axis_scalar R H Axes r hr i (r i) (by linarith) hb he⟩
  · by_cases hneg : ∃ j,r j<0
    · obtain ⟨j,hj⟩ := hneg
      have he : r=fun k=>r j*unit j k := by
        funext k
        by_cases hk : k=j
        · subst k; simp [unit]
        · have h0 : r k=0 := by
            apply le_antisymm
            · exact le_of_not_gt (fun h => hpos ⟨k,h⟩)
            · by_contra hn'
              exact hk (hn k j (lt_of_not_ge hn') hj)
          simp [unit,hk,h0]
      have hb : -1≤r j := by
        have h := hf (-r) (symm r hr)
        rw [he] at h
        unfold dot ones at h
        simp [unit,mul_ite,Finset.sum_ite_eq'] at h
        linarith
      exact Or.inl ⟨j,extreme_axis_scalar R H Axes r hr j (r j) hb (by linarith) he⟩
    · have he : r=0 := by
        funext k
        exact le_antisymm (le_of_not_gt (fun h => hpos ⟨k,h⟩)) (le_of_not_gt (fun h => hneg ⟨k,h⟩))
      exact False.elim (zero_no_extreme R H Axes r hr (Classical.choice ‹Nonempty I›) he)

theorem combine_units (r : Row I) : combine unit r=r := by
  funext k
  simp [combine,unit,mul_ite,Finset.sum_ite_eq]

theorem unit_active_basis (R : Finset (Row I)) (Axes : AxisRows R) (hf : feasible R ones) :
    ActiveBasis R ones unit := by
  refine ⟨hf,fun i => ⟨(Axes i).1,by rw [dot_unit]; rfl⟩,?_⟩
  intro x y h
  funext i
  exact (dot_unit i x).symm.trans ((congrFun h i).trans (dot_unit i y))

theorem initial_sign_rules (R : Finset (Row I)) (Axes : AxisRows R)
    (hf : feasible R ones) (symm : ∀ r∈R,-r∈R) (S : VertexSignRule R)
    (r : Row I) (hr : r∈R) : OnePositive r ∧ OneNegative r := by
  have B := unit_active_basis R Axes hf
  have V := activeBasis_vertex R _ _ B
  have hN := S _ _ V B r hr r (combine_units r)
  have hn := S _ _ V B (-r) (symm r hr) (-r) (combine_units (-r))
  refine ⟨?_,hN⟩
  intro i j hi hj
  exact hn i j (by simpa using neg_neg_of_pos hi) (by simpa using neg_neg_of_pos hj)

omit [Fintype I] in
theorem unit_injective : Function.Injective (@unit I _) := by
  intro i j h
  by_contra hne
  have hh := congrFun h i
  simp [unit,hne] at hh

noncomputable def activeRows (R : Finset (Row I)) (x : Row I) : Finset (Row I) := by
  classical
  exact R.filter (fun r=>dot r x=1)

theorem active_count_only_units (R : Finset (Row I)) (Axes : AxisRows R)
    (hcount : (activeRows R ones).card=Fintype.card I)
    (r : Row I) (hr : r∈R) (he : dot r ones=1) : ∃ i,r=unit i := by
  classical
  let U := Finset.univ.image (@unit I _)
  have hsub : U⊆activeRows R ones := by
    intro x hx
    obtain ⟨i,_,hxi⟩ := Finset.mem_image.mp hx
    rw [← hxi]
    exact Finset.mem_filter.mpr ⟨(Axes i).1,by rw [dot_unit]; rfl⟩
  have hU : U.card=Fintype.card I := by
    unfold U
    rw [Finset.card_image_of_injective _ unit_injective]
    simp
  have heq : U=activeRows R ones := Finset.eq_of_subset_of_card_le hsub (by rw [hU,hcount])
  have hm : r∈U := by rw [heq]; exact Finset.mem_filter.mpr ⟨hr,he⟩
  obtain ⟨i,_,hi⟩ := Finset.mem_image.mp hm
  exact ⟨i,hi.symm⟩

theorem initial_from_extreme_data [Nonempty I] (R : Finset (Row I))
    (H : PolarExtremeRows R) (Axes : AxisRows R) (symm : ∀ r∈R,-r∈R)
    (hf : feasible R ones) (hcount : (activeRows R ones).card=Fintype.card I)
    (S : VertexSignRule R) : Initial R :=
  ⟨hf,fun i => (Axes i).1,
    fun r hr => shape_from_extreme_sign R H Axes symm hf r hr
      (initial_sign_rules R Axes hf symm S r hr).1 (initial_sign_rules R Axes hf symm S r hr).2,
    symm,active_count_only_units R Axes hcount⟩

-- The actual finite polyhedral algebraic classification. The geometric
-- hypotheses are convex polar extremality, signed initial active axes,
-- simplicity count, and the source's sign rule at all extreme active bases.
-- Neither sparse shapes, pivot existence nor matching are assumed.
theorem classification_from_extreme_data [Nonempty I] (R : Finset (Row I))
    (H : PolarExtremeRows R) (Axes : AxisRows R) (symm : ∀ r∈R,-r∈R)
    (hf : feasible R ones) (hcount : (activeRows R ones).card=Fintype.card I)
    (S : VertexSignRule R) :
    Equivalence (BlockRel R) ∧ (∀ i,(block R i).card≤2) ∧
    (∀ r∈R, ∃ i, ∀ k,r k≠0 → k∈block R i) ∧
    (∀ x, feasible R x ↔ ∀ i r, r∈R → (∀ k,r k≠0 → k∈block R i) →
      dot r (projectBlock R i x)≤1) :=
  finite_block_classification R (initial_from_extreme_data R H Axes symm hf hcount S) S


end MixedPivot

#print axioms MixedPivot.hullMinus
#print axioms MixedPivot.AxisRows
#print axioms MixedPivot.PolarExtremeRows
#print axioms MixedPivot.hullMinus_convex
#print axioms MixedPivot.row_mem_hullMinus
#print axioms MixedPivot.zero_mem_hullMinus
#print axioms MixedPivot.extreme_axis_scalar
#print axioms MixedPivot.extreme_mixed_l1
#print axioms MixedPivot.zero_no_extreme
#print axioms MixedPivot.shape_from_extreme_sign
#print axioms MixedPivot.combine_units
#print axioms MixedPivot.unit_active_basis
#print axioms MixedPivot.initial_sign_rules
#print axioms MixedPivot.unit_injective
#print axioms MixedPivot.activeRows
#print axioms MixedPivot.active_count_only_units
#print axioms MixedPivot.initial_from_extreme_data
#print axioms MixedPivot.classification_from_extreme_data
