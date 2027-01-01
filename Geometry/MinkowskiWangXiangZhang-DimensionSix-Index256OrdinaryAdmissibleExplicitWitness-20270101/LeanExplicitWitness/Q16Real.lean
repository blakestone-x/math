import Q16Scaled
import Mathlib.Data.Real.Basic
namespace MinkowskiQ16
noncomputable section
open Finset
def div16 : IVec→+RVec where
  toFun x:=fun k=>(x k:ℝ)/16
  map_zero':=by ext k; simp
  map_add':=by intro x y; ext k; simp [add_div]
theorem div16_injective : Function.Injective div16 := by
  intro x y h
  funext k
  have H:=congrFun h k
  change (x k:ℝ)/16=(y k:ℝ)/16 at H
  have H':(x k:ℝ)=(y k:ℝ):=by linarith
  exact_mod_cast H'
def lattice : AddSubgroup RVec:=scaled.map div16
def realHom : scaled →+ lattice where
  toFun x := ⟨div16 x.val,⟨x.val,x.property,rfl⟩⟩
  map_zero' := by apply Subtype.ext; simp
  map_add' := by intro x y; apply Subtype.ext;exact div16.map_add x.val y.val
noncomputable def realEquiv : scaled ≃+ lattice :=
  AddEquiv.ofBijective realHom
    ⟨fun x y h=>Subtype.ext (div16_injective (congrArg Subtype.val h)),fun x=>by
      obtain ⟨y,hy,h⟩:=x.property
      exact ⟨⟨y,hy⟩,Subtype.ext h⟩⟩
theorem lattice_iff (x:RVec) : x∈lattice ↔
    ∃ i j:ℤ,∃ z:IVec,∀ k,x k=(z k:ℝ)+(i:ℝ)*(a k:ℝ)/16+(j:ℝ)*(b k:ℝ)/16 := by
  constructor
  · rintro ⟨y,⟨i,j,z,hy⟩,rfl⟩
    refine ⟨i,j,z,?_⟩
    intro k
    change (y k:ℝ)/16=_
    rw [hy k]
    push_cast
    ring
  · rintro ⟨i,j,z,h⟩
    let y:IVec:=fun k=>i*a k+j*b k+16*z k
    refine ⟨y,⟨i,j,z,fun k=>rfl⟩,?_⟩
    funext k
    change (y k:ℝ)/16=x k
    rw [h k]
    dsimp [y]
    push_cast
    ring
def integerGrid : AddSubgroup lattice where
  carrier:={x|∀ k,∃ n:ℤ,x.val k=(n:ℝ)}
  zero_mem':=fun _=>⟨0,by simp⟩
  add_mem':=by
    intro x y hx hy k
    obtain ⟨m,hm⟩:=hx k
    obtain ⟨n,hn⟩:=hy k
    exact ⟨m+n,by change x.val k+y.val k=_;rw [hm,hn,Int.cast_add]⟩
  neg_mem':=by
    intro x hx k
    obtain ⟨m,hm⟩:=hx k
    exact ⟨-m,by change -x.val k=_;rw [hm,Int.cast_neg]⟩
theorem realEquiv_grid (x:scaled) :
    realEquiv x∈integerGrid ↔ x∈grid16 := by
  constructor
  · intro h k
    obtain ⟨n,hn⟩:=h k
    change (x.val k:ℝ)/16=(n:ℝ) at hn
    have H:(x.val k:ℝ)=16*(n:ℝ):=by linarith
    exact ⟨n,by exact_mod_cast H⟩
  · intro h k
    obtain ⟨n,hn⟩:=h k
    refine ⟨n,?_⟩
    change (x.val k:ℝ)/16=(n:ℝ)
    rw [hn]
    push_cast
    ring
def realResidueHom : lattice→+Pair :=
  residueHom.comp realEquiv.symm.toAddMonoidHom
theorem realResidueHom_surj : Function.Surjective realResidueHom :=
  residueHom_surj.comp realEquiv.symm.surjective
