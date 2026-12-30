import Mathlib.Data.Int.Basic
import Mathlib.Analysis.Convex.Combination
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic
noncomputable section
namespace Reznick

structure Point where
  x:ℤ
  y:ℤ
  z:ℤ
  deriving DecidableEq

def Closed (N a b:ℤ) (p:Point):Prop :=
  0≤p.z ∧ 0≤N*p.x-a*p.z ∧ 0≤N*p.y-b*p.z ∧
    0≤N-(N*p.x-a*p.z)-(N*p.y-b*p.z)-p.z

def Interior (N a b:ℤ) (p:Point):Prop :=
  0<p.z ∧ 0<N*p.x-a*p.z ∧ 0<N*p.y-b*p.z ∧
    0<N-(N*p.x-a*p.z)-(N*p.y-b*p.z)-p.z

def Vertices (N a b:ℤ) (p:Point):Prop:=
  p=⟨0,0,0⟩ ∨ p=⟨1,0,0⟩ ∨ p=⟨0,1,0⟩ ∨ p=⟨a,b,N⟩

def Clean (N a b:ℤ):Prop:=∀p:Point,Closed N a b p→¬ Interior N a b p→Vertices N a b p

theorem closed23 (p:Point):
    Closed 23 3 5 p↔Vertices 23 3 5 p ∨ p=⟨1,1,4⟩ ∨ p=⟨1,2,7⟩:=by
  constructor
  · intro hp
    rcases p with ⟨x,y,z⟩
    simp only [Closed] at hp
    have hz0:0≤z:=by omega
    have hz1:z≤23:=by omega
    simp only [Vertices,Point.mk.injEq]
    interval_cases z <;> omega
  · intro hp
    rcases hp with hv|he|he
    · rcases hv with rfl|rfl|rfl|rfl <;> norm_num [Closed]
    · cases he; norm_num [Closed]
    · cases he; norm_num [Closed]

theorem interior23 (p:Point):
    Interior 23 3 5 p↔p=⟨1,1,4⟩ ∨ p=⟨1,2,7⟩:=by
  constructor
  · intro hp
    rcases p with ⟨x,y,z⟩
    simp only [Interior] at hp
    have hz0:1≤z:=by omega
    have hz1:z≤22:=by omega
    simp only [Point.mk.injEq]
    interval_cases z <;> omega
  · rintro (rfl|rfl) <;> norm_num [Interior]

theorem clean23:Clean 23 3 5:=by
  intro p hp hn
  rcases (closed23 p).1 hp with hv|he
  · exact hv
  · exact False.elim (hn ((interior23 p).2 he))

theorem closed17 (p:Point):
    Closed 17 3 5 p↔Vertices 17 3 5 p ∨ p=⟨1,1,3⟩ ∨ p=⟨1,2,5⟩ ∨ p=⟨2,3,10⟩:=by
  constructor
  · intro hp
    rcases p with ⟨x,y,z⟩
    simp only [Closed] at hp
    have hz0:0≤z:=by omega
    have hz1:z≤17:=by omega
    simp only [Vertices,Point.mk.injEq]
    interval_cases z <;> omega
  · intro hp
    rcases hp with hv|he|he|he
    · rcases hv with rfl|rfl|rfl|rfl <;> norm_num [Closed]
    · cases he; norm_num [Closed]
    · cases he; norm_num [Closed]
    · cases he; norm_num [Closed]

theorem interior17 (p:Point):
    Interior 17 3 5 p↔p=⟨1,1,3⟩ ∨ p=⟨1,2,5⟩ ∨ p=⟨2,3,10⟩:=by
  constructor
  · intro hp
    rcases p with ⟨x,y,z⟩
    simp only [Interior] at hp
    have hz0:1≤z:=by omega
    have hz1:z≤16:=by omega
    simp only [Point.mk.injEq]
    interval_cases z <;> omega
  · rintro (rfl|rfl|rfl) <;> norm_num [Interior]

theorem clean17:Clean 17 3 5:=by
  intro p hp hn
  rcases (closed17 p).1 hp with hv|he
  · exact hv
  · exact False.elim (hn ((interior17 p).2 he))

def maxEval (r s t:ℤ):ℤ:=max (max 0 r) (max s t)
def minEval (r s t:ℤ):ℤ:=min (min 0 r) (min s t)
def rangeEval (r s t:ℤ):ℤ:=maxEval r s t-minEval r s t
def widthIn (N a b r s v:ℤ):ℤ:=rangeEval r s (a*r+b*s+N*v)
def Nonzero (r s v:ℤ):Prop:=r≠0 ∨ s≠0 ∨ v≠0

