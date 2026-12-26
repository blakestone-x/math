import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Finset.Lattice.Basic
import Mathlib.Data.Real.Sqrt
open scoped BigOperators
namespace NechitaRigidity
noncomputable section
set_option maxHeartbeats 3000000
set_option linter.unnecessarySeqFocus false
set_option linter.unusedVariables false
set_option linter.unnecessarySimpa false
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

abbrev Vec := Fin 3 → ℝ
def normSq (x : Vec) : ℝ := ∑ i, x i ^ 2
def dot (x y : Vec) : ℝ := ∑ i, x i * y i
def tri (s : ℝ) (i : Fin 3) : Vec :=
  ![![1,0,0], ![-1/2,s/2,0], ![-1/2,-s/2,0]] i
def mid (s : ℝ) (i : Fin 3) : Vec :=
  ![![0,1/s,0], ![1/2,-1/(2*s),0], ![-1/2,-1/(2*s),0]] i

theorem planar_midpoint (s x y : ℝ) (hs : s^2=3) (hspos : 0<s)
    (hn : x^2+y^2=1/3) (hx : |x|≤1/2)
    (hp : |-x/2+s*y/2|≤1/2) (hm : |-x/2-s*y/2|≤1/2) :
    x=0 ∧ (y=1/s ∨ y= -1/s) ∨
    (x=1/2 ∨ x= -1/2) ∧ (y=1/(2*s) ∨ y= -1/(2*s)) := by
  have hsum : |x|+s*|y|≤1 := by
    rcases abs_le.mp hp with ⟨h1,h2⟩
    rcases abs_le.mp hm with ⟨h3,h4⟩
    rcases le_total 0 x with hX|hX <;> rcases le_total 0 y with hY|hY
    · rw [abs_of_nonneg hX,abs_of_nonneg hY]; linarith
    · rw [abs_of_nonneg hX,abs_of_nonpos hY]; linarith
    · rw [abs_of_nonpos hX,abs_of_nonneg hY]; linarith
    · rw [abs_of_nonpos hX,abs_of_nonpos hY]; linarith
  have h1 : 0≤|x| := abs_nonneg _
  have h2 : 0≤s*|y| := mul_nonneg hspos.le (abs_nonneg _)
  have h3 : 0≤1-|x| := by linarith
  have h4 : (s*|y|)^2 ≤ (1-|x|)^2 := by
    rw [pow_two,pow_two]
    have hl : s * |y| ≤ 1 - |x| := by rw [le_sub_iff_add_le,add_comm]; exact hsum
    exact (mul_self_le_mul_self_iff h2 h3).mp hl
  have hxx : |x|^2=x^2 := sq_abs x
  have hyy : |y|^2=y^2 := sq_abs y
  have h5 : (s*|y|)^2=3*y^2 := by rw [mul_pow,hs,hyy]
  have h6 : 0≤ |x| * (2 * |x| - 1) := by nlinarith [h4,h5,hxx,hyy]
  have hxcase : |x|=0 ∨ |x|=1/2 := by
    by_contra h
    push Not at h
    have ha : 0 < |x| := lt_of_le_of_ne h1 (Ne.symm h.1)
    have hb : 2 * |x| - 1<0 := by
      have : |x| < 1/2 := lt_of_le_of_ne hx h.2
      linarith
    exact (not_lt_of_ge h6) (mul_neg_of_pos_of_neg ha hb)
  rcases hxcase with h|h
  · have xx : x=0 := abs_eq_zero.mp h
    left
    refine ⟨xx,?_⟩
    have hsy : (s*y)^2=1 := by rw [mul_pow,hs]; rw [xx] at hn; nlinarith
    have he : (s*y-1)*(s*y+1)=0 := by nlinarith
    rcases mul_eq_zero.mp he with he|he
    · left; apply (eq_div_iff (ne_of_gt hspos)).2; nlinarith
    · right; apply (eq_div_iff (ne_of_gt hspos)).2; nlinarith
  · right
    have xx : x=1/2 ∨ x= -1/2 := by
      rcases le_total 0 x with hx|hx
      · rw [abs_of_nonneg hx] at h; exact Or.inl h
      · rw [abs_of_nonpos hx] at h; right; linarith
    refine ⟨xx,?_⟩
    have hsy : (2*s*y)^2=1 := by
      have hsq : x^2=(1/2:ℝ)^2 := by rcases xx with h|h <;> rw [h] <;> ring
      calc
        (2*s*y)^2 = 4*s^2*y^2 := by ring
        _ = 1 := by rw [hs]; nlinarith
    have he : (2*s*y-1)*(2*s*y+1)=0 := by nlinarith
    rcases mul_eq_zero.mp he with he|he
    · left; apply (eq_div_iff (by positivity : 2*s≠0)).2; linarith
    · right; apply (eq_div_iff (by positivity : 2*s≠0)).2; linarith

def total (v : Fin 3→Vec) : Vec := ∑ j, v j
def mix (v : Fin 3→Vec) (j : Fin 3) : Vec := fun k => total v k-2*v j k
def addTri (s : ℝ) (x : Vec) (i : Fin 3) (a : ℝ) : Vec := fun k=> x k+a*tri s i k

