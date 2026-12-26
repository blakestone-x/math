import PitmanMonodromy
open Set Filter
open scoped Topology
namespace PitmanFloquet

theorem ode_nonneg_on_initial_interval (y dy V : ℝ→ℝ)
    (hy : ∀ x,HasDerivAt y (dy x) x)
    (hdy : ∀ x,HasDerivAt dy (2*V x*y x) x)
    (hV : ∀ x∈Icc (0:ℝ) 1,0≤V x)
    (t : ℝ) (ht : t∈Ioc (0:ℝ) 1)
    (h0 : 0≤y 0) (h1 : 0≤y t) :
    ∀ x∈Icc 0 t,0≤y x := by
  let f : ℝ→ℝ := fun x=>y (t*x)
  let df : ℝ→ℝ := fun x=>t*dy (t*x)
  let U : ℝ→ℝ := fun x=>t^2*V (t*x)
  have hf (x : ℝ) : HasDerivAt f (df x) x := by
    convert (hy (t*x)).comp x ((hasDerivAt_id x).const_mul t) using 1
    <;> simp [f,df] <;> ring
  have hdf (x : ℝ) : HasDerivAt df (2*U x*f x) x := by
    convert ((hdy (t*x)).comp x ((hasDerivAt_id x).const_mul t)).const_mul t using 1
    <;> simp [U,df,f] <;> ring
  have hU (x : ℝ) (hx : x∈Icc (0:ℝ) 1) : 0≤U x := by
    unfold U
    exact mul_nonneg (sq_nonneg _) (hV _ ⟨mul_nonneg ht.1.le hx.1,(mul_le_of_le_one_right ht.1.le hx.2).trans ht.2⟩)
  have hfn := ode_nonneg_on_unit f df U hf hdf hU (by simpa [f] using h0) (by simpa [f] using h1)
  intro x hx
  have hxt : x/t∈Icc (0:ℝ) 1 := ⟨div_nonneg hx.1 ht.1.le,(div_le_one ht.1).mpr hx.2⟩
  have h := hfn (x/t) hxt
  unfold f at h
  simpa [mul_div_cancel₀,ht.1.ne',mul_comm t x] using h

theorem ode_monotone_derivative (y dy V : ℝ→ℝ)
    (hdy : ∀ x,HasDerivAt dy (2*V x*y x) x)
    (hV : ∀ x∈Icc (0:ℝ) 1,0≤V x)
    (t : ℝ) (ht : t∈Icc (0:ℝ) 1)
    (hyn : ∀ x∈Icc 0 t,0≤y x) : MonotoneOn dy (Icc 0 t) := by
  have hc : Continuous dy := continuous_iff_continuousAt.mpr (fun x=>(hdy x).continuousAt)
  apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc 0 t) hc.continuousOn
    (fun x _=>(hdy x).hasDerivWithinAt)
  intro x hx
  have hx' := interior_subset hx
  exact mul_nonneg (mul_nonneg (by norm_num) (hV x ⟨hx'.1,hx'.2.trans ht.2⟩)) (hyn x hx')

theorem linear_lower_from_derivative (y dy : ℝ→ℝ) (hy : ∀ x,HasDerivAt y (dy x) x)
    (t : ℝ) (ht : 0≤t) (m : ℝ)
    (hd : ∀ x∈Icc 0 t,m≤dy x) :
    y 0+m*t≤y t := by
  let z : ℝ→ℝ := fun x=>y x-m*x
  have hz (x : ℝ) : HasDerivAt z (dy x-m) x := by
    convert (hy x).sub ((hasDerivAt_id x).const_mul m) using 1 <;> simp [z]
  have hzc : Continuous z := continuous_iff_continuousAt.mpr (fun x=>(hz x).continuousAt)
  have hm : MonotoneOn z (Icc 0 t) :=
    monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc 0 t) hzc.continuousOn
      (fun x _=>(hz x).hasDerivWithinAt) (fun x hx=>sub_nonneg.mpr (hd x (interior_subset hx)))
  have h := hm ⟨le_rfl,ht⟩ ⟨ht,le_rfl⟩ ht
  unfold z at h
  linarith

