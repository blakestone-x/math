import BPS.GroupMin
open scoped BigOperators
open Set Filter Topology
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem active_update_formula (t : ℝ) (s : ι→ℝ) (i : ι) (hi : s i=0) (u : ℝ) :
    groupObjective t (Function.update s i u) (Function.update s i u) (Function.update s i u) =
      A s*q u^3-2*B t s*Hq t (q u) := by
  unfold groupObjective
  simp only [group_N_eq,group_Hq_eq]
  have ha : (∏ j∈Finset.univ.erase i,q (s j)^3)=A s := by
    unfold A
    rw [←Finset.prod_erase_mul _ _ (Finset.mem_univ i),hi,q]
    norm_num
  have hb : (∏ j∈Finset.univ.erase i,Hq t (q (s j)))=B t s := by
    unfold B
    rw [←Finset.prod_erase_mul _ _ (Finset.mem_univ i),hi,q,Hq]
    norm_num
  have ha' : (∏ j∈Finset.univ.erase i,q ((Function.update s i u) j)^3)=A s := by
    rw [←ha]
    apply Finset.prod_congr rfl; intro j hj; rw [Function.update_of_ne (Finset.mem_erase.mp hj).1]
  have hb' : (∏ j∈Finset.univ.erase i,Hq t (q ((Function.update s i u) j)))=B t s := by
    rw [←hb]
    apply Finset.prod_congr rfl; intro j hj; rw [Function.update_of_ne (Finset.mem_erase.mp hj).1]
  rw [←Finset.prod_erase_mul _ _ (Finset.mem_univ i),←Finset.prod_erase_mul _ _ (Finset.mem_univ i),ha',hb',Function.update_self]
  ring