theorem middle_height (s : ℝ) (v : Fin 3→Vec) (hs : s^2=3) (hspos : 0<s)
    (hu : ∀ j, normSq (v j)=1) (hz : ∀ j,0<v j 2)
    (hz2 : ∑ j, (v j 2)^2=2)
    (hface : ∀ i, normSq (addTri s (total v) i 2)=10 ∧
      normSq (addTri s (total v) i (-2))=10) :
    total v 0=0 ∧ total v 1=0 ∧ (total v 2)^2=6 ∧
      ∀ j, v j 2=total v 2/3 ∧ (v j 2)^2=2/3 ∧ (v j 0)^2+(v j 1)^2=1/3 := by
  obtain ⟨h0p,h0m⟩ := hface 0
  simp [normSq,addTri,tri,Fin.sum_univ_three] at h0p h0m
  have hX : total v 0=0 := by nlinarith only [h0p,h0m]
  obtain ⟨h1p,h1m⟩ := hface 1
  simp [normSq,addTri,tri,Fin.sum_univ_three] at h1p h1m
  have hY : total v 1=0 := by
    rw [hX] at h1p h1m
    have hys : total v 1*s=0 := by nlinarith only [h1p,h1m]
    exact (mul_eq_zero.mp hys).resolve_right (ne_of_gt hspos)
  have hZ : (total v 2)^2=6 := by rw [hX,hY] at h0p; nlinarith only [h0p]
  have hsum : total v 2=v 0 2+v 1 2+v 2 2 := by simp [total,Fin.sum_univ_three]
  rw [Fin.sum_univ_three] at hz2
  have hdiff : (v 0 2-v 1 2)^2+(v 0 2-v 2 2)^2+(v 1 2-v 2 2)^2=0 := by
    rw [hsum] at hZ
    nlinarith only [hZ,hz2]
  have he01 : v 0 2=v 1 2 := by
    nlinarith only [hdiff,sq_nonneg (v 0 2-v 1 2),sq_nonneg (v 0 2-v 2 2),sq_nonneg (v 1 2-v 2 2)]
  have he02 : v 0 2=v 2 2 := by
    nlinarith only [hdiff,sq_nonneg (v 0 2-v 1 2),sq_nonneg (v 0 2-v 2 2),sq_nonneg (v 1 2-v 2 2)]
  refine ⟨hX,hY,hZ,?_⟩
  intro j
  have hej : v j 2=v 0 2 := by fin_cases j <;> simp_all
  have hjsq : (v j 2)^2=2/3 := by rw [hej]; rw [←he01,←he02] at hz2; linarith only [hz2]
  refine ⟨?_,hjsq,?_⟩
  · linarith only [hsum,he01,he02,hej]
  · have h := hu j
    simp [normSq,Fin.sum_univ_three] at h
    linarith only [h,hjsq]

theorem midpoint_constraints (s : ℝ) (v : Fin 3→Vec) (hs : s^2=3) (hspos : 0<s)
    (hu : ∀ j, normSq (v j)=1) (hz : ∀ j,0<v j 2)
    (hz2 : ∑ j, (v j 2)^2=2)
    (hface : ∀ i, normSq (addTri s (total v) i 2)=10 ∧
      normSq (addTri s (total v) i (-2))=10)
    (hmax : ∀ i j, normSq (addTri s (mix v j) i 2)≤10 ∧
      normSq (addTri s (mix v j) i (-2))≤10) :
    (∀ j, (v j 2)^2=2/3) ∧ total v 0=0 ∧ total v 1=0 ∧
      ∀ j, v j 0=0 ∧ (v j 1=1/s ∨ v j 1= -1/s) ∨
      (v j 0=1/2 ∨ v j 0= -1/2) ∧ (v j 1=1/(2*s) ∨ v j 1= -1/(2*s)) := by
  obtain ⟨hX,hY,hZ,hj⟩ := middle_height s v hs hspos hu hz hz2 hface
  refine ⟨fun j => (hj j).2.1,hX,hY,?_⟩
  intro j
  obtain ⟨he,hzsq,hp⟩ := hj j
  have hM0 : mix v j 0= -2*v j 0 := by simp [mix,hX]
  have hM1 : mix v j 1= -2*v j 1 := by simp [mix,hY]
  have hM2 : mix v j 2=v j 2 := by unfold mix; linarith only [he]
  have hM : normSq (mix v j)=2 := by
    simp [normSq,Fin.sum_univ_three,hM0,hM1,hM2]
    nlinarith only [hp,hzsq]
  have hb : ∀ i, |dot (v j) (tri s i)|≤1/2 := by
    intro i
    obtain ⟨ha,hb⟩ := hmax i j
    simp [normSq,addTri,Fin.sum_univ_three,hM0,hM1,hM2,tri] at ha hb
    apply abs_le.mpr
    have htri : (tri s i 0)^2+(tri s i 1)^2+(tri s i 2)^2=1 := by
      fin_cases i <;> simp [tri] <;> nlinarith only [hs]
    have htri2 : tri s i 2=0 := by fin_cases i <;> simp [tri]
    simp [dot,Fin.sum_univ_three,htri2]
    simp [tri] at htri2 htri
    fin_cases i <;> simp [tri] at ha hb ⊢ <;> constructor <;> nlinarith only [ha,hb,hp,hzsq,hs]
  apply planar_midpoint s (v j 0) (v j 1) hs hspos hp
  · simpa [dot,tri,Fin.sum_univ_three] using hb 0
  · have h := hb 1
    simp [dot,tri,Fin.sum_univ_three] at h
    convert h using 1 <;> congr 1 <;> ring
  · have h := hb 2
    simp [dot,tri,Fin.sum_univ_three] at h
    convert h using 1 <;> congr 1 <;> ring
def cx (i : Fin 6) : ℤ := ![0,1,-1,0,-1,1] i
def cy (i : Fin 6) : ℤ := ![2,-1,-1,-2,1,1] i

