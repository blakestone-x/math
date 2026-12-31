import CQ.Bound
namespace CQ
open Finset
set_option linter.unusedSectionVars false
noncomputable section
variable {R V C:Type*} [DecidableEq R] [Fintype V] [DecidableEq V] [DecidableEq C]

theorem ground_relabel (q:Query R V C) (a:Atom R V C) (ha:a∈q)
    (h:V→C) (θ:C→C) (hfix:∀ c∈queryConstants q,θ c=c) :
    ground (θ∘h) a=((ground h a).1,(ground h a).2.map θ) := by
  unfold ground
  simp only [List.map_map]
  congr 1
  apply List.map_congr_left
  intro t ht
  cases t with
  | inl v => rfl
  | inr c =>
    change c=θ c
    exact (hfix c (Finset.mem_biUnion.mpr ⟨a,ha,(mem_constants _ _).mpr ht⟩)).symm

theorem inclusion_relabel (q:Query R V C) (h g:V→C) (θ:C→C)
    (hfix:∀ c∈queryConstants q,θ c=c) (hle:im q h⊆im q g) :
    im q (θ∘h)⊆im q (θ∘g) := by
  intro f hf
  obtain ⟨u,hu,rfl⟩:=Finset.mem_image.mp hf
  have hm:ground h u∈im q h:=Finset.mem_image_of_mem _ hu
  obtain ⟨v,hv,he⟩:=Finset.mem_image.mp (hle hm)
  exact Finset.mem_image.mpr ⟨v,hv,by rw [ground_relabel q v hv g θ hfix,ground_relabel q u hu h θ hfix,he]⟩

def freshUsed (q:Query R V C) (h g:V→C):Finset C :=
  ((univ.image h) ∪ (univ.image g)) \ queryConstants q

theorem freshUsed_card (q:Query R V C) (h g:V→C) :
    (freshUsed q h g).card≤2*Fintype.card V := by
  unfold freshUsed
  have h1:=Finset.card_le_card (Finset.sdiff_subset (s:=univ.image h∪univ.image g) (t:=queryConstants q))
  have h2:=Finset.card_union_le (univ.image h) (univ.image g)
  have h3:=Finset.card_image_le (s:=(univ:Finset V)) (f:=h)
  have h4:=Finset.card_image_le (s:=(univ:Finset V)) (f:=g)
  rw [Finset.card_univ] at h3 h4
  omega

theorem exists_small_relabel (q:Query R V C) (h g:V→C) (P:Finset C)
    (hP:Disjoint P (queryConstants q)) (hc:2*Fintype.card V≤P.card) :
    ∃ θ:C→C,
      (∀ c∈queryConstants q,θ c=c) ∧
      (∀ x,θ (h x)∈P∪queryConstants q ∧ θ (g x)∈P∪queryConstants q) ∧
      Set.InjOn θ (↑(queryConstants q∪freshUsed q h g):Set C) := by
  classical
  let U:=freshUsed q h g
  have hUP:U.card≤P.card:=le_trans (freshUsed_card q h g) hc
  let e:↑U→↑P:=fun x=>P.equivFin.symm (Fin.castLE hUP (U.equivFin x))
  have he:Function.Injective e:=P.equivFin.symm.injective.comp ((Fin.castLE_injective hUP).comp U.equivFin.injective)
  let θ:C→C:=fun c=>if hu:c∈U then (e ⟨c,hu⟩).val else c
  have hfix (c:C) (hc:c∈queryConstants q):θ c=c := by
    have hnu:c∉U:=fun hm=>(Finset.mem_sdiff.mp hm).2 hc
    simp [θ,hnu]
  have hm (c:C) (hc:c∈U):θ c∈P := by
    simp [θ,hc]
  have hout (c:C) (hc:c∈univ.image h∪univ.image g):θ c∈P∪queryConstants q := by
    by_cases hg:c∈queryConstants q
    · rw [hfix c hg]; exact Finset.mem_union_right _ hg
    · exact Finset.mem_union_left _ (hm c (Finset.mem_sdiff.mpr ⟨hc,hg⟩))
  refine ⟨θ,hfix,fun x=>⟨hout _ (Finset.mem_union_left _ (Finset.mem_image_of_mem h (Finset.mem_univ x))),
      hout _ (Finset.mem_union_right _ (Finset.mem_image_of_mem g (Finset.mem_univ x)))⟩,?_⟩
  intro a ha b hb hab
  rcases Finset.mem_union.mp ha with ha|ha <;> rcases Finset.mem_union.mp hb with hb|hb
  · rwa [hfix a ha,hfix b hb] at hab
  · have hh:=hm b hb
    rw [←hab,hfix a ha] at hh
    exact False.elim ((Finset.disjoint_left.mp hP hh) ha)
  · have hh:=hm a ha
    rw [hab,hfix b hb] at hh
    exact False.elim ((Finset.disjoint_left.mp hP hh) hb)
  · have haU:a∈U:=ha
    have hbU:b∈U:=hb
    change θ a=θ b at hab
    simp only [θ,dif_pos haU,dif_pos hbU] at hab
    exact congrArg Subtype.val (he (Subtype.ext hab))

