import Mathlib.Tactic
namespace LatticeResidue

abbrev Point (d : ℕ) := Fin d → ℤ
def residue (q d : ℕ) (x : Point d) : Fin d → ZMod q := fun i => x i
def dividedDiff (q d : ℕ) (x y : Point d) : Point d := fun i => (x i-y i)/(q:ℤ)
def realPoint (d : ℕ) (x : Point d) : Fin d → ℝ := fun i => x i

theorem same_residue_divides (q d : ℕ) (x y : Point d)
    (h : residue q d x=residue q d y) : ∀ i, (q:ℤ) ∣ x i-y i := by
  intro i
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ q).mp
  push_cast
  exact sub_eq_zero.mpr (congrFun h i)

theorem reconstruct (q d : ℕ) (x y : Point d) (h : residue q d x=residue q d y) :
    ∀ i, (q:ℤ)*(dividedDiff q d x y i)=x i-y i := by
  intro i
  exact Int.mul_ediv_cancel' (same_residue_divides q d x y h i)

theorem fiber_injective (q d : ℕ) (x z y : Point d)
    (hx : residue q d x=residue q d y) (hz : residue q d z=residue q d y)
    (h : dividedDiff q d x y=dividedDiff q d z y) : x=z := by
  ext i
  have h1 := reconstruct q d x y hx i
  have h2 := reconstruct q d z y hz i
  rw [congrFun h i] at h1
  linarith

theorem finite_residue_bound (q d : ℕ) [NeZero q] (A B : Finset (Point d))
    (h : ∀ x∈A,∀ y∈A,residue q d x=residue q d y → dividedDiff q d x y∈B) :
    A.card≤q^d*B.card := by
  classical
  have hf : ∀ r∈A.image (residue q d), (A.filter (fun x => residue q d x=r)).card≤B.card := by
    intro r hr
    obtain ⟨y,hy,hyr⟩ := Finset.mem_image.mp hr
    apply Finset.card_le_card_of_injOn (fun x => dividedDiff q d x y)
    · intro x hx
      obtain ⟨hxA,hxr⟩ := Finset.mem_filter.mp hx
      exact h x hxA y hy (hxr.trans hyr.symm)
    · intro x hx z hz he
      obtain ⟨_,hxr⟩ := Finset.mem_filter.mp hx
      obtain ⟨_,hzr⟩ := Finset.mem_filter.mp hz
      exact fiber_injective q d x z y (hxr.trans hyr.symm) (hzr.trans hyr.symm) he
  have hc := A.card_le_mul_card_image B.card hf
  have hcard : (A.image (residue q d)).card≤q^d := by
    have h' := Finset.card_le_univ (A.image (residue q d))
    simpa [Fintype.card_pi,ZMod.card] using h'
  exact hc.trans (by rw [mul_comm]; exact Nat.mul_le_mul_right _ hcard)

theorem convex_scaled_difference (q d : ℕ) [NeZero q] (a : ℝ)
    (ha : 0≤a) (hq : 2*a≤(q:ℝ)) (K : Set (Fin d → ℝ)) (hK : Convex ℝ K)
    (h0 : 0∈K) (hsym : ∀ u∈K, -u∈K)
    (x y : Point d) (u v : Fin d → ℝ)
    (hu : u∈K) (hv : v∈K) (hx : realPoint d x=a • u) (hy : realPoint d y=a • v)
    (hr : residue q d x=residue q d y) :
    realPoint d (dividedDiff q d x y)∈K := by
  have hm : (1/2:ℝ) • u+(1/2:ℝ) • (-v)∈K :=
    hK hu (hsym v hv) (by norm_num) (by norm_num) (by norm_num)
  have hqpos : (0:ℝ)<q := by exact_mod_cast NeZero.pos q
  have ht : 0≤2*a/(q:ℝ) := by positivity
  have ht1 : 2*a/(q:ℝ)≤1 := (div_le_one hqpos).mpr hq
  have hscaled := hK hm h0 ht (by linarith : 0≤1-2*a/(q:ℝ)) (by ring : 2*a/(q:ℝ)+(1-2*a/(q:ℝ))=1)
  have e : realPoint d (dividedDiff q d x y)=
      (2*a/(q:ℝ)) • ((1/2:ℝ) • u+(1/2:ℝ) • (-v))+(1-2*a/(q:ℝ)) • 0 := by
    ext i
    have hi := reconstruct q d x y hr i
    have hcast := congrArg (fun z : ℤ => (z:ℝ)) hi
    push_cast at hcast
    have hxi := congrFun hx i
    have hyi := congrFun hy i
    change (x i:ℝ)=a*u i at hxi
    change (y i:ℝ)=a*v i at hyi
    rw [hxi,hyi] at hcast
    simp only [realPoint,Pi.add_apply,Pi.smul_apply,smul_eq_mul,Pi.neg_apply,Pi.zero_apply,mul_zero,add_zero]
    field_simp
    nlinarith
  rw [e]
  exact hscaled

