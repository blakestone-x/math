import Assemble
namespace SoukupDiamond
open Vertex Block SoukupBlocks SoukupCancel
variable {Q:Type*} [PartialOrder Q] [Fintype Q]

omit [PartialOrder Q] [Fintype Q] in
theorem code_rep (side:Bool) (x:Vertex Q) :
    ∃s:Bool,x=code side (collapse side x,s) := by
  obtain ⟨⟨u,s⟩,rfl⟩:=(code side).surjective x
  rw [collapse_code]
  exact ⟨s,rfl⟩

omit [Fintype Q] in
theorem valid_to_blockOrder {n:ℕ} (p₀ p₁:Q) (side:Bool) (σ:Fin n≃Block Q)
    [LocallyFiniteOrder Q] (hmax:∀q,leafAt p₀ p₁ side≤q→q=leafAt p₀ p₁ side)
    (hv:orderValid p₀ p₁ (assemble side σ)) :
    blockOrderValid (leafAt p₀ p₁ side) σ := by
  have hraw (i j:Fin n) (h:rawLeaf (leafAt p₀ p₁ side) (σ i) (σ j)):i<j := by
    obtain ⟨hne,x,y,hrel,hx,hy⟩:=(quotient_side p₀ p₁ side _ _).2 h
    obtain ⟨s,hs⟩:=code_rep side x
    obtain ⟨t,ht⟩:=code_rep side y
    rw [hx] at hs
    rw [hy] at ht
    rw [hs,ht,←assemble_pair,←assemble_pair] at hrel
    have HH:=hv _ _ hrel
    change (pairEquiv n (i,s)).val<(pairEquiv n (j,t)).val at HH
    rw [pair_val,pair_val] at HH
    have hij:i≠j:=fun he=>hne (congrArg σ he)
    have HH2:i.val≠j.val:=fun he=>hij (Fin.ext he)
    change i.val<j.val
    cases s <;> cases t <;> simp at HH <;> omega
  intro i j h
  have H:Relation.TransGen (rawLeaf (leafAt p₀ p₁ side)) (σ i) (σ j):=
    (raw_closure _ hmax _ _).2 h
  have hmap:∀x y,rawLeaf (leafAt p₀ p₁ side) x y→σ.symm x<σ.symm y := by
    intro x y hxy
    apply hraw
    simpa using hxy
  have HH:=Relation.TransGen.lift σ.symm hmap H
  have hTrans : Relation.TransGen (·<·) i j:=by simpa using HH
  simpa [Relation.transGen_eq_self] using hTrans

noncomputable def mateFrom {n:ℕ} (γ:Fin (2*n)≃Vertex Q) (x:Vertex Q):Vertex Q :=
  let p:=(pairEquiv n).symm (γ.symm x)
  γ (pairEquiv n (p.1,!p.2))

omit [PartialOrder Q] [Fintype Q] in
theorem mate_pair {n:ℕ} (γ:Fin (2*n)≃Vertex Q) (k:Fin n) (s:Bool):
    mateFrom γ (γ (pairEquiv n (k,s)))=γ (pairEquiv n (k,!s)) := by simp [mateFrom]

omit [PartialOrder Q] [Fintype Q] in
theorem mate_involutive {n:ℕ} (γ:Fin (2*n)≃Vertex Q):
    Function.Involutive (mateFrom γ) := by
  intro x
  obtain ⟨i,rfl⟩:=γ.surjective x
  obtain ⟨⟨k,s⟩,rfl⟩:=(pairEquiv n).surjective i
  rw [mate_pair,mate_pair,Bool.not_not]

omit [Fintype Q] in
theorem mate_matching {n:ℕ} (p₀ p₁:Q) (γ:Fin (2*n)≃Vertex Q)
    (h:∀k:Fin n,rel p₀ p₁ (γ (left k)) (γ (right k))) :
    IsMatching p₀ p₁ (mateFrom γ) := by
  refine ⟨mate_involutive γ,?_⟩
  intro x
  obtain ⟨i,rfl⟩:=γ.surjective x
  obtain ⟨⟨k,s⟩,rfl⟩:=(pairEquiv n).surjective i
  rw [mate_pair]
  cases s
  · exact Or.inl (h k)
  · exact Or.inr (h k)

omit [PartialOrder Q] [Fintype Q] in
theorem assemble_mate {n:ℕ} (side:Bool) (σ:Fin n≃Block Q):
    mateFrom (assemble side σ)=matching side := by
  funext x
  obtain ⟨i,rfl⟩:=(assemble side σ).surjective x
  obtain ⟨⟨k,s⟩,rfl⟩:=(pairEquiv n).surjective i
  rw [mate_pair,assemble_pair,assemble_pair,mate_code]

