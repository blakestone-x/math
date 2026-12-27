import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic
namespace ThreeReflex
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

abbrev P := ℝ × ℝ
noncomputable def b : ℝ := Real.sqrt 3/2
noncomputable def L : ℝ := 11/10
noncomputable def t0 : ℝ := 7/40
noncomputable def R0 : ℝ := 37/40
def nsq (p : P) : ℝ := p.1^2+p.2^2
def dsq (p q : P) : ℝ := (p.1-q.1)^2+(p.2-q.2)^2
def scale (r : ℝ) (p : P) : P := (r*p.1,r*p.2)
def Disk (c : P) (r : ℝ) : Set P := {u | dsq u c≤r^2}

theorem bpos : 0<b := by unfold b; positivity
theorem bsq : b^2=3/4 := by unfold b; nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ)≤3)]
theorem bupper : b≤1 := by nlinarith [bsq,bpos]
theorem blower : 1/2≤b := by nlinarith [bsq,bpos]

noncomputable def x (y : ℝ) := t0+(2*b*y-y^2)/(2*L-1)
noncomputable def radius (y : ℝ) := L-x y
noncomputable def cplus (y : ℝ) : P := (x y,y)
noncomputable def cminus (y : ℝ) : P := (x y,-y)

theorem central_branch_tangent : (t0-1/2)^2+b^2=R0^2 ∧ L-t0=R0 := by
  rw [bsq]; norm_num [L,t0,R0]

theorem branch_tangent (y : ℝ) :
    dsq (1/2,b) (cplus y)=radius y^2 ∧ dsq (1/2,-b) (cminus y)=radius y^2 := by
  unfold dsq cplus cminus radius x
  norm_num [t0,L]
  constructor <;> nlinarith [bsq]

theorem branch_other_tip (y : ℝ) :
    dsq (1/2,-b) (cplus y)=radius y^2+4*b*y ∧
    dsq (1/2,b) (cminus y)=radius y^2+4*b*y := by
  obtain ⟨h1,h2⟩ := branch_tangent y
  unfold dsq cplus cminus at *
  constructor <;> nlinarith

theorem x_bounds (y : ℝ) (hy : 0≤y) (hY : y≤b/100) :
    7/40≤x y ∧ x y≤3/16 := by
  unfold x
  norm_num [t0,L]
  have h1 : 0≤2*b*y-y^2 := by nlinarith [mul_nonneg hy (show 0≤2*b-y by linarith [bpos])]
  have h2 := mul_le_mul_of_nonneg_left hY bpos.le
  constructor <;> nlinarith [bsq,sq_nonneg y]

theorem branch_geometry (y : ℝ) (hy : 0≤y) (hY : y≤b/100) :
    0<x y ∧ x y≤1/2 ∧ 0<radius y ∧ y≤(2*b/3)*x y ∧
    dsq (0,0) (cplus y)≤radius y^2 ∧ dsq (0,0) (cminus y)≤radius y^2 := by
  obtain ⟨h1,h2⟩ := x_bounds y hy hY
  have h3 : 0<x y := by linarith
  have h4 : y≤(2*b/3)*x y := by nlinarith [mul_nonneg bpos.le (show 0≤x y-7/40 by linarith)]
  have hy1 : y≤1/100 := by linarith [bupper]
  have hysq : y^2≤(1/100:ℝ)^2 := by nlinarith [mul_nonneg hy (show 0≤1/100-y by linarith)]
  refine ⟨h3,by linarith,by unfold radius L; linarith,h4,?_,?_⟩
  · unfold dsq cplus radius L; dsimp; nlinarith
  · unfold dsq cminus radius L; dsimp; nlinarith

