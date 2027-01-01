import DiagonalEval
import Mathlib.Data.Matrix.Block
namespace InterlaceGF2
open scoped BigOperators Matrix
open Matrix
variable {ι κ:Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

def block (D:Matrix ι ι F) (C:Matrix κ κ F) (e:ι→F) (b:κ→F):Matrix (ι⊕κ) (ι⊕κ) F :=
  fromBlocks D (vecMulVec e b) (vecMulVec b e) C

def BlockKer (D:Matrix ι ι F) (C:Matrix κ κ F) (e:ι→F) (b:κ→F) :=
  {p:(ι→F)×(κ→F) // D*ᵥp.1+(b⬝ᵥp.2) • e=0 ∧ C*ᵥp.2+(e⬝ᵥp.1) • b=0}

noncomputable instance blockKerFintype (D:Matrix ι ι F) (C:Matrix κ κ F) (e:ι→F) (b:κ→F):
    Fintype (BlockKer D C e b):=by
  classical
  unfold BlockKer
  infer_instance

omit [DecidableEq ι] [DecidableEq κ] in
theorem block_mulVec (D:Matrix ι ι F) (C:Matrix κ κ F) (e:ι→F) (b:κ→F) (x:ι→F) (y:κ→F):
    block D C e b *ᵥ Sum.elim x y=Sum.elim (D*ᵥx+(b⬝ᵥy) • e) (C*ᵥy+(e⬝ᵥx) • b) := by
  rw [block,Matrix.fromBlocks_mulVec]
  simp only [Function.comp_def,Sum.elim_inl,Sum.elim_inr,Matrix.vecMulVec_mulVec]
  have h1:MulOpposite.op (b⬝ᵥy) • e = (b⬝ᵥy) • e:=by funext i; exact mul_comm _ _
  have h2:MulOpposite.op (e⬝ᵥx) • b = (e⬝ᵥx) • b:=by funext i; exact mul_comm _ _
  rw [h1,h2,add_comm (C*ᵥy)]

noncomputable def blockKerEquiv (D:Matrix ι ι F) (C:Matrix κ κ F) (e:ι→F) (b:κ→F):
    {x:ι⊕κ→F // block D C e b *ᵥx=0} ≃ BlockKer D C e b := by
  let E:=Equiv.sumArrowEquivProdArrow ι κ F
  apply Equiv.subtypeEquiv E
  intro x
  change block D C e b *ᵥx=0 ↔ D*ᵥ(E x).1+(b⬝ᵥ(E x).2) • e=0 ∧ C*ᵥ(E x).2+(e⬝ᵥ(E x).1) • b=0
  have H:Sum.elim (E x).1 (E x).2=x:=E.symm_apply_apply x
  conv_lhs=> rw [←H,block_mulVec]
  constructor
  · intro he
    exact ⟨funext fun i=>congrFun he (Sum.inl i),funext fun j=>congrFun he (Sum.inr j)⟩
  · rintro ⟨h1,h2⟩
    rw [h1,h2]
    funext i
    cases i <;> rfl

theorem blockKer_card (D:Matrix ι ι F) (C:Matrix κ κ F) (e:ι→F) (b:κ→F):
    Fintype.card (BlockKer D C e b)=2^(Fintype.card ι+Fintype.card κ-(block D C e b).rank) := by
  classical
  rw [←Fintype.card_congr (blockKerEquiv D C e b),kernel_card,Fintype.card_sum]

def weightedUpdate (C:Matrix κ κ F) (b:κ→F) (η:F):Matrix κ κ F :=
  C+η • vecMulVec b b

omit [DecidableEq κ] in
theorem weightedUpdate_mulVec (C:Matrix κ κ F) (b:κ→F) (η:F) (y:κ→F):
    weightedUpdate C b η*ᵥy=C*ᵥy+(η*(b⬝ᵥy)) • b:=by
  rcases bit_cases η with rfl|rfl
  · simp [weightedUpdate]
  · simp only [weightedUpdate,one_smul,one_mul]
    exact update_mulVec C b y

noncomputable def blockRangeEquiv (D:Matrix ι ι F) (C:Matrix κ κ F) (hD:Dᵀ=D)
    (e z:ι→F) (b:κ→F) (hz:D*ᵥz=e):
    BlockKer D C e b ≃ {x:ι→F // D*ᵥx=0}×{y:κ→F // weightedUpdate C b (e⬝ᵥz)*ᵥy=0} where
  toFun p:=by
    have h1:=p.property.1
    have h2:=p.property.2
    have hx:D*ᵥ(p.val.1+(b⬝ᵥp.val.2) • z)=0:=by rw [Matrix.mulVec_add,Matrix.mulVec_smul,hz]; exact h1
    have H:= (image_iff_orthogonal D hD e).1 ⟨z,hz⟩ _ hx
    rw [dotProduct_add,dotProduct_smul,smul_eq_mul] at H
    have He:e⬝ᵥp.val.1=(b⬝ᵥp.val.2)*(e⬝ᵥz):=by rw [←neg_eq_of_add_eq_zero_right H,bit_neg]
    refine ⟨⟨_,hx⟩,⟨p.val.2,?_⟩⟩
    rw [weightedUpdate_mulVec,mul_comm (e⬝ᵥz),←He]
    exact h2
  invFun p:=by
    have h1:=p.1.property
    have h2:=p.2.property
    rw [weightedUpdate_mulVec] at h2
    refine ⟨(p.1.val+(b⬝ᵥp.2.val) • z,p.2.val),?_,?_⟩
    · change D*ᵥ(p.1.val+(b⬝ᵥp.2.val) • z)+(b⬝ᵥp.2.val) • e=0
      rw [Matrix.mulVec_add,Matrix.mulVec_smul,h1,hz,zero_add,vec_add_self]
    · change C*ᵥp.2.val+(e⬝ᵥ(p.1.val+(b⬝ᵥp.2.val) • z)) • b=0
      rw [dotProduct_add,dotProduct_smul,smul_eq_mul,(image_iff_orthogonal D hD e).1 ⟨z,hz⟩ _ h1,zero_add,mul_comm (b⬝ᵥp.2.val)]
      exact h2
  left_inv p:=Subtype.ext (Prod.ext (by change p.val.1+(b⬝ᵥp.val.2) • z+(b⬝ᵥp.val.2) • z=p.val.1; rw [add_assoc,vec_add_self,add_zero]) rfl)
  right_inv p:=Prod.ext (Subtype.ext (by change p.1.val+(b⬝ᵥp.2.val) • z+(b⬝ᵥp.2.val) • z=p.1.val; rw [add_assoc,vec_add_self,add_zero])) (Subtype.ext rfl)

theorem block_rank_in_range (D:Matrix ι ι F) (C:Matrix κ κ F) (hD:Dᵀ=D)
    (e z:ι→F) (b:κ→F) (hz:D*ᵥz=e):
    (block D C e b).rank=D.rank+(weightedUpdate C b (e⬝ᵥz)).rank := by
  classical
  have H:=Fintype.card_congr (blockRangeEquiv D C hD e z b hz)
  rw [Fintype.card_prod,blockKer_card,kernel_card,kernel_card,←pow_add] at H
  have HE:=Nat.pow_right_injective (by decide:1<2) H
  have h1:=D.rank_le_card_width
  have h2:=(weightedUpdate C b (e⬝ᵥz)).rank_le_card_width
  have h3:=(block D C e b).rank_le_card_width
  rw [Fintype.card_sum] at h3
  omega

theorem block_rank_eta_zero (D:Matrix ι ι F) (C:Matrix κ κ F) (hD:Dᵀ=D)
    (e z:ι→F) (b:κ→F) (hz:D*ᵥz=e) (hη:e⬝ᵥz=0):
    (block D C e b).rank=D.rank+C.rank:=by
  rw [block_rank_in_range D C hD e z b hz,hη]
  simp [weightedUpdate]

def proxy (C:Matrix κ κ F) (b:κ→F) (η:F):Matrix (Unit⊕κ) (Unit⊕κ) F :=
  block (fun _ _=>η) C (fun _=>1) b

theorem proxy_loop_rank (C:Matrix κ κ F) (b:κ→F):
    (proxy C b 1).rank=1+(weightedUpdate C b 1).rank:=by
  unfold proxy
  have H:=block_rank_in_range (fun (_ _) => (1:F):Matrix Unit Unit F) C rfl (fun _=>1) (fun _=>1) b (by ext i; simp [mulVec,dotProduct])
  rw [H]
  congr
  · change Matrix.rank (fun (_ _) => (1:F):Matrix Unit Unit F)=1
    have E:(fun (_ _) => (1:F):Matrix Unit Unit F)=1:=by ext i j; cases i; cases j; simp
    rw [E]
    exact (Matrix.rank_one (R:=F) (n:=Unit)).trans (by decide)

theorem block_rank_eta_one (D:Matrix ι ι F) (C:Matrix κ κ F) (hD:Dᵀ=D)
    (e z:ι→F) (b:κ→F) (hz:D*ᵥz=e) (hη:e⬝ᵥz=1):
    (block D C e b).rank+1=D.rank+(proxy C b 1).rank:=by
  rw [block_rank_in_range D C hD e z b hz,hη,proxy_loop_rank]
  omega

end InterlaceGF2
#print axioms InterlaceGF2.block_mulVec
#print axioms InterlaceGF2.blockKer_card
#print axioms InterlaceGF2.weightedUpdate_mulVec
#print axioms InterlaceGF2.block_rank_in_range
#print axioms InterlaceGF2.block_rank_eta_zero
#print axioms InterlaceGF2.proxy_loop_rank
#print axioms InterlaceGF2.block_rank_eta_one
