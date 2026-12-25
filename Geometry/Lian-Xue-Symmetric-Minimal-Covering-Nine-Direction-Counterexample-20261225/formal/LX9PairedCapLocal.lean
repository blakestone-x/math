module
public import LX9ExposedPoint
public import Mathlib.Tactic.Abel
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.MetricSpace.Basic

@[expose] public section
namespace LX9

open Set
open scoped Pointwise

theorem lattice_add_mem {x y : Point} (hx : x∈LatticePoints) (hy : y∈LatticePoints) :
    x+y∈LatticePoints := by
  obtain ⟨u,rfl⟩:=hx
  obtain ⟨v,rfl⟩:=hy
  exact ⟨u+v,castZ_add _ _⟩

theorem lattice_neg_mem {x : Point} (hx : x∈LatticePoints) : -x∈LatticePoints := by
  obtain ⟨u,rfl⟩:=hx
  exact ⟨-u,castZ_neg _⟩

theorem lattice_sub_mem {x y : Point} (hx : x∈LatticePoints) (hy : y∈LatticePoints) :
    x-y∈LatticePoints := by
  rw [sub_eq_add_neg]
  exact lattice_add_mem hx (lattice_neg_mem hy)

theorem lattice_zero_mem : (0:Point)∈LatticePoints := ⟨0,castZ_zero⟩

theorem lattice_small_zero {x : Point} (hx : x∈LatticePoints) (hn : ‖x‖<1) : x=0 := by
  obtain ⟨z,rfl⟩:=hx
  unfold castZ at hn
  simp only [Prod.norm_def,Real.norm_eq_abs,max_lt_iff,abs_lt] at hn
  have h1 : z.1=0 := by
    have h1l : -1<z.1 := by exact_mod_cast hn.1.1
    have h1r : z.1<1 := by exact_mod_cast hn.1.2
    omega
  have h2 : z.2.1=0 := by
    have h2l : -1<z.2.1 := by exact_mod_cast hn.2.1.1
    have h2r : z.2.1<1 := by exact_mod_cast hn.2.1.2
    omega
  have h3 : z.2.2=0 := by
    have h3l : -1<z.2.2 := by exact_mod_cast hn.2.2.1
    have h3r : z.2.2<1 := by exact_mod_cast hn.2.2.2
    omega
  apply Prod.ext
  · simp [castZ,h1]
  · apply Prod.ext <;> simp [castZ,h2,h3]

theorem lattice_gap {x y : Point} (hx : x∈LatticePoints) (hy : y∈LatticePoints)
    (hne : x≠y) : 1≤dist x y := by
  by_contra hn
  apply hne
  exact sub_eq_zero.mp (lattice_small_zero (lattice_sub_mem hx hy) (by simpa [dist_eq_norm] using lt_of_not_ge hn))

/-- There is a neighborhood in which the only possible lattice point
is its center, whether or not the center is itself a lattice point. -/
theorem lattice_isolation (p : Point) : ∃ r>0,∀ x∈LatticePoints,dist x p<r → x=p := by
  by_cases hp : p∈LatticePoints
  · refine ⟨1,by norm_num,?_⟩
    intro x hx hd
    by_contra hne
    linarith [lattice_gap hx hp hne]
  · obtain ⟨r,hr,hs⟩:=Metric.isOpen_iff.mp latticePoints_closed.isOpen_compl p hp
    refine ⟨r,hr,?_⟩
    intro x hx hd
    exact False.elim (hs (Metric.mem_ball.mpr hd) hx)

def Rest (v : Point) : Set Point := {x∈LatticePoints | x≠0 ∧ x≠v+v}

theorem Rest_closed {v : Point} (hv : v+v∈LatticePoints) : IsClosed (Rest v) := by
  have he : Rest v =
      LatticePoints ∩ ({x | 1≤dist x (0:Point)} ∩ {x | 1≤dist x (v+v)}) := by
    ext x
    constructor
    · rintro ⟨hx,h0,hv'⟩
      exact ⟨hx,lattice_gap hx lattice_zero_mem h0,lattice_gap hx hv hv'⟩
    · rintro ⟨hx,h0,hv'⟩
      refine ⟨hx,?_,?_⟩
      · intro he
        change 1≤dist x 0 at h0
        rw [he,dist_self] at h0
        norm_num at h0
      · intro he
        change 1≤dist x (v+v) at hv'
        rw [he,dist_self] at hv'
        norm_num at hv'
  rw [he]
  exact latticePoints_closed.inter ((isClosed_le continuous_const (continuous_id.dist continuous_const)).inter
    (isClosed_le continuous_const (continuous_id.dist continuous_const)))

theorem tangent_exists (l : Point→L[ℝ]ℝ) : ∃ u : Point,u≠0 ∧ l u=0 := by
  let e1 : Point := (1,0,0)
  let e2 : Point := (0,1,0)
  by_cases h1 : l e1=0
  · exact ⟨e1,by simp [e1],h1⟩
  · let u := (l e2)•e1-(l e1)•e2
    refine ⟨u,?_,?_⟩
    · intro he
      apply h1
      have h := congrArg (fun x : Point=>x.2.1) he
      change l e2*0-l e1*1=0 at h
      linarith
    · unfold u
      simp
      ring