theorem convex_lattice_bound (q d : ℕ) [NeZero q] (a : ℝ)
    (ha : 0≤a) (hq : 2*a≤(q:ℝ)) (K : Set (Fin d → ℝ)) (hK : Convex ℝ K)
    (h0 : 0∈K) (hsym : ∀ u∈K, -u∈K) (A B : Finset (Point d))
    (hA : ∀ x∈A, ∃ u∈K, realPoint d x=a • u)
    (hB : ∀ x : Point d, realPoint d x∈K → x∈B) :
    A.card≤q^d*B.card := by
  apply finite_residue_bound
  intro x hx y hy hr
  obtain ⟨u,hu,hxu⟩ := hA x hx
  obtain ⟨v,hv,hyv⟩ := hA y hy
  exact hB _ (convex_scaled_difference q d a ha hq K hK h0 hsym x y u v hu hv hxu hyv hr)

theorem infinite_residue_bound (q d : ℕ) [NeZero q] (A B : Set (Point d))
    (hB : B.Finite)
    (h : ∀ x∈A,∀ y∈A,residue q d x=residue q d y → dividedDiff q d x y∈B) :
    A.Finite ∧ A.ncard≤q^d*B.ncard := by
  classical
  let repr (r : Fin d → ZMod q) : Point d :=
    if hr : ∃ x∈A,residue q d x=r then Classical.choose hr else 0
  have repr_spec (r : Fin d → ZMod q) (hr : ∃ x∈A,residue q d x=r) :
      repr r ∈ A ∧ residue q d (repr r)=r := by
    rw [show repr r=Classical.choose hr by unfold repr; rw [dif_pos hr]]
    exact Classical.choose_spec hr
  let f : A → (Fin d → ZMod q) × B := fun x =>
    (residue q d x.val, ⟨dividedDiff q d x.val (repr (residue q d x.val)),
      h x.val x.prop _ (repr_spec _ ⟨x.val,x.prop,rfl⟩).1
        (repr_spec _ ⟨x.val,x.prop,rfl⟩).2.symm⟩)
  have hinj : Function.Injective f := by
    intro x y he
    have hres := congrArg Prod.fst he
    change residue q d x.val=residue q d y.val at hres
    have hdiff := congrArg (fun z => z.2.val) he
    change dividedDiff q d x.val (repr (residue q d x.val)) =
      dividedDiff q d y.val (repr (residue q d y.val)) at hdiff
    rw [← hres] at hdiff
    apply Subtype.ext
    exact fiber_injective q d x.val y.val _ (repr_spec _ ⟨x.val,x.prop,rfl⟩).2.symm
      (hres.symm.trans (repr_spec _ ⟨x.val,x.prop,rfl⟩).2.symm) hdiff
  letI : Finite B := hB.to_subtype
  letI : Finite A := Finite.of_injective f hinj
  refine ⟨Set.toFinite A,?_⟩
  change Nat.card A ≤ q^d*Nat.card B
  have hcard := Nat.card_le_card_of_injective f hinj
  rw [Nat.card_prod,Nat.card_eq_fintype_card (α:=Fin d → ZMod q),Fintype.card_pi] at hcard
  simp only [ZMod.card,Finset.prod_const,Finset.card_univ,Fintype.card_fin] at hcard
  exact hcard

