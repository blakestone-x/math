import GenericValid

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
open scoped BigOperators
noncomputable section
attribute [local instance] Classical.propDecidable

def Hist {L V G:Type*} [Fintype L] [Fintype V] (p:Partial L V→G) (J:Finset L) (z:G) : ℕ :=
  ((univ:Finset (Partial L V)).filter (fun f=>TreeAllocation.support f=J ∧ p f=z)).card

def GraphProfileEq (L:Type*) [Fintype L] {V W:Type*} [Fintype V] [Fintype W]
    (M:ℕ) (g:RootedGraph V) (h:RootedGraph W) : Prop :=
  ∀J:Finset L,J.card<M→∀z:RawOutput DegreeField,
    Hist (graphOutput g) J z=Hist (graphOutput h) J z

def profileEncoding {L V G:Type*} [Fintype L] [Fintype V] [CommMonoid G]
    (p:Partial L V→G) : MvPolynomial L (MonoidAlgebra ℚ G) :=
  encoding (fun f=>groupBasis (p f))

theorem hist_iff_coeff {L V W G:Type*} [Fintype L] [Fintype V] [Fintype W] [CommMonoid G]
    (p:Partial L V→G) (q:Partial L W→G) (J:Finset L) :
    (∀z:G,Hist p J z=Hist q J z) ↔
      MvPolynomial.coeff (mask J) (profileEncoding p) =
      MvPolynomial.coeff (mask J) (profileEncoding q) := by
  constructor
  · intro h
    apply MonoidAlgebra.coeff_injective
    ext z
    change (MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (p f)))) z =
      (MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (q f)))) z
    rw [group_profile_count,group_profile_count]
    exact_mod_cast h z
  · intro h z
    have he:=congrArg (fun a:MonoidAlgebra ℚ G=>a z) h
    change (MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (p f)))) z =
      (MvPolynomial.coeff (mask J) (encoding (fun f=>groupBasis (q f)))) z at he
    rw [group_profile_count,group_profile_count] at he
    exact_mod_cast he

theorem profileCoeff_push {L V G H:Type*} [Fintype L] [Fintype V] [CommMonoid G] [CommMonoid H]
    (p:Partial L V→G) (F:G→H) (J:Finset L) :
    profilePush F (MvPolynomial.coeff (mask J) (profileEncoding p)) =
      MvPolynomial.coeff (mask J) (profileEncoding (F ∘ p)) := by
  unfold profileEncoding
  rw [coefficient_encoding,coefficient_encoding,map_sum]
  apply Finset.sum_congr rfl
  intro f hf
  by_cases h:TreeAllocation.support f=J
  · simp [h,profilePush_basis]
  · simp [h]

def TruncEq {L R:Type*} [Finite L] [CommSemiring R] (M:ℕ) (p q:MvPolynomial L R) : Prop :=
  ∀J:Finset L,J.card<M→MvPolynomial.coeff (mask J) p=MvPolynomial.coeff (mask J) q

theorem trunc_mul {L R:Type*} [Finite L] [CommSemiring R] (M:ℕ) {p q r s:MvPolynomial L R}
    (h:TruncEq M p q) (k:TruncEq M r s) : TruncEq M (p*r) (q*s) := by
  intro J hJ
  rw [MvPolynomial.coeff_mul,MvPolynomial.coeff_mul]
  apply Finset.sum_congr rfl
  intro x hx
  have hh:=squarefree_components x.1 x.2 J (Finset.mem_antidiagonal.mp hx)
  have hu:mask x.1.support+mask x.2.support=mask J:=by
    rw [←hh.1,←hh.2]
    exact Finset.mem_antidiagonal.mp hx
  have hU: x.1.support∪x.2.support=J:=((mask_sum_iff _ _ _).1 hu).2
  have h0:x.1.support.card<M := (Finset.card_le_card (show x.1.support⊆J from by rw [←hU]; exact Finset.subset_union_left)).trans_lt hJ
  have h1:x.2.support.card<M := (Finset.card_le_card (show x.2.support⊆J from by rw [←hU]; exact Finset.subset_union_right)).trans_lt hJ
  calc
    MvPolynomial.coeff x.1 p * MvPolynomial.coeff x.2 r =
      MvPolynomial.coeff (mask x.1.support) p * MvPolynomial.coeff (mask x.2.support) r := by rw [←hh.1,←hh.2]
    _=MvPolynomial.coeff (mask x.1.support) q * MvPolynomial.coeff (mask x.2.support) s := by rw [h _ h0,k _ h1]
    _=MvPolynomial.coeff x.1 q * MvPolynomial.coeff x.2 s := by rw [←hh.1,←hh.2]

theorem trunc_prod {L R:Type*} [Finite L] [CommSemiring R] (M:ℕ)
    (p q:ℕ→MvPolynomial L R) (n:ℕ) (h:∀i∈range n,TruncEq M (p i) (q i)) :
    TruncEq M (∏i∈range n,p i) (∏i∈range n,q i) := by
  induction n with
  | zero=>simp [TruncEq]
  | succ n ih=>
    rw [Finset.prod_range_succ,Finset.prod_range_succ]
    exact trunc_mul M (ih (fun i hi=>h i (mem_range.mpr (Nat.lt_succ_of_lt (mem_range.mp hi)))))
      (h n (mem_range.mpr (Nat.lt_succ_self n)))