theorem midpoint_code (s x y : ℝ) (hs : 0<s)
    (h : x=0 ∧ (y=1/s ∨ y= -1/s) ∨
      (x=1/2 ∨ x= -1/2) ∧ (y=1/(2*s) ∨ y= -1/(2*s))) :
    ∃ i : Fin 6, x=(cx i:ℝ)/2 ∧ y=(cy i:ℝ)/(2*s) := by
  rcases h with ⟨hx,hy|hy⟩|⟨hx|hx,hy|hy⟩
  · refine ⟨0,?_⟩; rw [hx,hy,show cx 0=0 by decide,show cy 0=2 by decide]; push_cast; constructor <;> field_simp <;> ring
  · refine ⟨3,?_⟩; rw [hx,hy,show cx 3=0 by decide,show cy 3=-2 by decide]; push_cast; constructor <;> field_simp <;> ring
  · refine ⟨5,?_⟩; rw [hx,hy,show cx 5=1 by decide,show cy 5=1 by decide]; push_cast; constructor <;> field_simp <;> ring
  · refine ⟨1,?_⟩; rw [hx,hy,show cx 1=1 by decide,show cy 1=-1 by decide]; push_cast; constructor <;> field_simp <;> ring
  · refine ⟨4,?_⟩; rw [hx,hy,show cx 4=-1 by decide,show cy 4=1 by decide]; push_cast; constructor <;> field_simp <;> ring
  · refine ⟨2,?_⟩; rw [hx,hy,show cx 2=-1 by decide,show cy 2=-1 by decide]; push_cast; constructor <;> field_simp <;> ring

theorem code_zero_sum_classifies :
    ∀ a b c : Fin 6, cx a+cx b+cx c=0 → cy a+cy b+cy c=0 →
      a≠b ∧ a≠c ∧ b≠c ∧
      (a.val<3 ∧ b.val<3 ∧ c.val<3 ∨ 3≤a.val ∧ 3≤b.val ∧ 3≤c.val) := by
  intro a b c; fin_cases a <;> fin_cases b <;> fin_cases c <;> decide

theorem actual_oriented_midpoint_classification (s : ℝ) (v : Fin 3→Vec) (hs : s^2=3) (hspos : 0<s)
    (hu : ∀ j, normSq (v j)=1) (hz : ∀ j,0<v j 2)
    (hz2 : ∑ j, (v j 2)^2=2)
    (hface : ∀ i, normSq (addTri s (total v) i 2)=10 ∧
      normSq (addTri s (total v) i (-2))=10)
    (hmax : ∀ i j, normSq (addTri s (mix v j) i 2)≤10 ∧
      normSq (addTri s (mix v j) i (-2))≤10) :
    ∃ q : Fin 3→Fin 6, Function.Injective q ∧
      ((∀ j,(q j).val<3) ∨ (∀ j,3≤(q j).val)) ∧
      ∀ j, v j 0=(cx (q j):ℝ)/2 ∧ v j 1=(cy (q j):ℝ)/(2*s) ∧
        v j 2=Real.sqrt (2/3) := by
  obtain ⟨hzsq,hX,hY,hmid⟩ := midpoint_constraints s v hs hspos hu hz hz2 hface hmax
  choose q hq using fun j => midpoint_code s (v j 0) (v j 1) hspos (hmid j)
  have hsumX : v 0 0+v 1 0+v 2 0=0 := by simpa [total,Fin.sum_univ_three] using hX
  have hsumY : v 0 1+v 1 1+v 2 1=0 := by simpa [total,Fin.sum_univ_three] using hY
  rw [(hq 0).1,(hq 1).1,(hq 2).1] at hsumX
  rw [(hq 0).2,(hq 1).2,(hq 2).2] at hsumY
  have hcx : cx (q 0)+cx (q 1)+cx (q 2)=0 := by
    exact_mod_cast (show (cx (q 0):ℝ)+(cx (q 1):ℝ)+(cx (q 2):ℝ)=0 by linarith only [hsumX])
  have hcy : cy (q 0)+cy (q 1)+cy (q 2)=0 := by
    have h : 2*s≠0 := by positivity
    field_simp [h] at hsumY
    exact_mod_cast (show (cy (q 0):ℝ)+(cy (q 1):ℝ)+(cy (q 2):ℝ)=0 by linarith only [hsumY])
  obtain ⟨h01,h02,h12,hcase⟩ := code_zero_sum_classifies (q 0) (q 1) (q 2) hcx hcy
  refine ⟨q,?_,?_,?_⟩
  · intro a b he
    fin_cases a <;> fin_cases b <;> simp_all
  · rcases hcase with ⟨ha,hb,hc⟩|⟨ha,hb,hc⟩
    · left; intro j; fin_cases j <;> assumption
    · right; intro j; fin_cases j <;> assumption
  · intro j
    refine ⟨(hq j).1,(hq j).2,?_⟩
    have hh := Real.sqrt_nonneg (2/3:ℝ)
    have he := Real.sq_sqrt (by norm_num : (0:ℝ)≤2/3)
    nlinarith only [hz j,hzsq j,hh,he]

def SignedZero (a : ℝ) : Prop := a=-1 ∨ a=0 ∨ a=1
def signOne (i : Fin 3) (d : ℝ) (j : Fin 3) : ℝ := if j=i then d else -d

theorem no_one_equals_two (x y z : ℝ) (hx : 0<x) (hy : 0<y) (hz : 0<z)
    (hx1 : x^2≤1) (hs : x^2+y^2+z^2=2) : x≠y+z := by
  intro he
  have hsq := congrArg (fun a : ℝ=>a^2) he
  nlinarith only [hs,hx1,hsq,mul_pos hy hz]