theorem maxEval_bounds (r s t:ℤ):
    0≤maxEval r s t ∧ r≤maxEval r s t ∧ s≤maxEval r s t ∧ t≤maxEval r s t:=by
  unfold maxEval
  exact ⟨(le_max_left _ _).trans (le_max_left _ _),(le_max_right _ _).trans (le_max_left _ _),
    (le_max_left _ _).trans (le_max_right _ _),(le_max_right _ _).trans (le_max_right _ _)⟩

theorem minEval_bounds (r s t:ℤ):
    minEval r s t≤0 ∧ minEval r s t≤r ∧ minEval r s t≤s ∧ minEval r s t≤t:=by
  unfold minEval
  exact ⟨(min_le_left _ _).trans (min_le_left _ _),(min_le_left _ _).trans (min_le_right _ _),
    (min_le_right _ _).trans (min_le_left _ _),(min_le_right _ _).trans (min_le_right _ _)⟩

theorem small_width_implies_bounds (r s t:ℤ) (h:rangeEval r s t≤2):
    -2≤r ∧ r≤2 ∧ -2≤s ∧ s≤2 ∧ -2≤t ∧ t≤2 ∧
    r-s≤2 ∧ s-r≤2 ∧ r-t≤2 ∧ t-r≤2 ∧ s-t≤2 ∧ t-s≤2:=by
  have h1:=maxEval_bounds r s t
  have h2:=minEval_bounds r s t
  unfold rangeEval at h
  omega

theorem width23_lower (r s v:ℤ) (hn:Nonzero r s v):3≤widthIn 23 3 5 r s v:=by
  by_contra h
  have hw:rangeEval r s (3*r+5*s+23*v)≤2:=by unfold widthIn at h; omega
  let t:=3*r+5*s+23*v
  have he:t=3*r+5*s+23*v:=rfl
  have hb:=small_width_implies_bounds r s t hw
  obtain ⟨hr0,hr1,hs0,hs1,ht0,ht1,hrs,hsr,hrt,htr,hst,hts⟩:=hb
  unfold Nonzero at hn
  interval_cases r <;> interval_cases s <;> omega

theorem width17_lower (r s v:ℤ) (hn:Nonzero r s v):3≤widthIn 17 3 5 r s v:=by
  by_contra h
  have hw:rangeEval r s (3*r+5*s+17*v)≤2:=by unfold widthIn at h; omega
  let t:=3*r+5*s+17*v
  have he:t=3*r+5*s+17*v:=rfl
  have hb:=small_width_implies_bounds r s t hw
  obtain ⟨hr0,hr1,hs0,hs1,ht0,ht1,hrs,hsr,hrt,htr,hst,hts⟩:=hb
  unfold Nonzero at hn
  interval_cases r <;> interval_cases s <;> omega

theorem width23_attains:widthIn 23 3 5 1 0 0=3:=by norm_num [widthIn,rangeEval,maxEval,minEval]
theorem width17_attains:widthIn 17 3 5 3 2 (-1)=3:=by norm_num [widthIn,rangeEval,maxEval,minEval]

def functional (r s v:ℤ) (p:Point):ℤ:=r*p.x+s*p.y+v*p.z

theorem plane23_empty:∀ p:Point,Interior 23 3 5 p→functional 1 0 0 p≠2:=by
  intro p hp
  rcases (interior23 p).1 hp with rfl|rfl <;> norm_num [functional]

theorem plane17_empty:∀ p:Point,Interior 17 3 5 p→functional 3 2 (-1) p≠1:=by
  intro p hp
  rcases (interior17 p).1 hp with rfl|rfl|rfl <;> norm_num [functional]

abbrev R3:=ℝ×ℝ×ℝ

def embed (p:Point):R3:=(p.x,p.y,p.z)
def vertex (N a b:ℝ):Fin 4→R3 :=
  ![(0,0,0),(1,0,0),(0,1,0),(a,b,N)]

def tetrahedron (N a b:ℝ):Set R3:=convexHull ℝ (Set.range (vertex N a b))

def rClosed (N a b:ℝ):Set R3:=
  {p|0≤p.2.2 ∧ 0≤N*p.1-a*p.2.2 ∧ 0≤N*p.2.1-b*p.2.2 ∧
    0≤N-(N*p.1-a*p.2.2)-(N*p.2.1-b*p.2.2)-p.2.2}

def rInterior (N a b:ℝ):Set R3:=
  {p|0<p.2.2 ∧ 0<N*p.1-a*p.2.2 ∧ 0<N*p.2.1-b*p.2.2 ∧
    0<N-(N*p.1-a*p.2.2)-(N*p.2.1-b*p.2.2)-p.2.2}