theorem no_local_min_with_inactive {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (i : ι) (hi : s i=0) :
    ¬IsLocalMin (obj t) (s,s,s) := by
  intro h
  let line : ℝ→Directions ι := fun u=>(Function.update s i u,Function.update s i u,Function.update s i u)
  have hz : line 0=(s,s,s) := by unfold line; rw [←hi,Function.update_eq_self]
  have hc : Continuous line := by unfold line; fun_prop
  have hloc : IsLocalMin (obj t ∘ line) 0 := (hz ▸ h).comp_continuous hc.continuousAt
  let bracket := fun u : ℝ=>3*(A s-2*t*B t s)+A s*(3*u^2+u^4)
  have hb0 : bracket 0<0 := by
    have he := long_negative_inactive ht ht2 s hs i hi
    rw [longCoefficient,if_pos hi] at he
    unfold bracket
    norm_num
    linarith
  have hbC : Continuous bracket := by unfold bracket; fun_prop
  have hneg : ∀ᶠ u in 𝓝 0, bracket u<0 := hbC.continuousAt.eventually_lt continuousAt_const hb0
  have he (u : ℝ) : obj t (line u)-obj t (line 0)=u^2*bracket u := by
    unfold obj line bracket
    rw [active_update_formula t s i hi u,active_update_formula t s i hi 0]
    unfold Hq q
    ring
  have hle : ∀ᶠ u in 𝓝[≠] (0:ℝ), obj t (line 0)≤obj t (line u) :=
    hloc.filter_mono nhdsWithin_le_nhds
  have hlt : ∀ᶠ u in 𝓝[≠] (0:ℝ),obj t (line u)<obj t (line 0) := by
    filter_upwards [hneg.filter_mono nhdsWithin_le_nhds,self_mem_nhdsWithin] with u hu hne
    have hn : u≠0 := by simpa using hne
    have H := mul_neg_of_pos_of_neg (sq_pos_of_ne_zero hn) hu
    rw [←he] at H; linarith
  obtain ⟨u,hu,hu'⟩ := (hle.and hlt).exists
  exact (not_le_of_gt hu') hu

theorem local_min_all_active {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (p : Directions ι) (hp : IsLocalMin (obj t) p) :
    p.1=p.2.1 ∧ p.2.1=p.2.2 ∧ groupStationary t p.1 p.1 p.1 ∧ ∀i,p.1 i≠0 := by
  have hs := (group_critical_iff _ _ _ _).1 (local_min_is_group_critical t p hp)
  have h := group_all_equal (by linarith : 0<t) ht2 _ _ _ hs
  have he1 : p.1=p.2.1 := funext (fun i=>(h i).1)
  have he2 : p.2.1=p.2.2 := funext (fun i=>(h i).2)
  have he : p=(p.1,p.1,p.1) := Prod.ext rfl (Prod.ext he1.symm (he1.trans he2).symm)
  rw [←he2,←he1] at hs
  refine ⟨he1,he2,hs,?_⟩
  intro i hi
  exact no_local_min_with_inactive ht ht2 p.1 hs i hi (he ▸ hp)

omit [DecidableEq ι] in
theorem all_activeCount (s : ι→ℝ) (h : ∀i,s i≠0) : activeCount s=Fintype.card ι := by
  classical
  unfold activeCount
  simp [h]

theorem all_active_common_q {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s : ι→ℝ) (hs : groupStationary t s s s) (ha : ∀i,s i≠0) :
    ∀i,q (s i)=chooseQ t ht (by linarith) (Fintype.card ι-1) := by
  intro i
  have h := (exact_group_characterization ht ht2 s s s).1 hs
  rcases h.2 with h0|⟨u,hu,hn,hq,he⟩
  · exact (ha i (h0 i)).elim
  · rw [all_activeCount s ha] at he
    have hu' := (Classical.choose_spec (scalar_exists_unique ht (show t<1 by linarith) (Fintype.card ι-1))).2 u ⟨hu,he⟩
    exact ((hq i).resolve_left (ha i)).trans hu'

theorem all_active_obj_equal {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (s r : ι→ℝ) (hs : groupStationary t s s s) (hr : groupStationary t r r r)
    (ha : ∀i,s i≠0) (hb : ∀i,r i≠0) :
    obj t (s,s,s)=obj t (r,r,r) := by
  unfold obj groupObjective
  simp only [group_N_eq,group_Hq_eq]
  have h : ∀i,q (s i)=q (r i) := fun i=>(all_active_common_q ht ht2 s hs ha i).trans (all_active_common_q ht ht2 r hr hb i).symm
  simp only [h]

theorem exact_all_group_global_minima {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (p : Directions ι) :
    (∀r : Directions ι,obj t p≤obj t r) ↔
      p.1=p.2.1 ∧ p.2.1=p.2.2 ∧ groupStationary t p.1 p.1 p.1 ∧ ∀i,p.1 i≠0 := by
  constructor
  · intro h
    exact local_min_all_active ht ht2 p (Filter.Eventually.of_forall h)
  · rintro ⟨he1,he2,hs,ha⟩
    obtain ⟨r,hr⟩ := group_global_min_exists (ι:=ι) t
    have H := local_min_all_active ht ht2 r (Filter.Eventually.of_forall hr)
    have hr' : r=(r.1,r.1,r.1) := Prod.ext rfl (Prod.ext H.1.symm (H.1.trans H.2.1).symm)
    have hp' : p=(p.1,p.1,p.1) := Prod.ext rfl (Prod.ext he1.symm (he1.trans he2).symm)
    have he := all_active_obj_equal ht ht2 p.1 r.1 hs H.2.2.1 ha H.2.2.2
    rw [←hp',←hr'] at he
    exact fun q=>he.le.trans (hr q)

theorem exact_all_group_local_minima {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (p : Directions ι) :
    IsLocalMin (obj t) p ↔ ∀r : Directions ι,obj t p≤obj t r :=
  ⟨fun h=>(exact_all_group_global_minima ht ht2 p).2 (local_min_all_active ht ht2 p h),fun h=>Filter.Eventually.of_forall h⟩

end BPS

#print axioms BPS.active_update_formula
#print axioms BPS.no_local_min_with_inactive
#print axioms BPS.local_min_all_active
#print axioms BPS.all_activeCount
#print axioms BPS.all_active_common_q
#print axioms BPS.all_active_obj_equal
#print axioms BPS.exact_all_group_global_minima
#print axioms BPS.exact_all_group_local_minima