theorem realResidueHom_ker : realResidueHom.ker=integerGrid := by
  ext x
  obtain ⟨y,rfl⟩:=realEquiv.surjective x
  change residueHom (realEquiv.symm (realEquiv y))=0 ↔ _
  rw [AddEquiv.symm_apply_apply,←AddMonoidHom.mem_ker,residueHom_ker,realEquiv_grid]
noncomputable def actualQuotientEquiv : (lattice ⧸ integerGrid)≃+Pair := by
  rw [←realResidueHom_ker]
  exact QuotientAddGroup.quotientKerEquivOfSurjective realResidueHom realResidueHom_surj
theorem actual_index256 : Nat.card (lattice ⧸ integerGrid)=256 := by
  rw [Nat.card_congr actualQuotientEquiv.toEquiv,Nat.card_eq_fintype_card,Fintype.card_prod,ZMod.card]
def oneNorm (x:RVec):ℝ:=∑ k,|x k|
theorem norm_div16 (x:IVec) :
    oneNorm (div16 x)=(intNorm x:ℝ)/16 := by
  unfold oneNorm intNorm
  push_cast
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro k _
  change |(x k:ℝ)/16|=_
  rw [abs_div,abs_of_nonneg (by norm_num : 0≤(16:ℝ)),Nat.cast_natAbs,Int.cast_abs]
