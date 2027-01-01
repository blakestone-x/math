import TerminalSum
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
namespace GeRank
open scoped BigOperators Matrix
open Matrix InterlaceGF2
variable {ι E:Type*} [Fintype ι] [DecidableEq ι] [Fintype E] [DecidableEq E]

omit [Fintype ι] in
theorem terminal_symm (s t:ι):(terminal s t)ᵀ=terminal s t:=by
  ext i j
  change (Pi.single s (1:F):ι→F) j*(Pi.single t (1:F):ι→F) i+(Pi.single t (1:F):ι→F) j*(Pi.single s (1:F):ι→F) i=
    (Pi.single s (1:F):ι→F) i*(Pi.single t (1:F):ι→F) j+(Pi.single t (1:F):ι→F) i*(Pi.single s (1:F):ι→F) j
  ring

omit [Fintype ι] in
theorem terminal_diag (s t i:ι):terminal s t i i=0:=by
  change (Pi.single s (1:F):ι→F) i*(Pi.single t (1:F):ι→F) i+(Pi.single t (1:F):ι→F) i*(Pi.single s (1:F):ι→F) i=0
  rw [mul_comm ((Pi.single t (1:F):ι→F) i),bit_add_self]

omit [Fintype ι] in
theorem rowSwitch_symm (s t:ι) (b:Bool):(rowSwitch s t b)ᵀ=rowSwitch s t b:=by
  cases b <;> simp [rowSwitch,terminal_symm]
omit [Fintype ι] in
theorem rowSwitch_diag (s t i:ι) (b:Bool):rowSwitch s t b i i=0:=by
  cases b <;> simp [rowSwitch,terminal_diag]

omit [Fintype ι] [DecidableEq ι] in
theorem block_symmetric {κ:Type*} [Fintype κ] [DecidableEq κ]
    (A:Matrix ι ι F) (B:Matrix ι κ F) (h:Aᵀ=A):(block A B)ᵀ=block A B:=by
  unfold block
  rw [Matrix.fromBlocks_transpose,transpose_transpose,Matrix.transpose_zero,h]

omit [Fintype ι] [DecidableEq ι] in
theorem block_diagonal {κ:Type*} [Fintype κ] [DecidableEq κ]
    (A:Matrix ι ι F) (B:Matrix ι κ F) (h:∀i,A i i=0) (i:ι⊕κ):block A B i i=0:=by
  cases i <;> simp [block,h,Matrix.fromBlocks_apply₁₁,Matrix.fromBlocks_apply₂₂]

theorem switch_rank_even (u v:E→ι) (l r:E→Bool) (leaf:ι→Bool) (s t:ι) (b:Bool):
    Even (block (rowSwitch s t b) (stretchMatrix u v l r leaf)).rank:=
  alternating_rank_even _ (block_symmetric _ _ (rowSwitch_symm s t b)) (block_diagonal _ _ (fun i=>rowSwitch_diag s t i b))

def selectedGraph {τ:Type*} (M:Matrix τ τ F) (hs:Mᵀ=M) (hd:∀i,M i i=0):SimpleGraph τ where
  Adj i j:=M i j=1
  symm:=by
    intro i j h
    have H:=congrFun (congrFun hs i) j
    exact H.trans h
  loopless:=⟨by intro i h; exact zero_ne_one ((hd i).symm.trans h)⟩

instance selectedGraph_dec {τ:Type*} (M:Matrix τ τ F) (hs:Mᵀ=M) (hd:∀i,M i i=0):
    DecidableRel (selectedGraph M hs hd).Adj:=by intro i j; change Decidable (M i j=1); infer_instance

theorem selectedGraph_matrix {τ:Type*} (M:Matrix τ τ F) (hs:Mᵀ=M) (hd:∀i,M i i=0):
    (selectedGraph M hs hd).adjMatrix F=M:=by
  ext i j
  rw [SimpleGraph.adjMatrix_apply]
  rcases bit_cases (M i j) with h|h <;> simp [selectedGraph,h]

def stretchGraph (u v:E→ι) (l r:E→Bool) (leaf:ι→Bool) (s t:ι) (b:Bool):SimpleGraph (ι⊕(E⊕ι)):=
  let M:=block (rowSwitch s t b) (stretchMatrix u v l r leaf)
  selectedGraph M (block_symmetric _ _ (rowSwitch_symm s t b)) (block_diagonal _ _ (fun i=>rowSwitch_diag s t i b))

instance stretchGraph_dec (u v:E→ι) (l r:E→Bool) (leaf:ι→Bool) (s t:ι) (b:Bool):
    DecidableRel (stretchGraph u v l r leaf s t b).Adj:=by unfold stretchGraph; infer_instance

theorem stretchGraph_adjMatrix (u v:E→ι) (l r:E→Bool) (leaf:ι→Bool) (s t:ι) (b:Bool):
    (stretchGraph u v l r leaf s t b).adjMatrix F=block (rowSwitch s t b) (stretchMatrix u v l r leaf):=
  selectedGraph_matrix _ (block_symmetric _ _ (rowSwitch_symm s t b)) (block_diagonal _ _ (fun i=>rowSwitch_diag s t i b))

noncomputable def ordinaryEval {R:Type*} [Field R] [CharZero R] (u v:E→ι) (s t:ι) (x:R):R:=
  ∑l:E→Bool,∑r:E→Bool,∑leaf:ι→Bool,∑b:Bool,
    ((signSel l*signSel r*signSel leaf*signBit b:ℚ):R)*x^((stretchGraph u v l r leaf s t b).adjMatrix F).rank

theorem ordinaryEval_cast {R:Type*} [Field R] [CharZero R] (u v:E→ι) (s t:ι) (x:R)
    (hx:x^2=(1:R)/2):
    ordinaryEval u v s t x=(exceptionalSum u v s t:R):=by
  classical
  unfold ordinaryEval exceptionalSum
  push_cast
  apply Finset.sum_congr rfl
  intro l _
  apply Finset.sum_congr rfl
  intro r _
  apply Finset.sum_congr rfl
  intro leaf _
  apply Finset.sum_congr rfl
  intro b _
  rw [stretchGraph_adjMatrix]
  have he:=switch_rank_even u v l r leaf s t b
  obtain ⟨k,hk⟩:=he
  rw [show (block (rowSwitch s t b) (stretchMatrix u v l r leaf)).rank=2*k by omega,pow_mul,hx]
  simp [half]

theorem ordinary_terminal_separation {R:Type*} [Field R] [CharZero R] (u v:E→ι) (huv:∀e,u e≠v e)
    (s t:ι) (x:R) (hx:x^2=(1:R)/2):
    ordinaryEval u v s t x=2*((1:R)/2)^Fintype.card ι*(separationCount u v huv s t:R):=by
  rw [ordinaryEval_cast u v s t x hx,exceptional_terminal_separation u v huv s t]
  norm_num [half]

end GeRank
#print axioms GeRank.terminal_symm
#print axioms GeRank.terminal_diag
#print axioms GeRank.switch_rank_even
#print axioms GeRank.stretchGraph_adjMatrix
#print axioms GeRank.ordinaryEval_cast
#print axioms GeRank.ordinary_terminal_separation