theorem rClosed_convex (N a b:ℝ):Convex ℝ (rClosed N a b):=by
  intro p hp q hq u v hu hv huv
  rcases p with ⟨x,y,z⟩
  rcases q with ⟨x',y',z'⟩
  change 0≤z ∧ 0≤N*x-a*z ∧ 0≤N*y-b*z ∧
    0≤N-(N*x-a*z)-(N*y-b*z)-z at hp
  change 0≤z' ∧ 0≤N*x'-a*z' ∧ 0≤N*y'-b*z' ∧
    0≤N-(N*x'-a*z')-(N*y'-b*z')-z' at hq
  change 0≤u*z+v*z' ∧ 0≤N*(u*x+v*x')-a*(u*z+v*z') ∧
    0≤N*(u*y+v*y')-b*(u*z+v*z') ∧
    0≤N-(N*(u*x+v*x')-a*(u*z+v*z'))-(N*(u*y+v*y')-b*(u*z+v*z'))-(u*z+v*z')
  refine ⟨add_nonneg (mul_nonneg hu hp.1) (mul_nonneg hv hq.1),?_,?_,?_⟩
  · nlinarith only [mul_nonneg hu hp.2.1,mul_nonneg hv hq.2.1]
  · nlinarith only [mul_nonneg hu hp.2.2.1,mul_nonneg hv hq.2.2.1]
  · nlinarith only [mul_nonneg hu hp.2.2.2,mul_nonneg hv hq.2.2.2,congrArg (fun t:ℝ=>N*t) huv]

def baryWeights (N a b:ℝ) (p:R3):Fin 4→ℝ :=
  ![(N-(N*p.1-a*p.2.2)-(N*p.2.1-b*p.2.2)-p.2.2)/N,
    (N*p.1-a*p.2.2)/N,(N*p.2.1-b*p.2.2)/N,p.2.2/N]

theorem tetrahedron_eq_rClosed (N a b:ℝ) (hN:0<N):
    tetrahedron N a b=rClosed N a b:=by
  apply le_antisymm
  · apply convexHull_min _ (rClosed_convex N a b)
    rintro p ⟨i,rfl⟩
    fin_cases i <;> simp [vertex,rClosed,hN.le,mul_comm]
  · intro p hp
    rcases p with ⟨x,y,z⟩
    have hn:∀i:Fin 4,0≤baryWeights N a b (x,y,z) i:=by
      change 0≤z ∧ 0≤N*x-a*z ∧ 0≤N*y-b*z ∧ 0≤N-(N*x-a*z)-(N*y-b*z)-z at hp
      intro i
      fin_cases i
      · exact div_nonneg hp.2.2.2 hN.le
      · exact div_nonneg hp.2.1 hN.le
      · exact div_nonneg hp.2.2.1 hN.le
      · exact div_nonneg hp.1 hN.le
    have hs:∑i:Fin 4,baryWeights N a b (x,y,z) i=1:=by
      simp [baryWeights,Fin.sum_univ_succ]
      field_simp
      ring
    have hm:∑i:Fin 4,baryWeights N a b (x,y,z) i•vertex N a b i∈tetrahedron N a b:=by
      exact (convex_convexHull ℝ _).sum_mem (fun i _=>hn i) hs
        (fun i _=>subset_convexHull ℝ _ ⟨i,rfl⟩)
    have he:∑i:Fin 4,baryWeights N a b (x,y,z) i•vertex N a b i=(x,y,z):=by
      simp [baryWeights,vertex,Fin.sum_univ_succ,Prod.smul_mk,Prod.mk_add_mk]
      constructor
      · field_simp; ring
      constructor
      · field_simp; ring
      · field_simp
    exact he ▸ hm

theorem lattice_closed_iff (N a b:ℤ) (hN:0<N) (p:Point):
    embed p∈tetrahedron (N:ℝ) a b↔Closed N a b p:=by
  rw [tetrahedron_eq_rClosed _ _ _ (by exact_mod_cast hN)]
  change (0≤(p.z:ℝ) ∧ 0≤(N:ℝ)*p.x-a*p.z ∧ 0≤(N:ℝ)*p.y-b*p.z ∧
    0≤(N:ℝ)-((N:ℝ)*p.x-a*p.z)-((N:ℝ)*p.y-b*p.z)-p.z) ↔ _
  unfold Closed
  norm_cast

theorem lattice_strict_iff (N a b:ℤ) (p:Point):
    embed p∈rInterior (N:ℝ) a b↔Interior N a b p:=by
  change (0<(p.z:ℝ) ∧ 0<(N:ℝ)*p.x-a*p.z ∧ 0<(N:ℝ)*p.y-b*p.z ∧
    0<(N:ℝ)-((N:ℝ)*p.x-a*p.z)-((N:ℝ)*p.y-b*p.z)-p.z) ↔ _
  unfold Interior
  norm_cast

theorem rInterior_open (N a b:ℝ):IsOpen (rInterior N a b):=by
  have hx:Continuous (fun p:R3=>p.1):=continuous_fst
  have hy:Continuous (fun p:R3=>p.2.1):=continuous_fst.comp continuous_snd
  have hz:Continuous (fun p:R3=>p.2.2):=continuous_snd.comp continuous_snd
  have h1:Continuous (fun p:R3=>N*p.1-a*p.2.2):=(continuous_const.mul hx).sub (continuous_const.mul hz)
  have h2:Continuous (fun p:R3=>N*p.2.1-b*p.2.2):=(continuous_const.mul hy).sub (continuous_const.mul hz)
  have h3:Continuous (fun p:R3=>N-(N*p.1-a*p.2.2)-(N*p.2.1-b*p.2.2)-p.2.2):=
    ((continuous_const.sub h1).sub h2).sub hz
  exact (isOpen_lt continuous_const hz).inter ((isOpen_lt continuous_const h1).inter
    ((isOpen_lt continuous_const h2).inter (isOpen_lt continuous_const h3)))

theorem move_x_dist (x y z d:ℝ):
    dist ((x+d,y,z):R3) (x,y,z)=|d|:=by
  simp [Prod.dist_eq,abs_nonneg]
theorem move_y_dist (x y z d:ℝ):
    dist ((x,y+d,z):R3) (x,y,z)=|d|:=by
  simp [Prod.dist_eq,abs_nonneg]
theorem move_z_dist (x y z d:ℝ):
    dist ((x,y,z+d):R3) (x,y,z)=|d|:=by
  simp [Prod.dist_eq,abs_nonneg]

theorem actual_interior_eq (N a b:ℝ) (hN:0<N):
    interior (tetrahedron N a b)=rInterior N a b:=by
  rw [tetrahedron_eq_rClosed N a b hN]
  apply le_antisymm
  · intro p hp
    have hc:p∈rClosed N a b:=interior_subset hp
    obtain ⟨ε,hε,hball⟩:=Metric.mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hp)
    rcases p with ⟨x,y,z⟩
    change 0≤z ∧ 0≤N*x-a*z ∧ 0≤N*y-b*z ∧
      0≤N-(N*x-a*z)-(N*y-b*z)-z at hc
    change 0<z ∧ 0<N*x-a*z ∧ 0<N*y-b*z ∧
      0<N-(N*x-a*z)-(N*y-b*z)-z
    have hsmall:|-(ε/2)|<ε:=abs_lt.2 ⟨by linarith,by linarith⟩
    have hsmall':|ε/2|<ε:=abs_lt.2 ⟨by linarith,by linarith⟩
    have hpos:0<N*(ε/2):=mul_pos hN (by linarith)
    refine ⟨?_,?_,?_,?_⟩
    · by_contra hn
      have hmem:((x,y,z+ -(ε/2)):R3)∈Metric.ball (x,y,z) ε:=Metric.mem_ball.2 (by rw [move_z_dist]; exact hsmall)
      have hh:=hball hmem
      have hz:0≤z+ -(ε/2):=hh.1
      linarith
    · by_contra hn
      have hmem:((x+ -(ε/2),y,z):R3)∈Metric.ball (x,y,z) ε:=Metric.mem_ball.2 (by rw [move_x_dist]; exact hsmall)
      have hh:=hball hmem
      have hx:0≤N*(x+ -(ε/2))-a*z:=hh.2.1
      nlinarith only [hn,hx,hpos]
    · by_contra hn
      have hmem:((x,y+ -(ε/2),z):R3)∈Metric.ball (x,y,z) ε:=Metric.mem_ball.2 (by rw [move_y_dist]; exact hsmall)
      have hh:=hball hmem
      have hy:0≤N*(y+ -(ε/2))-b*z:=hh.2.2.1
      nlinarith only [hn,hy,hpos]
    · by_contra hn
      have hmem:((x+ε/2,y,z):R3)∈Metric.ball (x,y,z) ε:=Metric.mem_ball.2 (by rw [move_x_dist]; exact hsmall')
      have hh:=hball hmem
      have hz:0≤N-(N*(x+ε/2)-a*z)-(N*y-b*z)-z:=hh.2.2.2
      nlinarith only [hn,hz,hpos]
  · apply interior_maximal _ (rInterior_open N a b)
    intro p hp
    exact ⟨hp.1.le,hp.2.1.le,hp.2.2.1.le,hp.2.2.2.le⟩

theorem lattice_actual_interior_iff (N a b:ℤ) (hN:0<N) (p:Point):
    embed p∈interior (tetrahedron (N:ℝ) a b)↔Interior N a b p:=by
  rw [actual_interior_eq _ _ _ (by exact_mod_cast hN),lattice_strict_iff]

def realFunctional (r s v:ℤ) (p:R3):ℝ:=
  (r:ℝ)*p.1+(s:ℝ)*p.2.1+(v:ℝ)*p.2.2

theorem functional_bounds_on_tetrahedron (N a b:ℤ) (hN:0<N) (r s v:ℤ) (p:R3)
    (hp:p∈tetrahedron (N:ℝ) a b):
    (minEval r s (a*r+b*s+N*v):ℝ)≤realFunctional r s v p ∧
      realFunctional r s v p≤(maxEval r s (a*r+b*s+N*v):ℝ):=by
  rw [tetrahedron_eq_rClosed _ _ _ (by exact_mod_cast hN)] at hp
  let t:=a*r+b*s+N*v
  let lo:ℝ:=minEval r s t
  let hi:ℝ:=maxEval r s t
  let x:ℝ:=(N:ℝ)*p.1-a*p.2.2
  let y:ℝ:=(N:ℝ)*p.2.1-b*p.2.2
  let z:ℝ:=p.2.2
  let w:ℝ:=(N:ℝ)-x-y-z
  have hp':0≤z ∧ 0≤x ∧ 0≤y ∧ 0≤w:=hp
  have hsum:w+x+y+z=(N:ℝ):=by unfold w; ring
  have he:(N:ℝ)*realFunctional r s v p=(r:ℝ)*x+(s:ℝ)*y+(t:ℝ)*z:=by
    unfold realFunctional x y z t
    push_cast
    ring
  have hhN:0<(N:ℝ):=by exact_mod_cast hN
  have hlo:=minEval_bounds r s t
  have hhi:=maxEval_bounds r s t
  have hlo0:lo≤0:=by unfold lo; exact_mod_cast hlo.1
  have hlor:lo≤(r:ℝ):=by unfold lo; exact_mod_cast hlo.2.1
  have hlos:lo≤(s:ℝ):=by unfold lo; exact_mod_cast hlo.2.2.1
  have hlot:lo≤(t:ℝ):=by unfold lo; exact_mod_cast hlo.2.2.2
  have hhi0:0≤hi:=by unfold hi; exact_mod_cast hhi.1
  have hhir:(r:ℝ)≤hi:=by unfold hi; exact_mod_cast hhi.2.1
  have hhis:(s:ℝ)≤hi:=by unfold hi; exact_mod_cast hhi.2.2.1
  have hhit:(t:ℝ)≤hi:=by unfold hi; exact_mod_cast hhi.2.2.2
  change lo≤realFunctional r s v p ∧ realFunctional r s v p≤hi
  constructor
  · apply (mul_le_mul_iff_right₀ hhN).1
    nlinarith only [he,congrArg (fun q:ℝ=>lo*q) hsum,
      mul_nonneg (sub_nonneg.mpr hlo0) hp'.2.2.2,mul_nonneg (sub_nonneg.mpr hlor) hp'.2.1,
      mul_nonneg (sub_nonneg.mpr hlos) hp'.2.2.1,mul_nonneg (sub_nonneg.mpr hlot) hp'.1]
  · apply (mul_le_mul_iff_right₀ hhN).1
    nlinarith only [he,congrArg (fun q:ℝ=>hi*q) hsum,
      mul_nonneg hhi0 hp'.2.2.2,mul_nonneg (sub_nonneg.mpr hhir) hp'.2.1,
      mul_nonneg (sub_nonneg.mpr hhis) hp'.2.2.1,mul_nonneg (sub_nonneg.mpr hhit) hp'.1]

theorem maxEval_choice (r s t:ℤ):
    maxEval r s t=0 ∨ maxEval r s t=r ∨ maxEval r s t=s ∨ maxEval r s t=t:=by
  unfold maxEval
  rcases max_choice (max 0 r) (max s t) with h|h
  · rw [h]
    rcases max_choice (0:ℤ) r with h|h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · rw [h]
    rcases max_choice s t with h|h
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr h))