theorem graphRaw_trunc {L V W:Type*} [Fintype L] [Fintype V] [Fintype W]
    {M:ℕ} {g:RootedGraph V} {h:RootedGraph W} (he:GraphProfileEq L M g h) :
    TruncEq M (profileEncoding (fun f:Partial L V=>graphRaw g f))
      (profileEncoding (fun f:Partial L W=>graphRaw h f)) := by
  intro J hJ
  have hg:(fun f:Partial L V=>graphRaw g f)=rawOfOutput ∘ graphOutput g:=funext (graphRaw_output g)
  have hh:(fun f:Partial L W=>graphRaw h f)=rawOfOutput ∘ graphOutput h:=funext (graphRaw_output h)
  rw [hg,hh,←profileCoeff_push,←profileCoeff_push,
    (hist_iff_coeff (graphOutput g) (graphOutput h) J).1 (he J hJ)]

theorem profileProduct_trunc {L G:Type*} [Fintype L] [CommMonoid G]
    {V W:ℕ→Type*} [∀i,Fintype (V i)] [∀i,Fintype (W i)]
    (p:∀i,Partial L (V i)→G) (q:∀i,Partial L (W i)→G) (M n:ℕ)
    (h:∀i∈range n,TruncEq M (profileEncoding (p i)) (profileEncoding (q i))) :
    TruncEq M (profileEncoding (profileProduct p n)) (profileEncoding (profileProduct q n)) := by
  have hp:=many_branch_allocation (fun i f=>groupBasis (p i f)) n
  have hq:=many_branch_allocation (fun i f=>groupBasis (q i f)) n
  have ep:aggregate (fun i f=>groupBasis (p i f)) n=(fun f=>groupBasis (profileProduct p n f)) :=
    funext (aggregate_groupBasis p n)
  have eq:aggregate (fun i f=>groupBasis (q i f)) n=(fun f=>groupBasis (profileProduct q n f)) :=
    funext (aggregate_groupBasis q n)
  intro J hJ
  have h0:=hp J
  have h1:=hq J
  rw [ep] at h0
  rw [eq] at h1
  exact h0.symm.trans ((trunc_prod M (fun i=>profileEncoding (p i)) (fun i=>profileEncoding (q i)) n h J hJ).trans h1)

theorem graphForest_preserves {L:Type*} [Fintype L]
    {V W:ℕ→Type*} [∀i,Fintype (V i)] [∀i,Fintype (W i)]
    (g:∀i,RootedGraph (V i)) (h:∀i,RootedGraph (W i)) (M n:ℕ)
    (he:∀i∈range n,GraphProfileEq L M (g i) (h i)) :
    GraphProfileEq L M (forestRooted g n) (forestRooted h n) := by
  have hp:=profileProduct_trunc (fun i (f:Partial L (V i))=>graphRaw (g i) f) (fun i (f:Partial L (W i))=>graphRaw (h i) f) M n
    (fun i hi=>graphRaw_trunc (he i hi))
  intro J hJ z
  have h0:=outerRoot_preserves
    (profileProduct (fun i f=>graphRaw (g i) f) n)
    (profileProduct (fun i f=>graphRaw (h i) f) n)
    (rootReadAlive degreeFieldVar edgeFieldVar 1 n) (rootReadDeleted 1 n) M J hJ hp
  have hg:(fun f:Partial L (PUnit.{1}⊕vertexUnion V n)=>graphOutput (forestRooted g n) f)=
      rootedProfile (rootReadAlive degreeFieldVar edgeFieldVar 1 n) (rootReadDeleted 1 n)
        (profileProduct (fun i f=>graphRaw (g i) f) n) := funext (graphForestOutput g n)
  have hh:(fun f:Partial L (PUnit.{1}⊕vertexUnion W n)=>graphOutput (forestRooted h n) f)=
      rootedProfile (rootReadAlive degreeFieldVar edgeFieldVar 1 n) (rootReadDeleted 1 n)
        (profileProduct (fun i f=>graphRaw (h i) f) n) := funext (graphForestOutput h n)
  apply (hist_iff_coeff (graphOutput (forestRooted g n)) (graphOutput (forestRooted h n)) J).2 _ z
  change MvPolynomial.coeff (mask J) (profileEncoding (fun f:Partial L (PUnit.{1}⊕vertexUnion V n)=>graphOutput (forestRooted g n) f)) =
    MvPolynomial.coeff (mask J) (profileEncoding (fun f:Partial L (PUnit.{1}⊕vertexUnion W n)=>graphOutput (forestRooted h n) f))
  rw [hg,hh]
  exact h0

#print axioms hist_iff_coeff
#print axioms profileCoeff_push
#print axioms trunc_mul
#print axioms trunc_prod
#print axioms graphRaw_trunc
#print axioms profileProduct_trunc
#print axioms graphForest_preserves

end
end TreeGraphBridge
