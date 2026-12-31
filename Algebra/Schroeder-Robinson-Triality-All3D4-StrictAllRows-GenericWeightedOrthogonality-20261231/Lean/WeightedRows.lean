import Mathlib.Tactic
open scoped BigOperators
namespace WeightedRows
variable {ι : Type*} [DecidableEq ι]
omit [DecidableEq ι] in
theorem weighted_cs (s : Finset ι) (c : ι → ℝ) (v : ι → ℂ)
    (hc : ∀ i ∈ s, 0<c i) :
    (∑ i ∈ s, ‖v i‖)^2≤ (∑ i ∈ s,c i)*(∑ i ∈ s, ‖v i‖^2/c i) := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq s (fun i => Real.sqrt (c i))
    (fun i => ‖v i‖/Real.sqrt (c i))
  have h1 : ∑ i ∈ s, Real.sqrt (c i)*(‖v i‖/Real.sqrt (c i))=∑ i ∈ s, ‖v i‖ := by
    apply Finset.sum_congr rfl
    intro i hi
    field_simp [Real.sqrt_ne_zero'.mpr (hc i hi)]
  have h2 : ∑ i ∈ s, Real.sqrt (c i)^2=∑ i ∈ s,c i := by
    exact Finset.sum_congr rfl (fun i hi => Real.sq_sqrt (hc i hi).le)
  have h3 : ∑ i ∈ s, (‖v i‖/Real.sqrt (c i))^2=∑ i ∈ s, ‖v i‖^2/c i := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [div_pow,Real.sq_sqrt (hc i hi).le]
  rwa [h1,h2,h3] at h
theorem strict_remainder (s : Finset ι) (e : ι) (c : ι → ℝ) (v : ι → ℂ)
    (he : e∈s) (hc : ∀ i ∈ s, 0<c i) (hv : v e≠0)
    (hnorm : (∑ i ∈ s, ‖v i‖^2/c i)=1)
    (t : Finset ι) (ht : t⊆s.erase e) :
    (∑ i ∈ t, ‖v i‖^2/c i)<1 := by
  have h := Finset.sum_erase_add s (fun i => ‖v i‖^2/c i) he
  rw [hnorm] at h
  have hpos : 0<‖v e‖^2/c e := div_pos (pow_pos (norm_pos_iff.mpr hv) _) (hc e he)
  have hle : (∑ i ∈ t, ‖v i‖^2/c i)≤∑ i ∈ s.erase e, ‖v i‖^2/c i := by
    apply Finset.sum_le_sum_of_subset_of_nonneg ht
    intro i hi _
    exact div_nonneg (sq_nonneg _) (hc i (Finset.mem_of_mem_erase hi)).le
  linarith
theorem strict_weighted_bound (s t : Finset ι) (c : ι → ℝ) (v : ι → ℂ) (e : ι)
    (he : e∈s) (hc : ∀ i∈s, 0<c i) (hv : v e≠0)
    (hnorm : (∑ i ∈ s, ‖v i‖^2/c i)=1)
    (ht : t⊆s.erase e) (B : ℝ) (hB : 0<B)
    (hcap : (∑ i ∈ t,c i)≤B) :
    (∑ i ∈ t, ‖v i‖)<Real.sqrt B := by
  have hh := strict_remainder s e c v he hc hv hnorm t ht
  have hc' : ∀ i ∈ t, 0<c i := fun i hi => hc i (Finset.mem_of_mem_erase (ht hi))
  have hC := weighted_cs t c v hc'
  have h0 : 0≤∑ i ∈ t, ‖v i‖^2/c i := Finset.sum_nonneg (fun i hi => div_nonneg (sq_nonneg _) (hc' i hi).le)
  have hlt : (∑ i ∈ t, ‖v i‖)^2<B := calc
    _ ≤ _ := hC
    _ ≤ B*(∑ i ∈ t, ‖v i‖^2/c i) := mul_le_mul_of_nonneg_right hcap h0
    _ < B := by nlinarith
  have hS := Real.sq_sqrt hB.le
  have hnon : 0≤∑ i ∈ t, ‖v i‖ := Finset.sum_nonneg fun i _ => norm_nonneg _
  nlinarith [Real.sqrt_nonneg B]
omit [DecidableEq ι] in
theorem real_sum_lower (t : Finset ι) (v : ι → ℂ) :
    -(∑ i ∈ t, ‖v i‖)≤(∑ i ∈ t, v i).re := by
  rw [←Finset.sum_neg_distrib,Complex.re_sum]
  apply Finset.sum_le_sum
  intro i _
  exact neg_le.mp (le_trans (neg_le_abs (v i).re) (Complex.abs_re_le_norm _))
theorem row_dominance (s t : Finset ι) (c : ι → ℝ) (v : ι → ℂ) (e : ι)
    (he : e∈s) (ht : t⊆s) (het : e∈t)
    (hc : ∀ i∈s, 0<c i) (hd : 0<(v e).re)
    (hnorm : (∑ i ∈ s, ‖v i‖^2/c i)=1)
    (hmargin : (∑ i ∈ s.erase e,c i) ≤ (v e).re^2) :
    0<(∑ i ∈ t,v i).re := by
  have hv : v e≠0 := by intro h; simp [h] at hd
  have hsub : t.erase e⊆s.erase e := Finset.erase_subset_erase e ht
  have hcap : (∑ i ∈ t.erase e,c i) ≤ (v e).re^2 :=
    le_trans (Finset.sum_le_sum_of_subset_of_nonneg hsub
      (fun i hi _ => (hc i (Finset.mem_of_mem_erase hi)).le)) hmargin
  have h := strict_weighted_bound s (t.erase e) c v e he hc hv hnorm hsub ((v e).re^2)
    (pow_pos hd _) hcap
  rw [Real.sqrt_sq hd.le] at h
  have hl := real_sum_lower (t.erase e) v
  have hsum := congrArg Complex.re (Finset.sum_erase_add t v het)
  simp only [Complex.add_re] at hsum
  linarith
theorem row_one_exception (s t : Finset ι) (c : ι → ℝ) (v : ι → ℂ) (e u : ι)
    (he : e∈s) (ht : t⊆s) (het : e∈t) (_heu : e≠u)
    (hc : ∀ i∈s, 0<c i) (hd : 0<(v e).re)
    (hnorm : (∑ i ∈ s, ‖v i‖^2/c i)=1)
    (hm : 0<(v e).re+min 0 (v u).re)
    (hmargin : (∑ i ∈ (s.erase e).erase u,c i) ≤ ((v e).re+min 0 (v u).re)^2) :
    0<(∑ i ∈ t,v i).re := by
  have hv : v e≠0 := by intro h; simp [h] at hd
  let rem := (t.erase e).erase u
  have hs : rem ⊆ (s.erase e).erase u := Finset.erase_subset_erase u (Finset.erase_subset_erase e ht)
  have hsub : rem⊆s.erase e := hs.trans (Finset.erase_subset u _)
  have hcap : (∑ i ∈ rem,c i)≤((v e).re+min 0 (v u).re)^2 :=
    le_trans (Finset.sum_le_sum_of_subset_of_nonneg hs
      (fun i hi _ => (hc i (Finset.mem_of_mem_erase (Finset.mem_of_mem_erase hi))).le)) hmargin
  have h := strict_weighted_bound s rem c v e he hc hv hnorm hsub _ (sq_pos_of_pos hm) hcap
  rw [Real.sqrt_sq hm.le] at h
  have hl := real_sum_lower rem v
  have hsum := congrArg Complex.re (Finset.sum_erase_add t v het)
  simp only [Complex.add_re] at hsum
  by_cases hu : u∈t.erase e
  · have hu' := congrArg Complex.re (Finset.sum_erase_add (t.erase e) v hu)
    simp only [Complex.add_re] at hu'
    change _ at hu'
    have hmin := min_le_right (0:ℝ) (v u).re
    change -(∑ i ∈ (t.erase e).erase u, ‖v i‖) ≤ _ at hl
    dsimp [rem] at h hl
    linarith
  · have heq : rem=t.erase e := Finset.erase_eq_of_notMem hu
    rw [heq] at h hl
    have hmin := min_le_left (0:ℝ) (v u).re
    linarith

omit [DecidableEq ι] in
theorem inversion_real (t : Finset ι) (v : ι → ℂ) (inv : ι → ι)
    (hi : Function.Involutive inv) (ht : ∀ i ∈ t, inv i∈t)
    (hv : ∀ i ∈ t, v (inv i)=starRingEnd ℂ (v i)) :
    (∑ i ∈ t,v i).im=0 := by
  apply Complex.conj_eq_iff_im.mp
  rw [map_sum]
  apply Finset.sum_bij (fun i _ => inv i) ht
  · intro i _ j _ h
    exact hi.injective h
  · intro j hj
    exact ⟨inv j,ht j hj,hi j⟩
  · intro i hi'
    exact (hv i hi').symm
omit [DecidableEq ι] in
theorem negative_only_lower (t : Finset ι) (v : ι → ℂ) :
    (∑ i ∈ t, min 0 (v i).re) ≤ (∑ i ∈ t,v i).re := by
  rw [Complex.re_sum]
  exact Finset.sum_le_sum (fun i _ => min_le_right _ _)
theorem negative_subtotal_bound (s t : Finset ι) (v : ι → ℂ) (e : ι)
    (ht : t⊆s) (het : e∈t)
    (h : 0<(v e).re+(∑ i ∈ s.erase e,min 0 (v i).re)) :
    0<(∑ i ∈ t,v i).re := by
  have hsub : t.erase e⊆s.erase e := Finset.erase_subset_erase e ht
  have hneg : (∑ i ∈ s.erase e,min 0 (v i).re)≤∑ i ∈ t.erase e,min 0 (v i).re := by
    have hh := Finset.sum_le_sum_of_subset_of_nonneg (f:=fun i => -(min 0 (v i).re)) hsub
      (fun i _ _ => neg_nonneg.mpr (min_le_left _ _))
    simpa [Finset.sum_neg_distrib] using hh
  have hsum := congrArg Complex.re (Finset.sum_erase_add t v het)
  simp only [Complex.add_re] at hsum
  have hl := negative_only_lower (t.erase e) v
  linarith
theorem row_exception_set (s t U : Finset ι) (c : ι → ℝ) (v : ι → ℂ) (e : ι)
    (he : e∈s) (ht : t⊆s) (het : e∈t)
    (hc : ∀ i∈s, 0<c i) (hd : 0<(v e).re)
    (hnorm : (∑ i ∈ s, ‖v i‖^2/c i)=1)
    (hm : 0<(v e).re+∑ i ∈ U,min 0 (v i).re)
    (hmargin : (∑ i ∈ s.erase e \ U,c i) ≤ ((v e).re+∑ i ∈ U,min 0 (v i).re)^2) :
    0<(∑ i ∈ t,v i).re := by
  have hv : v e≠0 := by intro h; simp [h] at hd
  let rem := t.erase e \ U
  let exc := t.erase e ∩ U
  have hs : rem⊆s.erase e \ U := by
    intro i hi
    simp only [rem,Finset.mem_sdiff,Finset.mem_erase] at hi ⊢
    exact ⟨⟨hi.1.1,ht hi.1.2⟩,hi.2⟩
  have hsub : rem⊆s.erase e := hs.trans Finset.sdiff_subset
  have hcap : (∑ i ∈ rem,c i)≤((v e).re+∑ i ∈ U,min 0 (v i).re)^2 :=
    le_trans (Finset.sum_le_sum_of_subset_of_nonneg hs
      (fun i hi _ => (hc i (Finset.mem_of_mem_erase (Finset.mem_sdiff.mp hi).1)).le)) hmargin
  have hh := strict_weighted_bound s rem c v e he hc hv hnorm hsub _ (sq_pos_of_pos hm) hcap
  rw [Real.sqrt_sq hm.le] at hh
  have hl := real_sum_lower rem v
  have hx : (∑ i ∈ U,min 0 (v i).re)≤∑ i ∈ exc,min 0 (v i).re := by
    have hh := Finset.sum_le_sum_of_subset_of_nonneg (f:=fun i => -(min 0 (v i).re))
      (show exc⊆U from Finset.inter_subset_right) (fun i _ _ => neg_nonneg.mpr (min_le_left _ _))
    simpa [Finset.sum_neg_distrib] using hh
  have hx' := negative_only_lower exc v
  have hsum := congrArg Complex.re (Finset.sum_erase_add t v het)
  simp only [Complex.add_re] at hsum
  have heq : rem∪exc=t.erase e := by
    ext i
    simp [rem,exc]
    tauto
  have hdis : Disjoint rem exc := by
    apply Finset.disjoint_left.mpr
    intro i hi hj
    exact (Finset.mem_sdiff.mp hi).2 (Finset.mem_inter.mp hj).2
  have hparts : (∑ i ∈ rem,v i)+(∑ i ∈ exc,v i)=∑ i ∈ t.erase e,v i := by rw [←Finset.sum_union hdis,heq]
  have hp := congrArg Complex.re hparts
  simp only [Complex.add_re] at hp
  linarith

omit [DecidableEq ι] in
theorem grouped_sum {κ : Type*} [DecidableEq κ] [Fintype κ] (s : Finset ι)
    (ty : ι → κ) (f : κ → ℝ) :
    ∑ i ∈ s, f (ty i) = ∑ j, ((s.filter (fun i => ty i=j)).card:ℝ)*f j := by
  classical
  rw [←Finset.sum_fiberwise s ty (fun i => f (ty i))]
  apply Finset.sum_congr rfl
  intro j _
  calc
    _ = ∑ i ∈ s.filter (fun i => ty i=j), f j := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [(Finset.mem_filter.mp hi).2]
    _ = _ := by simp [nsmul_eq_mul]
omit [DecidableEq ι] in
theorem grouped_table_sum (s : Finset ι) (n : ℕ) (ty : ι → Fin n) (f c : List ℝ)
    (hf : f.length=n) (hc : c.length=n)
    (hcount : ∀ j : Fin n, ((s.filter (fun i => ty i=j)).card:ℝ)=c[j.val]!) :
    ∑ i ∈ s, f[(ty i).val]! = (List.zipWith (·*·) c f).sum := by
  rw [grouped_sum s ty (fun j => f[j.val]!)]
  simp only [hcount]
  rw [←List.sum_ofFn]
  congr 1
  apply List.ext_getElem?
  intro i
  rw [List.getElem?_ofFn,List.getElem?_zipWith]
  by_cases hi : i<n
  · rw [dif_pos hi,List.getElem?_eq_getElem (by omega : i<c.length),
      List.getElem?_eq_getElem (by omega : i<f.length)]
    simp [getElem!_pos c i (by omega : i<c.length),getElem!_pos f i (by omega : i<f.length)]
  · rw [dif_neg hi,List.getElem?_eq_none (by omega : c.length ≤ i)]
theorem grouped_centralizer_bound (s t : Finset ι) (e u : ι) (n : ℕ) (ty : ι → Fin n)
    (central counts : List ℝ) (c : ι → ℝ) (v : ι → ℂ)
    (hcl : central.length=n) (hnl : counts.length=n)
    (hcount : ∀ j : Fin n, ((((s.erase e).erase u).filter (fun i => ty i=j)).card:ℝ)=counts[j.val]!)
    (hcentral : ∀ i ∈ (s.erase e).erase u, c i=central[(ty i).val]!)
    (he : e∈s) (ht : t⊆s) (het : e∈t) (heu : e≠u)
    (hc : ∀ i∈s, 0<c i) (hd : 0<(v e).re)
    (hnorm : (∑ i ∈ s, ‖v i‖^2/c i)=1)
    (hm : 0<(v e).re+min 0 (v u).re)
    (hmargin : (List.zipWith (·*·) counts central).sum ≤ ((v e).re+min 0 (v u).re)^2) :
    0<(∑ i ∈ t,v i).re := by
  apply row_one_exception s t c v e u he ht het heu hc hd hnorm hm
  have hh : (∑ i ∈ (s.erase e).erase u,c i) = ∑ i ∈ (s.erase e).erase u, central[(ty i).val]! :=
    Finset.sum_congr rfl hcentral
  rw [hh,grouped_table_sum _ n ty central counts hcl hnl hcount]
  exact hmargin
def SEven (q : ℝ) := 2*q^12+q^11+3*q^10+2*q^9+q^8-q^7+3*q^6-q^5+7*q^4-q+1
def SOdd (q : ℝ) := 3*q^12+q^11+2*q^10+2*q^9+q^8-q^7+2*q^6-q^5+8*q^4-q+1
def HighGood (S d v : ℝ) : Prop := 0<d+min 0 v ∧ S≤(d+min 0 v)^2

theorem highEven3 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) (q^3 * (q + 1)^2 * (q^4 - q^2 + 1) * 1/2) ((q^3 * (-q^3 + 2 * q + 1) * 1/2) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0 ≥ (((2+t)^3 * (-(2+t)^3 + 2 * (2+t) + 1) * 1/2) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven4 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) (q^3 * (q^3 + 1)^2 * 1/2) ((q^3 * (q^3 + 1) * 1/2) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤(((2+t)^3 * ((2+t)^3 + 1) * 1/2) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven5 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) (q^3 * (q^3 - 1)^2 * 1/2) ((q^3 * (-q^3 + 1) * 1/2) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0 ≥ (((2+t)^3 * (-(2+t)^3 + 1) * 1/2) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven6 (q : ℝ) (hq : 3≤q) : HighGood (SEven q) (q^3 * (q - 1)^2 * (q^4 - q^2 + 1) * 1/2) ((q^3 * (q^3 - 2 * q + 1) * 1/2) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤(((3+t)^3 * ((3+t)^3 - 2 * (3+t) + 1) * 1/2) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven7 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) (q^7 * (q^4 - q^2 + 1)) ((q^7) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤(((2+t)^7) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven8 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) (q^12) ((0)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  simp only [min_self]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven9 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) ((q + 1) * (q^2 + q + 1) * (q^2 - q + 1) * (q^4 - q^2 + 1)) ((q^4 + q + 1) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤(((2+t)^4 + (2+t) + 1) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven10 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) (q^3 * (q + 1) * (q^2 - q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1)) ((q^3 * (q^4 + q + 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤(((2+t)^3 * ((2+t)^4 + (2+t) + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven11 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) ((q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2) (((q + 1) * (q^2 - q + 1) * (q^3 - q + 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤((((2+t) + 1) * ((2+t)^2 - (2+t) + 1) * ((2+t)^3 - (2+t) + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven12 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) (q * (q^4 - q^2 + 1) * (q + 1)^2 * (q^2 - q + 1)^2) ((q * (q + 1) * (q^2 - q + 1) * (q^3 - q^2 + 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤(((2+t) * ((2+t) + 1) * ((2+t)^2 - (2+t) + 1) * ((2+t)^3 - (2+t)^2 + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven13 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) (q^3 * (q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2) ((-q^3 * (q - 1) * (q + 1) * (q^2 - q + 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0 ≥ ((-(2+t)^3 * ((2+t) - 1) * ((2+t) + 1) * ((2+t)^2 - (2+t) + 1)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven14 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) ((q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2) (((q + 1) * (q^2 - q + 1) * (q^4 + 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤((((2+t) + 1) * ((2+t)^2 - (2+t) + 1) * ((2+t)^4 + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven15 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) (q * (q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2) ((q * (q + 1) * (q^2 - q + 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤(((2+t) * ((2+t) + 1) * ((2+t)^2 - (2+t) + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven16 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) ((q^2 + q + 1) * (q^4 - q^2 + 1) * (q + 1)^2 * (q^2 - q + 1)^2) (((q + 1) * (q^2 - q + 1) * (q^4 + q + 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤((((2+t) + 1) * ((2+t)^2 - (2+t) + 1) * ((2+t)^4 + (2+t) + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven17 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) ((q - 1) * (q^2 + q + 1) * (q^2 - q + 1) * (q^4 - q^2 + 1)) ((-q^4 + q - 1) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0 ≥ ((-(2+t)^4 + (2+t) - 1) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven18 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) (q^3 * (q - 1) * (q^2 - q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1)) ((-q^3 * (q^4 - q + 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0 ≥ ((-(2+t)^3 * ((2+t)^4 - (2+t) + 1)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven19 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) ((q - 1) * (q + 1) * (q^2 + q + 1) * (q^2 - q + 1)^2 * (q^4 - q^2 + 1)) ((-q^7 - q^3 + q - 1) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0 ≥ ((-(2+t)^7 - (2+t)^3 + (2+t) - 1) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven20 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) ((q - 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2) ((-(q - 1) * (q^2 + q + 1) * (q^3 - q - 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0 ≥ ((-((2+t) - 1) * ((2+t)^2 + (2+t) + 1) * ((2+t)^3 - (2+t) - 1)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven21 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) (q * (q^4 - q^2 + 1) * (q - 1)^2 * (q^2 + q + 1)^2) ((q * (q - 1) * (q^2 + q + 1) * (q^3 + q^2 - 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤(((2+t) * ((2+t) - 1) * ((2+t)^2 + (2+t) + 1) * ((2+t)^3 + (2+t)^2 - 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven22 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) (q^3 * (q - 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2) ((q^3 * (q - 1) * (q + 1) * (q^2 + q + 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤(((2+t)^3 * ((2+t) - 1) * ((2+t) + 1) * ((2+t)^2 + (2+t) + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven23 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) ((q - 1) * (q^2 - q + 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2) (((q - 1) * (q^2 + q + 1) * (q^4 + 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤((((2+t) - 1) * ((2+t)^2 + (2+t) + 1) * ((2+t)^4 + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven24 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) (q * (q - 1) * (q^2 - q + 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2) ((q * (q - 1) * (q^2 + q + 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤(((2+t) * ((2+t) - 1) * ((2+t)^2 + (2+t) + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven25 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) ((q - 1) * (q + 1) * (q^2 + q + 1)^2 * (q^2 - q + 1) * (q^4 - q^2 + 1)) ((q^7 + q^3 - q - 1) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤(((2+t)^7 + (2+t)^3 - (2+t) - 1) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven26 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) ((q - 1)^2 * (q + 1)^2 * (q^2 - q + 1)^2 * (q^4 - q^2 + 1)) ((-(q - 1) * (q + 1) * (q^2 - q + 1) * (2 * q^3 - q^2 - q + 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0 ≥ ((-((2+t) - 1) * ((2+t) + 1) * ((2+t)^2 - (2+t) + 1) * (2 * (2+t)^3 - (2+t)^2 - (2+t) + 1)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven27 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) ((q - 1)^2 * (q + 1)^2 * (q^2 + q + 1)^2 * (q^4 - q^2 + 1)) (((q - 1) * (q + 1) * (q^2 + q + 1) * (2 * q^3 + q^2 - q - 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0≤((((2+t) - 1) * ((2+t) + 1) * ((2+t)^2 + (2+t) + 1) * (2 * (2+t)^3 + (2+t)^2 - (2+t) - 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven28 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) ((q - 1)^2 * (q + 1)^2 * (q^2 + q + 1)^2 * (q^2 - q + 1)^2) ((-q^6 + 1) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0 ≥ ((-(2+t)^6 + 1) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highEven29 (q : ℝ) (hq : 2≤q) : HighGood (SEven q) ((q^2 - q + 1) * (q^4 - q^2 + 1) * (q - 1)^2 * (q^2 + q + 1)^2) ((-(q - 1) * (q^2 + q + 1) * (q^4 - q + 1)) * (1)) := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SEven
  have hv : 0 ≥ ((-((2+t) - 1) * ((2+t)^2 + (2+t) + 1) * ((2+t)^4 - (2+t) + 1)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd3 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^3 * (q + 1)^2 * (q^4 - q^2 + 1) * 1/2) ((q^3 * (-q^3 + 2 * q + 1) * 1/2) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0 ≥ (((3+t)^3 * (-(3+t)^3 + 2 * (3+t) + 1) * 1/2) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd4 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^3 * (q^3 + 1)^2 * 1/2) ((q^3 * (q^3 + 1) * 1/2) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t)^3 * ((3+t)^3 + 1) * 1/2) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd5 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^3 * (q^3 - 1)^2 * 1/2) ((q^3 * (-q^3 + 1) * 1/2) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0 ≥ (((3+t)^3 * (-(3+t)^3 + 1) * 1/2) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd6 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^3 * (q - 1)^2 * (q^4 - q^2 + 1) * 1/2) ((q^3 * (q^3 - 2 * q + 1) * 1/2) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t)^3 * ((3+t)^3 - 2 * (3+t) + 1) * 1/2) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd7 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^11 - q^9 + q^7) ((q^7) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t)^7) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd8 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^12) ((0)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  simp only [min_self]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd9 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^8 + q^4 + 1) ((q^4 + 1) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t)^4 + 1) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd10 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^9 + q^5 + q) ((q) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd11 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^11 + q^7 + q^3) ((q^7 + q^3) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t)^7 + (3+t)^3) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd12 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^12 + q^8 + q^4) ((q^4) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t)^4) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd13 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) ((q + 1) * (q^2 + q + 1) * (q^2 - q + 1) * (q^4 - q^2 + 1)) ((q^4 + q + 1) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t)^4 + (3+t) + 1) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd14 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^3 * (q + 1) * (q^2 - q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1)) ((q^3 * (q^4 + q + 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t)^3 * ((3+t)^4 + (3+t) + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd15 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) ((q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2) (((q + 1) * (q^2 - q + 1) * (q^3 - q + 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤((((3+t) + 1) * ((3+t)^2 - (3+t) + 1) * ((3+t)^3 - (3+t) + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd16 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q * (q^4 - q^2 + 1) * (q + 1)^2 * (q^2 - q + 1)^2) ((q * (q + 1) * (q^2 - q + 1) * (q^3 - q^2 + 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t) * ((3+t) + 1) * ((3+t)^2 - (3+t) + 1) * ((3+t)^3 - (3+t)^2 + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd17 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^3 * (q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2) ((-q^3 * (q - 1) * (q + 1) * (q^2 - q + 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0 ≥ ((-(3+t)^3 * ((3+t) - 1) * ((3+t) + 1) * ((3+t)^2 - (3+t) + 1)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd18 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) ((q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2) (((q + 1) * (q^2 - q + 1) * (q^4 + 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤((((3+t) + 1) * ((3+t)^2 - (3+t) + 1) * ((3+t)^4 + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd19 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q * (q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1) * (q^2 - q + 1)^2) ((q * (q + 1) * (q^2 - q + 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t) * ((3+t) + 1) * ((3+t)^2 - (3+t) + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd20 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) ((q^2 + q + 1) * (q^4 - q^2 + 1) * (q + 1)^2 * (q^2 - q + 1)^2) (((q + 1) * (q^2 - q + 1) * (q^4 + q + 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤((((3+t) + 1) * ((3+t)^2 - (3+t) + 1) * ((3+t)^4 + (3+t) + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd21 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) ((q - 1) * (q^2 + q + 1) * (q^2 - q + 1) * (q^4 - q^2 + 1)) ((-q^4 + q - 1) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0 ≥ ((-(3+t)^4 + (3+t) - 1) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd22 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^3 * (q - 1) * (q^2 - q + 1) * (q^2 + q + 1) * (q^4 - q^2 + 1)) ((-q^3 * (q^4 - q + 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0 ≥ ((-(3+t)^3 * ((3+t)^4 - (3+t) + 1)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd23 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) ((q^4 - q^2 + 1) * (q^2 - q + 1)^2 * (q + 1) * (q^2 + q + 1) * (q - 1)) ((-q^7 - q^3 + q - 1) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0 ≥ ((-(3+t)^7 - (3+t)^3 + (3+t) - 1) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd24 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) ((q - 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2) ((-(q - 1) * (q^2 + q + 1) * (q^3 - q - 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0 ≥ ((-((3+t) - 1) * ((3+t)^2 + (3+t) + 1) * ((3+t)^3 - (3+t) - 1)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd25 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q * (q^4 - q^2 + 1) * (q - 1)^2 * (q^2 + q + 1)^2) ((q * (q - 1) * (q^2 + q + 1) * (q^3 + q^2 - 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t) * ((3+t) - 1) * ((3+t)^2 + (3+t) + 1) * ((3+t)^3 + (3+t)^2 - 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd26 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q^3 * (q - 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2) ((q^3 * (q - 1) * (q + 1) * (q^2 + q + 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t)^3 * ((3+t) - 1) * ((3+t) + 1) * ((3+t)^2 + (3+t) + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd27 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) ((q - 1) * (q^2 - q + 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2) (((q - 1) * (q^2 + q + 1) * (q^4 + 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤((((3+t) - 1) * ((3+t)^2 + (3+t) + 1) * ((3+t)^4 + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd28 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) (q * (q - 1) * (q^2 - q + 1) * (q^4 - q^2 + 1) * (q^2 + q + 1)^2) ((q * (q - 1) * (q^2 + q + 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t) * ((3+t) - 1) * ((3+t)^2 + (3+t) + 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd29 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) ((q^4 - q^2 + 1) * (q^2 + q + 1)^2 * (q - 1) * (q^2 - q + 1) * (q + 1)) ((q^7 + q^3 - q - 1) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤(((3+t)^7 + (3+t)^3 - (3+t) - 1) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd30 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) ((q - 1)^2 * (q + 1)^2 * (q^2 - q + 1)^2 * (q^4 - q^2 + 1)) ((-(q - 1) * (q + 1) * (q^2 - q + 1) * (2 * q^3 - q^2 - q + 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0 ≥ ((-((3+t) - 1) * ((3+t) + 1) * ((3+t)^2 - (3+t) + 1) * (2 * (3+t)^3 - (3+t)^2 - (3+t) + 1)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd31 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) ((q - 1)^2 * (q + 1)^2 * (q^2 + q + 1)^2 * (q^4 - q^2 + 1)) (((q - 1) * (q + 1) * (q^2 + q + 1) * (2 * q^3 + q^2 - q - 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0≤((((3+t) - 1) * ((3+t) + 1) * ((3+t)^2 + (3+t) + 1) * (2 * (3+t)^3 + (3+t)^2 - (3+t) - 1)) * (1)) := by ring_nf; positivity
  rw [min_eq_left hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd32 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) ((q + 1)^2 * (q - 1)^2 * (q^2 - q + 1)^2 * (q^2 + q + 1)^2) ((-q^6 + 1) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0 ≥ ((-(3+t)^6 + 1) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
theorem highOdd33 (q : ℝ) (hq : 3≤q) : HighGood (SOdd q) ((q^2 - q + 1) * (q^4 - q^2 + 1) * (q - 1)^2 * (q^2 + q + 1)^2) ((-(q - 1) * (q^2 + q + 1) * (q^4 - q + 1)) * (1)) := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  unfold HighGood SOdd
  have hv : 0 ≥ ((-((3+t) - 1) * ((3+t)^2 + (3+t) + 1) * ((3+t)^4 - (3+t) + 1)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right hv]
  constructor
  · ring_nf; positivity
  · apply sub_nonneg.mp
    ring_nf; positivity
noncomputable def groupOrder (q : ℝ) := q^12*(q^8+q^4+1)*(q^6-1)*(q^2-1)
noncomputable def lenEven (q : ℝ) : List ℝ := [
  1,
  (q^2 - 1) * (q^8 + q^4 + 1),
  q^2 * (q^6 - 1) * (q^8 + q^4 + 1),
  q^4 * (q^8 + q^4 + 1) * (q^2 - 1)^2 * (q^2 - q + 1) * 1/2,
  q^4 * (q^8 + q^4 + 1) * (q^2 - 1)^2 * (q^2 + q + 1) * 1/2,
  q^6 * (q^2 - 1) * (q^6 - 1) * (q^8 + q^4 + 1),
  q^8 * (q^2 - 1) * (q^6 - 1) * (q^8 + q^4 + 1) * 1/2,
  q^8 * (q^2 - 1) * (q^6 - 1) * (q^8 + q^4 + 1) * 1/2,
  q^9 * (q + 1) * (q^8 + q^4 + 1),
  q^9 * (q + 1) * (q^6 - 1) * (q^8 + q^4 + 1),
  q^9 * (q^3 + 1) * (q^2 - q + 1) * (q^4 - q^2 + 1),
  q^9 * (q^2 - 1) * (q^3 + 1) * (q^8 + q^4 + 1),
  q^10 * (q^2 - 1) * (q - 1) * (q^3 + 1) * (q^8 + q^4 + 1),
  q^11 * (q^3 + 1) * (q^8 + q^4 + 1),
  q^11 * (q^3 + 1) * (q^2 - 1) * (q^8 + q^4 + 1),
  q^12 * (q + 1) * (q^3 + 1) * (q^8 + q^4 + 1),
  q^9 * (q - 1) * (q^8 + q^4 + 1),
  q^9 * (q - 1) * (q^6 - 1) * (q^8 + q^4 + 1),
  q^12 * (q - 1) * (q^3 + 1) * (q^8 + q^4 + 1),
  q^9 * (q^3 - 1) * (q^2 + q + 1) * (q^4 - q^2 + 1),
  q^9 * (q^2 - 1) * (q^3 - 1) * (q^8 + q^4 + 1),
  q^10 * (q^2 - 1) * (q^3 - 1) * (q + 1) * (q^8 + q^4 + 1),
  q^11 * (q^3 - 1) * (q^8 + q^4 + 1),
  q^11 * (q^2 - 1) * (q^3 - 1) * (q^8 + q^4 + 1),
  q^12 * (q + 1) * (q^3 - 1) * (q^8 + q^4 + 1),
  q^12 * (q^2 - 1) * (q - 1) * (q^3 + 1) * (q^2 - q + 1) * (q^4 - q^2 + 1),
  q^12 * (q^2 - 1) * (q + 1) * (q^3 - 1) * (q^2 + q + 1) * (q^4 - q^2 + 1),
  q^12 * (q^2 - 1) * (q^6 - 1) * (q^4 + q^2 + 1),
  q^12 * (q - 1) * (q^3 - 1) * (q^8 + q^4 + 1)]
noncomputable def centEven (q : ℝ) : List ℝ := [
  q^12*(q - 1)^2*(q + 1)^2*(q^2 - q + 1)^2*(q^2 + q + 1)^2*(q^4 - q^2 + 1),
  q^12*(q - 1)*(q + 1)*(q^2 - q + 1)*(q^2 + q + 1),
  q^10*(q - 1)*(q + 1),
  2*q^8*(q^2 + q + 1),
  2*q^8*(q^2 - q + 1),
  q^6,
  2*q^4,
  2*q^4,
  q^3*(q - 1)^2*(q + 1)*(q^2 - q + 1)*(q^2 + q + 1),
  q^3*(q - 1),
  q^3*(q - 1)^2*(q + 1)*(q^2 + q + 1)^2,
  q^3*(q - 1)*(q^2 + q + 1),
  q^2*(q^2 + q + 1),
  q*(q - 1)^2*(q + 1)*(q^2 + q + 1),
  q*(q - 1)*(q^2 + q + 1),
  (q - 1)^2*(q^2 + q + 1),
  q^3*(q - 1)*(q + 1)^2*(q^2 - q + 1)*(q^2 + q + 1),
  q^3*(q + 1),
  (q - 1)*(q + 1)*(q^2 + q + 1),
  q^3*(q - 1)*(q + 1)^2*(q^2 - q + 1)^2,
  q^3*(q + 1)*(q^2 - q + 1),
  q^2*(q^2 - q + 1),
  q*(q - 1)*(q + 1)^2*(q^2 - q + 1),
  q*(q + 1)*(q^2 - q + 1),
  (q - 1)*(q + 1)*(q^2 - q + 1),
  (q^2 + q + 1)^2,
  (q^2 - q + 1)^2,
  q^4 - q^2 + 1,
  (q + 1)^2*(q^2 - q + 1)]
noncomputable def countEven (q : ℝ) : List ℝ := [
  1,
  1,
  1,
  1,
  1,
  1,
  1,
  1,
  1/2 * ((1)*(((q - 2))-(1)+1)),
  1/2 * ((1)*(((q - 2))-(1)+1)),
  1/2 * ((1)*((q^2 + q)-(1)+1)),
  1/2 * ((1)*((q^2 + q)-(1)+1)),
  1/2 * ((1)*((q^2 + q)-(1)+1)),
  1/2 * ((1)*((q^3 - 2)-(1)+1)) - 1/2 * ((1)*((q^2 + q)-(1)+1)),
  1/2 * ((1)*((q^3 - 2)-(1)+1)) - 1/2 * ((1)*((q^2 + q)-(1)+1)),
  1/12 * (((1)*((q^3 - 2)-(0)+1))*((q - 2)-(0)+1)) - 1/4 * ((1)*((q^3 - 2)-(0)+1)) + 1/6 * ((1)*((q^2 + q)-(0)+1)) - 1/4 * ((1)*((q - 2)-(1)+1)),
  1/2 * ((1)*((q)-(1)+1)),
  1/2 * ((1)*((q)-(1)+1)),
  1/4 * ((1)*((q^4 + q^3 - q - 2)-(0)+1)) - 1/4 * ((1)*((q^3 - 2)-(0)+1)) - 1/4 * ((1)*((q)-(0)+1)) + 1/4 * (1),
  1/2 * ((1)*((q^2 - q)-(1)+1)),
  1/2 * ((1)*((q^2 - q)-(1)+1)),
  1/2 * ((1)*((q^2 - q)-(1)+1)),
  1/2 * ((1)*((q^3)-(0)+1)) - 1/2 * ((1)*((q^2 - q)-(0)+1)),
  1/2 * ((1)*((q^3)-(0)+1)) - 1/2 * ((1)*((q^2 - q)-(0)+1)),
  1/4 * ((1)*((q^4 - q^3 + q - 2)-(0)+1)) - 1/4 * ((1)*((q^3)-(0)+1)) - 1/4 * ((1)*((q - 2)-(0)+1)) + 1/4 * (1),
  1/24 * (((1)*((q^2 + q)-(0)+1))*((q^2 + q)-(0)+1)) - 1/6 * ((1)*((q^2 + q)-(0)+1)) + 1/8 * (1),
  1/24 * (((1)*((q^2 - q)-(0)+1))*((q^2 - q)-(0)+1)) - 1/6 * ((1)*((q^2 - q)-(0)+1)) + 1/8 * (1),
  1/4 * ((1)*((q^4 - q^2)-(1)+1)),
  1/12 * (((1)*((q^3)-(0)+1))*((q)-(1)+1)) - 1/4 * ((1)*((q)-(0)+1)) - 1/12 * ((1)*((q^3)-(0)+1)) - 1/12 * ((1)*((q^3)-(0)+1)) + 1/6 * ((1)*((q^2 - q)-(0)+1)) + 1/4 * (1)]
noncomputable def lowEven (q : ℝ) : List ℝ := [
  (q * (q^4 - q^2 + 1)) * (1),
  (-q^3 + q) * (1),
  (q) * (1),
  (q^2 + q) * (1),
  (-q^2 + q) * (1),
  (q) * (1),
  (0),
  (0),
  (1),
  (1),
  (q^2 + q - 1) * (1),
  (q - 1) * (1),
  -(1),
  (q) * (1),
  (0),
  (1),
  -(1),
  -(1),
  -(1),
  (-q^2 + q + 1) * (1),
  (q + 1) * (1),
  (1),
  (q) * (1),
  (0),
  (1),
  (-2) * (1),
  (2) * (1),
  (0),
  -(1)]
noncomputable def row6Even (q : ℝ) : List ℝ := [
  (q^3 * (q - 1)^2 * (q^4 - q^2 + 1) * 1/2) * (1),
  (q^3 * (q^3 - 2 * q + 1) * 1/2) * (1),
  (q^3 * (-q + 1) * 1/2) * (1),
  (q^3) * (1),
  (0),
  (0),
  (-q^2 * 1/2) * (1),
  (q^2 * 1/2) * (1),
  (0),
  (0),
  (q^3 - q^2 - q + 1) * (1),
  (-q + 1) * (1),
  (1),
  (0),
  (0),
  (0),
  (q^3 - 1) * (1),
  -(1),
  (0),
  (-q^2 + q) * (1),
  (q) * (1),
  (0),
  (q - 1) * (1),
  -(1),
  (0),
  (3) * (1),
  (1),
  (0),
  (-2) * (1)]
theorem typeEvenMass (q : ℝ) : (List.zipWith (·*·) (lenEven q) (countEven q)).sum=groupOrder q := by
  simp only [lenEven,countEven,List.zipWith_cons_cons,List.zipWith_nil_left,List.sum_cons,List.sum_nil,groupOrder]
  ring
theorem classEvenCount (q : ℝ) : (countEven q).sum=q^4+q^3+q^2+q+5 := by
  simp only [countEven,List.sum_cons,List.sum_nil]
  ring
theorem centralizerEvenMass (q : ℝ) :
    (List.zipWith (·*·) ((centEven q).drop 2) ((countEven q).drop 2)).sum=SEven q := by
  simp only [centEven,countEven,List.drop_succ_cons,List.drop_zero,List.zipWith_cons_cons,List.zipWith_nil_left,List.sum_cons,List.sum_nil,SEven]
  ring
theorem centralizerEvenIdentity (q : ℝ) : ∀ p ∈ List.zip (lenEven q) (centEven q),
    p.1*p.2=groupOrder q := by
  simp only [lenEven,centEven,List.zip_cons_cons,List.zip_nil_left,List.mem_cons,List.not_mem_nil,or_false]
  intro p hp
  rcases hp with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp only [groupOrder] <;> ring
theorem lowEvenMargin (q : ℝ) (hq : 2≤q) :
    ((q * (q^4 - q^2 + 1)) * (1))+
      (List.zipWith (fun v n => min 0 v*n) ((lowEven q).drop 1) ((countEven q).drop 1)).sum=
      q^5-11*q^4/12-q^3-19*q^2/12+2*q := by
  let t := q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  simp only [lowEven,countEven,List.drop_succ_cons,List.drop_zero,List.zipWith_cons_cons,List.zipWith_nil_left,List.sum_cons,List.sum_nil]
  have h0 : 0 ≥ ((-(2+t)^3 + (2+t)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right h0]
  have h1 : 0≤(((2+t)) * (1)) := by ring_nf; positivity
  rw [min_eq_left h1]
  have h2 : 0≤(((2+t)^2 + (2+t)) * (1)) := by ring_nf; positivity
  rw [min_eq_left h2]
  have h3 : 0 ≥ ((-(2+t)^2 + (2+t)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right h3]
  simp only [min_self]
  have h5 : 0≤((1):ℝ) := by norm_num
  rw [min_eq_left h5]
  have h6 : 0≤(((2+t)^2 + (2+t) - 1) * (1)) := by ring_nf; positivity
  rw [min_eq_left h6]
  have h7 : 0≤(((2+t) - 1) * (1)) := by ring_nf; positivity
  rw [min_eq_left h7]
  have h8 : 0 ≥ (-(1):ℝ) := by norm_num
  rw [min_eq_right h8]
  have h9 : 0 ≥ ((-(2+t)^2 + (2+t) + 1) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right h9]
  have h10 : 0≤(((2+t) + 1) * (1)) := by ring_nf; positivity
  rw [min_eq_left h10]
  have h11 : 0 ≥ ((-2) * (1):ℝ) := by norm_num
  rw [min_eq_right h11]
  have h12 : 0≤((2) * (1):ℝ) := by norm_num
  rw [min_eq_left h12]
  ring
theorem lowEvenPositive (q : ℝ) (hq : 2≤q) :
    0<((q * (q^4 - q^2 + 1)) * (1))+
      (List.zipWith (fun v n => min 0 v*n) ((lowEven q).drop 1) ((countEven q).drop 1)).sum := by
  rw [lowEvenMargin q hq]
  let t:=q-2
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=2+t := by dsimp [t]; ring
  rw [he]
  ring_nf
  positivity
noncomputable def lenOdd (q : ℝ) : List ℝ := [
  1,
  (q^2 - 1) * (q^8 + q^4 + 1),
  q^2 * (q^6 - 1) * (q^8 + q^4 + 1),
  q^4 * (q^8 + q^4 + 1) * (q^2 - 1)^2 * (q^2 - q + 1) * 1/2,
  q^4 * (q^8 + q^4 + 1) * (q^2 - 1)^2 * (q^2 + q + 1) * 1/2,
  q^6 * (q^2 - 1) * (q^6 - 1) * (q^8 + q^4 + 1),
  q^8 * (q^2 - 1) * (q^6 - 1) * (q^8 + q^4 + 1),
  q^8 * (q^8 + q^4 + 1),
  q^8 * (q^2 - 1) * (q^8 + q^4 + 1),
  q^8 * (q^6 - 1) * (q^8 + q^4 + 1),
  q^8 * (q^2 - 1) * (q^6 - 1) * (q^8 + q^4 + 1) * 1/2,
  q^8 * (q^2 - 1) * (q^6 - 1) * (q^8 + q^4 + 1) * 1/2,
  q^9 * (q + 1) * (q^8 + q^4 + 1),
  q^9 * (q + 1) * (q^6 - 1) * (q^8 + q^4 + 1),
  q^9 * (q^3 + 1) * (q^2 - q + 1) * (q^4 - q^2 + 1),
  q^9 * (q^2 - 1) * (q^3 + 1) * (q^8 + q^4 + 1),
  q^10 * (q^2 - 1) * (q - 1) * (q^3 + 1) * (q^8 + q^4 + 1),
  q^11 * (q^3 + 1) * (q^8 + q^4 + 1),
  q^11 * (q^3 + 1) * (q^2 - 1) * (q^8 + q^4 + 1),
  q^12 * (q + 1) * (q^3 + 1) * (q^8 + q^4 + 1),
  q^9 * (q - 1) * (q^8 + q^4 + 1),
  q^9 * (q - 1) * (q^6 - 1) * (q^8 + q^4 + 1),
  q^12 * (q - 1) * (q^3 + 1) * (q^8 + q^4 + 1),
  q^9 * (q^3 - 1) * (q^2 + q + 1) * (q^4 - q^2 + 1),
  q^9 * (q^2 - 1) * (q^3 - 1) * (q^8 + q^4 + 1),
  q^10 * (q^2 - 1) * (q^3 - 1) * (q + 1) * (q^8 + q^4 + 1),
  q^11 * (q^3 - 1) * (q^8 + q^4 + 1),
  q^11 * (q^2 - 1) * (q^3 - 1) * (q^8 + q^4 + 1),
  q^12 * (q + 1) * (q^3 - 1) * (q^8 + q^4 + 1),
  q^12 * (q^2 - 1) * (q - 1) * (q^3 + 1) * (q^2 - q + 1) * (q^4 - q^2 + 1),
  q^12 * (q^2 - 1) * (q + 1) * (q^3 - 1) * (q^2 + q + 1) * (q^4 - q^2 + 1),
  q^12 * (q^2 - 1) * (q^6 - 1) * (q^4 + q^2 + 1),
  q^12 * (q - 1) * (q^3 - 1) * (q^8 + q^4 + 1)]
noncomputable def centOdd (q : ℝ) : List ℝ := [
  q^12*(q - 1)^2*(q + 1)^2*(q^2 - q + 1)^2*(q^2 + q + 1)^2*(q^4 - q^2 + 1),
  q^12*(q - 1)*(q + 1)*(q^2 - q + 1)*(q^2 + q + 1),
  q^10*(q - 1)*(q + 1),
  2*q^8*(q^2 + q + 1),
  2*q^8*(q^2 - q + 1),
  q^6,
  q^4,
  q^4*(q - 1)^2*(q + 1)^2*(q^2 - q + 1)*(q^2 + q + 1),
  q^4*(q - 1)*(q + 1)*(q^2 - q + 1)*(q^2 + q + 1),
  q^4*(q - 1)*(q + 1),
  2*q^4,
  2*q^4,
  q^3*(q - 1)^2*(q + 1)*(q^2 - q + 1)*(q^2 + q + 1),
  q^3*(q - 1),
  q^3*(q - 1)^2*(q + 1)*(q^2 + q + 1)^2,
  q^3*(q - 1)*(q^2 + q + 1),
  q^2*(q^2 + q + 1),
  q*(q - 1)^2*(q + 1)*(q^2 + q + 1),
  q*(q - 1)*(q^2 + q + 1),
  (q - 1)^2*(q^2 + q + 1),
  q^3*(q - 1)*(q + 1)^2*(q^2 - q + 1)*(q^2 + q + 1),
  q^3*(q + 1),
  (q - 1)*(q + 1)*(q^2 + q + 1),
  q^3*(q - 1)*(q + 1)^2*(q^2 - q + 1)^2,
  q^3*(q + 1)*(q^2 - q + 1),
  q^2*(q^2 - q + 1),
  q*(q - 1)*(q + 1)^2*(q^2 - q + 1),
  q*(q + 1)*(q^2 - q + 1),
  (q - 1)*(q + 1)*(q^2 - q + 1),
  (q^2 + q + 1)^2,
  (q^2 - q + 1)^2,
  q^4 - q^2 + 1,
  (q + 1)^2*(q^2 - q + 1)]
noncomputable def countOdd (q : ℝ) : List ℝ := [
  1,
  1,
  1,
  1,
  1,
  1,
  1,
  1,
  1,
  1,
  1,
  1,
  1/2 * ((1)*(((q - 2))-(1)+1)) - 1/2 * (1),
  1/2 * ((1)*(((q - 2))-(1)+1)) - 1/2 * (1),
  1/2 * ((1)*((q^2 + q)-(1)+1)),
  1/2 * ((1)*((q^2 + q)-(1)+1)),
  1/2 * ((1)*((q^2 + q)-(1)+1)),
  1/2 * ((1)*((q^3 - 2)-(0)+1)) - 1/2 * ((1)*((q^2 + q)-(0)+1)) - 1/2 * (1),
  1/2 * ((1)*((q^3 - 2)-(0)+1)) - 1/2 * ((1)*((q^2 + q)-(0)+1)) - 1/2 * (1),
  1/12 * (((1)*((q^3 - 2)-(0)+1))*((q - 2)-(1)+1)) - 1/4 * ((1)*((q - 2)-(0)+1)) - 1/12 * ((1)*((q^3 - 2)-(0)+1)) - 1/12 * ((1)*((q^3 - 2)-(0)+1)) + 1/6 * ((1)*((q^2 + q)-(0)+1)) + 1/4 * (1) + 1/4 * (1),
  1/2 * ((1)*((q)-(1)+1)) - 1/2 * (1),
  1/2 * ((1)*((q)-(1)+1)) - 1/2 * (1),
  1/4 * ((1)*((q^4 + q^3 - q - 2)-(0)+1)) - 1/4 * ((1)*((q^3 - 2)-(0)+1)) - 1/4 * ((1)*((q)-(0)+1)) + 1/4 * (1) + 1/4 * (1),
  1/2 * ((1)*((q^2 - q)-(1)+1)),
  1/2 * ((1)*((q^2 - q)-(1)+1)),
  1/2 * ((1)*((q^2 - q)-(1)+1)),
  1/2 * ((1)*((q^3)-(0)+1)) - 1/2 * ((1)*((q^2 - q)-(0)+1)) - 1/2 * (1),
  1/2 * ((1)*((q^3)-(0)+1)) - 1/2 * ((1)*((q^2 - q)-(0)+1)) - 1/2 * (1),
  1/4 * ((1)*((q^4 - q^3 + q - 2)-(0)+1)) - 1/4 * ((1)*((q^3)-(0)+1)) - 1/4 * ((1)*((q - 2)-(0)+1)) + 1/4 * (1) + 1/4 * (1),
  1/24 * (((1)*((q^2 + q)-(0)+1))*((q^2 + q)-(0)+1)) - 1/6 * ((1)*((q^2 + q)-(0)+1)) + 1/8 * (1),
  1/24 * (((1)*((q^2 - q)-(0)+1))*((q^2 - q)-(0)+1)) - 1/6 * ((1)*((q^2 - q)-(0)+1)) + 1/8 * (1),
  1/4 * ((1)*((q^4 - q^2)-(1)+1)),
  1/12 * (((1)*((q^3)-(0)+1))*((q)-(1)+1)) - 1/4 * ((1)*((q)-(0)+1)) - 1/12 * ((1)*((q^3)-(0)+1)) - 1/12 * ((1)*((q^3)-(0)+1)) + 1/6 * ((1)*((q^2 - q)-(0)+1)) + 1/4 * (1) + 1/4 * (1)]
noncomputable def lowOdd (q : ℝ) : List ℝ := [
  (q^5 - q^3 + q) * (1),
  (-q^3 + q) * (1),
  (q) * (1),
  (q^2 + q) * (1),
  (-q^2 + q) * (1),
  (q) * (1),
  (0),
  (q) * (1),
  (0),
  (q) * (1),
  (0),
  (0),
  (1),
  (1),
  (q^2 + q - 1) * (1),
  (q - 1) * (1),
  -(1),
  (q) * (1),
  (0),
  (1),
  -(1),
  -(1),
  -(1),
  (-q^2 + q + 1) * (1),
  (q + 1) * (1),
  (1),
  (q) * (1),
  (0),
  (1),
  (-2) * (1),
  (2) * (1),
  (0),
  -(1)]
noncomputable def row6Odd (q : ℝ) : List ℝ := [
  (q^3 * (q - 1)^2 * (q^4 - q^2 + 1) * 1/2) * (1),
  (q^3 * (q^3 - 2 * q + 1) * 1/2) * (1),
  (q^3 * (-q + 1) * 1/2) * (1),
  (q^3) * (1),
  (0),
  (0),
  (0),
  ((-q^4 + q^3 + q - 1) * 1/2) * (1),
  ((q^3 - 1) * 1/2) * (1),
  ((q - 1) * 1/2) * (1),
  ((-q^2 - 1) * 1/2) * (1),
  ((q^2 - 1) * 1/2) * (1),
  (0),
  (0),
  (q^3 - q^2 - q + 1) * (1),
  (-q + 1) * (1),
  (1),
  (0),
  (0),
  (0),
  (q^3 - 1) * (1),
  -(1),
  (0),
  (-q^2 + q) * (1),
  (q) * (1),
  (0),
  (q - 1) * (1),
  -(1),
  (0),
  (3) * (1),
  (1),
  (0),
  (-2) * (1)]
theorem typeOddMass (q : ℝ) : (List.zipWith (·*·) (lenOdd q) (countOdd q)).sum=groupOrder q := by
  simp only [lenOdd,countOdd,List.zipWith_cons_cons,List.zipWith_nil_left,List.sum_cons,List.sum_nil,groupOrder]
  ring
theorem classOddCount (q : ℝ) : (countOdd q).sum=q^4+q^3+q^2+q+6 := by
  simp only [countOdd,List.sum_cons,List.sum_nil]
  ring
theorem centralizerOddMass (q : ℝ) :
    (List.zipWith (·*·) ((centOdd q).drop 2) ((countOdd q).drop 2)).sum=SOdd q := by
  simp only [centOdd,countOdd,List.drop_succ_cons,List.drop_zero,List.zipWith_cons_cons,List.zipWith_nil_left,List.sum_cons,List.sum_nil,SOdd]
  ring
theorem centralizerOddIdentity (q : ℝ) : ∀ p ∈ List.zip (lenOdd q) (centOdd q),
    p.1*p.2=groupOrder q := by
  simp only [lenOdd,centOdd,List.zip_cons_cons,List.zip_nil_left,List.mem_cons,List.not_mem_nil,or_false]
  intro p hp
  rcases hp with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp only [groupOrder] <;> ring
theorem lowOddMargin (q : ℝ) (hq : 3≤q) :
    ((q^5 - q^3 + q) * (1))+
      (List.zipWith (fun v n => min 0 v*n) ((lowOdd q).drop 1) ((countOdd q).drop 1)).sum=
      q^5-11*q^4/12-q^3-19*q^2/12+2*q+1/2 := by
  let t := q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  simp only [lowOdd,countOdd,List.drop_succ_cons,List.drop_zero,List.zipWith_cons_cons,List.zipWith_nil_left,List.sum_cons,List.sum_nil]
  have h0 : 0 ≥ ((-(3+t)^3 + (3+t)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right h0]
  have h1 : 0≤(((3+t)) * (1)) := by ring_nf; positivity
  rw [min_eq_left h1]
  have h2 : 0≤(((3+t)^2 + (3+t)) * (1)) := by ring_nf; positivity
  rw [min_eq_left h2]
  have h3 : 0 ≥ ((-(3+t)^2 + (3+t)) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right h3]
  simp only [min_self]
  have h5 : 0≤((1):ℝ) := by norm_num
  rw [min_eq_left h5]
  have h6 : 0≤(((3+t)^2 + (3+t) - 1) * (1)) := by ring_nf; positivity
  rw [min_eq_left h6]
  have h7 : 0≤(((3+t) - 1) * (1)) := by ring_nf; positivity
  rw [min_eq_left h7]
  have h8 : 0 ≥ (-(1):ℝ) := by norm_num
  rw [min_eq_right h8]
  have h9 : 0 ≥ ((-(3+t)^2 + (3+t) + 1) * (1)) := by apply neg_nonneg.mp; ring_nf; positivity
  rw [min_eq_right h9]
  have h10 : 0≤(((3+t) + 1) * (1)) := by ring_nf; positivity
  rw [min_eq_left h10]
  have h11 : 0 ≥ ((-2) * (1):ℝ) := by norm_num
  rw [min_eq_right h11]
  have h12 : 0≤((2) * (1):ℝ) := by norm_num
  rw [min_eq_left h12]
  ring
theorem lowOddPositive (q : ℝ) (hq : 3≤q) :
    0<((q^5 - q^3 + q) * (1))+
      (List.zipWith (fun v n => min 0 v*n) ((lowOdd q).drop 1) ((countOdd q).drop 1)).sum := by
  rw [lowOddMargin q hq]
  let t:=q-3
  have ht : 0≤t := by dsimp [t]; linarith
  have he : q=3+t := by dsimp [t]; ring
  rw [he]
  ring_nf
  positivity
theorem lowEvenRow6AtTwo : (52:ℝ)+
    (List.zipWith (fun v n => min 0 v*n) ((row6Even 2).drop 1) ((countEven 2).drop 1)).sum=37 := by
  norm_num [row6Even,countEven,List.zipWith]
end WeightedRows

#print axioms WeightedRows.weighted_cs
#print axioms WeightedRows.strict_remainder
#print axioms WeightedRows.strict_weighted_bound
#print axioms WeightedRows.real_sum_lower
#print axioms WeightedRows.row_dominance
#print axioms WeightedRows.row_one_exception
#print axioms WeightedRows.inversion_real
#print axioms WeightedRows.negative_only_lower
#print axioms WeightedRows.negative_subtotal_bound
#print axioms WeightedRows.row_exception_set
#print axioms WeightedRows.grouped_sum
#print axioms WeightedRows.grouped_table_sum
#print axioms WeightedRows.grouped_centralizer_bound
#print axioms WeightedRows.highEven3
#print axioms WeightedRows.highEven4
#print axioms WeightedRows.highEven5
#print axioms WeightedRows.highEven6
#print axioms WeightedRows.highEven7
#print axioms WeightedRows.highEven8
#print axioms WeightedRows.highEven9
#print axioms WeightedRows.highEven10
#print axioms WeightedRows.highEven11
#print axioms WeightedRows.highEven12
#print axioms WeightedRows.highEven13
#print axioms WeightedRows.highEven14
#print axioms WeightedRows.highEven15
#print axioms WeightedRows.highEven16
#print axioms WeightedRows.highEven17
#print axioms WeightedRows.highEven18
#print axioms WeightedRows.highEven19
#print axioms WeightedRows.highEven20
#print axioms WeightedRows.highEven21
#print axioms WeightedRows.highEven22
#print axioms WeightedRows.highEven23
#print axioms WeightedRows.highEven24
#print axioms WeightedRows.highEven25
#print axioms WeightedRows.highEven26
#print axioms WeightedRows.highEven27
#print axioms WeightedRows.highEven28
#print axioms WeightedRows.highEven29
#print axioms WeightedRows.highOdd3
#print axioms WeightedRows.highOdd4
#print axioms WeightedRows.highOdd5
#print axioms WeightedRows.highOdd6
#print axioms WeightedRows.highOdd7
#print axioms WeightedRows.highOdd8
#print axioms WeightedRows.highOdd9
#print axioms WeightedRows.highOdd10
#print axioms WeightedRows.highOdd11
#print axioms WeightedRows.highOdd12
#print axioms WeightedRows.highOdd13
#print axioms WeightedRows.highOdd14
#print axioms WeightedRows.highOdd15
#print axioms WeightedRows.highOdd16
#print axioms WeightedRows.highOdd17
#print axioms WeightedRows.highOdd18
#print axioms WeightedRows.highOdd19
#print axioms WeightedRows.highOdd20
#print axioms WeightedRows.highOdd21
#print axioms WeightedRows.highOdd22
#print axioms WeightedRows.highOdd23
#print axioms WeightedRows.highOdd24
#print axioms WeightedRows.highOdd25
#print axioms WeightedRows.highOdd26
#print axioms WeightedRows.highOdd27
#print axioms WeightedRows.highOdd28
#print axioms WeightedRows.highOdd29
#print axioms WeightedRows.highOdd30
#print axioms WeightedRows.highOdd31
#print axioms WeightedRows.highOdd32
#print axioms WeightedRows.highOdd33
#print axioms WeightedRows.typeEvenMass
#print axioms WeightedRows.classEvenCount
#print axioms WeightedRows.centralizerEvenMass
#print axioms WeightedRows.centralizerEvenIdentity
#print axioms WeightedRows.lowEvenMargin
#print axioms WeightedRows.lowEvenPositive
#print axioms WeightedRows.typeOddMass
#print axioms WeightedRows.classOddCount
#print axioms WeightedRows.centralizerOddMass
#print axioms WeightedRows.centralizerOddIdentity
#print axioms WeightedRows.lowOddMargin
#print axioms WeightedRows.lowOddPositive
#print axioms WeightedRows.lowEvenRow6AtTwo
