import Mathlib.Data.Rat.Defs
import Mathlib.Tactic

namespace Vorobtsov

structure Vec where
  u : ℚ
  x : ℚ
  y : ℚ
deriving DecidableEq

def scale (k : ℚ) (A : Vec) : Vec := ⟨k*A.u,k*A.x,k*A.y⟩
def add (A B : Vec) : Vec := ⟨A.u+B.u,A.x+B.x,A.y+B.y⟩

def C (c t : ℚ) (A : Vec) : ℚ := c*A.u^2+3*A.x^2-3*t*A.y^2
def J (c t : ℚ) (A B : Vec) : ℚ := c*A.u*B.u+3*A.x*B.x-3*t*A.y*B.y

def quad (A B N : Vec) (a b : ℚ) : Vec :=
  add (add (scale (a^2) A) (scale (b^2) B)) (scale (a*b) N)

theorem quartic_expansion (c t : ℚ) (A B N : Vec) (a b : ℚ) :
    C c t (quad A B N a b) =
      a^4*C c t A+b^4*C c t B+2*a^3*b*J c t A N+2*a*b^3*J c t B N+
      a^2*b^2*(C c t N+2*J c t A B) := by
  rcases A with ⟨u,x,y⟩
  rcases B with ⟨v,z,w⟩
  rcases N with ⟨p,q,r⟩
  simp [C,J,quad,scale,add]
  ring

theorem quartic_iff (c t : ℚ) (A B N : Vec) :
    (∀ a b,C c t (quad A B N a b)=0) ↔
    C c t A=0 ∧ C c t B=0 ∧ J c t A N=0 ∧ J c t B N=0 ∧ C c t N= -2*J c t A B := by
  constructor
  · intro h
    have h1 := h 1 0
    have h2 := h 0 1
    have h3 := h 1 1
    have h4 := h 1 (-1)
    have h5 := h 1 2
    rw [quartic_expansion] at h1 h2 h3 h4 h5
    norm_num at h1 h2 h3 h4 h5
    refine ⟨h1,h2,?_,?_,?_⟩
    · linarith
    · linarith
    · linarith
  · rintro ⟨hA,hB,h1,h2,h3⟩ a b
    rw [quartic_expansion,hA,hB,h1,h2,h3]
    ring

theorem C_scale (c t k : ℚ) (A : Vec) : C c t (scale k A)=k^2*C c t A := by
  simp [C,scale]
  ring

theorem J_scale_left (c t k : ℚ) (A B : Vec) : J c t (scale k A) B=k*J c t A B := by
  simp [J,scale]
  ring

theorem J_scale_right (c t k : ℚ) (A B : Vec) : J c t A (scale k B)=k*J c t A B := by
  simp [J,scale]
  ring

def swapX (A : Vec) : Vec := ⟨A.u,-A.x,A.y⟩
def swapY (A : Vec) : Vec := ⟨A.u,A.x,-A.y⟩
def swapBoth (A : Vec) : Vec := ⟨A.u,-A.x,-A.y⟩

def dirX (c t : ℚ) (A : Vec) : Vec := ⟨-3*t*A.y,0,-c*A.u⟩
def dirY (c : ℚ) (A : Vec) : Vec := ⟨3*A.x,-c*A.u,0⟩
def dirBoth (t : ℚ) (A : Vec) : Vec := ⟨0,-t*A.y,-A.x⟩

theorem pairX (c t : ℚ) (A : Vec) (h : C c t A=0) :
    J c t A (swapX A)= -6*A.x^2 := by
  unfold C at h
  unfold J swapX
  simp only
  linarith

theorem pairY (c t : ℚ) (A : Vec) (h : C c t A=0) :
    J c t A (swapY A)=6*t*A.y^2 := by
  unfold C at h
  unfold J swapY
  simp only
  linarith

theorem pairBoth (c t : ℚ) (A : Vec) (h : C c t A=0) :
    J c t A (swapBoth A)=2*c*A.u^2 := by
  unfold C at h
  unfold J swapBoth
  simp only
  linarith

theorem normDirX (c t : ℚ) (A : Vec) (h : C c t A=0) :
    C c t (dirX c t A)=9*t*c*A.x^2 := by
  unfold C at h
  unfold C dirX
  simp only
  linear_combination -3*t*c*h

theorem normDirY (c t : ℚ) (A : Vec) (h : C c t A=0) :
    C c t (dirY c A)=9*t*c*A.y^2 := by
  unfold C at h
  unfold C dirY
  simp only
  linear_combination 3*c*h

theorem normDirBoth (c t : ℚ) (A : Vec) (h : C c t A=0) :
    C c t (dirBoth t A)=t*c*A.u^2 := by
  unfold C at h
  unfold C dirBoth
  simp only
  linear_combination -t*h

