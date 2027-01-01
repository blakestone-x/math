import GlobalHill
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096
namespace Fenn
open Set Metric Classical Complex
noncomputable section

def remoteBad : Set (ℝ × ℂ × ℂ) :=
  (Icc 0 1 ×ˢ closedBall 0 4 ×ˢ sphere 0 1) ∩
  {q | (1/4:ℝ)≤‖q.2.1‖ ∧
    hill q.1 (q.2.1+q.2.2)=hill q.1 (q.2.1-q.2.2) ∧
    hill q.1 (q.2.1+q.2.2*q45)=hill q.1 (q.2.1-q.2.2*q45) ∧
    hill q.1 (q.2.1+q.2.2)=hill q.1 (q.2.1+q.2.2*q45)}

theorem small_localization : ∃ δ>0,∀ e:ℝ,0<e → e<δ → ∀ p u:ℂ,‖p‖≤4 → ‖u‖=1 →
    hill e (p+u)=hill e (p-u) → hill e (p+u*q45)=hill e (p-u*q45) →
    hill e (p+u)=hill e (p+u*q45) → ‖p‖<1/4 := by
  have c1 : Continuous (fun q:ℝ × ℂ × ℂ => hill q.1 (q.2.1+q.2.2)) := continuous_hill.comp (show Continuous (fun q:ℝ × ℂ × ℂ => (q.1,q.2.1+q.2.2)) by fun_prop)
  have c2 : Continuous (fun q:ℝ × ℂ × ℂ => hill q.1 (q.2.1-q.2.2)) := continuous_hill.comp (show Continuous (fun q:ℝ × ℂ × ℂ => (q.1,q.2.1-q.2.2)) by fun_prop)
  have c3 : Continuous (fun q:ℝ × ℂ × ℂ => hill q.1 (q.2.1+q.2.2*q45)) := continuous_hill.comp (show Continuous (fun q:ℝ × ℂ × ℂ => (q.1,q.2.1+q.2.2*q45)) by fun_prop)
  have c4 : Continuous (fun q:ℝ × ℂ × ℂ => hill q.1 (q.2.1-q.2.2*q45)) := continuous_hill.comp (show Continuous (fun q:ℝ × ℂ × ℂ => (q.1,q.2.1-q.2.2*q45)) by fun_prop)
  have c0 : Continuous (fun q:ℝ × ℂ × ℂ => ‖q.2.1‖) := by fun_prop
  have hK : IsCompact remoteBad := (isCompact_Icc.prod ((isCompact_closedBall 0 4).prod (isCompact_sphere 0 1))).inter_right
    ((isClosed_le (continuous_const : Continuous (fun _ : ℝ × ℂ × ℂ => (1/4:ℝ))) c0).inter ((isClosed_eq c1 c2).inter ((isClosed_eq c3 c4).inter (isClosed_eq c1 c3))))
  have hc : IsClosed (Prod.fst '' remoteBad) := (hK.image continuous_fst).isClosed
  have h0 : (0:ℝ)∉Prod.fst '' remoteBad := by
    rintro ⟨⟨e,p,u⟩,⟨⟨_,hp,hu⟩,hfar,h1,h2,h3⟩,he⟩
    change e=0 at he
    subst e
    have H := radial_equal_center_zero p u (by simpa [Metric.mem_closedBall,dist_zero_right] using hp) (by simpa [Metric.mem_sphere,dist_zero_right] using hu) h1 h2 h3
    change (1/4:ℝ)≤‖p‖ at hfar
    rw [H,norm_zero] at hfar
    norm_num at hfar
  obtain ⟨δ,hδ,hball⟩ := Metric.isOpen_iff.mp hc.isOpen_compl 0 (show (0:ℝ)∈(Prod.fst '' remoteBad)ᶜ from h0)
  refine ⟨min δ 1,lt_min hδ zero_lt_one,?_⟩
  intro e he hed p u hp hu h1 h2 h3
  by_contra hn
  have hmem : e∈ball (0:ℝ) δ := by rw [mem_ball,Real.dist_eq,sub_zero,abs_of_pos he]; exact hed.trans_le (min_le_left _ _)
  exact hball hmem ⟨(e,p,u),⟨⟨⟨he.le,(hed.trans_le (min_le_right _ _)).le⟩,by simpa [Metric.mem_closedBall,dist_zero_right] using hp,by simpa [Metric.mem_sphere,dist_zero_right] using hu⟩,le_of_not_gt hn,h1,h2,h3⟩,rfl⟩

