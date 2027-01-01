import DGKUniform
namespace DGK
open Set Classical Metric
open scoped RealInnerProductSpace
noncomputable section
variable {E : Type*} [NormedAddCommGroup E]
variable {ι : Type*}

theorem contract_trans {P Q R : ι→E} (hPQ : Contract P Q) (hQR : Contract Q R) : Contract P R := by
  obtain ⟨p,hp,hp0,hp1,hpm⟩ := hPQ
  obtain ⟨q,hq,hq0,hq1,hqm⟩ := hQR
  let path := fun i => (Iic (1/2:ℝ)).piecewise (fun t => p i (2*t)) (fun t => q i (2*t-1))
  refine ⟨path,?_,?_,?_,?_⟩
  · intro i
    apply ContinuousOn.piecewise
    · rintro t ⟨_,ht⟩
      rw [frontier_Iic] at ht
      change t=1/2 at ht
      subst t
      norm_num [hp1,hq0]
    · rw [isClosed_Iic.closure_eq]
      exact (hp i).comp (continuous_const.mul continuous_id).continuousOn (by
        rintro t ⟨ht,ht'⟩
        exact ⟨by linarith [ht.1],by have H : t≤1/2 := ht'; linarith⟩)
    · rw [compl_Iic,closure_Ioi]
      exact (hq i).comp ((continuous_const.mul continuous_id).sub continuous_const).continuousOn (by
        rintro t ⟨ht,ht'⟩
        exact ⟨by have H : 1/2≤t := ht'; linarith,by linarith [ht.2]⟩)
  · intro i
    norm_num [path,piecewise,hp0]
  · intro i
    norm_num [path,piecewise,hq1]
  · intro i j s hs t ht hst
    change ‖path i t-path j t‖≤‖path i s-path j s‖
    by_cases hsl:s≤1/2 <;> by_cases htl:t≤1/2 <;> simp only [path,piecewise,mem_Iic,hsl,htl,if_true,if_false]
    · exact hpm i j ⟨by linarith [hs.1],by linarith⟩ ⟨by linarith [ht.1],by linarith⟩ (by linarith)
    · have H1 := hpm i j (show 2*s∈Icc (0:ℝ) 1 from ⟨by linarith [hs.1],by linarith⟩)
        (show (1:ℝ)∈Icc 0 1 by simp) (by linarith)
      have H2 := hqm i j (show (0:ℝ)∈Icc 0 1 by simp)
        (show 2*t-1∈Icc (0:ℝ) 1 from ⟨by linarith,by linarith [ht.2]⟩) (by linarith)
      exact H2.trans (by simpa [hq0,hp1] using H1)
    · exact False.elim (hsl (hst.trans htl))
    · exact hqm i j ⟨by linarith,by linarith [hs.2]⟩ ⟨by linarith,by linarith [ht.2]⟩ (by linarith)

theorem rotate_contract (P : ι→ℂ) (a : Circle) : Contract P (fun i => (a:ℂ)*P i) := by
  let path := fun i (t : ℝ) => ((Circle.exp (Complex.arg (a:ℂ)*t)):ℂ)*P i
  refine ⟨path,fun i => ?_,fun i => ?_,fun i => ?_,?_⟩
  · exact (((continuous_subtype_val.comp (Circle.isCoveringMap_exp.continuous.comp (continuous_const.mul continuous_id))).mul continuous_const) : Continuous (path i)).continuousOn
  · simp [path]
  · change ((Circle.exp (Complex.arg (a:ℂ)*1)):ℂ)*P i=(a:ℂ)*P i
    rw [mul_one,Circle.exp_arg]
  · intro i j s hs t ht hst
    change ‖path i t-path j t‖≤‖path i s-path j s‖
    simp only [path,← mul_sub,norm_mul,Circle.norm_coe,one_mul]
    exact le_rfl

theorem reflect_complex {n : ℂ} (hn : ‖n‖=1) (p : ℂ) : reflect n p=-(n^2)*(star p) := by
  rw [Complex.star_def]
  have hnorm : n*(starRingEnd ℂ) n=1 := by
    rw [Complex.mul_conj,Complex.normSq_eq_norm_sq,hn]
    norm_num
  have hnorm' : (starRingEnd ℂ) n*n=1 := by rwa [mul_comm] at hnorm
  have h : (⟪n,p⟫ : ℝ) = (p*(starRingEnd ℂ) n).re := Complex.inner n p
  unfold reflect perp parallel
  rw [h]
  change p-↑(p*(starRingEnd ℂ) n).re*n-↑(p*(starRingEnd ℂ) n).re*n = _
  calc
    p-↑(p*(starRingEnd ℂ) n).re*n-↑(p*(starRingEnd ℂ) n).re*n =
        p-(p*(starRingEnd ℂ) n+(starRingEnd ℂ) (p*(starRingEnd ℂ) n))*n := by
      rw [Complex.add_conj,Complex.ofReal_mul]
      norm_num
      ring
    _ = -(n^2)*(starRingEnd ℂ) p := by
      simp only [map_mul,Complex.conj_conj]
      have H : p*(starRingEnd ℂ) n*n=p := by rw [mul_assoc,hnorm',mul_one]
      linear_combination -H

theorem conj_contract {P : ι→ℂ} (n : Sphere ℂ) {l : ℝ} (hl : 0≤l) (hl' : l≤1)
    (hproj : ∀ i j,l*‖P i-P j‖≤‖perp (n:ℂ) (P i-P j)‖) :
    Contract P (fun i => l•star (P i)) := by
  let a : Circle := ⟨-((n:ℂ)^2),mem_sphere_zero_iff_norm.mpr (by rw [norm_neg,norm_pow,sphere_norm]; norm_num)⟩
  have H := reflection_contract P (n:ℂ) (sphere_norm n) hl hl' hproj
  have H' := rotate_contract (fun i => l•reflect (n:ℂ) (P i)) a⁻¹
  have he : (fun i => ((a⁻¹:Circle):ℂ)*(l•reflect (n:ℂ) (P i)))=(fun i => l•star (P i)) := by
    funext i
    rw [reflect_complex (sphere_norm n)]
    change (a:ℂ)⁻¹*(l•((a:ℂ)*star (P i)))=l•star (P i)
    simp [Complex.real_smul,mul_left_comm]
  rw [← he]
  exact contract_trans H H'

theorem sphere_conj_not_homotopic :
    ¬ContinuousMap.Homotopic (ContinuousMap.id (Sphere ℂ)) (sphereMap Complex.conjLIE) := by
  have he : sphereMap Complex.conjLIE=circleInv := by
    ext u : 1
    apply Subtype.ext
    exact (Circle.coe_inv_eq_conj u).symm
  rw [he]
  exact circle_no_reflection_homotopy

theorem planar_mesh_not_contract {ι : Type*} [Fintype ι] (v : ι→Sphere ℂ) {l ε : ℝ}
    (hl : 0<l) (hε : 2*ε<l) (hε' : ε<1) (hnet : ∀ u : Sphere ℂ,∃ i,dist (u:ℂ) (v i:ℂ)<ε) :
    ¬Contract (meshPoints v) (fun i => l•star (meshPoints v i)) := by
  intro h
  exact sphere_conj_not_homotopic (mesh_contract_homotopy v Complex.conjLIE hl hε hε' hnet h)

theorem planar_infinite_Helly (k : ℕ) :
    ∃ (ι : Type) (_ : Fintype ι) (P Q : ι→ℂ) (l : ℝ),
      0<l ∧ l≤1/2 ∧ (∀ i,Q i=l•star (P i)) ∧ Function.Injective P ∧ Function.Injective Q ∧
      (∀ i j,i≠j → ‖Q i-Q j‖<‖P i-P j‖) ∧
      (∀ S : Finset ι,S.card≤k → Contract (fun i : S => P i) (fun i : S => Q i)) ∧
      ¬Contract P Q := by
  obtain ⟨l,hl,hl',hlocal⟩ := uniform_finite_scale k
  let ε := l/4
  obtain ⟨V,hV⟩ := finite_net (E:=ℂ) (show 0<ε by dsimp [ε]; positivity)
  let v : V→Sphere ℂ := Subtype.val
  let P := meshPoints v
  let Q := fun i => l•star (P i)
  have hinjP : Function.Injective P := by
    intro i j hij
    cases i <;> cases j
    · rfl
    · have H := congrArg norm hij
      change ‖(0:ℂ)‖=‖(v _ :ℂ)‖ at H
      rw [norm_zero,sphere_norm] at H
      norm_num at H
    · have H := congrArg norm hij
      change ‖(v _ :ℂ)‖=‖(0:ℂ)‖ at H
      rw [norm_zero,sphere_norm] at H
      norm_num at H
    · congr
      exact Subtype.ext (Subtype.ext hij)
  have hinjQ : Function.Injective Q := by
    intro i j hij
    apply hinjP
    exact star_injective (smul_right_injective ℂ hl.ne' hij)
  refine ⟨Option V,inferInstance,P,Q,l,hl,hl',fun _ => rfl,hinjP,hinjQ,?_,?_,?_⟩
  · intro i j hij
    change ‖l•star (P i)-l•star (P j)‖<‖P i-P j‖
    rw [Complex.real_smul,Complex.real_smul,← mul_sub,Complex.star_def,← map_sub,norm_mul,Complex.norm_real,Real.norm_of_nonneg hl.le,Complex.norm_conj]
    have hp : 0<‖P i-P j‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (fun h => hij (hinjP h)))
    nlinarith
  · intro S hs
    obtain ⟨n,hn⟩ := hlocal S (by simpa using hs) (fun i => P i)
    exact conj_contract n hl.le (hl'.trans (by norm_num)) hn
  · exact planar_mesh_not_contract v (ε:=ε) hl (by dsimp [ε]; linarith) (by dsimp [ε]; linarith)
      (fun u => by obtain ⟨w,hw,huw⟩ := hV u; exact ⟨⟨w,hw⟩,huw⟩)
end
end DGK

#print axioms DGK.contract_trans
#print axioms DGK.rotate_contract
#print axioms DGK.reflect_complex
#print axioms DGK.conj_contract
#print axioms DGK.sphere_conj_not_homotopic
#print axioms DGK.planar_mesh_not_contract
#print axioms DGK.planar_infinite_Helly