theorem orthogonalX (c t : ℚ) (A : Vec) : J c t A (dirX c t A)=0 ∧ J c t (swapX A) (dirX c t A)=0 := by
  constructor <;> simp [J,dirX,swapX] <;> ring

theorem orthogonalY (c t : ℚ) (A : Vec) : J c t A (dirY c A)=0 ∧ J c t (swapY A) (dirY c A)=0 := by
  constructor <;> simp [J,dirY,swapY] <;> ring

theorem orthogonalBoth (c t : ℚ) (A : Vec) : J c t A (dirBoth t A)=0 ∧ J c t (swapBoth A) (dirBoth t A)=0 := by
  constructor <;> simp [J,dirBoth,swapBoth] <;> ring

theorem vec_ext (A B : Vec) (hu : A.u=B.u) (hx : A.x=B.x) (hy : A.y=B.y) : A=B := by
  cases A
  cases B
  simp_all

theorem orthogonalX_iff (c t : ℚ) (A N : Vec) (hc : c≠0) (hu : A.u≠0) (hx : A.x≠0) :
    (J c t A N=0 ∧ J c t (swapX A) N=0) ↔ ∃ k : ℚ,N=scale k (dirX c t A) := by
  constructor
  · rintro ⟨h1,h2⟩
    have h1' := h1
    have h2' := h2
    simp only [J,swapX] at h1' h2'
    have hz : 6*A.x*N.x=0 := by linear_combination h1'-h2'
    have hzero : N.x=0 := (mul_eq_zero.mp hz).resolve_left (mul_ne_zero (by norm_num) hx)
    refine ⟨-N.y/(c*A.u),vec_ext _ _ ?_ ?_ ?_⟩
    · simp only [scale,dirX]
      field_simp [hc,hu]
      rw [hzero] at h1'
      linear_combination h1'
    · simp [scale,dirX,hzero]
    · simp only [scale,dirX]
      field_simp [hc,hu]
  · rintro ⟨k,rfl⟩
    rw [J_scale_right,J_scale_right,(orthogonalX c t A).1,(orthogonalX c t A).2,mul_zero]
    exact ⟨rfl,rfl⟩

theorem orthogonalY_iff (c t : ℚ) (A N : Vec) (hc : c≠0) (ht : t≠0) (hu : A.u≠0) (hy : A.y≠0) :
    (J c t A N=0 ∧ J c t (swapY A) N=0) ↔ ∃ k : ℚ,N=scale k (dirY c A) := by
  constructor
  · rintro ⟨h1,h2⟩
    simp only [J,swapY] at h1 h2
    have hz : (-6*t*A.y)*N.y=0 := by linear_combination h1-h2
    have hzero : N.y=0 := (mul_eq_zero.mp hz).resolve_left (mul_ne_zero (mul_ne_zero (by norm_num) ht) hy)
    refine ⟨-N.x/(c*A.u),vec_ext _ _ ?_ ?_ ?_⟩
    · simp only [scale,dirY]
      field_simp [hc,hu]
      rw [hzero] at h1
      linear_combination h1
    · simp only [scale,dirY]
      field_simp [hc,hu]
    · simp [scale,dirY,hzero]
  · rintro ⟨k,rfl⟩
    rw [J_scale_right,J_scale_right,(orthogonalY c t A).1,(orthogonalY c t A).2,mul_zero]
    exact ⟨rfl,rfl⟩

theorem orthogonalBoth_iff (c t : ℚ) (A N : Vec) (hc : c≠0) (hu : A.u≠0) (hx : A.x≠0) :
    (J c t A N=0 ∧ J c t (swapBoth A) N=0) ↔ ∃ k : ℚ,N=scale k (dirBoth t A) := by
  constructor
  · rintro ⟨h1,h2⟩
    simp only [J,swapBoth] at h1 h2
    have hz : (2*c*A.u)*N.u=0 := by linear_combination h1+h2
    have hzero : N.u=0 := (mul_eq_zero.mp hz).resolve_left (mul_ne_zero (mul_ne_zero (by norm_num) hc) hu)
    refine ⟨-N.y/A.x,vec_ext _ _ ?_ ?_ ?_⟩
    · simp [scale,dirBoth,hzero]
    · simp only [scale,dirBoth]
      field_simp [hx]
      rw [hzero] at h1
      linear_combination h1/3
    · simp only [scale,dirBoth]
      field_simp [hx]
  · rintro ⟨k,rfl⟩
    rw [J_scale_right,J_scale_right,(orthogonalBoth c t A).1,(orthogonalBoth c t A).2,mul_zero]
    exact ⟨rfl,rfl⟩

