import RectBlock
namespace GeRank
open scoped BigOperators Matrix
open Matrix InterlaceGF2
variable {ι κ:Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

def terminal (s t:ι):Matrix ι ι F:=
  vecMulVec (Pi.single s 1) (Pi.single t 1)+vecMulVec (Pi.single t 1) (Pi.single s 1)

theorem terminal_mulVec (s t:ι) (x:ι→F):
    terminal s t*ᵥx=x t • (Pi.single s (1:F):ι→F)+x s • (Pi.single t (1:F):ι→F):=by
  rw [terminal,Matrix.add_mulVec,Matrix.vecMulVec_mulVec,Matrix.vecMulVec_mulVec,
    dotProduct_comm (Pi.single t 1) x,dotProduct_single_one,dotProduct_comm (Pi.single s 1) x,dotProduct_single_one]
  have hs:MulOpposite.op (x t) • (Pi.single s (1:F):ι→F)=x t • (Pi.single s (1:F):ι→F):=by funext i; exact mul_comm _ _
  have ht:MulOpposite.op (x s) • (Pi.single t (1:F):ι→F)=x s • (Pi.single t (1:F):ι→F):=by funext i; exact mul_comm _ _
  rw [hs,ht]

omit [Fintype κ] [DecidableEq κ] in
theorem terminal_restrict (B:Matrix ι κ F) (s t:ι) (x z:K B):
    restricted (terminal s t) B x z=x.val t*z.val s+x.val s*z.val t:=by
  change (terminal s t*ᵥx.val)⬝ᵥz.val=_
  rw [terminal_mulVec,add_dotProduct,smul_dotProduct,smul_dotProduct,dotProduct_comm (Pi.single s 1) z.val,
    dotProduct_single_one,dotProduct_comm (Pi.single t 1) z.val,dotProduct_single_one,smul_eq_mul,smul_eq_mul]

omit [DecidableEq ι] [Fintype κ] [DecidableEq κ] in
theorem zero_restrict (B:Matrix ι κ F):restricted 0 B=0:=by
  ext x z
  change ((0:Matrix ι ι F)*ᵥx.val)⬝ᵥz.val=0
  simp

theorem block_rank_zero (B:Matrix ι κ F):(block 0 B).rank=2*B.rank:=by
  rw [block_rank,restrictRank,zero_restrict,LinearMap.range_zero,finrank_bot,add_zero]

theorem terminal_rank_zero (B:Matrix ι κ F) (s t:ι)
    (h:(∀x:K B,x.val s=x.val t)∨(∀x:K B,x.val s=0)∨(∀x:K B,x.val t=0)):
    (block (terminal s t) B).rank=2*B.rank:=by
  have H:restricted (terminal s t) B=0:=by
    ext x z
    change restricted _ _ x z=0
    rw [terminal_restrict]
    rcases h with h|h|h
    · rw [h x,h z,bit_add_self]
    · simp [h]
    · simp [h]
  rw [block_rank,restrictRank,H,LinearMap.range_zero,finrank_bot,add_zero]

def coord (B:Matrix ι κ F) (s t:ι):K B→ₗ[F]F×F where
  toFun x:=(x.val s,x.val t)
  map_add' _ _:=rfl
  map_smul' _ _:=rfl

theorem terminal_rank_two (B:Matrix ι κ F) (s t:ι)
    (h0:∃x:K B,x.val s=1 ∧ x.val t=0)
    (h1:∃x:K B,x.val s=0 ∧ x.val t=1):
    (block (terminal s t) B).rank=2*B.rank+2:=by
  obtain ⟨x,hxs,hxt⟩:=h0
  obtain ⟨y,hys,hyt⟩:=h1
  have hsurj:Function.Surjective (coord B s t):=by
    intro p
    refine ⟨p.1 • x+p.2 • y,?_⟩
    apply Prod.ext
    · change p.1*x.val s+p.2*y.val s=p.1
      simp [hxs,hys]
    · change p.1*x.val t+p.2*y.val t=p.2
      simp [hxt,hyt]
  have HE:LinearMap.ker (restricted (terminal s t) B)=LinearMap.ker (coord B s t):=by
    ext v
    rw [LinearMap.mem_ker,LinearMap.mem_ker]
    constructor
    · intro hv
      have hx:=congrArg (fun f:Module.Dual F (K B)=>f x) hv
      have hy:=congrArg (fun f:Module.Dual F (K B)=>f y) hv
      change restricted (terminal s t) B v x=0 at hx
      change restricted (terminal s t) B v y=0 at hy
      rw [terminal_restrict,hxs,hxt,mul_one,mul_zero,add_zero] at hx
      rw [terminal_restrict,hys,hyt,mul_zero,mul_one,zero_add] at hy
      exact Prod.ext hy hx
    · intro hv
      have hs:v.val s=0:=congrArg Prod.fst hv
      have ht:v.val t=0:=congrArg Prod.snd hv
      ext z
      change restricted (terminal s t) B v z=0
      rw [terminal_restrict,hs,ht,zero_mul,zero_mul,add_zero]
  have H1:=LinearMap.finrank_range_add_finrank_ker (restricted (terminal s t) B)
  have H2:=LinearMap.finrank_range_add_finrank_ker (coord B s t)
  rw [HE] at H1
  rw [LinearMap.range_eq_top.mpr hsurj,finrank_top,Module.finrank_prod,Module.finrank_self] at H2
  have H:restrictRank (terminal s t) B=2:=by
    change restrictRank (terminal s t) B+Module.finrank F (LinearMap.ker (coord B s t))=Module.finrank F (K B) at H1
    omega
  rw [block_rank,H]

end GeRank
#print axioms GeRank.terminal_mulVec
#print axioms GeRank.terminal_restrict
#print axioms GeRank.block_rank_zero
#print axioms GeRank.terminal_rank_zero
#print axioms GeRank.terminal_rank_two
