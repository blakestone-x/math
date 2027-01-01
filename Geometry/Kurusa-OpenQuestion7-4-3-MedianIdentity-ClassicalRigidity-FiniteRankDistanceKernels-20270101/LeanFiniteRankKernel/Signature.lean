import Metric
namespace MedianKernel
open Classical Set Filter
open scoped Topology
variable {V:Type*} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V] [IsTopologicalAddGroup V] [ContinuousSMul ℝ V]
theorem open_small_displacement {S:Set V} (hS:IsOpen S) {f:V} (hf:f∈S) (v:V) :
    ∃ t:ℝ,0<t∧f+t • v∈S := by
  have H:ContinuousAt (fun t:ℝ=>f+t • v) 0:=by fun_prop
  have Ht:Tendsto (fun t:ℝ=>f+t • v) (𝓝[>] (0:ℝ)) (𝓝 f):=by
    have HH:=H.tendsto
    rw [zero_smul,add_zero] at HH
    exact HH.mono_left nhdsWithin_le_nhds
  have hpos:∀ᶠ t:ℝ in 𝓝[>] (0:ℝ),0<t:=self_mem_nhdsWithin
  exact (hpos.and (Ht.eventually (hS.mem_nhds hf))).exists
variable {X:Type*}
noncomputable def positiveCone (K:X→X→ℝ) (S:Set X) : Set (kernelSpan K) :=
  {w | ∃ y∈S,∃ c:ℝ,0<c∧w=c • kernelVec K y}
theorem curved_projective_injective (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) (hd:∀ x,K x x=1)
    (hsep:∀ x y,x≠y→K x y^2≠1) {x y:X} {c:ℝ}
    (h:kernelVec K x=c • kernelVec K y) : x=y := by
  by_contra hn
  have H1:=congrArg (fun f:kernelSpan K=>f.val x) h
  have H2:=congrArg (fun f:kernelSpan K=>f.val y) h
  change K x x=c*K y x at H1
  change K x y=c*K y y at H2
  rw [hd,hs y x] at H1
  rw [hd,mul_one] at H2
  rw [←H2] at H1
  exact hsep x y hn (by simpa [pow_two] using H1.symm)
theorem curved_cone_orthogonal_sign {K:X→X→ℝ} (hs:∀ x y,K x y=K y x) (hd:∀ x,K x x=1)
    (S:Set X) (hopen:IsOpen (positiveCone K S)) {x:X} (hx:x∈S)
    {v:kernelSpan K} (hv:v≠0) (horth:kernelBilin K hs (kernelVec K x) v=0) :
    ∃ y:X,y≠x∧∃ t:ℝ,0<t∧∃ c:ℝ,0<c∧
      c*K x y=1∧1+t^2*kernelBilin K hs v v=c^2 := by
  have hf:kernelVec K x∈positiveCone K S:=⟨x,hx,1,by norm_num,by simp⟩
  obtain ⟨t,ht,hy⟩:=open_small_displacement hopen hf v
  obtain ⟨y,hyS,c,hc,heq⟩:=hy
  have H1:=congrArg (kernelBilin K hs (kernelVec K x)) heq
  simp only [map_add,map_smul,kernelBilin_on_generators,hd,horth,smul_eq_mul,mul_zero,add_zero] at H1
  have H2:=congrArg (fun f:kernelSpan K=>kernelBilin K hs f f) heq
  have horth':kernelBilin K hs v (kernelVec K x)=0:=(kernelBilin_symmetric K hs v _).trans horth
  simp only [map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,smul_eq_mul,
    kernelBilin_on_generators,hd,horth,horth',mul_zero,add_zero,zero_add,mul_one] at H2
  have hne:y≠x:=by
    intro H
    subst y
    rw [hd,mul_one] at H1
    rw [←H1,one_smul,add_eq_left] at heq
    exact hv ((smul_eq_zero.mp heq).resolve_left ht.ne')
  exact ⟨y,hne,t,ht,c,hc,H1.symm,by nlinarith⟩
theorem hyperbolic_orthogonal_negative (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) (hd:∀ x,K x x=1)
    (hgt:∀ x y,x≠y→1<K x y) (S:Set X) (hopen:IsOpen (positiveCone K S)) {x:X} (hx:x∈S)
    {v:kernelSpan K} (hv:v≠0) (horth:kernelBilin K hs (kernelVec K x) v=0) :
    kernelBilin K hs v v<0 := by
  obtain ⟨y,hy,t,ht,c,hc,H1,H2⟩:=curved_cone_orthogonal_sign hs hd S hopen hx hv horth
  have Hgt:=hgt x y hy.symm
  have hc1:c<1:=by nlinarith [mul_pos hc (sub_pos.mpr Hgt)]
  have hc2:c^2<1:=by nlinarith [mul_pos hc (sub_pos.mpr hc1)]
  by_contra H
  push Not at H
  nlinarith [mul_nonneg (sq_nonneg t) H]
theorem elliptic_orthogonal_positive (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) (hd:∀ x,K x x=1)
    (hlt:∀ x y,x≠y→K x y<1) (S:Set X) (hopen:IsOpen (positiveCone K S)) {x:X} (hx:x∈S)
    {v:kernelSpan K} (hv:v≠0) (horth:kernelBilin K hs (kernelVec K x) v=0) :
    0<kernelBilin K hs v v := by
  obtain ⟨y,hy,t,ht,c,hc,H1,H2⟩:=curved_cone_orthogonal_sign hs hd S hopen hx hv horth
  have Hlt:=hlt x y hy.symm
  have hc1:1<c:=by nlinarith [mul_pos hc (sub_pos.mpr Hlt)]
  have hc2:1<c^2:=by nlinarith [mul_pos hc (sub_pos.mpr hc1)]
  by_contra H
  push Not at H
  nlinarith [mul_nonpos_of_nonneg_of_nonpos (sq_nonneg t) H]
theorem flat_positive_of_open (K:X→X→ℝ) (hs:∀ x y,K x y=K y x)
    (hsep:∀ x y,x≠y→0<kernelBilin K hs (kernelVec K x-kernelVec K y) (kernelVec K x-kernelVec K y))
    {S:Set X} (hopen:IsOpen (kernelVec K '' S)) {x:X} (hx:x∈S) {v:kernelSpan K} (hv:v≠0) :
    0<kernelBilin K hs v v := by
  obtain ⟨t,ht,⟨y,hy,heq⟩⟩:=open_small_displacement hopen ⟨x,hx,rfl⟩ v
  have hdiff:kernelVec K y-kernelVec K x=t • v:=by rw [heq,add_sub_cancel_left]
  have hyne:y≠x:=by
    intro H; subst y
    rw [sub_self] at hdiff
    exact hv ((smul_eq_zero.mp hdiff.symm).resolve_left ht.ne')
  have H:=hsep y x hyne
  rw [hdiff] at H
  simp only [map_smul,LinearMap.smul_apply,smul_eq_mul] at H
  by_contra hbad
  push Not at hbad
  nlinarith [mul_nonpos_of_nonneg_of_nonpos (sq_nonneg t) hbad]
end MedianKernel

#print axioms MedianKernel.open_small_displacement
#print axioms MedianKernel.positiveCone
#print axioms MedianKernel.curved_projective_injective
#print axioms MedianKernel.curved_cone_orthogonal_sign
#print axioms MedianKernel.hyperbolic_orthogonal_negative
#print axioms MedianKernel.elliptic_orthogonal_positive
#print axioms MedianKernel.flat_positive_of_open
