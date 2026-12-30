import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic
open scoped BigOperators
noncomputable section
namespace TreeSeven
universe u v
variable {X:Type u}

/-- A nonnegative symmetric pseudometric with the four-point tree condition.
    Every set of labeled points of a real tree has these properties. -/
structure TreePseudo (d:X→X→ℝ) : Prop where
  nonneg : ∀ a b,0≤d a b
  diag : ∀ a,d a a=0
  symm : ∀ a b,d a b=d b a
  triangle : ∀ a b c,d a c≤d a b+d b c
  four : ∀ a b c e,d a b+d c e≤max (d a c+d b e) (d a e+d b c)

def Mid (d:X→X→ℝ) (a b m:X) : Prop :=
  d a m=d a b/2 ∧ d b m=d a b/2

def Fraction (d:X→X→ℝ) (a b o:X) (q:ℝ) : Prop :=
  d a o=q*d a b ∧ d b o=(1-q)*d a b

theorem mid_comm {d:X→X→ℝ} (hd:TreePseudo d) {a b m:X}
    (hm:Mid d a b m) : Mid d b a m := by
  exact ⟨by rw [hd.symm b a,hm.2],by rw [hd.symm b a,hm.1]⟩

/-- Four-point and triangle identities alone determine distance to a midpoint. -/
theorem midpoint_distance {d:X→X→ℝ} (hd:TreePseudo d) {a b m:X}
    (hm:Mid d a b m) (x:X) : d x m=max (d x a) (d x b)-d a b/2 := by
  have ha:=hd.triangle x m a
  have hb:=hd.triangle x m b
  rw [hd.symm m a,hm.1] at ha
  rw [hd.symm m b,hm.2] at hb
  have hf:=hd.four x m a b
  rw [hd.symm m b,hd.symm m a,hm.1,hm.2] at hf
  rcases le_total (d x a) (d x b) with h|h
  · rw [max_eq_right h]
    rw [max_eq_right (by linarith: d x a+d a b/2≤d x b+d a b/2)] at hf
    linarith
  · rw [max_eq_left h]
    rw [max_eq_left (by linarith: d x b+d a b/2≤d x a+d a b/2)] at hf
    linarith

/-- The exact coordinate-level sum-of-squares identity, with the three
    sides arranged in nonincreasing order. No noncollapse assumption. -/
