import Mathlib.Algebra.FreeAbelianGroup.Finsupp
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.Tactic

noncomputable section
namespace MarkedIntegral
open FreeAbelianGroup

variable (G : Type*) [Group G]
abbrev Ab := Additive (Abelianization G)
def ab (x : G) : Ab G := Additive.ofMul (Abelianization.of x)

@[simp] theorem ab_one : ab G 1=0 := by rfl

@[simp] theorem ab_mul (x y : G) : ab G (x*y)=ab G x+ab G y := by rfl

theorem ab_surjective : Function.Surjective (ab G) := by
  intro x
  exact QuotientGroup.mk_surjective (Additive.toMul x)

def tiedRow (x y : G) : FreeAbelianGroup G := of x+of y-of (x*y)
def tiedLattice : AddSubgroup (FreeAbelianGroup G) :=
  AddSubgroup.closure (Set.range fun p : G×G => tiedRow G p.1 p.2)
abbrev TiedQ := FreeAbelianGroup G ⧸ tiedLattice G
def tiedMark (x : G) : TiedQ G := QuotientAddGroup.mk' (tiedLattice G) (of x)

theorem tiedMark_mul (x y : G) : tiedMark G (x*y)=tiedMark G x+tiedMark G y := by
  have h : tiedRow G x y ∈ tiedLattice G := AddSubgroup.subset_closure ⟨(x,y),rfl⟩
  have h' : tiedRow G x y ∈ (QuotientAddGroup.mk' (tiedLattice G)).ker := by
    rwa [QuotientAddGroup.ker_mk']
  have hz := AddMonoidHom.mem_ker.mp h'
  simp only [tiedRow,map_add,map_sub] at hz
  exact (sub_eq_zero.mp hz).symm

theorem tiedMark_one : tiedMark G 1=0 := by
  have h := tiedMark_mul G 1 1
  rw [one_mul] at h
  exact add_right_cancel (by nth_rw 1 [←zero_add (tiedMark G 1)] at h; exact h.symm)

def tiedHom : G →* Multiplicative (TiedQ G) where
  toFun x := Multiplicative.ofAdd (tiedMark G x)
  map_one' := tiedMark_one G
  map_mul' := tiedMark_mul G

def tiedInverse : Ab G →+ TiedQ G where
  toFun a := Multiplicative.toAdd (Abelianization.lift (tiedHom G) (Additive.toMul a))
  map_zero' := by exact map_one (Abelianization.lift (tiedHom G))
  map_add' x y := by exact map_mul (Abelianization.lift (tiedHom G)) (Additive.toMul x) (Additive.toMul y)

@[simp] theorem tiedInverse_ab (x : G) : tiedInverse G (ab G x)=tiedMark G x := by
  rfl

def tiedForward : TiedQ G →+ Ab G :=
  QuotientAddGroup.lift (tiedLattice G) (FreeAbelianGroup.lift (ab G)) (by
    rw [tiedLattice,AddSubgroup.closure_le]
    rintro z ⟨⟨x,y⟩,rfl⟩
    change tiedRow G x y ∈ (FreeAbelianGroup.lift (ab G)).ker
    rw [AddMonoidHom.mem_ker]
    simp [tiedRow])

@[simp] theorem tiedForward_mark (x : G) : tiedForward G (tiedMark G x)=ab G x := by
  exact FreeAbelianGroup.lift_apply_of (ab G) x

theorem tied_inverse_forward : Function.LeftInverse (tiedInverse G) (tiedForward G) := by
  intro q
  obtain ⟨z,rfl⟩ := QuotientAddGroup.mk'_surjective (tiedLattice G) q
  have h : (tiedInverse G).comp ((tiedForward G).comp (QuotientAddGroup.mk' (tiedLattice G))) =
      QuotientAddGroup.mk' (tiedLattice G) := by
    apply FreeAbelianGroup.lift_ext
    intro x
    change tiedInverse G (tiedForward G (tiedMark G x))=tiedMark G x
    simp
  exact DFunLike.congr_fun h z

theorem tied_forward_inverse : Function.RightInverse (tiedInverse G) (tiedForward G) := by
  intro a
  obtain ⟨x,rfl⟩ := ab_surjective G a
  simp

def tiedEquiv : TiedQ G ≃+ Ab G :=
  AddEquiv.ofBijective (tiedForward G) ⟨(tied_inverse_forward G).injective,
    (tied_forward_inverse G).surjective⟩

theorem tied_equiv_mark (x : G) : tiedEquiv G (tiedMark G x)=ab G x := tiedForward_mark G x
inductive Role (G : Type*) where
  | row : G → Role G
  | col : G → Role G
  | out : G → Role G
  deriving DecidableEq

open Role

def isotopeRow (x y : G) : FreeAbelianGroup (Role G) := of (row x)+of (col y)-of (out (x*y))
def isotopeLattice : AddSubgroup (FreeAbelianGroup (Role G)) :=
  AddSubgroup.closure (Set.range fun p : G×G => isotopeRow G p.1 p.2)
abbrev IsoQ := FreeAbelianGroup (Role G) ⧸ isotopeLattice G
def isoMark (v : Role G) : IsoQ G := QuotientAddGroup.mk' (isotopeLattice G) (of v)

theorem iso_relation (x y : G) :
    isoMark G (out (x*y)) = isoMark G (row x)+isoMark G (col y) := by
  have h : isotopeRow G x y ∈ isotopeLattice G := AddSubgroup.subset_closure ⟨(x,y),rfl⟩
  have h' : isotopeRow G x y ∈ (QuotientAddGroup.mk' (isotopeLattice G)).ker := by
    rwa [QuotientAddGroup.ker_mk']
  have hz := AddMonoidHom.mem_ker.mp h'
  simp only [isotopeRow,map_add,map_sub] at hz
  exact (sub_eq_zero.mp hz).symm

def gaugeRow : IsoQ G := isoMark G (row 1)
def gaugeCol : IsoQ G := isoMark G (col 1)
def isoDifference (x : G) : IsoQ G := isoMark G (out x)-isoMark G (out 1)

theorem row_formula (x : G) : isoMark G (row x)=isoDifference G x+gaugeRow G := by
  have hx := iso_relation G x 1
  have h1 := iso_relation G 1 1
  rw [mul_one] at hx h1
  simp [isoDifference,gaugeRow,hx,h1]

theorem col_formula (x : G) : isoMark G (col x)=isoDifference G x+gaugeCol G := by
  have hx := iso_relation G 1 x
  have h1 := iso_relation G 1 1
  rw [one_mul] at hx h1
  simp [isoDifference,gaugeCol,hx,h1]

theorem out_formula (x : G) : isoMark G (out x)=isoDifference G x+gaugeRow G+gaugeCol G := by
  have h1 := iso_relation G 1 1
  rw [one_mul] at h1
  simp [isoDifference,gaugeRow,gaugeCol,h1]
  abel

theorem isoDifference_mul (x y : G) :
    isoDifference G (x*y)=isoDifference G x+isoDifference G y := by
  have h := iso_relation G x y
  rw [out_formula G (x*y),row_formula G x,col_formula G y] at h
  have h' : isoDifference G (x*y)+gaugeRow G+gaugeCol G =
       (isoDifference G x+isoDifference G y)+gaugeRow G+gaugeCol G := by
    rw [h]
    abel
  exact add_right_cancel (add_right_cancel h')

def isoHom : G →* Multiplicative (IsoQ G) where
  toFun x := Multiplicative.ofAdd (isoDifference G x)
  map_one' := by change isoDifference G 1=0; simp [isoDifference]
  map_mul' := isoDifference_mul G

def abPart : Ab G →+ IsoQ G where
  toFun a := Multiplicative.toAdd (Abelianization.lift (isoHom G) (Additive.toMul a))
  map_zero' := by exact map_one (Abelianization.lift (isoHom G))
  map_add' x y := by exact map_mul (Abelianization.lift (isoHom G)) (Additive.toMul x) (Additive.toMul y)

@[simp] theorem abPart_ab (x : G) : abPart G (ab G x)=isoDifference G x := rfl

abbrev GaugedAb := Ab G × ℤ × ℤ

def roleValue : Role G → GaugedAb G
  | row x => (ab G x,1,0)
  | col x => (ab G x,0,1)
  | out x => (ab G x,1,1)

def isoForward : IsoQ G →+ GaugedAb G :=
  QuotientAddGroup.lift (isotopeLattice G) (FreeAbelianGroup.lift (roleValue G)) (by
    rw [isotopeLattice,AddSubgroup.closure_le]
    rintro z ⟨⟨x,y⟩,rfl⟩
    change isotopeRow G x y ∈ (FreeAbelianGroup.lift (roleValue G)).ker
    rw [AddMonoidHom.mem_ker]
    simp [isotopeRow,roleValue])

@[simp] theorem isoForward_mark (v : Role G) :
    isoForward G (isoMark G v)=roleValue G v := FreeAbelianGroup.lift_apply_of (roleValue G) v

def isoInverse : GaugedAb G →+ IsoQ G :=
  (abPart G).coprod ((zmultiplesHom (IsoQ G) (gaugeRow G)).coprod
    (zmultiplesHom (IsoQ G) (gaugeCol G)))

theorem isoInverse_formula (a : Ab G) (p q : ℤ) :
    isoInverse G (a,p,q)=abPart G a+p • gaugeRow G+q • gaugeCol G := by
  change abPart G a+(p • gaugeRow G+q • gaugeCol G)=_
  abel

theorem isoInverse_mark (v : Role G) :
    isoInverse G (roleValue G v)=isoMark G v := by
  cases v with
  | row x => simp [roleValue,isoInverse_formula,row_formula]
  | col x => simp [roleValue,isoInverse_formula,col_formula]
  | out x => simp [roleValue,isoInverse_formula,out_formula]

theorem iso_inverse_forward : Function.LeftInverse (isoInverse G) (isoForward G) := by
  intro q
  obtain ⟨z,rfl⟩ := QuotientAddGroup.mk'_surjective (isotopeLattice G) q
  have h : (isoInverse G).comp ((isoForward G).comp (QuotientAddGroup.mk' (isotopeLattice G))) =
      QuotientAddGroup.mk' (isotopeLattice G) := by
    apply FreeAbelianGroup.lift_ext
    intro v
    change isoInverse G (isoForward G (isoMark G v))=isoMark G v
    simp [isoInverse_mark]
  exact DFunLike.congr_fun h z

theorem iso_forward_inverse : Function.RightInverse (isoInverse G) (isoForward G) := by
  rintro ⟨a,p,q⟩
  obtain ⟨x,rfl⟩ := ab_surjective G a
  simp [isoInverse_formula,isoDifference,gaugeRow,gaugeCol,roleValue]

def isoEquiv : IsoQ G ≃+ GaugedAb G :=
  AddEquiv.ofBijective (isoForward G) ⟨(iso_inverse_forward G).injective,
    (iso_forward_inverse G).surjective⟩

theorem iso_equiv_mark (v : Role G) : isoEquiv G (isoMark G v)=roleValue G v :=
  isoForward_mark G v

section Coordinate
variable {X I : Type*}

def integerRow (a b c : X) : X →₀ ℤ := Finsupp.single a 1+Finsupp.single b 1-Finsupp.single c 1

theorem free_to_integer_row (a b c : X) :
    FreeAbelianGroup.equivFinsupp X (of a+of b-of c)=integerRow a b c := by
  simp [integerRow,FreeAbelianGroup.equivFinsupp_apply]

def freeRows (s : I → X×X×X) : AddSubgroup (FreeAbelianGroup X) :=
  AddSubgroup.closure (Set.range fun i=>of (s i).1+of (s i).2.1-of (s i).2.2)

def integerRows (s : I → X×X×X) : AddSubgroup (X →₀ ℤ) :=
  AddSubgroup.closure (Set.range fun i=>integerRow (s i).1 (s i).2.1 (s i).2.2)

theorem map_freeRows (s : I → X×X×X) :
    (freeRows s).map (FreeAbelianGroup.equivFinsupp X).toAddMonoidHom=integerRows s := by
  rw [freeRows,AddMonoidHom.map_closure,integerRows]
  congr 1
  ext x
  constructor
  · rintro ⟨z,⟨i,rfl⟩,rfl⟩
    exact ⟨i,(free_to_integer_row _ _ _).symm⟩
  · rintro ⟨i,rfl⟩
    exact ⟨_,⟨i,rfl⟩,free_to_integer_row _ _ _⟩

def coordinateQuotientEquiv (s : I → X×X×X) :
    (FreeAbelianGroup X ⧸ freeRows s) ≃+ ((X →₀ ℤ) ⧸ integerRows s) :=
  QuotientAddGroup.congr _ _ (FreeAbelianGroup.equivFinsupp X) (map_freeRows s)

def tiedIntegerRows : AddSubgroup (G→₀ℤ) :=
  integerRows fun p : G×G => (p.1,p.2,p.1*p.2)

def isoIntegerRows : AddSubgroup (Role G→₀ℤ) :=
  integerRows fun p : G×G => (row p.1,col p.2,out (p.1*p.2))

def tiedIntegerEquiv : ((G→₀ℤ) ⧸ tiedIntegerRows G) ≃+ Ab G :=
  (coordinateQuotientEquiv (fun p : G×G => (p.1,p.2,p.1*p.2))).symm.trans (tiedEquiv G)

def isoIntegerEquiv : ((Role G→₀ℤ) ⧸ isoIntegerRows G) ≃+ GaugedAb G :=
  (coordinateQuotientEquiv (fun p : G×G => (row p.1,col p.2,out (p.1*p.2)))).symm.trans (isoEquiv G)

theorem coordinate_mark (s : I → X×X×X) (x : X) :
    coordinateQuotientEquiv s (QuotientAddGroup.mk' (freeRows s) (of x)) =
      QuotientAddGroup.mk' (integerRows s) (Finsupp.single x 1) := by
  change QuotientAddGroup.mk' (integerRows s) (FreeAbelianGroup.equivFinsupp X (of x))=_
  simp [FreeAbelianGroup.equivFinsupp_apply]

theorem tied_integer_mark (x : G) :
    tiedIntegerEquiv G (QuotientAddGroup.mk' (tiedIntegerRows G) (Finsupp.single x 1))=ab G x := by
  let s : G×G→G×G×G := fun p => (p.1,p.2,p.1*p.2)
  change tiedEquiv G ((coordinateQuotientEquiv s).symm
    (QuotientAddGroup.mk' (integerRows s) (Finsupp.single x 1)))=_
  rw [←coordinate_mark s x,AddEquiv.symm_apply_apply]
  exact tied_equiv_mark G x

theorem iso_integer_mark (v : Role G) :
    isoIntegerEquiv G (QuotientAddGroup.mk' (isoIntegerRows G) (Finsupp.single v 1))=roleValue G v := by
  let s : G×G→Role G×Role G×Role G := fun p => (row p.1,col p.2,out (p.1*p.2))
  change isoEquiv G ((coordinateQuotientEquiv s).symm
    (QuotientAddGroup.mk' (integerRows s) (Finsupp.single v 1)))=_
  rw [←coordinate_mark s v,AddEquiv.symm_apply_apply]
  exact iso_equiv_mark G v
end Coordinate
section Majority
variable [Fintype G]

theorem majority_difference (V : Finset G) (hV : Fintype.card G<2*V.card) (g : G) :
    ∃ x∈V, ∃ y∈V, x=g*y := by
  classical
  let S := V.image (fun y=>g*y)
  have hs : S.card=V.card := Finset.card_image_of_injective _ (fun a b h=>mul_left_cancel h)
  have hcard := Finset.card_union_add_card_inter V S
  have hle := Finset.card_le_univ (V ∪ S)
  have hpos : 0<(V∩S).card := by omega
  obtain ⟨x,hx⟩ := Finset.card_pos.mp hpos
  obtain ⟨hxV,hxS⟩ := Finset.mem_inter.mp hx
  obtain ⟨y,hy,he⟩ := Finset.mem_image.mp hxS
  exact ⟨x,hxV,y,hy,he.symm⟩

theorem tied_majority_generates (V : Finset G) (hV : Fintype.card G<2*V.card) :
    AddSubgroup.closure (ab G '' (V : Set G)) = ⊤ := by
  apply top_unique
  intro a _
  obtain ⟨g,rfl⟩ := ab_surjective G a
  obtain ⟨x,hx,y,hy,he⟩ := majority_difference G V hV g
  have hx' : ab G x ∈ AddSubgroup.closure (ab G '' (V:Set G)) :=
    AddSubgroup.subset_closure ⟨x,hx,rfl⟩
  have hy' : ab G y ∈ AddSubgroup.closure (ab G '' (V:Set G)) :=
    AddSubgroup.subset_closure ⟨y,hy,rfl⟩
  have hz := AddSubgroup.sub_mem _ hx' hy'
  rw [he,ab_mul,add_sub_cancel_right] at hz
  exact hz

def visibleRoleValues (R C O : Finset G) : Set (GaugedAb G) :=
  {z | (∃ x∈R, z=roleValue G (row x)) ∨
       (∃ x∈C, z=roleValue G (col x)) ∨
       (∃ x∈O, z=roleValue G (out x))}

theorem isotope_majority_generates (R C O : Finset G)
    (hR : Fintype.card G<2*R.card) (hC : C.Nonempty) :
    AddSubgroup.closure (visibleRoleValues G R C O)=⊤ := by
  classical
  let H := AddSubgroup.closure (visibleRoleValues G R C O)
  have hrow (x : G) (hx : x∈R) : roleValue G (row x)∈H :=
    AddSubgroup.subset_closure (Or.inl ⟨x,hx,rfl⟩)
  have hcol (x : G) (hx : x∈C) : roleValue G (col x)∈H :=
    AddSubgroup.subset_closure (Or.inr (Or.inl ⟨x,hx,rfl⟩))
  have hAb (a : Ab G) : (a,0,0)∈H := by
    obtain ⟨g,rfl⟩ := ab_surjective G a
    obtain ⟨x,hx,y,hy,he⟩ := majority_difference G R hR g
    have hh := H.sub_mem (hrow x hx) (hrow y hy)
    rw [he] at hh
    simpa [roleValue] using hh
  obtain ⟨r,hr⟩ := Finset.card_pos.mp (by omega : 0<R.card)
  obtain ⟨c,hc⟩ := hC
  have hp : ((0,1,0):GaugedAb G)∈H := by
    have hh := H.sub_mem (hrow r hr) (hAb (ab G r))
    simpa [roleValue] using hh
  have hq : ((0,0,1):GaugedAb G)∈H := by
    have hh := H.sub_mem (hcol c hc) (hAb (ab G c))
    simpa [roleValue] using hh
  apply top_unique
  rintro ⟨a,p,q⟩ _
  have hh := H.add_mem (H.add_mem (hAb a) (H.zsmul_mem hp p)) (H.zsmul_mem hq q)
  simpa using hh
end Majority
section VisibleCertificate
variable [Fintype G]
variable (V : Finset G)

def visibleHom : FreeAbelianGroup (↥V) →+ Ab G :=
  FreeAbelianGroup.lift fun v=>ab G v.1

theorem visibleHom_surjective (hV : Fintype.card G<2*V.card) :
    Function.Surjective (visibleHom G V) := by
  apply AddMonoidHom.range_eq_top.mp
  have h : AddSubgroup.closure (ab G '' (V:Set G)) ≤ (visibleHom G V).range := by
    rw [AddSubgroup.closure_le]
    rintro a ⟨x,hx,rfl⟩
    exact ⟨of ⟨x,hx⟩,FreeAbelianGroup.lift_apply_of _ _⟩
  rw [tied_majority_generates G V hV] at h
  exact top_unique h

variable {I : Type*}
variable (s : I → (↥V)×(↥V)×(↥V))
variable (hs : ∀ i, ((s i).1:G)*((s i).2.1:G)=(s i).2.2)

include hs in
omit [Fintype G] in
theorem observed_rows_in_kernel : freeRows s≤(visibleHom G V).ker := by
  rw [freeRows,AddSubgroup.closure_le]
  rintro a ⟨i,rfl⟩
  change (of (s i).1+of (s i).2.1-of (s i).2.2) ∈ (visibleHom G V).ker
  rw [AddMonoidHom.mem_ker]
  simp [visibleHom,←ab_mul,hs i]

def visibleQuotientMap : (FreeAbelianGroup (↥V) ⧸ freeRows s) →+ Ab G :=
  QuotientAddGroup.lift _ (visibleHom G V) (observed_rows_in_kernel G V s hs)

omit [Fintype G] in
theorem visibleQuotientMap_mark (v : ↥V) :
    visibleQuotientMap G V s hs (QuotientAddGroup.mk' (freeRows s) (of v))=ab G v :=
  FreeAbelianGroup.lift_apply_of _ _

theorem visibleQuotientMap_surj (hV : Fintype.card G<2*V.card) :
    Function.Surjective (visibleQuotientMap G V s hs) :=
  QuotientAddGroup.lift_surjective_of_surjective _ _ (visibleHom_surjective G V hV) _

include hs in
theorem visible_finite_card_certificate
    [Fintype (Ab G)] [Fintype (FreeAbelianGroup (↥V) ⧸ freeRows s)]
    (hV : Fintype.card G<2*V.card)
    (hc : Fintype.card (FreeAbelianGroup (↥V) ⧸ freeRows s)=Fintype.card (Ab G)) :
    freeRows s=(visibleHom G V).ker := by
  have hbij : Function.Bijective (visibleQuotientMap G V s hs) :=
    (Fintype.bijective_iff_surjective_and_card _).mpr ⟨visibleQuotientMap_surj G V s hs hV,hc⟩
  apply le_antisymm (observed_rows_in_kernel G V s hs)
  intro a ha
  apply (QuotientAddGroup.eq_zero_iff a).mp
  apply hbij.injective
  change visibleHom G V a = visibleQuotientMap G V s hs 0
  rw [map_zero]
  exact AddMonoidHom.mem_ker.mp ha

omit [Fintype G] in
theorem tied_full_kernel : tiedLattice G=(FreeAbelianGroup.lift (ab G)).ker := by
  ext a
  rw [AddMonoidHom.mem_ker,←QuotientAddGroup.eq_zero_iff]
  constructor
  · intro h
    have hh := congrArg (tiedForward G) h
    simpa using hh
  · intro h
    apply (tied_inverse_forward G).injective
    change FreeAbelianGroup.lift (ab G) a=tiedForward G 0
    rw [map_zero,h]

omit [Fintype G] in
theorem visible_kernel_intersection :
    (visibleHom G V).ker = (tiedLattice G).comap (FreeAbelianGroup.map (fun v : ↥V => v.1)) := by
  rw [tied_full_kernel]
  have hh : (FreeAbelianGroup.lift (ab G)).comp (FreeAbelianGroup.map (fun v : ↥V=>v.1)) =
      visibleHom G V := by
    apply FreeAbelianGroup.lift_ext
    simp [visibleHom]
  ext a
  change visibleHom G V a=0 ↔ FreeAbelianGroup.lift (ab G)
    (FreeAbelianGroup.map (fun v : ↥V=>v.1) a)=0
  rw [←hh,AddMonoidHom.comp_apply]

include hs in
theorem certified_marked_lattice
    [Fintype (Ab G)] [Fintype (FreeAbelianGroup (↥V) ⧸ freeRows s)]
    (hV : Fintype.card G<2*V.card)
    (hc : Fintype.card (FreeAbelianGroup (↥V) ⧸ freeRows s)=Fintype.card (Ab G)) :
    freeRows s=(tiedLattice G).comap (FreeAbelianGroup.map (fun v : ↥V => v.1)) := by
  rw [←visible_kernel_intersection G V,visible_finite_card_certificate G V s hs hV hc]
end VisibleCertificate
section Unseen
variable [Fintype G]
variable {I : Type*}

def coordinateFunctional {X : Type*} [DecidableEq X] (x : X) : FreeAbelianGroup X →+ ℤ :=
  FreeAbelianGroup.lift (fun y=>if y=x then 1 else 0)

theorem unseen_annihilation {X : Type*} [DecidableEq X] (s : I→X×X×X) (x : X)
    (hx : ∀ i, (s i).1≠x ∧ (s i).2.1≠x ∧ (s i).2.2≠x) :
    freeRows s≤(coordinateFunctional x).ker := by
  rw [freeRows,AddSubgroup.closure_le]
  rintro a ⟨i,rfl⟩
  change _ ∈ (coordinateFunctional x).ker
  rw [AddMonoidHom.mem_ker]
  simp [coordinateFunctional,(hx i).1,(hx i).2.1,(hx i).2.2]

theorem full_multiple (x : G) : Fintype.card G • of x∈tiedLattice G := by
  rw [tied_full_kernel,AddMonoidHom.mem_ker,map_nsmul,FreeAbelianGroup.lift_apply_of]
  change (Abelianization.of x)^Fintype.card G=1
  rw [←map_pow,pow_card_eq_one,map_one]

theorem unseen_tied_strict (s : I→G×G×G) (x : G)
    (hx : ∀ i, (s i).1≠x ∧ (s i).2.1≠x ∧ (s i).2.2≠x)
    (hs : ∀ i, (s i).1*(s i).2.1=(s i).2.2) :
    freeRows s < tiedLattice G := by
  classical
  have hle : freeRows s≤tiedLattice G := by
    rw [freeRows,AddSubgroup.closure_le]
    rintro a ⟨i,rfl⟩
    exact AddSubgroup.subset_closure ⟨((s i).1,(s i).2.1),by simp [tiedRow,hs i]⟩
  refine lt_of_le_of_ne hle ?_
  intro h
  have hf := unseen_annihilation s x hx
  rw [h] at hf
  have hh := AddMonoidHom.mem_ker.mp (hf (full_multiple G x))
  rw [map_nsmul] at hh
  simp [coordinateFunctional] at hh
end Unseen
section UnseenRole
variable {I : Type*}

theorem unseen_role_strict (s : I→Role G×Role G×Role G) (v : Role G)
    (hv : ∀ i, (s i).1≠v ∧ (s i).2.1≠v ∧ (s i).2.2≠v)
    (hs : ∀ i, ∃ x y : G, s i=(row x,col y,out (x*y))) :
    freeRows s < isotopeLattice G := by
  classical
  have hle : freeRows s ≤ isotopeLattice G := by
    rw [freeRows,AddSubgroup.closure_le]
    rintro a ⟨i,rfl⟩
    obtain ⟨x,y,hxy⟩ := hs i
    exact AddSubgroup.subset_closure ⟨(x,y),by simp [isotopeRow,hxy]⟩
  refine lt_of_le_of_ne hle ?_
  intro h
  have hf := unseen_annihilation s v hv
  rw [h] at hf
  have hr (x y : G) : coordinateFunctional v (isotopeRow G x y)=0 :=
    AddMonoidHom.mem_ker.mp (hf (AddSubgroup.subset_closure ⟨(x,y),rfl⟩))
  cases v with
  | row x => have hh := hr x 1; simp [coordinateFunctional,isotopeRow] at hh
  | col y => have hh := hr 1 y; simp [coordinateFunctional,isotopeRow] at hh
  | out z => have hh := hr z 1; simp [coordinateFunctional,isotopeRow] at hh
end UnseenRole
section Split
variable {X Y I : Type*}

def leftRows (s : I→X×X×X) : I→(X⊕Y)×(X⊕Y)×(X⊕Y) :=
  fun i => (Sum.inl (s i).1, Sum.inl (s i).2.1, Sum.inl (s i).2.2)

def sumCoords : ((X⊕Y)→₀ℤ) ≃+ (X→₀ℤ) × (Y→₀ℤ) :=
  Finsupp.sumFinsuppAddEquivProdFinsupp

theorem sumCoords_single_left (x : X) :
    (sumCoords : ((X⊕Y)→₀ℤ) ≃+ _ ) (Finsupp.single (Sum.inl x) 1) =
      (Finsupp.single x 1,0) := by
  classical
  ext <;> simp [sumCoords,Finsupp.single_apply]

def splitQuotientMap (s : I→X×X×X) :
    ((X⊕Y)→₀ℤ) →+ ((X→₀ℤ) ⧸ integerRows s) × (Y→₀ℤ) :=
  ((QuotientAddGroup.mk' (integerRows s)).prodMap (AddMonoidHom.id _)).comp sumCoords.toAddMonoidHom

theorem splitQuotientMap_surj (s : I→X×X×X) :
    Function.Surjective (splitQuotientMap (Y:=Y) s) := by
  rintro ⟨a,b⟩
  obtain ⟨c,rfl⟩ := QuotientAddGroup.mk'_surjective (integerRows s) a
  exact ⟨sumCoords.symm (c,b),by simp [splitQuotientMap]⟩

theorem split_kernel (s : I→X×X×X) :
    integerRows (leftRows (Y:=Y) s)=(splitQuotientMap (Y:=Y) s).ker := by
  let E : ((X⊕Y)→₀ℤ) ≃+ (X→₀ℤ) × (Y→₀ℤ) := sumCoords
  let emb : (X→₀ℤ) →+ (X→₀ℤ) × (Y→₀ℤ) :=
    (AddMonoidHom.id _).prod 0
  have hmap : (integerRows (leftRows (Y:=Y) s)).map E.toAddMonoidHom =
      (integerRows s).map emb := by
    rw [integerRows,integerRows,AddMonoidHom.map_closure,AddMonoidHom.map_closure]
    congr 1
    ext z
    constructor
    · rintro ⟨_,⟨i,rfl⟩,rfl⟩
      refine ⟨_,⟨i,rfl⟩,?_⟩
      change emb (integerRow (s i).1 (s i).2.1 (s i).2.2)=E
        (integerRow (leftRows (Y:=Y) s i).1 (leftRows (Y:=Y) s i).2.1 (leftRows (Y:=Y) s i).2.2)
      simp [integerRow,leftRows,E,sumCoords_single_left,emb,Prod.mk_add_mk,Prod.mk_sub_mk]
    · rintro ⟨_,⟨i,rfl⟩,rfl⟩
      refine ⟨_,⟨i,rfl⟩,?_⟩
      change E (integerRow (leftRows (Y:=Y) s i).1 (leftRows (Y:=Y) s i).2.1 (leftRows (Y:=Y) s i).2.2)=
        emb (integerRow (s i).1 (s i).2.1 (s i).2.2)
      simp [integerRow,leftRows,E,sumCoords_single_left,emb,Prod.mk_add_mk,Prod.mk_sub_mk]
  ext z
  have heq : z ∈ integerRows (leftRows (Y:=Y) s) ↔
      E z ∈ (integerRows (leftRows (Y:=Y) s)).map E.toAddMonoidHom := by
    constructor
    · intro h; exact ⟨z,h,rfl⟩
    · rintro ⟨a,ha,he⟩; exact E.injective he ▸ ha
  rw [heq,hmap,AddMonoidHom.mem_ker]
  constructor
  · rintro ⟨a,ha,he⟩
    change ((QuotientAddGroup.mk' (integerRows s)).prodMap (AddMonoidHom.id _)) (E z)=0
    rw [←he]
    change (QuotientAddGroup.mk' (integerRows s) a, (0:Y→₀ℤ))=0
    simp [(QuotientAddGroup.eq_zero_iff a).mpr ha]
  · intro h
    change ((QuotientAddGroup.mk' (integerRows s)).prodMap (AddMonoidHom.id _)) (E z)=0 at h
    have h1 : QuotientAddGroup.mk' (integerRows s) (E z).1=0 := congrArg Prod.fst h
    have h2 : (E z).2=0 := congrArg Prod.snd h
    exact ⟨(E z).1,(QuotientAddGroup.eq_zero_iff _).mp h1,by ext <;> simp [emb,h2]⟩

def exact_unseen_split (s : I→X×X×X) :
    (((X⊕Y)→₀ℤ) ⧸ integerRows (leftRows (Y:=Y) s)) ≃+
      ((X→₀ℤ) ⧸ integerRows s) × (Y→₀ℤ) :=
  QuotientAddGroup.liftEquiv _ (splitQuotientMap_surj s) (split_kernel s)
theorem unseen_split_mark_visible (s : I→X×X×X) (x : X) :
    exact_unseen_split (Y:=Y) s (QuotientAddGroup.mk' (integerRows (leftRows (Y:=Y) s))
      (Finsupp.single (Sum.inl x) 1)) =
    (QuotientAddGroup.mk' (integerRows s) (Finsupp.single x 1),0) := by
  change splitQuotientMap (Y:=Y) s (Finsupp.single (Sum.inl x) 1)=_
  simp [splitQuotientMap,sumCoords_single_left]

theorem sumCoords_single_right (y : Y) :
    (sumCoords : ((X⊕Y)→₀ℤ) ≃+ _ ) (Finsupp.single (Sum.inr y) 1) =
      (0,Finsupp.single y 1) := by
  classical
  ext <;> simp [sumCoords,Finsupp.single_apply]

theorem unseen_split_mark_unseen (s : I→X×X×X) (y : Y) :
    exact_unseen_split (Y:=Y) s (QuotientAddGroup.mk' (integerRows (leftRows (Y:=Y) s))
      (Finsupp.single (Sum.inr y) 1)) =
    (0,Finsupp.single y 1) := by
  change splitQuotientMap (Y:=Y) s (Finsupp.single (Sum.inr y) 1)=_
  simp [splitQuotientMap,sumCoords_single_right]
end Split
end MarkedIntegral

#print axioms MarkedIntegral.ab_one
#print axioms MarkedIntegral.ab_mul
#print axioms MarkedIntegral.ab_surjective
#print axioms MarkedIntegral.tiedMark_mul
#print axioms MarkedIntegral.tiedMark_one
#print axioms MarkedIntegral.tiedInverse_ab
#print axioms MarkedIntegral.tiedForward_mark
#print axioms MarkedIntegral.tied_inverse_forward
#print axioms MarkedIntegral.tied_forward_inverse
#print axioms MarkedIntegral.tied_equiv_mark
#print axioms MarkedIntegral.iso_relation
#print axioms MarkedIntegral.row_formula
#print axioms MarkedIntegral.col_formula
#print axioms MarkedIntegral.out_formula
#print axioms MarkedIntegral.isoDifference_mul
#print axioms MarkedIntegral.abPart_ab
#print axioms MarkedIntegral.isoForward_mark
#print axioms MarkedIntegral.isoInverse_formula
#print axioms MarkedIntegral.isoInverse_mark
#print axioms MarkedIntegral.iso_inverse_forward
#print axioms MarkedIntegral.iso_forward_inverse
#print axioms MarkedIntegral.iso_equiv_mark
#print axioms MarkedIntegral.free_to_integer_row
#print axioms MarkedIntegral.map_freeRows
#print axioms MarkedIntegral.coordinate_mark
#print axioms MarkedIntegral.tied_integer_mark
#print axioms MarkedIntegral.iso_integer_mark
#print axioms MarkedIntegral.majority_difference
#print axioms MarkedIntegral.tied_majority_generates
#print axioms MarkedIntegral.isotope_majority_generates
#print axioms MarkedIntegral.visibleHom_surjective
#print axioms MarkedIntegral.observed_rows_in_kernel
#print axioms MarkedIntegral.visibleQuotientMap_mark
#print axioms MarkedIntegral.visibleQuotientMap_surj
#print axioms MarkedIntegral.visible_finite_card_certificate
#print axioms MarkedIntegral.tied_full_kernel
#print axioms MarkedIntegral.visible_kernel_intersection
#print axioms MarkedIntegral.certified_marked_lattice
#print axioms MarkedIntegral.unseen_annihilation
#print axioms MarkedIntegral.full_multiple
#print axioms MarkedIntegral.unseen_tied_strict
#print axioms MarkedIntegral.unseen_role_strict
#print axioms MarkedIntegral.sumCoords_single_left
#print axioms MarkedIntegral.splitQuotientMap_surj
#print axioms MarkedIntegral.split_kernel
#print axioms MarkedIntegral.unseen_split_mark_visible
#print axioms MarkedIntegral.sumCoords_single_right
#print axioms MarkedIntegral.unseen_split_mark_unseen
#print axioms MarkedIntegral.tiedEquiv
#print axioms MarkedIntegral.isoEquiv
#print axioms MarkedIntegral.coordinateQuotientEquiv
#print axioms MarkedIntegral.tiedIntegerEquiv
#print axioms MarkedIntegral.isoIntegerEquiv
#print axioms MarkedIntegral.exact_unseen_split