theorem minEval_choice (r s t:ℤ):
    minEval r s t=0 ∨ minEval r s t=r ∨ minEval r s t=s ∨ minEval r s t=t:=by
  unfold minEval
  rcases min_choice (min 0 r) (min s t) with h|h
  · rw [h]
    rcases min_choice (0:ℤ) r with h|h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · rw [h]
    rcases min_choice s t with h|h
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr h))

theorem attainable_vertex_eval (N a b r s v k:ℤ)
    (hk:k=0 ∨ k=r ∨ k=s ∨ k=a*r+b*s+N*v):
    (k:ℝ)∈realFunctional r s v '' tetrahedron (N:ℝ) a b:=by
  rcases hk with rfl|rfl|rfl|rfl
  · exact ⟨vertex (N:ℝ) a b 0,subset_convexHull ℝ _ ⟨0,rfl⟩,by simp [vertex,realFunctional]⟩
  · exact ⟨vertex (N:ℝ) a b 1,subset_convexHull ℝ _ ⟨1,rfl⟩,by simp [vertex,realFunctional]⟩
  · exact ⟨vertex (N:ℝ) a b 2,subset_convexHull ℝ _ ⟨2,rfl⟩,by simp [vertex,realFunctional]⟩
  · refine ⟨vertex (N:ℝ) a b 3,subset_convexHull ℝ _ ⟨3,rfl⟩,?_⟩
    simp [vertex,realFunctional]
    ring

