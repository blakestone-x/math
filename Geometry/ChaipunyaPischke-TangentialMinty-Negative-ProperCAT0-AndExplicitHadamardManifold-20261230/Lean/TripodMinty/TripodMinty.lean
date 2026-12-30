import Mathlib.Tactic
import Mathlib.Order.Zorn
import Mathlib.Topology.MetricSpace.ProperSpace

namespace TripodMinty

noncomputable section

structure Point where
  ray : Fin 3
  rad : ℝ
  line : ℝ
  nonneg : 0 ≤ rad
  canonical : rad = 0 → ray = 0

def point (k : Fin 3) (s t : ℝ) (hs : 0 ≤ s) : Point :=
  ⟨if s = 0 then 0 else k, s, t, hs, by simp +contextual⟩

def target : Point := point 0 0 0 (by norm_num)

def signedLog (y z : Point) : ℝ :=
  if y.ray = z.ray then z.rad - y.rad else -(z.rad + y.rad)

/-- Endpoint coordinates for the tangent logarithm inner product. At a
positive radius the tree tangent is a signed real line; at zero it is a tripod. -/
def pairing (y v w : Point) : ℝ :=
  (if y.rad = 0 then
    (if v.ray = w.ray then v.rad * w.rad else -(v.rad * w.rad))
  else signedLog y v * signedLog y w) +
  (v.line-y.line)*(w.line-y.line)

def a (i : Fin 3) : ℝ := ![6,4,6] i
def b (i : Fin 3) : ℝ := ![-5,5,-3] i
def p (i : Fin 3) : ℝ := ![-4,2,3] i
def w (i : Fin 3) : ℝ := ![-3,-1,5] i

theorem a_pos (i : Fin 3) : 0 < a i := by fin_cases i <;> norm_num [a]
theorem ap_pos (i : Fin 3) : 0 < a i+p i := by fin_cases i <;> norm_num [a,p]

def y (i : Fin 3) : Point := point i (a i) (b i) (a_pos i).le
def v (i : Fin 3) : Point := point i (a i+p i) (b i+w i) (ap_pos i).le

