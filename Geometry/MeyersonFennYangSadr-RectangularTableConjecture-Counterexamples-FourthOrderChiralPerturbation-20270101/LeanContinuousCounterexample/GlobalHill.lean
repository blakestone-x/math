import ComplexBridge
set_option maxHeartbeats 3000000
set_option maxRecDepth 4096
namespace Fenn
open Set Metric Classical Complex
noncomputable section

def cutoff (z : ℂ) : ℝ := max 0 (min 1 (4-‖z‖^2))
def rawHill (e : ℝ) (z : ℂ) : ℝ := 16-‖z‖^2+cutoff z*(height e z+‖z‖^2)
def hill (e : ℝ) (z : ℂ) : ℝ := max 0 (rawHill e z)

theorem continuous_height : Continuous (fun q : ℝ × ℂ => height q.1 q.2) := by
  unfold height kCircle
  fun_prop
theorem continuous_rawHill : Continuous (fun q : ℝ × ℂ => rawHill q.1 q.2) := by
  unfold rawHill cutoff
  exact (by fun_prop : Continuous (fun q:ℝ × ℂ => 16-‖q.2‖^2)).add ((by fun_prop : Continuous (fun q:ℝ × ℂ => max 0 (min 1 (4-‖q.2‖^2)))).mul (continuous_height.add (by fun_prop)))
theorem continuous_hill : Continuous (fun q : ℝ × ℂ => hill q.1 q.2) :=
  continuous_const.max continuous_rawHill

theorem cutoff_zero {z : ℂ} (hz : 2≤‖z‖) : cutoff z=0 := by
  have h : 4-‖z‖^2≤0 := by nlinarith
  exact max_eq_left ((min_le_right _ _).trans h)

theorem cutoff_one {z : ℂ} (hz : ‖z‖^2≤3) : cutoff z=1 := by
  unfold cutoff
  rw [min_eq_left (by linarith),max_eq_right (by norm_num)]

theorem hill_outside (e : ℝ) {z : ℂ} (hz : 4≤‖z‖) : hill e z=0 := by
  have hc := cutoff_zero (show 2≤‖z‖ by linarith)
  have h : 16-‖z‖^2≤0 := by nlinarith
  simp [hill,rawHill,hc,max_eq_left h]

theorem rawHill_zero (z : ℂ) : rawHill 0 z=16-‖z‖^2 := by
  simp [rawHill,height]

theorem hill_zero (z : ℂ) : hill 0 z=max 0 (16-‖z‖^2) := by simp [hill,rawHill_zero]

def positivityBad : Set (ℝ × ℂ) := (Icc 0 1 ×ˢ closedBall 0 2)∩{q | rawHill q.1 q.2≤0}

theorem small_positive : ∃ δ>0,∀ e : ℝ,0<e → e<δ → ∀ z : ℂ,‖z‖<4 → 0<rawHill e z := by
  have hK : IsCompact positivityBad := (isCompact_Icc.prod (isCompact_closedBall 0 2)).inter_right
    (isClosed_le continuous_rawHill continuous_const)
  have hc : IsClosed (Prod.fst '' positivityBad) := (hK.image continuous_fst).isClosed
  have h0 : (0:ℝ)∉Prod.fst '' positivityBad := by
    rintro ⟨⟨e,z⟩,⟨⟨_,hz⟩,hraw⟩,he⟩
    change e=0 at he
    subst e
    change rawHill 0 z≤0 at hraw
    rw [rawHill_zero] at hraw
    have hnorm : ‖z‖≤2 := by simpa [Metric.mem_closedBall,dist_zero_right] using hz
    nlinarith [norm_nonneg z]
  obtain ⟨δ,hδ,hball⟩ := Metric.isOpen_iff.mp hc.isOpen_compl 0 (show (0:ℝ)∈(Prod.fst '' positivityBad)ᶜ from h0)
  refine ⟨min δ 1,lt_min hδ zero_lt_one,?_⟩
  intro e he hed z hz
  by_cases hnorm:‖z‖≤2
  · by_contra hn
    have hmem : e∈ball (0:ℝ) δ := by rw [mem_ball,Real.dist_eq,sub_zero,abs_of_pos he]; exact hed.trans_le (min_le_left _ _)
    exact hball hmem ⟨(e,z),⟨⟨⟨he.le,(hed.trans_le (min_le_right _ _)).le⟩,by simpa [Metric.mem_closedBall,dist_zero_right] using hnorm⟩,le_of_not_gt hn⟩,rfl⟩
  · have hc := cutoff_zero (le_of_not_ge hnorm)
    simp [rawHill,hc]
    nlinarith [norm_nonneg z]

