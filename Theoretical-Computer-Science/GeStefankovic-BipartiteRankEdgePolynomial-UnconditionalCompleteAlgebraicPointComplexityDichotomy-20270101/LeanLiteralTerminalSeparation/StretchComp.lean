import TerminalRank
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
namespace GeRank
open scoped BigOperators Matrix
open Matrix InterlaceGF2
variable {ι E:Type*} [Fintype ι] [DecidableEq ι] [Fintype E] [DecidableEq E]

def fullGraph (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool):SimpleGraph ι where
  Adj i j:=∃e,l e=true ∧ r e=true ∧ ((u e=i ∧ v e=j)∨(u e=j ∧ v e=i))
  symm:=by
    rintro i j ⟨e,hl,hr,h|h⟩
    · exact ⟨e,hl,hr,Or.inr h⟩
    · exact ⟨e,hl,hr,Or.inl h⟩
  loopless:=⟨by
    intro i
    rintro ⟨e,_,_,⟨h1,h2⟩|⟨h1,h2⟩⟩ <;> exact huv e (h1.trans h2.symm)⟩

def pin (u v:E→ι) (l r:E→Bool) (leaf:ι→Bool) (i:ι):Prop:=
  leaf i=true ∨ ∃e,(l e=true ∧ r e=false ∧ u e=i)∨(l e=false ∧ r e=true ∧ v e=i)

def col (u v:E→ι) (l r:E→Bool) (leaf:ι→Bool):
    E⊕ι→(ι→F)
  | Sum.inl e=>(if l e=true then Pi.single (u e) 1 else 0)+(if r e=true then Pi.single (v e) 1 else 0)
  | Sum.inr i=>if leaf i=true then Pi.single i 1 else 0

def stretchMatrix (u v:E→ι) (l r:E→Bool) (leaf:ι→Bool):Matrix ι (E⊕ι) F:=
  fun i c=> col u v l r leaf c i

omit [Fintype E] [DecidableEq E] in
theorem transpose_left (u v:E→ι) (l r:E→Bool) (leaf:ι→Bool) (x:ι→F) (e:E):
    ((stretchMatrix u v l r leaf)ᵀ*ᵥx) (Sum.inl e)=
      (if l e=true then x (u e) else 0)+(if r e=true then x (v e) else 0):=by
  change ((col u v l r leaf (Sum.inl e))⬝ᵥx)=_
  unfold col
  cases hl:l e <;> cases hr:r e <;> simp [hl,hr,add_dotProduct,dotProduct_comm (Pi.single (u e) 1) x,dotProduct_comm (Pi.single (v e) 1) x ]

omit [Fintype E] [DecidableEq E] in
theorem transpose_leaf (u v:E→ι) (l r:E→Bool) (leaf:ι→Bool) (x:ι→F) (i:ι):
    ((stretchMatrix u v l r leaf)ᵀ*ᵥx) (Sum.inr i)=if leaf i=true then x i else 0:=by
  change ((col u v l r leaf (Sum.inr i))⬝ᵥx)=_
  unfold col
  cases h:leaf i <;> simp [h,dotProduct_comm (Pi.single i 1) x ]

