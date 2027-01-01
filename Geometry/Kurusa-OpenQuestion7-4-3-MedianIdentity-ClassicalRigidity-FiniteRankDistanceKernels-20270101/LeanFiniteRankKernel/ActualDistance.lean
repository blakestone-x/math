import Signature



namespace MedianKernel
open Classical Set Real
variable {X:Type*}
theorem kernel_diff_pairing (K:X→X→ℝ) (hs:∀ x y,K x y=K y x) (x y:X) :
    kernelBilin K hs (kernelVec K x-kernelVec K y) (kernelVec K x-kernelVec K y)=
      K x x+K y y-2*K x y := by
  simp only [map_sub,LinearMap.sub_apply,kernelBilin_on_generators]
  rw [hs y x]
  ring
noncomputable def flatDistanceKernel (D:X→X→ℝ) (O:X) (x y:X) : ℝ :=
  (D x O^2+D y O^2-D x y^2)/2
theorem flatKernel_symmetric (D:X→X→ℝ) (O:X) (hs:∀ x y,D x y=D y x) :
    ∀ x y,flatDistanceKernel D O x y=flatDistanceKernel D O y x := by
  intro x y
  unfold flatDistanceKernel
  rw [hs x y]
  ring
theorem flatKernel_squared_distance (D:X→X→ℝ) (O:X) (hs:∀ x y,D x y=D y x) (hd:∀ x,D x x=0) (x y:X) :
    kernelBilin (flatDistanceKernel D O) (flatKernel_symmetric D O hs)
      (kernelVec (flatDistanceKernel D O) x-kernelVec (flatDistanceKernel D O) y)
      (kernelVec (flatDistanceKernel D O) x-kernelVec (flatDistanceKernel D O) y)=D x y^2 := by
  rw [kernel_diff_pairing]
  simp [flatDistanceKernel,hd]
  ring
theorem flatKernel_injective (D:X→X→ℝ) (O:X) (hs:∀ x y,D x y=D y x) (hd:∀ x,D x x=0)
    (hsep:∀ x y,x≠y→D x y≠0) :
    Function.Injective (kernelVec (flatDistanceKernel D O)) := by
  intro x y H
  by_contra hn
  have HH:=flatKernel_squared_distance D O hs hd x y
  rw [H,sub_self,map_zero] at HH
  exact hsep x y hn (by nlinarith)
theorem flatKernel_positive_open (D:X→X→ℝ) (O:X) (hs:∀ x y,D x y=D y x) (hd:∀ x,D x x=0)
    (hsep:∀ x y,x≠y→D x y≠0) {S:Set X} (hopen:IsOpen (kernelVec (flatDistanceKernel D O) '' S))
    (hS:S.Nonempty) :
    ∀ v:kernelSpan (flatDistanceKernel D O),v≠0→
      0<kernelBilin (flatDistanceKernel D O) (flatKernel_symmetric D O hs) v v := by
  obtain ⟨x,hx⟩:=hS
  intro v hv
  apply flat_positive_of_open _ (flatKernel_symmetric D O hs) _ hopen hx hv
  intro i j hn
  rw [flatKernel_squared_distance D O hs hd]
  exact sq_pos_of_ne_zero (hsep i j hn)
noncomputable def hyperDistanceKernel (D:X→X→ℝ) (x y:X) := Real.cosh (D x y)
noncomputable def ellipticDistanceKernel (D:X→X→ℝ) (x y:X) := Real.cos (D x y)
theorem hyperKernel_symmetric (D:X→X→ℝ) (hs:∀ x y,D x y=D y x) :
    ∀ x y,hyperDistanceKernel D x y=hyperDistanceKernel D y x := by intro x y; simp [hyperDistanceKernel,hs x y]
theorem ellipticKernel_symmetric (D:X→X→ℝ) (hs:∀ x y,D x y=D y x) :
    ∀ x y,ellipticDistanceKernel D x y=ellipticDistanceKernel D y x := by intro x y; simp [ellipticDistanceKernel,hs x y]
theorem hyperKernel_distance (D:X→X→ℝ) (hs:∀ x y,D x y=D y x) (hn:∀ x y,0≤D x y) (x y:X) :
    Real.arcosh (kernelBilin (hyperDistanceKernel D) (hyperKernel_symmetric D hs)
      (kernelVec (hyperDistanceKernel D) x) (kernelVec (hyperDistanceKernel D) y))=D x y := by
  rw [kernelBilin_on_generators,hyperDistanceKernel,Real.arcosh_cosh (hn x y)]
theorem ellipticKernel_distance (D:X→X→ℝ) (hs:∀ x y,D x y=D y x) (hn:∀ x y,0≤D x y)
    (hπ:∀ x y,D x y≤π) (x y:X) :
    Real.arccos (kernelBilin (ellipticDistanceKernel D) (ellipticKernel_symmetric D hs)
      (kernelVec (ellipticDistanceKernel D) x) (kernelVec (ellipticDistanceKernel D) y))=D x y := by
  rw [kernelBilin_on_generators,ellipticDistanceKernel,Real.arccos_cos (hn x y) (hπ x y)]
