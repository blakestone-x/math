import Criterion
namespace TuzaCyclic
open Finset
variable {V W:Type*} [DecidableEq V] [DecidableEq W]
def arcUnion (F:Finset (Finset (Arc V))) : Finset (Arc V) := F.biUnion id
theorem member_arcUnion (F:Finset (Finset (Arc V))) (T:Finset (Arc V)) (hT:T∈F) {e:Arc V} (he:e∈T) :
    e∈arcUnion F := mem_biUnion.mpr ⟨T,hT,he⟩
theorem intersects_image_iff (F:Finset (Finset (Arc V))) (f:V→W)
    (hi:Set.InjOn (mapArc f) (↑(arcUnion F):Set (Arc V)))
    {T U:Finset (Arc V)} (hT:T∈F) (hU:U∈F) :
    intersects (T.image (mapArc f)) (U.image (mapArc f))↔intersects T U := by
  constructor
  · rintro ⟨e,heT,heU⟩
    obtain ⟨a,ha,rfl⟩:=mem_image.mp heT
    obtain ⟨b,hb,hbe⟩:=mem_image.mp heU
    have hEq:=hi (member_arcUnion F U hU hb) (member_arcUnion F T hT ha) hbe
    exact ⟨a,ha,hEq▸hb⟩
  · rintro ⟨e,heT,heU⟩
    exact ⟨mapArc f e,mem_image_of_mem _ heT,mem_image_of_mem _ heU⟩
theorem triangle_image_injOn (F:Finset (Finset (Arc V))) (f:V→W)
    (hi:Set.InjOn (mapArc f) (↑(arcUnion F):Set (Arc V))) :
    Set.InjOn (fun T:Finset (Arc V)=>T.image (mapArc f)) (↑F:Set (Finset (Arc V))) := by
  intro T hT U hU h
  change T.image (mapArc f)=U.image (mapArc f) at h
  apply Subset.antisymm
  · intro a ha
    have hh:mapArc f a∈U.image (mapArc f):=h▸mem_image_of_mem _ ha
    obtain ⟨b,hb,he⟩:=mem_image.mp hh
    exact hi (member_arcUnion F U hU hb) (member_arcUnion F T hT ha) he ▸ hb
  · intro a ha
    have hh:mapArc f a∈T.image (mapArc f):=h.symm▸mem_image_of_mem _ ha
    obtain ⟨b,hb,he⟩:=mem_image.mp hh
    exact hi (member_arcUnion F T hT hb) (member_arcUnion F U hU ha) he ▸ hb
def mappedFamily (F:Finset (Finset (Arc V))) (f:V→W) : Finset (Finset (Arc W)) :=
  F.image (fun T=>T.image (mapArc f))
theorem mappedFamily_cyclic (F:Finset (Finset (Arc V))) (f:V→W)
    (hF:∀ T∈F,cyclic T) (hn:∀ e∈arcUnion F,f e.1≠f e.2) :
    ∀ Q∈mappedFamily F f,cyclic Q := by
  intro Q hQ
  obtain ⟨T,hT,rfl⟩:=mem_image.mp hQ
  exact cyclic_image_of_loopless f T (hF T hT) (fun e he=>hn e (member_arcUnion F T hT he))
noncomputable def mappedFamilyEquiv (F:Finset (Finset (Arc V))) (f:V→W)
    (hi:Set.InjOn (mapArc f) (↑(arcUnion F):Set (Arc V))) : ↥F≃↥(mappedFamily F f) :=
  Equiv.ofBijective (fun T=>⟨T.val.image (mapArc f),mem_image_of_mem _ T.prop⟩)
    ⟨fun T U h=>Subtype.ext (triangle_image_injOn F f hi T.prop U.prop (congrArg Subtype.val h)),
      fun Q=>by obtain ⟨T,hT,he⟩:=mem_image.mp Q.prop; exact ⟨⟨T,hT⟩,Subtype.ext he⟩⟩
theorem arc_injective_preserves_triangle_graph (F:Finset (Finset (Arc V))) (f:V→W)
    (hi:Set.InjOn (mapArc f) (↑(arcUnion F):Set (Arc V))) :
    ∃ e:↥F≃↥(mappedFamily F f),
      (∀ T,(e T).val=T.val.image (mapArc f)) ∧
      ∀ T U,(triangleGraph F).Adj T U↔(triangleGraph (mappedFamily F f)).Adj (e T) (e U) := by
  let e:=mappedFamilyEquiv F f hi
  refine ⟨e,fun _=>rfl,?_⟩
  intro T U
  change T≠U∧intersects T.val U.val↔ e T≠e U∧intersects (T.val.image (mapArc f)) (U.val.image (mapArc f))
  rw [intersects_image_iff F f hi T.prop U.prop]
  exact and_congr_left fun _=>e.injective.ne_iff.symm
end TuzaCyclic

#print axioms TuzaCyclic.arcUnion
#print axioms TuzaCyclic.member_arcUnion
#print axioms TuzaCyclic.intersects_image_iff
#print axioms TuzaCyclic.triangle_image_injOn
#print axioms TuzaCyclic.mappedFamily
#print axioms TuzaCyclic.mappedFamily_cyclic
#print axioms TuzaCyclic.mappedFamilyEquiv
#print axioms TuzaCyclic.arc_injective_preserves_triangle_graph
