import CombAngular
import CombConeAlg
namespace Comb
set_option maxHeartbeats 0
noncomputable def angle {m : Nat} (x y : Dir m) : ℝ :=
  min Real.pi ((Real.pi/2)*adist x y)
theorem angle_nonneg {m : Nat} (x y : Dir m) : 0 ≤ angle x y := by
  exact le_min Real.pi_pos.le (mul_nonneg (by positivity) (adist_nonneg x y))
theorem angle_le_pi {m : Nat} (x y : Dir m) : angle x y≤Real.pi := min_le_left _ _
theorem angle_comm {m : Nat} (x y : Dir m) : angle x y=angle y x := by simp [angle,adist_comm x y]
theorem angle_self {m : Nat} (x : Dir m) : angle x x=0 := by simp [angle,adist_self,Real.pi_pos.le]
theorem angle_zero {m : Nat} (x y : Dir m) (h : angle x y=0) : x=y := by
  apply adist_eq_zero
  unfold angle at h
  have hp : 0 < Real.pi/2 := by positivity
  by_cases hle : (Real.pi/2)*adist x y≤Real.pi
  · rw [min_eq_right hle] at h
    rcases mul_eq_zero.mp h with ht|ht
    · exact False.elim (hp.ne' ht)
    · exact ht
  · rw [min_eq_left (by linarith)] at h
    exact False.elim (Real.pi_pos.ne' h)
theorem angle_unclip {m : Nat} (x y : Dir m) (h : angle x y < Real.pi) :
    angle x y=(Real.pi/2)*adist x y := by
  unfold angle at *
  by_cases hl : (Real.pi/2)*adist x y≤Real.pi
  · exact min_eq_right hl
  · rw [min_eq_left (by linarith)] at h
    exact False.elim (lt_irrefl _ h)
theorem angle_triangle {m : Nat} (x y z : Dir m) : angle x z≤angle x y+angle y z := by
  by_cases h1:angle x y=Real.pi
  · rw [h1]
    linarith [angle_nonneg y z,angle_le_pi x z]
  · by_cases h2:angle y z=Real.pi
    · rw [h2]
      linarith [angle_nonneg x y,angle_le_pi x z]
    · rw [angle_unclip x y (lt_of_le_of_ne (angle_le_pi x y) h1),
        angle_unclip y z (lt_of_le_of_ne (angle_le_pi y z) h2)]
      calc
        angle x z≤(Real.pi/2)*adist x z := min_le_right _ _
        _ ≤ (Real.pi/2)*(adist x y+adist y z) :=
          mul_le_mul_of_nonneg_left (adist_triangle x y z) (by positivity)
        _ = _ := by ring
theorem angle_short_iff {m : Nat} (x y : Dir m) : angle x y < Real.pi ↔ adist x y < 2 := by
  constructor
  · intro h
    rw [angle_unclip x y h] at h
    have hp := Real.pi_pos
    by_contra h'
    push Not at h'
    nlinarith [mul_nonneg hp.le (sub_nonneg.mpr h')]
  · intro h
    have hp := Real.pi_pos
    have hh : (Real.pi/2)*adist x y < Real.pi := by nlinarith [mul_pos hp (sub_pos.mpr h)]
    exact lt_of_le_of_lt (min_le_right _ _) hh
inductive Point (m : Nat) where
| apex : Point m
| ray (r : ℝ) (hr : 0 < r) (d : Dir m) : Point m
noncomputable def radius {m : Nat} : Point m→ℝ
| .apex => 0
| .ray r _ _ => r
noncomputable def direction {m : Nat} : Point m→Dir m
| .apex => spine m 0 (Nat.zero_le _)
| .ray _ _ d => d
theorem radius_nonneg {m : Nat} (x : Point m) : 0≤radius x := by
  cases x with
  | apex=>exact le_rfl
  | ray r hr d=>exact hr.le
noncomputable def coneDist {m : Nat} (x y : Point m) : ℝ :=
  cdist (radius x) (radius y) (angle (direction x) (direction y))
theorem coneDist_self {m : Nat} (x : Point m) : coneDist x x=0 := by
  simp [coneDist,angle_self,cdist_zero_angle]
theorem coneDist_comm {m : Nat} (x y : Point m) : coneDist x y=coneDist y x := by
  unfold coneDist
  rw [angle_comm (direction x) (direction y),cdist_symm]
theorem coneDist_triangle {m : Nat} (x y z : Point m) :
    coneDist x z≤coneDist x y+coneDist y z :=
  cdist_triangle_clip (radius_nonneg x) (radius_nonneg y) (radius_nonneg z)
    (angle_le_pi _ _) (angle_le_pi _ _) (angle_nonneg _ _) (angle_le_pi _ _) (angle_triangle _ _ _)
theorem coneDist_radius_bound {m : Nat} (x y : Point m) : |radius x-radius y|≤coneDist x y :=
  cdist_radius_bound (radius_nonneg x) (radius_nonneg y) (angle_nonneg _ _) (angle_le_pi _ _)
theorem coneDist_eq_zero {m : Nat} (x y : Point m) (h : coneDist x y=0) : x=y := by
  have hrad := coneDist_radius_bound x y
  rw [h] at hrad
  have hr : radius x=radius y := sub_eq_zero.mp (abs_eq_zero.mp (le_antisymm hrad (abs_nonneg _)))
  cases x with
  | apex =>
    cases y with
    | apex => rfl
    | ray s hs e => change 0=s at hr; linarith
  | ray r hp d =>
    cases y with
    | apex => change r=0 at hr; linarith
    | ray s hs e =>
      change r=s at hr
      subst s
      change cdist r r (angle d e)=0 at h
      have ha : angle d e=0 := by
        by_contra hne
        have hpos : 0 < angle d e := lt_of_le_of_ne (angle_nonneg _ _) (Ne.symm hne)
        have hh := cdist_angle_strict hp hp le_rfl (angle_le_pi _ _) hpos
        rw [cdist_zero_angle,sub_self,abs_zero,h] at hh
        exact lt_irrefl _ hh
      have he := angle_zero d e ha
      subst e
      rfl
noncomputable instance (m : Nat) : MetricSpace (Point m) where
  dist := coneDist
  dist_self := coneDist_self
  dist_comm := coneDist_comm
  dist_triangle := coneDist_triangle
  eq_of_dist_eq_zero := coneDist_eq_zero _ _
theorem dist_def {m : Nat} (x y : Point m) : dist x y=coneDist x y := rfl
theorem dist_apex {m : Nat} (y : Point m) : dist (Point.apex : Point m) y=radius y :=
  cdist_radius_zero _ _ (radius_nonneg y)
theorem ray_dist {m : Nat} (r s : ℝ) (hr : 0 < r) (hs : 0 < s) (d e : Dir m) :
    dist (Point.ray r hr d) (Point.ray s hs e)=cdist r s (angle d e) := rfl
def MetricBetween {m : Nat} (x z y : Point m) : Prop := dist x z+dist z y=dist x y
theorem ray_between_dir {m : Nat} (r s t : ℝ) (hr : 0 < r) (hs : 0 < s) (ht : 0 < t)
    (x z y : Dir m) (h : MetricBetween (Point.ray r hr x) (Point.ray s hs z) (Point.ray t ht y)) :
    (adist x y < 2 ∧ Between x z y) ∨ z=x ∨ z=y := by
  change cdist r s (angle x z)+cdist s t (angle z y)=cdist r t (angle x y) at h
  rcases cdist_eq_angle hr hs ht (angle_nonneg _ _) (angle_le_pi _ _)
    (angle_nonneg _ _) (angle_le_pi _ _) (angle_nonneg _ _) (angle_le_pi _ _) (angle_triangle _ _ _) h with
    ⟨hshort,hadd⟩|⟨_,hzero|hzero⟩
  · left
    refine ⟨(angle_short_iff _ _).1 hshort,?_⟩
    have ha : angle x z < Real.pi := by linarith [angle_nonneg z y]
    have hb : angle z y < Real.pi := by linarith [angle_nonneg x z]
    rw [angle_unclip x y hshort,angle_unclip x z ha,angle_unclip z y hb] at hadd
    unfold Between
    have he : (Real.pi/2)*(adist x z+adist z y-adist x y)=0 := by linarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left (by positivity))
  · exact Or.inr (Or.inl (angle_zero x z hzero).symm)
  · exact Or.inr (Or.inr (angle_zero z y hzero))
theorem apex_between_dir {m : Nat} (r s : ℝ) (hr : 0 < r) (hs : 0 < s) (z y : Dir m)
    (h : MetricBetween Point.apex (Point.ray r hr z) (Point.ray s hs y)) : z=y := by
  unfold MetricBetween at h
  rw [dist_apex,dist_apex,ray_dist] at h
  change r+cdist r s (angle z y)=s at h
  apply angle_zero
  by_contra hne
  have hp : 0 < angle z y := lt_of_le_of_ne (angle_nonneg _ _) (Ne.symm hne)
  have hh := cdist_angle_strict hr hs le_rfl (angle_le_pi _ _) hp
  rw [cdist_zero_angle] at hh
  linarith [neg_le_abs (r-s)]
def Sect {m : Nat} (j : Nat) : Set (Point m)
| Point.apex => True
| Point.ray _ _ d => Barrier j d
def GeoConvex {m : Nat} (A : Set (Point m)) : Prop :=
  ∀ x∈A,∀ y∈A,∀ z,MetricBetween x z y→z∈A
theorem sect_convex {m : Nat} (j : Nat) : GeoConvex (Sect (m:=m) j) := by
  intro x hx y hy z hz
  cases z with
  | apex => trivial
  | ray s hs z =>
    cases x with
    | apex =>
      cases y with
      | apex =>
        unfold MetricBetween at hz
        rw [dist_apex,dist_comm (Point.ray s hs z) Point.apex,dist_apex,dist_self] at hz
        change s+s=0 at hz
        linarith
      | ray t ht y =>
        have he := apex_between_dir s t hs ht z y hz
        subst z
        exact hy
    | ray r hr x =>
      cases y with
      | apex =>
        have h : MetricBetween Point.apex (Point.ray s hs z) (Point.ray r hr x) := by
          unfold MetricBetween at *
          rw [dist_comm Point.apex (Point.ray s hs z),dist_comm (Point.ray s hs z) (Point.ray r hr x),
            add_comm,dist_comm Point.apex (Point.ray r hr x)]
          exact hz
        have he := apex_between_dir s r hs hr z x h
        subst z
        exact hx
      | ray t ht y =>
        change Barrier j x at hx
        change Barrier j y at hy
        change Barrier j z
        rcases ray_between_dir r s t hr hs ht x z y hz with ⟨hshort,hb⟩|he|he
        · exact barrier_closed_between j x y z hx hy hshort hb
        · rwa [he]
        · rwa [he]
theorem anchor_lipschitz {m : Nat} (x y : Dir m) : |x.anchor-y.anchor|≤adist x y := by
  classical
  by_cases h:x.anchor=y.anchor
  · rw [h,sub_self,abs_zero]
    exact adist_nonneg _ _
  · rw [adist,if_neg h]
    linarith [x.height_nonneg,y.height_nonneg]
theorem height_lipschitz {m : Nat} (x y : Dir m) : |x.height-y.height|≤adist x y := by
  classical
  by_cases h:x.anchor=y.anchor
  · rw [adist,if_pos h]
  · rw [adist,if_neg h]
    have hh : |x.height-y.height|≤x.height+y.height :=
      abs_le.mpr ⟨by linarith [x.height_nonneg],by linarith [y.height_nonneg]⟩
    linarith [abs_nonneg (x.anchor-y.anchor)]
open Classical in
noncomputable def isoMargin {m : Nat} (j : Nat) (d : Dir m) (i : Fin (m+1)) : ℝ :=
  if h:j < i.val then adist d (tooth m i.val (by have:=i.isLt; omega) (by omega)) else 1
theorem isoMargin_pos {m : Nat} (j : Nat) (d : Dir m) (hd : ¬Barrier j d) (i : Fin (m+1)) :
    0 < isoMargin j d i := by
  classical
  unfold isoMargin
  split
  · rename_i h
    have hne : adist d (tooth m i.val (by have:=i.isLt; omega) (by omega)) ≠ 0 := by
      intro he
      have hEq := adist_eq_zero _ _ he
      apply hd
      rw [hEq]
      exact Or.inr ⟨i.val,h,by have:=i.isLt; omega,rfl,rfl⟩
    exact lt_of_le_of_ne (adist_nonneg _ _) hne.symm
  · norm_num
theorem barrier_separation {m : Nat} (j : Nat) (d : Dir m) (hd : ¬Barrier j d) :
    ∃ ε:ℝ,0 < ε ∧ ∀ e,Barrier j e→ε≤adist d e := by
  classical
  let η := max (d.anchor-((j:ℝ)-1)) (d.height-1/2)
  have hη : 0 < η := by
    have h : ¬(d.anchor≤(j:ℝ)-1 ∧ d.height≤1/2) := fun h=>hd (Or.inl h)
    by_cases h1:d.anchor≤(j:ℝ)-1
    · have h2 : 1/2 < d.height := lt_of_not_ge (fun h2=>h ⟨h1,h2⟩)
      exact lt_of_lt_of_le (sub_pos.mpr h2) (le_max_right _ _)
    · exact lt_of_lt_of_le (sub_pos.mpr (lt_of_not_ge h1)) (le_max_left _ _)
  obtain ⟨k,hk,hmin⟩ := Finset.exists_min_image (Finset.univ : Finset (Fin (m+1))) (isoMargin j d) Finset.univ_nonempty
  refine ⟨min η (isoMargin j d k),lt_min hη (isoMargin_pos j d hd k),?_⟩
  intro e he
  rcases he with ⟨ha,hh⟩|⟨i,hi,him,ha,hh⟩
  · have h1 := anchor_lipschitz d e
    have h2 := height_lipschitz d e
    have h3 : d.anchor-((j:ℝ)-1)≤adist d e := by linarith [le_abs_self (d.anchor-e.anchor)]
    have h4 : d.height-1/2≤adist d e := by linarith [le_abs_self (d.height-e.height)]
    exact (min_le_left _ _).trans (max_le h3 h4)
  · let l : Fin (m+1) := ⟨i,by omega⟩
    have he' : e=tooth m i him (by omega) := Dir.ext ha hh
    have hl : isoMargin j d l=adist d e := by
      unfold isoMargin
      rw [dif_pos hi,he']
    exact (min_le_right _ _).trans ((hmin l (Finset.mem_univ _)).trans_eq hl)
theorem cdist_positive_angle_separation (r δ : ℝ) (hr : 0 < r) (hδ : 0 < δ) (hδπ : δ≤Real.pi) :
    ∃ ε:ℝ,0 < ε ∧ ε≤r ∧ ∀ s θ,0≤s→δ≤θ→θ≤Real.pi→ε≤cdist r s θ := by
  have hc : 0 < 1-Real.cos δ := by
    have hh := Real.cos_lt_cos_of_nonneg_of_le_pi le_rfl hδπ hδ
    rw [Real.cos_zero] at hh
    linarith
  let M := Real.sqrt (r^2*(1-Real.cos δ))
  have hM : 0 < M := Real.sqrt_pos.mpr (mul_pos (sq_pos_of_pos hr) hc)
  refine ⟨min (r/2) M,lt_min (by positivity) hM,(min_le_left _ _).trans (by linarith),?_⟩
  intro s θ hs hθ hθπ
  by_cases hslow:s<r/2
  · have hrad := cdist_radius_bound hr.le hs (hδ.le.trans hθ) hθπ
    exact (min_le_left _ _).trans (by linarith [le_abs_self (r-s)])
  · have hcos := Real.cos_le_cos_of_nonneg_of_le_pi hδ.le hθπ hθ
    have hmul : r^2≤2*r*s := by nlinarith [mul_nonneg hr.le (show 0≤s-r/2 by linarith)]
    have h1 := mul_le_mul_of_nonneg_right hmul hc.le
    have h2 := mul_le_mul_of_nonneg_left (show 1-Real.cos δ≤1-Real.cos θ by linarith) (show 0≤2*r*s by positivity)
    have h3 := cdist_sq hr.le hs θ
    have h4 : r^2*(1-Real.cos δ)≤cdist r s θ^2 := by
      nlinarith [sq_nonneg (r-s)]
    have hM' : M^2=r^2*(1-Real.cos δ) := Real.sq_sqrt (by positivity)
    have hle : M≤cdist r s θ := by
      by_contra hn
      push Not at hn
      have hh := mul_pos (sub_pos.mpr hn)
        (show 0 < M+cdist r s θ by linarith [cdist_nonneg r s θ])
      nlinarith
    exact (min_le_right _ _).trans hle
theorem sect_isClosed {m : Nat} (j : Nat) : IsClosed (Sect (m:=m) j) := by
  rw [←isOpen_compl_iff,Metric.isOpen_iff]
  intro x hx
  cases x with
  | apex => exact False.elim (hx trivial)
  | ray r hr d =>
    have hd : ¬Barrier j d := hx
    obtain ⟨δ,hδ,hsep⟩ := barrier_separation j d hd
    let θ0 := min Real.pi ((Real.pi/2)*δ)
    have hθ0 : 0 < θ0 := lt_min Real.pi_pos (mul_pos (by positivity) hδ)
    have hθπ : θ0≤Real.pi := min_le_left _ _
    obtain ⟨ε,hε,hεr,hεsep⟩ := cdist_positive_angle_separation r θ0 hr hθ0 hθπ
    refine ⟨ε,hε,?_⟩
    intro y hy hySect
    have hdist := Metric.mem_ball.mp hy
    rw [dist_comm] at hdist
    cases y with
    | apex =>
      rw [dist_comm,dist_apex] at hdist
      exact (not_lt_of_ge hεr) hdist
    | ray s hs e =>
      have he : Barrier j e := hySect
      have hangle : θ0≤angle d e := min_le_min le_rfl (mul_le_mul_of_nonneg_left (hsep e he) (by positivity))
      rw [ray_dist] at hdist
      exact (not_lt_of_ge (hεsep s _ hs.le hangle (angle_le_pi _ _))) hdist
end Comb
#print axioms Comb.angle_nonneg
#print axioms Comb.angle_le_pi
#print axioms Comb.angle_comm
#print axioms Comb.angle_self
#print axioms Comb.angle_zero
#print axioms Comb.angle_unclip
#print axioms Comb.angle_triangle
#print axioms Comb.angle_short_iff
#print axioms Comb.radius_nonneg
#print axioms Comb.coneDist_self
#print axioms Comb.coneDist_comm
#print axioms Comb.coneDist_triangle
#print axioms Comb.coneDist_radius_bound
#print axioms Comb.coneDist_eq_zero
#print axioms Comb.dist_def
#print axioms Comb.dist_apex
#print axioms Comb.ray_dist
#print axioms Comb.ray_between_dir
#print axioms Comb.apex_between_dir
#print axioms Comb.sect_convex
#print axioms Comb.anchor_lipschitz
#print axioms Comb.height_lipschitz
#print axioms Comb.isoMargin_pos
#print axioms Comb.barrier_separation
#print axioms Comb.cdist_positive_angle_separation
#print axioms Comb.sect_isClosed
