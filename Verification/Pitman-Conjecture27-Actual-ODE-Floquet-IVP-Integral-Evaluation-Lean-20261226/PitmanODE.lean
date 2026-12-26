import PitmanFloquet
open Set MeasureTheory intervalIntegral
open scoped Interval
namespace PitmanFloquet

structure ODEPair where
  f : ℝ→ℝ
  g : ℝ→ℝ
  df : ℝ→ℝ
  dg : ℝ→ℝ
  V : ℝ→ℝ
  k : ℝ
  kpos : 0<k
  fpos : ∀ x,0<f x
  gpos : ∀ x,0<g x
  hf : ∀ x,HasDerivAt f (df x) x
  hg : ∀ x,HasDerivAt g (dg x) x
  hdf : ∀ x,HasDerivAt df (2*V x*f x) x
  hdg : ∀ x,HasDerivAt dg (2*V x*g x) x
  fshift : ∀ x,f (x+1)=Real.exp k*f x
  gshift : ∀ x,g (x+1)=Real.exp (-k)*g x
  wpos : 0<df 0*g 0-dg 0*f 0

namespace ODEPair
noncomputable def wr (P : ODEPair) : ℝ→ℝ := fun x=>P.df x*P.g x-P.dg x*P.f x
noncomputable def W (P : ODEPair) := P.wr 0
theorem Wpos (P : ODEPair) : 0<P.W := P.wpos
theorem wr_deriv_zero (P : ODEPair) (x : ℝ) : HasDerivAt P.wr 0 x := by
  unfold wr
  convert ((P.hdf x).mul (P.hg x)).sub ((P.hdg x).mul (P.hf x)) using 1 <;> ring
theorem wr_constant (P : ODEPair) (x : ℝ) : P.wr x=P.W := by
  unfold W
  exact is_const_of_deriv_eq_zero (fun y=>(P.wr_deriv_zero y).differentiableAt)
    (fun y=>(P.wr_deriv_zero y).deriv) x 0
noncomputable def pair (P : ODEPair) : Pair where
  f := P.f
  g := P.g
  df := P.df
  dg := P.dg
  W := P.W
  k := P.k
  Wpos := P.Wpos
  kpos := P.kpos
  fpos := P.fpos
  gpos := P.gpos
  hf := P.hf
  hg := P.hg
  wr := P.wr_constant
  f1 := by simpa using P.fshift 0
  g1 := by simpa using P.gshift 0

noncomputable def b (P : ODEPair) (a x : ℝ) := (P.f x*P.g a-P.g x*P.f a)/P.W
noncomputable def db (P : ODEPair) (a x : ℝ) := (P.df x*P.g a-P.dg x*P.f a)/P.W

