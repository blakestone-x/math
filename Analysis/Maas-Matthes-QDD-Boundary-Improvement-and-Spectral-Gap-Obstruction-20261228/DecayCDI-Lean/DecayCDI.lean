import ProductCDI
open scoped BigOperators Topology
open Filter
namespace DecayCDI
open MeshCDI WeightedCDI ProductCDI
noncomputable section
set_option maxHeartbeats 1000000
set_option linter.unusedSectionVars false

def theta (x y:ℝ):ℝ := if x=y then x else (x-y)/(Real.log x-Real.log y)

theorem theta_positive {x y:ℝ} (hx:0<x) (hy:0<y) : 0<theta x y := by
  unfold theta
  rcases lt_trichotomy x y with h|h|h
  · rw [if_neg h.ne]
    have hlog:=Real.strictMonoOn_log hx hy h
    exact div_pos_of_neg_of_neg (sub_neg.mpr h) (sub_neg.mpr hlog)
  · rw [if_pos h]
    exact hx
  · rw [if_neg h.ne']
    have hlog:=Real.strictMonoOn_log hy hx h
    exact div_pos (sub_pos.mpr h) (sub_pos.mpr hlog)

theorem theta_log {x y:ℝ} (hx:0<x) (hy:0<y) :
    theta x y*(Real.log x-Real.log y)=x-y := by
  unfold theta
  by_cases he:x=y
  · simp [he]
  · rw [if_neg he]
    have hn:Real.log x-Real.log y≠0:=by
      exact sub_ne_zero.mpr (fun h=>he (Real.strictMonoOn_log.injOn hx hy h))
    field_simp

namespace Network
variable {V E:Type*} [Fintype V] [Fintype E] [DecidableEq V]

def inner (G:ProductCDI.Network V E) (u v:V→ℝ) :=
  ∑x:V,G.mass x*u x*v x
def entropy (G:ProductCDI.Network V E) (f:V→ℝ) :=
  ∑x:V,G.mass x*f x*Real.log (f x)
def totalMass (G:ProductCDI.Network V E) (f:V→ℝ) :=
  ∑x:V,G.mass x*f x
def dH (f:V→ℝ) (x:V) := Real.log (f x)+1
def dI (G:ProductCDI.Network V E) (f:V→ℝ) (x:V) :=
  (∑e:E,((if G.left e=x then G.conductance e*gradX (f (G.left e)) (f (G.right e)) else 0)+
        (if G.right e=x then G.conductance e*gradY (f (G.left e)) (f (G.right e)) else 0)))/G.mass x

def mobility (G:ProductCDI.Network V E) (f:V→ℝ) (hf:∀x,0<f x):ProductCDI.Network V E where
  mass:=G.mass
  left:=G.left
  right:=G.right
  conductance:=fun e=>G.conductance e*theta (f (G.left e)) (f (G.right e))
  mass_pos:=G.mass_pos
  conductance_nonneg:=fun e=>mul_nonneg (G.conductance_nonneg e) (theta_positive (hf (G.left e)) (hf (G.right e))).le

def K (G:ProductCDI.Network V E) (f:V→ℝ) (hf:∀x,0<f x) (w:V→ℝ) (x:V) :=
  -(mobility G f hf).lap w x
def form (G:ProductCDI.Network V E) (f u v:V→ℝ) :=
  ∑e:E,G.conductance e*theta (f (G.left e)) (f (G.right e))*
    (u (G.left e)-u (G.right e))*(v (G.left e)-v (G.right e))

theorem inner_K (G:ProductCDI.Network V E) (f:V→ℝ) (hf:∀x,0<f x) (u v:V→ℝ) :
    inner G u (K G f hf v)=form G f u v := by
  unfold inner K form
  have h:=ProductCDI.Network.ibp (mobility G f hf) u v
  simp only [mobility] at h
  rw [←h]
  rw [←Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro x hx
  simp only [mul_neg, mobility]

theorem form_symm (G:ProductCDI.Network V E) (f u v:V→ℝ) :
    form G f u v=form G f v u := by
  unfold form
  apply Finset.sum_congr rfl
  intro e he
  ring

theorem K_dH (G:ProductCDI.Network V E) (f:V→ℝ) (hf:∀x,0<f x) (x:V) :
    K G f hf (dH f) x= -G.lap f x := by
  unfold K ProductCDI.Network.lap
  simp only [mobility]
  congr 1
  congr 1
  apply Finset.sum_congr rfl
  intro e he
  have h:=theta_log (hf (G.left e)) (hf (G.right e))
  unfold dH
  by_cases hl:G.left e=x <;> by_cases hr:G.right e=x
  · simp [hl,hr]
  · rw [if_pos hl,if_neg hr,if_pos hl,if_neg hr]
    rw [←hl]
    have hh : theta (f (G.left e)) (f (G.right e))*
        (Real.log (f (G.right e))+1-(Real.log (f (G.left e))+1))=f (G.right e)-f (G.left e):=by linarith
    rw [mul_assoc,hh]
  · rw [if_neg hl,if_pos hr,if_neg hl,if_pos hr]
    rw [←hr]
    have hh : theta (f (G.left e)) (f (G.right e))*
        (Real.log (f (G.left e))+1-(Real.log (f (G.right e))+1))=f (G.left e)-f (G.right e):=by linarith
    rw [mul_assoc,hh]
  · simp [hl,hr]

theorem dI_inner (G:ProductCDI.Network V E) (f w:V→ℝ) :
    inner G (dI G f) w=
    ∑e:E,G.conductance e*(gradX (f (G.left e)) (f (G.right e))*w (G.left e)+
      gradY (f (G.left e)) (f (G.right e))*w (G.right e)) := by
  unfold inner dI
  have he (x:V):G.mass x*((∑e:E,
    ((if G.left e=x then G.conductance e*gradX (f (G.left e)) (f (G.right e)) else 0)+
    (if G.right e=x then G.conductance e*gradY (f (G.left e)) (f (G.right e)) else 0)))/G.mass x)*w x =
    (∑e:E,((if G.left e=x then G.conductance e*gradX (f (G.left e)) (f (G.right e)) else 0)+
    (if G.right e=x then G.conductance e*gradY (f (G.left e)) (f (G.right e)) else 0)))*w x :=by
    field_simp [(G.mass_pos x).ne']
  simp_rw [he,Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro e he
  simp only [add_mul,Finset.sum_add_distrib,ite_mul,zero_mul]
  rw [Finset.sum_ite_eq,Finset.sum_ite_eq]
  simp only [Finset.mem_univ,if_true]
  ring

theorem actual_J_form (G:ProductCDI.Network V E) (f:V→ℝ) (hf:∀x,0<f x) :
    G.rawJ f=form G f (dI G f) (dH f) := by
  rw [←inner_K G f hf,dI_inner]
  simp_rw [K_dH]
  unfold ProductCDI.Network.rawJ
  apply Finset.sum_congr rfl
  intro e he
  ring

theorem actual_I_form (G:ProductCDI.Network V E) (f:V→ℝ) (hf:∀x,0<f x) :
    G.info f=form G f (dH f) (dH f) := by
  unfold ProductCDI.Network.info form dH Psi
  apply Finset.sum_congr rfl
  intro e he
  have h:=theta_log (hf (G.left e)) (hf (G.right e))
  have he1 : theta (f (G.left e)) (f (G.right e))*
      ((Real.log (f (G.left e))+1)-(Real.log (f (G.right e))+1))=
      f (G.left e)-f (G.right e):=by linarith
  have hh:=congrArg (fun z:ℝ=>G.conductance e*z*(Real.log (f (G.left e))-Real.log (f (G.right e)))) he1
  nlinarith

theorem form_nonnegative (G:ProductCDI.Network V E) (f u:V→ℝ) (hf:∀x,0<f x) :
    0≤form G f u u := by
  unfold form
  apply Finset.sum_nonneg
  intro e he
  have hh:=mul_nonneg (G.conductance_nonneg e) (theta_positive (hf (G.left e)) (hf (G.right e))).le
  nlinarith [mul_nonneg hh (sq_nonneg (u (G.left e)-u (G.right e)))]

theorem form_cauchy (G:ProductCDI.Network V E) (f u v:V→ℝ) (hf:∀x,0<f x) :
    (form G f u v)^2≤form G f u u*form G f v v := by
  let w:=fun e:E=>G.conductance e*theta (f (G.left e)) (f (G.right e))
  let U:=fun e:E=>Real.sqrt (w e)*(u (G.left e)-u (G.right e))
  let V':=fun e:E=>Real.sqrt (w e)*(v (G.left e)-v (G.right e))
  have hs (e:E): (Real.sqrt (w e))^2=w e:=Real.sq_sqrt
      (mul_nonneg (G.conductance_nonneg e) (theta_positive (hf _) (hf _)).le)
  have h1:(∑e:E,U e*V' e)=form G f u v:=by
    unfold form
    apply Finset.sum_congr rfl
    intro e he
    unfold U V'
    calc
      _ = (Real.sqrt (w e))^2*(u (G.left e)-u (G.right e))*(v (G.left e)-v (G.right e)):=by ring
      _ = _:=by rw [hs]
  have h2:(∑e:E,(U e)^2)=form G f u u:=by
    unfold form
    apply Finset.sum_congr rfl
    intro e he
    unfold U
    rw [mul_pow,hs]
    unfold w
    ring
  have h3:(∑e:E,(V' e)^2)=form G f v v:=by
    unfold form
    apply Finset.sum_congr rfl
    intro e he
    unfold V'
    rw [mul_pow,hs]
    unfold w
    ring
  have hc:=Finset.sum_mul_sq_le_sq_mul_sq Finset.univ U V'
  rw [h1,h2,h3] at hc
  exact hc

def qdd (G:ProductCDI.Network V E) (f:V→ℝ) (hf:∀x,0<f x) (x:V) := -K G f hf (dI G f) x

theorem actual_QDD_form (G:ProductCDI.Network V E) (f:V→ℝ) (hf:∀x,0<f x) (r:ℝ)
    (hr:0<r) (hCDI:G.HasCDI r) :
    r^2*G.info f≤form G f (dI G f) (dI G f) := by
  have hI:=ProductCDI.Network.info_nonnegative G f hf
  have hD:=form_nonnegative G f (dI G f) hf
  have hJ:=hCDI f hf
  have hc:=form_cauchy G f (dI G f) (dH f) hf
  rw [←actual_J_form G f hf,←actual_I_form G f hf] at hc
  by_cases h0:G.info f=0
  · rw [h0,mul_zero]
    exact hD
  · have hp:0<G.info f:=lt_of_le_of_ne hI (Ne.symm h0)
    have hj0:0≤G.rawJ f:=(mul_nonneg hr.le hI).trans hJ
    have hSq:=sq_le_sq' (by linarith [mul_nonneg hr.le hI] : -(G.rawJ f)≤r*G.info f) hJ
    have hMul:(r^2*G.info f)*G.info f≤form G f (dI G f) (dI G f)*G.info f:=by
      calc
        _ = (r*G.info f)^2:=by ring
        _ ≤ _:=hSq.trans hc
    exact le_of_mul_le_mul_right hMul hp

theorem entropy_scalar_tangent {x y:ℝ} (hx:0<x) (hy:0<y) :
    x*Real.log x+(Real.log x+1)*(y-x)≤y*Real.log y := by
  have h:=Real.log_le_sub_one_of_pos (div_pos hx hy)
  rw [Real.log_div hx.ne' hy.ne'] at h
  have hh:=mul_le_mul_of_nonneg_right h hy.le
  have he : (x/y-1)*y=x-y:=by field_simp
  rw [he] at hh
  nlinarith

theorem entropy_tangent (G:ProductCDI.Network V E) (f g:V→ℝ)
    (hf:∀x,0<f x) (hg:∀x,0<g x) :
    entropy G f+inner G (dH f) (fun x=>g x-f x)≤entropy G g := by
  unfold entropy inner dH
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro x hx
  have h:=mul_le_mul_of_nonneg_left (entropy_scalar_tangent (hf x) (hg x)) (G.mass_pos x).le
  convert h using 1 <;> ring

theorem info_tangent (G:ProductCDI.Network V E) (f g:V→ℝ)
    (hf:∀x,0<f x) (hg:∀x,0<g x) :
    G.info f+inner G (dI G f) (fun x=>g x-f x)≤G.info g := by
  rw [dI_inner]
  unfold ProductCDI.Network.info
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro e he
  have h:=mul_nonneg (G.conductance_nonneg e) (Bregman_nonnegative
    (g (G.left e)) (g (G.right e)) (f (G.left e)) (f (G.right e)) (hg _) (hg _) (hf _) (hf _))
  unfold Bregman gradX gradY at *
  linarith

theorem entropy_nonnegative (G:ProductCDI.Network V E) (f:V→ℝ)
    (hf:∀x,0<f x) (hG:∑x:V,G.mass x=1) (hM:totalMass G f=1) :
    0≤entropy G f := by
  have h:=entropy_tangent G (fun _=>1) f (fun _=>by norm_num) hf
  unfold entropy inner dH at h
  simp only [Real.log_one,zero_add,mul_one,mul_zero,Finset.sum_const_zero,zero_add] at h
  simp only [mul_sub,Finset.sum_sub_distrib,mul_one] at h
  change totalMass G f-(∑x:V,G.mass x)≤entropy G f at h
  rw [hM,hG,sub_self] at h
  exact h

theorem entropy_curve_derivative (G:ProductCDI.Network V E) (f:ℝ→V→ℝ) (t:ℝ) (w:V→ℝ)
    (hf:∀x,0<f t x) (hd:∀x,HasDerivAt (fun s=>f s x) (w x) t) :
    HasDerivAt (fun s=>entropy G (f s)) (inner G (dH (f t)) w) t := by
  have h:=HasDerivAt.sum (u:=(Finset.univ:Finset V)) (fun x hx=>
    ((hd x).mul ((Real.hasDerivAt_log (hf x).ne').comp t (hd x))).const_mul (G.mass x))
  convert h using 1
  · funext s
    unfold entropy
    simp only [Finset.sum_apply,Pi.mul_apply,Function.comp_apply]
    apply Finset.sum_congr rfl
    intro x hx
    ring
  · unfold inner dH
    apply Finset.sum_congr rfl
    intro x hx
    simp only [Function.comp_apply]
    field_simp [(hf x).ne']

theorem Psi_curve_derivative {f g:ℝ→ℝ} {t u v:ℝ}
    (hf:0<f t) (hg:0<g t) (hdf:HasDerivAt f u t) (hdg:HasDerivAt g v t) :
    HasDerivAt (fun s=>Psi (f s) (g s)) (gradX (f t) (g t)*u+gradY (f t) (g t)*v) t := by
  have hl1:=(Real.hasDerivAt_log hf.ne').comp t hdf
  have hl2:=(Real.hasDerivAt_log hg.ne').comp t hdg
  have h:=(hdg.sub hdf).mul (hl2.sub hl1)
  convert h using 1
  unfold gradX gradY
  simp only [Pi.sub_apply,Function.comp_apply]
  field_simp
  ring

theorem fisher_curve_derivative (G:ProductCDI.Network V E) (f:ℝ→V→ℝ) (t:ℝ) (w:V→ℝ)
    (hf:∀x,0<f t x) (hd:∀x,HasDerivAt (fun s=>f s x) (w x) t) :
    HasDerivAt (fun s=>G.info (f s)) (inner G (dI G (f t)) w) t := by
  have h:=HasDerivAt.sum (u:=(Finset.univ:Finset E)) (fun e he=>
    (Psi_curve_derivative (hf (G.left e)) (hf (G.right e)) (hd (G.left e)) (hd (G.right e))).const_mul (G.conductance e))
  convert h using 1
  · funext s
    simp [ProductCDI.Network.info,Finset.sum_apply]
  · exact dI_inner G (f t) w

theorem inner_neg (G:ProductCDI.Network V E) (u v:V→ℝ) :
    inner G u (fun x=> -v x)= -inner G u v := by
  unfold inner
  rw [←Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro x hx
  ring

theorem FP_entropy_derivative (G:ProductCDI.Network V E) (f:ℝ→V→ℝ) (t:ℝ)
    (hf:∀x,0<f t x) (hd:∀x,HasDerivAt (fun s=>f s x) (G.lap (f t) x) t) :
    HasDerivAt (fun s=>entropy G (f s)) (-G.info (f t)) t := by
  have h:=entropy_curve_derivative G f t (G.lap (f t)) hf hd
  have he : G.lap (f t)=(fun x=> -K G (f t) hf (dH (f t)) x):=by
    funext x
    rw [K_dH]
    ring
  rw [he,inner_neg,inner_K,←actual_I_form G (f t) hf] at h
  exact h

theorem FP_fisher_derivative (G:ProductCDI.Network V E) (f:ℝ→V→ℝ) (t:ℝ)
    (hf:∀x,0<f t x) (hd:∀x,HasDerivAt (fun s=>f s x) (G.lap (f t) x) t) :
    HasDerivAt (fun s=>G.info (f s)) (-G.rawJ (f t)) t := by
  have h:=fisher_curve_derivative G f t (G.lap (f t)) hf hd
  have he:G.lap (f t)=(fun x=> -K G (f t) hf (dH (f t)) x):=by
    funext x
    rw [K_dH]
    ring
  rw [he,inner_neg,inner_K,←actual_J_form G (f t) hf] at h
  exact h

theorem QDD_entropy_derivative (G:ProductCDI.Network V E) (f:ℝ→V→ℝ) (t:ℝ)
    (hf:∀x,0<f t x) (hd:∀x,HasDerivAt (fun s=>f s x) (qdd G (f t) hf x) t) :
    HasDerivAt (fun s=>entropy G (f s)) (-G.rawJ (f t)) t := by
  have h:=entropy_curve_derivative G f t (qdd G (f t) hf) hf hd
  unfold qdd at h
  rw [inner_neg,inner_K,form_symm G (f t) (dH (f t)) (dI G (f t)),←actual_J_form G (f t) hf] at h
  exact h

theorem QDD_fisher_derivative (G:ProductCDI.Network V E) (f:ℝ→V→ℝ) (t:ℝ)
    (hf:∀x,0<f t x) (hd:∀x,HasDerivAt (fun s=>f s x) (qdd G (f t) hf x) t) :
    HasDerivAt (fun s=>G.info (f s)) (-form G (f t) (dI G (f t)) (dI G (f t))) t := by
  have h:=fisher_curve_derivative G f t (qdd G (f t) hf) hf hd
  unfold qdd at h
  rw [inner_neg,inner_K] at h
  exact h

theorem entropy_tendsto_equilibrium (G:ProductCDI.Network V E) (f:ℝ→V→ℝ)
    (hlim:∀x,Tendsto (fun t=>f t x) atTop (𝓝 1)) :
    Tendsto (fun t=>entropy G (f t)) atTop (𝓝 0) := by
  have h:=tendsto_finset_sum (Finset.univ:Finset V) (fun x hx=>
    (tendsto_const_nhds (x:=G.mass x)).mul (hlim x) |>.mul ((hlim x).log one_ne_zero))
  simpa [entropy] using h

theorem fisher_tendsto_equilibrium (G:ProductCDI.Network V E) (f:ℝ→V→ℝ)
    (hlim:∀x,Tendsto (fun t=>f t x) atTop (𝓝 1)) :
    Tendsto (fun t=>G.info (f t)) atTop (𝓝 0) := by
  have he (e:E) : Tendsto (fun t=>G.conductance e*Psi (f t (G.left e)) (f t (G.right e)))
      atTop (𝓝 0) := by
    have h1:=hlim (G.left e)
    have h2:=hlim (G.right e)
    have h3:=h2.sub h1
    have h4:=(h2.log one_ne_zero).sub (h1.log one_ne_zero)
    have h:=(tendsto_const_nhds (x:=G.conductance e)).mul (h3.mul h4)
    simpa [Psi] using h
  have h:=tendsto_finset_sum (Finset.univ:Finset E) (fun e he' => he e)
  simpa [ProductCDI.Network.info] using h

def IsFP (G:ProductCDI.Network V E) (f:ℝ→V→ℝ) : Prop :=
  ∀t≥0, (∀x,0<f t x) ∧ (∀x,HasDerivAt (fun s=>f s x) (G.lap (f t) x) t)

def IsQDD (G:ProductCDI.Network V E) (f:ℝ→V→ℝ) : Prop :=
  ∀t≥0, ∃ hf:∀x,0<f t x, ∀x,HasDerivAt (fun s=>f s x) (qdd G (f t) hf x) t

def FPConvergent (G:ProductCDI.Network V E) : Prop :=
  ∀u:V→ℝ,(∀x,0<u x)→totalMass G u=1→
    ∃f:ℝ→V→ℝ, f 0=u ∧ IsFP G f ∧ (∀x,Tendsto (fun t=>f t x) atTop (𝓝 1))

theorem entropy_bound_from_positive_FP (G:ProductCDI.Network V E) (r:ℝ) (hCDI:G.HasCDI r)
    (f:ℝ→V→ℝ) (hFP:IsFP G f) (hlim:∀x,Tendsto (fun t=>f t x) atTop (𝓝 1)) :
    r*entropy G (f 0)≤G.info (f 0) := by
  let F:=fun t:ℝ=>r*entropy G (f t)-G.info (f t)
  have hd (t:ℝ) (ht:0≤t):HasDerivAt F (-r*G.info (f t)+G.rawJ (f t)) t:=by
    obtain ⟨hf,hd⟩:=hFP t ht
    have he:=(FP_entropy_derivative G f t hf hd).const_mul r
    have hi:=FP_fisher_derivative G f t hf hd
    convert he.sub hi using 1
    ring
  have hc : ContinuousOn F (Set.Ici 0) := fun t ht=>(hd t ht).continuousAt.continuousWithinAt
  have hdiff : DifferentiableOn ℝ F (interior (Set.Ici 0)) := by
    intro t ht
    rw [interior_Ici] at ht
    exact (hd t ht.le).differentiableAt.differentiableWithinAt
  have hm:=monotoneOn_of_deriv_nonneg (convex_Ici _) hc hdiff (by
    intro t ht
    rw [interior_Ici] at ht
    rw [(hd t ht.le).deriv]
    have h:=hCDI (f t) (hFP t ht.le).1
    linarith)
  have hlimF : Tendsto F atTop (𝓝 0) := by
    have h:=((tendsto_const_nhds (x:=r)).mul (entropy_tendsto_equilibrium G f hlim)).sub
      (fisher_tendsto_equilibrium G f hlim)
    simpa [F] using h
  have hh : ∀ᶠ t in atTop,F 0≤F t:= (eventually_ge_atTop (0:ℝ)).mono (fun t ht=>
    hm (show (0:ℝ)∈Set.Ici (0:ℝ) from by simp) (show t∈Set.Ici 0 from ht) ht)
  have h0:=ge_of_tendsto hlimF hh
  change r*entropy G (f 0)-G.info (f 0)≤0 at h0
  linarith

theorem actual_static_entropy_bound (G:ProductCDI.Network V E) (r:ℝ) (hCDI:G.HasCDI r)
    (haccess:FPConvergent G) (u:V→ℝ) (hu:∀x,0<u x) (hm:totalMass G u=1) :
    r*entropy G u≤G.info u := by
  obtain ⟨f,h0,hFP,hlim⟩:=haccess u hu hm
  simpa [h0] using entropy_bound_from_positive_FP G r hCDI f hFP hlim

theorem mass_lap_zero (G:ProductCDI.Network V E) (f:V→ℝ) :
    (∑x:V,G.mass x*G.lap f x)=0 := by
  have h:=ProductCDI.Network.ibp G (fun _=>1) f
  simp at h
  exact h

theorem mass_qdd_zero (G:ProductCDI.Network V E) (f:V→ℝ) (hf:∀x,0<f x) :
    (∑x:V,G.mass x*qdd G f hf x)=0 := by
  unfold qdd K
  simp only [neg_neg]
  have h:=mass_lap_zero (mobility G f hf) (dI G f)
  exact h

theorem mass_curve_derivative (G:ProductCDI.Network V E) (f:ℝ→V→ℝ) (t:ℝ) (w:V→ℝ)
    (hd:∀x,HasDerivAt (fun s=>f s x) (w x) t) :
    HasDerivAt (fun s=>totalMass G (f s)) (∑x:V,G.mass x*w x) t := by
  have h:=HasDerivAt.sum (u:=(Finset.univ:Finset V)) (fun x hx=>(hd x).const_mul (G.mass x))
  convert h using 1
  funext z
  simp [totalMass,Finset.sum_apply]

theorem zero_derivative_const (F:ℝ→ℝ) (h:∀t≥0,HasDerivAt F 0 t) (t:ℝ) (ht:0≤t) :
    F t=F 0 := by
  have hc : ContinuousOn F (Set.Ici 0) := fun t ht=>(h t ht).continuousAt.continuousWithinAt
  have hd : DifferentiableOn ℝ F (interior (Set.Ici 0)) := by
    intro t ht
    rw [interior_Ici] at ht
    exact (h t ht.le).differentiableAt.differentiableWithinAt
  have hm:=monotoneOn_of_deriv_nonneg (convex_Ici _) hc hd (by
    intro t ht;rw [interior_Ici] at ht;rw [(h t ht.le).deriv])
  have hn:=antitoneOn_of_deriv_nonpos (convex_Ici _) hc hd (by
    intro t ht;rw [interior_Ici] at ht;rw [(h t ht.le).deriv])
  exact le_antisymm (hn (show (0:ℝ)∈Set.Ici (0:ℝ) from by simp) ht ht)
    (hm (show (0:ℝ)∈Set.Ici (0:ℝ) from by simp) ht ht)

theorem FP_mass_preservation (G:ProductCDI.Network V E) (f:ℝ→V→ℝ) (hFP:IsFP G f)
    (t:ℝ) (ht:0≤t) : totalMass G (f t)=totalMass G (f 0) := by
  apply zero_derivative_const _ _ t ht
  intro s hs
  have h:=mass_curve_derivative G f s (G.lap (f s)) (hFP s hs).2
  rw [mass_lap_zero] at h
  exact h

theorem QDD_mass_preservation (G:ProductCDI.Network V E) (f:ℝ→V→ℝ) (hQ:IsQDD G f)
    (t:ℝ) (ht:0≤t) : totalMass G (f t)=totalMass G (f 0) := by
  apply zero_derivative_const _ _ t ht
  intro s hs
  obtain ⟨hf,hd⟩:=hQ s hs
  have h:=mass_curve_derivative G f s (qdd G (f s) hf) hd
  rw [mass_qdd_zero] at h
  exact h

theorem decay_from_differential (F:ℝ→ℝ) (r:ℝ)
    (hder:∀t≥0,∃v,HasDerivAt F v t ∧ v≤ -r*F t)
    (s t:ℝ) (hs:0≤s) (hst:s≤t) :
    F t≤Real.exp (-r*(t-s))*F s := by
  let A:=fun x:ℝ=>Real.exp (r*x)*F x
  have hd (x:ℝ) (hx:0≤x) : ∃v,HasDerivAt A v x ∧ v≤0 := by
    obtain ⟨v,hv,hb⟩:=hder x hx
    have hx':HasDerivAt (fun z:ℝ=>r*z) r x:=by simpa using (hasDerivAt_id x).const_mul r
    have hex:HasDerivAt (fun z:ℝ=>Real.exp (r*z)) (Real.exp (r*x)*r) x:=
      (Real.hasDerivAt_exp (r*x)).comp x hx'
    refine ⟨Real.exp (r*x)*r*F x+Real.exp (r*x)*v,hex.mul hv,?_⟩
    have h:=mul_le_mul_of_nonneg_left hb (Real.exp_nonneg (r*x))
    linarith [show Real.exp (r*x)*(-r*F x)= -(Real.exp (r*x)*r*F x) by ring]
  have hc:ContinuousOn A (Set.Ici 0):=by
    intro x hx
    obtain ⟨v,hv,hneg⟩:=hd x hx
    exact hv.continuousAt.continuousWithinAt
  have hdiff:DifferentiableOn ℝ A (interior (Set.Ici 0)):=by
    intro x hx
    rw [interior_Ici] at hx
    obtain ⟨v,hv,hneg⟩:=hd x hx.le
    exact hv.differentiableAt.differentiableWithinAt
  have hm:=antitoneOn_of_deriv_nonpos (convex_Ici _) hc hdiff (by
    intro x hx
    rw [interior_Ici] at hx
    obtain ⟨v,hv,hneg⟩:=hd x hx.le
    rw [hv.deriv]
    exact hneg)
  have h:=hm (show s∈Set.Ici 0 from hs) (show t∈Set.Ici 0 from hs.trans hst) hst
  change Real.exp (r*t)*F t≤Real.exp (r*s)*F s at h
  have h2:=mul_le_mul_of_nonneg_left h (Real.exp_nonneg (-r*t))
  rw [←mul_assoc,←Real.exp_add,show -r*t+r*t=0 by ring,Real.exp_zero,one_mul,
    ←mul_assoc,←Real.exp_add,show -r*t+r*s= -r*(t-s) by ring] at h2
  exact h2

theorem actual_FP_decay (G:ProductCDI.Network V E) (r:ℝ) (_hr:0<r) (hCDI:G.HasCDI r)
    (haccess:FPConvergent G) (f:ℝ→V→ℝ) (hFP:IsFP G f) (hm:totalMass G (f 0)=1)
    (s t:ℝ) (hs:0≤s) (hst:s≤t) :
    entropy G (f t)≤Real.exp (-r*(t-s))*entropy G (f s) ∧
    G.info (f t)≤Real.exp (-r*(t-s))*G.info (f s) := by
  constructor
  · apply decay_from_differential _ r _ s t hs hst
    intro x hx
    obtain ⟨hf,hd⟩:=hFP x hx
    refine ⟨-G.info (f x),FP_entropy_derivative G f x hf hd,?_⟩
    have hb:=actual_static_entropy_bound G r hCDI haccess (f x) hf ((FP_mass_preservation G f hFP x hx).trans hm)
    linarith
  · apply decay_from_differential _ r _ s t hs hst
    intro x hx
    obtain ⟨hf,hd⟩:=hFP x hx
    refine ⟨-G.rawJ (f x),FP_fisher_derivative G f x hf hd,?_⟩
    have h:=hCDI (f x) hf
    linarith

theorem actual_QDD_decay (G:ProductCDI.Network V E) (r:ℝ) (hr:0<r) (hCDI:G.HasCDI r)
    (haccess:FPConvergent G) (f:ℝ→V→ℝ) (hQ:IsQDD G f) (hm:totalMass G (f 0)=1)
    (s t:ℝ) (hs:0≤s) (hst:s≤t) :
    entropy G (f t)≤Real.exp (-r^2*(t-s))*entropy G (f s) ∧
    G.info (f t)≤Real.exp (-r^2*(t-s))*G.info (f s) := by
  constructor
  · apply decay_from_differential _ (r^2) _ s t hs hst
    intro x hx
    obtain ⟨hf,hd⟩:=hQ x hx
    refine ⟨-G.rawJ (f x),QDD_entropy_derivative G f x hf hd,?_⟩
    have hb:=actual_static_entropy_bound G r hCDI haccess (f x) hf ((QDD_mass_preservation G f hQ x hx).trans hm)
    have h:=hCDI (f x) hf
    have h2:=mul_le_mul_of_nonneg_left hb hr.le
    nlinarith
  · apply decay_from_differential _ (r^2) _ s t hs hst
    intro x hx
    obtain ⟨hf,hd⟩:=hQ x hx
    refine ⟨-form G (f x) (dI G (f x)) (dI G (f x)),QDD_fisher_derivative G f x hf hd,?_⟩
    simpa [neg_mul] using neg_le_neg (actual_QDD_form G (f x) hf r hr hCDI)

theorem euler_inner (G:ProductCDI.Network V E) (f g u:V→ℝ) (hf:∀x,0<f x) (tau:ℝ)
    (hstep:∀x,g x=f x+tau*K G f hf (dI G f) x) :
    inner G u (fun x=>g x-f x)=tau*form G f u (dI G f) := by
  rw [←inner_K G f hf]
  unfold inner
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro x hx
  change G.mass x*u x*(g x-f x)=tau*(G.mass x*u x*K G f hf (dI G f) x)
  rw [hstep]
  ring

theorem euler_mass_preservation (G:ProductCDI.Network V E) (f g:V→ℝ) (hf:∀x,0<f x) (tau:ℝ)
    (hstep:∀x,g x=f x+tau*K G f hf (dI G f) x) :
    totalMass G g=totalMass G f := by
  have he:=euler_inner G f g (fun _=>1) hf tau hstep
  unfold form at he
  simp only [sub_self,mul_zero,zero_mul,Finset.sum_const_zero] at he
  unfold inner at he
  simp only [mul_one,mul_sub,Finset.sum_sub_distrib] at he
  change totalMass G g-totalMass G f=0 at he
  linarith

theorem actual_implicit_Euler_step (G:ProductCDI.Network V E) (r:ℝ) (hr:0<r) (hCDI:G.HasCDI r)
    (haccess:FPConvergent G) (f g:V→ℝ) (hf:∀x,0<f x) (hg:∀x,0<g x)
    (hm:totalMass G g=1) (tau:ℝ) (htau:0≤tau)
    (hstep:∀x,g x=f x+tau*K G f hf (dI G f) x) :
    (1+tau*r^2)*entropy G f≤entropy G g ∧
    (1+tau*r^2)*G.info f≤G.info g := by
  have hfm:totalMass G f=1:=(euler_mass_preservation G f g hf tau hstep).symm.trans hm
  have hH:=entropy_tangent G f g hf hg
  have hI:=info_tangent G f g hf hg
  rw [euler_inner G f g (dH f) hf tau hstep,form_symm G f (dH f) (dI G f),←actual_J_form G f hf] at hH
  rw [euler_inner G f g (dI G f) hf tau hstep] at hI
  have hJ:=hCDI f hf
  have hHI:=actual_static_entropy_bound G r hCDI haccess f hf hfm
  have hJ2:r^2*entropy G f≤G.rawJ f:=by
    have h:=mul_le_mul_of_nonneg_left hHI hr.le
    nlinarith
  have hD:=actual_QDD_form G f hf r hr hCDI
  constructor
  · have h:=mul_le_mul_of_nonneg_left hJ2 htau
    nlinarith
  · have h:=mul_le_mul_of_nonneg_left hD htau
    nlinarith

def IsImplicitQDD (G:ProductCDI.Network V E) (tau:ℝ) (u:ℕ→V→ℝ) : Prop :=
  (∀m x,0<u m x) ∧ ∀m,∃ hf:∀x,0<u (m+1) x,
    ∀x,u m x=u (m+1) x+tau*K G (u (m+1)) hf (dI G (u (m+1))) x

theorem implicit_mass_preservation (G:ProductCDI.Network V E) (tau:ℝ) (u:ℕ→V→ℝ)
    (hU:IsImplicitQDD G tau u) (m:ℕ) : totalMass G (u m)=totalMass G (u 0) := by
  induction m with
  | zero=>rfl
  | succ m ih =>
    obtain ⟨hf,hstep⟩:=hU.2 m
    exact (euler_mass_preservation G (u (m+1)) (u m) hf tau hstep).symm.trans ih

theorem implicit_iteration_scalar (F:ℕ→ℝ) (C:ℝ) (hC:0<C) (hstep:∀m,C*F (m+1)≤F m) (m k:ℕ) :
    C^k*F (m+k)≤F m := by
  induction k with
  | zero=>simp
  | succ k ih =>
    have h:=hstep (m+k)
    rw [pow_succ]
    change C^k*C*F (m+k+1)≤F m
    rw [mul_assoc]
    exact (mul_le_mul_of_nonneg_left h (pow_nonneg hC.le k)).trans ih

theorem actual_implicit_QDD_decay (G:ProductCDI.Network V E) (r:ℝ) (hr:0<r) (hCDI:G.HasCDI r)
    (haccess:FPConvergent G) (tau:ℝ) (htau:0≤tau) (u:ℕ→V→ℝ) (hU:IsImplicitQDD G tau u)
    (hm:totalMass G (u 0)=1) (m k:ℕ) :
    entropy G (u (m+k))≤(1+tau*r^2)⁻¹^k*entropy G (u m) ∧
    G.info (u (m+k))≤(1+tau*r^2)⁻¹^k*G.info (u m) := by
  let C:=1+tau*r^2
  have hC:0<C:=by unfold C;positivity
  have hstep (j:ℕ) : C*entropy G (u (j+1))≤entropy G (u j) ∧ C*G.info (u (j+1))≤G.info (u j):=by
    obtain ⟨hf,hstep⟩:=hU.2 j
    exact actual_implicit_Euler_step G r hr hCDI haccess (u (j+1)) (u j) hf (hU.1 j)
      ((implicit_mass_preservation G tau u hU j).trans hm) tau htau hstep
  have h1:=implicit_iteration_scalar (fun j=>entropy G (u j)) C hC (fun j=>(hstep j).1) m k
  have h2:=implicit_iteration_scalar (fun j=>G.info (u j)) C hC (fun j=>(hstep j).2) m k
  constructor
  · change entropy G (u (m+k))≤C⁻¹^k*entropy G (u m)
    rw [inv_pow,←div_eq_inv_mul]
    exact (le_div_iff₀ (pow_pos hC _)).mpr (by simpa [mul_comm] using h1)
  · change G.info (u (m+k))≤C⁻¹^k*G.info (u m)
    rw [inv_pow,←div_eq_inv_mul]
    exact (le_div_iff₀ (pow_pos hC _)).mpr (by simpa [mul_comm] using h2)

end Network

open Network in
theorem actual_rectangular_FP_decay (l:List Axis) (r:ℝ) (hr:0<r)
    (hrates:∀a∈l,r≤a.rate) (haccess:FPConvergent (gridNet l))
    (f:ℝ→GridV l→ℝ) (hFP:IsFP (gridNet l) f) (hm:totalMass (gridNet l) (f 0)=1)
    (s t:ℝ) (hs:0≤s) (hst:s≤t) :
    entropy (gridNet l) (f t)≤Real.exp (-r*(t-s))*entropy (gridNet l) (f s) ∧
    (gridNet l).info (f t)≤Real.exp (-r*(t-s))*(gridNet l).info (f s) :=
  actual_FP_decay (gridNet l) r hr (actual_arbitrary_grid_CDI l r hrates) haccess f hFP hm s t hs hst

open Network in
theorem actual_rectangular_QDD_decay (l:List Axis) (r:ℝ) (hr:0<r)
    (hrates:∀a∈l,r≤a.rate) (haccess:FPConvergent (gridNet l))
    (f:ℝ→GridV l→ℝ) (hQ:IsQDD (gridNet l) f) (hm:totalMass (gridNet l) (f 0)=1)
    (s t:ℝ) (hs:0≤s) (hst:s≤t) :
    entropy (gridNet l) (f t)≤Real.exp (-r^2*(t-s))*entropy (gridNet l) (f s) ∧
    (gridNet l).info (f t)≤Real.exp (-r^2*(t-s))*(gridNet l).info (f s) :=
  actual_QDD_decay (gridNet l) r hr (actual_arbitrary_grid_CDI l r hrates) haccess f hQ hm s t hs hst

open Network in
theorem actual_rectangular_implicit_QDD_decay (l:List Axis) (r:ℝ) (hr:0<r)
    (hrates:∀a∈l,r≤a.rate) (haccess:FPConvergent (gridNet l))
    (tau:ℝ) (htau:0≤tau) (u:ℕ→GridV l→ℝ) (hU:IsImplicitQDD (gridNet l) tau u)
    (hm:totalMass (gridNet l) (u 0)=1) (m k:ℕ) :
    entropy (gridNet l) (u (m+k))≤(1+tau*r^2)⁻¹^k*entropy (gridNet l) (u m) ∧
    (gridNet l).info (u (m+k))≤(1+tau*r^2)⁻¹^k*(gridNet l).info (u m) :=
  actual_implicit_QDD_decay (gridNet l) r hr (actual_arbitrary_grid_CDI l r hrates)
    haccess tau htau u hU hm m k

theorem unit_box_rate_positive (n:ℕ) (lam O:ℝ) (hlam:0≤lam) :
  let h:ℝ:=1/(n+1:ℝ)
  0<4*st h lam/h^2+Real.exp (-3*O/2-lam/2)/1458 := by
  dsimp only
  have hh:0<1/(n+1:ℝ):=by positivity
  have ht:=st_nonnegative hlam hh
  positivity

open Network in
theorem actual_common_unit_box_all_decay (l:List Axis) (n:ℕ) (lam O:ℝ) (hlam:0≤lam)
    (haxes:∀a∈l,a.n=n ∧ a.length=1 ∧ a.lam=lam ∧ a.hi-a.lo≤O)
    (haccess:FPConvergent (gridNet l))
    (f g:ℝ→GridV l→ℝ) (hFP:IsFP (gridNet l) f) (hQ:IsQDD (gridNet l) g)
    (hf:totalMass (gridNet l) (f 0)=1) (hg:totalMass (gridNet l) (g 0)=1)
    (tau:ℝ) (htau:0≤tau) (u:ℕ→GridV l→ℝ) (hU:IsImplicitQDD (gridNet l) tau u)
    (hu:totalMass (gridNet l) (u 0)=1)
    (s t:ℝ) (hs:0≤s) (hst:s≤t) (m k:ℕ) :
    let h:ℝ:=1/(n+1:ℝ)
    let r:=4*st h lam/h^2+Real.exp (-3*O/2-lam/2)/1458
    (entropy (gridNet l) (f t)≤Real.exp (-r*(t-s))*entropy (gridNet l) (f s) ∧
      (gridNet l).info (f t)≤Real.exp (-r*(t-s))*(gridNet l).info (f s)) ∧
    (entropy (gridNet l) (g t)≤Real.exp (-r^2*(t-s))*entropy (gridNet l) (g s) ∧
      (gridNet l).info (g t)≤Real.exp (-r^2*(t-s))*(gridNet l).info (g s)) ∧
    (entropy (gridNet l) (u (m+k))≤(1+tau*r^2)⁻¹^k*entropy (gridNet l) (u m) ∧
      (gridNet l).info (u (m+k))≤(1+tau*r^2)⁻¹^k*(gridNet l).info (u m)) := by
  let h:ℝ:=1/(n+1:ℝ)
  let r:=4*st h lam/h^2+Real.exp (-3*O/2-lam/2)/1458
  have hr:0<r:=unit_box_rate_positive n lam O hlam
  have hCDI:(gridNet l).HasCDI r:=actual_common_unit_box_CDI l n lam O haxes
  exact ⟨actual_FP_decay (gridNet l) r hr hCDI haccess f hFP hf s t hs hst,
    actual_QDD_decay (gridNet l) r hr hCDI haccess g hQ hg s t hs hst,
    actual_implicit_QDD_decay (gridNet l) r hr hCDI haccess tau htau u hU hu m k⟩

end
end DecayCDI

#print axioms DecayCDI.theta_positive
#print axioms DecayCDI.theta_log
#print axioms DecayCDI.Network.inner_K
#print axioms DecayCDI.Network.form_symm
#print axioms DecayCDI.Network.K_dH
#print axioms DecayCDI.Network.dI_inner
#print axioms DecayCDI.Network.actual_J_form
#print axioms DecayCDI.Network.actual_I_form
#print axioms DecayCDI.Network.form_nonnegative
#print axioms DecayCDI.Network.form_cauchy
#print axioms DecayCDI.Network.actual_QDD_form
#print axioms DecayCDI.Network.entropy_scalar_tangent
#print axioms DecayCDI.Network.entropy_tangent
#print axioms DecayCDI.Network.info_tangent
#print axioms DecayCDI.Network.entropy_nonnegative
#print axioms DecayCDI.Network.entropy_curve_derivative
#print axioms DecayCDI.Network.Psi_curve_derivative
#print axioms DecayCDI.Network.fisher_curve_derivative
#print axioms DecayCDI.Network.inner_neg
#print axioms DecayCDI.Network.FP_entropy_derivative
#print axioms DecayCDI.Network.FP_fisher_derivative
#print axioms DecayCDI.Network.QDD_entropy_derivative
#print axioms DecayCDI.Network.QDD_fisher_derivative
#print axioms DecayCDI.Network.entropy_tendsto_equilibrium
#print axioms DecayCDI.Network.fisher_tendsto_equilibrium
#print axioms DecayCDI.Network.entropy_bound_from_positive_FP
#print axioms DecayCDI.Network.actual_static_entropy_bound
#print axioms DecayCDI.Network.mass_lap_zero
#print axioms DecayCDI.Network.mass_qdd_zero
#print axioms DecayCDI.Network.mass_curve_derivative
#print axioms DecayCDI.Network.zero_derivative_const
#print axioms DecayCDI.Network.FP_mass_preservation
#print axioms DecayCDI.Network.QDD_mass_preservation
#print axioms DecayCDI.Network.decay_from_differential
#print axioms DecayCDI.Network.actual_FP_decay
#print axioms DecayCDI.Network.actual_QDD_decay
#print axioms DecayCDI.Network.euler_inner
#print axioms DecayCDI.Network.euler_mass_preservation
#print axioms DecayCDI.Network.actual_implicit_Euler_step
#print axioms DecayCDI.Network.implicit_mass_preservation
#print axioms DecayCDI.Network.implicit_iteration_scalar
#print axioms DecayCDI.Network.actual_implicit_QDD_decay
#print axioms DecayCDI.actual_rectangular_FP_decay
#print axioms DecayCDI.actual_rectangular_QDD_decay
#print axioms DecayCDI.actual_rectangular_implicit_QDD_decay
#print axioms DecayCDI.unit_box_rate_positive
#print axioms DecayCDI.actual_common_unit_box_all_decay