omit [Fintype Q] in
theorem recover_pair {n:ℕ} (p₀ p₁:Q) (γ:Fin (2*n)≃Vertex Q) (side:Bool)
    (hm:mateFrom γ=matching side)
    (h:∀k:Fin n,rel p₀ p₁ (γ (left k)) (γ (right k))) (k:Fin n):
    γ (left k)=code side (collapse side (γ (left k)),false) ∧
    γ (right k)=code side (collapse side (γ (left k)),true) := by
  let u:=collapse side (γ (left k))
  obtain ⟨s,hs⟩:=code_rep side (γ (left k))
  change γ (left k)=code side (u,s) at hs
  have H:=mate_pair γ k false
  rw [hm,pairEquiv_false] at H
  change matching side (γ (left k))=γ (right k) at H
  rw [hs,mate_code] at H
  have Hr:=h k
  rw [hs,←H] at Hr
  have hs0: s=false:=(code_pair_orientation p₀ p₁ side u s (!s) Hr).1
  subst s
  exact ⟨hs,H.symm⟩

noncomputable def recoverSigma {n:ℕ} (p₀ p₁:Q) (γ:Fin (2*n)≃Vertex Q) (side:Bool)
    (hn:n=Fintype.card (Block Q))
    (hm:mateFrom γ=matching side)
    (h:∀k:Fin n,rel p₀ p₁ (γ (left k)) (γ (right k))) :
    Fin n≃Block Q := by
  let f:Fin n→Block Q := fun k=>collapse side (γ (left k))
  have Hf:Function.Injective f := by
    intro k l he
    have H1:=(recover_pair p₀ p₁ γ side hm h k).1
    have H2:=(recover_pair p₀ p₁ γ side hm h l).1
    change f k=f l at he
    change γ (left k)=code side (f k,false) at H1
    change γ (left l)=code side (f l,false) at H2
    have H:γ (left k)=γ (left l):=by rw [H1,H2,he]
    exact Fin.ext (by have H3:=congrArg Fin.val (γ.injective H); change 2*k.val=2*l.val at H3; omega)
  exact Equiv.ofBijective f ((Fintype.bijective_iff_injective_and_card f).2 ⟨Hf,by simpa using hn⟩)

theorem recovered_assembly {n:ℕ} (p₀ p₁:Q) (γ:Fin (2*n)≃Vertex Q) (side:Bool)
    (hn:n=Fintype.card (Block Q))
    (hm:mateFrom γ=matching side)
    (h:∀k:Fin n,rel p₀ p₁ (γ (left k)) (γ (right k))) :
    assemble side (recoverSigma p₀ p₁ γ side hn hm h)=γ := by
  ext i
  obtain ⟨⟨k,s⟩,rfl⟩:=(pairEquiv n).surjective i
  rw [assemble_pair]
  cases s
  · exact (recover_pair p₀ p₁ γ side hm h k).1.symm
  · exact (recover_pair p₀ p₁ γ side hm h k).2.symm

theorem all_survivors_assembled {n:ℕ} (p₀ p₁:Q) (γ:Fin (2*n)≃Vertex Q)
    (hn:n=Fintype.card (Block Q)) [LocallyFiniteOrder Q]
    (hm₀:∀q,p₀≤q→q=p₀) (hm₁:∀q,p₁≤q→q=p₁)
    (hv:orderValid p₀ p₁ γ) (h:∀k:Fin n,rel p₀ p₁ (γ (left k)) (γ (right k))) :
    ∃side:Bool,∃σ:Fin n≃Block Q,blockOrderValid (leafAt p₀ p₁ side) σ ∧ assemble side σ=γ := by
  obtain hplus|hminus:=matching_classification p₀ p₁ (mateFrom γ) (mate_matching p₀ p₁ γ h)
  · let σ:=recoverSigma p₀ p₁ γ false hn hplus h
    have H:assemble false σ=γ:=recovered_assembly p₀ p₁ γ false hn hplus h
    exact ⟨false,σ,valid_to_blockOrder p₀ p₁ false σ hm₁ (H.symm ▸ hv),H⟩
  · let σ:=recoverSigma p₀ p₁ γ true hn hminus h
    have H:assemble true σ=γ:=recovered_assembly p₀ p₁ γ true hn hminus h
    exact ⟨true,σ,valid_to_blockOrder p₀ p₁ true σ hm₀ (H.symm ▸ hv),H⟩

end SoukupDiamond

#print axioms SoukupDiamond.code_rep
#print axioms SoukupDiamond.valid_to_blockOrder
#print axioms SoukupDiamond.mate_pair
#print axioms SoukupDiamond.mate_involutive
#print axioms SoukupDiamond.mate_matching
#print axioms SoukupDiamond.assemble_mate
#print axioms SoukupDiamond.recover_pair
#print axioms SoukupDiamond.recovered_assembly
#print axioms SoukupDiamond.all_survivors_assembled
