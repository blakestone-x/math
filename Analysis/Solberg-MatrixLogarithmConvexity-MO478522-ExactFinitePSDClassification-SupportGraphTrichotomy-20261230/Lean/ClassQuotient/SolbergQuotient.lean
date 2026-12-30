import SolbergMatrix

namespace SolbergQuotient
open Matrix Finset SolbergMatrix
variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

def agg (π : ι → κ) (x : ι → ℝ) (k : κ) : ℝ :=
  ∑ i ∈ univ.filter (fun i => π i=k), x i

def pull (π : ι → κ) (C : Matrix κ κ ℝ) : Matrix ι ι ℝ :=
  fun i j => C (π i) (π j)

omit [DecidableEq ι] in
theorem sum_by_fiber (π : ι → κ) (x : ι → ℝ) (f : κ → ℝ) :
    ∑ i, x i*f (π i) = ∑ k, agg π x k*f k := by
  rw [← Finset.sum_fiberwise_of_maps_to (t:=univ) (fun i _ => mem_univ (π i)) (fun i => x i*f (π i))]
  apply Finset.sum_congr rfl
  intro k hk
  unfold agg
  rw [Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i hi
  rw [(mem_filter.mp hi).2]

omit [DecidableEq ι] in
theorem pull_mulVec (π : ι → κ) (C : Matrix κ κ ℝ) (x : ι → ℝ) (i : ι) :
    (pull π C *ᵥ x) i=(C *ᵥ agg π x) (π i) := by
  unfold mulVec dotProduct pull
  calc
    _ = ∑ j,x j*C (π i) (π j) := by
      apply Finset.sum_congr rfl
      intro j hj; ring
    _ = ∑ k,agg π x k*C (π i) k := sum_by_fiber π x _
    _ = _ := by
      apply Finset.sum_congr rfl
      intro k hk; ring

omit [DecidableEq ι] in
theorem HQuad_pull (π : ι → κ) (C : Matrix κ κ ℝ) (x w : ι → ℝ) :
    HQuad (pull π C) x w=HQuad C (agg π x) (agg π w) := by
  unfold HQuad dotProduct
  simp_rw [pull_mulVec]
  rw [sum_by_fiber π w (fun k => (C *ᵥ agg π w) k/(C *ᵥ agg π x) k),
      sum_by_fiber π x (fun k => ((C *ᵥ agg π w) k/(C *ᵥ agg π x) k)^2)]

omit [DecidableEq ι] [Fintype κ] in
theorem agg_positive (π : ι → κ) (hs : Function.Surjective π) (x : ι → ℝ) (hx : ∀ i,0<x i) :
    ∀ k,0<agg π x k := by
  intro k
  obtain ⟨i,hi⟩ := hs k
  have hmm : i ∈ univ.filter (fun i => π i=k) := mem_filter.mpr ⟨mem_univ _,hi⟩
  have hh : x i≤agg π x k := Finset.single_le_sum (fun j _ => (hx j).le) hmm
  exact (hx i).trans_le hh

noncomputable def lift (π : ι → κ) (z : κ → ℝ) : ι → ℝ :=
  fun i => z (π i)/((univ.filter (fun j => π j=π i)).card : ℝ)

omit [DecidableEq ι] [Fintype κ] in
theorem agg_lift (π : ι → κ) (hs : Function.Surjective π) (z : κ → ℝ) : agg π (lift π z)=z := by
  funext k
  unfold agg
  obtain ⟨i,hi⟩ := hs k
  have hpos : 0<(univ.filter (fun j => π j=k)).card := Finset.card_pos.mpr ⟨i,mem_filter.mpr ⟨mem_univ _,hi⟩⟩
  have hh : ∀ j ∈ univ.filter (fun j => π j=k), lift π z j=z k/((univ.filter (fun j => π j=k)).card:ℝ) := by
    intro j hj
    unfold lift
    rw [(mem_filter.mp hj).2]
  rw [Finset.sum_congr rfl hh,Finset.sum_const,nsmul_eq_mul]
  field_simp [show ((univ.filter (fun j => π j=k)).card:ℝ)≠0 by exact_mod_cast hpos.ne']

omit [DecidableEq ι] [Fintype κ] in
theorem lift_positive (π : ι → κ) (z : κ → ℝ) (hz : ∀ k,0<z k) : ∀ i,0<lift π z i := by
  intro i
  apply div_pos (hz _)
  have hh : 0 < (univ.filter (fun j => π j=π i)).card := Finset.card_pos.mpr ⟨i,mem_filter.mpr ⟨mem_univ _,rfl⟩⟩
  exact_mod_cast hh

omit [DecidableEq ι] in
theorem quotient_hessian_iff (π : ι → κ) (hs : Function.Surjective π) (C : Matrix κ κ ℝ) :
    (∀ x : ι → ℝ, (∀ i,0<x i) → ∀ w,0≤HQuad (pull π C) x w) ↔
      (∀ x : κ → ℝ, (∀ k,0<x k) → ∀ w,0≤HQuad C x w) := by
  constructor
  · intro h x hx w
    have hh := h (lift π x) (lift_positive π x hx) (lift π w)
    rwa [HQuad_pull,agg_lift π hs x,agg_lift π hs w] at hh
  · intro h x hx w
    rw [HQuad_pull]
    exact h _ (agg_positive π hs x hx) _

section Canonical

variable (C : Matrix ι ι ℝ)

noncomputable def rows : Finset (ι → ℝ) := by
  classical
  exact univ.image (fun i => C i)

abbrev RowType := ↥(rows C)
noncomputable instance rowDecidableEq : DecidableEq (RowType C) := Classical.decEq _

noncomputable def rowMap (i : ι) : RowType C :=
  ⟨C i,by
    classical
    unfold rows
    exact mem_image.mpr ⟨i,mem_univ _,rfl⟩⟩

omit [DecidableEq ι] in
theorem rowMap_surjective : Function.Surjective (rowMap C) := by
  classical
  intro r
  have hr := r.property
  unfold rows at hr
  obtain ⟨i,hi,he⟩ := mem_image.mp hr
  exact ⟨i,Subtype.ext he⟩

noncomputable def rowRep (r : RowType C) : ι := Classical.choose (rowMap_surjective C r)

omit [DecidableEq ι] in
theorem rowRep_eq (r : RowType C) : C (rowRep C r)=r.val :=
  congrArg Subtype.val (Classical.choose_spec (rowMap_surjective C r))

noncomputable def reduced : Matrix (RowType C) (RowType C) ℝ :=
  fun r s => C (rowRep C r) (rowRep C s)

omit [DecidableEq ι] in
theorem reduced_entry (hC : Symm C) (r : RowType C) (i : ι) :
    reduced C r (rowMap C i) = r.val i := by
  unfold reduced
  rw [hC (rowRep C r) (rowRep C (rowMap C i))]
  rw [congrFun (rowRep_eq C (rowMap C i)) (rowRep C r)]
  change C i (rowRep C r)=r.val i
  rw [hC i (rowRep C r),congrFun (rowRep_eq C r) i]

omit [DecidableEq ι] in
theorem pull_reduced (hC : Symm C) : pull (rowMap C) (reduced C) = C := by
  ext i j
  exact reduced_entry C hC (rowMap C i) j

omit [DecidableEq ι] in
theorem reduced_distinct (hC : Symm C) (r s : RowType C)
    (h : ∀ t, reduced C r t=reduced C s t) : r=s := by
  apply Subtype.ext
  funext i
  rw [← reduced_entry C hC r i,← reduced_entry C hC s i]
  exact h (rowMap C i)

omit [DecidableEq ι] in
theorem reduced_symm (hC : Symm C) : Symm (reduced C) := fun i j => hC (rowRep C i) (rowRep C j)
omit [DecidableEq ι] in
theorem reduced_nonneg (hn : ∀ i j,0≤C i j) : ∀ r s,0≤reduced C r s := fun r s => hn (rowRep C r) (rowRep C s)
omit [DecidableEq ι] in
theorem reduced_diag (hd : ∀ i,0<C i i) : ∀ r,0<reduced C r r := fun r => hd (rowRep C r)

omit [DecidableEq ι] in
theorem exact_class_hessian (hC : Symm C) (hn : ∀ i j,0≤C i j) (hd : ∀ i,0<C i i) :
    (∀ x : ι → ℝ, (∀ i,0<x i) → ∀ w,0≤HQuad C x w) ↔
      ∃ B : Matrix (RowType C) (RowType C) ℝ,
        reduced C*B=1 ∧ B*reduced C=1 ∧ ∀ k,PSD (Column (reduced C) B k) := by
  conv_lhs => rw [← pull_reduced C hC]
  rw [quotient_hessian_iff (rowMap C) (rowMap_surjective C)]
  exact exact_distinct_row_hessian (reduced C) (reduced_symm C hC) (reduced_nonneg C hn)
    (reduced_diag C hd) (reduced_distinct C hC)

omit [DecidableEq ι] in
theorem strict_class_hessian (hC : Symm C) (hn : ∀ i j,0≤C i j) (hd : ∀ i,0<C i i)
    (hH : ∀ x : ι → ℝ, (∀ i,0<x i) → ∀ w,0≤HQuad C x w)
    (x w : ι → ℝ) (hx : ∀ i,0<x i) (hw : agg (rowMap C) w≠0) : 0<HQuad C x w := by
  obtain ⟨B,hCB,hBC,hcols⟩ := (exact_class_hessian C hC hn hd).mp hH
  have h := strict_hessian (reduced C) B
    (symmetric_inverse _ _ (reduced_symm C hC) hCB hBC) hCB hBC
    (reduced_nonneg C hn) (reduced_diag C hd) hcols (agg (rowMap C) x)
    (agg_positive (rowMap C) (rowMap_surjective C) x hx) (agg (rowMap C) w) hw
  rw [← HQuad_pull,pull_reduced C hC] at h
  exact h

omit [DecidableEq ι] in
theorem full_support_transitive (hC : Symm C) (hn : ∀ i j,0≤C i j) (hd : ∀ i,0<C i i)
    (hH : ∀ x : ι → ℝ, (∀ i,0<x i) → ∀ w,0≤HQuad C x w)
    (i j k : ι) (hij : 0<C i j) (hjk : 0<C j k) : 0<C i k := by
  obtain ⟨B,hCB,hBC,hcols⟩ := (exact_class_hessian C hC hn hd).mp hH
  have hi : reduced C (rowMap C i) (rowMap C j)=C i j := reduced_entry C hC (rowMap C i) j
  have hj : reduced C (rowMap C j) (rowMap C k)=C j k := reduced_entry C hC (rowMap C j) k
  have hk : reduced C (rowMap C i) (rowMap C k)=C i k := reduced_entry C hC (rowMap C i) k
  have h := support_transitive (reduced C) B hCB hBC
    (symmetric_inverse _ _ (reduced_symm C hC) hCB hBC)
    (reduced_nonneg C hn) (reduced_diag C hd) hcols
    (rowMap C i) (rowMap C j) (rowMap C k) (hi.symm ▸ hij) (hj.symm ▸ hjk)
  rwa [hk] at h
omit [DecidableEq ι] in
theorem HQuad_scale (x w : ι → ℝ) (t : ℝ) (ht : t≠0) :
    HQuad C (t • x) w=HQuad C x w/t := by
  unfold HQuad
  rw [mulVec_smul]
  have he : (fun i => (C *ᵥ w) i/(t • (C *ᵥ x)) i) =
      (1/t) • (fun i => (C *ᵥ w) i/(C *ᵥ x) i) := by
    funext i
    simp [Pi.smul_apply,smul_eq_mul,div_eq_mul_inv]
    ring
  rw [he,dotProduct_smul]
  have hsum : (∑ i, (t • x) i*(((1/t) • (fun j => (C *ᵥ w) j/(C *ᵥ x) j)) i)^2) =
      (∑ i,x i*((C *ᵥ w) i/(C *ᵥ x) i)^2)/t := by
    simp only [div_eq_mul_inv,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i hi
    simp only [Pi.smul_apply,smul_eq_mul]
    field_simp [ht]
  simp_rw [show ∀ i, (C *ᵥ w) i/(t • (C *ᵥ x)) i = ((1/t) • (fun j => (C *ᵥ w) j/(C *ᵥ x) j)) i from congrFun he]
  rw [hsum]
  simp only [smul_eq_mul]
  ring

theorem global_simplex_tangent_iff [Nonempty ι] (hC : Symm C)
    (hn : ∀ i j,0≤C i j) (hd : ∀ i,0<C i i) :
    (∀ x : ι → ℝ, (∀ i,0<x i) → (∑ i,x i=1) → ∀ w : ι → ℝ, (∑ i,w i=0) → 0≤HQuad C x w) ↔
      (∀ x : ι → ℝ, (∀ i,0<x i) → ∀ w,0≤HQuad C x w) := by
  constructor
  · intro h x hx w
    let s := ∑ i,x i
    have hs : 0<s := by
      obtain ⟨i⟩ := (inferInstance : Nonempty ι)
      have hh : x i≤s := Finset.single_le_sum (fun j _ => (hx j).le) (mem_univ i)
      exact (hx i).trans_le hh
    let z := (1/s : ℝ) • x
    have hz : ∀ i,0<z i := fun i => mul_pos (div_pos (by norm_num) hs) (hx i)
    have hsum : ∑ i,z i=1 := by
      simp only [z,Pi.smul_apply,smul_eq_mul,← Finset.mul_sum]
      change (1/s)*s=1
      field_simp [hs.ne']
    have hy := fun i => (positive_y C hn hd z hz i).ne'
    have HH := (simplex_tangent_iff C hC z hy hsum).mp (h z hz hsum) w
    have ht : (1/s : ℝ)≠0 := (div_pos (by norm_num) hs).ne'
    rw [show z=(1/s : ℝ) • x from rfl,HQuad_scale C x w (1/s) ht] at HH
    have hh := (le_div_iff₀ (div_pos (by norm_num) hs)).mp HH
    simpa using hh
  · intro h x hx _ w _
    exact h x hx w

theorem exact_simplex_class_hessian [Nonempty ι] (hC : Symm C) (hn : ∀ i j,0≤C i j)
    (hd : ∀ i,0<C i i) :
    (∀ x : ι → ℝ, (∀ i,0<x i) → (∑ i,x i=1) → ∀ w : ι → ℝ, (∑ i,w i=0) → 0≤HQuad C x w) ↔
      ∃ B : Matrix (RowType C) (RowType C) ℝ,
        reduced C*B=1 ∧ B*reduced C=1 ∧ ∀ k,PSD (Column (reduced C) B k) :=
  (global_simplex_tangent_iff C hC hn hd).trans (exact_class_hessian C hC hn hd)

end Canonical

end SolbergQuotient


#print axioms SolbergQuotient.sum_by_fiber
#print axioms SolbergQuotient.pull_mulVec
#print axioms SolbergQuotient.HQuad_pull
#print axioms SolbergQuotient.agg_positive
#print axioms SolbergQuotient.agg_lift
#print axioms SolbergQuotient.lift_positive
#print axioms SolbergQuotient.quotient_hessian_iff
#print axioms SolbergQuotient.rowMap_surjective
#print axioms SolbergQuotient.rowRep_eq
#print axioms SolbergQuotient.reduced_entry
#print axioms SolbergQuotient.pull_reduced
#print axioms SolbergQuotient.reduced_distinct
#print axioms SolbergQuotient.reduced_symm
#print axioms SolbergQuotient.reduced_nonneg
#print axioms SolbergQuotient.reduced_diag
#print axioms SolbergQuotient.exact_class_hessian
#print axioms SolbergQuotient.strict_class_hessian
#print axioms SolbergQuotient.full_support_transitive
#print axioms SolbergQuotient.HQuad_scale
#print axioms SolbergQuotient.global_simplex_tangent_iff
#print axioms SolbergQuotient.exact_simplex_class_hessian