theorem C_swapX (c t : ℚ) (A : Vec) : C c t (swapX A)=C c t A := by simp [C,swapX]
theorem C_swapY (c t : ℚ) (A : Vec) : C c t (swapY A)=C c t A := by simp [C,swapY]
theorem C_swapBoth (c t : ℚ) (A : Vec) : C c t (swapBoth A)=C c t A := by simp [C,swapBoth]

def identity (c t : ℚ) (A B N : Vec) : Prop := ∀ a b,C c t (quad A B N a b)=0

theorem signed_quad_iff (c t ε : ℚ) (A B N : Vec) (hε : ε≠0)
    (hA : C c t A=0) (hB : C c t B=0) :
    identity c t A (scale ε B) N ↔
      J c t A N=0 ∧ J c t B N=0 ∧ C c t N= -2*ε*J c t A B := by
  unfold identity
  rw [quartic_iff,C_scale,hA,hB,mul_zero,J_scale_left,J_scale_right]
  simp only [true_and]
  constructor
  · rintro ⟨h1,h2,h3⟩
    refine ⟨h1,(mul_eq_zero.mp h2).resolve_left hε,?_⟩
    linear_combination h3
  · rintro ⟨h1,h2,h3⟩
    refine ⟨h1,by rw [h2,mul_zero],?_⟩
    linear_combination h3

def squareRat (d : ℚ) : Prop := ∃ z : ℚ,z^2=d

theorem scale_square_iff (d : ℚ) (hd : 0<d) :
    (∃ k : ℚ,k^2*d=4) ↔ squareRat d := by
  constructor
  · rintro ⟨k,hk⟩
    have hk0 : k≠0 := by intro h; rw [h] at hk; norm_num at hk
    refine ⟨2/k,?_⟩
    field_simp [hk0]
    nlinarith
  · rintro ⟨z,hz⟩
    have hz0 : z≠0 := by intro h; rw [h] at hz; norm_num at hz; linarith
    refine ⟨2/z,?_⟩
    field_simp [hz0]
    nlinarith

theorem signed_scale_pos (d ε : ℚ) (hd : 0<d) (hε : ε=1 ∨ ε= -1) (k : ℚ)
    (h : k^2*d=4*ε) : ε=1 := by
  rcases hε with he|he
  · exact he
  · have hh := mul_nonneg (sq_nonneg k) (le_of_lt hd)
    rw [he] at h
    linarith

theorem signed_scale_neg (d ε : ℚ) (hd : 0<d) (hε : ε=1 ∨ ε= -1) (k : ℚ)
    (h : k^2*d= -(4*ε)) : ε= -1 := by
  rcases hε with he|he
  · have hh := mul_nonneg (sq_nonneg k) (le_of_lt hd)
    rw [he] at h
    linarith
  · exact he

theorem swapX_classification (c t ε : ℚ) (A : Vec)
    (hc : 0<c) (ht : 0<t) (hu : A.u≠0) (hx : A.x≠0)
    (hA : C c t A=0) (hε : ε=1 ∨ ε= -1) :
    (∃ N,identity c t A (scale ε (swapX A)) N) ↔ ε=1 ∧ squareRat (3*t*c) := by
  have hε0 : ε≠0 := by rcases hε with rfl|rfl <;> norm_num
  have hB : C c t (swapX A)=0 := (C_swapX c t A).trans hA
  have hd : 0<3*t*c := by positivity
  constructor
  · rintro ⟨N,hN⟩
    obtain ⟨h1,h2,h3⟩ := (signed_quad_iff c t ε A (swapX A) N hε0 hA hB).1 hN
    obtain ⟨k,rfl⟩ := (orthogonalX_iff c t A N (ne_of_gt hc) hu hx).1 ⟨h1,h2⟩
    rw [C_scale,normDirX c t A hA,pairX c t A hA] at h3
    have h4 : (k^2*(3*t*c)-4*ε)*A.x^2=0 := by linear_combination h3/3
    have h5 := sub_eq_zero.mp ((mul_eq_zero.mp h4).resolve_right (pow_ne_zero _ hx))
    have he := signed_scale_pos (3*t*c) ε hd hε k h5
    refine ⟨he,(scale_square_iff _ hd).1 ⟨k,?_⟩⟩
    simpa [he] using h5
  · rintro ⟨rfl,h⟩
    obtain ⟨k,hk⟩ := (scale_square_iff _ hd).2 h
    refine ⟨scale k (dirX c t A),(signed_quad_iff c t 1 A (swapX A) _ (by norm_num) hA hB).2 ⟨?_,?_,?_⟩⟩
    · rw [J_scale_right,(orthogonalX c t A).1,mul_zero]
    · rw [J_scale_right,(orthogonalX c t A).2,mul_zero]
    · rw [C_scale,normDirX c t A hA,pairX c t A hA]
      linear_combination 3*A.x^2*hk