theorem positive_ivp_no_zero (y dy V : ℝ→ℝ)
    (hy : ∀ x,HasDerivAt y (dy x) x)
    (hdy : ∀ x,HasDerivAt dy (2*V x*y x) x)
    (hV : ∀ x∈Icc (0:ℝ) 1,0≤V x)
    (h0 : 0≤y 0) (hd0 : 0≤dy 0) (hpos : 0<y 0 ∨ 0<dy 0)
    (t : ℝ) (ht : t∈Ioc (0:ℝ) 1) :
    y t≠0 := by
  intro hzero
  have hyn := ode_nonneg_on_initial_interval y dy V hy hdy hV t ht h0 hzero.ge
  have hd := ode_monotone_derivative y dy V hdy hV t ⟨ht.1.le,ht.2⟩ hyn
  have hb := linear_lower_from_derivative y dy hy t ht.1.le (dy 0)
    (fun x hx=>hd ⟨le_rfl,ht.1.le⟩ hx hx.1)
  rw [hzero] at hb
  rcases hpos with h|h
  · nlinarith [mul_nonneg hd0 ht.1.le]
  · nlinarith [mul_pos h ht.1]

theorem positive_ivp (y dy V : ℝ→ℝ)
    (hy : ∀ x,HasDerivAt y (dy x) x)
    (hdy : ∀ x,HasDerivAt dy (2*V x*y x) x)
    (hV : ∀ x∈Icc (0:ℝ) 1,0≤V x)
    (h0 : 0≤y 0) (hd0 : 0≤dy 0) (hpos : 0<y 0 ∨ 0<dy 0)
    (t : ℝ) (ht : t∈Ioc (0:ℝ) 1) :
    0<y t := by
  have hc : Continuous y := continuous_iff_continuousAt.mpr (fun x=>(hy x).continuousAt)
  by_contra! hneg
  have hstrict : y t<0 := lt_of_le_of_ne hneg (positive_ivp_no_zero y dy V hy hdy hV h0 hd0 hpos t ht)
  have hex : ∃ a∈Icc (0:ℝ) t,0<y a := by
    rcases hpos with h|h
    · exact ⟨0,⟨le_rfl,ht.1.le⟩,h⟩
    · have hdc : Continuous dy := continuous_iff_continuousAt.mpr (fun x=>(hdy x).continuousAt)
      obtain ⟨δ,hδ,hclose⟩ := Metric.continuousAt_iff.mp (hdc.continuousAt (x:=0)) (dy 0/2) (by linarith)
      let a := min (t/2) (δ/2)
      have ha : 0<a := lt_min (by linarith [ht.1]) (by linarith)
      have hat : a≤t := (min_le_left _ _).trans (by linarith [ht.1])
      have haδ : a<δ := (min_le_right _ _).trans_lt (by linarith)
      have hder (x : ℝ) (hx : x∈Icc (0:ℝ) a) : dy 0/2≤dy x := by
        have hxδ : dist x 0<δ := by rw [Real.dist_eq,sub_zero,abs_of_nonneg hx.1]; exact hx.2.trans_lt haδ
        have hh := hclose hxδ
        rw [Real.dist_eq,abs_lt] at hh
        linarith
      have hh := linear_lower_from_derivative y dy hy a ha.le (dy 0/2) hder
      refine ⟨a,⟨ha.le,hat⟩,?_⟩
      nlinarith [mul_pos (by linarith : 0<dy 0/2) ha]
  obtain ⟨a,ha,hya⟩ := hex
  obtain ⟨b,hb,hyb⟩ := intermediate_value_Icc' ha.2 hc.continuousOn ⟨hstrict.le,hya.le⟩
  have hb0 : 0<b := by
    apply lt_of_le_of_ne (ha.1.trans hb.1)
    intro h
    rw [←h] at hyb
    have hh := hb.1
    rw [←h] at hh
    have he : a=0 := le_antisymm hh ha.1
    rw [he] at hya
    linarith
  exact positive_ivp_no_zero y dy V hy hdy hV h0 hd0 hpos b ⟨hb0,hb.2.trans ht.2⟩ hyb