theorem actual_functional_extrema (N a b:ℤ) (hN:0<N) (r s v:ℤ):
    IsLeast (realFunctional r s v '' tetrahedron (N:ℝ) a b) (minEval r s (a*r+b*s+N*v):ℝ) ∧
    IsGreatest (realFunctional r s v '' tetrahedron (N:ℝ) a b) (maxEval r s (a*r+b*s+N*v):ℝ):=by
  refine ⟨⟨attainable_vertex_eval N a b r s v _ (minEval_choice _ _ _),?_⟩,
    ⟨attainable_vertex_eval N a b r s v _ (maxEval_choice _ _ _),?_⟩⟩
  · rintro _ ⟨p,hp,rfl⟩
    exact (functional_bounds_on_tetrahedron N a b hN r s v p hp).1
  · rintro _ ⟨p,hp,rfl⟩
    exact (functional_bounds_on_tetrahedron N a b hN r s v p hp).2

def actual_direction_width (N a b r s v:ℤ):ℝ:=
    sSup (realFunctional r s v '' tetrahedron (N:ℝ) a b) -
    sInf (realFunctional r s v '' tetrahedron (N:ℝ) a b)

theorem actual_direction_width_eq (N a b:ℤ) (hN:0<N) (r s v:ℤ):
    actual_direction_width N a b r s v=(widthIn N a b r s v:ℝ):=by
  unfold actual_direction_width widthIn rangeEval
  obtain ⟨hlo,hhi⟩:=actual_functional_extrema N a b hN r s v
  rw [hhi.csSup_eq,hlo.csInf_eq,Int.cast_sub]

