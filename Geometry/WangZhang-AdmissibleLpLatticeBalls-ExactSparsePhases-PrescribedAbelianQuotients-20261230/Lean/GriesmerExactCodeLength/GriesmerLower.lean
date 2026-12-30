import GriesmerAttain

namespace GriesmerAttain
open HongZhao
open scoped BigOperators
noncomputable section
open Finset

theorem ceil_le_iff (D q m : ℕ) (hq : 0<q) :
    ceilDiv D q≤m ↔ D≤m*q := by
  unfold ceilDiv
  rw [Nat.div_le_iff_le_mul hq]
  omega

theorem ceil_iterate (D q u : ℕ) (hq : 0<q) (hu : 0<u) :
    ceilDiv (ceilDiv D q) u=ceilDiv D (q*u) := by
  have h (m : ℕ) : ceilDiv (ceilDiv D q) u≤m ↔ ceilDiv D (q*u)≤m := by
    rw [ceil_le_iff _ _ _ hu,ceil_le_iff _ _ _ hq,ceil_le_iff _ _ _ (Nat.mul_pos hq hu)]
    rw [mul_assoc,mul_comm u q]
  exact le_antisymm ((h _).mpr le_rfl) ((h _).mp le_rfl)

theorem ceil_mono (D E q : ℕ) (hq : 0<q) (h : D≤E) :
    ceilDiv D q≤ceilDiv E q :=
  (ceil_le_iff _ _ _ hq).mpr (h.trans (ceil_mul_ge E q hq))

theorem griesmer_mono (r D E : ℕ) (h : D≤E) : griesmer r D≤griesmer r E := by
  unfold griesmer
  exact Finset.sum_le_sum (fun i _=>ceil_mono D E (2^i) (by positivity) h)