theorem sorted_coordinate_identity {d:X→X→ℝ} (hd:TreePseudo d)
    (a b c ma mb mc o:X) (q:ℝ) (hq:2/3<q) (hq':q<1)
    (hab:d a c≤d a b) (hac:d b c≤d a c)
    (hma:Mid d b c ma) (hmb:Mid d a c mb) (hmc:Mid d a b mc)
    (hfa:Fraction d a ma o q) (hfb:Fraction d b mb o q)
    (hfc:Fraction d c mc o q) :
    let r:=(3*q-2)/(2-q)
    (4+8*r+12*r^2)*(d a ma^2+d b mb^2+d c mc^2)=
      (3+2*r+r^2)*(d a b^2+d a c^2+d b c^2) := by
  dsimp only
  let x:=d a b
  let y:=d a c
  let z:=d b c
  let A:=d a ma
  let B:=d b mb
  let C:=d c mc
  have ha:A=x-z/2:=by
    rw [show A=d a ma by rfl,midpoint_distance hd hma a,max_eq_left hab]
  have hb:B=x-y/2:=by
    rw [show B=d b mb by rfl,midpoint_distance hd hmb b,hd.symm b a]
    rw [max_eq_left (hac.trans hab)]
  have hc:C=y-x/2:=by
    rw [show C=d c mc by rfl,midpoint_distance hd hmc c,hd.symm c a,hd.symm c b,max_eq_left hac]
  have hAB:B≤A:=by linarith only [ha,hb,hac]
  have hBC:C≤B:=by linarith only [hb,hc,hab]
  have hq0:0≤q:=by linarith
  have h1:(1-q)*A=q*B-z/2:=by
    have hh:=midpoint_distance hd hma o
    rw [hd.symm o ma,hfa.2,hd.symm o b,hd.symm o c,hfb.1,hfc.1,
      max_eq_left (mul_le_mul_of_nonneg_left hBC hq0)] at hh
    exact hh
  have h2:(1-q)*B=q*A-y/2:=by
    have hh:=midpoint_distance hd hmb o
    rw [hd.symm o mb,hfb.2,hd.symm o a,hd.symm o c,hfa.1,hfc.1,
      max_eq_left (mul_le_mul_of_nonneg_left (hBC.trans hAB) hq0)] at hh
    exact hh
  have h3:(1-q)*C=q*A-x/2:=by
    have hh:=midpoint_distance hd hmc o
    rw [hd.symm o mc,hfc.2,hd.symm o a,hd.symm o b,hfa.1,hfb.1,
      max_eq_left (mul_le_mul_of_nonneg_left hAB hq0)] at hh
    exact hh
  have hxy:x=y:=by
    have hh:(2-3*q)*(x-y)=0:=by
      nlinarith only [h2,h3,congrArg (fun t:ℝ=>(1-q)*t) hb,congrArg (fun t:ℝ=>(1-q)*t) hc]
    have hn:2-3*q≠0:=by linarith
    have hz:= (mul_eq_zero.mp hh).resolve_left hn
    linarith
  have hBx:B=x/2:=by linarith only [hb,hxy]
  have hCx:C=x/2:=by linarith only [hc,hxy]
  let r:=(3*q-2)/(2-q)
  have hr:(2-q)*r=3*q-2:=by
    dsimp [r]
    field_simp [show (2-q)≠0 by linarith]
  have hxA:(2-q)*x=2*q*A:=by
    nlinarith only [h1,congrArg (fun t:ℝ=>q*t) hBx,ha]
  have hx:(1+r)*A=x:=by
    have hh: (2-q)*((1+r)*A-x)=0:=by
      nlinarith only [hxA,congrArg (fun t:ℝ=>t*A) hr]
    have hn:2-q≠0:=by linarith
    have hz:=(mul_eq_zero.mp hh).resolve_left hn
    linarith
  have hz:z=2*r*A:=by nlinarith only [hx,ha]
  change (4+8*r+12*r^2)*(A^2+B^2+C^2)=
      (3+2*r+r^2)*(x^2+y^2+z^2)
  rw [hBx,hCx,←hxy,hz,←hx]
  ring

/-- Coordinate identity for arbitrary labeling, including repeated points. -/
theorem coordinate_identity {d:X→X→ℝ} (hd:TreePseudo d)
    (a b c ma mb mc o:X) (q:ℝ) (hq:2/3<q) (hq':q<1)
    (hma:Mid d b c ma) (hmb:Mid d a c mb) (hmc:Mid d a b mc)
    (hfa:Fraction d a ma o q) (hfb:Fraction d b mb o q)
    (hfc:Fraction d c mc o q) :
    let r:=(3*q-2)/(2-q)
    (4+8*r+12*r^2)*(d a ma^2+d b mb^2+d c mc^2)=
      (3+2*r+r^2)*(d a b^2+d a c^2+d b c^2) := by
  rcases le_total (d a c) (d a b) with hyx|hxy
  · rcases le_total (d b c) (d a c) with hzy|hyz
    · exact sorted_coordinate_identity hd a b c ma mb mc o q hq hq' hyx hzy hma hmb hmc hfa hfb hfc
    · rcases le_total (d b c) (d a b) with hzx|hxz
      · have hh:=sorted_coordinate_identity hd b a c mb ma mc o q hq hq'
          (by simpa only [hd.symm b a] using hzx) hyz hmb hma (mid_comm hd hmc) hfb hfa hfc
        simpa only [hd.symm b a,add_comm,add_left_comm,add_assoc] using hh
      · have hh:=sorted_coordinate_identity hd b c a mb mc ma o q hq hq'
          (by simpa only [hd.symm b a] using hxz)
          (by simpa only [hd.symm c a,hd.symm b a] using hyx)
          (mid_comm hd hmb) (mid_comm hd hmc) hma hfb hfc hfa
        simpa only [hd.symm b a,hd.symm c a,add_comm,add_left_comm,add_assoc] using hh
  · rcases le_total (d b c) (d a b) with hzx|hxz
    · have hh:=sorted_coordinate_identity hd a c b ma mc mb o q hq hq' hxy
        (by simpa only [hd.symm c b] using hzx) (mid_comm hd hma) hmc hmb hfa hfc hfb
      simpa only [hd.symm c b,add_comm,add_left_comm,add_assoc] using hh
    · rcases le_total (d b c) (d a c) with hzy|hyz
      · have hh:=sorted_coordinate_identity hd c a b mc ma mb o q hq hq'
          (by simpa only [hd.symm c b,hd.symm c a] using hzy)
          (by simpa only [hd.symm c b] using hxz)
          hmc (mid_comm hd hma) (mid_comm hd hmb) hfc hfa hfb
        simpa only [hd.symm c b,hd.symm c a,add_comm,add_left_comm,add_assoc] using hh
      · have hh:=sorted_coordinate_identity hd c b a mc mb ma o q hq hq'
          (by simpa only [hd.symm c a,hd.symm c b] using hyz)
          (by simpa only [hd.symm b a,hd.symm c a] using hxy)
          (mid_comm hd hmc) (mid_comm hd hmb) (mid_comm hd hma) hfc hfb hfa
        simpa only [hd.symm b a,hd.symm c a,hd.symm c b,add_comm,add_left_comm,add_assoc] using hh

section Moments
variable {I:Type v} [Fintype I]
def moment (w:I→ℝ) (d:I→X→X→ℝ) (a b:X) : ℝ :=
  ∑ i,w i*d i a b^2

theorem scalar_split_nonneg {a b c t:ℝ} (ha:0≤a) (hb:0≤b) (hc:0≤c)
    (ht:0≤t) (ht':t≤1) (h:c≤a+b) :
    0≤(1-t)*a^2+t*b^2-t*(1-t)*c^2 := by
  have hn:0≤(a+b)^2-c^2:=by nlinarith
  have hp:=mul_nonneg (mul_nonneg ht (sub_nonneg.mpr ht')) hn
  have hsq:=sq_nonneg ((1-t)*a-t*b)
  nlinarith only [hp,hsq]

theorem scalar_split_eq {a b c t:ℝ} (ha:0≤a) (hb:0≤b) (hc:0≤c)
    (ht:0<t) (ht':t<1) (h:c≤a+b)
    (he:(1-t)*a^2+t*b^2-t*(1-t)*c^2=0) :
    a=t*c ∧ b=(1-t)*c := by
  have hn:0≤(a+b)^2-c^2:=by nlinarith
  have hp:0<t*(1-t):=mul_pos ht (sub_pos.mpr ht')
  have hp':=mul_nonneg hp.le hn
  have hsq:=sq_nonneg ((1-t)*a-t*b)
  have hsum:((1-t)*a-t*b)^2+t*(1-t)*((a+b)^2-c^2)=0:=by nlinarith only [he]
  have hsq0:((1-t)*a-t*b)^2=0:=by linarith
  have hz:t*(1-t)*((a+b)^2-c^2)=0:=by linarith
  have hc0: (a+b)^2-c^2=0:=(mul_eq_zero.mp hz).resolve_left hp.ne'
  have hsum':a+b=c:=by nlinarith
  have hs:(1-t)*a-t*b=0:=by nlinarith
  constructor <;> nlinarith only [hs,congrArg (fun x:ℝ=>t*x) hsum',hsum']

/-- Equality of three `ℓ₂` moment distances forces every positive-weight
    coordinate to realize the same affine fraction, using only the triangle
    inequality, with no appeal to an unformalized equality case of Minkowski. -/
theorem moment_fraction (w:I→ℝ) (d:I→X→X→ℝ) (hw:∀i,0≤w i)
    (hd:∀i,TreePseudo (d i)) (a b o:X) (t s:ℝ)
    (ht:0<t) (ht':t<1)
    (h1:moment w d a o=(t*s)^2) (h2:moment w d b o=((1-t)*s)^2)
    (h3:moment w d a b=s^2) (i:I) (hi:0<w i) :
    Fraction (d i) a b o t := by
  classical
  let P:I→ℝ:=fun j=>w j*((1-t)*d j a o^2+t*d j b o^2-t*(1-t)*d j a b^2)
  have hnon:∀j∈(Finset.univ:Finset I),0≤P j:=by
    intro j _
    have hh: d j a b≤d j a o+d j b o:=by
      simpa only [(hd j).symm o b] using (hd j).triangle a o b
    exact mul_nonneg (hw j) (scalar_split_nonneg ((hd j).nonneg _ _) ((hd j).nonneg _ _) ((hd j).nonneg _ _) ht.le ht'.le hh)
  have hsum:∑j,P j=0:=by
    change ∑j,w j*((1-t)*d j a o^2+t*d j b o^2-t*(1-t)*d j a b^2)=0
    have he:∑j,w j*((1-t)*d j a o^2+t*d j b o^2-t*(1-t)*d j a b^2)=
      (1-t)*moment w d a o+t*moment w d b o-t*(1-t)*moment w d a b:=by
      unfold moment
      rw [Finset.mul_sum,Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib,←Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro j _
      ring
    rw [he,h1,h2,h3]
    ring
  have hz:= (Finset.sum_eq_zero_iff_of_nonneg hnon).1 hsum i (Finset.mem_univ i)
  have he: (1-t)*d i a o^2+t*d i b o^2-t*(1-t)*d i a b^2=0:=
    (mul_eq_zero.mp hz).resolve_left hi.ne'
  exact scalar_split_eq ((hd i).nonneg _ _) ((hd i).nonneg _ _) ((hd i).nonneg _ _)
    ht ht' (by simpa only [(hd i).symm o b] using (hd i).triangle a o b) he

theorem moment_midpoint (w:I→ℝ) (d:I→X→X→ℝ) (hw:∀i,0≤w i)
    (hd:∀i,TreePseudo (d i)) (a b m:X) (s:ℝ)
    (h1:moment w d a m=(s/2)^2) (h2:moment w d b m=(s/2)^2)
    (h3:moment w d a b=s^2) (i:I) (hi:0<w i) :
    Mid (d i) a b m := by
  have hh:=moment_fraction w d hw hd a b m (1/2) s (by norm_num) (by norm_num)
    (by rw [h1]; ring) (by rw [h2]; ring) h3 i hi
  exact ⟨by rw [hh.1]; ring,by rw [hh.2]; ring⟩

/-- Literal squared distances for the seven labeled equilateral-triangle
    vertices, opposite side midpoints, and common median intersection. -/
structure SevenMoments (w:I→ℝ) (d:I→X→X→ℝ) (a b c ma mb mc o:X) (s h q:ℝ) : Prop where
  ab : moment w d a b=s^2
  ac : moment w d a c=s^2
  bc : moment w d b c=s^2
  bma : moment w d b ma=(s/2)^2
  cma : moment w d c ma=(s/2)^2
  amb : moment w d a mb=(s/2)^2
  cmb : moment w d c mb=(s/2)^2
  amc : moment w d a mc=(s/2)^2
  bmc : moment w d b mc=(s/2)^2
  ama : moment w d a ma=h^2
  bmb : moment w d b mb=h^2
  cmc : moment w d c mc=h^2
  ao : moment w d a o=(q*h)^2
  bo : moment w d b o=(q*h)^2
  co : moment w d c o=(q*h)^2
  mao : moment w d ma o=((1-q)*h)^2
  mbo : moment w d mb o=((1-q)*h)^2
  mco : moment w d mc o=((1-q)*h)^2

theorem seven_moment_identity (w:I→ℝ) (d:I→X→X→ℝ) (hw:∀i,0≤w i)
    (hd:∀i,TreePseudo (d i)) (a b c ma mb mc o:X) (s h q:ℝ)
    (hq:2/3<q) (hq':q<1) (hm:SevenMoments w d a b c ma mb mc o s h q) :
    let r:=(3*q-2)/(2-q)
    (4+8*r+12*r^2)*h^2=(3+2*r+r^2)*s^2 := by
  dsimp only
  let r:=(3*q-2)/(2-q)
  let M:=4+8*r+12*r^2
  let N:=3+2*r+r^2
  have hi (i:I):w i*(M*(d i a ma^2+d i b mb^2+d i c mc^2))=
      w i*(N*(d i a b^2+d i a c^2+d i b c^2)):=by
    by_cases hz:w i=0
    · simp [hz]
    have hp:0<w i:=lt_of_le_of_ne (hw i) (Ne.symm hz)
    have hq0:0<q:=by linarith
    have hh:=coordinate_identity (hd i) a b c ma mb mc o q hq hq'
      (moment_midpoint w d hw hd b c ma s hm.bma hm.cma hm.bc i hp)
      (moment_midpoint w d hw hd a c mb s hm.amb hm.cmb hm.ac i hp)
      (moment_midpoint w d hw hd a b mc s hm.amc hm.bmc hm.ab i hp)
      (moment_fraction w d hw hd a ma o q h hq0 hq' hm.ao hm.mao hm.ama i hp)
      (moment_fraction w d hw hd b mb o q h hq0 hq' hm.bo hm.mbo hm.bmb i hp)
      (moment_fraction w d hw hd c mc o q h hq0 hq' hm.co hm.mco hm.cmc i hp)
    exact congrArg (fun x:ℝ=>w i*x) hh
  have hs:M*(moment w d a ma+moment w d b mb+moment w d c mc)=
      N*(moment w d a b+moment w d a c+moment w d b c):=by
    unfold moment
    rw [←Finset.sum_add_distrib,←Finset.sum_add_distrib,
      ←Finset.sum_add_distrib,←Finset.sum_add_distrib,Finset.mul_sum,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    calc
      _=w i*(M*(d i a ma^2+d i b mb^2+d i c mc^2)):=by ring
      _=_:=hi i
      _=_:=by ring
  rw [hm.ama,hm.bmb,hm.cmc,hm.ab,hm.ac,hm.bc] at hs
  change M*h^2=N*s^2
  linarith only [hs]

theorem concrete_parameter_bounds (h R:ℝ)
    (hhlo:1072/1000<h) (hhhi:h<1074/1000)
    (hRlo:745/1000<R) (hRhi:R<746/1000) :
    let q:=R/h
    let r:=(3*q-2)/(2-q)
    2/3<q ∧ q<1 ∧ 3/50<r ∧ r<17/250 := by
  dsimp only
  have hp:0<h:=by linarith
  have hqlo:745/1074<R/h:=by
    apply (lt_div_iff₀ hp).2
    nlinarith only [hhhi,hRlo]
  have hqhi:R/h<373/536:=by
    apply (div_lt_iff₀ hp).2
    nlinarith only [hhlo,hRhi]
  have hq:2/3<R/h:=by linarith only [hqlo]
  have hq':R/h<1:=by linarith only [hqhi]
  have hd:0<2-R/h:=by linarith
  refine ⟨hq,hq',?_,?_⟩
  · apply (lt_div_iff₀ hd).2
    linarith only [hqlo]
  · apply (div_lt_iff₀ hd).2
    linarith only [hqhi]

theorem concrete_ratio_contradiction (s h r:ℝ)
    (hs:1316/1000<s) (hhlo:1072/1000<h) (hhhi:h<1074/1000)
    (hrlo:3/50<r) (hrhi:r<17/250) :
    (4+8*r+12*r^2)*h^2 < (3+2*r+r^2)*s^2 := by
  let n₀:ℝ:=3+2*(3/50)+(3/50)^2
  let d₀:ℝ:=4+8*(17/250)+12*(17/250)^2
  have hn:n₀<3+2*r+r^2:=by
    dsimp [n₀]
    nlinarith only [hrlo,sq_nonneg (r-3/50)]
  have hd:4+8*r+12*r^2<d₀:=by
    dsimp [d₀]
    have hp:0<(17/250-r)*(17/250+r):=mul_pos (by linarith) (by linarith)
    nlinarith only [hrhi,hp]
  have hh:h^2<(1074/1000:ℝ)^2:=by
    have hp:0<(1074/1000-h)*(1074/1000+h):=mul_pos (by linarith) (by linarith)
    nlinarith only [hp]
  have hss:(1316/1000:ℝ)^2<s^2:=by
    have hp:0<(s-1316/1000)*(s+1316/1000):=mul_pos (by linarith) (by linarith)
    nlinarith only [hp]
  have hc:d₀*(1074/1000:ℝ)^2<n₀*(1316/1000:ℝ)^2:=by norm_num [d₀,n₀]
  calc
    _ ≤ d₀*h^2:=mul_le_mul_of_nonneg_right hd.le (sq_nonneg h)
    _ ≤ d₀*(1074/1000)^2:=mul_le_mul_of_nonneg_left hh.le (by norm_num [d₀])
    _ < n₀*(1316/1000)^2:=hc
    _ ≤ n₀*s^2:=mul_le_mul_of_nonneg_left hss.le (by norm_num [n₀])
    _ ≤ _:=mul_le_mul_of_nonneg_right hn.le (sq_nonneg s)

/-- The source's explicit seven-point obstruction, for arbitrary finite
    positive sums of squared tree pseudometrics. The rational bounds on
    hyperbolic lengths are separate analytic data. -/
theorem seven_point_no_tree_product (w:I→ℝ) (d:I→X→X→ℝ) (hw:∀i,0≤w i)
    (hd:∀i,TreePseudo (d i)) (a b c ma mb mc o:X) (s h R:ℝ)
    (hs:1316/1000<s) (hhlo:1072/1000<h) (hhhi:h<1074/1000)
    (hRlo:745/1000<R) (hRhi:R<746/1000) :
    ¬ SevenMoments w d a b c ma mb mc o s h (R/h) := by
  intro hm
  obtain ⟨hq,hq',hr,hr'⟩:=concrete_parameter_bounds h R hhlo hhhi hRlo hRhi
  have he:=seven_moment_identity w d hw hd a b c ma mb mc o s h (R/h) hq hq' hm
  have hh:=concrete_ratio_contradiction s h ((3*(R/h)-2)/(2-R/h)) hs hhlo hhhi hr hr'
  exact (ne_of_lt hh) he

end Moments
end TreeSeven

#print axioms TreeSeven.mid_comm
#print axioms TreeSeven.midpoint_distance
#print axioms TreeSeven.sorted_coordinate_identity
#print axioms TreeSeven.coordinate_identity
#print axioms TreeSeven.scalar_split_nonneg
#print axioms TreeSeven.scalar_split_eq
#print axioms TreeSeven.moment_fraction
#print axioms TreeSeven.moment_midpoint
#print axioms TreeSeven.seven_moment_identity
#print axioms TreeSeven.concrete_parameter_bounds
#print axioms TreeSeven.concrete_ratio_contradiction
#print axioms TreeSeven.seven_point_no_tree_product
