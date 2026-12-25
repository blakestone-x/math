module
public import LX9CoverTree
public import LX9Directions
public import Mathlib.Analysis.Convex.Hull
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Algebra.Module.Basic

@[expose] public section
namespace LX9

def K : Set Point := {x | Sat baseRows x}

theorem castZ_zero : castZ 0=(0:Point) := by
  apply Prod.ext
  · simp [castZ]
  · apply Prod.ext <;> simp [castZ]

theorem castZ_add (u v : ZTriple) : castZ (u+v)=castZ u+castZ v := by
  apply Prod.ext
  · simp [castZ]
  · apply Prod.ext <;> simp [castZ]

theorem cover_all (p : Point) : ∃ z : ZTriple,p-castZ z∈K := by
  let z : ZTriple := (⌊p.1⌋,⌊p.2.1⌋,⌊p.2.2⌋)
  let frac : Point := p-castZ z
  have h1 : 0≤frac.1 := by
    change 0≤p.1-(⌊p.1⌋:ℤ)
    linarith [Int.floor_le p.1]
  have h2 : frac.1≤1 := by
    change p.1-(⌊p.1⌋:ℤ)≤1
    linarith [Int.lt_floor_add_one p.1]
  have h3 : 0≤frac.2.1 := by
    change 0≤p.2.1-(⌊p.2.1⌋:ℤ)
    linarith [Int.floor_le p.2.1]
  have h4 : frac.2.1≤1 := by
    change p.2.1-(⌊p.2.1⌋:ℤ)≤1
    linarith [Int.lt_floor_add_one p.2.1]
  have h5 : 0≤frac.2.2 := by
    change 0≤p.2.2-(⌊p.2.2⌋:ℤ)
    linarith [Int.floor_le p.2.2]
  have h6 : frac.2.2≤1 := by
    change p.2.2-(⌊p.2.2⌋:ℤ)≤1
    linarith [Int.lt_floor_add_one p.2.2]
  have hc : Sat cubeRows frac := by
    intro r hr
    simp [cubeRows] at hr
    rcases hr with hr|hr|hr|hr|hr|hr <;> subst r <;> norm_num [Row.holds] <;> linarith
  obtain ⟨w,hw⟩:=cover_cube frac hc
  refine ⟨z+w,?_⟩
  change Sat baseRows (p-castZ (z+w))
  rw [castZ_add,←sub_sub]
  exact hw

theorem K_symmetric {x : Point} (hx : x∈K) : -x∈K := by
  intro r hr
  have h := hx (oppRow r) (opp_mem hr)
  unfold Row.holds at h ⊢
  unfold oppRow at h
  push_cast at h
  change (r.a:ℝ)*(-x.1)+(r.b:ℝ)*(-x.2.1)+(r.c:ℝ)*(-x.2.2)≤(r.d:ℝ)
  linarith

def rowLinear (r : Row) : Point→ₗ[ℝ]ℝ where
  toFun x := (r.a:ℝ)*x.1+(r.b:ℝ)*x.2.1+(r.c:ℝ)*x.2.2
  map_add' x y := by simp; ring
  map_smul' a x := by simp; ring

theorem rowContinuous (r : Row) : Continuous (rowLinear r) := by
  change Continuous (fun x:Point=>(r.a:ℝ)*x.1+(r.b:ℝ)*x.2.1+(r.c:ℝ)*x.2.2)
  fun_prop

theorem K_repr : K=⋂ r : Row, ⋂ _ : r∈baseRows,(rowLinear r) ⁻¹' Set.Iic (r.d:ℝ) := by
  ext x
  simp only [K,Set.mem_setOf_eq,Sat,Set.mem_iInter,Set.mem_preimage,Set.mem_Iic]
  rfl

theorem K_closed : IsClosed K := by
  rw [K_repr]
  exact isClosed_iInter fun r=>isClosed_iInter fun _=>isClosed_Iic.preimage (rowContinuous r)

theorem K_convex : Convex ℝ K := by
  rw [K_repr]
  exact convex_iInter fun r=>convex_iInter fun _=>(convex_Iic _).linear_preimage (rowLinear r)

