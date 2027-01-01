import StretchTerminal
namespace GeRank
open scoped BigOperators Matrix
open Matrix InterlaceGF2
variable {ι κ E:Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]
  [Fintype E] [DecidableEq E]

noncomputable instance (B:Matrix ι κ F):Fintype (K B):=Fintype.ofFinite _

abbrev Both (B:Matrix ι κ F) (s t:ι):={x:K B // x.val s=1 ∧ x.val t=1}

noncomputable instance (B:Matrix ι κ F) (s t:ι):Fintype (Both B s t):=Fintype.ofFinite _

theorem bit_translate (x:F):x+(1+x)=1:=by rw [add_comm 1 x,←add_assoc,bit_add_self,zero_add]

omit [DecidableEq ι] [Fintype κ] [DecidableEq κ] in
theorem K_translate_twice (B:Matrix ι κ F) (x a b:K B):x+a+b+a+b=x:=by
  apply Subtype.ext
  funext i
  change x.val i+a.val i+b.val i+a.val i+b.val i=x.val i
  calc
    _=x.val i+(a.val i+a.val i)+(b.val i+b.val i):=by abel
    _=_:=by simp [bit_add_self]

noncomputable def bothEquiv (B:Matrix ι κ F) (s t:ι)
    (x y:K B) (hxs:x.val s=1) (hxt:x.val t=0) (hys:y.val s=0) (hyt:y.val t=1):
    K B≃Both B s t×(F×F) where
  toFun z:=⟨⟨z+(1+z.val s) • x+(1+z.val t) • y,by
    constructor
    · change z.val s+(1+z.val s)*x.val s+(1+z.val t)*y.val s=1
      rw [hxs,hys,mul_one,mul_zero,add_zero,bit_translate]
    · change z.val t+(1+z.val s)*x.val t+(1+z.val t)*y.val t=1
      rw [hxt,hyt,mul_zero,mul_one,add_zero,bit_translate]⟩,(z.val s,z.val t)⟩
  invFun p:=p.1.val+(1+p.2.1) • x+(1+p.2.2) • y
  left_inv z:=K_translate_twice B z ((1+z.val s) • x) ((1+z.val t) • y)
  right_inv p:=by
    have hs:(p.1.val+(1+p.2.1) • x+(1+p.2.2) • y:K B).val s=p.2.1:=by
      change p.1.val.val s+(1+p.2.1)*x.val s+(1+p.2.2)*y.val s=p.2.1
      rw [p.1.property.1,hxs,hys,mul_one,mul_zero,add_zero,←add_assoc,bit_add_self,zero_add]
    have ht:(p.1.val+(1+p.2.1) • x+(1+p.2.2) • y:K B).val t=p.2.2:=by
      change p.1.val.val t+(1+p.2.1)*x.val t+(1+p.2.2)*y.val t=p.2.2
      rw [p.1.property.2,hxt,hyt,mul_zero,mul_one,add_zero,←add_assoc,bit_add_self,zero_add]
    apply Prod.ext
    · apply Subtype.ext
      change p.1.val+(1+p.2.1) • x+(1+p.2.2) • y+
        (1+(p.1.val+(1+p.2.1) • x+(1+p.2.2) • y:K B).val s) • x+
        (1+(p.1.val+(1+p.2.1) • x+(1+p.2.2) • y:K B).val t) • y=p.1.val
      rw [hs,ht]
      exact K_translate_twice B _ _ _
    · exact Prod.ext hs ht

omit [DecidableEq ι] [Fintype κ] [DecidableEq κ] in
theorem both_card (B:Matrix ι κ F) (s t:ι)
    (h0:∃x:K B,x.val s=1 ∧ x.val t=0)
    (h1:∃x:K B,x.val s=0 ∧ x.val t=1):
    Fintype.card (K B)=4*Fintype.card (Both B s t):=by
  classical
  obtain ⟨x,hxs,hxt⟩:=h0
  obtain ⟨y,hys,hyt⟩:=h1
  rw [Fintype.card_congr (bothEquiv B s t x y hxs hxt hys hyt),Fintype.card_prod,Fintype.card_prod,ZMod.card]
  omega

omit [DecidableEq κ] in
theorem kernelSize (B:Matrix ι κ F):
    Fintype.card (K B)=2^(Fintype.card ι-B.rank):=by
  classical
  let e:K B≃{x:ι→F // Bᵀ*ᵥx=0}:=Equiv.subtypeEquivRight (fun x=>by rw [LinearMap.mem_ker,Matrix.mulVecLin_apply])
  rw [Fintype.card_congr e,rect_kernel_card,Matrix.rank_transpose]

noncomputable def bothRawEquiv (B:Matrix ι κ F) (s t:ι):
    Both B s t≃{x:ι→F // Bᵀ*ᵥx=0 ∧ x s=1 ∧ x t=1} where
  toFun x:=⟨x.val.val,x.val.property,x.property⟩
  invFun x:=⟨⟨x.val,x.property.1⟩,x.property.2⟩
  left_inv _:=Subtype.ext (Subtype.ext rfl)
  right_inv _:=Subtype.ext rfl

omit [Fintype E] [DecidableEq E] in
theorem stretch_pure_independent (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool) (leaf:ι→Bool)
    (s t:ι)
    (h:(fullGraph u v huv l r).connectedComponentMk s≠(fullGraph u v huv l r).connectedComponentMk t)
    (hs:pure (fullGraph u v huv l r) (pin u v l r leaf) ((fullGraph u v huv l r).connectedComponentMk s))
    (ht:pure (fullGraph u v huv l r) (pin u v l r leaf) ((fullGraph u v huv l r).connectedComponentMk t)):
    (∃x:K (stretchMatrix u v l r leaf),x.val s=1 ∧ x.val t=0) ∧
    (∃x:K (stretchMatrix u v l r leaf),x.val s=0 ∧ x.val t=1):=by
  classical
  let G:=fullGraph u v huv l r
  let P:=pin u v l r leaf
  let a:PureComp G P:=⟨_,hs⟩
  let b:PureComp G P:=⟨_,ht⟩
  have hab:a≠b:=fun H=>h (congrArg Subtype.val H)
  let f:PureComp G P→F:=fun c=>if c=a then 1 else 0
  let g:PureComp G P→F:=fun c=>if c=b then 1 else 0
  constructor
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

end GeRank
#print axioms GeRank.bit_translate
#print axioms GeRank.both_card
#print axioms GeRank.kernelSize
#print axioms GeRank.stretch_pure_independent