theorem rClosed_closed (N a b:ℝ):IsClosed (rClosed N a b):=by
  have hx:Continuous (fun p:R3=>p.1):=continuous_fst
  have hy:Continuous (fun p:R3=>p.2.1):=continuous_fst.comp continuous_snd
  have hz:Continuous (fun p:R3=>p.2.2):=continuous_snd.comp continuous_snd
  have h1:Continuous (fun p:R3=>N*p.1-a*p.2.2):=(continuous_const.mul hx).sub (continuous_const.mul hz)
  have h2:Continuous (fun p:R3=>N*p.2.1-b*p.2.2):=(continuous_const.mul hy).sub (continuous_const.mul hz)
  have h3:Continuous (fun p:R3=>N-(N*p.1-a*p.2.2)-(N*p.2.1-b*p.2.2)-p.2.2):=
    ((continuous_const.sub h1).sub h2).sub hz
  exact (isClosed_le continuous_const hz).inter ((isClosed_le continuous_const h1).inter
    ((isClosed_le continuous_const h2).inter (isClosed_le continuous_const h3)))

theorem actual_tetra_closed (N a b:ℝ) (hN:0<N):IsClosed (tetrahedron N a b):=by
  rw [tetrahedron_eq_rClosed N a b hN]
  exact rClosed_closed N a b