theorem upper_cap (u : P) (cx cy : ℝ)
    (hu : nsq u=1) (hux : 1/2≤u.1) (huy : 0≤u.2)
    (hx : 0≤cx) (hy : 0≤cy) (hc : cy≤(2*b/3)*cx) :
    dsq u (cx,cy)≤dsq (1/2,b) (cx,cy) := by
  have hU1 : u.1≤1 := by unfold nsq at hu; nlinarith [sq_nonneg u.2]
  have hU2 : u.2≤b := by unfold nsq at hu; nlinarith [bsq,bpos,mul_nonneg (show 0≤u.1-1/2 by linarith) (show 0≤u.1+1/2 by linarith)]
  have h1 : (u.1-1/2)*(u.1+1/2)=(b-u.2)*(b+u.2) := by unfold nsq at hu; nlinarith [bsq]
  have he : (2*b/3)*(b-u.2)≤u.1-1/2 := by
    have hprod1 := mul_le_mul_of_nonneg_left (show u.1+1/2≤3/2 by linarith) (sub_nonneg.mpr hux)
    have hprod2 := mul_le_mul_of_nonneg_left (show b≤b+u.2 by linarith) (sub_nonneg.mpr hU2)
    nlinarith
  have hf := mul_le_mul_of_nonneg_right hc (sub_nonneg.mpr hU2)
  have hg := mul_le_mul_of_nonneg_left he hx
  unfold dsq
  simp only [Prod.fst,Prod.snd]
  unfold nsq at hu
  nlinarith [bsq]

theorem lower_cap (u : P) (cx cy : ℝ)
    (hu : nsq u=1) (hux : 1/2≤u.1) (huy : u.2≤0)
    (hx : 0≤cx) (hy : 0≤cy) (hc : cy≤(2*b/3)*cx) :
    dsq u (cx,-cy)≤dsq (1/2,-b) (cx,-cy) := by
  have h := upper_cap (u.1,-u.2) cx cy (by simpa [nsq] using hu) hux (by simpa using neg_nonneg.mpr huy) hx hy hc
  unfold dsq at *
  simp only [Prod.fst,Prod.snd] at *
  nlinarith

