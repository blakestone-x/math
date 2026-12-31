import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Tactic
noncomputable section
namespace FibonacciDual
open scoped BigOperators Topology
def phi : ℝ := (1+Real.sqrt 5)/2
theorem phi_bounds : 3/2 < phi ∧ phi < 2 := by
  have h : (Real.sqrt 5)^2=5 := Real.sq_sqrt (by norm_num)
  have hn := Real.sqrt_nonneg 5
  unfold phi
  constructor <;> nlinarith
theorem phi_sq : phi^2=phi+1 := by
  have h : (Real.sqrt 5)^2=5 := Real.sq_sqrt (by norm_num)
  unfold phi
  nlinarith
theorem phi_pos : 0<phi := by linarith [phi_bounds.1]
theorem phi_gt_one : 1<phi := by linarith [phi_bounds.1]
theorem phi_inv : phi⁻¹=phi-1 := by
  have hp := phi_pos.ne'
  field_simp
  nlinarith [phi_sq]
def curve (a b x : ℝ) : ℝ := x ^ (-b) * (1+a*x)^(2*b+1)
theorem curve_perspective (a b x : ℝ) (ha:0<a) (hb:0<b) (hx:0<x) :
    curve a b x = x * ((1+a*x)^((2*b+1)/(b+1))/x)^(b+1) := by
  have hu:0<1+a*x := by positivity
  have hp:0<b+1 := by linarith
  unfold curve
  rw [Real.div_rpow (by positivity) hx.le,←Real.rpow_mul hu.le]
  have hh : (2*b+1)/(b+1)*(b+1)=2*b+1 := by field_simp
  rw [hh,Real.rpow_neg hx.le,Real.rpow_add hx,Real.rpow_one]
  field_simp
theorem curve_strict_convex (a b : ℝ) (ha:0<a) (hb:0<b) :
    StrictConvexOn ℝ (Set.Ioi 0) (curve a b) := by
  refine ⟨convex_Ioi _,?_⟩
  intro x hx y hy hxy l m hl hm hsum
  change 0<x at hx
  change 0<y at hy
  simp only [smul_eq_mul]
  let z := l*x+m*y
  have hz : 0<z := by dsimp [z];positivity
  let r := (2*b+1)/(b+1)
  let p := b+1
  have hr : 1<r := by dsimp [r];apply (lt_div_iff₀ (by positivity)).2;linarith
  have hp : 1<p := by dsimp [p];linarith
  let ux := 1+a*x
  let uy := 1+a*y
  let uz := 1+a*z
  have hux : 0<ux := by dsimp [ux];positivity
  have huy : 0<uy := by dsimp [uy];positivity
  have huz : 0<uz := by dsimp [uz];positivity
  have hne : ux≠uy := by intro he; apply hxy; dsimp [ux,uy] at he;nlinarith
  have hlin : uz=l*ux+m*uy := by dsimp [uz,z,ux,uy]; nlinarith
  have hJ := (strictConvexOn_rpow hr).2 hux.le huy.le hne hl hm hsum
  simp only [smul_eq_mul] at hJ
  rw [←hlin] at hJ
  let α := l*x/z
  let β := m*y/z
  have hα:0<α := by dsimp [α];positivity
  have hβ:0<β := by dsimp [β];positivity
  have hαβ:α+β=1 := by dsimp [α,β];field_simp; rfl
  have hratio : (l*ux^r+m*uy^r)/z=α*(ux^r/x)+β*(uy^r/y) := by
    dsimp [α,β];field_simp
  have h1 : (uz^r/z)^p < ((l*ux^r+m*uy^r)/z)^p :=
    Real.rpow_lt_rpow (by positivity) ((div_lt_div_iff_of_pos_right hz).2 hJ) (by linarith)
  have h2 := (convexOn_rpow hp.le).2 (show 0≤ux^r/x by positivity) (show 0≤uy^r/y by positivity) hα.le hβ.le hαβ
  simp only [smul_eq_mul] at h2
  rw [←hratio] at h2
  have h3 := mul_lt_mul_of_pos_left (h1.trans_le h2) hz
  change curve a b z < l*curve a b x+m*curve a b y
  rw [curve_perspective a b z ha hb hz,curve_perspective a b x ha hb hx,curve_perspective a b y ha hb hy]
  change z*(uz^r/z)^p < l*(x*(ux^r/x)^p)+m*(y*(uy^r/y)^p)
  have hza : z*α=l*x := by dsimp [α];field_simp
  have hzb : z*β=m*y := by dsimp [β];field_simp
  rw [mul_add,←mul_assoc,←mul_assoc,hza,hzb] at h3
  simpa [mul_assoc] using h3
theorem phi_identity : (2-phi)*phi^2=1 := by
  linear_combination (-phi+1)*phi_sq
theorem phi_inverse_square : phi⁻¹^2=(2-phi) := by
  rw [phi_inv]
  nlinarith [phi_sq]
theorem cap_cubic (K : ℝ) (hK:phi≤K) :
    (2-K)*K^2≤1 := by
  have h0 : 0≤K-phi := sub_nonneg.2 hK
  have hp : 0≤K+2*phi-2 := by linarith [phi_bounds.1]
  have h1 : 0≤(K-phi)*(K+2*phi-2) := mul_nonneg h0 hp
  have h2 : 0≤K^2+K*phi+phi^2-2*K-2*phi := by nlinarith [phi_sq,phi_bounds.1]
  have h3 := mul_nonneg h0 h2
  nlinarith [phi_identity]
theorem first_delta_gap (A B t : ℝ) (hA:0<A) (hB:0<B)
    (hR:B/A<phi^2) (ht:1≤t) :
    B^t-(phi^t+1)*A^t < (phi^t-1)*B^t-phi^t*A^t := by
  let K:=phi^t
  have hK : phi≤K := by rw [←Real.rpow_one phi]; exact Real.rpow_le_rpow_of_exponent_le phi_gt_one.le ht
  have hA' : 0<A^t := Real.rpow_pos_of_pos hA _
  have hB' : 0<B^t := Real.rpow_pos_of_pos hB _
  change B^t-(K+1)*A^t < (K-1)*B^t-K*A^t
  by_cases HK:2≤K
  · have hz := mul_nonneg (sub_nonneg.2 HK) hB'.le
    nlinarith
  · have hpow := Real.rpow_lt_rpow (z:=t) (div_nonneg hB.le hA.le) hR (by linarith)
    rw [Real.div_rpow hB.le hA.le,←Real.rpow_natCast,←Real.rpow_mul phi_pos.le] at hpow
    have hKsq : phi^(2*t)=K^2 := by
      change phi^(2*t)=(phi^t)^2
      rw [mul_comm,Real.rpow_mul phi_pos.le,Real.rpow_two]
    change B^t/A^t < phi^(2*t) at hpow
    rw [hKsq] at hpow
    have hh := mul_lt_mul_of_pos_left hpow (sub_pos.2 (lt_of_not_ge HK))
    have hz : (2-K)*(B^t/A^t)<1 := hh.trans_le (cap_cubic K hK)
    have hh' := (div_lt_iff₀ hA').1 (by rw [←mul_div_assoc] at hz;exact hz)
    nlinarith
