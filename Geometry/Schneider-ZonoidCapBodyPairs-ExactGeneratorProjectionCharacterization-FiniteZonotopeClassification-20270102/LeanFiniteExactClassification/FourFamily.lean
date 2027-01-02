import PairRigidity
noncomputable section
namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {V : Type*} [AddCommGroup V] [Module ℝ V]

def fourExtra (a : Fin 4→V) (j : Fin 3) : V := a 0+a j.succ

def fourMixWeight (u : Fin 3→ℝ) (i j : Fin 4) : ℝ :=
  if i=j then 0 else
  if i.val+j.val=1 ∨ i.val+j.val=5 then u 0 else
  if i.val+j.val=2 ∨ i.val+j.val=4 then u 1 else u 2

def fourMixed (a : Fin 4→V) : Fin 4⊕Fin 3→V := Sum.elim a (fourExtra a)

theorem four_support_equator (a : Fin 4→V) (ha:a 0+a 1+a 2+a 3=0)
    (s : Fin 4→ℝ) (u : Fin 3→ℝ) (i : Fin 4)
    (f : Module.Dual ℝ V) (hf:f (a i)=0) :
    supportSum (fourMixed a) (Sum.elim s u) f =
      supportSum a (fun j=>s j+fourMixWeight u i j) f := by
  have hsum : f (a 0)+f (a 1)+f (a 2)+f (a 3)=0 := by
    simpa only [LinearMap.map_add,LinearMap.map_zero] using congrArg f ha
  unfold supportSum fourMixed
  rw [Fintype.sum_sum_type]
  simp only [Sum.elim_inl,Sum.elim_inr,Fin.sum_univ_four,Fin.sum_univ_three,fourExtra,LinearMap.map_add]
  fin_cases i
  · change f (a 0)=0 at hf
    simp [fourMixWeight,hf]
    ring
  · change f (a 1)=0 at hf
    simp [fourMixWeight,hf]
    rw [show f (a 0)+f (a 2)= -f (a 3) by linarith,show f (a 0)+f (a 3)= -f (a 2) by linarith,abs_neg,abs_neg]
    ring
  · change f (a 2)=0 at hf
    simp [fourMixWeight,hf]
    rw [show f (a 0)+f (a 1)= -f (a 3) by linarith,show f (a 0)+f (a 3)= -f (a 1) by linarith,abs_neg,abs_neg]
    ring
  · change f (a 3)=0 at hf
    simp [fourMixWeight,hf]
    rw [show f (a 0)+f (a 1)= -f (a 2) by linarith,show f (a 0)+f (a 2)= -f (a 1) by linarith,abs_neg,abs_neg]
    ring

