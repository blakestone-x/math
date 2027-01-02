import AbsKink
noncomputable section
namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {V : Type*} [AddCommGroup V] [Module ℝ V]

theorem plane_le_of_mem (a b x : V) (hx:x∈plane a b) : plane a x≤plane a b := by
  apply sup_le
  · exact le_sup_left
  · exact (Submodule.span_singleton_le_iff_mem x _).mpr hx

theorem plane_eq_of_mem_not_line (a b x : V) (hx:x∈plane a b) (hne:x∉line a) :
    plane a x=plane a b := le_antisymm (plane_le_of_mem _ _ _ hx)
      (plane_le_of_mem _ _ _ (plane_exchange _ _ _ hx hne))

theorem annihilator_zero_on_line (a x : V) (f : Module.Dual ℝ V) (hf:f a=0)
    (hx:x∈line a) : f x=0 := by
  obtain ⟨r,rfl⟩:=Submodule.mem_span_singleton.mp hx
  simp [hf]

def planeCoeff {ι : Type*} [Fintype ι] (a : ι→V) (w : ι→ℝ)
    (P : Submodule ℝ V) (f : Module.Dual ℝ V) : ℝ :=
  ∑ j,if a j∈P then w j*|f (a j)| else 0

theorem kink_planeCoeff {ι : Type*} [Fintype ι] (a : ι→V) (w : ι→ℝ)
    (P : Submodule ℝ V) (f g : Module.Dual ℝ V) (t : ℝ) (ht:0<t)
    (hf:∀x∈P,f x=0) (hs:∀j,a j∉P→|t*g (a j)|≤|f (a j)|) :
    (∑ j,w j*kink (f (a j)) (t*g (a j)))=2*t*planeCoeff a w P g := by
  unfold planeCoeff
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  by_cases hj:a j∈P
  · rw [if_pos hj,hf _ hj,kink_at_zero,abs_mul,abs_of_pos ht]
    ring
  · rw [if_neg hj,kink_zero_of_small _ _ (hs j hj),mul_zero,mul_zero]