theorem local_arc_cover (u : P) (yp ym : ℝ)
    (hu : nsq u=1) (hx : 1/2≤u.1)
    (hp : 0≤yp) (hp' : yp≤b/100) (hm : 0≤ym) (hm' : ym≤b/100) :
    u∈Disk (cplus yp) (radius yp) ∨ u∈Disk (cminus ym) (radius ym) := by
  by_cases hy : 0≤u.2
  · left
    exact (upper_cap u (x yp) yp hu hx hy (branch_geometry yp hp hp').1.le hp
      (branch_geometry yp hp hp').2.2.2.1).trans_eq (branch_tangent yp).1
  · right
    exact (lower_cap u (x ym) ym hu hx (le_of_not_ge hy) (branch_geometry ym hm hm').1.le hm
      (branch_geometry ym hm hm').2.2.2.1).trans_eq (branch_tangent ym).2

noncomputable def frame (i : Fin 3) (u : P) : P :=
  if i=0 then (u.1/2+b*u.2,-b*u.1+u.2/2)
  else if i=1 then (-u.1,-u.2) else (u.1/2-b*u.2,b*u.1+u.2/2)

noncomputable def unframe (i : Fin 3) (u : P) : P :=
  if i=0 then (u.1/2-b*u.2,b*u.1+u.2/2)
  else if i=1 then (-u.1,-u.2) else (u.1/2+b*u.2,-b*u.1+u.2/2)

theorem frame_norm (i : Fin 3) (u : P) : nsq (frame i u)=nsq u := by
  fin_cases i <;> simp [frame,nsq] <;>
    nlinarith [congrArg (fun z : ℝ => z*u.1^2) bsq,congrArg (fun z : ℝ => z*u.2^2) bsq]

theorem frame_inverse (i : Fin 3) (u : P) : frame i (unframe i u)=u := by
  apply Prod.ext <;> fin_cases i <;> simp [frame,unframe] <;>
    nlinarith [congrArg (fun z : ℝ => z*u.1) bsq,congrArg (fun z : ℝ => z*u.2) bsq]

theorem frame_scale (i : Fin 3) (t : ℝ) (u : P) : frame i (scale t u)=scale t (frame i u) := by
  apply Prod.ext <;> fin_cases i <;> simp [frame,scale] <;> ring

theorem frame_dist (i : Fin 3) (u v : P) : dsq (frame i u) (frame i v)=dsq u v := by
  fin_cases i <;> simp [frame,dsq] <;>
    nlinarith [congrArg (fun z : ℝ => z*(u.1-v.1)^2) bsq,congrArg (fun z : ℝ => z*(u.2-v.2)^2) bsq]

theorem frame_sector (u : P) (hu : nsq u=1) :
    ∃ i : Fin 3, 1/2≤(frame i u).1 := by
  by_cases hx : u.1≤ -1/2
  · exact ⟨1,by simp [frame]; linarith⟩
  have hX : u.1≤1 := by unfold nsq at hu; nlinarith [sq_nonneg u.2]
  by_cases hy : 0≤u.2
  · refine ⟨0,?_⟩
    simp [frame]
    have hprod := mul_nonneg (show 0≤1-u.1 by linarith) (show 0≤1+2*u.1 by linarith)
    have h1 : (1-u.1)^2≤3*u.2^2 := by unfold nsq at hu; nlinarith
    have h2 : (2*b*u.2)^2=3*u.2^2 := by nlinarith [congrArg (fun z : ℝ => 4*z*u.2^2) bsq]
    have hh : 0≤2*b*u.2 := mul_nonneg (mul_nonneg (by norm_num) bpos.le) hy
    nlinarith [sq_nonneg (2*b*u.2-(1-u.1)),mul_nonneg hh (show 0≤1-u.1 by linarith)]
  · refine ⟨2,?_⟩
    simp [frame]
    have hprod := mul_nonneg (show 0≤1-u.1 by linarith) (show 0≤1+2*u.1 by linarith)
    have h1 : (1-u.1)^2≤3*u.2^2 := by unfold nsq at hu; nlinarith
    have h2 : (2*b*(-u.2))^2=3*u.2^2 := by nlinarith [congrArg (fun z : ℝ => 4*z*u.2^2) bsq]
    have hh : 0≤2*b*(-u.2) := by exact mul_nonneg (mul_nonneg (by norm_num) bpos.le) (by linarith)
    nlinarith [sq_nonneg (2*b*(-u.2)-(1-u.1)),mul_nonneg hh (show 0≤1-u.1 by linarith)]

theorem radial_disk (u c : P) (r t : ℝ) (ht : 0≤t) (ht1 : t≤1)
    (hu : u∈Disk c r) (h0 : (0,0)∈Disk c r) :
    scale t u∈Disk c r := by
  change dsq u c≤r^2 at hu
  change dsq (0,0) c≤r^2 at h0
  change dsq (scale t u) c≤r^2
  have he : dsq (scale t u) c=t*dsq u c+(1-t)*dsq (0,0) c-t*(1-t)*nsq u := by
    unfold dsq scale nsq; simp; ring
  rw [he]
  have h1 := mul_le_mul_of_nonneg_left hu ht
  have h2 := mul_le_mul_of_nonneg_left h0 (sub_nonneg.mpr ht1)
  have h3 : 0≤t*(1-t)*nsq u := mul_nonneg (mul_nonneg ht (sub_nonneg.mpr ht1)) (by unfold nsq; positivity)
  nlinarith

theorem six_disks_boundary (yp ym : Fin 3 → ℝ)
    (hp : ∀ i,0≤yp i) (hp' : ∀ i,yp i≤b/100)
    (hm : ∀ i,0≤ym i) (hm' : ∀ i,ym i≤b/100)
    (u : P) (hu : nsq u=1) :
    ∃ i : Fin 3, u∈Disk (unframe i (cplus (yp i))) (radius (yp i)) ∨
      u∈Disk (unframe i (cminus (ym i))) (radius (ym i)) := by
  obtain ⟨i,hi⟩ := frame_sector u hu
  have h := local_arc_cover (frame i u) (yp i) (ym i) ((frame_norm i u).trans hu) hi (hp i) (hp' i) (hm i) (hm' i)
  refine ⟨i,?_⟩
  rcases h with h | h
  · left
    change dsq (frame i u) (cplus (yp i))≤_ at h
    change dsq u (unframe i (cplus (yp i)))≤_
    rw [←frame_dist i,frame_inverse]
    exact h
  · right
    change dsq (frame i u) (cminus (ym i))≤_ at h
    change dsq u (unframe i (cminus (ym i)))≤_
    rw [←frame_dist i,frame_inverse]
    exact h

theorem six_disks_cover (yp ym : Fin 3 → ℝ)
    (hp : ∀ i,0≤yp i) (hp' : ∀ i,yp i≤b/100)
    (hm : ∀ i,0≤ym i) (hm' : ∀ i,ym i≤b/100)
    (z : P) (hz : nsq z≤1) :
    ∃ i : Fin 3, z∈Disk (unframe i (cplus (yp i))) (radius (yp i)) ∨
      z∈Disk (unframe i (cminus (ym i))) (radius (ym i)) := by
  have h0p (i : Fin 3) : (0,0)∈Disk (unframe i (cplus (yp i))) (radius (yp i)) := by
    change dsq (0,0) (unframe i (cplus (yp i)))≤_
    rw [←frame_dist i,frame_inverse]
    have he : frame i (0,0)=(0,0) := by fin_cases i <;> simp [frame]
    rw [he]
    exact (branch_geometry _ (hp i) (hp' i)).2.2.2.2.1
  have h0m (i : Fin 3) : (0,0)∈Disk (unframe i (cminus (ym i))) (radius (ym i)) := by
    change dsq (0,0) (unframe i (cminus (ym i)))≤_
    rw [←frame_dist i,frame_inverse]
    have he : frame i (0,0)=(0,0) := by fin_cases i <;> simp [frame]
    rw [he]
    exact (branch_geometry _ (hm i) (hm' i)).2.2.2.2.2
  by_cases hzero : nsq z=0
  · have h : z=(0,0) := by
      apply Prod.ext
      · unfold nsq at hzero; nlinarith [sq_nonneg z.1,sq_nonneg z.2]
      · unfold nsq at hzero; nlinarith [sq_nonneg z.1,sq_nonneg z.2]
    exact ⟨0,Or.inl (h ▸ h0p 0)⟩
  let t := Real.sqrt (nsq z)
  have hn : 0≤nsq z := by unfold nsq; positivity
  have ht : 0<t := Real.sqrt_pos.2 (lt_of_le_of_ne hn (Ne.symm hzero))
  have ht2 : t^2=nsq z := Real.sq_sqrt hn
  have ht1 : t≤1 := by nlinarith
  let u := scale t⁻¹ z
  have hu : nsq u=1 := by
    unfold u nsq scale
    simp only [Prod.fst,Prod.snd]
    field_simp
    exact ht2.symm
  have hzu : scale t u=z := by unfold u scale; apply Prod.ext <;> simp <;> field_simp
  obtain ⟨i,h | h⟩ := six_disks_boundary yp ym hp hp' hm hm' u hu
  · exact ⟨i,Or.inl (hzu ▸ radial_disk u _ _ t ht.le ht1 h (h0p i))⟩
  · exact ⟨i,Or.inr (hzu ▸ radial_disk u _ _ t ht.le ht1 h (h0m i))⟩

noncomputable def region : Set P :=
  {u | (∀ i : Fin 3,(frame i u).1≤1/2) ∨
    ∃ i : Fin 3, 1/2≤(frame i u).1 ∧ (frame i u).1≤L ∧ |(frame i u).2|≤b}

theorem disk_inside_region (c : P) (r : ℝ) (hr : 0≤r)
    (hx : ∀ i : Fin 3,(frame i c).1≤1/2)
    (hy : ∀ i : Fin 3, |(frame i c).2|≤b)
    (hR : ∀ i : Fin 3, r≤L-(frame i c).1)
    (hplus : ∀ i : Fin 3, r^2≤dsq (1/2,b) (frame i c))
    (hminus : ∀ i : Fin 3, r^2≤dsq (1/2,-b) (frame i c)) :
    Disk c r ⊆ region := by
  intro u hu
  change dsq u c≤r^2 at hu
  change (∀ i : Fin 3,(frame i u).1≤1/2) ∨
    ∃ i : Fin 3, 1/2≤(frame i u).1 ∧ (frame i u).1≤L ∧ |(frame i u).2|≤b
  by_cases h : ∀ i : Fin 3,(frame i u).1≤1/2
  · exact Or.inl h
  push Not at h
  obtain ⟨i,hi⟩ := h
  have huc : dsq (frame i u) (frame i c)≤r^2 := (frame_dist i u c).trans_le hu
  let U := frame i u
  let C := frame i c
  have hx' : C.1≤1/2 := hx i
  have hy' : |C.2|≤b := hy i
  have hi' : 1/2<U.1 := hi
  have hR' : r≤L-C.1 := hR i
  change dsq U C≤r^2 at huc
  have hX : U.1≤L := by
    by_contra hn
    have hn' : r<U.1-C.1 := by linarith
    have hs : r^2<(U.1-C.1)^2 := by
      nlinarith [mul_pos (show 0<U.1-C.1-r by linarith) (show 0<U.1-C.1+r by linarith)]
    unfold dsq at huc
    nlinarith [sq_nonneg (U.2-C.2)]
  have hY : |U.2|≤b := by
    rw [abs_le]
    constructor
    · by_contra hneg
      have hsx : (1/2-C.1)^2≤(U.1-C.1)^2 := by
        nlinarith [mul_nonneg (show 0≤U.1-1/2 by linarith) (show 0≤U.1+1/2-2*C.1 by linarith)]
      have hcy := (abs_le.mp hy').1
      have hsy : (-b-C.2)^2<(U.2-C.2)^2 := by
        nlinarith [mul_pos (show 0< -b-U.2 by linarith) (show 0<2*C.2+b-U.2 by linarith)]
      have hh := hminus i
      change r^2≤dsq (1/2,-b) C at hh
      unfold dsq at hh huc
      nlinarith
    · by_contra hpos
      have hsx : (1/2-C.1)^2≤(U.1-C.1)^2 := by
        nlinarith [mul_nonneg (show 0≤U.1-1/2 by linarith) (show 0≤U.1+1/2-2*C.1 by linarith)]
      have hcy := (abs_le.mp hy').2
      have hsy : (b-C.2)^2<(U.2-C.2)^2 := by
        nlinarith [mul_pos (show 0<U.2-b by linarith) (show 0<U.2+b-2*C.2 by linarith)]
      have hh := hplus i
      change r^2≤dsq (1/2,b) C at hh
      unfold dsq at hh huc
      nlinarith
  exact Or.inr ⟨i,hi.le,hX,hY⟩

theorem relative_frame (i j : Fin 3) (p : P) :
    frame i (unframe j p)=p ∨
    frame i (unframe j p)=(-p.1/2+b*p.2,-b*p.1-p.2/2) ∨
    frame i (unframe j p)=(-p.1/2-b*p.2,b*p.1-p.2/2) := by
  fin_cases i <;> fin_cases j
  · exact Or.inl (frame_inverse _ _)
  · right; right; apply Prod.ext <;> simp [frame,unframe] <;> ring
  · right; left; apply Prod.ext <;> simp [frame,unframe] <;>
      nlinarith [congrArg (fun z : ℝ => z*p.1) bsq,congrArg (fun z : ℝ => z*p.2) bsq]
  · right; left; apply Prod.ext <;> simp [frame,unframe] <;> ring
  · exact Or.inl (frame_inverse _ _)
  · right; right; apply Prod.ext <;> simp [frame,unframe] <;> ring
  · right; right; apply Prod.ext <;> simp [frame,unframe] <;>
      nlinarith [congrArg (fun z : ℝ => z*p.1) bsq,congrArg (fun z : ℝ => z*p.2) bsq]
  · right; left; apply Prod.ext <;> simp [frame,unframe] <;> ring
  · exact Or.inl (frame_inverse _ _)

theorem relative_tip_plus (i j : Fin 3) :
    frame i (unframe j (1/2,b))=(1/2,b) ∨
    frame i (unframe j (1/2,b))=(1/2,-b) ∨
    frame i (unframe j (1/2,b))=(-1,0) := by
  rcases relative_frame i j (1/2,b) with h | h | h
  · exact Or.inl h
  · right; left; rw [h]; apply Prod.ext <;> simp <;> nlinarith [bsq]
  · right; right; rw [h]; apply Prod.ext <;> simp <;> nlinarith [bsq]

theorem relative_tip_minus (i j : Fin 3) :
    frame i (unframe j (1/2,-b))=(1/2,b) ∨
    frame i (unframe j (1/2,-b))=(1/2,-b) ∨
    frame i (unframe j (1/2,-b))=(-1,0) := by
  rcases relative_frame i j (1/2,-b) with h | h | h
  · exact Or.inr (Or.inl h)
  · right; right; rw [h]; apply Prod.ext <;> simp <;> nlinarith [bsq]
  · left; rw [h]; apply Prod.ext <;> simp <;> nlinarith [bsq]

theorem central_contained : Disk (0,0) 1 ⊆ region := by
  apply disk_inside_region (0,0) 1 (by norm_num)
  · intro i; fin_cases i <;> simp [frame]
  · intro i; fin_cases i <;> simp [frame,bpos.le]
  · intro i; fin_cases i <;> norm_num [frame,L]
  · intro i; fin_cases i <;> simp [frame,dsq,bsq] <;> norm_num
  · intro i; fin_cases i <;> simp [frame,dsq,bsq] <;> norm_num


theorem frame_center_bounds (i j : Fin 3) (p : P)
    (hx : 7/40≤p.1) (hX : p.1≤3/16) (hy : |p.2|≤b/100) :
    (frame i (unframe j p)).1≤p.1 ∧ |(frame i (unframe j p)).2|≤b := by
  have hy' := abs_le.mp hy
  have h1 := mul_nonneg bpos.le (show 0≤b/100-p.2 by linarith)
  have h2 := mul_nonneg bpos.le (show 0≤p.2+b/100 by linarith)
  have h3 := mul_nonneg bpos.le (show 0≤3/16-p.1 by linarith)
  rcases relative_frame i j p with h | h | h
  · rw [h]
    exact ⟨le_rfl,hy.trans (by linarith [bpos])⟩
  · rw [h]
    constructor
    · nlinarith [bsq]
    · rw [abs_le]
      constructor <;> nlinarith [bpos]
  · rw [h]
    constructor
    · nlinarith [bsq]
    · rw [abs_le]
      constructor <;> nlinarith [bpos]

theorem branch_contained_general (i : Fin 3) (p : P) (y : ℝ)
    (hy : 0≤y) (hy' : y≤b/100) (hp : p.1=x y) (hp2 : |p.2|≤y)
    (htip : radius y^2≤dsq (1/2,b) p ∧ radius y^2≤dsq (1/2,-b) p) :
    Disk (unframe i p) (radius y) ⊆ region := by
  obtain ⟨h1,h2⟩ := x_bounds y hy hy'
  have hgeo := branch_geometry y hy hy'
  have hcent (j : Fin 3) : (frame j (unframe i p)).1≤p.1 ∧ |(frame j (unframe i p)).2|≤b :=
    frame_center_bounds j i p (hp ▸ h1) (hp ▸ h2) (hp2.trans hy')
  have hthird : radius y^2≤dsq (-1,0) p := by
    unfold radius dsq
    rw [hp]
    norm_num [L]
    nlinarith [sq_nonneg p.2]
  have hdist (j : Fin 3) (q : P) : dsq q (frame j (unframe i p)) = dsq (frame i (unframe j q)) p := by
    calc
      _ = dsq (frame j (unframe j q)) (frame j (unframe i p)) := by rw [frame_inverse]
      _ = dsq (unframe j q) (unframe i p) := frame_dist _ _ _
      _ = _ := by rw [←frame_dist i,frame_inverse]
  apply disk_inside_region (unframe i p) (radius y) hgeo.2.2.1.le
  · intro j
    exact (hcent j).1.trans (hp ▸ hgeo.2.1)
  · exact fun j => (hcent j).2
  · intro j
    unfold radius
    have hh := (hcent j).1
    rw [hp] at hh
    linarith
  · intro j
    rw [hdist]
    rcases relative_tip_plus i j with h | h | h
    · rw [h]; exact htip.1
    · rw [h]; exact htip.2
    · rw [h]; exact hthird
  · intro j
    rw [hdist]
    rcases relative_tip_minus i j with h | h | h
    · rw [h]; exact htip.1
    · rw [h]; exact htip.2
    · rw [h]; exact hthird

theorem plus_disk_contained (i : Fin 3) (y : ℝ) (hy : 0≤y) (hy' : y≤b/100) :
    Disk (unframe i (cplus y)) (radius y) ⊆ region := by
  apply branch_contained_general i (cplus y) y hy hy' rfl (by simp [cplus,abs_of_nonneg hy])
  rw [(branch_tangent y).1,(branch_other_tip y).1]
  constructor
  · exact le_rfl
  · linarith [mul_nonneg bpos.le hy]

theorem minus_disk_contained (i : Fin 3) (y : ℝ) (hy : 0≤y) (hy' : y≤b/100) :
    Disk (unframe i (cminus y)) (radius y) ⊆ region := by
  apply branch_contained_general i (cminus y) y hy hy' rfl (by simp [cminus,abs_of_nonneg hy])
  rw [(branch_tangent y).2,(branch_other_tip y).2]
  constructor
  · linarith [mul_nonneg bpos.le hy]
  · exact le_rfl


theorem redundant_central (yp ym : Fin 3 → ℝ)
    (hp : ∀ i,0<yp i) (hp' : ∀ i,yp i≤b/100)
    (hm : ∀ i,0<ym i) (hm' : ∀ i,ym i≤b/100) :
    Disk (0,0) 1 ⊆ region ∧
    (∀ i, Disk (unframe i (cplus (yp i))) (radius (yp i)) ⊆ region ∧
      Disk (unframe i (cminus (ym i))) (radius (ym i)) ⊆ region) ∧
    Disk (0,0) 1 ⊆ ⋃ i : Fin 3,
      (Disk (unframe i (cplus (yp i))) (radius (yp i)) ∪
       Disk (unframe i (cminus (ym i))) (radius (ym i))) := by
  refine ⟨central_contained,fun i => ⟨plus_disk_contained i _ (hp i).le (hp' i),
    minus_disk_contained i _ (hm i).le (hm' i)⟩,?_⟩
  intro z hz
  have hz' : nsq z≤1 := by
    change dsq z (0,0)≤1^2 at hz
    simpa [nsq,dsq] using hz
  obtain ⟨i,hi⟩ := six_disks_cover yp ym (fun i => (hp i).le) hp' (fun i => (hm i).le) hm' z hz'
  exact Set.mem_iUnion.mpr ⟨i,hi⟩


end ThreeReflex

#print axioms ThreeReflex.P
#print axioms ThreeReflex.b
#print axioms ThreeReflex.L
#print axioms ThreeReflex.t0
#print axioms ThreeReflex.R0
#print axioms ThreeReflex.nsq
#print axioms ThreeReflex.dsq
#print axioms ThreeReflex.scale
#print axioms ThreeReflex.Disk
#print axioms ThreeReflex.bpos
#print axioms ThreeReflex.bsq
#print axioms ThreeReflex.bupper
#print axioms ThreeReflex.blower
#print axioms ThreeReflex.x
#print axioms ThreeReflex.radius
#print axioms ThreeReflex.cplus
#print axioms ThreeReflex.cminus
#print axioms ThreeReflex.central_branch_tangent
#print axioms ThreeReflex.branch_tangent
#print axioms ThreeReflex.branch_other_tip
#print axioms ThreeReflex.x_bounds
#print axioms ThreeReflex.branch_geometry
#print axioms ThreeReflex.upper_cap
#print axioms ThreeReflex.lower_cap
#print axioms ThreeReflex.local_arc_cover
#print axioms ThreeReflex.frame
#print axioms ThreeReflex.unframe
#print axioms ThreeReflex.frame_norm
#print axioms ThreeReflex.frame_inverse
#print axioms ThreeReflex.frame_scale
#print axioms ThreeReflex.frame_dist
#print axioms ThreeReflex.frame_sector
#print axioms ThreeReflex.radial_disk
#print axioms ThreeReflex.six_disks_boundary
#print axioms ThreeReflex.six_disks_cover
#print axioms ThreeReflex.region
#print axioms ThreeReflex.disk_inside_region
#print axioms ThreeReflex.relative_frame
#print axioms ThreeReflex.relative_tip_plus
#print axioms ThreeReflex.relative_tip_minus
#print axioms ThreeReflex.central_contained
#print axioms ThreeReflex.frame_center_bounds
#print axioms ThreeReflex.branch_contained_general
#print axioms ThreeReflex.plus_disk_contained
#print axioms ThreeReflex.minus_disk_contained
#print axioms ThreeReflex.redundant_central
