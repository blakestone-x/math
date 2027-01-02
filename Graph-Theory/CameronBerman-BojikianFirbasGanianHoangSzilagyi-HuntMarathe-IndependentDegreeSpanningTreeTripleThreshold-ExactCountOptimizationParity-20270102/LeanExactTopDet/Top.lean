import Gaussian
import Matching
namespace DegreeParity
noncomputable section
open scoped BigOperators
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
local instance extCommRingTop : CommRing (E (V I)) where
  __ := (inferInstance : Ring (E (V I)))
  mul_comm := fun x y => (all_commute x y).eq
def extBasis : Module.Basis (Finset I) (ZMod 2) (E (V I)) :=
  (Pi.basisFun (ZMod 2) I).ExteriorAlgebra
theorem basis_monomial (S : Finset I) : extBasis S=∏ i ∈ S,wedge (unitVec i) := by
  unfold extBasis
  rw [ExteriorAlgebra.basis_apply_ofCard _ (rfl : S.card=S.card)]
  unfold ExteriorAlgebra.ιMulti_family
  rw [Set.powersetCard.ofFinEmbEquiv_symm_apply,ExteriorAlgebra.ιMulti_apply,List.prod_ofFn]
  simp only [Function.comp_apply,Pi.basisFun_apply]
  change (∏ i : Fin S.card, wedge (unitVec ((S.orderIsoOfFin rfl) i : I)))=_
  calc
    _ = ∏ i : S, wedge (unitVec (i:I)) := Equiv.prod_comp (S.orderIsoOfFin rfl).toEquiv (fun i:S=>wedge (unitVec (i:I)))
    _ = _ := by
      rw [Finset.univ_eq_attach]
      exact Finset.prod_attach S (fun i=>wedge (unitVec i))

def ends (p : I×I) : Finset I := {p.1,p.2}
def covered (S : Finset (I×I)) : Finset I := S.biUnion ends
def disjointEdges (S : Finset (I×I)) : Prop :=
  ∀ p ∈ S,∀ q ∈ S,p≠q → Disjoint (ends p) (ends q)

theorem basis_monomial_mul (S T : Finset I) :
    extBasis S*extBasis T =
      if Disjoint S T then extBasis (S∪T) else 0 := by
  classical
  split_ifs with h
  · rw [basis_monomial,basis_monomial,basis_monomial,Finset.prod_union h]
  · rw [Finset.not_disjoint_iff] at h
    obtain ⟨i,hi,hj⟩ := h
    rw [basis_monomial,basis_monomial,←Finset.mul_prod_erase _ _ hi,←Finset.mul_prod_erase _ _ hj]
    calc
      _ = (wedge (unitVec i)*wedge (unitVec i))*
        (∏ j ∈ S.erase i,wedge (unitVec j))*(∏ j ∈ T.erase i,wedge (unitVec j)) := by ring
      _ = 0 := by simp

theorem pair_basis (p : I×I) (hp : p.1<p.2) : pairWedge p=extBasis (ends p) := by
  rw [basis_monomial]
  unfold ends pairWedge
  rw [Finset.prod_insert]
  · simp
  · simpa using ne_of_lt hp

omit [Fintype I] [LinearOrder I] in
theorem covered_insert (S : Finset (I×I)) (p : I×I) :
    covered (insert p S)=ends p∪covered S := by simp [covered]