omit [Fintype E] [DecidableEq E] in
theorem kernel_stretch (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool) (leaf:ι→Bool) (x:ι→F):
    (stretchMatrix u v l r leaf)ᵀ*ᵥx=0 ↔
    (∀i j,(fullGraph u v huv l r).Adj i j→x i=x j) ∧ (∀i,pin u v l r leaf i→x i=0):=by
  constructor
  · intro h
    constructor
    · intro i j
      rintro ⟨e,hl,hr,hij|hij⟩
      · obtain ⟨rfl,rfl⟩:=hij
        have H:=congrFun h (Sum.inl e)
        rw [transpose_left,hl,hr] at H
        have H':x (u e)+x (v e)=0:=by simpa using H
        exact (eq_neg_of_add_eq_zero_left H').trans (bit_neg _)
      · obtain ⟨rfl,rfl⟩:=hij
        have H:=congrFun h (Sum.inl e)
        rw [transpose_left,hl,hr] at H
        have H':x (u e)+x (v e)=0:=by simpa using H
        exact ((eq_neg_of_add_eq_zero_left H').trans (bit_neg _)).symm
    · intro i
      rintro (hl|⟨e,hh|hh⟩)
      · have H:=congrFun h (Sum.inr i)
        rw [transpose_leaf,hl] at H
        simpa using H
      · obtain ⟨hl,hr,rfl⟩:=hh
        have H:=congrFun h (Sum.inl e)
        rw [transpose_left,hl,hr] at H
        simpa using H
      · obtain ⟨hl,hr,rfl⟩:=hh
        have H:=congrFun h (Sum.inl e)
        rw [transpose_left,hl,hr] at H
        simpa using H
  · rintro ⟨ha,hp⟩
    funext c
    cases c with
    | inr i=>
      rw [transpose_leaf]
      cases h:leaf i
      · simp
      · exact (if_pos rfl).trans (hp i (Or.inl h))
    | inl e=>
      rw [transpose_left]
      cases hl:l e <;> cases hr:r e
      · simp
      · simp [hp (v e) (Or.inr ⟨e,Or.inr ⟨hl,hr,rfl⟩⟩)]
      · simp [hp (u e) (Or.inr ⟨e,Or.inl ⟨hl,hr,rfl⟩⟩)]
      · have hh:=ha (u e) (v e) ⟨e,hl,hr,Or.inl ⟨rfl,rfl⟩⟩
        simp [hh,bit_add_self]

def pure (G:SimpleGraph ι) (P:ι→Prop) (c:G.ConnectedComponent):Prop:=
  ¬∃i,G.connectedComponentMk i=c ∧ P i

abbrev PureComp (G:SimpleGraph ι) (P:ι→Prop):= {c:G.ConnectedComponent // pure G P c}
noncomputable instance (G:SimpleGraph ι) (P:ι→Prop):Fintype (PureComp G P):=by
  classical
  unfold PureComp
  infer_instance

def constrained (G:SimpleGraph ι) (P:ι→Prop) :=
  {x:ι→F // (∀i j,G.Adj i j→x i=x j) ∧ (∀i,P i→x i=0)}

noncomputable instance (G:SimpleGraph ι) (P:ι→Prop):Fintype (constrained G P):=by
  classical
  unfold constrained
  infer_instance

def compValue (G:SimpleGraph ι) (P:ι→Prop) (x:constrained G P):G.ConnectedComponent→F :=
  Quot.lift x.val (by
    intro i j hr
    obtain ⟨p⟩:=hr
    induction p with
    | nil=>rfl
    | cons e _ ih=>exact (x.property.1 _ _ e).trans ih)

omit [Fintype ι] [DecidableEq ι] in
theorem comp_not_pure_zero (G:SimpleGraph ι) (P:ι→Prop) (x:constrained G P) (c:G.ConnectedComponent)
    (h:¬pure G P c):compValue G P x c=0:=by
  classical
  unfold pure at h
  push Not at h
  obtain ⟨i,hi,hp⟩:=h
  subst c
  exact x.property.2 i hp

noncomputable def fromPureComp (G:SimpleGraph ι) (P:ι→Prop) (f:PureComp G P→F):ι→F:=by
  classical
  exact fun i=>if h:pure G P (G.connectedComponentMk i) then f ⟨_,h⟩ else 0

omit [Fintype ι] [DecidableEq ι] in
theorem fromPureComp_const (G:SimpleGraph ι) (P:ι→Prop) (f:PureComp G P→F) (i j:ι)
    (h:G.connectedComponentMk i=G.connectedComponentMk j):
    fromPureComp G P f i=fromPureComp G P f j:=by
  classical
  unfold fromPureComp
  rw [h]

omit [Fintype ι] [DecidableEq ι] in
theorem fromPureComp_pinned (G:SimpleGraph ι) (P:ι→Prop) (f:PureComp G P→F) (i:ι) (h:P i):
    fromPureComp G P f i=0:=by
  classical
  unfold fromPureComp
  exact dif_neg (fun hpur=>hpur ⟨i,rfl,h⟩)

noncomputable def pureEquiv (G:SimpleGraph ι) (P:ι→Prop):
    constrained G P≃(PureComp G P→F) where
  toFun x c:=compValue G P x c.val
  invFun f:=⟨fromPureComp G P f,fun i j h=>fromPureComp_const G P f i j (SimpleGraph.ConnectedComponent.connectedComponentMk_eq_of_adj h),fromPureComp_pinned G P f⟩
  left_inv x:=by
    classical
    apply Subtype.ext
    funext i
    by_cases h:pure G P (G.connectedComponentMk i)
    · change fromPureComp G P (fun c=>compValue G P x c.val) i=x.val i
      unfold fromPureComp
      rw [dif_pos h]
      rfl
    · have hz:=comp_not_pure_zero G P x _ h
      change x.val i=0 at hz
      simp [fromPureComp,h,hz]
  right_inv f:=by
    classical
    funext c
    rcases c with ⟨c,hc⟩
    obtain ⟨i,hi⟩:=Quot.exists_rep c
    change G.connectedComponentMk i=c at hi
    subst c
    change fromPureComp G P f i=f ⟨G.connectedComponentMk i,hc⟩
    unfold fromPureComp
    exact dif_pos hc

noncomputable def stretchKernelEquiv (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool) (leaf:ι→Bool):
    K (stretchMatrix u v l r leaf)≃(PureComp (fullGraph u v huv l r) (pin u v l r leaf)→F):=
  (Equiv.subtypeEquivRight (fun x=>by rw [LinearMap.mem_ker,Matrix.mulVecLin_apply]; exact kernel_stretch u v huv l r leaf x)).trans
    (pureEquiv (fullGraph u v huv l r) (pin u v l r leaf))

omit [DecidableEq E] in
theorem stretch_rank (u v:E→ι) (huv:∀e,u e≠v e) (l r:E→Bool) (leaf:ι→Bool):
    (stretchMatrix u v l r leaf).rank=Fintype.card ι-Fintype.card (PureComp (fullGraph u v huv l r) (pin u v l r leaf)):=by
  classical
  let B:=stretchMatrix u v l r leaf
  have HE:=Fintype.card_congr (stretchKernelEquiv u v huv l r leaf)
  have HK:Fintype.card (K B)=2^(Fintype.card ι-B.rank):=by
    have H:=Module.card_eq_pow_finrank (K:=F) (V:=K B)
    rw [ZMod.card] at H
    have H1:=LinearMap.finrank_range_add_finrank_ker Bᵀ.mulVecLin
    change Bᵀ.rank+Module.finrank F (K B)=Module.finrank F (ι→F) at H1
    rw [Matrix.rank_transpose,Module.finrank_pi] at H1
    rw [H]
    congr 1
    omega
  change Fintype.card (K B)=_ at HE
  rw [HK,Fintype.card_fun,ZMod.card] at HE
  have h:=Nat.pow_right_injective (by decide:1<2) HE
  have hb:=B.rank_le_card_height
  change B.rank=Fintype.card ι-Fintype.card (PureComp (fullGraph u v huv l r) (pin u v l r leaf))
  omega

end GeRank
#print axioms GeRank.transpose_left
#print axioms GeRank.transpose_leaf
#print axioms GeRank.kernel_stretch
#print axioms GeRank.comp_not_pure_zero
#print axioms GeRank.fromPureComp_const
#print axioms GeRank.fromPureComp_pinned
#print axioms GeRank.stretch_rank