theorem positive_ivp_lower (y dy V : ℝ→ℝ)
    (hy : ∀ x,HasDerivAt y (dy x) x)
    (hdy : ∀ x,HasDerivAt dy (2*V x*y x) x)
    (hV : ∀ x∈Icc (0:ℝ) 1,0≤V x)
    (h0 : 0≤y 0) (hd0 : 0≤dy 0) (hpos : 0<y 0 ∨ 0<dy 0) :
    (∀ x∈Icc (0:ℝ) 1, y 0+dy 0*x≤y x) ∧ MonotoneOn dy (Icc (0:ℝ) 1) := by
  have hyn (x : ℝ) (hx : x∈Icc (0:ℝ) 1) : 0≤y x := by
    by_cases h:x=0
    · simpa [h] using h0
    · exact (positive_ivp y dy V hy hdy hV h0 hd0 hpos x ⟨lt_of_le_of_ne hx.1 (Ne.symm h),hx.2⟩).le
  have hd := ode_monotone_derivative y dy V hdy hV 1 (by norm_num) hyn
  refine ⟨?_ ,hd⟩
  intro x hx
  exact linear_lower_from_derivative y dy hy x hx.1 (dy 0)
    (fun t ht=>hd (by norm_num) ⟨ht.1,ht.2.trans hx.2⟩ ht.1)
theorem positive_ivp_strict_derivative (y dy V : ℝ→ℝ)
    (hy : ∀ x,HasDerivAt y (dy x) x)
    (hdy : ∀ x,HasDerivAt dy (2*V x*y x) x)
    (hV : ∀ x∈Icc (0:ℝ) 1,0≤V x)
    (h0 : 0≤y 0) (hd0 : 0≤dy 0) (hpos : 0<y 0 ∨ 0<dy 0)
    (hVpos : ∃ x∈Ioo (0:ℝ) 1,0<V x) :
    dy 0<dy 1 := by
  have hm := (positive_ivp_lower y dy V hy hdy hV h0 hd0 hpos).2
  by_contra! hh
  obtain ⟨x,hx,hVx⟩ := hVpos
  have hconst : dy =ᶠ[𝓝 x] fun _=>dy 0 := by
    filter_upwards [Icc_mem_nhds hx.1 hx.2] with t ht
    exact le_antisymm ((hm ht (by norm_num) ht.2).trans hh) (hm (by norm_num) ht ht.1)
  have hzero := hconst.deriv_eq
  rw [(hdy x).deriv,deriv_const] at hzero
  have hypos := positive_ivp y dy V hy hdy hV h0 hd0 hpos x ⟨hx.1,hx.2.le⟩
  nlinarith [mul_pos hVx hypos]

theorem fundamental_representation (u v du dv V y dy : ℝ→ℝ)
    (hu : ∀ x,HasDerivAt u (du x) x) (hv : ∀ x,HasDerivAt v (dv x) x)
    (hdu : ∀ x,HasDerivAt du (2*V x*u x) x) (hdv : ∀ x,HasDerivAt dv (2*V x*v x) x)
    (hy : ∀ x,HasDerivAt y (dy x) x) (hdy : ∀ x,HasDerivAt dy (2*V x*y x) x)
    (u0 : u 0=1) (v0 : v 0=0) (du0 : du 0=0) (dv0 : dv 0=1) :
    ∀ x,y x=y 0*u x+dy 0*v x := by
  intro x
  have huv := ode_wr_constant u v du dv V hu hv hdu hdv x
  have hyv := ode_wr_constant y v dy dv V hy hv hdy hdv x
  have huy := ode_wr_constant u y du dy V hu hy hdu hdy x
  rw [u0,v0,du0,dv0] at huv
  rw [v0,dv0] at hyv
  rw [u0,du0] at huy
  calc
    y x=(dv x*u x-du x*v x)*y x := by nlinarith [congrArg (fun z:ℝ=>z*y x) huv]
    _=(dv x*y x-dy x*v x)*u x+(dy x*u x-du x*y x)*v x := by ring
    _=y 0*u x+dy 0*v x := by
      have he1 : dv x*y x-dy x*v x=y 0 := by linarith
      have he2 : dy x*u x-du x*y x=dy 0 := by linarith
      rw [he1,he2]