theorem bounded_pair_certificate (q:Query R V C) (P:Finset C)
    (hP:Disjoint P (queryConstants q)) (hc:2*Fintype.card V≤P.card) :
    (∃ h g:V→C,h≠g ∧ im q h⊆im q g) ↔
    ∃ h g:V→C,h≠g ∧ im q h⊆im q g ∧
      (∀ x,h x∈P∪queryConstants q ∧ g x∈P∪queryConstants q) := by
  constructor
  · rintro ⟨h,g,hne,hsub⟩
    obtain ⟨θ,hfix,hm,hinj⟩:=exists_small_relabel q h g P hP hc
    refine ⟨θ∘h,θ∘g,?_,inclusion_relabel q h g θ hfix hsub,hm⟩
    intro he; apply hne; funext x
    have hx (c:C) (hmem:c∈univ.image h∪univ.image g) : c∈queryConstants q∪freshUsed q h g := by
      by_cases hc:c∈queryConstants q
      · exact Finset.mem_union_left _ hc
      · exact Finset.mem_union_right _ (Finset.mem_sdiff.mpr ⟨hmem,hc⟩)
    exact hinj (hx _ (Finset.mem_union_left _ (Finset.mem_image_of_mem h (Finset.mem_univ x))))
      (hx _ (Finset.mem_union_right _ (Finset.mem_image_of_mem g (Finset.mem_univ x)))) (congrFun he x)
  · rintro ⟨h,g,hne,hsub,_⟩; exact ⟨h,g,hne,hsub⟩

theorem fresh_pool [Infinite C] (A:Finset C) (n:ℕ) :
    ∃ P:Finset C,P.card=n ∧ Disjoint P A := by
  induction n with
  | zero => exact ⟨∅,by simp,by simp⟩
  | succ n ih =>
    obtain ⟨P,hc,hd⟩:=ih
    obtain ⟨x,hx⟩:=Infinite.exists_notMem_finset (P∪A)
    have hn:x∉P:=fun h=>hx (Finset.mem_union_left _ h)
    have hn':x∉A:=fun h=>hx (Finset.mem_union_right _ h)
    refine ⟨insert x P,by rw [Finset.card_insert_of_notMem hn,hc],Finset.disjoint_insert_left.mpr ⟨hn',hd⟩⟩

def assignments (A:Finset C):Finset (V→C) :=
  (univ:Finset (V→A)).image (fun h x=>(h x).val)

theorem mem_assignments (A:Finset C) (h:V→C) : h∈assignments A ↔ ∀ x,h x∈A := by
  unfold assignments
  constructor
  · intro hm
    obtain ⟨f,_,rfl⟩:=Finset.mem_image.mp hm
    exact fun x=>(f x).property
  · intro hh
    exact Finset.mem_image.mpr ⟨fun x=>⟨h x,hh x⟩,Finset.mem_univ _,rfl⟩

theorem assignments_card (A:Finset C) : (assignments (V:=V) A).card≤A.card^Fintype.card V := by
  unfold assignments
  have h:=Finset.card_image_le (s:=(univ:Finset (V→A))) (f:=fun h x=>(h x).val)
  simpa [Fintype.card_fun,Fintype.card_coe] using h

def certificates (q:Query R V C) (P:Finset C):Finset ((V→C)×(V→C)) :=
  let H:=assignments (V:=V) (P∪queryConstants q)
  (H×ˢH).filter (fun p=>p.1≠p.2 ∧ im q p.1⊆im q p.2)

theorem source_finite_search (q:Query R V C) (ho:Occurs q) (P:Finset C)
    (hP:Disjoint P (queryConstants q)) (hc:2*Fintype.card V≤P.card) :
    Property q ↔ certificates q P=∅ := by
  classical
  rw [←not_iff_not, failure_iff q ho, bounded_pair_certificate q P hP hc]
  change _ ↔ certificates q P≠∅
  rw [←Finset.nonempty_iff_ne_empty]
  constructor
  · rintro ⟨h,g,hne,hsub,hm⟩
    refine ⟨(h,g),Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨?_,?_⟩,hne,hsub⟩⟩
    · exact (mem_assignments _ h).mpr (fun x=>(hm x).1)
    · exact (mem_assignments _ g).mpr (fun x=>(hm x).2)
  · rintro ⟨⟨h,g⟩,hm⟩
    obtain ⟨hmem,hne,hsub⟩:=Finset.mem_filter.mp hm
    obtain ⟨hh,hg⟩:=Finset.mem_product.mp hmem
    exact ⟨h,g,hne,hsub,fun x=>⟨(mem_assignments _ h).mp hh x,(mem_assignments _ g).mp hg x⟩⟩

theorem source_pair_count (q:Query R V C) (P:Finset C)
    (hP:Disjoint P (queryConstants q)) (hc:P.card=2*Fintype.card V) :
    (certificates q P).card≤((queryConstants q).card+2*Fintype.card V)^(2*Fintype.card V) := by
  unfold certificates
  dsimp
  let H:=assignments (V:=V) (P∪queryConstants q)
  have h1:(H×ˢH).card=H.card*H.card:=Finset.card_product H H
  have h2:H.card≤((queryConstants q).card+2*Fintype.card V)^Fintype.card V := by
    have hh:=assignments_card (V:=V) (P∪queryConstants q)
    rw [Finset.card_union_of_disjoint hP,hc,add_comm] at hh
    exact hh
  calc
    _≤(H×ˢH).card:=Finset.card_filter_le _ _
    _=H.card*H.card:=h1
    _≤((queryConstants q).card+2*Fintype.card V)^Fintype.card V *
       ((queryConstants q).card+2*Fintype.card V)^Fintype.card V := Nat.mul_le_mul h2 h2
    _=_:=by rw [←Nat.pow_add]; congr 1; omega

end
end CQ

#print axioms CQ.ground_relabel
#print axioms CQ.inclusion_relabel
#print axioms CQ.freshUsed_card
#print axioms CQ.exists_small_relabel
#print axioms CQ.bounded_pair_certificate
#print axioms CQ.fresh_pool
#print axioms CQ.mem_assignments
#print axioms CQ.assignments_card
#print axioms CQ.source_finite_search
#print axioms CQ.source_pair_count