theorem actual_vertex_of_integer_vertex (N a b:ℤ) (p:Point) (hp:Vertices N a b p):
    embed p∈Set.range (vertex (N:ℝ) a b):=by
  rcases hp with rfl|rfl|rfl|rfl
  · exact ⟨0,by norm_num [embed,vertex]⟩
  · exact ⟨1,by norm_num [embed,vertex]⟩
  · refine ⟨2,?_⟩
    change ((0,1,0):R3)=embed ⟨0,1,0⟩
    norm_num [embed]
  · refine ⟨3,?_⟩
    change ((a:ℝ),(b:ℝ),(N:ℝ))=embed ⟨a,b,N⟩
    rfl

theorem actual_frontier_clean (N a b:ℤ) (hN:0<N) (hC:Clean N a b):
    ∀ p:Point,embed p∈frontier (tetrahedron (N:ℝ) a b)→embed p∈Set.range (vertex (N:ℝ) a b):=by
  intro p hp
  unfold frontier at hp
  rw [(actual_tetra_closed _ _ _ (by exact_mod_cast hN)).closure_eq,Set.mem_diff] at hp
  exact actual_vertex_of_integer_vertex N a b p
    (hC p ((lattice_closed_iff N a b hN p).1 hp.1)
      (fun he=>hp.2 ((lattice_actual_interior_iff N a b hN p).2 he)))

def latticeWidths (N a b:ℤ):Set ℝ:=
    {w|∃ r s v:ℤ,Nonzero r s v ∧ w=actual_direction_width N a b r s v}

theorem actual_width23_min:IsLeast (latticeWidths 23 3 5) 3:=by
  refine ⟨⟨1,0,0,Or.inl (by norm_num),?_⟩,?_⟩
  · rw [actual_direction_width_eq _ _ _ (by norm_num),width23_attains]
    norm_num
  · rintro w ⟨r,s,v,hn,rfl⟩
    rw [actual_direction_width_eq _ _ _ (by norm_num)]
    exact_mod_cast width23_lower r s v hn

theorem actual_width17_min:IsLeast (latticeWidths 17 3 5) 3:=by
  refine ⟨⟨3,2,-1,Or.inl (by norm_num),?_⟩,?_⟩
  · rw [actual_direction_width_eq _ _ _ (by norm_num),width17_attains]
    norm_num
  · rintro w ⟨r,s,v,hn,rfl⟩
    rw [actual_direction_width_eq _ _ _ (by norm_num)]
    exact_mod_cast width17_lower r s v hn

theorem realFunctional_embed (r s v:ℤ) (p:Point):
    realFunctional r s v (embed p)=(functional r s v p:ℝ):=by
  simp [realFunctional,embed,functional]

/-- Literal counterexample to every-intermediate-plane assertion: the real
    tetrahedron is clean, it has precisely two interior lattice points,
    its minimum lattice width is three, attained by x, but the intermediate
    plane x=2 has no strict interior lattice point. -/
theorem reznick23_counterexample :
    (∀ p:Point,embed p∈frontier (tetrahedron 23 3 5)→embed p∈Set.range (vertex 23 3 5)) ∧
    (∀ p:Point,embed p∈interior (tetrahedron 23 3 5)↔p=⟨1,1,4⟩ ∨ p=⟨1,2,7⟩) ∧
    IsLeast (latticeWidths 23 3 5) 3 ∧
    actual_direction_width 23 3 5 1 0 0=3 ∧
    sInf (realFunctional 1 0 0 '' tetrahedron 23 3 5)<2 ∧
    (2:ℝ)<sSup (realFunctional 1 0 0 '' tetrahedron 23 3 5) ∧
    (∀ p:Point,embed p∈interior (tetrahedron 23 3 5)→ realFunctional 1 0 0 (embed p)≠2) :=by
  refine ⟨by exact actual_frontier_clean 23 3 5 (by norm_num) clean23,
    ?_,actual_width23_min,?_,?_,?_,?_⟩
  · intro p
    exact (lattice_actual_interior_iff 23 3 5 (by norm_num) p).trans (interior23 p)
  · rw [actual_direction_width_eq _ _ _ (by norm_num),width23_attains]; norm_num
  · obtain ⟨hlo,_⟩:=actual_functional_extrema 23 3 5 (by norm_num) 1 0 0
    change sInf (realFunctional 1 0 0 '' tetrahedron ((23:ℤ):ℝ) ((3:ℤ):ℝ) ((5:ℤ):ℝ))<2
    rw [hlo.csInf_eq]
    norm_num [minEval]
  · obtain ⟨_,hhi⟩:=actual_functional_extrema 23 3 5 (by norm_num) 1 0 0
    change (2:ℝ)<sSup (realFunctional 1 0 0 '' tetrahedron ((23:ℤ):ℝ) ((3:ℤ):ℝ) ((5:ℤ):ℝ))
    rw [hhi.csSup_eq]
    norm_num [maxEval]
  · intro p hp
    rw [realFunctional_embed]
    have hh:=plane23_empty p ((lattice_actual_interior_iff 23 3 5 (by norm_num) p).1 hp)
    exact_mod_cast hh