theorem swapY_classification (c t ε : ℚ) (A : Vec)
    (hc : 0<c) (ht : 0<t) (hu : A.u≠0) (hy : A.y≠0)
    (hA : C c t A=0) (hε : ε=1 ∨ ε= -1) :
    (∃ N,identity c t A (scale ε (swapY A)) N) ↔ ε= -1 ∧ squareRat (3*c) := by
  have hε0 : ε≠0 := by rcases hε with rfl|rfl <;> norm_num
  have hB : C c t (swapY A)=0 := (C_swapY c t A).trans hA
  have hd : 0<3*c := by positivity
  constructor
  · rintro ⟨N,hN⟩
    obtain ⟨h1,h2,h3⟩ := (signed_quad_iff c t ε A (swapY A) N hε0 hA hB).1 hN
    obtain ⟨k,rfl⟩ := (orthogonalY_iff c t A N (ne_of_gt hc) (ne_of_gt ht) hu hy).1 ⟨h1,h2⟩
    rw [C_scale,normDirY c t A hA,pairY c t A hA] at h3
    have h4 : (k^2*(3*c)+4*ε)*(t*A.y^2)=0 := by linear_combination h3/3
    have h5 := eq_neg_of_add_eq_zero_left ((mul_eq_zero.mp h4).resolve_right (mul_ne_zero (ne_of_gt ht) (pow_ne_zero _ hy)))
    have he := signed_scale_neg (3*c) ε hd hε k h5
    refine ⟨he,(scale_square_iff _ hd).1 ⟨k,?_⟩⟩
    simpa [he] using h5
  · rintro ⟨rfl,h⟩
    obtain ⟨k,hk⟩ := (scale_square_iff _ hd).2 h
    refine ⟨scale k (dirY c A),(signed_quad_iff c t (-1) A (swapY A) _ (by norm_num) hA hB).2 ⟨?_,?_,?_⟩⟩
    · rw [J_scale_right,(orthogonalY c t A).1,mul_zero]
    · rw [J_scale_right,(orthogonalY c t A).2,mul_zero]
    · rw [C_scale,normDirY c t A hA,pairY c t A hA]
      linear_combination 3*t*A.y^2*hk

theorem swapBoth_classification (c t ε : ℚ) (A : Vec)
    (hc : 0<c) (ht : 0<t) (hu : A.u≠0) (hx : A.x≠0)
    (hA : C c t A=0) (hε : ε=1 ∨ ε= -1) :
    (∃ N,identity c t A (scale ε (swapBoth A)) N) ↔ ε= -1 ∧ squareRat t := by
  have hε0 : ε≠0 := by rcases hε with rfl|rfl <;> norm_num
  have hB : C c t (swapBoth A)=0 := (C_swapBoth c t A).trans hA
  constructor
  · rintro ⟨N,hN⟩
    obtain ⟨h1,h2,h3⟩ := (signed_quad_iff c t ε A (swapBoth A) N hε0 hA hB).1 hN
    obtain ⟨k,rfl⟩ := (orthogonalBoth_iff c t A N (ne_of_gt hc) hu hx).1 ⟨h1,h2⟩
    rw [C_scale,normDirBoth c t A hA,pairBoth c t A hA] at h3
    have h4 : (k^2*t+4*ε)*(c*A.u^2)=0 := by linear_combination h3
    have h5 := eq_neg_of_add_eq_zero_left ((mul_eq_zero.mp h4).resolve_right (mul_ne_zero (ne_of_gt hc) (pow_ne_zero _ hu)))
    have he := signed_scale_neg t ε ht hε k h5
    refine ⟨he,(scale_square_iff _ ht).1 ⟨k,?_⟩⟩
    simpa [he] using h5
  · rintro ⟨rfl,h⟩
    obtain ⟨k,hk⟩ := (scale_square_iff _ ht).2 h
    refine ⟨scale k (dirBoth t A),(signed_quad_iff c t (-1) A (swapBoth A) _ (by norm_num) hA hB).2 ⟨?_,?_,?_⟩⟩
    · rw [J_scale_right,(orthogonalBoth c t A).1,mul_zero]
    · rw [J_scale_right,(orthogonalBoth c t A).2,mul_zero]
    · rw [C_scale,normDirBoth c t A hA,pairBoth c t A hA]
      linear_combination c*A.u^2*hk

def dot (A B : Vec) : ℚ := A.u*B.u+A.x*B.x+A.y*B.y

def cross (A B : Vec) : Vec := ⟨A.x*B.y-A.y*B.x,A.y*B.u-A.u*B.y,A.u*B.x-A.x*B.u⟩

def nonzero (A : Vec) : Prop := A.u≠0 ∨ A.x≠0 ∨ A.y≠0

def det3 (A B N : Vec) : ℚ := dot (cross A B) N