theorem continuous_hill_counterexample :
    ∃ f:ℂ→ℝ, Continuous f ∧
      (∀ z:ℂ,0≤f z) ∧ (∀ z:ℂ,‖z‖<4 → 0<f z) ∧
      (∀ z:ℂ,4≤‖z‖ → f z=0) ∧
      ∀ p u:ℂ,‖p‖≤4 → ‖u‖=1 →
        ¬(f (p+u)=f (p-u) ∧ f (p+u*q45)=f (p-u*q45) ∧ f (p+u)=f (p+u*q45)) := by
  obtain ⟨δ1,hδ1,H1⟩ := local_complex_rectangle_obstruction
  obtain ⟨δ2,hδ2,H2⟩ := small_positive
  obtain ⟨δ3,hδ3,H3⟩ := small_localization
  let e := min δ1 (min δ2 δ3)/2
  have he:0<e := div_pos (lt_min hδ1 (lt_min hδ2 hδ3)) (by norm_num)
  have he1:e<δ1 := by dsimp [e]; have h:=min_le_left δ1 (min δ2 δ3); linarith
  have he2:e<δ2 := by dsimp [e]; have h: min δ1 (min δ2 δ3)≤δ2 := (min_le_right _ _).trans (min_le_left _ _); linarith
  have he3:e<δ3 := by dsimp [e]; have h: min δ1 (min δ2 δ3)≤δ3 := (min_le_right _ _).trans (min_le_right _ _); linarith
  refine ⟨hill e,(continuous_hill.comp (continuous_const.prodMk continuous_id)),fun z=>le_max_left _ _,?_,(fun z hz=>hill_outside e hz),?_⟩
  · intro z hz
    exact (H2 e he he2 z hz).trans_le (le_max_right _ _)
  intro p u hp hu hbad
  have hp' := H3 e he he3 p u hp hu hbad.1 hbad.2.1 hbad.2.2
  have hv : ‖u*q45‖=1 := by rw [norm_mul,hu,q45_norm,one_mul]
  have hvertex : ∀ z:ℂ,‖z‖≤5/4 → hill e z=16+height e z := by
    intro z hz
    have hz4:‖z‖<4 := by linarith
    have hc:cutoff z=1 := cutoff_one (by nlinarith [norm_nonneg z])
    unfold hill
    rw [max_eq_right (H2 e he he2 z hz4).le]
    unfold rawHill
    rw [hc]
    ring
  have hpu : ‖p+u‖≤5/4 := (norm_add_le _ _).trans (by linarith)
  have hmu : ‖p-u‖≤5/4 := (norm_sub_le _ _).trans (by linarith)
  have hpv : ‖p+u*q45‖≤5/4 := (norm_add_le _ _).trans (by linarith)
  have hmv : ‖p-u*q45‖≤5/4 := (norm_sub_le _ _).trans (by linarith)
  have Hbad : height e (p+u)=height e (p-u) ∧ height e (p+u*q45)=height e (p-u*q45) ∧ height e (p+u)=height e (p+u*q45) := by
    obtain ⟨h1,h2,h3⟩ := hbad
    rw [hvertex _ hpu,hvertex _ hmu] at h1
    rw [hvertex _ hpv,hvertex _ hmv] at h2
    rw [hvertex _ hpu,hvertex _ hpv] at h3
    exact ⟨by linarith,by linarith,by linarith⟩
  obtain ⟨a,b,rfl⟩ := frame_repr u p hu
  have hS : a^2+b^2≤1 := by
    have H : ‖u*zc a b‖^2≤1 := by nlinarith [norm_nonneg (u*zc a b)]
    rwa [norm_sq_frame u hu] at H
  have ha:a∈Icc (-1:ℝ) 1 := ⟨by nlinarith [sq_nonneg a,sq_nonneg b],by nlinarith [sq_nonneg a,sq_nonneg b]⟩
  have hb:b∈Icc (-1:ℝ) 1 := ⟨by nlinarith [sq_nonneg a,sq_nonneg b],by nlinarith [sq_nonneg a,sq_nonneg b]⟩
  exact H1 e a b u he he1 hu ha hb Hbad

