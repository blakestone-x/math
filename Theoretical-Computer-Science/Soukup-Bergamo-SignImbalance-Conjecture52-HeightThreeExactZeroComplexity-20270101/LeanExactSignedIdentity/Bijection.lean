import Sign
namespace SoukupDiamond
open Vertex Block SoukupBlocks SoukupCancel
variable {Q:Type*} [PartialOrder Q] [Fintype Q]

def labelRel {n:ℕ} (p₀ p₁:Q) (σ₀:Fin n≃Block Q) (i j:Fin (2*n)):Prop :=
  rel p₀ p₁ (assemble false σ₀ i) (assemble false σ₀ j)

def BlockOrders (p:Q) (n:ℕ) := {σ:Fin n≃Block Q // blockOrderValid p σ}

omit [Fintype Q] [PartialOrder Q] in
theorem encoded_assemble {n:ℕ} (side:Bool) (σ σ₀:Fin n≃Block Q):
    (encodedPerm side σ σ₀).trans (assemble false σ₀)=assemble side σ := by
  apply Equiv.ext
  intro i
  simp [encodedPerm]

omit [Fintype Q] in
theorem encoded_survivor {n:ℕ} (p₀ p₁:Q) (σ₀:Fin n≃Block Q)
    (side:Bool) (σ:BlockOrders (leafAt p₀ p₁ side) n):
    encodedPerm side σ.val σ₀∈survivorSet (labelRel p₀ p₁ σ₀) := by
  classical
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_univ _,?_,?_⟩
  · have H:=assemble_valid p₀ p₁ side σ.val σ.property
    intro i j h
    apply H i j
    simpa [encodedPerm,labelRel] using h
  · intro k h
    apply h.1
    simp only [labelRel,encodedPerm,Equiv.trans_apply,Equiv.apply_symm_apply]
    rw [←pairEquiv_false,←pairEquiv_true,assemble_pair,assemble_pair]
    exact code_pair_rel p₀ p₁ side (σ.val k)

noncomputable def survivorMap {n:ℕ} (p₀ p₁:Q) (σ₀:Fin n≃Block Q)
    (z:Σ side:Bool,BlockOrders (leafAt p₀ p₁ side) n) :
    {π:Perm n // π∈survivorSet (labelRel p₀ p₁ σ₀)} :=
  ⟨encodedPerm z.1 z.2.val σ₀,encoded_survivor p₀ p₁ σ₀ z.1 z.2⟩

omit [Fintype Q] [PartialOrder Q] in
theorem assembly_inj {n:ℕ} {s t:Bool} {σ τ:Fin n≃Block Q}
    (h:assemble s σ=assemble t τ):s=t := by
  have H:=congrArg mateFrom h
  rw [assemble_mate,assemble_mate] at H
  cases s <;> cases t <;> try rfl
  all_goals
    have HH:=congrFun H (a:Vertex Q)
    simp [matching,plus,minus] at HH

omit [Fintype Q] in
theorem survivorMap_inj {n:ℕ} (p₀ p₁:Q) (σ₀:Fin n≃Block Q):
    Function.Injective (survivorMap p₀ p₁ σ₀) := by
  rintro ⟨s,σ⟩ ⟨t,τ⟩ h
  have H:=congrArg Subtype.val h
  change encodedPerm s σ.val σ₀=encodedPerm t τ.val σ₀ at H
  have HA:=congrArg (fun u=>Equiv.trans u (assemble false σ₀)) H
  change (encodedPerm s σ.val σ₀).trans (assemble false σ₀) = (encodedPerm t τ.val σ₀).trans (assemble false σ₀) at HA
  rw [encoded_assemble,encoded_assemble] at HA
  have Hst:=assembly_inj HA
  subst t
  congr 1
  apply Subtype.ext
  apply Equiv.ext
  intro k
  have HH:=congrArg (fun (u:Fin (2*n)≃Vertex Q)=>u (pairEquiv n (k,false))) HA
  change assemble s σ.val (pairEquiv n (k,false))=assemble s τ.val (pairEquiv n (k,false)) at HH
  rw [assemble_pair,assemble_pair] at HH
  exact congrArg Prod.fst ((code s).injective HH)

theorem survivorMap_surj {n:ℕ} (p₀ p₁:Q) (σ₀:Fin n≃Block Q)
    (hn:n=Fintype.card (Block Q)) [LocallyFiniteOrder Q]
    (hm₀:∀q,p₀≤q→q=p₀) (hm₁:∀q,p₁≤q→q=p₁):
    Function.Surjective (survivorMap p₀ p₁ σ₀) := by
  classical
  rintro ⟨π,hπ⟩
  have Hp:valid (labelRel p₀ p₁ σ₀) π ∧ ∀k,¬bad (labelRel p₀ p₁ σ₀) π k :=
    (Finset.mem_filter.mp hπ).2
  let γ:=π.trans (assemble false σ₀)
  have hv:orderValid p₀ p₁ γ:=Hp.1
  have hpair:∀k:Fin n,rel p₀ p₁ (γ (left k)) (γ (right k)) := by
    intro k
    by_contra hn
    have H:rel p₀ p₁ (γ (right k)) (γ (left k)):=by
      by_contra hn₂
      exact Hp.2 k ⟨hn,hn₂⟩
    have HH:=hv _ _ H
    change 2*k.val+1<2*k.val at HH
    omega
  obtain ⟨s,σ,hσ,hA⟩:=all_survivors_assembled p₀ p₁ γ hn hm₀ hm₁ hv hpair
  refine ⟨⟨s,σ,hσ⟩,?_⟩
  apply Subtype.ext
  apply Equiv.ext
  intro i
  change (assemble false σ₀).symm (assemble s σ i)=π i
  rw [hA]
  simp [γ]

noncomputable def survivorEquiv {n:ℕ} (p₀ p₁:Q) (σ₀:Fin n≃Block Q)
    (hn:n=Fintype.card (Block Q)) [LocallyFiniteOrder Q]
    (hm₀:∀q,p₀≤q→q=p₀) (hm₁:∀q,p₁≤q→q=p₁):
    (Σ side:Bool,BlockOrders (leafAt p₀ p₁ side) n) ≃
      {π:Perm n // π∈survivorSet (labelRel p₀ p₁ σ₀)} :=
  Equiv.ofBijective _ ⟨survivorMap_inj p₀ p₁ σ₀,survivorMap_surj p₀ p₁ σ₀ hn hm₀ hm₁⟩

end SoukupDiamond

#print axioms SoukupDiamond.encoded_assemble
#print axioms SoukupDiamond.encoded_survivor
#print axioms SoukupDiamond.assembly_inj
#print axioms SoukupDiamond.survivorMap_inj
#print axioms SoukupDiamond.survivorMap_surj