def independent (A B : Vec) : Prop := nonzero (cross A B)

theorem cross_dot_left (A B : Vec) : dot A (cross A B)=0 := by simp [dot,cross]; ring
theorem cross_dot_right (A B : Vec) : dot B (cross A B)=0 := by simp [dot,cross]; ring

theorem cross_line (A B N : Vec) (h : nonzero (cross A B))
    (hA : dot A N=0) (hB : dot B N=0) : ∃ k : ℚ,N=scale k (cross A B) := by
  have hux : (cross A B).u*N.x=(cross A B).x*N.u := by
    unfold cross dot at *
    simp only
    linear_combination B.y*hA-A.y*hB
  have huy : (cross A B).u*N.y=(cross A B).y*N.u := by
    unfold cross dot at *
    simp only
    linear_combination A.x*hB-B.x*hA
  have hxy : (cross A B).x*N.y=(cross A B).y*N.x := by
    unfold cross dot at *
    simp only
    linear_combination B.u*hA-A.u*hB
  rcases h with hu|hx|hy
  · refine ⟨N.u/(cross A B).u,vec_ext _ _ ?_ ?_ ?_⟩ <;> simp only [scale]
    · field_simp [hu]
    · field_simp [hu]; linarith
    · field_simp [hu]; linarith
  · refine ⟨N.x/(cross A B).x,vec_ext _ _ ?_ ?_ ?_⟩ <;> simp only [scale]
    · field_simp [hx]; linarith
    · field_simp [hx]
    · field_simp [hx]; linarith
  · refine ⟨N.y/(cross A B).y,vec_ext _ _ ?_ ?_ ?_⟩ <;> simp only [scale]
    · field_simp [hy]; linarith
    · field_simp [hy]; linarith
    · field_simp [hy]

def weighted (c t : ℚ) (A : Vec) : Vec := ⟨c*A.u,3*A.x,-3*t*A.y⟩
def generalDir (c t : ℚ) (A B : Vec) : Vec := cross (weighted c t A) (weighted c t B)

theorem weighted_dot (c t : ℚ) (A N : Vec) : dot (weighted c t A) N=J c t A N := by
  simp [dot,weighted,J]; ring

theorem generalDir_nonzero (c t : ℚ) (A B : Vec) (hc : c≠0) (ht : t≠0)
    (h : independent A B) : nonzero (generalDir c t A B) := by
  have h1 : (generalDir c t A B).u=(-9*t)*(cross A B).u := by simp [generalDir,weighted,cross]; ring
  have h2 : (generalDir c t A B).x=(-3*t*c)*(cross A B).x := by simp [generalDir,weighted,cross]; ring
  have h3 : (generalDir c t A B).y=(3*c)*(cross A B).y := by simp [generalDir,weighted,cross]; ring
  rcases h with hu|hx|hy
  · exact Or.inl (by rw [h1]; exact mul_ne_zero (mul_ne_zero (by norm_num) ht) hu)
  · exact Or.inr (Or.inl (by rw [h2]; exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) ht) hc) hx))
  · exact Or.inr (Or.inr (by rw [h3]; exact mul_ne_zero (mul_ne_zero (by norm_num) hc) hy))

theorem general_orthogonal_iff (c t : ℚ) (A B N : Vec) (hc : c≠0) (ht : t≠0)
    (h : independent A B) :
    (J c t A N=0 ∧ J c t B N=0) ↔ ∃ k : ℚ,N=scale k (generalDir c t A B) := by
  constructor
  · rintro ⟨ha,hb⟩
    exact cross_line (weighted c t A) (weighted c t B) N (generalDir_nonzero c t A B hc ht h)
      (by rw [weighted_dot,ha]) (by rw [weighted_dot,hb])
  · rintro ⟨k,rfl⟩
    rw [J_scale_right,J_scale_right,←weighted_dot c t A,←weighted_dot c t B]
    unfold generalDir
    rw [cross_dot_left,cross_dot_right,mul_zero]
    exact ⟨rfl,rfl⟩

theorem scaled_pair_dependent (A : Vec) (k l : ℚ) :
    ¬independent (scale k A) (scale l A) := by
  have h : cross (scale k A) (scale l A)=⟨0,0,0⟩ := by
    apply vec_ext <;> simp [scale,cross] <;> ring
  unfold independent
  rw [h]
  simp [nonzero]

theorem J_symm (c t : ℚ) (A B : Vec) : J c t A B=J c t B A := by simp [J]; ring
theorem J_self (c t : ℚ) (A : Vec) : J c t A A=C c t A := by simp [J,C]; ring