theorem normal_triangle_case (b0 b1 b2 z0 z1 z2 : ℝ)
    (hb0 : SignedZero b0) (hb1 : SignedZero b1) (hb2 : SignedZero b2)
    (hz0 : 0<z0) (hz1 : 0<z1) (hz2 : 0<z2)
    (hz01 : z0^2≤1) (hz11 : z1^2≤1) (hz21 : z2^2≤1)
    (hs : z0^2+z1^2+z2^2=2)
    (he : b0*z0+b1*z1+b2*z2=0) :
    (b0=0 ∧ b1=0 ∧ b2=0) ∨
      (b0+b1+b2=0 ∧ b0^2+b1^2+b2^2=2) := by
  have h0 : z0≠z1+z2 := no_one_equals_two z0 z1 z2 hz0 hz1 hz2 hz01 hs
  have h1 : z1≠z0+z2 := no_one_equals_two z1 z0 z2 hz1 hz0 hz2 hz11 (by linarith only [hs])
  have h2 : z2≠z0+z1 := no_one_equals_two z2 z0 z1 hz2 hz0 hz1 hz21 (by linarith only [hs])
  rcases hb0 with rfl|rfl|rfl <;> rcases hb1 with rfl|rfl|rfl <;> rcases hb2 with rfl|rfl|rfl <;>
    norm_num at he ⊢ <;>
    first | trivial | (exfalso; linarith only [he,hz0,hz1,hz2]) |
      (exfalso; apply h0; linarith only [he]) | (exfalso; apply h1; linarith only [he]) |
      (exfalso; apply h2; linarith only [he])

theorem one_coeff_sign (a : Fin 3→ℝ) (ha : ∀ j,SignedZero (a j))
    (hs : ∑ j,(a j)^2=1) (i : Fin 3) (d : ℝ) (hd : d=1 ∨ d= -1) :
    (∑ j, a j*signOne i d j)^2=1 := by
  rw [Fin.sum_univ_three] at hs ⊢
  have h0 := ha 0
  have h1 := ha 1
  have h2 := ha 2
  rcases hd with rfl|rfl <;> fin_cases i <;>
    rcases h0 with h0|h0|h0 <;> rcases h1 with h1|h1|h1 <;> rcases h2 with h2|h2|h2 <;>
    simp [signOne,h0,h1,h2] at hs ⊢ <;> norm_num at hs ⊢

theorem three_coeff_sign (a : Fin 3→ℝ) (ha : ∀ j,SignedZero (a j))
    (hs : ∑ j,(a j)^2=3) (he1 : a 0=a 1) (he2 : a 0=a 2)
    (i : Fin 3) (d : ℝ) (hd : d=1 ∨ d= -1) :
    (∑ j, a j*signOne i d j)^2=1 := by
  rw [Fin.sum_univ_three,←he1,←he2] at hs ⊢
  have hsign : signOne i d 0+signOne i d 1+signOne i d 2= -d := by
    fin_cases i <;> simp [signOne] <;> ring
  have he : (a 0 * signOne i d 0 + a 0 * signOne i d 1 + a 0 * signOne i d 2)= -a 0*d := by
    calc
      _ = a 0*(signOne i d 0+signOne i d 1+signOne i d 2) := by ring
      _ = _ := by rw [hsign]; ring
  rw [he]
  rcases hd with rfl|rfl <;> nlinarith only [hs]

/-- Actual zero triangular relation among the six vectors. A coefficient is
0 or ±1 and the three nonzero coefficients are distinct labels. -/
def ZeroTriangle (s : ℝ) (v : Fin 3→Vec) (a b : Fin 3→ℝ) : Prop :=
  (∀ i,SignedZero (a i)) ∧ (∀ i,SignedZero (b i)) ∧
    ((∑ i,(a i)^2)+(∑ i,(b i)^2)=3) ∧
    ∀ k, (∑ i,a i*tri s i k)+(∑ i,b i*v i k)=0

theorem zero_triangle_satisfied (s : ℝ) (v : Fin 3→Vec) (hspos : 0<s)
    (hu : ∀ j, normSq (v j)=1) (hz : ∀ j,0<v j 2)
    (hz2 : ∑ j, (v j 2)^2=2)
    (a b : Fin 3→ℝ) (ht : ZeroTriangle s v a b)
    (i : Fin 3) (d : ℝ) (hd : d=1 ∨ d= -1) :
    ((∑ j,a j*signOne i d j)+(∑ j,b j))^2=1 := by
  obtain ⟨ha,hb,hs,he⟩ := ht
  have hnorm : ∀ j,(v j 2)^2≤1 := by
    intro j
    have h := hu j
    simp [normSq,Fin.sum_univ_three] at h
    nlinarith only [h,sq_nonneg (v j 0),sq_nonneg (v j 1)]
  have hez := he 2
  simp [tri,Fin.sum_univ_three] at hez
  rw [Fin.sum_univ_three] at hz2
  obtain h|⟨hbsum,hbnorm⟩ := normal_triangle_case (b 0) (b 1) (b 2) (v 0 2) (v 1 2) (v 2 2)
    (hb 0) (hb 1) (hb 2) (hz 0) (hz 1) (hz 2) (hnorm 0) (hnorm 1) (hnorm 2) hz2 hez
  · obtain ⟨h0,h1,h2⟩ := h
    have hex := he 0
    have hey := he 1
    simp [tri,Fin.sum_univ_three,h0,h1,h2] at hex hey hs ⊢
    have h12 : a 1=a 2 := by
      have hp : (a 1-a 2)*s=0 := by linarith only [hey]
      exact sub_eq_zero.mp ((mul_eq_zero.mp hp).resolve_right (ne_of_gt hspos))
    have h01 : a 0=a 1 := by linarith only [hex,h12]
    have h02 : a 0=a 2 := h01.trans h12
    have han : ∑ j,(a j)^2=3 := by simpa [Fin.sum_univ_three] using hs
    simpa [Fin.sum_univ_three] using three_coeff_sign a ha han h01 h02 i d hd
  · rw [show (∑ j,b j)=0 by simpa [Fin.sum_univ_three] using hbsum,add_zero]
    have han : ∑ j,(a j)^2=1 := by simp only [Fin.sum_univ_three] at hs ⊢; linarith only [hs,hbnorm]
    exact one_coeff_sign a ha han i d hd