def lattice (d : ℕ) (K : Set (Fin d → ℝ)) : Set (Point d) := {x | realPoint d x∈K}
def scaledLattice (d : ℕ) (a : ℝ) (K : Set (Fin d → ℝ)) : Set (Point d) :=
  {x | ∃ u∈K, realPoint d x=a • u}

theorem all_lattice_bound (q d : ℕ) [NeZero q] (a : ℝ)
    (ha : 0≤a) (hq : 2*a≤(q:ℝ)) (K : Set (Fin d → ℝ)) (hK : Convex ℝ K)
    (h0 : 0∈K) (hsym : ∀ u∈K, -u∈K) (hfin : (lattice d K).Finite) :
    (scaledLattice d a K).Finite ∧ (scaledLattice d a K).ncard≤q^d*(lattice d K).ncard := by
  apply infinite_residue_bound q d _ _ hfin
  intro x hx y hy hr
  obtain ⟨u,hu,hxu⟩ := hx
  obtain ⟨v,hv,hyv⟩ := hy
  exact convex_scaled_difference q d a ha hq K hK h0 hsym x y u v hu hv hxu hyv hr

theorem doubling_lattice_bound (d : ℕ) (K : Set (Fin d → ℝ)) (hK : Convex ℝ K)
    (h0 : 0∈K) (hsym : ∀ u∈K,-u∈K) (hfin : (lattice d K).Finite) :
    (scaledLattice d 2 K).Finite ∧ (scaledLattice d 2 K).ncard≤4^d*(lattice d K).ncard :=
  all_lattice_bound 4 d 2 (by norm_num) (by norm_num) K hK h0 hsym hfin

def differenceSet {d : ℕ} (A : Set (Point d)) : Set (Point d) :=
  {z | ∃ x∈A, ∃ y∈A, z=x-y}

theorem lattice_difference_bound (d : ℕ) (K : Set (Fin d → ℝ)) (hK : Convex ℝ K)
    (h0 : 0∈K) (hsym : ∀ u∈K,-u∈K) (hfin : (lattice d K).Finite) :
    (differenceSet (lattice d K)).Finite ∧
      (differenceSet (lattice d K)).ncard≤4^d*(lattice d K).ncard := by
  have hs := doubling_lattice_bound d K hK h0 hsym hfin
  have hincl : differenceSet (lattice d K) ⊆ scaledLattice d 2 K := by
    rintro z ⟨x,hx,y,hy,rfl⟩
    have hx' : realPoint d x∈K := hx
    have hy' : realPoint d y∈K := hy
    refine ⟨(1/2:ℝ) • realPoint d x + (1/2:ℝ) • (-realPoint d y),
      hK hx' (hsym _ hy') (by norm_num) (by norm_num) (by norm_num),?_⟩
    ext i
    simp [realPoint,Pi.sub_apply]
    ring
  exact ⟨hs.1.subset hincl,(Set.ncard_le_ncard hincl hs.1).trans hs.2⟩

end LatticeResidue
#print axioms LatticeResidue.same_residue_divides
#print axioms LatticeResidue.reconstruct
#print axioms LatticeResidue.fiber_injective
#print axioms LatticeResidue.finite_residue_bound
#print axioms LatticeResidue.convex_scaled_difference
#print axioms LatticeResidue.convex_lattice_bound
#print axioms LatticeResidue.infinite_residue_bound
#print axioms LatticeResidue.all_lattice_bound
#print axioms LatticeResidue.doubling_lattice_bound
#print axioms LatticeResidue.lattice_difference_bound