theorem J_pair_nonzero (c t : ℚ) (A B : Vec) (hc : c≠0) (ht : t≠0)
    (h : independent A B) (hA : C c t A=0) (hB : C c t B=0) :
    J c t A B≠0 := by
  intro h0
  have h1 := (general_orthogonal_iff c t A B A hc ht h).1
    ⟨by rw [J_self,hA],by rw [J_symm,h0]⟩
  have h2 := (general_orthogonal_iff c t A B B hc ht h).1 ⟨h0,by rw [J_self,hB]⟩
  obtain ⟨k,hk⟩ := h1
  obtain ⟨l,hl⟩ := h2
  apply scaled_pair_dependent (generalDir c t A B) k l
  rw [←hk,←hl]
  exact h

theorem generalDir_norm (c t : ℚ) (A B : Vec) :
    C c t (generalDir c t A B) =
      (-9*c*t)*(C c t A*C c t B-(J c t A B)^2) := by
  simp [C,J,generalDir,cross,weighted]
  ring

theorem generalDir_det (c t : ℚ) (A B : Vec) :
    det3 A B (generalDir c t A B)=C c t A*C c t B-(J c t A B)^2 := by
  simp [det3,dot,C,J,generalDir,cross,weighted]
  ring

theorem det3_scale (A B N : Vec) (k : ℚ) : det3 A B (scale k N)=k*det3 A B N := by
  simp [det3,dot,cross,scale]
  ring

-- Complete rational conic algebra for arbitrary independent isotropic endpoints.
-- No sign or permutation hypothesis and no positivity requirement on c,t,
-- except nondegeneracy. The ambient cubic plane classification is separate.
theorem arbitrary_endpoint_criterion (c t : ℚ) (A B : Vec)
    (hc : c≠0) (ht : t≠0) (hi : independent A B)
    (hA : C c t A=0) (hB : C c t B=0) :
    (∃ N,identity c t A B N ∧ det3 A B N≠0) ↔
      squareRat (-2*J c t A B/C c t (generalDir c t A B)) := by
  have hJ := J_pair_nonzero c t A B hc ht hi hA hB
  have hD : C c t (generalDir c t A B)≠0 := by
    rw [generalDir_norm,hA,hB,zero_mul,zero_sub]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hc) ht) (neg_ne_zero.mpr (pow_ne_zero _ hJ))
  have hdet : det3 A B (generalDir c t A B)≠0 := by
    rw [generalDir_det,hA,hB,zero_mul,zero_sub]
    exact neg_ne_zero.mpr (pow_ne_zero _ hJ)
  constructor
  · rintro ⟨N,hN,_⟩
    obtain ⟨_,_,h1,h2,h3⟩ := (quartic_iff c t A B N).1 hN
    obtain ⟨k,rfl⟩ := (general_orthogonal_iff c t A B N hc ht hi).1 ⟨h1,h2⟩
    rw [C_scale] at h3
    exact ⟨k,(eq_div_iff hD).2 h3⟩
  · rintro ⟨k,hk⟩
    have hk' := (eq_div_iff hD).1 hk
    have hk0 : k≠0 := by
      intro hz
      rw [hz] at hk'; norm_num at hk'
      exact hJ (by linarith)
    refine ⟨scale k (generalDir c t A B),(quartic_iff c t A B _).2 ⟨hA,hB,?_,?_,?_⟩,?_⟩
    · exact ((general_orthogonal_iff c t A B _ hc ht hi).2 ⟨k,rfl⟩).1
    · exact ((general_orthogonal_iff c t A B _ hc ht hi).2 ⟨k,rfl⟩).2
    · rwa [C_scale]
    · rw [det3_scale]; exact mul_ne_zero hk0 hdet

theorem arbitrary_identity_rank3 (c t : ℚ) (A B N : Vec)
    (hc : c≠0) (ht : t≠0) (hi : independent A B) (hI : identity c t A B N) :
    det3 A B N≠0 := by
  obtain ⟨hA,hB,h1,h2,h3⟩ := (quartic_iff c t A B N).1 hI
  have hJ := J_pair_nonzero c t A B hc ht hi hA hB
  obtain ⟨k,rfl⟩ := (general_orthogonal_iff c t A B N hc ht hi).1 ⟨h1,h2⟩
  have hk : k≠0 := by
    intro h
    rw [C_scale,h] at h3
    norm_num at h3
    exact hJ (by linarith)
  rw [det3_scale,generalDir_det,hA,hB,zero_mul,zero_sub]
  exact mul_ne_zero hk (neg_ne_zero.mpr (pow_ne_zero _ hJ))

theorem independent_swapX (A : Vec) (hu : A.u≠0) (hx : A.x≠0) (ε : ℚ) (he : ε≠0) :
    independent A (scale ε (swapX A)) := by
  right; right
  have h : (cross A (scale ε (swapX A))).y=(-2*ε)*A.u*A.x := by simp [cross,scale,swapX]; ring
  rw [h]
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) he) hu) hx