theorem fundamental_periodic_shift (u v du dv V : ℝ→ℝ)
    (hu : ∀ x,HasDerivAt u (du x) x) (hv : ∀ x,HasDerivAt v (dv x) x)
    (hdu : ∀ x,HasDerivAt du (2*V x*u x) x) (hdv : ∀ x,HasDerivAt dv (2*V x*v x) x)
    (u0 : u 0=1) (v0 : v 0=0) (du0 : du 0=0) (dv0 : dv 0=1)
    (hper : Function.Periodic V 1) :
    (∀ x,u (x+1)=u 1*u x+du 1*v x) ∧ (∀ x,v (x+1)=v 1*u x+dv 1*v x) := by
  have hshift (y dy : ℝ→ℝ) (hy : ∀ x,HasDerivAt y (dy x) x)
      (hdy : ∀ x,HasDerivAt dy (2*V x*y x) x) (x : ℝ) :
      y (x+1)=y 1*u x+dy 1*v x := by
    let z : ℝ→ℝ := fun x=>y (x+1)
    let dz : ℝ→ℝ := fun x=>dy (x+1)
    have hz (x : ℝ) : HasDerivAt z (dz x) x := by
      simpa [z,dz] using (hy (x+1)).comp x ((hasDerivAt_id x).add_const 1)
    have hdz (x : ℝ) : HasDerivAt dz (2*V x*z x) x := by
      simpa [z,dz,hper x] using (hdy (x+1)).comp x ((hasDerivAt_id x).add_const 1)
    simpa [z,dz] using fundamental_representation u v du dv V z dz hu hv hdu hdv hz hdz u0 v0 du0 dv0 x
  exact ⟨hshift u du hu hdu,hshift v dv hv hdv⟩

theorem positiveFloquet_of_fundamental_IVP (u v du dv V : ℝ→ℝ)
    (hu : ∀ x,HasDerivAt u (du x) x) (hv : ∀ x,HasDerivAt v (dv x) x)
    (hdu : ∀ x,HasDerivAt du (2*V x*u x) x) (hdv : ∀ x,HasDerivAt dv (2*V x*v x) x)
    (u0 : u 0=1) (v0 : v 0=0) (du0 : du 0=0) (dv0 : dv 0=1)
    (hper : Function.Periodic V 1) (hV : ∀ x∈Icc (0:ℝ) 1,0≤V x)
    (hVpos : ∃ x∈Ioo (0:ℝ) 1,0<V x) :
    ∃ P : ODEPair,P.V=V := by
  have hu0 : 0≤u 0 := by rw [u0]; norm_num
  have hv0 : 0≤v 0 := by rw [v0]
  have hdu0 : 0≤du 0 := by rw [du0]
  have hdv0 : 0≤dv 0 := by rw [dv0]; norm_num
  have hup : 0<u 0 ∨ 0<du 0 := Or.inl (by rw [u0]; norm_num)
  have hvp : 0<v 0 ∨ 0<dv 0 := Or.inr (by rw [dv0]; norm_num)
  have hul := positive_ivp_lower u du V hu hdu hV hu0 hdu0 hup
  have hvl := positive_ivp_lower v dv V hv hdv hV hv0 hdv0 hvp
  have hu1 := hul.1 1 (by norm_num)
  rw [u0,du0,zero_mul,add_zero] at hu1
  have hdv1 := hvl.2 (by norm_num : (0:ℝ)∈Icc 0 1) (by norm_num : (1:ℝ)∈Icc 0 1) (by norm_num)
  rw [dv0] at hdv1
  have hv1 := positive_ivp v dv V hv hdv hV hv0 hdv0 hvp 1 (by norm_num)
  have hdu1 := positive_ivp_strict_derivative u du V hu hdu hV hu0 hdu0 hup hVpos
  rw [du0] at hdu1
  have hshift := fundamental_periodic_shift u v du dv V hu hv hdu hdv u0 v0 du0 dv0 hper
  let Q : FundamentalData := ⟨u,v,du,dv,V,hu,hv,hdu,hdv,hV,u0,v0,du0,dv0,hu1,hdv1,hv1,hdu1,hshift.1,hshift.2⟩
  exact Q.positiveFloquet
#print axioms ode_nonneg_on_initial_interval
#print axioms positive_ivp_no_zero
#print axioms positive_ivp
#print axioms positive_ivp_lower
#print axioms positive_ivp_strict_derivative
#print axioms fundamental_representation
#print axioms fundamental_periodic_shift
#print axioms positiveFloquet_of_fundamental_IVP
end PitmanFloquet