theorem continuous_hill_counterexample_both_orientations :
    ∃ f:ℂ→ℝ, Continuous f ∧
      (∀ z:ℂ,0≤f z) ∧ (∀ z:ℂ,‖z‖<4 → 0<f z) ∧
      (∀ z:ℂ,4≤‖z‖ → f z=0) ∧
      ∀ p u:ℂ,‖p‖≤4 → ‖u‖=1 → ∀ v:ℂ,(v=q45 ∨ v=star q45) →
        ¬(f (p+u)=f (p-u) ∧ f (p+u*v)=f (p-u*v) ∧ f (p+u)=f (p+u*v)) := by
  obtain ⟨f,hc,hn,hp,ho,h⟩ := continuous_hill_counterexample
  refine ⟨f,hc,hn,hp,ho,?_⟩
  intro p u hp hu v hv
  rcases hv with rfl|rfl
  · exact h p u hp hu
  intro ⟨h1,h2,h3⟩
  have hvu:‖u*star q45‖=1 := by simp [hu,q45_norm]
  have hq:star q45*q45=1 := by
    rw [mul_comm]
    change q45*(starRingEnd ℂ) q45=1
    rw [Complex.mul_conj]
    rw [← Complex.sq_norm,q45_norm]
    norm_num
  have H : (u*star q45)*q45=u := by rw [mul_assoc,hq,mul_one]
  exact h p (u*star q45) hp hvu ⟨h2,by rw [H]; exact h1,by rw [H]; exact h3.symm⟩
theorem prescribed_rectangle_side_ratio : ‖(1:ℂ)+q45‖=(1+r)*‖(1:ℂ)-q45‖ := by
  have rp : 0<r := r_pos
  have hr3 : r^3=2*r := by rw [show r^3=r^2*r by ring,r_sq]
  have hp : ‖(1:ℂ)+q45‖^2=2+r := by
    rw [Complex.sq_norm,Complex.normSq_apply]
    simp only [Complex.add_re,Complex.add_im,Complex.one_re,Complex.one_im,q45,zc_re,zc_im,zero_add]
    field_simp [r_ne]
    nlinarith [r_sq,hr3]
  have hm : ‖(1:ℂ)-q45‖^2=2-r := by
    rw [Complex.sq_norm,Complex.normSq_apply]
    simp only [Complex.sub_re,Complex.sub_im,Complex.one_re,Complex.one_im,q45,zc_re,zc_im,zero_sub]
    field_simp [r_ne]
    nlinarith [r_sq,hr3]
  have H : ((1+r)*‖(1:ℂ)-q45‖)^2=‖(1:ℂ)+q45‖^2 := by
    rw [mul_pow,hm,hp]
    nlinarith [r_sq,hr3]
  have hnon : 0≤(1+r)*‖(1:ℂ)-q45‖ := mul_nonneg (by linarith) (norm_nonneg _)
  nlinarith [norm_nonneg ((1:ℂ)+q45)]
end
end Fenn

#print axioms Fenn.remoteBad
#print axioms Fenn.small_localization
#print axioms Fenn.continuous_hill_counterexample
#print axioms Fenn.continuous_hill_counterexample_both_orientations
#print axioms Fenn.prescribed_rectangle_side_ratio