omit [Fintype I] [LinearOrder I] in
theorem disjointEdges_insert (S : Finset (I×I)) (p : I×I) (hp : p∉S) :
    disjointEdges (insert p S) ↔ Disjoint (ends p) (covered S) ∧ disjointEdges S := by
  classical
  unfold disjointEdges
  constructor
  · intro h
    constructor
    · apply Finset.disjoint_left.mpr
      intro i hi hj
      obtain ⟨q,hq,hjq⟩ := Finset.mem_biUnion.mp hj
      exact Finset.disjoint_left.mp (h p (Finset.mem_insert_self _ _) q
        (Finset.mem_insert_of_mem hq) (fun he=>hp (he ▸ hq))) hi hjq
    · exact fun a ha b hb hn=>h a (Finset.mem_insert_of_mem ha) b (Finset.mem_insert_of_mem hb) hn
  · rintro ⟨hd,h⟩ a ha b hb hn
    rcases Finset.mem_insert.mp ha with rfl|haS
    · rcases Finset.mem_insert.mp hb with rfl|hb
      · exact (hn rfl).elim
      · apply Finset.disjoint_left.mpr
        intro i hi hj
        exact Finset.disjoint_left.mp hd hi (Finset.mem_biUnion.mpr ⟨b,hb,hj⟩)
    · rcases Finset.mem_insert.mp hb with rfl|hb
      · apply Disjoint.symm
        apply Finset.disjoint_left.mpr
        intro i hi hj
        exact Finset.disjoint_left.mp hd hi (Finset.mem_biUnion.mpr ⟨a,haS,hj⟩)
      · exact h a haS b hb hn

theorem basis_empty : (extBasis (∅ : Finset I))=1 := by rw [basis_monomial,Finset.prod_empty]
open Classical in
theorem pair_product (S : Finset (I×I)) (hS : ∀ p ∈ S,p.1<p.2) :
    (∏ p ∈ S,pairWedge p)=if disjointEdges S then extBasis (covered S) else 0 := by
  classical
  induction S using Finset.induction_on with
  | empty => simp [disjointEdges,covered,basis_empty]
  | insert p S hp ih =>
    rw [Finset.prod_insert hp,ih (fun q hq=>hS q (Finset.mem_insert_of_mem hq)),
      pair_basis p (hS p (Finset.mem_insert_self _ _)),disjointEdges_insert S p hp,covered_insert]
    by_cases h : disjointEdges S
    · simp only [h,if_true,and_true,basis_monomial_mul]
    · simp [h]

end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Matrix
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
local instance extCommRingTop2 : CommRing (E (V I)) where
  __ := (inferInstance : Ring (E (V I)))
  mul_comm := fun x y => (all_commute x y).eq

def topCoeff : E (V I) →ₗ[ZMod 2] ZMod 2 :=
  (Finsupp.lapply (Finset.univ : Finset I)).comp extBasis.repr.toLinearMap

theorem topCoeff_basis (S : Finset I) :
    topCoeff (extBasis S) = if S=Finset.univ then 1 else 0 := by
  simp [topCoeff,Module.Basis.repr_self,Finsupp.single_apply]

def edgeWeight (A : Matrix I I (ZMod 2)) (S : Finset (I×I)) :=
  ∏ p ∈ S,A p.1 p.2

def perfectEdgeSets : Finset (Finset (I×I)) :=
  (pairSet : Finset (I×I)).powerset.filter
    (fun S=>disjointEdges S ∧ covered S=Finset.univ)

theorem Gaussian_expansion (A : Matrix I I (ZMod 2)) :
    Gaussian A = ∑ S ∈ (pairSet : Finset (I×I)).powerset,
      edgeWeight A S • (∏ p ∈ S,pairWedge p) := by
  unfold Gaussian
  simp only [add_comm (1 : E (V I))]
  rw [Finset.prod_add_one]
  apply Finset.sum_congr rfl
  intro S hS
  rw [Finset.prod_mul_distrib,←map_prod,←Algebra.smul_def]
  rfl