theorem K_compact : IsCompact K := by
  have hc : IsCompact (Set.Icc (-1:ℝ) 1 ×ˢ (Set.Icc (-1:ℝ) 1 ×ˢ Set.Icc (-2:ℝ) 2)) :=
    isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  apply hc.of_isClosed_subset K_closed
  intro x hx
  have h1 := hx ⟨-20,0,0,15⟩ (by decide)
  have h2 := hx ⟨20,0,0,15⟩ (by decide)
  have h3 := hx ⟨0,-20,0,15⟩ (by decide)
  have h4 := hx ⟨0,20,0,15⟩ (by decide)
  have h5 := hx ⟨0,0,-20,21⟩ (by decide)
  have h6 := hx ⟨0,0,20,21⟩ (by decide)
  norm_num [Row.holds] at h1 h2 h3 h4 h5 h6
  exact ⟨⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩⟩

theorem row_bounds : baseRows.all (fun r=>decide (|r.a|≤7000 ∧ |r.b|≤7000 ∧ |r.c|≤7000 ∧ 15≤r.d))=true := by decide

theorem small_mul (a x : ℝ) (ha : |a|≤7000) (hx : |x|≤1/100000) : a*x≤7/100 := by
  calc
    a*x≤|a*x| := le_abs_self _
    _= |a| * |x| := abs_mul _ _
    _≤7000*(1/100000) := mul_le_mul ha hx (abs_nonneg _) (by norm_num)
    _=7/100 := by norm_num

theorem K_interior_nonempty : (interior K).Nonempty := by
  let I := Set.Ioo (-1/100000:ℝ) (1/100000)
  let U : Set Point := I ×ˢ (I ×ˢ I)
  have ho : IsOpen U := isOpen_Ioo.prod (isOpen_Ioo.prod isOpen_Ioo)
  have h0 : (0:Point)∈U := by
    change (0:ℝ)∈I ∧ (0:ℝ)∈I ∧ (0:ℝ)∈I
    norm_num [I]
  have hsub : U⊆K := by
    intro x hx r hr
    obtain ⟨h1,h2,h3,h4⟩:=of_decide_eq_true (List.all_eq_true.mp row_bounds r hr)
    have ha : |(r.a:ℝ)|≤7000 := by exact_mod_cast h1
    have hb : |(r.b:ℝ)|≤7000 := by exact_mod_cast h2
    have hc : |(r.c:ℝ)|≤7000 := by exact_mod_cast h3
    have hd : (15:ℝ)≤r.d := by exact_mod_cast h4
    have hx1 : |x.1|≤1/100000 := abs_le.mpr ⟨by linarith [hx.1.1],hx.1.2.le⟩
    have hx2 : |x.2.1|≤1/100000 := abs_le.mpr ⟨by linarith [hx.2.1.1],hx.2.1.2.le⟩
    have hx3 : |x.2.2|≤1/100000 := abs_le.mpr ⟨by linarith [hx.2.2.1],hx.2.2.2.le⟩
    unfold Row.holds
    linarith [small_mul _ _ ha hx1,small_mul _ _ hb hx2,small_mul _ _ hc hx3]
  exact ⟨0,interior_maximal hsub ho h0⟩

theorem U1_forbidden (p : Point) (h : ∀ v∈U1, Sat baseRows (p+castZ v)) : False := by
  have h1 := h (0,0,0) (by decide) ⟨-6820,-3700,-4300,4155⟩ (by decide)
  have h2 := h (0,0,1) (by decide) ⟨40,220,200,139⟩ (by decide)
  have h3 := h (1,0,0) (by decide) ⟨260,400,-100,380⟩ (by decide)
  have h4 := h (1,-1,1) (by decide) ⟨820,-6620,-1440,3925⟩ (by decide)
  norm_num [Row.holds,castZ] at h1 h2 h3 h4
  linarith only [h1,h2,h3,h4]

theorem U2_forbidden (p : Point) (h : ∀ v∈U2, Sat baseRows (p+castZ v)) : False := by
  have h1 := h (0,0,0) (by decide) ⟨-3580,-6700,-6100,3645⟩ (by decide)
  have h2 := h (0,1,0) (by decide) ⟨-340,3100,800,1805⟩ (by decide)
  have h3 := h (0,0,1) (by decide) ⟨0,-20,100,110⟩ (by decide)
  have h4 := h (1,0,0) (by decide) ⟨20,0,0,15⟩ (by decide)
  norm_num [Row.holds,castZ] at h1 h2 h3 h4
  linarith only [h1,h2,h3,h4]