def AllSigns (e : Fin 3→ℝ) : Prop := ∀ i, e i=1 ∨ e i= -1
def signedSum (s : ℝ) (v : Fin 3→Vec) (a b : Fin 3→ℝ) : Vec :=
    fun k => (∑ j, a j*tri s j k)+(∑ j,b j*v j k)

def FaceCondition (s : ℝ) (v : Fin 3→Vec) : Prop :=
  ∀ a b : Fin 3→ℝ, AllSigns a → AllSigns b →
    (∀ c d,ZeroTriangle s v c d→((∑ j,c j*a j)+(∑ j,d j*b j))^2=1) →
      normSq (signedSum s v a b)=10

def MaximumBound (s : ℝ) (v : Fin 3→Vec) : Prop :=
  ∀ a b : Fin 3→ℝ,AllSigns a→AllSigns b→normSq (signedSum s v a b)≤10

theorem signOne_valid (i : Fin 3) (d : ℝ) (hd : d=1 ∨ d= -1) : AllSigns (signOne i d) := by
  intro j
  rcases hd with rfl|rfl <;> by_cases h : j=i <;> simp [signOne,h]

theorem constant_sign_valid : AllSigns (fun _=>1) := by intro j; exact Or.inl rfl

theorem signTri_sum (s : ℝ) (i : Fin 3) (d : ℝ) (k : Fin 3) :
    (∑ j,signOne i d j*tri s j k)=2*d*tri s i k := by
  rw [Fin.sum_univ_three]
  fin_cases i <;> fin_cases k <;> simp [signOne,tri] <;> ring

theorem signedSum_face (s : ℝ) (v : Fin 3→Vec) (i : Fin 3) (d : ℝ) :
    signedSum s v (signOne i d) (fun _=>1)=addTri s (total v) i (2*d) := by
  ext k
  simp [signedSum,addTri,total,signTri_sum]
  ring

theorem signedSum_max (s : ℝ) (v : Fin 3→Vec) (i j : Fin 3) (d : ℝ) :
    signedSum s v (signOne i d) (signOne j (-1))=addTri s (mix v j) i (2*d) := by
  ext k
  simp only [signedSum,addTri,mix,total,signTri_sum]
  simp only [Fin.sum_univ_three,Finset.sum_apply]
  fin_cases j <;> simp [signOne] <;> ring

theorem face_to_six_norms (s : ℝ) (v : Fin 3→Vec) (hspos : 0<s)
    (hu : ∀ j, normSq (v j)=1) (hz : ∀ j,0<v j 2)
    (hz2 : ∑ j, (v j 2)^2=2) (hface : FaceCondition s v) :
    ∀ i,normSq (addTri s (total v) i 2)=10 ∧
      normSq (addTri s (total v) i (-2))=10 := by
  intro i
  have hf (d : ℝ) (hd : d=1 ∨ d= -1) : normSq (addTri s (total v) i (2*d))=10 := by
    rw [←signedSum_face]
    apply hface _ _ (signOne_valid i d hd) constant_sign_valid
    intro a b h
    simpa using zero_triangle_satisfied s v hspos hu hz hz2 a b h i d hd
  exact ⟨by simpa using hf 1 (Or.inl rfl),by simpa using hf (-1) (Or.inr rfl)⟩

theorem max_to_six_norms (s : ℝ) (v : Fin 3→Vec) (hmax : MaximumBound s v) :
    ∀ i j,normSq (addTri s (mix v j) i 2)≤10 ∧
      normSq (addTri s (mix v j) i (-2))≤10 := by
  intro i j
  have hf (d : ℝ) (hd : d=1 ∨ d= -1) : normSq (addTri s (mix v j) i (2*d))≤10 := by
    rw [←signedSum_max]
    exact hmax _ _ (signOne_valid i d hd) (signOne_valid j (-1) (Or.inr rfl))
  exact ⟨by simpa using hf 1 (Or.inl rfl),by convert hf (-1) (Or.inr rfl) using 2 <;> ring⟩

theorem actual_cut_face_midpoint_rigidity (s : ℝ) (v : Fin 3→Vec) (hs : s^2=3) (hspos : 0<s)
    (hu : ∀ j, normSq (v j)=1) (hz : ∀ j,0<v j 2)
    (hz2 : ∑ j, (v j 2)^2=2)
    (hface : FaceCondition s v) (hmax : MaximumBound s v) :
    ∃ q : Fin 3→Fin 6, Function.Injective q ∧
      ((∀ j,(q j).val<3) ∨ (∀ j,3≤(q j).val)) ∧
      ∀ j, v j 0=(cx (q j):ℝ)/2 ∧ v j 1=(cy (q j):ℝ)/(2*s) ∧
        v j 2=Real.sqrt (2/3) :=
    actual_oriented_midpoint_classification s v hs hspos hu hz hz2
      (face_to_six_norms s v hspos hu hz hz2 hface) (max_to_six_norms s v hmax)