/-- If the antipodal exposed points lie in one lattice coset, this coset
has a third point of the covering body. -/
theorem third_rep {P : Set Point} (hpcomp : IsCompact P) (hpsym : Symmetric P)
    (hpcov : Cover P) {v : Point} (hv : v∈P) (l : Point→L[ℝ]ℝ)
    (huniq : ∀ x∈P,l x=l v→x=v)
    (hlat : v+v∈LatticePoints) :
    ∃ w∈P,w≠v ∧ w≠ -v ∧ v-w∈LatticePoints := by
  have hcl : IsClosed (P+Rest v) := (Rest_closed hlat).add_left_of_isCompact hpcomp
  have hmem : v∈P+Rest v := by
    by_contra hn
    obtain ⟨r,hr,hball⟩:=Metric.isOpen_iff.mp hcl.isOpen_compl v hn
    obtain ⟨u,hun,hu⟩:=tangent_exists l
    have hunorm : 0<‖u‖ := norm_pos_iff.mpr hun
    let t := r/(2*‖u‖)
    have ht : 0<t := by unfold t; positivity
    let p := v+t•u
    have hpne : p≠v := by
      intro he
      have hh : t•u=0 := by
        change v+t•u=v at he
        exact add_left_cancel (by simpa using he : v+t•u=v+0)
      exact (smul_ne_zero ht.ne' hun) hh
    have hdist : dist p v<r := by
      have he : p-v=t•u := by unfold p; abel
      rw [dist_eq_norm,he,norm_smul,Real.norm_of_nonneg ht.le]
      unfold t
      field_simp
      linarith
    have hpL : l p=l v := by simp [p,hu]
    have hpNo : p∉P := fun hp=>hpne (huniq _ hp hpL)
    have hpNo2 : p-(v+v)∉P := by
      intro hp
      have hh := hpsym _ hp
      have he : l (-(p-(v+v)))=l v := by simp [hpL]
      have hEq := huniq _ hh he
      apply hpne
      calc
        p = -(-(p-(v+v)))+(v+v) := by abel
        _ = v := by rw [hEq]; abel
    obtain ⟨z,hz⟩:=hpcov p
    have h0 : castZ z≠0 := by
      intro he
      rw [he,sub_zero] at hz
      exact hpNo hz
    have h2 : castZ z≠v+v := by
      intro he
      rw [he] at hz
      exact hpNo2 hz
    have hpm : p∈P+Rest v := Set.mem_add.mpr ⟨p-castZ z,hz,castZ z,⟨⟨z,rfl⟩,h0,h2⟩,sub_add_cancel _ _⟩
    exact (hball (Metric.mem_ball.mpr hdist)) hpm
  obtain ⟨w,hw,z,⟨hz,h0,h2⟩,he⟩:=Set.mem_add.mp hmem
  refine ⟨w,hw,?_,?_,?_⟩
  · intro hh
    subst w
    apply h0
    exact add_left_cancel (by simpa using he : v+z=v+0)
  · intro hh
    subst w
    apply h2
    calc
      z = v+(-v+z) := by abel
      _ = v+v := by rw [he]
  · have hh : v-w=z := by rw [←he]; abel
    rw [hh]
    exact hz

/-- Exposed caps of compact bodies shrink into any specified neighborhood. -/
theorem cap_close {P : Set Point} (hpcomp : IsCompact P)
    {v : Point} (l : Point→L[ℝ]ℝ)
    (hlmax : ∀ x∈P,l x≤l v) (huniq : ∀ x∈P,l x=l v→x=v)
    (r : ℝ) (hr : 0<r) :
    ∃ η>0,∀ x∈P,l v-η<l x → dist x v<r := by
  let B : Set Point := P∩{x | r≤dist x v}
  by_cases hB : B.Nonempty
  · have hc : IsCompact B := hpcomp.inter_right (isClosed_le continuous_const (continuous_id.dist continuous_const))
    obtain ⟨y,hy,hymax⟩:=hc.exists_isMaxOn hB l.continuous.continuousOn
    have hne : y≠v := by
      intro he
      have hd := hy.2
      change r≤dist y v at hd
      rw [he,dist_self] at hd
      linarith
    have hlt : l y<l v := lt_of_le_of_ne (hlmax y hy.1) (fun he=>hne (huniq y hy.1 he))
    refine ⟨l v-l y,by linarith,?_⟩
    intro x hx hxlt
    by_contra hn
    have h := hymax (show x∈B from ⟨hx,le_of_not_gt hn⟩)
    change l x≤l y at h
    linarith
  · refine ⟨1,by norm_num,?_⟩
    intro x hx _
    by_contra hn
    exact hB ⟨x,hx,le_of_not_gt hn⟩

#print axioms lattice_gap
#print axioms lattice_isolation
#print axioms third_rep
#print axioms cap_close

end LX9