theorem support_equator_plane_coeff {ι κ : Type*} [Fintype ι] [Fintype κ]
    (a : ι→V) (b : κ→V) (w : ι→ℝ) (s : κ→ℝ) (a₀ : V)
    (he:∀ f : Module.Dual ℝ V,f a₀=0→supportSum a w f=supportSum b s f)
    (P : Submodule ℝ V) (hP:a₀∈P) (g : Module.Dual ℝ V) (hga:g a₀=0) :
    planeCoeff a w P g=planeCoeff b s P g := by
  classical
  let c : ι⊕κ→V := Sum.elim a b
  let J := {j : ι⊕κ // c j∉P}
  obtain ⟨f,hf,hfJ⟩:=dual_separate_many P (fun j:J=>c j.val) (fun j=>j.property)
  let x : ι⊕κ→ℝ:=fun j=>f (c j)
  let y : ι⊕κ→ℝ:=fun j=>if c j∈P then 0 else g (c j)
  have hzero (j : ι⊕κ) : x j=0→y j=0 := by
    intro hz
    by_cases hj:c j∈P
    · simp [y,hj]
    · exact False.elim (hfJ ⟨j,hj⟩ hz)
  obtain ⟨t,ht,hts⟩:=exists_small_scale x y hzero
  have hta (j : ι) (hj:a j∉P) : |t*g (a j)|≤|f (a j)| := by
    simpa [x,y,c,hj] using hts (.inl j)
  have htb (j : κ) (hj:b j∉P) : |t*g (b j)|≤|f (b j)| := by
    simpa [x,y,c,hj] using hts (.inr j)
  have hfa:=hf a₀ hP
  have hp : (f+t • g) a₀=0:=by simp [hfa,hga]
  have hm : (f-t • g) a₀=0:=by simp [hfa,hga]
  have he' : (∑ j,w j*kink (f (a j)) (t*g (a j)))=
      ∑ j,s j*kink (f (b j)) (t*g (b j)) := by
    rw [← support_kink,← support_kink,he _ hp,he _ hm,he _ hfa]
  rw [kink_planeCoeff a w P f g t ht hf hta,kink_planeCoeff b s P f g t ht hf htb] at he'
  exact mul_left_cancel₀ (show 2*t≠0 by positivity) he'

theorem planeCoeff_eq_fiber {ι : Type*} [Fintype ι] (a : ι→V) (w : ι→ℝ) (a₀ v : V)
    (f : Module.Dual ℝ V) (hf:f a₀=0) :
    planeCoeff a w (plane a₀ v) f=
      ∑ j,if plane a₀ (a j)=plane a₀ v then w j*|f (a j)| else 0 := by
  classical
  unfold planeCoeff
  apply Finset.sum_congr rfl
  intro j _
  by_cases hj:a j∈line a₀
  · simp [annihilator_zero_on_line _ _ f hf hj]
  · have he : a j∈plane a₀ v ↔ plane a₀ (a j)=plane a₀ v :=
      ⟨fun h=>plane_eq_of_mem_not_line _ _ _ h hj,fun h=>h ▸ mem_plane_right _ _⟩
    simp only [he]

theorem support_eq_fiber_sum {ι : Type*} [Fintype ι] (a : ι→V) (w : ι→ℝ)
    (a₀ : V) (P : Finset (Submodule ℝ V)) (hP:∀j,plane a₀ (a j)∈P)
    (f : Module.Dual ℝ V) :
    supportSum a w f=∑ p∈P,∑ j,if plane a₀ (a j)=p then w j*|f (a j)| else 0 := by
  classical
  unfold supportSum
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  simp [hP j]

theorem support_equator_coeff_iff {ι κ : Type*} [Fintype ι] [Fintype κ]
    (a : ι→V) (b : κ→V) (w : ι→ℝ) (s : κ→ℝ) (a₀ : V) :
    (∀ f : Module.Dual ℝ V,f a₀=0→supportSum a w f=supportSum b s f) ↔
    (∀ v (f : Module.Dual ℝ V),f a₀=0→planeCoeff a w (plane a₀ v) f=planeCoeff b s (plane a₀ v) f) := by
  classical
  constructor
  · intro h v f hf
    exact support_equator_plane_coeff a b w s a₀ h _ (mem_plane_left _ _) f hf
  · intro h f hf
    let P := Finset.univ.image (fun j=>plane a₀ (a j)) ∪ Finset.univ.image (fun j=>plane a₀ (b j))
    have hPa (j : ι) : plane a₀ (a j)∈P:=Finset.mem_union_left _ (Finset.mem_image.mpr ⟨j,Finset.mem_univ _,rfl⟩)
    have hPb (j : κ) : plane a₀ (b j)∈P:=Finset.mem_union_right _ (Finset.mem_image.mpr ⟨j,Finset.mem_univ _,rfl⟩)
    rw [support_eq_fiber_sum a w a₀ P hPa f,support_eq_fiber_sum b s a₀ P hPb f]
    apply Finset.sum_congr rfl
    intro p hp
    rcases Finset.mem_union.mp hp with hpa|hpb
    · obtain ⟨j,_,rfl⟩:=Finset.mem_image.mp hpa
      rw [← planeCoeff_eq_fiber a w a₀ (a j) f hf,← planeCoeff_eq_fiber b s a₀ (a j) f hf,h _ f hf]
    · obtain ⟨j,_,rfl⟩:=Finset.mem_image.mp hpb
      rw [← planeCoeff_eq_fiber a w a₀ (b j) f hf,← planeCoeff_eq_fiber b s a₀ (b j) f hf,h _ f hf]

end ZCap
namespace ZCap
open Set Submodule
open scoped BigOperators

variable {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]
variable {ι : Type*}

def candidates (a : ι→V) (f : ι→ι) : Submodule ℝ V :=
  ⨅ i,plane (a i) (a (f i))

omit [FiniteDimensional ℝ V] in
theorem candidate_iff (a : ι→V) (x : V) :
    (∀ i,∃ j,x∈plane (a i) (a j)) ↔ ∃ f : ι→ι,x∈candidates a f := by
  constructor
  · intro h
    choose f hf using h
    exact ⟨f,(Submodule.mem_iInf _).mpr hf⟩
  · rintro ⟨f,hf⟩ i
    exact ⟨f i,(Submodule.mem_iInf _).mp hf i⟩

omit [FiniteDimensional ℝ V] in
theorem plane_finrank_le (a b : V) : Module.finrank ℝ (plane a b)≤2 := by
  classical
  have h : plane a b=Submodule.span ℝ ({a,b}:Set V) := by
    unfold plane line
    rw [← Submodule.span_union]
    rfl
  rw [h]
  have hcard:=finrank_span_finset_le_card (R:=ℝ) ({a,b}:Finset V)
  have he : (({a,b}:Finset V):Set V)={a,b} := by simp
  rw [Set.finrank,he] at hcard
  exact hcard.trans Finset.card_le_two

omit [FiniteDimensional ℝ V] in
theorem candidate_finrank (a : ι→V) (ha:Submodule.span ℝ (Set.range a)=⊤)
    (hd:3≤Module.finrank ℝ V) (f : ι→ι) :
    Module.finrank ℝ (candidates a f)≤1 := by
  by_contra! h
  have hle (i : ι) : candidates a f≤plane (a i) (a (f i)) := iInf_le _ i
  have he (i : ι) : candidates a f=plane (a i) (a (f i)) :=
    Submodule.eq_of_le_of_finrank_le (hle i) ((plane_finrank_le _ _).trans (by omega))
  have htop : (⊤ : Submodule ℝ V)≤candidates a f := by
    rw [← ha,Submodule.span_le]
    rintro _ ⟨i,rfl⟩
    rw [he i]
    exact mem_plane_left _ _
  have hC : candidates a f=⊤:=top_unique htop
  have hi : Nonempty ι := by
    by_contra hc
    haveI : IsEmpty ι:=not_nonempty_iff.mp hc
    rw [Set.range_eq_empty,Submodule.span_empty] at ha
    have hen : Module.finrank ℝ V=0 := by
      rw [← finrank_top,← ha,finrank_bot]
    omega
  obtain ⟨i⟩:=hi
  have h2 := plane_finrank_le (a i) (a (f i))
  rw [← he i,hC,finrank_top] at h2
  omega

omit [FiniteDimensional ℝ V] in
theorem finite_candidate_cover {ι κ : Type*} [Fintype ι] [Fintype κ] (a : ι→V) (b : κ→V)
    (w : ι→ℝ) (s : κ→ℝ) (hs:∀ k,0≤s k) (ha:Submodule.span ℝ (Set.range a)=⊤)
    (hd:3≤Module.finrank ℝ V)
    (he:∀ i (f : Module.Dual ℝ V),f (a i)=0→supportSum a w f=supportSum b s f) :
    (∀ f : ι→ι,Module.finrank ℝ (candidates a f)≤1) ∧
    (∀ k,0<s k→∃ f : ι→ι,b k∈candidates a f) := by
  refine ⟨candidate_finrank a ha hd,?_⟩
  intro k hk
  apply (candidate_iff a (b k)).mp
  intro i
  exact support_equator_candidate a b w s hs i k hk (he i)

end ZCap
namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {V : Type*} [AddCommGroup V] [Module ℝ V]

theorem normalized_equator_dual (a₀ v : V) (hv:v∉line a₀) :
    ∃ g : Module.Dual ℝ V,g a₀=0 ∧ g v=1 := by
  obtain ⟨f,hf,hz⟩:=dual_separate (line a₀) v hv
  refine ⟨(f v)⁻¹ • f,?_,?_⟩
  · simp [hz _ (Submodule.mem_span_singleton_self a₀)]
  · simp [hf]

theorem planeCoeff_scale {ι : Type*} [Fintype ι] (a : ι→V) (w : ι→ℝ)
    (a₀ v : V) (f g : Module.Dual ℝ V) (hf:f a₀=0) (hg:g a₀=0) (hgv:g v=1) :
    planeCoeff a w (plane a₀ v) f=|f v| * planeCoeff a w (plane a₀ v) g := by
  classical
  unfold planeCoeff
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  by_cases hj:a j∈plane a₀ v
  · obtain ⟨r,s,hr⟩:=(plane_mem_iff a₀ v (a j)).mp hj
    rw [if_pos hj,if_pos hj,← hr]
    simp [hf,hg,hgv,abs_mul]
    ring
  · simp [hj]

theorem planeCoeff_zero_of_line {ι : Type*} [Fintype ι] (a : ι→V) (w : ι→ℝ)
    (a₀ v : V) (f : Module.Dual ℝ V) (hf:f a₀=0) (hv:v∈line a₀) :
    planeCoeff a w (plane a₀ v) f=0 := by
  classical
  unfold planeCoeff
  apply Finset.sum_eq_zero
  intro j _
  by_cases hj:a j∈plane a₀ v
  · have hle : plane a₀ v≤line a₀ := sup_le le_rfl ((Submodule.span_singleton_le_iff_mem v _).mpr hv)
    simp [hj,annihilator_zero_on_line _ _ f hf (hle hj)]
  · simp [hj]

theorem finite_equator_coeff_test {ι κ : Type*} [Fintype ι] [Fintype κ]
    (a : ι→V) (b : κ→V) (w : ι→ℝ) (s : κ→ℝ) (a₀ : V)
    (g : ι⊕κ→Module.Dual ℝ V)
    (hga:∀ j,g j a₀=0) (hgv:∀ j,Sum.elim a b j∉line a₀→g j (Sum.elim a b j)=1) :
    (∀ f : Module.Dual ℝ V,f a₀=0→supportSum a w f=supportSum b s f) ↔
    (∀ j,planeCoeff a w (plane a₀ (Sum.elim a b j)) (g j)=
         planeCoeff b s (plane a₀ (Sum.elim a b j)) (g j)) := by
  classical
  constructor
  · intro h j
    exact (support_equator_coeff_iff a b w s a₀).mp h _ _ (hga j)
  · intro h f hf
    have he (j : ι⊕κ) : planeCoeff a w (plane a₀ (Sum.elim a b j)) f=
        planeCoeff b s (plane a₀ (Sum.elim a b j)) f := by
      by_cases hj:Sum.elim a b j∈line a₀
      · rw [planeCoeff_zero_of_line a w a₀ _ f hf hj,planeCoeff_zero_of_line b s a₀ _ f hf hj]
      · rw [planeCoeff_scale a w a₀ _ f (g j) hf (hga j) (hgv j hj),
          planeCoeff_scale b s a₀ _ f (g j) hf (hga j) (hgv j hj),h j]
    let P := Finset.univ.image (fun j=>plane a₀ (a j)) ∪ Finset.univ.image (fun j=>plane a₀ (b j))
    have hPa (j : ι) : plane a₀ (a j)∈P:=Finset.mem_union_left _ (Finset.mem_image.mpr ⟨j,Finset.mem_univ _,rfl⟩)
    have hPb (j : κ) : plane a₀ (b j)∈P:=Finset.mem_union_right _ (Finset.mem_image.mpr ⟨j,Finset.mem_univ _,rfl⟩)
    rw [support_eq_fiber_sum a w a₀ P hPa f,support_eq_fiber_sum b s a₀ P hPb f]
    apply Finset.sum_congr rfl
    intro p hp
    rcases Finset.mem_union.mp hp with hpa|hpb
    · obtain ⟨j,_,rfl⟩:=Finset.mem_image.mp hpa
      rw [← planeCoeff_eq_fiber a w a₀ (a j) f hf,← planeCoeff_eq_fiber b s a₀ (a j) f hf]
      exact he (.inl j)
    · obtain ⟨j,_,rfl⟩:=Finset.mem_image.mp hpb
      rw [← planeCoeff_eq_fiber a w a₀ (b j) f hf,← planeCoeff_eq_fiber b s a₀ (b j) f hf]
      exact he (.inr j)

theorem finite_test_family_exists {ι κ : Type*} (a : ι→V) (b : κ→V) (a₀ : V) :
    ∃ g : ι⊕κ→Module.Dual ℝ V,
      (∀j,g j a₀=0) ∧ (∀j,Sum.elim a b j∉line a₀→g j (Sum.elim a b j)=1) := by
  classical
  have h (j : ι⊕κ) : ∃ g : Module.Dual ℝ V,g a₀=0 ∧ (Sum.elim a b j∉line a₀→g (Sum.elim a b j)=1) := by
    by_cases hj:Sum.elim a b j∈line a₀
    · exact ⟨0,rfl,fun hh=>False.elim (hh hj)⟩
    · obtain ⟨g,ha,hv⟩:=normalized_equator_dual a₀ _ hj
      exact ⟨g,ha,fun _=>hv⟩
  choose g hg hv using h
  exact ⟨g,hg,hv⟩

theorem finite_all_equator_system {ι κ : Type*} [Fintype ι] [Fintype κ]
    (a : ι→V) (b : κ→V) :
    ∃ g : ι→ι⊕κ→Module.Dual ℝ V,
      (∀ i j,g i j (a i)=0) ∧
      (∀ i j,Sum.elim a b j∉line (a i)→g i j (Sum.elim a b j)=1) ∧
      ∀ w s, (∀ i (f : Module.Dual ℝ V),f (a i)=0→supportSum a w f=supportSum b s f) ↔
        ∀ i j,planeCoeff a w (plane (a i) (Sum.elim a b j)) (g i j)=
          planeCoeff b s (plane (a i) (Sum.elim a b j)) (g i j) := by
  classical
  choose g hga hgv using fun i=>finite_test_family_exists a b (a i)
  refine ⟨g,hga,hgv,?_⟩
  intro w s
  constructor
  · intro h i
    exact (finite_equator_coeff_test a b w s (a i) (g i) (hga i) (hgv i)).mp (h i)
  · intro h i
    exact (finite_equator_coeff_test a b w s (a i) (g i) (hga i) (hgv i)).mpr (h i)

end ZCap

#print axioms ZCap.plane_le_of_mem
#print axioms ZCap.plane_eq_of_mem_not_line
#print axioms ZCap.annihilator_zero_on_line
#print axioms ZCap.planeCoeff
#print axioms ZCap.kink_planeCoeff
#print axioms ZCap.support_equator_plane_coeff
#print axioms ZCap.planeCoeff_eq_fiber
#print axioms ZCap.support_eq_fiber_sum
#print axioms ZCap.support_equator_coeff_iff
#print axioms ZCap.candidates
#print axioms ZCap.candidate_iff
#print axioms ZCap.plane_finrank_le
#print axioms ZCap.candidate_finrank
#print axioms ZCap.finite_candidate_cover
#print axioms ZCap.normalized_equator_dual
#print axioms ZCap.planeCoeff_scale
#print axioms ZCap.planeCoeff_zero_of_line
#print axioms ZCap.finite_equator_coeff_test
#print axioms ZCap.finite_test_family_exists
#print axioms ZCap.finite_all_equator_system
