import PitmanODE
open Set Filter
open scoped Topology
namespace PitmanFloquet

theorem ode_nonneg_on_unit (y dy V : ℝ→ℝ)
    (hy : ∀ x,HasDerivAt y (dy x) x)
    (hdy : ∀ x,HasDerivAt dy (2*V x*y x) x)
    (hV : ∀ x∈Icc (0:ℝ) 1,0≤V x)
    (h0 : 0≤y 0) (h1 : 0≤y 1) :
    ∀ x∈Icc (0:ℝ) 1,0≤y x := by
  intro x hx
  by_contra! hneg
  have hc : Continuous y := continuous_iff_continuousAt.mpr (fun t=>(hy t).continuousAt)
  let L := Icc 0 x ∩ y ⁻¹' {0}
  let R := Icc x 1 ∩ y ⁻¹' {0}
  have hLc : IsCompact L := isCompact_Icc.inter_right (isClosed_singleton.preimage hc)
  have hRc : IsCompact R := isCompact_Icc.inter_right (isClosed_singleton.preimage hc)
  have hLn : L.Nonempty := by
    obtain ⟨a,ha,hya⟩ := intermediate_value_Icc' hx.1 hc.continuousOn ⟨hneg.le,h0⟩
    exact ⟨a,ha,hya⟩
  have hRn : R.Nonempty := by
    obtain ⟨b,hb,hyb⟩ := intermediate_value_Icc hx.2 hc.continuousOn ⟨hneg.le,h1⟩
    exact ⟨b,hb,hyb⟩
  let a := sSup L
  let b := sInf R
  have ha := hLc.isGreatest_sSup hLn
  have hb := hRc.isLeast_sInf hRn
  have hal : a∈L := ha.1
  have hbr : b∈R := hb.1
  have hya : y a=0 := hal.2
  have hyb : y b=0 := hbr.2
  have hax : a<x := lt_of_le_of_ne hal.1.2 (by intro h; rw [h] at hya; linarith)
  have hxb : x<b := lt_of_le_of_ne hbr.1.1 (by intro h; rw [←h] at hyb; linarith)
  have hab : a<b := hax.trans hxb
  have hnotpos (t : ℝ) (ht : t∈Icc a b) : y t≤0 := by
    by_contra! hpos
    by_cases htx:t≤x
    · obtain ⟨z,hz,hyz⟩ := intermediate_value_Icc' htx hc.continuousOn ⟨hneg.le,hpos.le⟩
      have hza : a<z := by
        have hat : a<t := lt_of_le_of_ne ht.1 (by intro h; rw [h] at hya; linarith)
        exact hat.trans_le hz.1
      have hzL : z∈L := ⟨⟨hal.1.1.trans (ht.1.trans hz.1),hz.2⟩,hyz⟩
      exact (not_lt_of_ge (ha.2 hzL)) hza
    · have hxt : x≤t := le_of_not_ge htx
      obtain ⟨z,hz,hyz⟩ := intermediate_value_Icc hxt hc.continuousOn ⟨hneg.le,hpos.le⟩
      have htb : t<b := lt_of_le_of_ne ht.2 (by intro h; rw [←h] at hyb; linarith)
      have hzb : z<b := hz.2.trans_lt htb
      have hzR : z∈R := ⟨⟨hz.1,hz.2.trans (ht.2.trans hbr.1.2)⟩,hyz⟩
      exact (not_lt_of_ge (hb.2 hzR)) hzb
  have hconc : ConcaveOn ℝ (Icc a b) y := by
    apply concaveOn_of_hasDerivWithinAt2_nonpos (convex_Icc a b) hc.continuousOn
      (fun t _=>(hy t).hasDerivWithinAt) (fun t _=>(hdy t).hasDerivWithinAt)
    intro t ht
    have ht' := interior_subset ht
    exact mul_nonpos_of_nonneg_of_nonpos (mul_nonneg (by norm_num) (hV t ⟨hal.1.1.trans ht'.1,ht'.2.trans hbr.1.2⟩)) (hnotpos t ht')
  have h1a : a∈Icc a b := ⟨le_rfl,hab.le⟩
  have h1b : b∈Icc a b := ⟨hab.le,le_rfl⟩
  let A := (b-x)/(b-a)
  let B := (x-a)/(b-a)
  have hA : 0≤A := div_nonneg (by linarith) (by linarith)
  have hB : 0≤B := div_nonneg (by linarith) (by linarith)
  have hAB : A+B=1 := by unfold A B; field_simp [sub_ne_zero.mpr hab.ne']; ring
  have h := hconc.2 h1a h1b hA hB hAB
  rw [hya,hyb] at h
  simp only [smul_eq_mul,mul_zero,add_zero] at h
  have he : A*a+B*b=x := by unfold A B; field_simp [sub_ne_zero.mpr hab.ne']; ring
  rw [he] at h
  linarith

theorem ode_wr_constant (f g df dg V : ℝ→ℝ)
    (hf : ∀ x,HasDerivAt f (df x) x) (hg : ∀ x,HasDerivAt g (dg x) x)
    (hdf : ∀ x,HasDerivAt df (2*V x*f x) x) (hdg : ∀ x,HasDerivAt dg (2*V x*g x) x) :
    ∀ x,df x*g x-dg x*f x=df 0*g 0-dg 0*f 0 := by
  have hw (x : ℝ) : HasDerivAt (fun t=>df t*g t-dg t*f t) 0 x := by
    convert ((hdf x).mul (hg x)).sub ((hdg x).mul (hf x)) using 1 <;> ring
  intro x
  exact is_const_of_deriv_eq_zero (fun t=>(hw t).differentiableAt) (fun t=>(hw t).deriv) x 0

theorem floquet_pos_extend (f : ℝ→ℝ) (k : ℝ)
    (hshift : ∀ x,f (x+1)=Real.exp k*f x)
    (hpos : ∀ x∈Icc (0:ℝ) 1,0<f x) : ∀ x,0<f x := by
  let q : ℝ→ℝ := fun x=>Real.exp (-k*x)*f x
  have hq : Function.Periodic q 1 := by
    intro x
    unfold q
    rw [hshift,show -k*(x+1)= -k*x+ -k by ring,Real.exp_add,Real.exp_neg]
    field_simp [(Real.exp_pos k).ne']
  intro x
  let z := (⌊x⌋:ℤ)
  have hx : x-(z:ℝ)∈Icc (0:ℝ) 1 :=
    ⟨sub_nonneg.mpr (Int.floor_le x),by linarith [Int.lt_floor_add_one x]⟩
  have h := hq.sub_int_mul_eq (x:=x) z
  simp only [mul_one] at h
  have hqpos : 0<q (x-(z:ℝ)) := mul_pos (Real.exp_pos _) (hpos _ hx)
  rw [h] at hqpos
  exact pos_of_mul_pos_right hqpos (Real.exp_pos _).le

theorem positive_floquet_from_endpoints (f g df dg V : ℝ→ℝ) (k : ℝ)
    (hk : 0<k)
    (hf : ∀ x,HasDerivAt f (df x) x) (hg : ∀ x,HasDerivAt g (dg x) x)
    (hdf : ∀ x,HasDerivAt df (2*V x*f x) x) (hdg : ∀ x,HasDerivAt dg (2*V x*g x) x)
    (hV : ∀ x∈Icc (0:ℝ) 1,0≤V x)
    (hf0 : 0<f 0) (hg0 : 0<g 0)
    (hshiftf : ∀ x,f (x+1)=Real.exp k*f x)
    (hshiftg : ∀ x,g (x+1)=Real.exp (-k)*g x)
    (hW : 0<df 0*g 0-dg 0*f 0) :
    ∃ P : ODEPair,P.f=f ∧ P.g=g ∧ P.V=V ∧ P.k=k := by
  have hf1 : 0<f 1 := by have h:=hshiftf 0; rw [zero_add] at h; rw [h]; positivity
  have hg1 : 0<g 1 := by have h:=hshiftg 0; rw [zero_add] at h; rw [h]; positivity
  have hfn := ode_nonneg_on_unit f df V hf hdf hV hf0.le hf1.le
  have hgn := ode_nonneg_on_unit g dg V hg hdg hV hg0.le hg1.le
  have hwr := ode_wr_constant f g df dg V hf hg hdf hdg
  have hfp (x : ℝ) (hx : x∈Icc (0:ℝ) 1) : 0<f x := by
    by_contra! hn
    have hz : f x=0 := le_antisymm hn (hfn x hx)
    have hi : x∈Ioo (0:ℝ) 1 := ⟨lt_of_le_of_ne hx.1 (by intro h; rw [←h] at hz; linarith),
      lt_of_le_of_ne hx.2 (by intro h; rw [h] at hz; linarith)⟩
    have hm : IsMinOn f (Icc (0:ℝ) 1) x := by intro y hy; rw [hz]; exact hfn y hy
    have hd0 := (hm.isLocalMin (Icc_mem_nhds hi.1 hi.2)).deriv_eq_zero
    rw [(hf x).deriv] at hd0
    have h := hwr x
    rw [hz,hd0,mul_zero,zero_mul,sub_zero] at h
    linarith
  have hgp (x : ℝ) (hx : x∈Icc (0:ℝ) 1) : 0<g x := by
    by_contra! hn
    have hz : g x=0 := le_antisymm hn (hgn x hx)
    have hi : x∈Ioo (0:ℝ) 1 := ⟨lt_of_le_of_ne hx.1 (by intro h; rw [←h] at hz; linarith),
      lt_of_le_of_ne hx.2 (by intro h; rw [h] at hz; linarith)⟩
    have hm : IsMinOn g (Icc (0:ℝ) 1) x := by intro y hy; rw [hz]; exact hgn y hy
    have hd0 := (hm.isLocalMin (Icc_mem_nhds hi.1 hi.2)).deriv_eq_zero
    rw [(hg x).deriv] at hd0
    have h := hwr x
    rw [hz,hd0,mul_zero,zero_mul,sub_zero] at h
    linarith
  let P : ODEPair := ⟨f,g,df,dg,V,k,hk,floquet_pos_extend f k hshiftf hfp,floquet_pos_extend g (-k) hshiftg hgp,hf,hg,hdf,hdg,hshiftf,hshiftg,hW⟩
  exact ⟨P,rfl,rfl,rfl,rfl⟩
theorem positive_unimodular_spectrum (a b c d : ℝ)
    (ha : 1≤a) (hd : 1≤d) (hb : 0<b) (hc : 0<c) (hdet : a*d-b*c=1) :
    ∃ k : ℝ,0<k ∧
      (a*b+b*(Real.exp k-a)=Real.exp k*b) ∧
      (c*b+d*(Real.exp k-a)=Real.exp k*(Real.exp k-a)) ∧
      (a*b+b*(Real.exp (-k)-a)=Real.exp (-k)*b) ∧
      (c*b+d*(Real.exp (-k)-a)=Real.exp (-k)*(Real.exp (-k)-a)) ∧
      0<Real.exp k-Real.exp (-k) := by
  have had : 1<a*d := by nlinarith [mul_pos hb hc]
  have ht : 2<a+d := by nlinarith [sq_nonneg (a-d)]
  let delta := Real.sqrt ((a+d)^2-4)
  have hdisc : 0<(a+d)^2-4 := by nlinarith
  have hdelta : 0<delta := Real.sqrt_pos.2 hdisc
  have hdsq : delta^2=(a+d)^2-4 := Real.sq_sqrt hdisc.le
  let l := (a+d+delta)/2
  have hl : 1<l := by unfold l; linarith
  have hpoly : l^2-(a+d)*l+1=0 := by unfold l; nlinarith [hdsq]
  have hpoly' : (l⁻¹)^2-(a+d)*l⁻¹+1=0 := by
    field_simp [show l≠0 by linarith]
    nlinarith [hpoly]
  let k := Real.log l
  have hk : 0<k := Real.log_pos hl
  have he : Real.exp k=l := Real.exp_log (by linarith)
  have hen : Real.exp (-k)=l⁻¹ := by rw [Real.exp_neg,he]
  refine ⟨k,hk,?_ ,?_ ,?_ ,?_ ,?_⟩
  · rw [he]; ring
  · rw [he]; nlinarith [hpoly,hdet]
  · rw [hen]; ring
  · rw [hen]; nlinarith [hpoly',hdet]
  · rw [he,hen]
    have hinv : l⁻¹<1 := inv_lt_one_of_one_lt₀ hl
    linarith

structure FundamentalData where
  u : ℝ→ℝ
  v : ℝ→ℝ
  du : ℝ→ℝ
  dv : ℝ→ℝ
  V : ℝ→ℝ
  hu : ∀ x,HasDerivAt u (du x) x
  hv : ∀ x,HasDerivAt v (dv x) x
  hdu : ∀ x,HasDerivAt du (2*V x*u x) x
  hdv : ∀ x,HasDerivAt dv (2*V x*v x) x
  Vnonneg : ∀ x∈Icc (0:ℝ) 1,0≤V x
  u0 : u 0=1
  v0 : v 0=0
  du0 : du 0=0
  dv0 : dv 0=1
  u1 : 1≤u 1
  dv1 : 1≤dv 1
  v1 : 0<v 1
  du1 : 0<du 1
  uShift : ∀ x,u (x+1)=u 1*u x+du 1*v x
  vShift : ∀ x,v (x+1)=v 1*u x+dv 1*v x

theorem FundamentalData.det_one (Q : FundamentalData) : Q.u 1*Q.dv 1-Q.v 1*Q.du 1=1 := by
  have h := ode_wr_constant Q.u Q.v Q.du Q.dv Q.V Q.hu Q.hv Q.hdu Q.hdv 1
  rw [Q.u0,Q.v0,Q.du0,Q.dv0] at h
  nlinarith

theorem FundamentalData.positiveFloquet (Q : FundamentalData) :
    ∃ P : ODEPair,P.V=Q.V := by
  let a := Q.u 1
  let b := Q.v 1
  let c := Q.du 1
  let d := Q.dv 1
  obtain ⟨k,hk,h1,h2,h3,h4,hgap⟩ := positive_unimodular_spectrum a b c d Q.u1 Q.dv1 Q.v1 Q.du1 Q.det_one
  let f : ℝ→ℝ := fun x=>b*Q.u x+(Real.exp k-a)*Q.v x
  let g : ℝ→ℝ := fun x=>b*Q.u x+(Real.exp (-k)-a)*Q.v x
  let df : ℝ→ℝ := fun x=>b*Q.du x+(Real.exp k-a)*Q.dv x
  let dg : ℝ→ℝ := fun x=>b*Q.du x+(Real.exp (-k)-a)*Q.dv x
  have hf (x : ℝ) : HasDerivAt f (df x) x := ((Q.hu x).const_mul b).add ((Q.hv x).const_mul _)
  have hg (x : ℝ) : HasDerivAt g (dg x) x := ((Q.hu x).const_mul b).add ((Q.hv x).const_mul _)
  have hdf (x : ℝ) : HasDerivAt df (2*Q.V x*f x) x := by
    unfold df f
    convert ((Q.hdu x).const_mul b).add ((Q.hdv x).const_mul (Real.exp k-a)) using 1 <;> ring
  have hdg (x : ℝ) : HasDerivAt dg (2*Q.V x*g x) x := by
    unfold dg g
    convert ((Q.hdu x).const_mul b).add ((Q.hdv x).const_mul (Real.exp (-k)-a)) using 1 <;> ring
  have hsf (x : ℝ) : f (x+1)=Real.exp k*f x := by
    unfold f
    rw [Q.uShift,Q.vShift]
    change b*(a*Q.u x+c*Q.v x)+(Real.exp k-a)*(b*Q.u x+d*Q.v x)=_
    calc
      _=(a*b+b*(Real.exp k-a))*Q.u x+(c*b+d*(Real.exp k-a))*Q.v x := by ring
      _=_ := by rw [h1,h2]; ring
  have hsg (x : ℝ) : g (x+1)=Real.exp (-k)*g x := by
    unfold g
    rw [Q.uShift,Q.vShift]
    change b*(a*Q.u x+c*Q.v x)+(Real.exp (-k)-a)*(b*Q.u x+d*Q.v x)=_
    calc
      _=(a*b+b*(Real.exp (-k)-a))*Q.u x+(c*b+d*(Real.exp (-k)-a))*Q.v x := by ring
      _=_ := by rw [h3,h4]; ring
  have hf0 : f 0=b := by simp [f,Q.u0,Q.v0]
  have hg0 : g 0=b := by simp [g,Q.u0,Q.v0]
  have hdf0 : df 0=Real.exp k-a := by simp [df,Q.du0,Q.dv0]
  have hdg0 : dg 0=Real.exp (-k)-a := by simp [dg,Q.du0,Q.dv0]
  have hW : 0<df 0*g 0-dg 0*f 0 := by
    rw [hdf0,hdg0,hf0,hg0]
    have h := mul_pos Q.v1 hgap
    change 0<b*(Real.exp k-Real.exp (-k)) at h
    nlinarith [h]
  obtain ⟨P,_,_,he,_⟩ := positive_floquet_from_endpoints f g df dg Q.V k hk hf hg hdf hdg Q.Vnonneg
    (hf0.symm ▸ Q.v1) (hg0.symm ▸ Q.v1) hsf hsg hW
  exact ⟨P,he⟩

#print axioms positive_unimodular_spectrum
#print axioms FundamentalData.det_one
#print axioms FundamentalData.positiveFloquet
#print axioms ode_nonneg_on_unit
#print axioms ode_wr_constant
#print axioms positive_floquet_from_endpoints
end PitmanFloquet