theorem b_zero (P : ODEPair) (a : ℝ) : P.b a a=0 := by unfold b; ring
theorem db_one (P : ODEPair) (a : ℝ) : P.db a a=1 := by
  unfold db
  change P.wr a/P.W=1
  rw [P.wr_constant,div_self P.Wpos.ne']
theorem b_hasDerivAt (P : ODEPair) (a x : ℝ) : HasDerivAt (P.b a) (P.db a x) x := by
  unfold b db
  exact (((P.hf x).mul_const (P.g a)).sub ((P.hg x).mul_const (P.f a))).div_const P.W
theorem db_hasDerivAt (P : ODEPair) (a x : ℝ) :
    HasDerivAt (P.db a) (2*P.V x*P.b a x) x := by
  unfold b db
  convert (((P.hdf x).mul_const (P.g a)).sub ((P.hdg x).mul_const (P.f a))).div_const P.W using 1 <;> ring
noncomputable def dbLeft (P : ODEPair) (x z : ℝ) := (P.f z*P.dg x-P.g z*P.df x)/P.W
theorem b_left_hasDerivAt (P : ODEPair) (x z : ℝ) :
    HasDerivAt (fun y=>P.b y z) (P.dbLeft x z) x := by
  unfold b dbLeft
  exact (((P.hg x).const_mul (P.f z)).sub ((P.hf x).const_mul (P.g z))).div_const P.W
theorem b_left_deriv_neg_one (P : ODEPair) (x : ℝ) : P.dbLeft x x= -1 := by
  have hw := P.wr_constant x
  unfold wr at hw
  unfold dbLeft
  apply (div_eq_iff P.Wpos.ne').2
  nlinarith
theorem dbLeft_hasDerivAt (P : ODEPair) (x z : ℝ) :
    HasDerivAt (fun y=>P.dbLeft y z) (2*P.V x*P.b x z) x := by
  unfold b dbLeft
  convert (((P.hdg x).const_mul (P.f z)).sub ((P.hdf x).const_mul (P.g z))).div_const P.W using 1 <;> ring

theorem B_eq (P : ODEPair) (x : ℝ) : P.b x (x+1)=P.pair.B x := by
  unfold b Pair.B pair
  rw [P.fshift,P.gshift,Real.sinh_eq]
  ring
theorem b01_pos (P : ODEPair) : 0<P.b 0 1 := by
  simpa only [zero_add] using (show 0<P.b 0 (0+1) from (P.B_eq 0).symm ▸ P.pair.Bpos 0)
theorem u_eq (P : ODEPair) (x : ℝ) :
    (P.b 0 x+P.b x 1)/P.b 0 1=P.pair.U x := by
  have hw := P.Wpos.ne'
  have hk := P.kpos
  have he : 0<Real.exp P.k := Real.exp_pos _
  have he1 : 1<Real.exp P.k := Real.one_lt_exp_iff.mpr hk
  have hp : (1+Real.exp P.k)≠0 := by positivity
  have he2 : Real.exp P.k-(Real.exp P.k)⁻¹≠0 := by
    have hh : (Real.exp P.k)⁻¹<1 := inv_lt_one_of_one_lt₀ he1
    linarith
  have hf1 : P.f 1=Real.exp P.k*P.f 0 := by simpa using P.fshift 0
  have hg1 : P.g 1=Real.exp (-P.k)*P.g 0 := by simpa using P.gshift 0
  unfold b Pair.U pair
  rw [hf1,hg1,Real.exp_neg]
  have hE2 : -1+Real.exp P.k^2≠0 := by nlinarith
  field_simp [hw,he.ne',hp,he2,(P.fpos 0).ne',(P.gpos 0).ne',hE2]
  <;> ring_nf
  <;> field_simp [hE2]
  <;> ring
theorem b_neg1_zero (P : ODEPair) : P.b (-1) 0=P.b 0 1 := by
  have hf : P.f 0=Real.exp P.k*P.f (-1) := by simpa using P.fshift (-1)
  have hg : P.g 0=Real.exp (-P.k)*P.g (-1) := by simpa using P.gshift (-1)
  have hf1 : P.f 1=Real.exp P.k*P.f 0 := by simpa using P.fshift 0
  have hg1 : P.g 1=Real.exp (-P.k)*P.g 0 := by simpa using P.gshift 0
  unfold b
  rw [hf1,hg1]
  -- substitute zero endpoint values only on left by using equations for negative endpoint
  have hf' : P.f (-1)=P.f 0/Real.exp P.k := (eq_div_iff (Real.exp_pos _).ne').mpr (by linarith [hf])
  have hg' : P.g (-1)=P.g 0/Real.exp (-P.k) := (eq_div_iff (Real.exp_pos _).ne').mpr (by linarith [hg])
  rw [hf',hg',Real.exp_neg]
  field_simp [(Real.exp_pos P.k).ne']
  <;> ring
theorem b_neg1_one (P : ODEPair) : P.b (-1) 1=2*Real.cosh P.k*P.b 0 1 := by
  have hf : P.f 0=Real.exp P.k*P.f (-1) := by simpa using P.fshift (-1)
  have hg : P.g 0=Real.exp (-P.k)*P.g (-1) := by simpa using P.gshift (-1)
  have hf1 : P.f 1=Real.exp P.k*P.f 0 := by simpa using P.fshift 0
  have hg1 : P.g 1=Real.exp (-P.k)*P.g 0 := by simpa using P.gshift 0
  have hf' : P.f (-1)=P.f 0/Real.exp P.k := (eq_div_iff (Real.exp_pos _).ne').mpr (by linarith [hf])
  have hg' : P.g (-1)=P.g 0/Real.exp (-P.k) := (eq_div_iff (Real.exp_pos _).ne').mpr (by linarith [hg])
  unfold b
  rw [hf1,hg1,hf',hg',Real.cosh_eq,Real.exp_neg]
  field_simp [(Real.exp_pos P.k).ne',P.Wpos.ne']
  <;> ring
