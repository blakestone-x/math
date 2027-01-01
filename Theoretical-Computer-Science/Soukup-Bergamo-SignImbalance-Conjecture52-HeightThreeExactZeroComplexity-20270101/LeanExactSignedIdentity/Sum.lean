import Bijection
namespace SoukupDiamond
open Vertex Block SoukupBlocks SoukupCancel
open scoped BigOperators
variable {Q:Type*} [PartialOrder Q] [Fintype Q]

noncomputable instance blockOrdersFintype {p:Q} {n:ℕ}:Fintype (BlockOrders p n) := by
  classical
  unfold BlockOrders
  infer_instance

theorem signed_block_difference {n:ℕ} (p₀ p₁:Q) (σ₀:Fin n≃Block Q)
    (hn:n=Fintype.card (Block Q)) [LocallyFiniteOrder Q]
    (hm₀:∀q,p₀≤q→q=p₀) (hm₁:∀q,p₁≤q→q=p₁):
    (∑π∈validSet (labelRel p₀ p₁ σ₀),signInt π)=
      (Fintype.card (BlockOrders p₁ n):ℤ)-(Fintype.card (BlockOrders p₀ n):ℤ) := by
  classical
  rw [signed_domino_cancellation]
  let S:=survivorSet (labelRel p₀ p₁ σ₀)
  let e:=survivorEquiv p₀ p₁ σ₀ hn hm₀ hm₁
  change (∑π∈S,signInt π)=_
  rw [←Finset.sum_attach]
  change (∑π : {π:Perm n // π∈S},signInt π.val)=_
  rw [←Equiv.sum_comp e]
  rw [Fintype.sum_sigma,Fintype.sum_bool]
  change (∑x:BlockOrders p₀ n,signInt (encodedPerm true x.val σ₀))+
    (∑x:BlockOrders p₁ n,signInt (encodedPerm false x.val σ₀))=_
  simp only [encoded_plus_sign,encoded_minus_sign,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  ring

end SoukupDiamond
#print axioms SoukupDiamond.signed_block_difference