theorem norm_sq_frame (u : ℂ) (hu : ‖u‖=1) (a b : ℝ) : ‖u*zc a b‖^2=a^2+b^2 := by
  rw [norm_mul,hu,one_mul,Complex.sq_norm,Complex.normSq_apply]
  simp only [zc_re,zc_im]
  ring

theorem norm_sq_frame_add (u : ℂ) (hu : ‖u‖=1) (a b : ℝ) :
    ‖u*zc a b+u‖^2=a^2+b^2+1+2*a := by
  rw [show u*zc a b+u=u*zc (1+a) b by rw [← zc_add_one,mul_add,mul_one],norm_sq_frame u hu]
  ring
theorem norm_sq_frame_sub (u : ℂ) (hu : ‖u‖=1) (a b : ℝ) :
    ‖u*zc a b-u‖^2=a^2+b^2+1-2*a := by
  rw [show u*zc a b-u=u*zc (-1+a) b by rw [← zc_sub_one,mul_sub,mul_one],norm_sq_frame u hu]
  ring
theorem frame_repr (u p : ℂ) (hu:‖u‖=1) : ∃ a b:ℝ,p=u*zc a b := by
  have hun : u≠0 := norm_ne_zero_iff.mp (by rw [hu]; norm_num)
  refine ⟨(p/u).re,(p/u).im,?_⟩
  have h : zc (p/u).re (p/u).im=p/u := by apply Complex.ext <;> rfl
  rw [h,mul_comm,div_mul_cancel₀ _ hun]