theorem positive_uniform {F : Type*} [Fintype F] (f : F→ℝ) (hf : ∀ i,0<f i) :
    ∃ t : ℝ,0<t ∧ ∀ i,t≤f i := by
  classical
  have hg : ∀ S : Finset F,∃ t : ℝ,0<t ∧ ∀ i∈S,t≤f i := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact ⟨1,by norm_num,by simp⟩
    | @insert i S hi ih =>
      obtain ⟨t,ht,hle⟩ := ih
      refine ⟨min t (f i),lt_min ht (hf i),?_⟩
      intro j hj
      rcases Finset.mem_insert.mp hj with rfl|hj
      · exact min_le_right _ _
      · exact (min_le_left _ _).trans (hle _ hj)
  obtain ⟨t,ht,h⟩ := hg Finset.univ
  exact ⟨t,ht,fun i => h i (Finset.mem_univ _)⟩

/-- Exact finite facet face principle with only the affine ray interpretation
of the objective and the complete facet description as premise. -/
theorem finite_face_ray {F : Type*} [Fintype F] (C V : F→ℝ) (M y : ℝ)
    (hC : ∀ i,1≤C i) (hactive : ∀ i,C i=1→V i=1)
    (hmax : ∀ t : ℝ,0<t→(∀ i,1≤C i+t*(C i-V i))→M+t*(M-y)≤M)
    (hy : y≤M) : y=M := by
  classical
  let f : F→ℝ := fun i=>if C i=1 then 1 else (C i-1)/(1+|C i-V i|)
  have hf : ∀ i,0<f i := by
    intro i
    unfold f
    split
    · norm_num
    · rename_i hne
      apply div_pos
      · exact sub_pos.mpr (lt_of_le_of_ne (hC i) (Ne.symm hne))
      · positivity
  obtain ⟨t,ht,hle⟩ := positive_uniform f hf
  have hD : ∀ i,1≤C i+t*(C i-V i) := by
    intro i
    by_cases he : C i=1
    · rw [he,hactive i he]; ring_nf
      norm_num
    have hbound : t≤(C i-1)/(1+|C i-V i|) := by simpa [f,he] using hle i
    have hden : 0<1+|C i-V i| := by positivity
    have hmul := (le_div_iff₀ hden).mp hbound
    have hl := mul_le_mul_of_nonneg_left (neg_abs_le (C i-V i)) ht.le
    linarith only [hmul,hl,ht]
  have hh := hmax t ht hD
  have hnon : 0≤t*(M-y) := mul_nonneg ht.le (sub_nonneg.mpr hy)
  have he : t*(M-y)=0 := by linarith only [hh,hnon]
  exact (sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left (ne_of_gt ht))).symm

theorem normSq_nonneg (x : Vec) : 0≤normSq x := Finset.sum_nonneg (fun _ _=>sq_nonneg _)

theorem normSq_zero (x : Vec) (h : normSq x=0) : ∀ k,x k=0 := by
  simp only [normSq,Fin.sum_univ_three] at h
  intro k
  fin_cases k <;> simp only [id_eq] <;> first | (change x 0=0; nlinarith only [h,sq_nonneg (x 0),sq_nonneg (x 1),sq_nonneg (x 2)]) | (change x 1=0; nlinarith only [h,sq_nonneg (x 0),sq_nonneg (x 1),sq_nonneg (x 2)]) | (change x 2=0; nlinarith only [h,sq_nonneg (x 0),sq_nonneg (x 1),sq_nonneg (x 2)])

def coeffNorm (c d : Fin 3→ℝ) : ℝ := (∑ j,(c j)^2)+(∑ j,(d j)^2)
def contractedFacet (s : ℝ) (v : Fin 3→Vec) (c d : Fin 3→ℝ) : ℝ :=
  (coeffNorm c d+2*normSq (signedSum s v c d))/3
def vertexFacet (a b c d : Fin 3→ℝ) : ℝ :=
  ((∑ j,c j*a j)+(∑ j,d j*b j))^2

def FacetTypes {F : Type*} (c d : F→Fin 3→ℝ) : Prop :=
  ∀ p, 3≤coeffNorm (c p) (d p) ∧
    (coeffNorm (c p) (d p)=3→(∀ j,SignedZero (c p j))∧(∀ j,SignedZero (d p j)))

/-- This typed ray premise is precisely the consequence of the credited
complete CUT6 facet description, its affine diagonal-one Gram space, and
the linear Gram objective having value ten at the contracted point. -/
def CreditedCutRay {F : Type*} (s : ℝ) (v : Fin 3→Vec) (c d : F→Fin 3→ℝ) : Prop :=
  ∀ a b : Fin 3→ℝ, AllSigns a→AllSigns b→∀ t : ℝ,0<t→
    (∀ p,1≤contractedFacet s v (c p) (d p)+t*(contractedFacet s v (c p) (d p)-vertexFacet a b (c p) (d p))) →
     10+t*(10-normSq (signedSum s v a b))≤10

theorem contraction_active_triangle (s : ℝ) (v : Fin 3→Vec) (c d : Fin 3→ℝ)
    (hc : 3≤coeffNorm c d)
    (ht : coeffNorm c d=3→(∀ j,SignedZero (c j))∧(∀ j,SignedZero (d j))) :
    1≤contractedFacet s v c d ∧ (contractedFacet s v c d=1→ZeroTriangle s v c d) := by
  have hn := normSq_nonneg (signedSum s v c d)
  constructor
  · unfold contractedFacet; linarith only [hc,hn]
  · intro h
    unfold contractedFacet at h
    have hz : normSq (signedSum s v c d)=0 := by linarith only [hc,hn,h]
    have he : coeffNorm c d=3 := by linarith only [h,hz]
    obtain ⟨h1,h2⟩ := ht he
    exact ⟨h1,h2,he,normSq_zero _ hz⟩