theorem griesmer_succ (r D : ℕ) :
    griesmer (r+1) D=D+griesmer r (ceilDiv D 2) := by
  unfold griesmer
  rw [Finset.sum_range_succ']
  simp only [pow_zero,ceilDiv,Nat.add_sub_cancel,Nat.div_one]
  rw [add_comm]
  congr 1
  apply Finset.sum_congr rfl
  intro i hi
  change ceilDiv D (2^(i+1))=ceilDiv (ceilDiv D 2) (2^i)
  rw [ceil_iterate D 2 (2^i) (by decide) (by positivity)]
  rw [pow_succ',mul_comm]

abbrev Off {N : ℕ} (w : Vec N) := {i : Fin N // w i=0}

theorem off_card {N : ℕ} (w : Vec N) : Fintype.card (Off w)=N-hamming w := by
  classical
  unfold Off
  have h:=Fintype.card_subtype_compl (fun i : Fin N=>w i≠0)
  simpa [Fintype.card_subtype,hamming] using h

def offEquiv {N : ℕ} (w : Vec N) : Fin (N-hamming w) ≃ Off w :=
  Fintype.equivOfCardEq (by rw [Fintype.card_fin,off_card])

def puncture {N : ℕ} (w : Vec N) : Vec N→ₗ[Bit] Vec (N-hamming w) where
  toFun x i := x (offEquiv w i).val
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem puncture_zero_iff {N : ℕ} (w x : Vec N) :
    puncture w x=0 ↔ ∀ i : Fin N,w i=0→x i=0 := by
  constructor
  · intro h i hi
    have hx := congrFun h ((offEquiv w).symm ⟨i,hi⟩)
    simpa [puncture] using hx
  · intro h
    funext i
    exact h _ (offEquiv w i).property

theorem puncture_self_zero {N : ℕ} (w : Vec N) : puncture w w=0 :=
  (puncture_zero_iff w w).mpr (fun _ h=>h)

theorem puncture_weight_formula {N : ℕ} (w x : Vec N) :
    hamming (puncture w x)=∑ i : Fin N,if w i=0 then (if x i≠0 then 1 else 0) else 0 := by
  classical
  unfold hamming
  rw [Finset.card_filter]
  calc
    _ = ∑ i : Off w,if x i.val≠0 then 1 else 0 := by
      exact Equiv.sum_comp (offEquiv w) (fun i : Off w=>if x i.val≠0 then (1:ℕ) else 0)
    _ = ∑ i∈(univ : Finset (Fin N)).filter (fun i=>w i=0),if x i≠0 then 1 else 0 := by
      symm
      apply Finset.sum_subtype
      intro i
      simp
    _ = _ := Finset.sum_filter _ _

theorem binary_weight_flip {N : ℕ} (w x : Vec N) :
    hamming x+hamming (x+w)=hamming w+2*hamming (puncture w x) := by
  rw [puncture_weight_formula]
  unfold hamming
  simp_rw [Finset.card_filter]
  rw [Finset.mul_sum,← Finset.sum_add_distrib,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  change (if x i≠0 then 1 else 0)+(if x i+w i≠0 then 1 else 0)=
      (if w i≠0 then 1 else 0)+2*(if w i=0 then (if x i≠0 then 1 else 0) else 0)
  generalize x i=a
  generalize w i=b
  fin_cases a <;> fin_cases b <;> decide

theorem puncture_support_subset {N : ℕ} (w x : Vec N) (h : puncture w x=0) :
    support x⊆support w := by
  intro i hi
  simp only [support,Finset.mem_filter,Finset.mem_univ,true_and] at hi ⊢
  intro hw
  exact hi ((puncture_zero_iff w x).mp h i hw)

theorem minimal_puncture_kernel {N : ℕ} (C : Submodule Bit (Vec N)) (w : Vec N)
    (_hw : w∈C) (hmin : ∀ x∈C,x≠0→hamming w≤hamming x) (x : Vec N) (hx : x∈C)
    (hz : puncture w x=0) : x=0 ∨ x=w := by
  by_cases h : x=0
  · exact Or.inl h
  · right
    have he : support x=support w :=
      Finset.eq_of_subset_of_card_le (puncture_support_subset w x hz) (hmin x hx h)
    rw [← incidence_support x,← incidence_support w,he]

theorem minword_exists {N : ℕ} (C : Submodule Bit (Vec N)) (hr : 0<Module.finrank Bit C) :
    ∃ w∈C,w≠0 ∧ ∀ x∈C,x≠0→hamming w≤hamming x := by
  classical
  letI : Fintype C := Fintype.ofFinite C
  obtain ⟨y,hy⟩ := nonzero_vector_exists (Module.finrank Bit C) hr
  let z := codeEquiv C y
  have hz : z≠0 := fun h=>hy ((codeEquiv C).injective (h.trans (map_zero _).symm))
  obtain ⟨w,hw,hmin⟩ := Finset.exists_min_image ((univ : Finset C).erase 0)
    (fun x : C=>hamming x.val) ⟨z,Finset.mem_erase.mpr ⟨hz,Finset.mem_univ _⟩⟩
  refine ⟨w.val,w.property,?_,?_⟩
  · intro h
    exact Finset.ne_of_mem_erase hw (Subtype.ext h)
  · intro x hx hn
    exact hmin ⟨x,hx⟩ (Finset.mem_erase.mpr ⟨fun h=>hn (congrArg Subtype.val h),Finset.mem_univ _⟩)

theorem puncture_kernel_finrank {N : ℕ} (C : Submodule Bit (Vec N)) (w : Vec N)
    (hw : w∈C) (hn : w≠0) (hmin : ∀ x∈C,x≠0→hamming w≤hamming x) :
    Module.finrank Bit ((puncture w).comp C.subtype).ker=1 := by
  let f := (puncture w).comp C.subtype
  let w' : C := ⟨w,hw⟩
  have hwz : f w'=0 := puncture_self_zero w
  let g : Bit→ₗ[Bit] f.ker :=
    { toFun := fun a => ⟨a • w',LinearMap.mem_ker.mpr (by rw [map_smul,hwz,smul_zero])⟩
      map_add' := fun a b=>Subtype.ext (add_smul a b w')
      map_smul' := fun a b=>Subtype.ext (mul_smul a b w') }
  have hg : Function.Bijective g := by
    constructor
    · intro a b hab
      have hh := congrArg (fun z : f.ker=>z.val.val) hab
      change a • w = b • w at hh
      by_cases h : a=b
      · exact h
      · have he : a=0 ∧ b=1 ∨ a=1 ∧ b=0 := by fin_cases a <;> fin_cases b <;> simp_all
        rcases he with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
        · simp at hh
          exact (hn hh.symm).elim
        · simp at hh
          exact (hn hh).elim
    · intro x
      obtain hz|hz := minimal_puncture_kernel C w hw hmin x.val.val x.val.property
        (LinearMap.mem_ker.mp x.property)
      · refine ⟨0,Subtype.ext (Subtype.ext ?_)⟩
        change (0:Bit) • w=x.val.val
        simp [hz]
      · refine ⟨1,Subtype.ext (Subtype.ext ?_)⟩
        change (1:Bit) • w=x.val.val
        simp [hz]
  have he := LinearEquiv.finrank_eq (LinearEquiv.ofBijective g hg)
  rw [Module.finrank_self] at he
  exact he.symm

theorem puncture_residual {N : ℕ} (C : Submodule Bit (Vec N)) (w : Vec N)
    (hw : w∈C) (hn : w≠0) (hmin : ∀ x∈C,x≠0→hamming w≤hamming x) :
    ∃ C' : Submodule Bit (Vec (N-hamming w)),
      Module.finrank Bit C'=Module.finrank Bit C-1 ∧
      ∀ x∈C',x≠0→ceilDiv (hamming w) 2≤hamming x := by
  let f := (puncture w).comp C.subtype
  refine ⟨f.range,?_,?_⟩
  · have h := LinearMap.finrank_range_add_finrank_ker f
    rw [puncture_kernel_finrank C w hw hn hmin] at h
    omega
  · intro x hx hnx
    obtain ⟨y,rfl⟩ := LinearMap.mem_range.mp hx
    have hy : y.val≠0 := by
      intro hz
      have hy0 : y=0 := Subtype.ext hz
      exact hnx (by rw [hy0,map_zero])
    have hyw : y.val+w≠0 := by
      intro hz
      have he := congrArg (puncture w) hz
      rw [map_add,puncture_self_zero,add_zero,map_zero] at he
      exact hnx he
    have h1 := hmin y.val y.property hy
    have h2 := hmin (y.val+w) (C.add_mem y.property hw) hyw
    have h3 := binary_weight_flip w y.val
    apply (ceil_le_iff _ _ _ (by decide)).mpr
    change hamming w ≤ hamming (puncture w y.val)*2
    omega

theorem hamming_le_length {N : ℕ} (x : Vec N) : hamming x≤N := by
  exact (Finset.card_le_univ _).trans_eq (Fintype.card_fin N)

theorem griesmer_bound (r N D : ℕ) (C : Submodule Bit (Vec N))
    (hC : Module.finrank Bit C=r) (hD : 0<D)
    (hmin : ∀ x∈C,x≠0→D≤hamming x) :
    griesmer r D≤N := by
  induction r generalizing N D with
  | zero => simp [griesmer]
  | succ r ih =>
    have hr : 0<Module.finrank Bit C := by rw [hC]; omega
    obtain ⟨w,hw,hn,hm⟩ := minword_exists C hr
    have hwD := hmin w hw hn
    obtain ⟨C',hC',hm'⟩ := puncture_residual C w hw hn hm
    have hC'' : Module.finrank Bit C'=r := by rw [hC',hC]; omega
    have hd' : 0<ceilDiv (hamming w) 2 := ceil_positive _ _ (by omega) (by decide)
    have hb := ih (N-hamming w) (ceilDiv (hamming w) 2) C' hC'' hd' hm'
    have hceil := ceil_mono D (hamming w) 2 (by decide) hwD
    have hgb := griesmer_mono r _ _ hceil
    rw [griesmer_succ]
    have hlen := hamming_le_length w
    omega

theorem hamming_padMap {n N : ℕ} (h : n≤N) (x : Vec n) :
    hamming (padMap h x)=hamming x := by
  have he : support (padMap h x)=(support x).image (Fin.castLE h) := by
    ext j
    simp only [support,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_image]
    change (if hj : j.val<n then x ⟨j.val,hj⟩ else 0) ≠0 ↔ _
    by_cases hj : j.val<n
    · rw [dif_pos hj]
      constructor
      · intro hne
        exact ⟨⟨j.val,hj⟩,hne,Fin.ext rfl⟩
      · rintro ⟨i,hi,rfl⟩
        exact hi
    · rw [dif_neg hj]
      simp only [ne_eq,not_true_eq_false,false_iff]
      rintro ⟨i,hi,he⟩
      exact hj (by rw [← he]; exact i.isLt)
  change (support (padMap h x)).card=(support x).card
  rw [he,Finset.card_image_of_injective _ (Fin.castLE_injective h)]

/-- The exact complete finite binary-code feasibility theorem in the
repeated-simplex range (r>0), not a lattice theorem. -/
theorem exact_griesmer_feasibility (r N D : ℕ) (hr : 0<r) (hD : 0<D)
    (hL : r-1≤ceilDiv D (2^(r-1))) :
    (∃ C : Submodule Bit (Vec N),Module.finrank Bit C=r ∧
      ∀ x∈C,x≠0→D≤hamming x) ↔ griesmer r D≤N := by
  constructor
  · rintro ⟨C,hC,hm⟩
    exact griesmer_bound r N D C hC hD hm
  · intro h
    obtain ⟨C,hC,hm⟩ := griesmer_attainment r D hr hD hL
    let f := (padMap h).comp C.subtype
    have hi : Function.Injective f := (padMap_injective h).comp Subtype.val_injective
    refine ⟨f.range,(LinearMap.finrank_range_of_inj hi).trans hC,?_⟩
    intro x hx hn
    obtain ⟨y,rfl⟩ := LinearMap.mem_range.mp hx
    change D≤hamming (padMap h y.val)
    rw [hamming_padMap]
    apply hm _ y.property
    intro hz
    apply hn
    change padMap h y.val=0
    rw [hz,map_zero]

theorem griesmer_strict_succ (r D : ℕ) (hr : 0<r) :
    griesmer r D<griesmer r (D+1) := by
  cases r with
  | zero => omega
  | succ r =>
    rw [griesmer_succ,griesmer_succ]
    have h := griesmer_mono r _ _ (ceil_mono D (D+1) 2 (by decide) (by omega))
    omega

theorem griesmer_exact_minimum (r D : ℕ) (hr : 0<r) (hD : 0<D)
    (hL : r-1≤ceilDiv D (2^(r-1))) :
    ∃ C : Submodule Bit (Vec (griesmer r D)),Module.finrank Bit C=r ∧
      (∀ x∈C,x≠0→D≤hamming x) ∧ ∃ x∈C,x≠0 ∧ hamming x=D := by
  obtain ⟨C,hC,hm⟩ := griesmer_attainment r D hr hD hL
  refine ⟨C,hC,hm,?_⟩
  by_contra! h
  have hm' : ∀ x∈C,x≠0→D+1≤hamming x := by
    intro x hx hn
    have h1 := hm x hx hn
    have h2 := h x hx hn
    omega
  have hb := griesmer_bound r _ (D+1) C hC (by omega) hm'
  exact (not_le_of_gt (griesmer_strict_succ r D hr)) hb

end
end GriesmerAttain

#print axioms GriesmerAttain.ceil_le_iff
#print axioms GriesmerAttain.ceil_iterate
#print axioms GriesmerAttain.ceil_mono
#print axioms GriesmerAttain.griesmer_mono
#print axioms GriesmerAttain.griesmer_succ
#print axioms GriesmerAttain.off_card
#print axioms GriesmerAttain.puncture_zero_iff
#print axioms GriesmerAttain.puncture_self_zero
#print axioms GriesmerAttain.puncture_weight_formula
#print axioms GriesmerAttain.binary_weight_flip
#print axioms GriesmerAttain.puncture_support_subset
#print axioms GriesmerAttain.minimal_puncture_kernel
#print axioms GriesmerAttain.minword_exists
#print axioms GriesmerAttain.puncture_kernel_finrank
#print axioms GriesmerAttain.puncture_residual
#print axioms GriesmerAttain.hamming_le_length
#print axioms GriesmerAttain.griesmer_bound
#print axioms GriesmerAttain.hamming_padMap
#print axioms GriesmerAttain.exact_griesmer_feasibility
#print axioms GriesmerAttain.griesmer_strict_succ
#print axioms GriesmerAttain.griesmer_exact_minimum