theorem Gaussian_top_matching (A : Matrix I I (ZMod 2)) :
    topCoeff (Gaussian A)=∑ S ∈ (perfectEdgeSets : Finset (Finset (I×I))),edgeWeight A S := by
  rw [Gaussian_expansion, map_sum]
  unfold perfectEdgeSets
  rw [Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro S hS
  have hs : ∀ p ∈ S,p.1<p.2 := fun p hp=>
    (Finset.mem_filter.mp ((Finset.mem_powerset.mp hS) hp)).2
  rw [map_smul,pair_product S hs]
  by_cases hd : disjointEdges S
  · simp [hd,topCoeff_basis]
  · simp [hd]
end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Matrix
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
def matchingEdges (p : Equiv.Perm I) : Finset (I×I) :=
  (lowerEnds p).image (fun i=>(i,p i))

theorem matchingEdges_mem (p : Equiv.Perm I) (hp : p⁻¹=p) (hn : ∀i,p i≠i) :
    matchingEdges p ∈ (perfectEdgeSets : Finset (Finset (I×I))) := by
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_powerset.mpr ?_,?_,?_⟩
  · intro e he
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp he
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(Finset.mem_filter.mp hi).2⟩
  · intro e he f hf hne
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp he
    obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hf
    have hil : i<p i := (Finset.mem_filter.mp hi).2
    have hjl : j<p j := (Finset.mem_filter.mp hj).2
    have hij : i≠j := fun h=>hne (by rw [h])
    apply Finset.disjoint_left.mpr
    intro x hx hy
    simp only [ends,Finset.mem_insert,Finset.mem_singleton] at hx hy
    rcases hx with rfl|rfl <;> rcases hy with h|h
    · exact hij h
    · rw [h,perm_involution_apply hp] at hil
      exact lt_asymm hil hjl
    · rw [←h,perm_involution_apply hp] at hjl
      exact lt_asymm hil hjl
    · exact hij (p.injective h)
  · ext i
    simp only [Finset.mem_univ,iff_true]
    change i ∈ (matchingEdges p).biUnion ends
    rcases lt_or_gt_of_ne (Ne.symm (hn i)) with h|h
    · apply Finset.mem_biUnion.mpr
      exact ⟨(i,p i),Finset.mem_image.mpr ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,h⟩,rfl⟩,by simp [ends]⟩
    · apply Finset.mem_biUnion.mpr
      refine ⟨(p i,p (p i)),Finset.mem_image.mpr ⟨p i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,?_⟩,rfl⟩,?_⟩
      · rw [perm_involution_apply hp]; exact h
      · simp [ends,perm_involution_apply hp]

theorem matchingEdges_weight (A : Matrix I I (ZMod 2)) (hs : Aᵀ=A) (p : Equiv.Perm I) :
    edgeWeight A (matchingEdges p)=pairingWeight A p := by
  unfold edgeWeight matchingEdges pairingWeight
  rw [Finset.prod_image]
  · apply Finset.prod_congr rfl
    intro i hi
    exact congrArg (fun B : Matrix I I (ZMod 2)=>B (p i) i) hs
  · intro i hi j hj hh
    exact congrArg Prod.fst hh

theorem matchingEdges_inj (p q : Equiv.Perm I) (hp : p⁻¹=p) (hq : q⁻¹=q)
    (hnp : ∀i,p i≠i) (_hnq : ∀i,q i≠i)
    (he : matchingEdges p=matchingEdges q) : p=q := by
  ext i
  rcases lt_or_gt_of_ne (Ne.symm (hnp i)) with h|h
  · have hm : (i,p i)∈matchingEdges p := Finset.mem_image.mpr
      ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,h⟩,rfl⟩
    rw [he] at hm
    obtain ⟨j,hj,hij⟩ := Finset.mem_image.mp hm
    have hji := congrArg Prod.fst hij
    change j=i at hji
    subst j
    exact (congrArg Prod.snd hij).symm
  · have hm : (p i,i)∈matchingEdges p := Finset.mem_image.mpr
      ⟨p i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,by rwa [perm_involution_apply hp]⟩,by simp [perm_involution_apply hp]⟩
    rw [he] at hm
    obtain ⟨j,hj,hij⟩ := Finset.mem_image.mp hm
    have hjp := congrArg Prod.fst hij
    have hqi := congrArg Prod.snd hij
    change j=p i at hjp
    change q j=i at hqi
    calc
      p i=j := hjp.symm
      _=q i := by rw [←hqi,perm_involution_apply hq]
end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
def selectedEdge (S : Finset (I×I)) (hc : covered S=Finset.univ) (i : I) : I×I :=
  Classical.choose (show ∃ p∈S,i∈ends p from
    Finset.mem_biUnion.mp (show i∈covered S from hc ▸ Finset.mem_univ i))

omit [LinearOrder I] in
theorem selectedEdge_mem (S : Finset (I×I)) (hc : covered S=Finset.univ) (i : I) :
    selectedEdge S hc i∈S ∧ i∈ends (selectedEdge S hc i) :=
  Classical.choose_spec (show ∃ p∈S,i∈ends p from
    Finset.mem_biUnion.mp (show i∈covered S from hc ▸ Finset.mem_univ i))

omit [LinearOrder I] in
theorem selectedEdge_unique (S : Finset (I×I)) (hc : covered S=Finset.univ) (hd : disjointEdges S)
    (i : I) (e : I×I) (he : e∈S) (hi : i∈ends e) :
    selectedEdge S hc i=e := by
  by_contra hn
  have h := selectedEdge_mem S hc i
  exact Finset.disjoint_left.mp (hd _ h.1 _ he hn) h.2 hi

def other (e : I×I) (i : I) : I := if i=e.1 then e.2 else e.1

omit [Fintype I] [LinearOrder I] in
theorem other_mem (e : I×I) (i : I) : other e i∈ends e := by
  unfold other ends
  split_ifs <;> simp

omit [Fintype I] [LinearOrder I] in
theorem other_involutive (e : I×I) (he : e.1≠e.2) (i : I) (hi : i∈ends e) :
    other e (other e i)=i := by
  simp only [ends,Finset.mem_insert,Finset.mem_singleton] at hi
  rcases hi with rfl|rfl <;> simp [other,Ne.symm he]

omit [Fintype I] [LinearOrder I] in
theorem other_ne (e : I×I) (he : e.1≠e.2) (i : I) (hi : i∈ends e) :
    other e i≠i := by
  simp only [ends,Finset.mem_insert,Finset.mem_singleton] at hi
  rcases hi with rfl|rfl <;> simp [other,he,Ne.symm he]

def mate (S : Finset (I×I)) (hc : covered S=Finset.univ) (i : I) := other (selectedEdge S hc i) i

omit [LinearOrder I] in
theorem mate_selected (S : Finset (I×I)) (hc : covered S=Finset.univ) (hd : disjointEdges S) (i : I) :
    selectedEdge S hc (mate S hc i)=selectedEdge S hc i := by
  apply selectedEdge_unique S hc hd
  · exact (selectedEdge_mem S hc i).1
  · exact other_mem _ _

theorem mate_involutive (S : Finset (I×I)) (hc : covered S=Finset.univ) (hd : disjointEdges S)
    (ho : ∀ e∈S,e.1<e.2) : Function.Involutive (mate S hc) := by
  intro i
  unfold mate at *
  rw [show selectedEdge S hc (other (selectedEdge S hc i) i)=selectedEdge S hc i from mate_selected S hc hd i]
  exact other_involutive _ (ne_of_lt (ho _ (selectedEdge_mem S hc i).1)) _ (selectedEdge_mem S hc i).2

def fromEdges (S : Finset (I×I)) (hc : covered S=Finset.univ) (hd : disjointEdges S)
    (ho : ∀ e∈S,e.1<e.2) : Equiv.Perm I :=
  { toFun := mate S hc
    invFun := mate S hc
    left_inv := mate_involutive S hc hd ho
    right_inv := mate_involutive S hc hd ho }

theorem fromEdges_inv (S : Finset (I×I)) (hc : covered S=Finset.univ) (hd : disjointEdges S)
    (ho : ∀ e∈S,e.1<e.2) : (fromEdges S hc hd ho)⁻¹=fromEdges S hc hd ho := by
  ext i
  rfl

theorem fromEdges_ne (S : Finset (I×I)) (hc : covered S=Finset.univ) (hd : disjointEdges S)
    (ho : ∀ e∈S,e.1<e.2) (i : I) : fromEdges S hc hd ho i≠i :=
  other_ne _ (ne_of_lt (ho _ (selectedEdge_mem S hc i).1)) _ (selectedEdge_mem S hc i).2

theorem fromEdges_matching (S : Finset (I×I)) (hc : covered S=Finset.univ) (hd : disjointEdges S)
    (ho : ∀ e∈S,e.1<e.2) : matchingEdges (fromEdges S hc hd ho)=S := by
  ext e
  constructor
  · intro he
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp he
    have hil : i<fromEdges S hc hd ho i := (Finset.mem_filter.mp hi).2
    let f := selectedEdge S hc i
    have hf : f∈S ∧ i∈ends f := selectedEdge_mem S hc i
    change i<other f i at hil
    change (i,other f i)∈S
    have heq : (i,other f i)=f := by
      have hf' := ho f hf.1
      rcases Finset.mem_insert.mp hf.2 with h|h
      · simp [other,h]
      · have h' : i=f.2 := Finset.mem_singleton.mp h
        rw [h',other,if_neg (ne_of_gt hf')] at hil
        exact (lt_asymm hf' hil).elim
    rw [heq]
    exact hf.1
  · intro he
    have hs : selectedEdge S hc e.1=e := selectedEdge_unique S hc hd e.1 e he (by simp [ends])
    have hm : fromEdges S hc hd ho e.1=e.2 := by
      change other (selectedEdge S hc e.1) e.1=e.2
      simp [hs,other]
    exact Finset.mem_image.mpr ⟨e.1,Finset.mem_filter.mpr ⟨Finset.mem_univ _,by rw [hm]; exact ho e he⟩,by rw [hm]⟩
end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Matrix
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
theorem Gaussian_top_det (A : Matrix I I (ZMod 2)) (hs : Aᵀ=A) (hz : ∀i,A i i=0) :
    topCoeff (Gaussian A)=A.det := by
  rw [Gaussian_top_matching,det_pairing_weight A hs hz]
  symm
  apply Finset.sum_bij (fun p _=>matchingEdges p)
  · intro p hp
    have h := (Finset.mem_filter.mp hp).2
    exact matchingEdges_mem p h.1 h.2
  · intro p hp q hq he
    have hp' := (Finset.mem_filter.mp hp).2
    have hq' := (Finset.mem_filter.mp hq).2
    exact matchingEdges_inj p q hp'.1 hq'.1 hp'.2 hq'.2 he
  · intro S hS
    have hx := Finset.mem_filter.mp hS
    have ho : ∀ e∈S,e.1<e.2 := fun e he =>
      (Finset.mem_filter.mp (Finset.mem_powerset.mp hx.1 he)).2
    let p := fromEdges S hx.2.2 hx.2.1 ho
    refine ⟨p,Finset.mem_filter.mpr ⟨Finset.mem_univ _,fromEdges_inv S _ _ _,fromEdges_ne S _ _ _⟩,?_⟩
    exact fromEdges_matching S _ _ _
  · intro p hp
    exact (matchingEdges_weight A hs p).symm
end
end DegreeParity

#print axioms DegreeParity.basis_monomial
#print axioms DegreeParity.basis_monomial_mul
#print axioms DegreeParity.pair_basis
#print axioms DegreeParity.covered_insert
#print axioms DegreeParity.disjointEdges_insert
#print axioms DegreeParity.basis_empty
#print axioms DegreeParity.pair_product
#print axioms DegreeParity.topCoeff_basis
#print axioms DegreeParity.Gaussian_expansion
#print axioms DegreeParity.Gaussian_top_matching
#print axioms DegreeParity.matchingEdges_mem
#print axioms DegreeParity.matchingEdges_weight
#print axioms DegreeParity.matchingEdges_inj
#print axioms DegreeParity.selectedEdge_mem
#print axioms DegreeParity.selectedEdge_unique
#print axioms DegreeParity.other_mem
#print axioms DegreeParity.other_involutive
#print axioms DegreeParity.other_ne
#print axioms DegreeParity.mate_selected
#print axioms DegreeParity.mate_involutive
#print axioms DegreeParity.fromEdges_inv
#print axioms DegreeParity.fromEdges_ne
#print axioms DegreeParity.fromEdges_matching
#print axioms DegreeParity.Gaussian_top_det