theorem second_delta_gap (A B t : ℝ) (hA:0<A) (hB:0<B)
    (hR:B/A<phi^2) (ht:1≤t) (hx:A≤B) :
    (phi^t-1)*B^t-phi^t*A^t < (3*B-A)^t-(phi^t+1)*B^t := by
  let x:=A/B
  have hx0 : 0<x := div_pos hA hB
  have hx1 : x≤1 := (div_le_iff₀ hB).2 (by linarith)
  have hxlo : phi⁻¹^2<x := by
    have hR' := (div_lt_iff₀ hA).1 hR
    rw [phi_inverse_square]
    have h := (lt_div_iff₀ hB).2 (show (2-phi)*B<A by
      have hp := mul_lt_mul_of_pos_left hR' (by linarith [phi_bounds.2]:0<2-phi)
      nlinarith [phi_identity])
    exact h
  let y:=(3-x)/phi
  have hy0 : 0<y := div_pos (by linarith) phi_pos
  have hxy : 2<x+y := by
    dsimp [y]
    have hp : 0<phi-1 := by linarith [phi_gt_one]
    have hh := mul_lt_mul_of_pos_left hxlo hp
    rw [phi_inverse_square] at hh
    have hsum : 2*phi < x*phi+3-x := by nlinarith [phi_sq]
    have he : x+(3-x)/phi=(x*phi+3-x)/phi := by field_simp [phi_pos.ne']; ring
    rw [he]
    exact (lt_div_iff₀ phi_pos).2 hsum
  have hmean : 1<(x+y)/2 := by linarith
  have hj := (convexOn_rpow ht).2 hx0.le hy0.le (by norm_num:0≤(1/2:ℝ)) (by norm_num:0≤(1/2:ℝ)) (by norm_num : (1/2:ℝ)+1/2=1)
  simp only [smul_eq_mul] at hj
  have hm : (x+y)/2=(1/2:ℝ)*x+(1/2:ℝ)*y := by ring
  rw [←hm] at hj
  have hpow := Real.rpow_lt_rpow (z:=t) (by norm_num:0≤(1:ℝ)) hmean (by linarith)
  rw [Real.one_rpow] at hpow
  have hs : 2<x^t+y^t := by linarith
  have hxy' : x*B=A := by dsimp [x];field_simp
  have hy' : y*(phi*B)=3*B-A := by dsimp [y];field_simp [phi_pos.ne',hB.ne']; nlinarith
  have hAeq : A^t=x^t*B^t := by rw [←hxy',Real.mul_rpow hx0.le hB.le]
  have hCeq : (3*B-A)^t=y^t*(phi^t*B^t) := by rw [←hy',Real.mul_rpow hy0.le (mul_nonneg phi_pos.le hB.le),Real.mul_rpow phi_pos.le hB.le]
  have hp : 0<phi^t*B^t := mul_pos (Real.rpow_pos_of_pos phi_pos _) (Real.rpow_pos_of_pos hB _)
  have hgap := mul_lt_mul_of_pos_right hs hp
  rw [hAeq,hCeq]
  nlinarith
def f (k:ℕ) : ℝ := Nat.fib k
def A (k:ℕ) : ℝ := f (k+1)
def B (k:ℕ) : ℝ := f k
def cost (k:ℕ) : ℝ := max (A k) (phi*B k)
def delta (t:ℝ) (k:ℕ) : ℝ := cost (k+2)^t-cost (k+1)^t-cost k^t
theorem f0 : f 0=0 := by norm_num [f]
theorem f1 : f 1=1 := by norm_num [f]
theorem f_rec (k:ℕ) : f (k+2)=f k+f (k+1) := by simp [f,Nat.fib_add_two,Nat.cast_add]
theorem A_succ (k:ℕ) : A (k+1)=A k+B k := by unfold A B; rw [show k+1+1=k+2 by omega,f_rec];ring
theorem B_succ (k:ℕ) : B (k+1)=A k := rfl
theorem A_pos (k:ℕ) : 0<A k := by
  unfold A f
  exact_mod_cast (Nat.fib_pos.2 (by omega : 0<k+1))
theorem B_nonneg (k:ℕ) : 0≤B k := by unfold B f;positivity
theorem A_mono_step (k:ℕ) : A k≤A (k+1) := by rw [A_succ]; linarith [B_nonneg k]
theorem A_two (k:ℕ) : A (k+2)=2*A k+B k := by rw [show k+2=k+1+1 by omega,A_succ,A_succ,B_succ];ring
theorem A_four (k:ℕ) : A (k+4)=3*A (k+2)-A k := by
  rw [show k+4=k+2+2 by omega,A_two,show k+2=k+1+1 by omega,B_succ,A_succ,A_succ,B_succ];ring
theorem positive_coordinate (k:ℕ) : A k+phi⁻¹*B k=phi^k := by
  induction k with
  | zero => norm_num [A,B,f]
  | succ k ih =>
    rw [A_succ,B_succ,pow_succ,←ih,phi_inv]
    calc A k+B k+(phi-1)*A k = phi*A k+B k := by ring
      _ = (A k+(phi-1)*B k)*phi := by nlinarith [phi_sq,congrArg (fun z=>z*B k) phi_sq]
theorem alternating_coordinate (k:ℕ) : A k-phi*B k=(-phi⁻¹)^k := by
  induction k with
  | zero => norm_num [A,B,f]
  | succ k ih =>
    rw [A_succ,B_succ,pow_succ,←ih,phi_inv]
    nlinarith [phi_sq,congrArg (fun z=>z*B k) phi_sq]
theorem even_coordinate (k:ℕ) : A (2*k)-phi*B (2*k)>0 := by
  rw [alternating_coordinate,pow_mul]
  exact pow_pos (sq_pos_of_ne_zero (neg_ne_zero.2 (inv_ne_zero phi_pos.ne'))) _
theorem odd_coordinate (k:ℕ) : A (2*k+1)-phi*B (2*k+1)<0 := by
  rw [alternating_coordinate,pow_succ,pow_mul]
  exact mul_neg_of_pos_of_neg (pow_pos (sq_pos_of_ne_zero (neg_ne_zero.2 (inv_ne_zero phi_pos.ne'))) _) (neg_neg_of_pos (inv_pos.2 phi_pos))
theorem cost_even (k:ℕ) : cost (2*k)=A (2*k) :=
  max_eq_left (by linarith [even_coordinate k])
theorem cost_odd (k:ℕ) : cost (2*k+1)=phi*A (2*k) := by
  unfold cost
  rw [max_eq_right (by linarith [odd_coordinate k]),B_succ]
theorem A_ratio (k:ℕ) : A (2*k+2)/A (2*k)<phi^2 := by
  rw [A_two,div_lt_iff₀ (A_pos _),phi_sq]
  have he := even_coordinate k
  have hh := mul_lt_mul_of_pos_left he (inv_pos.2 phi_pos)
  rw [mul_sub,←mul_assoc,inv_mul_cancel₀ phi_pos.ne',one_mul,phi_inv] at hh
  nlinarith
theorem delta_pair_forms (t:ℝ) (k:ℕ) :
    delta t (2*k)=A (2*k+2)^t-(phi^t+1)*A (2*k)^t ∧
    delta t (2*k+1)=(phi^t-1)*A (2*k+2)^t-phi^t*A (2*k)^t ∧
    delta t (2*k+2)=A (2*k+4)^t-(phi^t+1)*A (2*k+2)^t := by
  have h2 : 2*k+2=2*(k+1) := by omega
  have h3 : 2*k+1+2=2*(k+1)+1 := by omega
  have h4 : 2*k+2+2=2*(k+2) := by omega
  have h4' : 2*k+2+1=2*(k+1)+1 := by omega
  have h5 : 2*k+1+1=2*(k+1) := by omega
  unfold delta
  rw [h2,cost_even,cost_even,cost_odd,h3,cost_odd,show 2*(k+1)+2=2*(k+2) by omega,cost_even]
  simp only [←h2,←show 2*k+4=2*(k+2) by omega]
  simp only [Real.mul_rpow phi_pos.le (A_pos _).le]
  constructor
  · ring
  · constructor <;> ring
theorem strict_delta_even (t:ℝ) (ht:1≤t) (k:ℕ) : delta t (2*k)<delta t (2*k+1) := by
  rw [(delta_pair_forms t k).1,(delta_pair_forms t k).2.1]
  exact first_delta_gap _ _ _ (A_pos _) (A_pos _) (A_ratio _) ht
theorem strict_delta_odd (t:ℝ) (ht:1≤t) (k:ℕ) : delta t (2*k+1)<delta t (2*k+2) := by
  rw [(delta_pair_forms t k).2.1,(delta_pair_forms t k).2.2,show 2*k+4=2*k+4 by rfl,A_four]
  exact second_delta_gap _ _ _ (A_pos _) (A_pos _) (A_ratio _) ht ((A_mono_step _).trans (A_mono_step _))
theorem strict_delta (t:ℝ) (ht:1≤t) : StrictMono (delta t) := by
  apply strictMono_nat_of_lt_succ
  intro k
  have h : k=2*(k/2)∨k=2*(k/2)+1 := by omega
  rcases h with h|h
  · nth_rw 1 [h]
    rw [show k+1=2*(k/2)+1 by omega]
    exact strict_delta_even t ht _
  · nth_rw 1 [h]
    rw [show k+1=2*(k/2)+2 by omega]
    exact strict_delta_odd t ht _
def X (k:ℕ) : ℝ := phi^k
def u (k:ℕ) : ℝ := (X k)⁻¹^2
def scale : ℝ := phi/(phi+phi⁻¹)
theorem X_pos (k:ℕ) : 0<X k := pow_pos phi_pos _
theorem u_pos (k:ℕ) : 0<u k := sq_pos_of_pos (inv_pos.2 (X_pos k))
theorem scale_pos : 0<scale := div_pos phi_pos (add_pos phi_pos (inv_pos.2 phi_pos))
theorem u_strictAnti : StrictAnti u := by
  intro i j hij
  have hp : X i<X j := pow_lt_pow_right₀ phi_gt_one hij
  have hh : (X j)⁻¹<(X i)⁻¹ := by simpa [one_div] using (one_div_lt_one_div_of_lt (X_pos i) hp)
  unfold u
  nlinarith [inv_pos.2 (X_pos i),inv_pos.2 (X_pos j)]
theorem even_Y (k:ℕ) : A (2*k)-phi*B (2*k)=(X (2*k))⁻¹ := by
  rw [alternating_coordinate,show -phi⁻¹=(-1)*phi⁻¹ by ring,mul_pow]
  norm_num [X,←inv_pow,pow_mul]
theorem odd_Y (k:ℕ) : A (2*k+1)-phi*B (2*k+1)=-(X (2*k+1))⁻¹ := by
  rw [alternating_coordinate,pow_succ,←alternating_coordinate,even_Y]
  unfold X
  rw [pow_succ,mul_inv_rev]
  ring
theorem even_A (k:ℕ) : A (2*k)=scale*X (2*k)*(1+phi⁻¹^2*u (2*k)) := by
  have hX:=positive_coordinate (2*k)
  change A (2*k)+phi⁻¹*B (2*k)=X (2*k) at hX
  have hY:=even_Y k
  have hp:=phi_pos.ne'
  have hx: X (2*k)≠0 := (X_pos _).ne'
  have hden : phi+phi⁻¹≠0 := (add_pos phi_pos (inv_pos.2 phi_pos)).ne'
  unfold scale u
  field_simp [hp,hx,hden] at *
  linear_combination phi*X (2*k)*hX+hY
theorem odd_cost_formula (k:ℕ) : cost (2*k+1)=scale*X (2*k+1)*(1+u (2*k+1)) := by
  have hX:=positive_coordinate (2*k+1)
  change A (2*k+1)+phi⁻¹*B (2*k+1)=X (2*k+1) at hX
  have hY:=odd_Y k
  have hp:=phi_pos.ne'
  have hx: X (2*k+1)≠0 := (X_pos _).ne'
  have hden : phi+phi⁻¹≠0 := (add_pos phi_pos (inv_pos.2 phi_pos)).ne'
  have hcost : cost (2*k+1)=phi*B (2*k+1) := by unfold cost; exact max_eq_right (by linarith [odd_coordinate k])
  rw [hcost]
  unfold scale u
  field_simp [hp,hx,hden] at *
  linear_combination X (2*k+1)*hX-phi*hY
theorem normal_power (k:ℕ) (t:ℝ) :
    (X k)^t/X k=(u k)^(-(t-1)/2) := by
  have hx:=X_pos k
  have h : (X k)^t/X k=(X k)^(t-1) := by rw [Real.rpow_sub hx,Real.rpow_one]
  rw [h]
  unfold u
  rw [←Real.rpow_two,←Real.rpow_mul (inv_nonneg.2 hx.le)]
  have he : (2:ℝ)*(-(t-1)/2)=-(t-1) := by ring
  rw [he,Real.inv_rpow hx.le,Real.rpow_neg hx.le,inv_inv]
theorem norm_cost_even (k:ℕ) (t:ℝ) :
    cost (2*k)^t/X (2*k)=scale^t*curve (phi⁻¹^2) ((t-1)/2) (u (2*k)) := by
  rw [cost_even,even_A]
  have hs:=scale_pos
  have hx:=X_pos (2*k)
  have hu:=u_pos (2*k)
  rw [Real.mul_rpow (mul_nonneg hs.le hx.le) (by positivity),Real.mul_rpow hs.le hx.le]
  unfold curve
  rw [show 2*((t-1)/2)+1=t by ring,show -((t-1)/2)=-(t-1)/2 by ring,←normal_power]
  ring
theorem norm_cost_odd (k:ℕ) (t:ℝ) :
    cost (2*k+1)^t/X (2*k+1)=scale^t*curve 1 ((t-1)/2) (u (2*k+1)) := by
  rw [odd_cost_formula]
  have hs:=scale_pos
  have hx:=X_pos (2*k+1)
  have hu:=u_pos (2*k+1)
  rw [Real.mul_rpow (mul_nonneg hs.le hx.le) (by positivity),Real.mul_rpow hs.le hx.le]
  unfold curve
  rw [show 2*((t-1)/2)+1=t by ring,show -((t-1)/2)=-(t-1)/2 by ring,←normal_power]
  ring_nf
theorem affine_residual_convex (a b c m d:ℝ) (ha:0<a) (hb:0<b) (hc:0<c) :
    ConvexOn ℝ (Set.Ioi 0) (fun x=>c*curve a b x-(m*x+d)) := by
  refine ⟨convex_Ioi _,?_⟩
  intro x hx y hy l r hl hr hsum
  have h := (curve_strict_convex a b ha hb).convexOn.2 hx hy hl hr hsum
  simp only [smul_eq_mul] at h ⊢
  have hh := mul_le_mul_of_nonneg_left h hc.le
  nlinarith [congrArg (fun z:ℝ=>d*z) hsum]
theorem convex_extrapolation_right (g:ℝ→ℝ) (hg:ConvexOn ℝ (Set.Ioi 0) g)
    {x y z:ℝ} (hx:0<x) (hxy:x<y) (hyz:y≤z)
    (hzero:g x=0) (hpos:0<g y) : 0<g z := by
  rcases hyz.eq_or_lt with rfl|hyz
  · exact hpos
  have hz:0<z := by linarith
  let a:ℝ:=(z-y)/(z-x)
  let b:ℝ:=(y-x)/(z-x)
  have hd:0<z-x := by linarith
  have ha:0<a := div_pos (by linarith) hd
  have hb:0<b := div_pos (by linarith) hd
  have hsum:a+b=1 := by dsimp [a,b];field_simp;ring
  have hy : a*x+b*z=y := by dsimp [a,b];field_simp;ring
  have h := hg.2 hx hz ha.le hb.le hsum
  simp only [smul_eq_mul] at h
  rw [hy,hzero,mul_zero,zero_add] at h
  by_contra! hn
  have hh := mul_nonpos_of_nonneg_of_nonpos hb.le hn
  linarith
theorem convex_extrapolation_left (g:ℝ→ℝ) (hg:ConvexOn ℝ (Set.Ioi 0) g)
    {x y z:ℝ} (hz:0<z) (hzy:z≤y) (hyx:y<x)
    (hzero:g x=0) (hpos:0<g y) : 0<g z := by
  rcases hzy.eq_or_lt with rfl|hzy
  · exact hpos
  have hx:0<x := by linarith
  let a:ℝ:=(x-y)/(x-z)
  let b:ℝ:=(y-z)/(x-z)
  have hd:0<x-z := by linarith
  have ha:0<a := div_pos (by linarith) hd
  have hb:0<b := div_pos (by linarith) hd
  have hsum:a+b=1 := by dsimp [a,b];field_simp;ring
  have hy : a*z+b*x=y := by dsimp [a,b];field_simp;ring
  have h := hg.2 hz hx ha.le hb.le hsum
  simp only [smul_eq_mul] at h
  rw [hy,hzero,mul_zero,add_zero] at h
  by_contra! hn
  have hh := mul_nonpos_of_nonneg_of_nonpos ha.le hn
  linarith
def Y (k:ℕ) : ℝ := A k-phi*B k
def L (p q:ℝ) (k:ℕ) : ℝ := p*X k+q*Y k
def resid (t p q:ℝ) (k:ℕ) : ℝ := cost k^t-L p q k
theorem X_linear (k:ℕ) : X k=A k+phi⁻¹*B k := (positive_coordinate k).symm
theorem L_linear (p q:ℝ) (k:ℕ) :
    L p q k=(p+q)*A k+(p*phi⁻¹-q*phi)*B k := by rw [L,X_linear,Y];ring
theorem L_rec (p q:ℝ) (k:ℕ) : L p q (k+2)=L p q (k+1)+L p q k := by
  simp only [L_linear,A_two,show k+2=k+1+1 by omega,B_succ,A_succ]
  ring
theorem resid_rec (t p q:ℝ) (k:ℕ) : resid t p q (k+2)=resid t p q (k+1)+resid t p q k+delta t k := by
  unfold resid delta
  rw [L_rec];ring
theorem norm_L_even (p q:ℝ) (k:ℕ) : L p q (2*k)/X (2*k)=p+q*u (2*k) := by
  have hx: X (2*k)≠0 := (X_pos _).ne'
  unfold L Y u
  rw [even_Y]
  field_simp
theorem norm_L_odd (p q:ℝ) (k:ℕ) : L p q (2*k+1)/X (2*k+1)=p-q*u (2*k+1) := by
  have hx: X (2*k+1)≠0 := (X_pos _).ne'
  unfold L Y u
  rw [odd_Y]
  field_simp;ring
def gEven (t p q:ℝ) : ℝ→ℝ := fun x=>scale^t*curve (phi⁻¹^2) ((t-1)/2) x-(q*x+p)
def gOdd (t p q:ℝ) : ℝ→ℝ := fun x=>scale^t*curve 1 ((t-1)/2) x-((-q)*x+p)
theorem norm_resid_even (t p q:ℝ) (k:ℕ) :
    resid t p q (2*k)/X (2*k)=gEven t p q (u (2*k)) := by
  rw [resid,sub_div,norm_cost_even,norm_L_even,gEven];ring
theorem norm_resid_odd (t p q:ℝ) (k:ℕ) :
    resid t p q (2*k+1)/X (2*k+1)=gOdd t p q (u (2*k+1)) := by
  rw [resid,sub_div,norm_cost_odd,norm_L_odd,gOdd];ring
theorem gEven_convex (t p q:ℝ) (ht:1<t) : ConvexOn ℝ (Set.Ioi 0) (gEven t p q) :=
  affine_residual_convex _ _ _ _ _ (sq_pos_of_pos (inv_pos.2 phi_pos)) (by linarith) (Real.rpow_pos_of_pos scale_pos _)
theorem gOdd_convex (t p q:ℝ) (ht:1<t) : ConvexOn ℝ (Set.Ioi 0) (gOdd t p q) :=
  affine_residual_convex _ _ _ _ _ (by norm_num) (by linarith) (Real.rpow_pos_of_pos scale_pos _)
theorem same_parity_propagation (t p q:ℝ) (ht:1<t) (k j:ℕ)
    (hpar:j%2=k%2) (hz:resid t p q k=0)
    (hleft:2≤k→0<resid t p q (k-2)) (hright:0<resid t p q (k+2))
    (hne:j≠k) : 0<resid t p q j := by
  let g := if k%2=0 then gEven t p q else gOdd t p q
  have hg : ConvexOn ℝ (Set.Ioi 0) g := by
    by_cases h:k%2=0
    · simpa [g,h] using gEven_convex t p q ht
    · simpa [g,h] using gOdd_convex t p q ht
  have he : ∀ a, a%2=k%2 → resid t p q a/X a=g (u a) := by
    intro a ha
    by_cases h:k%2=0
    · have hA : a=2*(a/2) := by omega
      conv_lhs => rw [hA]
      conv_rhs => rw [hA]
      simpa [g,h] using norm_resid_even t p q (a/2)
    · have hA : a=2*(a/2)+1 := by omega
      conv_lhs => rw [hA]
      conv_rhs => rw [hA]
      simpa [g,h] using norm_resid_odd t p q (a/2)
  have hzero : g (u k)=0 := by rw [←he k rfl,hz,zero_div]
  have hj : 0<g (u j) := by
    by_cases hj:j<k
    · have hk:2≤k := by omega
      have hk' : j≤k-2 := by omega
      have hh := hleft hk
      have hnear : 0<g (u (k-2)) := by
        rw [←he (k-2) (by omega)]
        exact div_pos hh (X_pos _)
      exact convex_extrapolation_right g hg (u_pos _) (u_strictAnti (by omega)) (u_strictAnti.antitone hk') hzero hnear
    · have hk : k+2≤j := by omega
      have hnear : 0<g (u (k+2)) := by
        rw [←he (k+2) (by omega)]
        exact div_pos hright (X_pos _)
      exact convex_extrapolation_left g hg (u_pos _) (u_strictAnti.antitone hk) (u_strictAnti (by omega)) hzero hnear
  rw [←he j hpar] at hj
  exact ((div_pos_iff.1 hj).resolve_right (fun h=>not_lt_of_gt (X_pos j) h.2)).1
theorem dual_positive (t p q:ℝ) (ht:1<t) (k:ℕ)
    (hz1:resid t p q k=0) (hz2:resid t p q (k+1)=0)
    (hnext:0<delta t k) (hprev:0<k→delta t (k-1)<0) :
    ∀ j, j≠k→j≠k+1→0<resid t p q j := by
  have h1 : 0<resid t p q (k+2) := by rw [resid_rec,hz1,hz2];linarith
  have h2 : 0<resid t p q (k+1+2) := by
    rw [resid_rec,hz2,show k+1+1=k+2 by omega]
    have hm := strict_delta t ht.le (show k<k+1 by omega)
    linarith
  have h3 : 2≤k+1→0<resid t p q (k+1-2) := by
    intro hk
    have h := resid_rec t p q (k-1)
    have hn := hprev (by omega)
    rw [show k-1+2=k+1 by omega,show k-1+1=k by omega,hz1,hz2] at h
    rw [show k+1-2=k-1 by omega]
    linarith
  have h4 : 2≤k→0<resid t p q (k-2) := by
    intro hk
    have h := resid_rec t p q (k-2)
    have h' := resid_rec t p q (k-1)
    rw [show k-2+2=k by omega,show k-2+1=k-1 by omega,hz1] at h
    rw [show k-1+2=k+1 by omega,show k-1+1=k by omega,hz1,hz2] at h'
    have hm := strict_delta t ht.le (show k-2<k-1 by omega)
    linarith
  intro j hj hj'
  by_cases hp:j%2=k%2
  · exact same_parity_propagation t p q ht k j hp hz1 h4 h1 hj
  · have hp' : j%2=(k+1)%2 := by omega
    exact same_parity_propagation t p q ht (k+1) j hp' hz2 h3 h2 hj'
theorem dual_feasible (t p q:ℝ) (ht:1<t) (k:ℕ)
    (hz1:resid t p q k=0) (hz2:resid t p q (k+1)=0)
    (hnext:0<delta t k) (hprev:0<k→delta t (k-1)<0) :
    ∀ j,0≤resid t p q j ∧ (resid t p q j=0↔j=k∨j=k+1) := by
  intro j
  by_cases h:j=k∨j=k+1
  · rcases h with rfl|rfl
    · simp [hz1]
    · simp [hz2]
  · have hp := dual_positive t p q ht k hz1 hz2 hnext hprev j (fun he=>h (Or.inl he)) (fun he=>h (Or.inr he))
    exact ⟨hp.le,by simp [hp.ne',h]⟩
def qCoord (k:ℕ) := Y k/X k
theorem q_even (k:ℕ) : qCoord (2*k)=u (2*k) := by
  unfold qCoord Y u
  rw [even_Y,div_eq_mul_inv,pow_two]
theorem q_odd (k:ℕ) : qCoord (2*k+1)=-u (2*k+1) := by
  unfold qCoord Y u
  rw [odd_Y,div_eq_mul_inv,pow_two]
  ring
theorem q_adj_ne (k:ℕ) : qCoord k≠qCoord (k+1) := by
  have h : k=2*(k/2)∨k=2*(k/2)+1 := by omega
  rcases h with h|h
  · nth_rw 1 [h]
    rw [show k+1=2*(k/2)+1 by omega,q_even,q_odd]
    have h1:=u_pos (2*(k/2))
    have h2:=u_pos (2*(k/2)+1)
    linarith
  · nth_rw 1 [h]
    rw [show k+1=2*(k/2+1) by omega,q_even,q_odd]
    have h1:=u_pos (2*(k/2+1))
    have h2:=u_pos (2*(k/2)+1)
    linarith
theorem dual_exists (t:ℝ) (k:ℕ) :
    ∃ p q:ℝ,resid t p q k=0∧resid t p q (k+1)=0 := by
  let a := cost k^t/X k
  let b := cost (k+1)^t/X (k+1)
  let q := (b-a)/(qCoord (k+1)-qCoord k)
  let p := a-q*qCoord k
  have hn : qCoord (k+1)-qCoord k≠0 := sub_ne_zero.2 (q_adj_ne k).symm
  have hx : X k≠0 := (X_pos _).ne'
  have hy : X (k+1)≠0 := (X_pos _).ne'
  refine ⟨p,q,?_,?_⟩
  · unfold resid L
    dsimp [p,a,qCoord]
    field_simp; ring
  · have hh : q*(qCoord (k+1)-qCoord k)=b-a := by dsimp [q];field_simp
    have hq : p+q*qCoord (k+1)=b := by dsimp [p];linarith
    dsimp [qCoord,b] at hq
    field_simp [hy] at hq
    unfold resid L
    linarith
def det (k:ℕ) : ℝ := A k*B (k+1)-A (k+1)*B k
theorem det_nonzero (k:ℕ) : det k≠0 := by
  induction k with
  | zero => norm_num [det,A,B,f]
  | succ k ih =>
    have h : det (k+1)= -det k := by unfold det;rw [A_succ (k+1),B_succ (k+1),B_succ k,A_succ k];ring
    rw [h];exact neg_ne_zero.2 ih
theorem adjacent_coefficients (n k:ℕ) (hk:k<n) :
    A n=f (n-k-1)*A k+f (n-k)*A (k+1) ∧
      B n=f (n-k-1)*B k+f (n-k)*B (k+1) := by
  have h1 : n=k+(n-k-1)+1 := by omega
  have h2 : n+1=(k+1)+(n-k-1)+1 := by omega
  have h3 : n-k-1+1=n-k := by omega
  constructor
  · change f (n+1)=f (n-k-1)*f (k+1)+f (n-k)*f (k+1+1)
    calc f (n+1)=f ((k+1)+(n-k-1)+1) := congrArg f h2
      _ = _ := by unfold f;rw [Nat.fib_add,Nat.cast_add,Nat.cast_mul,Nat.cast_mul,h3];ring
  · change f n=f (n-k-1)*f k+f (n-k)*f (k+1)
    calc f n=f (k+(n-k-1)+1) := congrArg f h1
      _ = _ := by unfold f;rw [Nat.fib_add,Nat.cast_add,Nat.cast_mul,Nat.cast_mul,h3];ring
def adjacent (n k:ℕ) (j:Fin (n+1)) : ℝ :=
    if j.val=k then f (n-k-1) else if j.val=k+1 then f (n-k) else 0
def feasible (n:ℕ) (z:Fin (n+1)→ℝ) : Prop :=
  (∀ j,0≤z j) ∧ (∑ j,z j*A j.val)=A n ∧ (∑ j,z j*B j.val)=B n
def objective (t:ℝ) (n:ℕ) (z:Fin (n+1)→ℝ) : ℝ := ∑ j,z j*cost j.val^t
theorem adjacent_sum (n k:ℕ) (hk:k<n) (v:ℕ→ℝ) :
    (∑ j:Fin (n+1),adjacent n k j*v j.val)=f (n-k-1)*v k+f (n-k)*v (k+1) := by
  classical
  let i : Fin (n+1) := ⟨k,by omega⟩
  let j : Fin (n+1) := ⟨k+1,by omega⟩
  have h : ∀ a:Fin (n+1),adjacent n k a*v a.val=
      (if a=i then f (n-k-1)*v k else 0)+(if a=j then f (n-k)*v (k+1) else 0) := by
    intro a
    by_cases hi:a.val=k
    · have he:a=i := Fin.ext hi
      subst a
      simp [adjacent,i,j,Fin.ext_iff]
    · by_cases hj:a.val=k+1
      · have he:a=j := Fin.ext hj
        subst a
        simp [adjacent,i,j,Fin.ext_iff]
      · have hneI : a≠i := fun he=>hi (congrArg Fin.val he)
        have hneJ : a≠j := fun he=>hj (congrArg Fin.val he)
        simp [adjacent,hi,hj,hneI,hneJ]
  simp_rw [h,Finset.sum_add_distrib]
  simp
theorem adjacent_feasible (n k:ℕ) (hk:k<n) : feasible n (adjacent n k) := by
  refine ⟨?_,?_,?_⟩
  · intro j
    unfold adjacent f
    split_ifs <;> positivity
  · rw [adjacent_sum n k hk A]
    exact (adjacent_coefficients n k hk).1.symm
  · rw [adjacent_sum n k hk B]
    exact (adjacent_coefficients n k hk).2.symm
theorem two_coordinate_sum (n k:ℕ) (hk:k<n) (z:Fin (n+1)→ℝ)
    (hz:∀ j,j.val≠k→j.val≠k+1→z j=0) (v:ℕ→ℝ) :
    (∑ j,z j*v j.val)=z ⟨k,by omega⟩*v k+z ⟨k+1,by omega⟩*v (k+1) := by
  classical
  let i : Fin (n+1) := ⟨k,by omega⟩
  let j : Fin (n+1) := ⟨k+1,by omega⟩
  have h : ∀ a:Fin (n+1),z a*v a.val=
      (if a=i then z i*v k else 0)+(if a=j then z j*v (k+1) else 0) := by
    intro a
    by_cases hi:a.val=k
    · have he:a=i := Fin.ext hi
      subst a
      simp [i,j,Fin.ext_iff]
    · by_cases hj:a.val=k+1
      · have he:a=j := Fin.ext hj
        subst a
        simp [i,j,Fin.ext_iff]
      · have hneI : a≠i := fun he=>hi (congrArg Fin.val he)
        have hneJ : a≠j := fun he=>hj (congrArg Fin.val he)
        simp [hneI,hneJ,hz a hi hj]
  simp_rw [h,Finset.sum_add_distrib]
  simp [i,j]
theorem adjacent_unique (n k:ℕ) (hk:k<n) (z:Fin (n+1)→ℝ) (hf:feasible n z)
    (hz:∀ j,j.val≠k→j.val≠k+1→z j=0) : z=adjacent n k := by
  let i:Fin (n+1):=⟨k,by omega⟩
  let j:Fin (n+1):=⟨k+1,by omega⟩
  have hA:=hf.2.1
  have hB:=hf.2.2
  rw [two_coordinate_sum n k hk z hz A,(adjacent_coefficients n k hk).1] at hA
  rw [two_coordinate_sum n k hk z hz B,(adjacent_coefficients n k hk).2] at hB
  have hD : (z i-f (n-k-1))*det k=0 := by unfold det;linear_combination B (k+1)*hA-A (k+1)*hB
  have hE : (z j-f (n-k))*det k=0 := by unfold det;linear_combination A k*hB-B k*hA
  have hzi : z i=f (n-k-1) := sub_eq_zero.1 ((mul_eq_zero.1 hD).resolve_right (det_nonzero k))
  have hzj : z j=f (n-k) := sub_eq_zero.1 ((mul_eq_zero.1 hE).resolve_right (det_nonzero k))
  funext a
  by_cases hi:a.val=k
  · have he:a=i := Fin.ext hi
    subst a
    simpa [adjacent,i] using hzi
  · by_cases hj:a.val=k+1
    · have he:a=j := Fin.ext hj
      subst a
      simpa [adjacent,j] using hzj
    · simp [adjacent,hi,hj,hz a hi hj]
theorem weighted_linear (n:ℕ) (z:Fin (n+1)→ℝ) (hf:feasible n z) (p q:ℝ) :
    (∑ j,z j*L p q j.val)=L p q n := by
  calc
    (∑ j,z j*L p q j.val) = (∑ j,( (p+q)*(z j*A j.val)+(p*phi⁻¹-q*phi)*(z j*B j.val))) := by
      apply Finset.sum_congr rfl
      intro j _
      rw [L_linear]; ring
    _ = L p q n := by rw [Finset.sum_add_distrib,←Finset.mul_sum,←Finset.mul_sum,hf.2.1,hf.2.2,L_linear]
theorem objective_decomp (t p q:ℝ) (n:ℕ) (z:Fin (n+1)→ℝ) (hf:feasible n z) :
    objective t n z-L p q n=∑ j,z j*resid t p q j.val := by
  unfold objective resid
  simp_rw [mul_sub]
  rw [Finset.sum_sub_distrib,weighted_linear n z hf p q]
theorem unique_optimum (t:ℝ) (ht:1<t) (n k:ℕ) (hk:k<n)
    (hnext:0<delta t k) (hprev:0<k→delta t (k-1)<0) :
    feasible n (adjacent n k) ∧ ∀ z,feasible n z →
      objective t n (adjacent n k)≤objective t n z ∧
      (objective t n z=objective t n (adjacent n k)↔z=adjacent n k) := by
  obtain ⟨p,q,hz1,hz2⟩ := dual_exists t k
  have hdual := dual_feasible t p q ht k hz1 hz2 hnext hprev
  have hfa := adjacent_feasible n k hk
  have hadd : objective t n (adjacent n k)=L p q n := by
    have h := objective_decomp t p q n _ hfa
    have hsum : (∑ j:Fin (n+1),adjacent n k j*resid t p q j.val)=0 := by
      rw [adjacent_sum n k hk (resid t p q),hz1,hz2]
      ring
    rw [hsum] at h
    linarith
  refine ⟨hfa,?_⟩
  intro z hf
  have h := objective_decomp t p q n z hf
  have hnon : ∀ j:Fin (n+1),0≤z j*resid t p q j.val := fun j=>mul_nonneg (hf.1 j) (hdual j.val).1
  have hsum : 0≤∑ j:Fin (n+1),z j*resid t p q j.val := Finset.sum_nonneg (fun j _=>hnon j)
  refine ⟨by linarith,?_⟩
  constructor
  · intro he
    have hh : (∑ j:Fin (n+1),z j*resid t p q j.val)=0 := by linarith
    have hzeros := (Finset.sum_eq_zero_iff_of_nonneg (fun j _=>hnon j)).1 hh
    apply adjacent_unique n k hk z hf
    intro j hj hj'
    exact (mul_eq_zero.1 (hzeros j (Finset.mem_univ _))).resolve_right
      (fun hh=>((hdual j.val).2.1 hh).elim hj hj')
  · rintro rfl
    rfl
theorem cost_pos (k:ℕ) : 0<cost k := (A_pos k).trans_le (le_max_left _ _)
theorem cost_strictMono : StrictMono cost := by
  apply strictMono_nat_of_lt_succ
  intro k
  have h : k=2*(k/2)∨k=2*(k/2)+1 := by omega
  rcases h with h|h
  · nth_rw 1 [h]
    rw [show k+1=2*(k/2)+1 by omega,cost_even,cost_odd]
    nlinarith [mul_pos (sub_pos.2 phi_gt_one) (A_pos (2*(k/2)))]
  · nth_rw 1 [h]
    rw [show k+1=2*(k/2+1) by omega,cost_even,cost_odd,show 2*(k/2+1)=2*(k/2)+2 by omega,A_two]
    nlinarith [mul_pos (sub_pos.2 phi_bounds.2) (A_pos (2*(k/2))),B_nonneg (2*(k/2))]
theorem delta_one_neg (k:ℕ) : delta 1 k<0 := by
  have h : k=2*(k/2)∨k=2*(k/2)+1 := by omega
  rcases h with h|h
  · rw [h,(delta_pair_forms 1 _).1]
    simp only [Real.rpow_one]
    have hh := (div_lt_iff₀ (A_pos (2*(k/2)))).1 (A_ratio (k/2))
    rw [phi_sq] at hh
    linarith
  · rw [h,(delta_pair_forms 1 _).2.1]
    simp only [Real.rpow_one]
    have hh := (div_lt_iff₀ (A_pos (2*(k/2)))).1 (A_ratio (k/2))
    have hs := mul_lt_mul_of_pos_left hh (sub_pos.2 phi_gt_one)
    have he : (phi-1)*phi^2=phi := by linear_combination phi*phi_sq
    rw [←mul_assoc,he] at hs
    linarith
def normalizedDelta (k:ℕ) (t:ℝ) : ℝ :=
    1-(cost (k+1)/cost (k+2))^t-(cost k/cost (k+2))^t
theorem normalized_eq (k:ℕ) (t:ℝ) : normalizedDelta k t=delta t k/cost (k+2)^t := by
  unfold normalizedDelta delta
  rw [Real.div_rpow (cost_pos _).le (cost_pos _).le,Real.div_rpow (cost_pos _).le (cost_pos _).le]
  have hh := (Real.rpow_pos_of_pos (cost_pos (k+2)) t).ne'
  field_simp
theorem normalized_strictMono (k:ℕ) : StrictMono (normalizedDelta k) := by
  intro s t hst
  have h1 : cost (k+1)/cost (k+2)<1 := (div_lt_one (cost_pos _)).2 (cost_strictMono (by omega))
  have h2 : cost k/cost (k+2)<1 := (div_lt_one (cost_pos _)).2 (cost_strictMono (by omega))
  have h3 := Real.rpow_lt_rpow_of_exponent_gt (div_pos (cost_pos _) (cost_pos _)) h1 hst
  have h4 := Real.rpow_lt_rpow_of_exponent_gt (div_pos (cost_pos _) (cost_pos _)) h2 hst
  unfold normalizedDelta
  linarith
theorem crossing_exists_unique (k:ℕ) : ∃! s:ℝ,delta s k=0 := by
  have h1 : cost (k+1)/cost (k+2)<1 := (div_lt_one (cost_pos _)).2 (cost_strictMono (by omega))
  have h2 : cost k/cost (k+2)<1 := (div_lt_one (cost_pos _)).2 (cost_strictMono (by omega))
  have h3 : 0<cost (k+1)/cost (k+2) := div_pos (cost_pos _) (cost_pos _)
  have h4 : 0<cost k/cost (k+2) := div_pos (cost_pos _) (cost_pos _)
  have hcont : Continuous (normalizedDelta k) :=
    (continuous_const.sub (Real.continuous_const_rpow h3.ne')).sub (Real.continuous_const_rpow h4.ne')
  have hlim : Filter.Tendsto (normalizedDelta k) Filter.atTop (𝓝 1) := by
    unfold normalizedDelta
    simpa using ((tendsto_const_nhds (x:= (1:ℝ))).sub
      (tendsto_rpow_atTop_of_base_lt_one _ (by linarith) h1)).sub
      (tendsto_rpow_atTop_of_base_lt_one _ (by linarith) h2)
  have hpos : ∀ᶠ t:ℝ in Filter.atTop,0<normalizedDelta k t :=
    hlim.eventually (Ioi_mem_nhds (by norm_num : (0:ℝ)<1))
  obtain ⟨T,hT⟩ := Filter.eventually_atTop.1 hpos
  let b := max T 2
  have hb : 1≤b := by dsimp [b]; exact le_trans (by norm_num: (1:ℝ)≤2) (le_max_right _ _)
  have hn : normalizedDelta k 1<0 := by rw [normalized_eq]; exact div_neg_of_neg_of_pos (delta_one_neg _) (Real.rpow_pos_of_pos (cost_pos _) _)
  have hp : 0<normalizedDelta k b := hT _ (le_max_left _ _)
  have hmem : 0∈Set.Icc (normalizedDelta k 1) (normalizedDelta k b) := ⟨hn.le,hp.le⟩
  obtain ⟨s,hs,hzero⟩ := intermediate_value_Icc hb hcont.continuousOn hmem
  have hzero' : delta s k=0 := by rw [normalized_eq] at hzero; exact (div_eq_zero_iff.1 hzero).resolve_right (Real.rpow_pos_of_pos (cost_pos _) _).ne'
  refine ⟨s,hzero',?_⟩
  intro y hy
  apply (normalized_strictMono k).injective
  rw [normalized_eq,normalized_eq,hy,hzero',zero_div,zero_div]
theorem crossing_sign (k:ℕ) (s t:ℝ) (hs:delta s k=0) :
    (1<s) ∧ (t<s↔delta t k<0) ∧ (s<t↔0<delta t k) := by
  have hz : normalizedDelta k s=0 := by rw [normalized_eq,hs,zero_div]
  have h1 : normalizedDelta k 1<0 := by rw [normalized_eq];exact div_neg_of_neg_of_pos (delta_one_neg _) (Real.rpow_pos_of_pos (cost_pos _) _)
  have hmono := normalized_strictMono k
  have ht : 1<s := hmono.lt_iff_lt.1 (by linarith)
  have hp : 0<cost (k+2)^t := Real.rpow_pos_of_pos (cost_pos _) _
  refine ⟨ht,?_,?_⟩
  · rw [←hmono.lt_iff_lt,hz,normalized_eq]
    rw [div_neg_iff]
    exact ⟨fun h=>h.elim (fun hh=>False.elim (not_lt_of_gt hp hh.2)) And.left,fun h=>Or.inr ⟨h,hp⟩⟩
  · rw [←hmono.lt_iff_lt,hz,normalized_eq]
    exact div_pos_iff_of_pos_right hp
theorem crossings_strictAnti (s:ℕ→ℝ) (hs:∀ k,delta (s k) k=0) : StrictAnti s := by
  apply strictAnti_nat_of_succ_lt
  intro k
  have hh := (crossing_sign k (s k) (s k) (hs k)).1
  have hpos : 0<delta (s k) (k+1) := by
    have hp := strict_delta (s k) hh.le (show k<k+1 by omega)
    rwa [hs k] at hp
  exact (crossing_sign (k+1) (s (k+1)) (s k) (hs (k+1))).2.2.2 hpos
theorem adjacent_minimizer_intervals (s:ℕ→ℝ) (hs:∀ k,delta (s k) k=0)
    (n k:ℕ) (hk:k<n) (t:ℝ) (hnext:s k<t) (hprev:0<k→t<s (k-1)) :
    feasible n (adjacent n k) ∧ ∀ z,feasible n z →
      objective t n (adjacent n k)≤objective t n z ∧
      (objective t n z=objective t n (adjacent n k)↔z=adjacent n k) := by
  apply unique_optimum t ((crossing_sign k (s k) t (hs k)).1.trans hnext) n k hk
  · exact (crossing_sign k (s k) t (hs k)).2.2.1 hnext
  · intro hp
    exact (crossing_sign (k-1) (s (k-1)) t (hs (k-1))).2.1.1 (hprev hp)
theorem adjacent_distinct (n k l:ℕ) (hk:k<n) (hl:l<n) (hne:k≠l) :
    adjacent n k≠adjacent n l := by
  wlog hkl:k<l generalizing k l
  · exact fun he=>this l k hl hk hne.symm (by omega) he.symm
  intro he
  let i:Fin (n+1):=⟨k,by omega⟩
  have hh := congrFun he i
  have hp:0<f (n-k-1) := by
    unfold f
    exact_mod_cast (Nat.fib_pos.2 (by omega : 0<n-k-1))
  simp [adjacent,i,show k≠l+1 by omega,hne] at hh
  linarith
theorem finite_LP_conjecture (n:ℕ) :
    ∃ s:ℕ→ℝ,(∀ k,delta (s k) k=0) ∧ StrictAnti s ∧
      (∀ k<n,∀ t:ℝ,s k<t→(0<k→t<s (k-1))→
        feasible n (adjacent n k) ∧ ∀ z,feasible n z →
        objective t n (adjacent n k)≤objective t n z ∧
        (objective t n z=objective t n (adjacent n k)↔z=adjacent n k)) ∧
      (∀ k l, k<n→l<n→k≠l→adjacent n k≠adjacent n l) := by
  classical
  let s : ℕ→ℝ := fun k=>Classical.choose (ExistsUnique.exists (crossing_exists_unique k))
  have hs : ∀ k,delta (s k) k=0 := fun k=>Classical.choose_spec (ExistsUnique.exists (crossing_exists_unique k))
  refine ⟨s,hs,crossings_strictAnti s hs,?_,adjacent_distinct n⟩
  intro k hk t ht hp
  exact adjacent_minimizer_intervals s hs n k hk t ht hp
theorem interval_choices (s:ℕ→ℝ) (hs:StrictAnti s) :
    ∃ t:ℕ→ℝ,∀ k,s k<t k ∧ (0<k→t k<s (k-1)) := by
  refine ⟨fun k=>if k=0 then s 0+1 else (s k+s (k-1))/2,?_⟩
  intro k
  by_cases hk:k=0
  · subst k
    simp
  · have hlt := hs (show k-1<k by omega)
    simp only [if_neg hk]
    constructor
    · linarith
    · intro _
      linarith

end FibonacciDual

#print axioms FibonacciDual.phi_bounds
#print axioms FibonacciDual.phi_sq
#print axioms FibonacciDual.phi_pos
#print axioms FibonacciDual.phi_gt_one
#print axioms FibonacciDual.phi_inv
#print axioms FibonacciDual.curve_perspective
#print axioms FibonacciDual.curve_strict_convex
#print axioms FibonacciDual.phi_identity
#print axioms FibonacciDual.phi_inverse_square
#print axioms FibonacciDual.cap_cubic
#print axioms FibonacciDual.first_delta_gap
#print axioms FibonacciDual.second_delta_gap
#print axioms FibonacciDual.f0
#print axioms FibonacciDual.f1
#print axioms FibonacciDual.f_rec
#print axioms FibonacciDual.A_succ
#print axioms FibonacciDual.B_succ
#print axioms FibonacciDual.A_pos
#print axioms FibonacciDual.B_nonneg
#print axioms FibonacciDual.A_mono_step
#print axioms FibonacciDual.A_two
#print axioms FibonacciDual.A_four
#print axioms FibonacciDual.positive_coordinate
#print axioms FibonacciDual.alternating_coordinate
#print axioms FibonacciDual.even_coordinate
#print axioms FibonacciDual.odd_coordinate
#print axioms FibonacciDual.cost_even
#print axioms FibonacciDual.cost_odd
#print axioms FibonacciDual.A_ratio
#print axioms FibonacciDual.delta_pair_forms
#print axioms FibonacciDual.strict_delta_even
#print axioms FibonacciDual.strict_delta_odd
#print axioms FibonacciDual.strict_delta
#print axioms FibonacciDual.X_pos
#print axioms FibonacciDual.u_pos
#print axioms FibonacciDual.scale_pos
#print axioms FibonacciDual.u_strictAnti
#print axioms FibonacciDual.even_Y
#print axioms FibonacciDual.odd_Y
#print axioms FibonacciDual.even_A
#print axioms FibonacciDual.odd_cost_formula
#print axioms FibonacciDual.normal_power
#print axioms FibonacciDual.norm_cost_even
#print axioms FibonacciDual.norm_cost_odd
#print axioms FibonacciDual.affine_residual_convex
#print axioms FibonacciDual.convex_extrapolation_right
#print axioms FibonacciDual.convex_extrapolation_left
#print axioms FibonacciDual.X_linear
#print axioms FibonacciDual.L_linear
#print axioms FibonacciDual.L_rec
#print axioms FibonacciDual.resid_rec
#print axioms FibonacciDual.norm_L_even
#print axioms FibonacciDual.norm_L_odd
#print axioms FibonacciDual.norm_resid_even
#print axioms FibonacciDual.norm_resid_odd
#print axioms FibonacciDual.gEven_convex
#print axioms FibonacciDual.gOdd_convex
#print axioms FibonacciDual.same_parity_propagation
#print axioms FibonacciDual.dual_positive
#print axioms FibonacciDual.dual_feasible
#print axioms FibonacciDual.q_even
#print axioms FibonacciDual.q_odd
#print axioms FibonacciDual.q_adj_ne
#print axioms FibonacciDual.dual_exists
#print axioms FibonacciDual.det_nonzero
#print axioms FibonacciDual.adjacent_coefficients
#print axioms FibonacciDual.adjacent_sum
#print axioms FibonacciDual.adjacent_feasible
#print axioms FibonacciDual.two_coordinate_sum
#print axioms FibonacciDual.adjacent_unique
#print axioms FibonacciDual.weighted_linear
#print axioms FibonacciDual.objective_decomp
#print axioms FibonacciDual.unique_optimum
#print axioms FibonacciDual.cost_pos
#print axioms FibonacciDual.cost_strictMono
#print axioms FibonacciDual.delta_one_neg
#print axioms FibonacciDual.normalized_eq
#print axioms FibonacciDual.normalized_strictMono
#print axioms FibonacciDual.crossing_exists_unique
#print axioms FibonacciDual.crossing_sign
#print axioms FibonacciDual.crossings_strictAnti
#print axioms FibonacciDual.adjacent_minimizer_intervals
#print axioms FibonacciDual.adjacent_distinct
#print axioms FibonacciDual.finite_LP_conjecture
#print axioms FibonacciDual.interval_choices