theorem four_exact_coeff_iff (a : Fin 4→V) (ha:a 0+a 1+a 2+a 3=0)
    (h3:NoThree a) (h2:DistinctLines a) (t s : Fin 4→ℝ) (u : Fin 3→ℝ)
    (hs:∀j,0≤s j) (hu:∀j,0≤u j) :
    (∀ i (f : Module.Dual ℝ V),f (a i)=0→supportSum a t f=supportSum (fourMixed a) (Sum.elim s u) f) ↔
    ∃ c : ℝ,0≤c ∧ (∀j,c≤t j) ∧ (∀ j,s j=t j-c) ∧ (∀ j,u j=c) := by
  constructor
  · intro h
    have he (i j : Fin 4) (hij:j≠i) : t j=s j+fourMixWeight u i j :=
      (same_generators_equator_iff a h3 h2 t (fun j=>s j+fourMixWeight u i j) i).mp
        (fun f hf=>(h i f hf).trans (four_support_equator a ha s u i f hf)) j hij
    have h1:=he 1 0 (by decide)
    have h2':=he 2 0 (by decide)
    have h3':=he 3 0 (by decide)
    change t 0=s 0+u 0 at h1
    change t 0=s 0+u 1 at h2'
    change t 0=s 0+u 2 at h3'
    have hu1 : u 1=u 0 := by linarith
    have hu2 : u 2=u 0 := by linarith
    have hall (j : Fin 3) : u j=u 0 := by fin_cases j <;> first | rfl | assumption
    have hs' (j : Fin 4) : s j=t j-u 0 := by
      fin_cases j
      · change s 0=t 0-u 0
        linarith
      · change s 1=t 1-u 0
        have hh:=he 0 1 (by decide)
        change t 1=s 1+u 0 at hh
        linarith
      · change s 2=t 2-u 0
        have hh:=he 0 2 (by decide)
        change t 2=s 2+u 1 at hh
        linarith
      · change s 3=t 3-u 0
        have hh:=he 0 3 (by decide)
        change t 3=s 3+u 2 at hh
        linarith
    exact ⟨u 0,hu 0,fun j=>by linarith [hs' j,hs j],hs',hall⟩
  · rintro ⟨c,hc,ht,hsc,huc⟩ i f hf
    rw [four_support_equator a ha s u i f hf]
    apply (same_generators_equator_iff a h3 h2 t _ i).mpr _ f hf
    intro j hj
    rw [hsc j]
    have h : fourMixWeight u i j=c := by
      unfold fourMixWeight
      rw [if_neg hj.symm]
      split
      · exact huc _
      · split <;> exact huc _
    rw [h]
    ring

theorem four_extra_span (a : Fin 4→V) (ha:a 0+a 1+a 2+a 3=0) :
    Submodule.span ℝ (Set.range (fourExtra a))=Submodule.span ℝ (Set.range a) := by
  let P:=Submodule.span ℝ (Set.range (fourExtra a))
  let Q:=Submodule.span ℝ (Set.range a)
  have hP (j : Fin 3) : fourExtra a j∈P:=Submodule.subset_span (Set.mem_range_self j)
  have hQ (j : Fin 4) : a j∈Q:=Submodule.subset_span (Set.mem_range_self j)
  have h0 : a 0∈P := by
    have h := P.add_mem (P.add_mem (hP 0) (hP 1)) (hP 2)
    have he : fourExtra a 0+fourExtra a 1+fourExtra a 2=(2:ℝ) • a 0 := by
      simp only [fourExtra]
      have hh : a 1+a 2+a 3= -a 0 := by rw [← add_left_cancel_iff (a:=a 0)]; simpa [add_assoc] using ha
      calc
        _ = a 0+a 0+a 0+(a 1+a 2+a 3) := by abel
        _ = _ := by rw [hh]; module
    rw [he] at h
    have hz:=P.smul_mem (2:ℝ)⁻¹ h
    simpa [smul_smul] using hz
  have hAll (j : Fin 4) : a j∈P := by
    fin_cases j
    · exact h0
    · have h:=P.sub_mem (hP 0) h0; simpa [fourExtra,add_sub_cancel_left] using h
    · have h:=P.sub_mem (hP 1) h0; simpa [fourExtra,add_sub_cancel_left] using h
    · have h:=P.sub_mem (hP 2) h0; simpa [fourExtra,add_sub_cancel_left] using h
  apply le_antisymm
  · rw [Submodule.span_le]
    rintro _ ⟨j,rfl⟩
    exact Q.add_mem (hQ 0) (hQ j.succ)
  · rw [Submodule.span_le]
    rintro _ ⟨j,rfl⟩
    exact hAll j

end ZCap
namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {V : Type*} [AddCommGroup V] [Module ℝ V]

theorem four_pair_intersection (a b c d x : V) (h:a+b+c+d=0)
    (hc:c∉plane a b) (hx:x∈plane a b) (hx':x∈plane c d) : x∈line (a+b) := by
  obtain ⟨u,v,huv⟩:=(plane_mem_iff c d x).mp hx'
  have hd : d=-(a+b+c) := by
    apply eq_neg_of_add_eq_zero_left
    simpa [add_comm] using h
  have he : (u-v) • c=x+v • (a+b) := by
    rw [← huv,hd]
    module
  have hv : u=v := by
    by_contra hne
    have hmem : (u-v) • c∈plane a b := by
      rw [he]
      exact (plane a b).add_mem hx ((plane a b).smul_mem _ ((plane a b).add_mem (mem_plane_left _ _) (mem_plane_right _ _)))
    have hmem' := (plane a b).smul_mem (u-v)⁻¹ hmem
    exact hc (by simpa [smul_smul,inv_mul_cancel₀ (sub_ne_zero.mpr hne)] using hmem')
  subst u
  apply Submodule.mem_span_singleton.mpr
  refine ⟨-v,?_⟩
  rw [← huv,hd]
  module

theorem pair_remaining_12 (f : Fin 4→Fin 4) (hi:Function.Involutive f)
    (hf:∀i,f i≠i) (he:f 0=1) : f 2=3 := by
  have h0 : f 2≠0 := fun h=>by
    have hh : f (f 2)=f 0 := congrArg f h
    rw [hi 2,he] at hh
    contradiction
  have h1 : f 2≠1 := fun h=>by
    have hh := hi.injective (h.trans he.symm)
    contradiction
  have h2 := hf 2
  have hv0 : (f 2).val≠0:=fun h=>h0 (Fin.ext h)
  have hv1 : (f 2).val≠1:=fun h=>h1 (Fin.ext h)
  have hv2 : (f 2).val≠2:=fun h=>h2 (Fin.ext h)
  apply Fin.ext
  omega

theorem pair_remaining_21 (f : Fin 4→Fin 4) (hi:Function.Involutive f)
    (hf:∀i,f i≠i) (he:f 0=2) : f 1=3 := by
  have h0 : f 1≠0 := fun h=>by
    have hh : f (f 1)=f 0 := congrArg f h
    rw [hi 1,he] at hh
    contradiction
  have h2 : f 1≠2 := fun h=>by
    have hh := hi.injective (h.trans he.symm)
    contradiction
  have h1 := hf 1
  have hv0 : (f 1).val≠0:=fun h=>h0 (Fin.ext h)
  have hv1 : (f 1).val≠1:=fun h=>h1 (Fin.ext h)
  have hv2 : (f 1).val≠2:=fun h=>h2 (Fin.ext h)
  apply Fin.ext
  omega

theorem pair_remaining_31 (f : Fin 4→Fin 4) (hi:Function.Involutive f)
    (hf:∀i,f i≠i) (he:f 0=3) : f 1=2 := by
  have h0 : f 1≠0 := fun h=>by
    have hh : f (f 1)=f 0 := congrArg f h
    rw [hi 1,he] at hh
    contradiction
  have h3 : f 1≠3 := fun h=>by
    have hh := hi.injective (h.trans he.symm)
    contradiction
  have h1 := hf 1
  have hv0 : (f 1).val≠0:=fun h=>h0 (Fin.ext h)
  have hv1 : (f 1).val≠1:=fun h=>h1 (Fin.ext h)
  have hv3 : (f 1).val≠3:=fun h=>h3 (Fin.ext h)
  apply Fin.ext
  omega

theorem four_candidate_lines (a : Fin 4→V) (ha:a 0+a 1+a 2+a 3=0)
    (h3:NoThree a) (b : V) (hc:∀i,∃j,b∈plane (a i) (a j)) :
    (∃ i,b∈line (a i)) ∨ ∃ j,b∈line (fourExtra a j) := by
  classical
  by_cases h:∃i,b∈line (a i)
  · exact Or.inl h
  · push Not at h
    obtain ⟨f,hi,hf,hfc⟩:=new_candidate_pairing a h3 b h hc
    have h0 : f 0≠0:=hf 0
    have hcases : f 0=1 ∨ f 0=2 ∨ f 0=3 := by
      have hv0 : (f 0).val≠0:=fun h=>h0 (Fin.ext h)
      have hh : (f 0).val=1 ∨ (f 0).val=2 ∨ (f 0).val=3 := by omega
      rcases hh with h1|h2|h3
      · exact Or.inl (Fin.ext h1)
      · exact Or.inr (Or.inl (Fin.ext h2))
      · exact Or.inr (Or.inr (Fin.ext h3))
    apply Or.inr
    rcases hcases with he|he|he
    · have he' := pair_remaining_12 f hi hf he
      have hx:=hfc 0
      have hx':=hfc 2
      rw [he] at hx
      rw [he'] at hx'
      exact ⟨0,four_pair_intersection _ _ _ _ _ ha (h3 0 1 2 (by decide) (by decide) (by decide)) hx hx'⟩
    · have he' := pair_remaining_21 f hi hf he
      have hx:=hfc 0
      have hx':=hfc 1
      rw [he] at hx
      rw [he'] at hx'
      have ha' : a 0+a 2+a 1+a 3=0 := by rw [show a 0+a 2+a 1+a 3=a 0+a 1+a 2+a 3 by abel,ha]
      exact ⟨1,four_pair_intersection _ _ _ _ _ ha' (h3 0 2 1 (by decide) (by decide) (by decide)) hx hx'⟩
    · have he' := pair_remaining_31 f hi hf he
      have hx:=hfc 0
      have hx':=hfc 1
      rw [he] at hx
      rw [he'] at hx'
      have ha' : a 0+a 3+a 1+a 2=0 := by rw [show a 0+a 3+a 1+a 2=a 0+a 1+a 2+a 3 by abel,ha]
      exact ⟨2,four_pair_intersection _ _ _ _ _ ha' (h3 0 3 1 (by decide) (by decide) (by decide)) hx hx'⟩

end ZCap
namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {V : Type*} [AddCommGroup V] [Module ℝ V]
variable {κ : Type*} [Fintype κ]

theorem aggregate_nonneg {ι : Type*} [Fintype ι] (p : κ→ι) (r s : κ→ℝ)
    (hs:∀k,0≤s k) (i : ι) : 0≤aggregate p r s i := by
  classical
  unfold aggregate
  apply Finset.sum_nonneg
  intro k _
  split
  · exact mul_nonneg (hs k) (abs_nonneg _)
  · exact le_rfl

theorem four_full_classification (a : Fin 4→V) (ha:a 0+a 1+a 2+a 3=0)
    (h3:NoThree a) (h2:DistinctLines a)
    (t : Fin 4→ℝ) (b : κ→V) (s : κ→ℝ) (hs:∀ k,0≤s k) :
    (∀ i (f : Module.Dual ℝ V),f (a i)=0→supportSum a t f=supportSum b s f) ↔
    ∃ c : ℝ,0≤c ∧ (∀ j,c≤t j) ∧ ∀ f : Module.Dual ℝ V,
      supportSum b s f=supportSum (fourMixed a) (Sum.elim (fun j=>t j-c) (fun _=>c)) f := by
  classical
  constructor
  · intro he
    have h (k : κ) : ∃ i : Fin 4⊕Fin 3,∃ r : ℝ,0<s k→b k=r • fourMixed a i := by
      by_cases hk:0<s k
      · have hc (i : Fin 4) : ∃ j,b k∈plane (a i) (a j) :=
          support_equator_candidate a b t s hs i k hk (he i)
        rcases four_candidate_lines a ha h3 (b k) hc with ⟨i,hi⟩|⟨j,hj⟩
        · obtain ⟨r,hr⟩:=Submodule.mem_span_singleton.mp hi
          exact ⟨Sum.inl i,r,fun _=>hr.symm⟩
        · obtain ⟨r,hr⟩:=Submodule.mem_span_singleton.mp hj
          exact ⟨Sum.inr j,r,fun _=>hr.symm⟩
      · exact ⟨Sum.inl 0,0,fun h=>False.elim (hk h)⟩
    choose p r hp using h
    let z:=aggregate p r s
    let w : Fin 4→ℝ:=fun j=>z (Sum.inl j)
    let u : Fin 3→ℝ:=fun j=>z (Sum.inr j)
    have hz : z=Sum.elim w u := by funext j; cases j <;> rfl
    have hagg:=support_aggregate (fourMixed a) b s p r hp hs
    change ∀ f, supportSum b s f=supportSum (fourMixed a) z f at hagg
    rw [hz] at hagg
    obtain ⟨c,hc,ht,hws,hu⟩:=(four_exact_coeff_iff a ha h3 h2 t w u
      (fun j=>aggregate_nonneg p r s hs _) (fun j=>aggregate_nonneg p r s hs _)).mp
      (fun i f hf=>(he i f hf).trans (hagg f))
    refine ⟨c,hc,ht,?_⟩
    have hw : w=(fun j=>t j-c):=funext hws
    have hu' : u=(fun _=>c):=funext hu
    intro f
    rw [hagg f,hw,hu']
  · rintro ⟨c,hc,ht,he⟩ i f hf
    rw [he f]
    exact (four_exact_coeff_iff a ha h3 h2 t (fun j=>t j-c) (fun _=>c)
      (fun j=>sub_nonneg.mpr (ht j)) (fun _=>hc)).mpr ⟨c,hc,ht,fun _=>rfl,fun _=>rfl⟩ i f hf

end ZCap

#print axioms ZCap.fourExtra
#print axioms ZCap.fourMixWeight
#print axioms ZCap.fourMixed
#print axioms ZCap.four_support_equator
#print axioms ZCap.four_exact_coeff_iff
#print axioms ZCap.four_extra_span
#print axioms ZCap.four_pair_intersection
#print axioms ZCap.pair_remaining_12
#print axioms ZCap.pair_remaining_21
#print axioms ZCap.pair_remaining_31
#print axioms ZCap.four_candidate_lines
#print axioms ZCap.aggregate_nonneg
#print axioms ZCap.four_full_classification