theorem beta_eq (P : ODEPair) :
    (P.b (-1) 0+P.b 0 1)/P.b (-1) 1=P.pair.beta := by
  rw [P.b_neg1_zero,P.b_neg1_one,Pair.beta]
  change _=1/Real.cosh P.k
  field_simp [(Real.cosh_pos P.k).ne',P.b01_pos.ne']
  <;> ring

noncomputable def sourceF (P : ODEPair) : ℝ :=
  (1/P.b 0 1)*(∫ x in (0:ℝ)..1, (P.b 0 x+P.b x 1)^2/(P.b x (x+1))^2)
noncomputable def sourceG (P : ODEPair) : ℝ :=
  ∫ x in (0:ℝ)..1, 1/P.b x (x+1)
noncomputable def sourceBeta (P : ODEPair) : ℝ := (P.b (-1) 0+P.b 0 1)/P.b (-1) 1
theorem sourceG_eq (P : ODEPair) : P.sourceG=P.pair.G := by
  unfold sourceG Pair.G
  simp_rw [P.B_eq]
theorem sourceF_eq (P : ODEPair) : P.sourceF=P.pair.F := by
  have he (x : ℝ) : P.b 0 x+P.b x 1=P.pair.U x*P.b 0 1 := (div_eq_iff P.b01_pos.ne').mp (P.u_eq x)
  have hB : P.b 0 1=P.pair.B 0 := by simpa only [zero_add] using P.B_eq 0
  unfold sourceF Pair.F
  simp_rw [he,P.B_eq,mul_pow]
  have hfun : (fun x=>P.pair.U x^2*P.b 0 1^2/P.pair.B x^2) =
      (fun x=>P.b 0 1^2*(P.pair.U x^2/P.pair.B x^2)) := by funext x; ring
  rw [hfun,intervalIntegral.integral_const_mul,←hB]
  field_simp [P.b01_pos.ne']
theorem sourceF_eval (P : ODEPair) :
    P.sourceF=P.sourceBeta/(1+P.sourceBeta)*(1+P.sourceBeta/Real.sqrt (1-P.sourceBeta^2)*Real.artanh (Real.sqrt (1-P.sourceBeta^2))) := by
  rw [sourceF_eq,sourceBeta,beta_eq,Pair.F_beta_eval]
theorem sourceG_eval (P : ODEPair) :
    P.sourceG=P.sourceBeta/Real.sqrt (1-P.sourceBeta^2)*Real.artanh (Real.sqrt (1-P.sourceBeta^2)) := by
  rw [sourceG_eq,sourceBeta,beta_eq,Pair.G_beta_eval]
#print axioms wr_constant
#print axioms b_zero
#print axioms db_one
#print axioms b_hasDerivAt
#print axioms db_hasDerivAt
#print axioms b_left_hasDerivAt
#print axioms b_left_deriv_neg_one
#print axioms dbLeft_hasDerivAt
#print axioms B_eq
#print axioms u_eq
#print axioms beta_eq
#print axioms sourceF_eval
#print axioms sourceG_eval
end ODEPair
end PitmanFloquet