theorem independent_swapY (A : Vec) (hu : A.u≠0) (hy : A.y≠0) (ε : ℚ) (he : ε≠0) :
    independent A (scale ε (swapY A)) := by
  right; left
  have h : (cross A (scale ε (swapY A))).x=(2*ε)*A.u*A.y := by simp [cross,scale,swapY]; ring
  rw [h]
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) he) hu) hy

theorem independent_swapBoth (A : Vec) (hu : A.u≠0) (hx : A.x≠0) (ε : ℚ) (he : ε≠0) :
    independent A (scale ε (swapBoth A)) := by
  right; right
  have h : (cross A (scale ε (swapBoth A))).y=(-2*ε)*A.u*A.x := by simp [cross,scale,swapBoth]; ring
  rw [h]
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) he) hu) hx

theorem swapX_rank3_iff (c t ε : ℚ) (A : Vec)
    (hc : 0<c) (ht : 0<t) (hu : A.u≠0) (hx : A.x≠0)
    (hA : C c t A=0) (hε : ε=1 ∨ ε= -1) :
    (∃ N,identity c t A (scale ε (swapX A)) N ∧ det3 A (scale ε (swapX A)) N≠0) ↔
      ε=1 ∧ squareRat (3*t*c) := by
  rw [←swapX_classification c t ε A hc ht hu hx hA hε]
  constructor
  · rintro ⟨N,h,_⟩; exact ⟨N,h⟩
  · rintro ⟨N,h⟩
    have he : ε≠0 := by rcases hε with rfl|rfl <;> norm_num
    exact ⟨N,h,arbitrary_identity_rank3 c t A _ N (ne_of_gt hc) (ne_of_gt ht) (independent_swapX A hu hx ε he) h⟩

theorem swapY_rank3_iff (c t ε : ℚ) (A : Vec)
    (hc : 0<c) (ht : 0<t) (hu : A.u≠0) (hy : A.y≠0)
    (hA : C c t A=0) (hε : ε=1 ∨ ε= -1) :
    (∃ N,identity c t A (scale ε (swapY A)) N ∧ det3 A (scale ε (swapY A)) N≠0) ↔
      ε= -1 ∧ squareRat (3*c) := by
  rw [←swapY_classification c t ε A hc ht hu hy hA hε]
  constructor
  · rintro ⟨N,h,_⟩; exact ⟨N,h⟩
  · rintro ⟨N,h⟩
    have he : ε≠0 := by rcases hε with rfl|rfl <;> norm_num
    exact ⟨N,h,arbitrary_identity_rank3 c t A _ N (ne_of_gt hc) (ne_of_gt ht) (independent_swapY A hu hy ε he) h⟩

theorem swapBoth_rank3_iff (c t ε : ℚ) (A : Vec)
    (hc : 0<c) (ht : 0<t) (hu : A.u≠0) (hx : A.x≠0)
    (hA : C c t A=0) (hε : ε=1 ∨ ε= -1) :
    (∃ N,identity c t A (scale ε (swapBoth A)) N ∧ det3 A (scale ε (swapBoth A)) N≠0) ↔
      ε= -1 ∧ squareRat t := by
  rw [←swapBoth_classification c t ε A hc ht hu hx hA hε]
  constructor
  · rintro ⟨N,h,_⟩; exact ⟨N,h⟩
  · rintro ⟨N,h⟩
    have he : ε≠0 := by rcases hε with rfl|rfl <;> norm_num
    exact ⟨N,h,arbitrary_identity_rank3 c t A _ N (ne_of_gt hc) (ne_of_gt ht) (independent_swapBoth A hu hx ε he) h⟩

def fermatLift (t : ℚ) (A : Vec) : Fin 4→ℚ :=
  ![(A.u+A.x)/2,(A.u-A.x)/2,(-t*A.u+A.y)/2,(-t*A.u-A.y)/2]

def fermat (X : Fin 4→ℚ) : ℚ := ∑ i,X i^3

theorem fermat_factor (t : ℚ) (A : Vec) :
    fermat (fermatLift t A)=A.u/4*C (1-t^3) t A := by
  simp [fermat,fermatLift,Fin.sum_univ_succ,C]
  ring

theorem conic_to_fermat (t : ℚ) (A B N : Vec)
    (h : identity (1-t^3) t A B N) :
    ∀ a b,fermat (fermatLift t (quad A B N a b))=0 := by
  intro a b
  rw [fermat_factor,h a b,mul_zero]