/-- Second literal counterexample, with three interior lattice points and
    width three (strictly below k+1), all lying in functional plane two. -/
theorem reznick17_counterexample :
    (∀ p:Point,embed p∈frontier (tetrahedron 17 3 5)→embed p∈Set.range (vertex 17 3 5)) ∧
    (∀ p:Point,embed p∈interior (tetrahedron 17 3 5)↔p=⟨1,1,3⟩ ∨ p=⟨1,2,5⟩ ∨ p=⟨2,3,10⟩) ∧
    IsLeast (latticeWidths 17 3 5) 3 ∧
    actual_direction_width 17 3 5 3 2 (-1)=3 ∧
    sInf (realFunctional 3 2 (-1) '' tetrahedron 17 3 5)<1 ∧
    (1:ℝ)<sSup (realFunctional 3 2 (-1) '' tetrahedron 17 3 5) ∧
    (∀ p:Point,embed p∈interior (tetrahedron 17 3 5)→ realFunctional 3 2 (-1) (embed p)≠1) :=by
  refine ⟨by exact actual_frontier_clean 17 3 5 (by norm_num) clean17,
    ?_,actual_width17_min,?_,?_,?_,?_⟩
  · intro p
    exact (lattice_actual_interior_iff 17 3 5 (by norm_num) p).trans (interior17 p)
  · rw [actual_direction_width_eq _ _ _ (by norm_num),width17_attains]; norm_num
  · obtain ⟨hlo,_⟩:=actual_functional_extrema 17 3 5 (by norm_num) 3 2 (-1)
    change sInf (realFunctional 3 2 (-1) '' tetrahedron ((17:ℤ):ℝ) ((3:ℤ):ℝ) ((5:ℤ):ℝ))<1
    rw [hlo.csInf_eq]
    norm_num [minEval]
  · obtain ⟨_,hhi⟩:=actual_functional_extrema 17 3 5 (by norm_num) 3 2 (-1)
    change (1:ℝ)<sSup (realFunctional 3 2 (-1) '' tetrahedron ((17:ℤ):ℝ) ((3:ℤ):ℝ) ((5:ℤ):ℝ))
    rw [hhi.csSup_eq]
    norm_num [maxEval]
  · intro p hp
    rw [realFunctional_embed]
    have hh:=plane17_empty p ((lattice_actual_interior_iff 17 3 5 (by norm_num) p).1 hp)
    exact_mod_cast hh

end Reznick

#print axioms Reznick.closed23
#print axioms Reznick.interior23
#print axioms Reznick.clean23
#print axioms Reznick.closed17
#print axioms Reznick.interior17
#print axioms Reznick.clean17
#print axioms Reznick.maxEval_bounds
#print axioms Reznick.minEval_bounds
#print axioms Reznick.small_width_implies_bounds
#print axioms Reznick.width23_lower
#print axioms Reznick.width17_lower
#print axioms Reznick.width23_attains
#print axioms Reznick.width17_attains
#print axioms Reznick.plane23_empty
#print axioms Reznick.plane17_empty
#print axioms Reznick.rClosed_convex
#print axioms Reznick.tetrahedron_eq_rClosed
#print axioms Reznick.lattice_closed_iff
#print axioms Reznick.lattice_strict_iff
#print axioms Reznick.rInterior_open
#print axioms Reznick.move_x_dist
#print axioms Reznick.move_y_dist
#print axioms Reznick.move_z_dist
#print axioms Reznick.actual_interior_eq
#print axioms Reznick.lattice_actual_interior_iff
#print axioms Reznick.functional_bounds_on_tetrahedron
#print axioms Reznick.maxEval_choice
#print axioms Reznick.minEval_choice
#print axioms Reznick.attainable_vertex_eval
#print axioms Reznick.actual_functional_extrema
#print axioms Reznick.actual_direction_width_eq
#print axioms Reznick.rClosed_closed
#print axioms Reznick.actual_tetra_closed
#print axioms Reznick.actual_vertex_of_integer_vertex
#print axioms Reznick.actual_frontier_clean
#print axioms Reznick.actual_width23_min
#print axioms Reznick.actual_width17_min
#print axioms Reznick.realFunctional_embed
#print axioms Reznick.reznick23_counterexample
#print axioms Reznick.reznick17_counterexample
