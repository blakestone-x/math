import ProjectedClassification
noncomputable section
namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {V : Type*} [AddCommGroup V] [Module ℝ V]

def IsCapBody (A B : Set V) : Prop :=
    ∃ X : Set V, X⊆A \ B ∧ A=convexHull ℝ (B∪X) ∧
    ∀ p∈X,∀ q∈X,p≠q→(segment ℝ p q ∩ B).Nonempty

theorem convex_lt_or_point (f : Module.Dual ℝ V) (p : V) (t : ℝ) (hp:f p=t) :
    Convex ℝ {x | f x<t ∨ x=p} := by
  intro x hx y hy u v hu hv huv
  change f (u • x+v • y)<t ∨ u • x+v • y=p
  by_cases hxp:x=p
  · subst x
    by_cases hyp:y=p
    · subst y
      right
      rw [← add_smul,huv,one_smul]
    · by_cases hv0:v=0
      · right
        have hu1:u=1:=by linarith
        simp [hu1,hv0]
      · left
        have hyt : f y<t := hy.resolve_right hyp
        have hvp : 0<v:=lt_of_le_of_ne hv (Ne.symm hv0)
        have hmul:=mul_lt_mul_of_pos_left hyt hvp
        rw [LinearMap.map_add,LinearMap.map_smul,LinearMap.map_smul,smul_eq_mul,smul_eq_mul,hp]
        have hsum : u*t+v*t=t := by rw [← add_mul,huv,one_mul]
        linarith
  · by_cases hu0:u=0
    · have hv1:v=1:=by linarith
      simpa [hu0,hv1] using hy
    · left
      have hxt : f x<t:=hx.resolve_right hxp
      have hyt : f y≤t:=hy.elim le_of_lt (fun h=>by rw [h,hp])
      have hup : 0<u:=lt_of_le_of_ne hu (Ne.symm hu0)
      have hmul:=mul_lt_mul_of_pos_left hxt hup
      have hmul':=mul_le_mul_of_nonneg_left hyt hv
      rw [LinearMap.map_add,LinearMap.map_smul,LinearMap.map_smul,smul_eq_mul,smul_eq_mul]
      have hsum : u*t+v*t=t := by rw [← add_mul,huv,one_mul]
      linarith

theorem cap_unique_maximizer {A B : Set V} (hcap:IsCapBody A B)
    (f : Module.Dual ℝ V) (c d : ℝ) (hgap:d<c)
    (hA:∀x∈A,f x≤c) (hB:∀x∈B,f x≤d)
    (hmax:∃x∈A,f x=c) : ∃ p : V,∀ x∈A,f x=c→x=p := by
  classical
  obtain ⟨X,hX,he,hpair⟩:=hcap
  have hpex : ∃p∈X,f p=c := by
    by_contra! hn
    have hlt : B∪X⊆{x | f x<c} := by
      intro x hx
      rcases hx with hx|hx
      · exact (hB _ hx).trans_lt hgap
      · exact lt_of_le_of_ne (hA _ (hX hx).1) (hn _ hx)
    have hc : Convex ℝ {x | f x<c} := by
      intro x hx y hy u v hu hv huv
      change f x<c at hx
      change f y<c at hy
      change f (u • x+v • y)<c
      rw [LinearMap.map_add,LinearMap.map_smul,LinearMap.map_smul,smul_eq_mul,smul_eq_mul]
      by_cases hu0:u=0
      · have hv1:v=1:=by linarith
        simpa [hu0,hv1] using hy
      · have hu':0<u:=lt_of_le_of_ne hu (Ne.symm hu0)
        have hh:=mul_lt_mul_of_pos_left hx hu'
        have hh':=mul_le_mul_of_nonneg_left hy.le hv
        have hsum : u*c+v*c=c := by rw [← add_mul,huv,one_mul]
        linarith
    obtain ⟨x,hx,hfx⟩:=hmax
    have hh:=convexHull_min hlt hc (he ▸ hx)
    change f x<c at hh
    linarith
  obtain ⟨p,hp,hfp⟩:=hpex
  have hq (q : V) (hq:q∈X) (hne:q≠p) : f q≤d := by
    by_contra! hh
    obtain ⟨z,hseg,hzb⟩:=hpair p hp q hq hne.symm
    obtain ⟨u,v,hu,hv,huv,rfl⟩:=hseg
    have hb:=hB _ hzb
    rw [LinearMap.map_add,LinearMap.map_smul,LinearMap.map_smul,smul_eq_mul,smul_eq_mul,hfp] at hb
    by_cases hu0:u=0
    · have hv1:v=1:=by linarith
      simp [hu0,hv1] at hb
      linarith
    · have hu':0<u:=lt_of_le_of_ne hu (Ne.symm hu0)
      have hmul:=mul_lt_mul_of_pos_left hgap hu'
      have hmul':=mul_le_mul_of_nonneg_left hh.le hv
      have hsum : u*d+v*d=d := by rw [← add_mul,huv,one_mul]
      linarith
  have hsub : B∪X⊆{x | f x<c ∨ x=p} := by
    intro q hq'
    rcases hq' with hb|hx
    · exact Or.inl ((hB _ hb).trans_lt hgap)
    · by_cases hh:q=p
      · exact Or.inr hh
      · exact Or.inl ((hq q hx hh).trans_lt hgap)
  refine ⟨p,?_⟩
  intro x hx hfx
  have h:=convexHull_min hsub (convex_lt_or_point f p c hfp) (he ▸ hx)
  exact h.resolve_left (by rw [hfx]; exact lt_irrefl _)