theorem hyperKernel_projective_injective (D:X→X→ℝ) (hs:∀ x y,D x y=D y x) (hd:∀ x,D x x=0)
    (hsep:∀ x y,x≠y→D x y≠0) {x y:X} {c:ℝ}
    (H:kernelVec (hyperDistanceKernel D) x=c • kernelVec (hyperDistanceKernel D) y) : x=y := by
  apply curved_projective_injective (hyperDistanceKernel D) (hyperKernel_symmetric D hs) (fun x=>by simp [hyperDistanceKernel,hd]) _ H
  intro i j hn
  have Hgt:=Real.one_lt_cosh.mpr (hsep i j hn)
  unfold hyperDistanceKernel
  nlinarith
theorem ellipticKernel_projective_injective (D:X→X→ℝ) (hs:∀ x y,D x y=D y x) (hd:∀ x,D x x=0)
    (hsep:∀ x y,x≠y→0<D x y) (hsmall:∀ x y,D x y<π/2) {x y:X} {c:ℝ}
    (H:kernelVec (ellipticDistanceKernel D) x=c • kernelVec (ellipticDistanceKernel D) y) : x=y := by
  apply curved_projective_injective (ellipticDistanceKernel D) (ellipticKernel_symmetric D hs) (fun x=>by simp [ellipticDistanceKernel,hd]) _ H
  intro i j hn
  have Hpos:=Real.cos_pos_of_mem_Ioo ⟨by linarith [hsep i j hn,Real.pi_pos],hsmall i j⟩
  have Hlt:=Real.cos_lt_cos_of_nonneg_of_le_pi_div_two le_rfl (hsmall i j).le (hsep i j hn)
  rw [Real.cos_zero] at Hlt
  unfold ellipticDistanceKernel
  nlinarith [mul_pos Hpos (sub_pos.mpr Hlt)]
theorem hyperKernel_negative_orthogonal (D:X→X→ℝ) (hs:∀ x y,D x y=D y x) (hd:∀ x,D x x=0)
    (hsep:∀ x y,x≠y→D x y≠0) (S:Set X) (hopen:IsOpen (positiveCone (hyperDistanceKernel D) S)) {x:X} (hx:x∈S)
    {v:kernelSpan (hyperDistanceKernel D)} (hv:v≠0)
    (horth:kernelBilin (hyperDistanceKernel D) (hyperKernel_symmetric D hs) (kernelVec (hyperDistanceKernel D) x) v=0) :
    kernelBilin (hyperDistanceKernel D) (hyperKernel_symmetric D hs) v v<0 := by
  exact hyperbolic_orthogonal_negative (hyperDistanceKernel D) (hyperKernel_symmetric D hs)
    (fun x=>by simp [hyperDistanceKernel,hd]) (fun i j hn=>Real.one_lt_cosh.mpr (hsep i j hn))
    S hopen hx hv horth
theorem ellipticKernel_positive_orthogonal (D:X→X→ℝ) (hs:∀ x y,D x y=D y x) (hd:∀ x,D x x=0)
    (hsep:∀ x y,x≠y→0<D x y) (hsmall:∀ x y,D x y<π/2) (S:Set X)
    (hopen:IsOpen (positiveCone (ellipticDistanceKernel D) S)) {x:X} (hx:x∈S)
    {v:kernelSpan (ellipticDistanceKernel D)} (hv:v≠0)
    (horth:kernelBilin (ellipticDistanceKernel D) (ellipticKernel_symmetric D hs) (kernelVec (ellipticDistanceKernel D) x) v=0) :
    0<kernelBilin (ellipticDistanceKernel D) (ellipticKernel_symmetric D hs) v v := by
  apply elliptic_orthogonal_positive (ellipticDistanceKernel D) (ellipticKernel_symmetric D hs)
    (fun x=>by simp [ellipticDistanceKernel,hd]) _ S hopen hx hv horth
  intro i j hn
  have H:=Real.cos_lt_cos_of_nonneg_of_le_pi_div_two le_rfl (hsmall i j).le (hsep i j hn)
  simpa [ellipticDistanceKernel] using H
end MedianKernel

#print axioms MedianKernel.kernel_diff_pairing
#print axioms MedianKernel.flatDistanceKernel
#print axioms MedianKernel.flatKernel_symmetric
#print axioms MedianKernel.flatKernel_squared_distance
#print axioms MedianKernel.flatKernel_injective
#print axioms MedianKernel.flatKernel_positive_open
#print axioms MedianKernel.hyperDistanceKernel
#print axioms MedianKernel.ellipticDistanceKernel
#print axioms MedianKernel.hyperKernel_symmetric
#print axioms MedianKernel.ellipticKernel_symmetric
#print axioms MedianKernel.hyperKernel_distance
#print axioms MedianKernel.ellipticKernel_distance
#print axioms MedianKernel.hyperKernel_projective_injective
#print axioms MedianKernel.ellipticKernel_projective_injective
#print axioms MedianKernel.hyperKernel_negative_orthogonal
#print axioms MedianKernel.ellipticKernel_positive_orthogonal