theorem radial_scalar_zero (a b : ℝ) (hS : a^2+b^2≤16)
    (h1 : max 0 (15-a^2-b^2-2*a)=max 0 (15-a^2-b^2+2*a))
    (h2 : max 0 (15-a^2-b^2-2*rotA a b)=max 0 (15-a^2-b^2+2*rotA a b))
    (h3 : max 0 (15-a^2-b^2-2*a)=max 0 (15-a^2-b^2-2*rotA a b)) :
    a=0 ∧ b=0 := by
  let S := a^2+b^2
  let c := rotA a b
  have hca : a+b=r*c := by dsimp [c,rotA]; field_simp [r_ne]
  have h1' : max 0 (15-S-2*a)=max 0 (15-S+2*a) := by simpa [S,sub_eq_add_neg,add_assoc,add_left_comm] using h1
  have h2' : max 0 (15-S-2*c)=max 0 (15-S+2*c) := by simpa [S,c,sub_eq_add_neg,add_assoc,add_left_comm] using h2
  have h3' : max 0 (15-S-2*a)=max 0 (15-S-2*c) := by simpa [S,c,sub_eq_add_neg,add_assoc,add_left_comm] using h3
  have hS' : S≤16 := hS
  by_cases hz:max 0 (15-S-2*a)=0
  · have hz1 : max 0 (15-S+2*a)=0 := h1'.symm.trans hz
    have hz2 : max 0 (15-S-2*c)=0 := h3'.symm.trans hz
    have hz3 : max 0 (15-S+2*c)=0 := h2'.symm.trans hz2
    have ha := (le_max_right 0 (15-S-2*a)).trans_eq hz
    have ha' := (le_max_right 0 (15-S+2*a)).trans_eq hz1
    have hc := (le_max_right 0 (15-S-2*c)).trans_eq hz2
    have hc' := (le_max_right 0 (15-S+2*c)).trans_eq hz3
    have A : -1/2≤a ∧ a≤1/2 := by constructor <;> linarith
    have C : -1/2≤c ∧ c≤1/2 := by constructor <;> linarith
    have hA2 : a^2≤1/4 := by nlinarith [mul_nonneg (show 0≤a+1/2 by linarith [A.1]) (show 0≤1/2-a by linarith [A.2])]
    have hC2 : c^2≤1/4 := by nlinarith [mul_nonneg (show 0≤c+1/2 by linarith [C.1]) (show 0≤1/2-c by linarith [C.2])]
    have AB : (a+b)^2≤1/2 := by rw [hca,mul_pow,r_sq]; linarith
    have B : b^2≤(2:ℝ)*((a+b)^2+a^2) := by nlinarith [sq_nonneg ((a+b)+a)]
    have h15 : 15≤S := by linarith
    exfalso
    dsimp [S] at h15
    nlinarith
  · have hpos : 0<max 0 (15-S-2*a) := lt_of_le_of_ne (le_max_left _ _) (Ne.symm hz)
    have hraw : 0<15-S-2*a := by by_contra hn; rw [max_eq_left (le_of_not_gt hn)] at hpos; linarith
    have hraw' : 0<15-S+2*a := by by_contra hn; rw [max_eq_left (le_of_not_gt hn)] at h1'; exact hz h1'
    have hrawc : 0<15-S-2*c := by by_contra hn; rw [max_eq_left (le_of_not_gt hn)] at h3'; exact hz h3'
    have hrawc' : 0<15-S+2*c := by
      by_contra hn
      rw [max_eq_left (le_of_not_gt hn),max_eq_right hrawc.le] at h2'
      linarith
    rw [max_eq_right hraw.le,max_eq_right hraw'.le] at h1'
    rw [max_eq_right hrawc.le,max_eq_right hrawc'.le] at h2'
    have ha:a=0 := by linarith
    have hc:c=0 := by linarith
    exact ⟨ha,by rw [ha,hc] at hca; simpa using hca⟩

theorem radial_equal_center_zero (p u : ℂ) (hp : ‖p‖≤4) (hu : ‖u‖=1)
    (h1 : hill 0 (p+u)=hill 0 (p-u))
    (h2 : hill 0 (p+u*q45)=hill 0 (p-u*q45))
    (h3 : hill 0 (p+u)=hill 0 (p+u*q45)) : p=0 := by
  obtain ⟨a,b,rfl⟩ := frame_repr u p hu
  have hS : a^2+b^2≤16 := by
    have H : ‖u*zc a b‖^2≤16 := by nlinarith [norm_nonneg (u*zc a b)]
    rwa [norm_sq_frame u hu] at H
  have hv : ‖u*q45‖=1 := by rw [norm_mul,hu,q45_norm,one_mul]
  rw [hill_zero,hill_zero,norm_sq_frame_add u hu,norm_sq_frame_sub u hu] at h1
  rw [rotation_frame u a b,hill_zero,hill_zero,norm_sq_frame_add _ hv,norm_sq_frame_sub _ hv] at h2
  rw [hill_zero,hill_zero,norm_sq_frame_add u hu] at h3
  have h3norm : ‖u*zc a b+u*q45‖^2=a^2+b^2+1+2*rotA a b := by rw [rotation_frame u a b,norm_sq_frame_add _ hv,rotation_norm]
  rw [h3norm] at h3
  have h2a : (rotA a b)^2+(rotB a b)^2+1+2*rotA a b=a^2+b^2+1+2*rotA a b := by rw [rotation_norm]
  have h2b : (rotA a b)^2+(rotB a b)^2+1-2*rotA a b=a^2+b^2+1-2*rotA a b := by rw [rotation_norm]
  rw [h2a,h2b] at h2
  have h1' : max 0 (15-a^2-b^2-2*a)=max 0 (15-a^2-b^2+2*a) := by
    convert h1 using 2 <;> ring
  have h2' : max 0 (15-a^2-b^2-2*rotA a b)=max 0 (15-a^2-b^2+2*rotA a b) := by
    convert h2 using 2 <;> ring
  have h3' : max 0 (15-a^2-b^2-2*a)=max 0 (15-a^2-b^2-2*rotA a b) := by
    convert h3 using 2 <;> ring
  obtain ⟨ha,hb⟩ := radial_scalar_zero a b hS h1' h2' h3'
  rw [ha,hb,show zc 0 0=0 by rfl,mul_zero]

end
end Fenn

#print axioms Fenn.cutoff
#print axioms Fenn.rawHill
#print axioms Fenn.hill
#print axioms Fenn.continuous_height
#print axioms Fenn.continuous_rawHill
#print axioms Fenn.continuous_hill
#print axioms Fenn.cutoff_zero
#print axioms Fenn.cutoff_one
#print axioms Fenn.hill_outside
#print axioms Fenn.rawHill_zero
#print axioms Fenn.hill_zero
#print axioms Fenn.positivityBad
#print axioms Fenn.small_positive
#print axioms Fenn.norm_sq_frame
#print axioms Fenn.norm_sq_frame_add
#print axioms Fenn.norm_sq_frame_sub
#print axioms Fenn.frame_repr
#print axioms Fenn.radial_scalar_zero
#print axioms Fenn.radial_equal_center_zero