-- A primitive integer ray has no nonintegral scaling yielding an integer
-- vector: this is the exact integrality step once a Bezout witness is given.
theorem primitive_scale_integral {n : ℕ} (D E z : Fin n→ℤ) (k : ℚ)
    (hprim : ∑ i,z i*D i=1) (h : ∀ i,(E i:ℚ)=k*(D i:ℚ)) :
    ∃ m : ℤ,k=m := by
  refine ⟨∑ i,z i*E i,?_⟩
  have hp : (∑ i,(z i:ℚ)*(D i:ℚ))=1 := by exact_mod_cast hprim
  push_cast
  simp_rw [h,mul_comm (k:ℚ),←mul_assoc,←Finset.sum_mul]
  rw [hp,one_mul]

-- Source positive-base system, in the original Euler sign convention.
def w172x (a b : ℤ) : ℤ := a^2-135*b^2+155*a*b
def w172y (a b : ℤ) : ℤ := 135*a^2-b^2-155*a*b
def w172z (a b : ℤ) : ℤ := 138*a^2+172*b^2-268*a*b
def w172w (a b : ℤ) : ℤ := 172*a^2+138*b^2-268*a*b

theorem w172_identity (a b : ℤ) :
    w172x a b ^3+w172y a b ^3+w172z a b ^3=w172w a b ^3 := by
  unfold w172x w172y w172z w172w
  ring

theorem w172_positive_base :
    w172x 1 0=1 ∧ w172y 1 0=135 ∧ w172z 1 0=138 ∧ w172w 1 0=172 := by
  norm_num [w172x,w172y,w172z,w172w]

theorem w172_rank_three :
    det3 ⟨1,135,138⟩ ⟨-135,-1,172⟩ ⟨155,-155,-268⟩=1650768 := by
  norm_num [det3,dot,cross]

theorem w172_rank_nonzero :
    det3 ⟨1,135,138⟩ ⟨-135,-1,172⟩ ⟨155,-155,-268⟩≠0 := by
  rw [w172_rank_three]; norm_num

end Vorobtsov

#print axioms Vorobtsov.quartic_expansion
#print axioms Vorobtsov.quartic_iff
#print axioms Vorobtsov.C_scale
#print axioms Vorobtsov.J_scale_left
#print axioms Vorobtsov.J_scale_right
#print axioms Vorobtsov.pairX
#print axioms Vorobtsov.pairY
#print axioms Vorobtsov.pairBoth
#print axioms Vorobtsov.normDirX
#print axioms Vorobtsov.normDirY
#print axioms Vorobtsov.normDirBoth
#print axioms Vorobtsov.orthogonalX
#print axioms Vorobtsov.orthogonalY
#print axioms Vorobtsov.orthogonalBoth
#print axioms Vorobtsov.vec_ext
#print axioms Vorobtsov.orthogonalX_iff
#print axioms Vorobtsov.orthogonalY_iff
#print axioms Vorobtsov.orthogonalBoth_iff
#print axioms Vorobtsov.C_swapX
#print axioms Vorobtsov.C_swapY
#print axioms Vorobtsov.C_swapBoth
#print axioms Vorobtsov.signed_quad_iff
#print axioms Vorobtsov.scale_square_iff
#print axioms Vorobtsov.signed_scale_pos
#print axioms Vorobtsov.signed_scale_neg
#print axioms Vorobtsov.swapX_classification
#print axioms Vorobtsov.swapY_classification
#print axioms Vorobtsov.swapBoth_classification
#print axioms Vorobtsov.cross_dot_left
#print axioms Vorobtsov.cross_dot_right
#print axioms Vorobtsov.cross_line
#print axioms Vorobtsov.weighted_dot
#print axioms Vorobtsov.generalDir_nonzero
#print axioms Vorobtsov.general_orthogonal_iff
#print axioms Vorobtsov.scaled_pair_dependent
#print axioms Vorobtsov.J_symm
#print axioms Vorobtsov.J_self
#print axioms Vorobtsov.J_pair_nonzero
#print axioms Vorobtsov.generalDir_norm
#print axioms Vorobtsov.generalDir_det
#print axioms Vorobtsov.det3_scale
#print axioms Vorobtsov.arbitrary_endpoint_criterion
#print axioms Vorobtsov.arbitrary_identity_rank3
#print axioms Vorobtsov.independent_swapX
#print axioms Vorobtsov.independent_swapY
#print axioms Vorobtsov.independent_swapBoth
#print axioms Vorobtsov.swapX_rank3_iff
#print axioms Vorobtsov.swapY_rank3_iff
#print axioms Vorobtsov.swapBoth_rank3_iff
#print axioms Vorobtsov.fermat_factor
#print axioms Vorobtsov.conic_to_fermat
#print axioms Vorobtsov.primitive_scale_integral
#print axioms Vorobtsov.w172_identity
#print axioms Vorobtsov.w172_positive_base
#print axioms Vorobtsov.w172_rank_three
#print axioms Vorobtsov.w172_rank_nonzero
