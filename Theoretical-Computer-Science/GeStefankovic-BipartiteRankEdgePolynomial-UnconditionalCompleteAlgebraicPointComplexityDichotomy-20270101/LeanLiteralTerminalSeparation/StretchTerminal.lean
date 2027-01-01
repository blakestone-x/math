import StretchComp
namespace GeRank
open scoped BigOperators Matrix
open Matrix InterlaceGF2
attribute [local instance] Classical.propDecidable
variable {ι E:Type*} [Fintype ι] [DecidableEq ι] [Fintype E] [DecidableEq E]

noncomputable def constraintOfKernel (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool) (leaf:ι→Bool)
    (x:K (stretchMatrix u v l r leaf)):
    constrained (fullGraph u v huv l r) (pin u v l r leaf):=
  ⟨x.val,(kernel_stretch u v huv l r leaf x.val).1 x.property⟩

noncomputable def kernelOfPure (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool) (leaf:ι→Bool)
    (f:PureComp (fullGraph u v huv l r) (pin u v l r leaf)→F):K (stretchMatrix u v l r leaf):=
  ⟨((pureEquiv (fullGraph u v huv l r) (pin u v l r leaf)).symm f).val,
    (kernel_stretch u v huv l r leaf _).2 ((pureEquiv (fullGraph u v huv l r) (pin u v l r leaf)).symm f).property⟩

omit [Fintype E] [DecidableEq E] in
theorem kernel_same_component (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool) (leaf:ι→Bool)
    (x:K (stretchMatrix u v l r leaf)) (s t:ι)
    (h:(fullGraph u v huv l r).connectedComponentMk s=(fullGraph u v huv l r).connectedComponentMk t):
    x.val s=x.val t:=
  congrArg (compValue (fullGraph u v huv l r) (pin u v l r leaf) (constraintOfKernel u v huv l r leaf x)) h

omit [Fintype E] [DecidableEq E] in
theorem kernel_impure_zero (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool) (leaf:ι→Bool)
    (x:K (stretchMatrix u v l r leaf)) (s:ι)
    (h:¬pure (fullGraph u v huv l r) (pin u v l r leaf) ((fullGraph u v huv l r).connectedComponentMk s)):
    x.val s=0:=
  comp_not_pure_zero (fullGraph u v huv l r) (pin u v l r leaf) (constraintOfKernel u v huv l r leaf x) _ h

omit [Fintype E] [DecidableEq E] in
theorem kernel_pure_eval (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool) (leaf:ι→Bool)
    (f:PureComp (fullGraph u v huv l r) (pin u v l r leaf)→F) (s:ι)
    (h:pure (fullGraph u v huv l r) (pin u v l r leaf) ((fullGraph u v huv l r).connectedComponentMk s)):
    (kernelOfPure u v huv l r leaf f).val s=f ⟨_,h⟩:=by
  classical
  change fromPureComp (fullGraph u v huv l r) (pin u v l r leaf) f s=_
  unfold fromPureComp
  exact dif_pos h

theorem stretch_terminal_rank (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool) (leaf:ι→Bool)
    (s t:ι):
    let G:=fullGraph u v huv l r
    let B:=stretchMatrix u v l r leaf
    let P:=pin u v l r leaf
    (block (terminal s t) B).rank=2*B.rank+
      if G.connectedComponentMk s≠G.connectedComponentMk t ∧
        pure G P (G.connectedComponentMk s) ∧ pure G P (G.connectedComponentMk t) then 2 else 0:=by
  classical
  dsimp only
  let G:=fullGraph u v huv l r
  let B:=stretchMatrix u v l r leaf
  let P:=pin u v l r leaf
  change (block (terminal s t) B).rank=2*B.rank+if G.connectedComponentMk s≠G.connectedComponentMk t ∧ pure G P (G.connectedComponentMk s) ∧ pure G P (G.connectedComponentMk t) then 2 else 0
  by_cases h:G.connectedComponentMk s=G.connectedComponentMk t
  · rw [if_neg (fun hh=>hh.1 h),add_zero]
    exact terminal_rank_zero B s t (Or.inl fun x=>kernel_same_component u v huv l r leaf x s t h)
  · by_cases hs:pure G P (G.connectedComponentMk s)
    · by_cases ht:pure G P (G.connectedComponentMk t)
      · rw [if_pos ⟨h,hs,ht⟩]
        let a:PureComp G P:=⟨_,hs⟩
        let b:PureComp G P:=⟨_,ht⟩
        have hab:a≠b:=fun H=>h (congrArg Subtype.val H)
        let f:PureComp G P→F:=fun c=>if c=a then 1 else 0
        let g:PureComp G P→F:=fun c=>if c=b then 1 else 0
        apply terminal_rank_two B s t
        · refine ⟨kernelOfPure u v huv l r leaf f,?_,?_⟩
          · rw [kernel_pure_eval u v huv l r leaf f s hs]
            simp [f,a,G]
          · rw [kernel_pure_eval u v huv l r leaf f t ht]
            change f b=0
            simp [f,hab.symm]
        · refine ⟨kernelOfPure u v huv l r leaf g,?_,?_⟩
          · rw [kernel_pure_eval u v huv l r leaf g s hs]
            change g a=0
            simp [g,hab]
          · rw [kernel_pure_eval u v huv l r leaf g t ht]
            simp [g,b,G]
      · rw [if_neg (fun hh=>ht hh.2.2),add_zero]
        exact terminal_rank_zero B s t (Or.inr (Or.inr fun x=>kernel_impure_zero u v huv l r leaf x t ht))
    · rw [if_neg (fun hh=>hs hh.2.1),add_zero]
      exact terminal_rank_zero B s t (Or.inr (Or.inl fun x=>kernel_impure_zero u v huv l r leaf x s hs))

end GeRank
#print axioms GeRank.kernel_same_component
#print axioms GeRank.kernel_impure_zero
#print axioms GeRank.kernel_pure_eval
#print axioms GeRank.stretch_terminal_rank
