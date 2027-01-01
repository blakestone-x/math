import EdgeLabels
namespace GeRank
open scoped BigOperators Matrix
open Matrix InterlaceGF2
variable {ι E:Type*} [Fintype ι] [DecidableEq ι] [Fintype E] [DecidableEq E]

abbrev Spanning (u v:E→ι) (s t:ι):={H:SimpleGraph (Vertex ι E) // H≤saturatedGraph u v s t}

noncomputable def literalRankEdge {R:Type*} [Field R] [CharZero R] (u v:E→ι) (huv:∀e,u e≠v e)
    (s t:ι) (hst:s≠t) (x:R):R:=by
  classical
  letI:Fintype (Spanning u v s t):=Fintype.ofEquiv (Data ι E) (spanningSelectionEquiv u v huv s t hst)
  exact ∑H:Spanning u v s t,(-1:R)^Nat.card H.val.edgeSet*x^(H.val.adjMatrix F).rank

theorem literalRankEdge_eq {R:Type*} [Field R] [CharZero R] (u v:E→ι) (huv:∀e,u e≠v e)
    (s t:ι) (hst:s≠t) (x:R):
    literalRankEdge u v huv s t hst x=ordinaryEval u v s t x:=by
  classical
  let E':=spanningSelectionEquiv u v huv s t hst
  letI:Fintype (Spanning u v s t):=Fintype.ofEquiv (Data ι E) E'
  let f:Spanning u v s t→R:=fun H=>(-1:R)^Nat.card H.val.edgeSet*x^(H.val.adjMatrix F).rank
  have HE:literalRankEdge u v huv s t hst x=∑p:Data ι E,f (E' p):=by
    unfold literalRankEdge
    exact (Equiv.sum_comp E' f).symm
  rw [HE]
  unfold ordinaryEval
  simp_rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro l _
  apply Finset.sum_congr rfl
  intro r _
  apply Finset.sum_congr rfl
  intro leaf _
  apply Finset.sum_congr rfl
  intro b _
  let p:Data ι E:=(l,r,leaf,b)
  have Hsign:=sign_edge_count u v huv s t hst p
  change (-1:R)^Nat.card (chosenGraph u v s t p).edgeSet*
    x^((chosenGraph u v s t p).adjMatrix F).rank=
    ((signSel l*signSel r*signSel leaf*signBit b:ℚ):R)*
    x^((stretchGraph u v l r leaf s t b).adjMatrix F).rank
  change signSel l*signSel r*signSel leaf*signBit b=(-1:ℚ)^Nat.card (chosenGraph u v s t p).edgeSet at Hsign
  rw [Hsign]
  push_cast
  have HA:(chosenGraph u v s t p).adjMatrix F=(stretchGraph u v l r leaf s t b).adjMatrix F:=by
    ext i j
    rw [SimpleGraph.adjMatrix_apply,SimpleGraph.adjMatrix_apply]
    simp only [chosenGraph,p]
    split_ifs <;> rfl
  rw [HA]

theorem literal_terminal_separation {R:Type*} [Field R] [CharZero R] (u v:E→ι) (huv:∀e,u e≠v e)
    (s t:ι) (hst:s≠t) (x:R) (hx:x^2=(1:R)/2):
    literalRankEdge u v huv s t hst x=2*((1:R)/2)^Fintype.card ι*(separationCount u v huv s t:R):=by
  rw [literalRankEdge_eq,ordinary_terminal_separation u v huv s t x hx]

end GeRank
#print axioms GeRank.literalRankEdge_eq
#print axioms GeRank.literal_terminal_separation