theorem actual_face_from_credited_cut_ray {F : Type*} [Fintype F] (s : ℝ) (v : Fin 3→Vec)
    (c d : F→Fin 3→ℝ) (ht : FacetTypes c d) (hray : CreditedCutRay s v c d) (hm : MaximumBound s v) :
    FaceCondition s v := by
  intro a b ha hb htriangle
  apply finite_face_ray (fun p=>contractedFacet s v (c p) (d p))
    (fun p=>vertexFacet a b (c p) (d p)) 10 (normSq (signedSum s v a b))
  · intro p
    exact (contraction_active_triangle s v (c p) (d p) (ht p).1 (ht p).2).1
  · intro p hp
    exact htriangle _ _ ((contraction_active_triangle s v (c p) (d p) (ht p).1 (ht p).2).2 hp)
  · exact hray a b ha hb
  · exact hm a b ha hb

theorem actual_credited_cut_rigidity {F : Type*} [Fintype F] (s : ℝ) (v : Fin 3→Vec)
    (c d : F→Fin 3→ℝ) (ht : FacetTypes c d) (hray : CreditedCutRay s v c d)
    (hs : s^2=3) (hspos : 0<s) (hu : ∀ j,normSq (v j)=1) (hz : ∀ j,0<v j 2)
    (hz2 : ∑ j,(v j 2)^2=2) (hm : MaximumBound s v) :
    ∃ q : Fin 3→Fin 6, Function.Injective q ∧
      ((∀ j,(q j).val<3) ∨ (∀ j,3≤(q j).val)) ∧
      ∀ j,v j 0=(cx (q j):ℝ)/2 ∧ v j 1=(cy (q j):ℝ)/(2*s) ∧
        v j 2=Real.sqrt (2/3) :=
    actual_cut_face_midpoint_rigidity s v hs hspos hu hz hz2 (actual_face_from_credited_cut_ray s v c d ht hray hm) hm



/-- Exact diagonal and cross-term sums of remaining outer vectors after
subtracting the oriented unit zero triangle from the credited tight frame. -/
def ComplementTight (v : Fin 3→Vec) : Prop :=
  (∑ j,(v j 0)^2)=1/2 ∧ (∑ j,(v j 1)^2)=1/2 ∧
  (∑ j,(v j 2)^2)=2 ∧ (∑ j,v j 0*v j 1)=0

theorem no_zero_height3 (x0 y0 z0 x1 y1 z1 x2 y2 z2 : ℝ)
    (h0 : x0^2+y0^2+z0^2=1) (h1 : x1^2+y1^2+z1^2=1) (h2 : x2^2+y2^2+z2^2=1)
    (hx : x0^2+x1^2+x2^2=1/2) (hy : y0^2+y1^2+y2^2=1/2)
    (hz : z0^2+z1^2+z2^2=2) (hxy : x0*y0+x1*y1+x2*y2=0) : z0≠0 := by
  intro he
  rw [he] at hz
  have hsum : x1^2+y1^2+x2^2+y2^2=0 := by nlinarith only [h1,h2,hz]
  have hx1 : x1=0 := by nlinarith only [hsum,sq_nonneg x1,sq_nonneg y1,sq_nonneg x2,sq_nonneg y2]
  have hy1 : y1=0 := by nlinarith only [hsum,sq_nonneg x1,sq_nonneg y1,sq_nonneg x2,sq_nonneg y2]
  have hx2 : x2=0 := by nlinarith only [hsum,sq_nonneg x1,sq_nonneg y1,sq_nonneg x2,sq_nonneg y2]
  have hy2 : y2=0 := by nlinarith only [hsum,sq_nonneg x1,sq_nonneg y1,sq_nonneg x2,sq_nonneg y2]
  rw [hx1,hy1,hx2,hy2] at hxy
  have hp : x0*y0=0 := by nlinarith only [hxy]
  rw [hx1,hx2] at hx
  rw [hy1,hy2] at hy
  rcases mul_eq_zero.mp hp with h|h
  · rw [h] at hx; norm_num at hx
  · rw [h] at hy; norm_num at hy

theorem complementary_normal_nonzero (v : Fin 3→Vec) (hu : ∀ j,normSq (v j)=1) (ht : ComplementTight v) :
    ∀ j,v j 2≠0 := by
  obtain ⟨hx,hy,hz,hxy⟩ := ht
  simp only [Fin.sum_univ_three] at hx hy hz hxy
  have h0 := hu 0
  have h1 := hu 1
  have h2 := hu 2
  simp only [normSq,Fin.sum_univ_three] at h0 h1 h2
  intro j
  fin_cases j
  · exact no_zero_height3 _ _ _ _ _ _ _ _ _ h0 h1 h2 hx hy hz hxy
  · change v 1 2≠0
    exact no_zero_height3 _ _ _ _ _ _ _ _ _ h1 h0 h2 (by linarith only [hx]) (by linarith only [hy])
      (by linarith only [hz]) (by linarith only [hxy])
  · change v 2 2≠0
    exact no_zero_height3 _ _ _ _ _ _ _ _ _ h2 h0 h1 (by linarith only [hx]) (by linarith only [hy])
      (by linarith only [hz]) (by linarith only [hxy])

def orientSign (v : Fin 3→Vec) (j : Fin 3) : ℝ := if 0<v j 2 then 1 else -1
def oriented (v : Fin 3→Vec) : Fin 3→Vec := fun j k=>orientSign v j*v j k

theorem orient_sign_valid (v : Fin 3→Vec) : AllSigns (orientSign v) := by
  intro j; by_cases h : 0<v j 2 <;> simp [orientSign,h]

theorem allSigns_square (a : Fin 3→ℝ) (h : AllSigns a) (j : Fin 3) : (a j)^2=1 := by
  rcases h j with e|e <;> rw [e] <;> norm_num

theorem orient_unit (v : Fin 3→Vec) (hu : ∀ j,normSq (v j)=1) : ∀ j,normSq (oriented v j)=1 := by
  intro j
  simpa [normSq,oriented,mul_pow,allSigns_square _ (orient_sign_valid v) j] using hu j