variable {ι : Type*} [Fintype ι]

theorem zonotope_equator_two_max (a : ι→V) (w : ι→ℝ) (hw:∀j,0≤w j)
    (i : ι) (ha:a i≠0) (hi:0<w i) (f : Module.Dual ℝ V) (hf:f (a i)=0) :
    ∃ x∈zonotope a w,∃ y∈zonotope a w,x≠y ∧ f x=supportSum a w f ∧ f y=supportSum a w f := by
  classical
  obtain ⟨z,hz,hfz⟩:=zonotope_support_attained a w hw f
  obtain ⟨r,hr,rfl⟩:=(zonotope_mem_iff a w z).mp hz
  let r₁:=Function.update r i (w i)
  let r₂:=Function.update r i (-w i)
  let x:=∑ j,r₁ j • a j
  let y:=∑ j,r₂ j • a j
  have hr₁ (j : ι) : |r₁ j|≤w j := by
    by_cases hj:j=i
    · subst j; simp [r₁,abs_of_nonneg (hw i)]
    · simpa [r₁,Function.update_of_ne hj] using hr j
  have hr₂ (j : ι) : |r₂ j|≤w j := by
    by_cases hj:j=i
    · subst j; simp [r₂,abs_of_nonneg (hw i)]
    · simpa [r₂,Function.update_of_ne hj] using hr j
  refine ⟨x,(zonotope_mem_iff _ _ _).mpr ⟨r₁,hr₁,rfl⟩,y,(zonotope_mem_iff _ _ _).mpr ⟨r₂,hr₂,rfl⟩,?_,?_,?_⟩
  · intro hxy
    change (∑ j,r₁ j • a j)=(∑ j,r₂ j • a j) at hxy
    rw [← Finset.sum_erase_add Finset.univ _ (Finset.mem_univ i),← Finset.sum_erase_add Finset.univ _ (Finset.mem_univ i)] at hxy
    have hremain : (∑ j∈Finset.univ.erase i,r₁ j • a j)=∑ j∈Finset.univ.erase i,r₂ j • a j := by
      apply Finset.sum_congr rfl
      intro j hj
      simp [r₁,r₂,Function.update_of_ne (Finset.ne_of_mem_erase hj)]
    rw [hremain] at hxy
    have heq : w i • a i=(-w i) • a i:=by simpa [r₁,r₂] using add_left_cancel hxy
    have hzero : (2*w i) • a i=0 := calc
      _ = w i • a i-(-w i) • a i := by module
      _ = 0 := sub_eq_zero.mpr heq
    exact (smul_ne_zero (by positivity) ha) hzero
  · change f (∑ j,r₁ j • a j)=supportSum a w f
    rw [← hfz,map_sum,map_sum]
    apply Finset.sum_congr rfl
    intro j _
    by_cases hj:j=i
    · subst j; simp [hf]
    · simp [r₁,Function.update_of_ne hj]
  · change f (∑ j,r₂ j • a j)=supportSum a w f
    rw [← hfz,map_sum,map_sum]
    apply Finset.sum_congr rfl
    intro j _
    by_cases hj:j=i
    · subst j; simp [hf]
    · simp [r₂,Function.update_of_ne hj]

theorem cap_zonotope_equator_necessary {κ : Type*} [Fintype κ] (a : ι→V) (b : κ→V)
    (w : ι→ℝ) (s : κ→ℝ) (hw:∀j,0<w j) (hs:∀k,0≤s k) (ha:∀ j,a j≠0)
    (hcap:IsCapBody (zonotope a w) (zonotope b s)) :
    ∀ i (f : Module.Dual ℝ V), f (a i)=0→supportSum a w f=supportSum b s f := by
  classical
  intro i f hf
  have hsubset : zonotope b s⊆zonotope a w := by
    obtain ⟨X,hX,hconv,hpair⟩:=hcap
    intro x hx
    rw [hconv]
    exact subset_convexHull ℝ _ (Or.inl hx)
  have hle : supportSum b s f≤supportSum a w f := by
    obtain ⟨x,hx,hfx⟩:=zonotope_support_attained b s hs f
    rw [← hfx]
    exact zonotope_support_upper a w f x (hsubset hx)
  by_contra hne
  have hgap : supportSum b s f<supportSum a w f:=lt_of_le_of_ne hle (Ne.symm hne)
  obtain ⟨p,hp⟩:=cap_unique_maximizer hcap f _ _ hgap (zonotope_support_upper a w f)
    (zonotope_support_upper b s f) (zonotope_support_attained a w (fun j=>(hw j).le) f)
  obtain ⟨x,hx,y,hy,hxy,hfx,hfy⟩:=zonotope_equator_two_max a w (fun j=>(hw j).le) i (ha i) (hw i) f hf
  exact hxy ((hp x hx hfx).trans (hp y hy hfy).symm)

end ZCap

#print axioms ZCap.IsCapBody
#print axioms ZCap.convex_lt_or_point
#print axioms ZCap.cap_unique_maximizer
#print axioms ZCap.zonotope_equator_two_max
#print axioms ZCap.cap_zonotope_equator_necessary