theorem exists_dirIdx {v : ZTriple} (hv : v∈signedDirs) : ∃ i : Fin 19,getDir i=v := by
  obtain ⟨i,hi,he⟩:=List.mem_iff_getElem.mp hv
  refine ⟨⟨i,by simpa [signedDirs] using hi⟩,?_⟩
  unfold getDir
  rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi]
  exact he

theorem embed_sound {u t : List ZTriple} (he : embeds u t = true)
    (p : Point) (h : ∀ v∈t,Sat baseRows (p+castZ v)) :
    ∃ p' : Point, ∀ v∈u, Sat baseRows (p'+castZ v) := by
  obtain ⟨w,hw,he'⟩:=List.any_eq_true.mp he
  refine ⟨p+castZ w,?_⟩
  intro v hv
  have hv' : v+w∈t := of_decide_eq_true (List.all_eq_true.mp he' v hv)
  have hh:=h (v+w) hv'
  rw [castZ_add] at hh
  simpa [add_assoc,add_comm,add_left_comm] using hh

/-- A basis with determinant ±1 cannot have all six translated Kuhn
tetrahedra inside the actual real halfspace body K. -/
theorem no_Kuhn (a b c : ZTriple) (hdet : |det3 a b c|=1) :
    ¬ (∀ t∈family a b c,∃ p : Point,∀ v∈t,Sat baseRows (p+castZ v)) := by
  intro h
  have hdirs (t : List ZTriple) (ht : t∈family a b c) (h0 : 0∈t) :
      ∀ v∈t,v∈signedDirs := by
    obtain ⟨p,hp⟩:=h t ht
    intro v hv
    apply short_of_pair (hp v hv) (hp 0 h0)
    rw [castZ_zero,add_zero,add_sub_cancel_left]
  have hA := hdirs (path a b c) (by simp [family]) (by simp [path])
  have hB := hdirs (path b c a) (by simp [family]) (by simp [path])
  have hC := hdirs (path c a b) (by simp [family]) (by simp [path])
  have hD := hdirs (path a c b) (by simp [family]) (by simp [path])
  have ha := hA a (by simp [path])
  have hb := hB b (by simp [path])
  have hc := hC c (by simp [path])
  have hab := hA (a+b) (by simp [path])
  have hbc := hB (b+c) (by simp [path])
  have hac := hD (a+c) (by simp [path])
  have habc := hA (a+b+c) (by simp [path])
  have hv : validPartial a b c=true := by
    simp [validPartial,partials,ha,hb,hc,hab,hbc,hac,habc]
  obtain ⟨i,hi⟩:=exists_dirIdx ha
  obtain ⟨j,hj⟩:=exists_dirIdx hb
  obtain ⟨k,hk⟩:=exists_dirIdx hc
  have hh:=reject_table i j k
  unfold rejectProp at hh
  rw [hi,hj,hk] at hh
  obtain ⟨t,ht,he⟩:=List.any_eq_true.mp (hh hdet hv)
  obtain ⟨p,hp⟩:=h t ht
  have he' : embeds U1 t=true ∨ embeds U2 t=true := by simpa using he
  rcases he' with he|he
  · obtain ⟨p',hp'⟩:=embed_sound he p hp
    exact U1_forbidden p' hp'
  · obtain ⟨p',hp'⟩:=embed_sound he p hp
    exact U2_forbidden p' hp'

/-- Actual symmetric convex body, standard integer lattice covering, and
failure for every determinant-one-or-minus-one basis. -/
theorem symmetric_no_Kuhn_counterexample :
    IsCompact K ∧ Convex ℝ K ∧ (interior K).Nonempty ∧
    (∀ x∈K,-x∈K) ∧
    (∀ p : Point,∃ z : ZTriple,p-castZ z∈K) ∧
    (∀ a b c : ZTriple,|det3 a b c|=1 →
      ¬ (∀ t∈family a b c,∃ p : Point,∀ v∈t,p+castZ v∈K)) :=
  ⟨K_compact,K_convex,K_interior_nonempty,fun _=>K_symmetric,cover_all,no_Kuhn⟩

#print axioms cover_all
#print axioms K_symmetric
#print axioms K_compact
#print axioms K_convex
#print axioms K_interior_nonempty
#print axioms U1_forbidden
#print axioms U2_forbidden
#print axioms no_Kuhn
#print axioms symmetric_no_Kuhn_counterexample

end LX9