theorem y_ray (i : Fin 3) : (y i).ray = i := by simp [y,point,(a_pos i).ne']
theorem v_ray (i : Fin 3) : (v i).ray = i := by simp [v,point,(ap_pos i).ne']

def Mono (G : Set (Point × Point)) : Prop :=
  ∀ u ∈ G, ∀ v ∈ G, pairing u.1 u.2 v.1 + pairing v.1 v.2 u.1 ≤ 0

def seed : Set (Point × Point) := Set.range (fun i => (y i,v i))

theorem pairing_seed (i j : Fin 3) :
    pairing (y i) (v i) (y j) =
    p i * (if i=j then a j-a i else -(a j+a i)) + w i*(b j-b i) := by
  simp [pairing, signedLog,y,v,point,(a_pos i).ne',(a_pos j).ne',(ap_pos i).ne']

theorem seed_monotone : Mono seed := by
  rintro u ⟨i,rfl⟩ z ⟨j,rfl⟩
  simp only [pairing_seed]
  fin_cases i <;> fin_cases j <;> norm_num [a,b,p,w]

def f (i : Fin 3) (z : Point) : ℝ :=
  pairing z target (y i) + pairing (y i) (v i) z

theorem pair_target (i : Fin 3) (z : Point) :
    pairing z target (y i) =
    (if z.ray=i then z.rad^2-a i*z.rad else z.rad^2+a i*z.rad)
      + z.line^2-b i*z.line := by
  by_cases hz : z.rad=0
  · simp [pairing,hz,target,point,y]
    ring
  · simp only [pairing,if_neg hz,signedLog,y_ray]
    simp [target,y,point]
    split <;> ring

theorem pair_seed_to (i : Fin 3) (z : Point) :
    pairing (y i) (v i) z =
    p i*(if z.ray=i then z.rad-a i else -(z.rad+a i)) + w i*(z.line-b i) := by
  simp [pairing,signedLog,y,v,point,(a_pos i).ne',(ap_pos i).ne',eq_comm]

theorem f_formula (i : Fin 3) (z : Point) :
    f i z =
    z.rad^2 + z.line^2 +
      (if z.ray=i then p i-a i else a i-p i)*z.rad +
      (w i-b i)*z.line-a i*p i-b i*w i := by
  rw [f,pair_target,pair_seed_to]
  split <;> ring

theorem no_resolvent_seed (z : Point) : ¬ (∀ i, f i z ≤ 0) := by
  intro h
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  rw [f_formula] at h0 h1 h2
  by_cases hk : z.ray=0
  · simp [hk,a,b,p,w] at h0 h1 h2
    nlinarith [sq_nonneg (z.rad-13/10),sq_nonneg z.line]
  · simp [hk,a,b,p,w] at h0
    nlinarith [z.nonneg,sq_nonneg z.rad,sq_nonneg (z.line+1)]

theorem monotone_extension_no_resolvent {G : Set (Point × Point)}
    (hm : Mono G) (hs : seed ⊆ G) (z : Point) : (z,target) ∉ G := by
  intro hz
  apply no_resolvent_seed z
  intro i
  exact hm _ hz _ (hs ⟨i,rfl⟩)

theorem maximal_monotone_counterexample :
    ∃ G : Set (Point × Point), Mono G ∧ seed ⊆ G ∧
      (∀ H : Set (Point × Point), Mono H → G ⊆ H → H = G) ∧
      ∀ z : Point, (z,target) ∉ G := by
  let S : Set (Set (Point × Point)) := {G | Mono G}
  obtain ⟨G,hseed,hmax⟩ := zorn_subset_nonempty S (by
    intro c hc hchain hcn
    refine ⟨⋃₀ c, ?_, fun H hH => Set.subset_sUnion_of_mem hH⟩
    intro u hu v hv
    obtain ⟨H,hH,hu⟩ := Set.mem_sUnion.mp hu
    obtain ⟨K,hK,hv⟩ := Set.mem_sUnion.mp hv
    by_cases he : H = K
    · exact hc hH _ hu _ (he ▸ hv)
    · rcases hchain hH hK he with h | h
      · exact hc hK _ (h hu) _ hv
      · exact hc hH _ hu _ (h hv)) seed seed_monotone
  refine ⟨G,hmax.1,hseed,?_,monotone_extension_no_resolvent hmax.1 hseed⟩
  intro H hm hsub
  exact Set.Subset.antisymm (hmax.2 hm hsub) hsub

/-- Exact tree distance on the canonical tripod coordinates. -/
def td (x y : Point) : ℝ :=
  if x.ray=y.ray then |x.rad-y.rad| else x.rad+y.rad

def dsq (x y : Point) : ℝ := td x y ^ 2 + (x.line-y.line)^2

theorem td_nonneg (x y : Point) : 0 ≤ td x y := by
  unfold td
  split
  · exact abs_nonneg _
  · exact add_nonneg x.nonneg y.nonneg

theorem td_comm (x y : Point) : td x y = td y x := by
  by_cases h : x.ray=y.ray
  · rw [td,td,if_pos h,if_pos h.symm,abs_sub_comm]
  · rw [td,td,if_neg h,if_neg (Ne.symm h),add_comm]

theorem td_triangle (x y z : Point) : td x z ≤ td x y + td y z := by
  have hx := x.nonneg
  have hy := y.nonneg
  have hz := z.nonneg
  have h1 := le_abs_self (x.rad-y.rad)
  have h2 := neg_le_abs (x.rad-y.rad)
  have h3 := le_abs_self (y.rad-z.rad)
  have h4 := neg_le_abs (y.rad-z.rad)
  have h5 := abs_sub_le x.rad y.rad z.rad
  by_cases hxy : x.ray=y.ray
  · by_cases hyz : y.ray=z.ray
    · simpa [td,hxy,hyz,hxy.trans hyz] using h5
    · have hxz : x.ray ≠ z.ray := fun h => hyz (hxy.symm.trans h)
      simp only [td,if_pos hxy,if_neg hyz,if_neg hxz]
      linarith
  · by_cases hyz : y.ray=z.ray
    · have hxz : x.ray ≠ z.ray := fun h => hxy (h.trans hyz.symm)
      simp only [td,if_neg hxy,if_pos hyz,if_neg hxz]
      linarith
    · by_cases hxz : x.ray=z.ray
      · simp only [td,if_neg hxy,if_neg hyz,if_pos hxz,abs_le]
        constructor <;> linarith
      · simp [td,hxy,hyz,hxz]
        linarith

theorem td_zero_iff (x y : Point) :
    td x y = 0 ↔ x.ray=y.ray ∧ x.rad=y.rad := by
  by_cases h : x.ray=y.ray
  · simp [td,h,sub_eq_zero]
  · have hne : x.rad+y.rad ≠ 0 := by
      intro hz
      have hx : x.rad=0 := by linarith [x.nonneg,y.nonneg]
      have hy : y.rad=0 := by linarith [x.nonneg,y.nonneg]
      exact h ((x.canonical hx).trans (y.canonical hy).symm)
    simp [td,h,hne]

/-- Arbitrary nonnegative coordinates have the indicated distance even
when the canonical zero label is changed to ray zero. -/
theorem td_point (x : Point) (k : Fin 3) (r t : ℝ) (hr : 0 ≤ r) :
    td x (point k r t hr) =
      if x.ray=k then |x.rad-r| else x.rad+r := by
  by_cases h : r=0
  · subst r
    simp [td,point,abs_of_nonneg x.nonneg]
  · simp [td,point,h]


/-- Actual coordinate description of the tangent cone: away from the origin
a signed radial speed, at the origin a nonnegative speed with branch label.
The extra product-line speed is signed everywhere. -/
structure Tangent (z : Point) where
  ray : Fin 3
  speed : ℝ
  lineSpeed : ℝ
  root_nonneg : z.rad=0 → 0 ≤ speed
  ray_zero : z.rad≠0 → ray=0
  canonical : speed=0 → ray=0

def log (z u : Point) : Tangent z :=
  ⟨if z.rad=0 then if u.rad=0 then 0 else u.ray else 0,
    if z.rad=0 then u.rad else signedLog z u,
    u.line-z.line, by intro hz; simp [hz,u.nonneg],
    by intro hz; simp [hz],
    by intro h; by_cases hz : z.rad=0
       · simp [hz] at h ⊢
         simp [h]
       · simp [hz]⟩

def tip {z : Point} (u v : Tangent z) : ℝ :=
  (if z.rad=0 then
    (if u.ray=v.ray then u.speed*v.speed else -(u.speed*v.speed))
  else u.speed*v.speed) + u.lineSpeed*v.lineSpeed

theorem pairing_eq_tip (z u v : Point) :
    pairing z u v = tip (log z u) (log z v) := by
  by_cases hz : z.rad=0
  · simp only [pairing,tip,log,if_pos hz]
    by_cases hu : u.rad=0
    · simp [hu]
    · by_cases hv : v.rad=0
      · simp [hv]
      · simp [hu,hv]
  · simp [pairing,tip,log,hz]

def Bundle := (z : Point) × Tangent z

def TMono (G : Set Bundle) : Prop :=
  ∀ u ∈ G, ∀ v ∈ G, tip u.2 (log u.1 v.1) + tip v.2 (log v.1 u.1) ≤ 0

def tseed : Set Bundle := Set.range (fun i => ⟨y i,log (y i) (v i)⟩)

theorem tseed_mono : TMono tseed := by
  rintro u ⟨i,rfl⟩ z ⟨j,rfl⟩
  rw [← pairing_eq_tip,← pairing_eq_tip]
  exact seed_monotone _ ⟨i,rfl⟩ _ ⟨j,rfl⟩

theorem tangent_no_resolvent {G : Set Bundle} (hm : TMono G)
    (hs : tseed ⊆ G) (z : Point) : (⟨z,log z target⟩ : Bundle) ∉ G := by
  intro hz
  apply no_resolvent_seed z
  intro i
  have h := hm _ hz _ (hs ⟨i,rfl⟩)
  simpa only [f,pairing_eq_tip] using h

theorem tangent_maximal_monotone_counterexample :
    ∃ G : Set Bundle, TMono G ∧ tseed ⊆ G ∧
      (∀ H : Set Bundle, TMono H → G ⊆ H → H = G) ∧
      ∀ z : Point, (⟨z,log z target⟩ : Bundle) ∉ G := by
  let S : Set (Set Bundle) := {G | TMono G}
  obtain ⟨G,hseed,hmax⟩ := zorn_subset_nonempty S (by
    intro c hc hchain hcn
    refine ⟨⋃₀ c, ?_, fun H hH => Set.subset_sUnion_of_mem hH⟩
    intro u hu v hv
    obtain ⟨H,hH,hu⟩ := Set.mem_sUnion.mp hu
    obtain ⟨K,hK,hv⟩ := Set.mem_sUnion.mp hv
    by_cases he : H = K
    · exact hc hH _ hu _ (he ▸ hv)
    · rcases hchain hH hK he with h | h
      · exact hc hK _ (h hu) _ hv
      · exact hc hH _ hu _ (h hv)) tseed tseed_mono
  refine ⟨G,hmax.1,hseed,?_,tangent_no_resolvent hmax.1 hseed⟩
  intro H hm hsub
  exact Set.Subset.antisymm (hmax.2 hm hsub) hsub

/-- The concrete midpoint in the tripod times a line. -/
def mid (x y : Point) : Point :=
  if x.ray=y.ray then point x.ray ((x.rad+y.rad)/2) ((x.line+y.line)/2) (by linarith [x.nonneg,y.nonneg])
  else if h : y.rad≤x.rad then point x.ray ((x.rad-y.rad)/2) ((x.line+y.line)/2) (by linarith [h])
  else point y.ray ((y.rad-x.rad)/2) ((x.line+y.line)/2) (by linarith only [le_of_lt (lt_of_not_ge h)])

theorem mid_line (x y : Point) : (mid x y).line=(x.line+y.line)/2 := by
  unfold mid
  split <;> try rfl
  split <;> rfl

theorem td_sq_abs (a b : ℝ) : |a-b|^2=(a-b)^2 := by
  exact sq_abs _

theorem mid_tree_left (x y : Point) : td x (mid x y)=td x y/2 := by
  unfold mid
  split_ifs with hxy hr
  · rw [td_point,if_pos rfl,td,if_pos hxy]
    rw [show x.rad-(x.rad+y.rad)/2=(x.rad-y.rad)/2 by ring,abs_div]
    norm_num
  · rw [td_point,if_pos rfl,td,if_neg hxy,abs_of_nonneg]
    · ring
    · linarith [x.nonneg,y.nonneg]
  · rw [td_point,if_neg hxy,td,if_neg hxy]
    ring

theorem mid_tree_right (x y : Point) : td y (mid x y)=td x y/2 := by
  unfold mid
  split_ifs with hxy hr
  · rw [td_point,if_pos hxy.symm,td,if_pos hxy]
    rw [show y.rad-(x.rad+y.rad)/2=-(x.rad-y.rad)/2 by ring,abs_div,abs_neg]
    norm_num
  · rw [td_point,if_neg (Ne.symm hxy),td,if_neg hxy]
    ring
  · rw [td_point,if_pos rfl,td,if_neg hxy,abs_of_nonneg]
    · ring
    · linarith [x.nonneg,y.nonneg]

theorem mid_tree_CN (x y z : Point) :
    td z (mid x y)^2 ≤ (td z x^2+td z y^2)/2-td x y^2/4 := by
  have hx := x.nonneg
  have hy := y.nonneg
  have hz := z.nonneg
  unfold mid
  split_ifs with hxy hr
  · rw [td_point]
    simp only [td,if_pos hxy]
    by_cases hzx : z.ray=x.ray
    · have hzy := hzx.trans hxy
      simp only [if_pos hzx,if_pos hzy,td_sq_abs]
      ring_nf
      rfl
    · have hzy : z.ray≠y.ray := fun e => hzx (e.trans hxy.symm)
      simp only [if_neg hzx,if_neg hzy,td_sq_abs]
      ring_nf
      rfl
  · rw [td_point]
    simp only [td,if_neg hxy]
    by_cases hzx : z.ray=x.ray
    · have hzy : z.ray≠y.ray := fun e => hxy (hzx.symm.trans e)
      simp only [if_pos hzx,if_neg hzy,td_sq_abs]
      ring_nf
      rfl
    · by_cases hzy : z.ray=y.ray
      · simp only [if_neg hzx,if_pos hzy,td_sq_abs]
        ring_nf
        rfl
      · simp only [if_neg hzx,if_neg hzy]
        nlinarith [mul_nonneg hy hz]
  · rw [td_point]
    simp only [td,if_neg hxy]
    by_cases hzx : z.ray=x.ray
    · have hzy : z.ray≠y.ray := fun e => hxy (hzx.symm.trans e)
      simp only [if_pos hzx,if_neg hzy,td_sq_abs]
      ring_nf
      rfl
    · by_cases hzy : z.ray=y.ray
      · simp only [if_neg hzx,if_pos hzy,td_sq_abs]
        ring_nf
        rfl
      · simp only [if_neg hzx,if_neg hzy]
        nlinarith [mul_nonneg hx hz]

theorem midpoint_left_squared (x y : Point) : dsq x (mid x y)=dsq x y/4 := by
  simp only [dsq,mid_tree_left,mid_line]
  ring

theorem midpoint_right_squared (x y : Point) : dsq y (mid x y)=dsq x y/4 := by
  simp only [dsq,mid_tree_right,mid_line]
  ring

theorem midpoint_CAT0_CN (x y z : Point) :
    dsq z (mid x y) ≤ (dsq z x+dsq z y)/2-dsq x y/4 := by
  have h := mid_tree_CN x y z
  simp only [dsq,mid_line]
  linarith only [h, show (z.line-(x.line+y.line)/2)^2 =
    ((z.line-x.line)^2+(z.line-y.line)^2)/2-(x.line-y.line)^2/4 by ring]

/-- The actual metric, not just the squared comparisons. -/
def distP (x y : Point) : ℝ := Real.sqrt (dsq x y)

theorem distP_nonneg (x y : Point) : 0≤distP x y := Real.sqrt_nonneg _
theorem distP_sq (x y : Point) : distP x y ^ 2 = dsq x y := by
  exact Real.sq_sqrt (by unfold dsq; positivity)

theorem distP_self (x : Point) : distP x x=0 := by
  simp [distP,dsq,td]

theorem distP_comm (x y : Point) : distP x y=distP y x := by
  unfold distP dsq
  rw [td_comm]
  congr 1
  ring

theorem distP_eq_zero (x y : Point) (h : distP x y=0) : x=y := by
  have hh := distP_sq x y
  rw [h] at hh
  unfold dsq at hh
  have ht : td x y=0 := by nlinarith [sq_nonneg (x.line-y.line)]
  have hl : x.line=y.line := by nlinarith [sq_nonneg (td x y)]
  obtain ⟨hr,hs⟩ := (td_zero_iff x y).mp ht
  cases x; cases y
  cases hr; cases hs; cases hl; rfl

theorem two_cauchy (a b c d : ℝ) (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (hd : 0≤d) :
    a*c+b*d ≤ Real.sqrt (a^2+b^2)*Real.sqrt (c^2+d^2) := by
  have h0 : 0≤a*c+b*d := by positivity
  have h1 : 0≤Real.sqrt (a^2+b^2)*Real.sqrt (c^2+d^2) := by positivity
  apply (sq_le_sq₀ h0 h1).mp
  rw [mul_pow,Real.sq_sqrt (by positivity : 0≤a^2+b^2), Real.sq_sqrt (by positivity : 0≤c^2+d^2)]
  nlinarith [sq_nonneg (a*d-b*c)]

theorem distP_triangle (x y z : Point) : distP x z≤distP x y+distP y z := by
  have hT := td_triangle x y z
  have hL := abs_sub_le x.line y.line z.line
  have h1 := (sq_le_sq₀ (td_nonneg x z) (add_nonneg (td_nonneg x y) (td_nonneg y z))).mpr hT
  have h2 := (sq_le_sq₀ (abs_nonneg (x.line-z.line)) (add_nonneg (abs_nonneg (x.line-y.line)) (abs_nonneg (y.line-z.line)))).mpr hL
  have h3 := two_cauchy (td x y) |x.line-y.line| (td y z) |y.line-z.line| (td_nonneg x y) (abs_nonneg _) (td_nonneg y z) (abs_nonneg _)
  rw [td_sq_abs,td_sq_abs] at h3
  change td x y*td y z + |x.line-y.line| * |y.line-z.line| ≤ distP x y*distP y z at h3
  apply (sq_le_sq₀ (distP_nonneg x z) (add_nonneg (distP_nonneg x y) (distP_nonneg y z))).mp
  rw [distP_sq,add_pow_two,distP_sq,distP_sq]
  unfold dsq
  nlinarith [td_sq_abs x.line z.line,td_sq_abs x.line y.line,td_sq_abs y.line z.line]

instance : MetricSpace Point where
  dist := distP
  dist_self := distP_self
  dist_comm := distP_comm
  dist_triangle := distP_triangle
  eq_of_dist_eq_zero := distP_eq_zero _ _

theorem dist_sq_def (x y : Point) : dist x y^2=dsq x y := distP_sq x y

theorem CAT0_midpoint (x y z : Point) :
    dist z (mid x y)^2 ≤ (dist z x^2+dist z y^2)/2-dist x y^2/4 := by
  simpa only [dist_sq_def] using midpoint_CAT0_CN x y z

theorem td_points (k l : Fin 3) (s t u v : ℝ) (hs : 0≤s) (hu : 0≤u) :
    td (point k s t hs) (point l u v hu) =
      if k=l then |s-u| else s+u := by
  rw [td_point]
  by_cases h : s=0
  · subst s
    simp [point,abs_of_nonpos (neg_nonpos.mpr hu)]
  · simp [point,h]

def germ (z : Point) (u : Tangent z) (t : ℝ) (ht : 0 ≤ t)
    (hpos : z.rad+t*u.speed ≥ 0) : Point :=
  if hz : z.rad=0 then point u.ray (t*u.speed) (z.line+t*u.lineSpeed)
      (mul_nonneg ht (u.root_nonneg hz))
  else point z.ray (z.rad+t*u.speed) (z.line+t*u.lineSpeed) hpos

theorem dsq_germ_base (z : Point) (u : Tangent z) (t : ℝ) (ht : 0≤t)
    (hpos : z.rad+t*u.speed ≥ 0) :
    dsq z (germ z u t ht hpos)=t^2*(u.speed^2+u.lineSpeed^2) := by
  unfold germ
  split
  · rename_i hz
    rw [dsq,td_point]
    simp only [point,hz]
    split
    · rw [td_sq_abs]
      ring
    · ring
  · rw [dsq,td_point,if_pos rfl,td_sq_abs]
    simp only [point]
    ring

theorem dsq_germ_pair (z : Point) (u v : Tangent z) (t : ℝ) (ht : 0≤t)
    (hu : z.rad+t*u.speed≥0) (hv : z.rad+t*v.speed≥0) :
    dsq (germ z u t ht hu) (germ z v t ht hv)=
      t^2*(u.speed^2+u.lineSpeed^2+v.speed^2+v.lineSpeed^2-2*tip u v) := by
  unfold germ
  by_cases hz : z.rad=0
  · simp only [dif_pos hz,dsq,tip,if_pos hz]
    rw [td_points]
    simp only [point]
    split_ifs
    · rw [td_sq_abs]
      ring
    · ring
  · simp only [dif_neg hz,dsq,tip,if_neg hz]
    rw [td_points,if_pos rfl,td_sq_abs]
    simp only [point]
    ring

theorem germ_polarization (z : Point) (u v : Tangent z) (t : ℝ) (ht : 0≤t)
    (hu : z.rad+t*u.speed≥0) (hv : z.rad+t*v.speed≥0) :
    dsq z (germ z u t ht hu)+dsq z (germ z v t ht hv)-
      dsq (germ z u t ht hu) (germ z v t ht hv)=2*t^2*tip u v := by
  rw [dsq_germ_base,dsq_germ_base,dsq_germ_pair]
  ring

theorem germ_exists_small (z : Point) (u v : Tangent z) :
    ∃ ε : ℝ, 0<ε ∧ ∀ t : ℝ, 0≤t → t≤ε →
      z.rad+t*u.speed≥0 ∧ z.rad+t*v.speed≥0 := by
  by_cases hz : z.rad=0
  · refine ⟨1,by norm_num,?_⟩
    intro t ht _
    simp only [hz,zero_add]
    exact ⟨mul_nonneg ht (u.root_nonneg hz),mul_nonneg ht (v.root_nonneg hz)⟩
  · have hp : 0<z.rad := lt_of_le_of_ne z.nonneg (Ne.symm hz)
    let M := |u.speed|+|v.speed|+1
    have hM : 0<M := by dsimp [M]; positivity
    refine ⟨z.rad/M,div_pos hp hM,?_⟩
    intro t ht he
    have h := (le_div_iff₀ hM).mp he
    have h1 : -u.speed ≤ M := by dsimp [M]; linarith [neg_le_abs u.speed,abs_nonneg v.speed]
    have h2 : -v.speed ≤ M := by dsimp [M]; linarith [neg_le_abs v.speed,abs_nonneg u.speed]
    have h3 := mul_le_mul_of_nonneg_left h1 ht
    have h4 := mul_le_mul_of_nonneg_left h2 ht
    constructor <;> linarith

def chart (k : Fin 3) (a : ℝ × ℝ) : Point :=
  point k (max 0 a.1) a.2 (le_max_left _ _)

theorem continuous_chart (k : Fin 3) : Continuous (chart k) := by
  rw [Metric.continuous_iff]
  intro b e he
  refine ⟨e/2,by linarith,?_⟩
  intro a hab
  rw [Prod.dist_eq,Real.dist_eq,Real.dist_eq] at hab
  have h1 : |a.1-b.1| < e/2 := lt_of_le_of_lt (le_max_left _ _) hab
  have h2 : |a.2-b.2| < e/2 := lt_of_le_of_lt (le_max_right _ _) hab
  have h3 := abs_max_sub_max_le_max (0:ℝ) a.1 0 b.1
  simp only [sub_self,abs_zero,max_eq_right (abs_nonneg (a.1-b.1))] at h3
  have hs : |max 0 a.1-max 0 b.1| < e/2 := h3.trans_lt h1
  change distP (chart k a) (chart k b) < e
  have hsq : distP (chart k a) (chart k b)^2 =
      |max 0 a.1-max 0 b.1|^2 + |a.2-b.2|^2 := by
    rw [distP_sq,dsq,chart,chart,td_points,if_pos rfl]
    simp only [point,td_sq_abs]
  have h4 := (sq_lt_sq₀ (abs_nonneg (max 0 a.1-max 0 b.1)) (by linarith : 0≤e/2)).mpr hs
  have h5 := (sq_lt_sq₀ (abs_nonneg (a.2-b.2)) (by linarith : 0≤e/2)).mpr h2
  apply (sq_lt_sq₀ (distP_nonneg _ _) he.le).mp
  nlinarith [hsq]

theorem dist_target_squared (x : Point) : dist x target^2=x.rad^2+x.line^2 := by
  rw [dist_sq_def,dsq,td]
  simp [target,point]
 
theorem chart_self (z : Point) : chart z.ray (z.rad,z.line)=z := by
  unfold chart point
  simp only [max_eq_right z.nonneg]
  cases z with
  | mk k r t hn hc =>
    by_cases h : r=0
    · subst r
      have := hc rfl
      subst k
      simp
    · simp [h]

theorem proper_tripod_product : ProperSpace Point := by
  constructor
  intro x r
  let R := max 0 (r+dist x target)
  let S : Set Point := ⋃ k : Fin 3, chart k '' ((Set.Icc 0 R) ×ˢ (Set.Icc (-R) R))
  have hS : IsCompact S := isCompact_iUnion (fun k => (isCompact_Icc.prod isCompact_Icc).image (continuous_chart k))
  apply hS.of_isClosed_subset Metric.isClosed_closedBall
  intro z hz
  have hd : dist z target≤R := by
    have h := Metric.mem_closedBall.mp hz
    exact (dist_triangle z x target).trans ((add_le_add_left h _).trans (le_max_right _ _))
  have hsq := (sq_le_sq₀ (dist_nonneg : 0≤dist z target) (le_max_left 0 _)).mpr hd
  rw [dist_target_squared] at hsq
  have hR : 0≤R := le_max_left _ _
  have hr0 : 0≤z.rad := z.nonneg
  have hr1 : z.rad≤R := by
    by_contra! h
    have := (sq_lt_sq₀ hR hr0).mpr h
    nlinarith [sq_nonneg z.line]
  have ht1 : -R≤z.line := by
    by_contra! h
    have hp : 0≤-z.line := by linarith
    have := (sq_lt_sq₀ hR hp).mpr (by linarith : R < -z.line)
    nlinarith [sq_nonneg z.rad]
  have ht2 : z.line≤R := by
    by_contra! h
    have hp : 0≤z.line := by linarith
    have := (sq_lt_sq₀ hR hp).mpr h
    nlinarith [sq_nonneg z.rad]
  apply Set.mem_iUnion.mpr
  exact ⟨z.ray,⟨(z.rad,z.line),⟨⟨hr0,hr1⟩,⟨ht1,ht2⟩⟩,chart_self z⟩⟩

def axis (k l : Fin 3) (s t : ℝ) : Point :=
  if h : 0≤s then point k s t h else point l (-s) t (by linarith)

theorem axis_sq (k l : Fin 3) (hkl : k≠l) (s t u v : ℝ) :
    dsq (axis k l s t) (axis k l u v)=(s-u)^2+(t-v)^2 := by
  unfold axis
  split_ifs with hs hu
  · rw [dsq,td_points,if_pos rfl,td_sq_abs]
    rfl
  · rw [dsq,td_points,if_neg hkl]
    simp only [point]
    ring
  · rw [dsq,td_points,if_neg (Ne.symm hkl)]
    simp only [point]
    ring
  · rw [dsq,td_points,if_pos rfl,td_sq_abs]
    simp only [point]
    ring

theorem axis_left (x : Point) (l : Fin 3) : axis x.ray l x.rad x.line=x := by
  rw [axis,dif_pos x.nonneg]
  have h := chart_self x
  simpa only [chart,max_eq_right x.nonneg] using h

theorem axis_right (y : Point) (k : Fin 3) : axis k y.ray (-y.rad) y.line=y := by
  by_cases h : y.rad=0
  · have hc := y.canonical h
    cases y with
    | mk l r t hn hcanon =>
      change r=0 at h
      change l=0 at hc
      subst r
      subst l
      simp [axis,point]
  · have hp : 0<y.rad := lt_of_le_of_ne y.nonneg (Ne.symm h)
    have hn : ¬0≤-y.rad := by linarith
    rw [axis,dif_neg hn]
    simp only [neg_neg]
    have hh := chart_self y
    simpa only [chart,max_eq_right y.nonneg] using hh

theorem extended_geodesic (x y : Point) :
    ∃ g : ℝ → Point, g 0=x ∧ g 1=y ∧
      ∀ s t : ℝ, dist (g s) (g t)=|s-t| * dist x y := by
  have H (k l : Fin 3) (hkl : k≠l) (a b : ℝ)
      (hx : axis k l a x.line=x) (hy : axis k l b y.line=y) :
      ∃ g : ℝ → Point, g 0=x ∧ g 1=y ∧
        ∀ s t : ℝ, dist (g s) (g t)=|s-t| * dist x y := by
    let g := fun t : ℝ => axis k l ((1-t)*a+t*b) ((1-t)*x.line+t*y.line)
    refine ⟨g,?_,?_,?_⟩
    · simpa [g] using hx
    · simpa [g] using hy
    intro s t
    have hxy := axis_sq k l hkl a x.line b y.line
    rw [hx,hy] at hxy
    have hg := axis_sq k l hkl ((1-s)*a+s*b) ((1-s)*x.line+s*y.line)
      ((1-t)*a+t*b) ((1-t)*x.line+t*y.line)
    have hsq : dist (g s) (g t)^2 = (|s-t| * dist x y)^2 := by
      rw [dist_sq_def,mul_pow,td_sq_abs,dist_sq_def,hxy]
      rw [show dsq (g s) (g t)=_ by exact hg]
      ring
    have hnon : 0≤|s-t| * dist x y := mul_nonneg (abs_nonneg _) dist_nonneg
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp hsq with h|h
    · exact h
    · linarith [dist_nonneg (x := g s) (y := g t)]
  by_cases hxy : x.ray=y.ray
  · let l : Fin 3 := if x.ray=0 then 1 else 0
    have hl : x.ray≠l := by
      unfold l
      split
      · rename_i h
        rw [h]
        decide
      · assumption
    apply H x.ray l hl x.rad y.rad (axis_left x l)
    rw [hxy]
    exact axis_left y l
  · exact H x.ray y.ray hxy x.rad (-y.rad) (axis_left x y.ray) (axis_right y x.ray)

theorem log_norm_sq (z u : Point) :
    (log z u).speed^2+(log z u).lineSpeed^2=dsq z u := by
  by_cases hz : z.rad=0
  · simp [log,hz,dsq,td]
    ring
  · simp only [log,if_neg hz,dsq,td,signedLog]
    split <;> simp <;> ring

/-- The log germ lies at precisely its geodesic distance from the other
endpoint whenever its affine radial coordinate remains on the starting
ray. This includes all sufficiently small nonnegative times. -/
theorem log_germ_endpoint (z u : Point) (t : ℝ) (ht : 0≤t) (_ht1 : t≤1)
    (hpos : z.rad+t*(log z u).speed≥0) :
    dsq (germ z (log z u) t ht hpos) u = (1-t)^2*dsq z u := by
  unfold germ
  by_cases hz : z.rad=0
  · rw [dif_pos hz]
    rw [dsq,td_comm (point _ _ _ _) u,td_point]
    simp only [log,hz,if_true,point,dsq,td]
    by_cases hu : u.rad=0
    · simp [hu]
      ring
    · simp [hu]
      ring
  · rw [dif_neg hz]
    rw [dsq,td_comm (point _ _ _ _) u,td_point]
    simp only [log,if_neg hz,point,dsq,td,signedLog]
    by_cases hzu : z.ray=u.ray
    · rw [if_pos hzu,if_pos hzu.symm,if_pos hzu,td_sq_abs,td_sq_abs]
      ring
    · rw [if_neg hzu,if_neg (Ne.symm hzu),if_neg hzu]
      ring

theorem log_germ_geodesic_distances (z u : Point) (t : ℝ) (ht : 0≤t) (ht1 : t≤1)
    (hpos : z.rad+t*(log z u).speed≥0) :
    dist z (germ z (log z u) t ht hpos)=t*dist z u ∧
    dist (germ z (log z u) t ht hpos) u=(1-t)*dist z u := by
  have h1 : dist z (germ z (log z u) t ht hpos)^2=(t*dist z u)^2 := by
    rw [dist_sq_def,dsq_germ_base,log_norm_sq,mul_pow,dist_sq_def]
  have h2 : dist (germ z (log z u) t ht hpos) u^2=((1-t)*dist z u)^2 := by
    rw [dist_sq_def,log_germ_endpoint z u t ht ht1 hpos,mul_pow,dist_sq_def]
  have h3 : 0≤t*dist z u := mul_nonneg ht dist_nonneg
  have h4 : 0≤(1-t)*dist z u := mul_nonneg (sub_nonneg.mpr ht1) dist_nonneg
  constructor
  · rcases sq_eq_sq_iff_eq_or_eq_neg.mp h1 with h|h
    · exact h
    · linarith [dist_nonneg (x := z) (y := germ z (log z u) t ht hpos)]
  · rcases sq_eq_sq_iff_eq_or_eq_neg.mp h2 with h|h
    · exact h
    · linarith [dist_nonneg (x := germ z (log z u) t ht hpos) (y := u)]

theorem complete_tripod_product : CompleteSpace Point := by
  letI : ProperSpace Point := proper_tripod_product
  infer_instance

/-- Literal explicit proper geodesically complete midpoint-CAT(0) metric
and a maximal monotone tangential graph without a resolvent. -/
theorem proper_tripod_Minty_failure :
    ProperSpace Point ∧ CompleteSpace Point ∧
    (∀ x y : Point, ∃ g : ℝ → Point, g 0=x ∧ g 1=y ∧
      ∀ s t : ℝ, dist (g s) (g t)=|s-t| * dist x y) ∧
    (∀ x y : Point, ∃ m : Point,
      dist x m^2=dist x y^2/4 ∧ dist y m^2=dist x y^2/4 ∧
      ∀ z, dist z m^2≤(dist z x^2+dist z y^2)/2-dist x y^2/4) ∧
    ∃ G : Set Bundle, TMono G ∧
      (∀ H : Set Bundle, TMono H → G ⊆ H → H=G) ∧
      ∀ z : Point, (⟨z,log z target⟩ : Bundle) ∉ G := by
  refine ⟨proper_tripod_product,complete_tripod_product,extended_geodesic,?_,?_⟩
  · intro x y
    refine ⟨mid x y,?_,?_,CAT0_midpoint x y⟩
    · simpa only [dist_sq_def] using midpoint_left_squared x y
    · simpa only [dist_sq_def] using midpoint_right_squared x y
  · obtain ⟨G,hm,hs,hmax,hno⟩ := tangent_maximal_monotone_counterexample
    exact ⟨G,hm,hmax,hno⟩

end
end TripodMinty


#print axioms TripodMinty.a_pos
#print axioms TripodMinty.ap_pos
#print axioms TripodMinty.y_ray
#print axioms TripodMinty.v_ray
#print axioms TripodMinty.pairing_seed
#print axioms TripodMinty.seed_monotone
#print axioms TripodMinty.pair_target
#print axioms TripodMinty.pair_seed_to
#print axioms TripodMinty.f_formula
#print axioms TripodMinty.no_resolvent_seed
#print axioms TripodMinty.monotone_extension_no_resolvent
#print axioms TripodMinty.maximal_monotone_counterexample
#print axioms TripodMinty.td_nonneg
#print axioms TripodMinty.td_comm
#print axioms TripodMinty.td_triangle
#print axioms TripodMinty.td_zero_iff
#print axioms TripodMinty.td_point
#print axioms TripodMinty.pairing_eq_tip
#print axioms TripodMinty.tseed_mono
#print axioms TripodMinty.tangent_no_resolvent
#print axioms TripodMinty.tangent_maximal_monotone_counterexample
#print axioms TripodMinty.mid_line
#print axioms TripodMinty.td_sq_abs
#print axioms TripodMinty.mid_tree_left
#print axioms TripodMinty.mid_tree_right
#print axioms TripodMinty.mid_tree_CN
#print axioms TripodMinty.midpoint_left_squared
#print axioms TripodMinty.midpoint_right_squared
#print axioms TripodMinty.midpoint_CAT0_CN
#print axioms TripodMinty.distP_nonneg
#print axioms TripodMinty.distP_sq
#print axioms TripodMinty.distP_self
#print axioms TripodMinty.distP_comm
#print axioms TripodMinty.distP_eq_zero
#print axioms TripodMinty.two_cauchy
#print axioms TripodMinty.distP_triangle
#print axioms TripodMinty.dist_sq_def
#print axioms TripodMinty.CAT0_midpoint
#print axioms TripodMinty.td_points
#print axioms TripodMinty.dsq_germ_base
#print axioms TripodMinty.dsq_germ_pair
#print axioms TripodMinty.germ_polarization
#print axioms TripodMinty.germ_exists_small
#print axioms TripodMinty.continuous_chart
#print axioms TripodMinty.dist_target_squared
#print axioms TripodMinty.chart_self
#print axioms TripodMinty.proper_tripod_product
#print axioms TripodMinty.axis_sq
#print axioms TripodMinty.axis_left
#print axioms TripodMinty.axis_right
#print axioms TripodMinty.extended_geodesic
#print axioms TripodMinty.log_norm_sq
#print axioms TripodMinty.log_germ_endpoint
#print axioms TripodMinty.log_germ_geodesic_distances
#print axioms TripodMinty.complete_tripod_product
#print axioms TripodMinty.proper_tripod_Minty_failure