theorem ordinary_admissible {x:RVec} (hx:x∈lattice) (hn:oneNorm x<1) : x=0 := by
  obtain ⟨y,hy,rfl⟩:=hx
  by_contra h
  have hyne:(⟨y,hy⟩:scaled)≠0:=by
    intro H
    have H':y=0:=congrArg Subtype.val H
    rw [H',map_zero] at h
    contradiction
  have hL:=intNorm_lower hyne
  rw [norm_div16] at hn
  have hL':(16:ℝ)≤(intNorm y:ℝ):=by exact_mod_cast hL
  linarith
theorem contains_integer_grid (z:IVec): (fun k=>(z k:ℝ))∈lattice := by
  rw [lattice_iff]
  exact ⟨0,0,z,by simp⟩
theorem nonvertex_boundary :
    ∃ x∈lattice,oneNorm x=1∧x 0 ≠ 0∧x 0 ≠ 1∧x 0 ≠ -1 := by
  have ha:a∈scaled:=⟨1,0,0,by simp⟩
  refine ⟨div16 a,⟨a,ha,rfl⟩,?_,?_,?_,?_⟩
  · rw [norm_div16]
    have H:intNorm a=16:=by decide
    norm_num [H]
  · change (a 0:ℝ)/16≠0
    norm_num [a]
  · change (a 0:ℝ)/16≠1
    norm_num [a]
  · change (a 0:ℝ)/16≠-1
    norm_num [a]
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem residue_nongenerator (p:Pair) :
    (∀ n:ZMod 16,(n*p.1,n*p.2)≠(1,0))∨(∀ n:ZMod 16,(n*p.1,n*p.2)≠(0,1)) := by decide +revert
theorem residue_not_cyclic_finite (p:Pair) : ∃ q:Pair,∀ n:ZMod 16,(n*p.1,n*p.2)≠q := by
  rcases residue_nongenerator p with h|h
  · exact ⟨(1,0),h⟩
  · exact ⟨(0,1),h⟩
theorem residue_not_cyclic : ¬∃ p:Pair,∀ q:Pair,∃ n:ℤ,n • p=q := by
  rintro ⟨p,h⟩
  obtain ⟨q,hq⟩:=residue_not_cyclic_finite p
  obtain ⟨n,hn⟩:=h q
  apply hq (n:ZMod 16)
  apply Prod.ext
  · have H:=congrArg Prod.fst hn
    change n • p.1=q.1 at H
    simpa [zsmul_eq_mul] using H
  · have H:=congrArg Prod.snd hn
    change n • p.2=q.2 at H
    simpa [zsmul_eq_mul] using H
theorem lattice_quotient_not_cyclic :
    ¬∃ p:lattice ⧸ integerGrid,∀ q:lattice ⧸ integerGrid,∃ n:ℤ,n • p=q := by
  rintro ⟨p,h⟩
  apply residue_not_cyclic
  refine ⟨actualQuotientEquiv p,?_⟩
  intro q
  obtain ⟨n,hn⟩:=h (actualQuotientEquiv.symm q)
  exact ⟨n,by rw [←map_zsmul,hn,AddEquiv.apply_symm_apply]⟩
theorem real_coset_minimum (p:Pair) :
    (∃ x:lattice,realResidueHom x=p∧oneNorm x.val=(weight p.1 p.2:ℝ)/16)∧
    ∀ x:lattice,realResidueHom x=p→(weight p.1 p.2:ℝ)/16≤oneNorm x.val := by
  obtain ⟨⟨y,hy,hn⟩,hmin⟩:=exact_coset_minimum p
  constructor
  · refine ⟨realEquiv y,?_,?_⟩
    · change residueHom (realEquiv.symm (realEquiv y))=p
      rwa [AddEquiv.symm_apply_apply]
    · change oneNorm (div16 y.val)=_
      rw [norm_div16,hn]
  · intro x hx
    obtain ⟨y,rfl⟩:=realEquiv.surjective x
    change residueHom (realEquiv.symm (realEquiv y))=p at hx
    rw [AddEquiv.symm_apply_apply] at hx
    change _≤oneNorm (div16 y.val)
    rw [norm_div16]
    exact div_le_div_of_nonneg_right (by exact_mod_cast hmin y hx) (by norm_num)
theorem no_single_extra_generator (x:lattice) :
    ¬(∀ y:lattice,∃ z∈integerGrid,∃ n:ℤ,y=z+n • x) := by
  intro h
  apply residue_not_cyclic
  refine ⟨realResidueHom x,?_⟩
  intro q
  obtain ⟨y,hy⟩:=realResidueHom_surj q
  obtain ⟨z,hz,n,he⟩:=h y
  have hz0:realResidueHom z=0:=by
    rw [←AddMonoidHom.mem_ker,realResidueHom_ker]
    exact hz
  rw [he,map_add,hz0,zero_add,map_zsmul] at hy
  exact ⟨n,hy⟩
theorem ordinary_index_exceeds_caseI :
    Nat.card (lattice ⧸ integerGrid)>210 ∧
    (∀ z:IVec,(fun k=>(z k:ℝ))∈lattice) ∧
    (∀ x∈lattice,oneNorm x<1→x=0) := by
  exact ⟨by rw [actual_index256];decide,contains_integer_grid,fun _ hx hn=>ordinary_admissible hx hn⟩
end
end MinkowskiQ16

#print axioms MinkowskiQ16.div16
#print axioms MinkowskiQ16.div16_injective
#print axioms MinkowskiQ16.lattice
#print axioms MinkowskiQ16.realHom
#print axioms MinkowskiQ16.realEquiv
#print axioms MinkowskiQ16.lattice_iff
#print axioms MinkowskiQ16.integerGrid
#print axioms MinkowskiQ16.realEquiv_grid
#print axioms MinkowskiQ16.realResidueHom
#print axioms MinkowskiQ16.realResidueHom_surj
#print axioms MinkowskiQ16.realResidueHom_ker
#print axioms MinkowskiQ16.actualQuotientEquiv
#print axioms MinkowskiQ16.actual_index256
#print axioms MinkowskiQ16.oneNorm
#print axioms MinkowskiQ16.norm_div16
#print axioms MinkowskiQ16.ordinary_admissible
#print axioms MinkowskiQ16.contains_integer_grid
#print axioms MinkowskiQ16.nonvertex_boundary
#print axioms MinkowskiQ16.residue_nongenerator
#print axioms MinkowskiQ16.residue_not_cyclic_finite
#print axioms MinkowskiQ16.residue_not_cyclic
#print axioms MinkowskiQ16.lattice_quotient_not_cyclic
#print axioms MinkowskiQ16.real_coset_minimum
#print axioms MinkowskiQ16.no_single_extra_generator
#print axioms MinkowskiQ16.ordinary_index_exceeds_caseI