theorem orient_positive (v : Fin 3→Vec) (hn : ∀ j,v j 2≠0) :
    ∀ j,0<oriented v j 2 := by
  intro j
  by_cases h : 0<v j 2
  · simpa [oriented,orientSign,h] using h
  · have hp : v j 2<0 := lt_of_le_of_ne (le_of_not_gt h) (hn j)
    simp [oriented,orientSign,h]
    linarith only [hp]

theorem orient_height (v : Fin 3→Vec) (h : (∑ j,(v j 2)^2)=2) :
    (∑ j,(oriented v j 2)^2)=2 := by
  simpa [oriented,mul_pow,allSigns_square _ (orient_sign_valid v)] using h

def signMult (a b : Fin 3→ℝ) : Fin 3→ℝ := fun j=>a j*b j

theorem signMult_valid (a b : Fin 3→ℝ) (ha : AllSigns a) (hb : AllSigns b) :
    AllSigns (signMult a b) := by
  intro j
  rcases ha j with h1|h1 <;> rcases hb j with h2|h2 <;> simp [signMult,h1,h2]

theorem signMult_zero_valid (a b : Fin 3→ℝ) (ha : ∀ j,SignedZero (a j)) (hb : AllSigns b) :
    ∀ j,SignedZero (signMult a b j) := by
  intro j
  rcases ha j with h1|h1|h1 <;> rcases hb j with h2|h2 <;> simp [signMult,SignedZero,h1,h2]

theorem signedSum_orient (s : ℝ) (v : Fin 3→Vec) (a b : Fin 3→ℝ) :
    signedSum s (oriented v) a b=signedSum s v a (signMult b (orientSign v)) := by
  ext k
  simp only [signedSum,oriented,signMult,mul_assoc]

theorem maximum_orient (s : ℝ) (v : Fin 3→Vec) (hm : MaximumBound s v) : MaximumBound s (oriented v) := by
  intro a b ha hb
  rw [signedSum_orient]
  exact hm a _ ha (signMult_valid b (orientSign v) hb (orient_sign_valid v))

theorem zeroTriangle_orient (s : ℝ) (v : Fin 3→Vec) (a b : Fin 3→ℝ)
    (ht : ZeroTriangle s v a b) : ZeroTriangle s (oriented v) a (signMult b (orientSign v)) := by
  obtain ⟨ha,hb,hn,he⟩ := ht
  refine ⟨ha,signMult_zero_valid b _ hb (orient_sign_valid v),?_,?_⟩
  · simpa [signMult,mul_pow,allSigns_square _ (orient_sign_valid v)] using hn
  · intro k
    have hs : ∀ j, (b j*orientSign v j)*(orientSign v j*v j k)=b j*v j k := by
      intro j
      rcases orient_sign_valid v j with h|h <;> simp [h]
    simpa [signMult,oriented,hs] using he k

theorem face_orient (s : ℝ) (v : Fin 3→Vec) (hf : FaceCondition s v) : FaceCondition s (oriented v) := by
  intro a b ha hb h
  rw [signedSum_orient]
  apply hf a (signMult b (orientSign v)) ha (signMult_valid b _ hb (orient_sign_valid v))
  intro c d ht
  have hh := h c (signMult d (orientSign v)) (zeroTriangle_orient s v c d ht)
  have he : (∑ j,d j*signMult b (orientSign v) j)=(∑ j,signMult d (orientSign v) j*b j) := by
    apply Finset.sum_congr rfl
    intro j hj
    simp [signMult]
    ring
  rw [he]
  exact hh

theorem actual_unoriented_cut_face_rigidity (s : ℝ) (v : Fin 3→Vec)
    (hs : s^2=3) (hspos : 0<s) (hu : ∀ j,normSq (v j)=1) (ht : ComplementTight v)
    (hf : FaceCondition s v) (hm : MaximumBound s v) :
    ∃ q : Fin 3→Fin 6, Function.Injective q ∧
      ((∀ j,(q j).val<3) ∨ (∀ j,3≤(q j).val)) ∧
      ∀ j, orientSign v j*v j 0=(cx (q j):ℝ)/2 ∧
        orientSign v j*v j 1=(cy (q j):ℝ)/(2*s) ∧
        orientSign v j*v j 2=Real.sqrt (2/3) :=
  actual_cut_face_midpoint_rigidity s (oriented v) hs hspos (orient_unit v hu)
    (orient_positive v (complementary_normal_nonzero v hu ht)) (orient_height v ht.2.2.1)
    (face_orient s v hf) (maximum_orient s v hm)

theorem actual_unoriented_credited_cut_rigidity {F : Type*} [Fintype F] (s : ℝ) (v : Fin 3→Vec)
    (c d : F→Fin 3→ℝ) (hfacet : FacetTypes c d) (hray : CreditedCutRay s v c d)
    (hs : s^2=3) (hspos : 0<s) (hu : ∀ j,normSq (v j)=1) (ht : ComplementTight v) (hm : MaximumBound s v) :
    ∃ q : Fin 3→Fin 6, Function.Injective q ∧
      ((∀ j,(q j).val<3) ∨ (∀ j,3≤(q j).val)) ∧
      ∀ j, orientSign v j*v j 0=(cx (q j):ℝ)/2 ∧
        orientSign v j*v j 1=(cy (q j):ℝ)/(2*s) ∧
        orientSign v j*v j 2=Real.sqrt (2/3) :=
  actual_unoriented_cut_face_rigidity s v hs hspos hu ht (actual_face_from_credited_cut_ray s v c d hfacet hray hm) hm


end
end NechitaRigidity
