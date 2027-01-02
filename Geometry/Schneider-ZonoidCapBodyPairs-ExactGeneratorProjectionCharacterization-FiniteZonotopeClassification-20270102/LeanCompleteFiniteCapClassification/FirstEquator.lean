import CapNecessity
noncomputable section
namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {V : Type*} [AddCommGroup V] [Module ℝ V]
variable {ι : Type*} [Fintype ι]

def signApex (a : ι→V) (w : ι→ℝ) (f : Module.Dual ℝ V) : V :=
  ∑ j,(if 0≤f (a j) then w j else -w j) • a j

theorem signApex_mem (a : ι→V) (w : ι→ℝ) (hw:∀j,0≤w j) (f : Module.Dual ℝ V) :
    signApex a w f∈zonotope a w := by
  apply (zonotope_mem_iff _ _ _).mpr
  refine ⟨fun j=>if 0≤f (a j) then w j else -w j,?_,rfl⟩
  intro j
  change |if 0≤f (a j) then w j else -w j|≤w j
  split <;> simp [abs_of_nonneg (hw j)]

theorem signApex_support (a : ι→V) (w : ι→ℝ) (f : Module.Dual ℝ V) :
    f (signApex a w f)=supportSum a w f := by
  unfold signApex supportSum
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [LinearMap.map_smul,smul_eq_mul]
  split
  · rename_i h
    simp [abs_of_nonneg h]
  · rename_i h
    rw [abs_of_nonpos (le_of_not_ge h)]
    ring

theorem signApex_perturb_support (a : ι→V) (w : ι→ℝ) (f g : Module.Dual ℝ V) (t : ℝ)
    (ht:∀ j,|t*g (a j)|≤|f (a j)|) :
    (f+t • g) (signApex a w f)=supportSum a w (f+t • g) := by
  unfold signApex supportSum
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [LinearMap.map_smul,smul_eq_mul,LinearMap.add_apply,LinearMap.smul_apply,smul_eq_mul]
  have hh:=abs_le.mp (ht j)
  split
  · rename_i h
    rw [abs_of_nonneg h] at hh
    rw [abs_of_nonneg (by linarith : 0≤f (a j)+t*g (a j))]
  · rename_i h
    have h' := le_of_not_ge h
    rw [abs_of_nonpos h'] at hh
    rw [abs_of_nonpos (by linarith : f (a j)+t*g (a j)≤0)]
    ring

theorem hit_first_equator (a : ι→V) (f g : Module.Dual ℝ V)
    (_hf:∀j,f (a j)≠0) (hg:∃j,g (a j)≠0) :
    ∃ t : ℝ,(∀j,|t*g (a j)|≤|f (a j)|) ∧ ∃ j,(f+t • g) (a j)=0 := by
  classical
  let J:=Finset.univ.filter (fun j=>g (a j)≠0)
  have hJ : J.Nonempty := by obtain ⟨j,hj⟩:=hg; exact ⟨j,by simp [J,hj]⟩
  obtain ⟨i,hi,hmin⟩:=Finset.exists_min_image J (fun j=>|f (a j)|/|g (a j)|) hJ
  have hgi:g (a i)≠0:=(Finset.mem_filter.mp hi).2
  let t:ℝ:= - f (a i)/g (a i)
  have hti : t*g (a i)= -f (a i):=div_mul_cancel₀ _ hgi
  refine ⟨t,?_,i,?_⟩
  · intro j
    by_cases hgj:g (a j)=0
    · simp [hgj]
    · have hm:=hmin j (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hgj⟩)
      have hm' := (le_div_iff₀ (abs_pos.mpr hgj)).mp hm
      simpa [t,abs_mul,abs_div,abs_neg] using hm'
  · simp [hti]

theorem exists_generator_outside_line (a : ι→V) (ha:Submodule.span ℝ (Set.range a)=⊤)
    (hd:2≤Module.finrank ℝ V) (v : V) : ∃ i,a i∉line v := by
  classical
  by_contra! hn
  have htop : (⊤ : Submodule ℝ V)≤line v := by
    rw [← ha,Submodule.span_le]
    rintro _ ⟨j,rfl⟩
    exact hn j
  have he : line v=⊤:=top_unique htop
  have h : Module.finrank ℝ (line v)≤1 := by
    by_cases hv:v=0
    · rw [hv]
      change Module.finrank ℝ (Submodule.span ℝ ({0}:Set V))≤1
      rw [Submodule.span_zero_singleton,finrank_bot]
      omega
    · rw [finrank_span_singleton hv]
  rw [he,finrank_top] at h
  omega

theorem equator_support_dominates {κ : Type*} [Fintype κ] (a : ι→V) (b : κ→V)
    (w : ι→ℝ) (s : κ→ℝ) (hs:∀k,0≤s k)
    (ha:Submodule.span ℝ (Set.range a)=⊤) (hd:2≤Module.finrank ℝ V)
    (he:∀i (f : Module.Dual ℝ V),f (a i)=0→supportSum a w f=supportSum b s f) :
    ∀f : Module.Dual ℝ V,supportSum b s f≤supportSum a w f := by
  classical
  intro f
  by_contra! hgt
  have hf (i : ι) : f (a i)≠0:=fun hz=> (ne_of_lt hgt) (he i f hz)
  obtain ⟨x,hx,hfx⟩:=zonotope_support_attained b s hs f
  let p:=signApex a w f
  have hfp : f p=supportSum a w f:=signApex_support a w f
  obtain ⟨i,hi⟩:=exists_generator_outside_line a ha hd (x-p)
  obtain ⟨g,hg,hgz⟩:=dual_separate (line (x-p)) (a i) hi
  have hgp : g (x-p)=0:=hgz _ (Submodule.mem_span_singleton_self _)
  rw [LinearMap.map_sub] at hgp
  obtain ⟨t,ht,j,hj⟩:=hit_first_equator a f g hf ⟨i,hg⟩
  have hbound:=zonotope_support_upper b s (f+t • g) x hx
  have hsupp:=signApex_perturb_support a w f g t ht
  change (f+t • g) p=supportSum a w (f+t • g) at hsupp
  rw [← he j _ hj,← hsupp] at hbound
  simp only [LinearMap.add_apply,LinearMap.smul_apply,smul_eq_mul] at hbound
  rw [sub_eq_zero.mp hgp,hfx,hfp] at hbound
  linarith

end ZCap

#print axioms ZCap.signApex
#print axioms ZCap.signApex_mem
#print axioms ZCap.signApex_support
#print axioms ZCap.signApex_perturb_support
#print axioms ZCap.hit_first_equator
#print axioms ZCap.exists_generator_outside_line
#print axioms ZCap.equator_support_dominates
