import EvenRank
namespace InterlaceGF2
open scoped BigOperators Matrix
open Matrix
variable {ι:Type*} [Fintype ι] [DecidableEq ι]

def update (D:Matrix ι ι F) (e:ι→F):Matrix ι ι F :=
  D+vecMulVec e e

omit [DecidableEq ι] in
theorem update_mulVec (D:Matrix ι ι F) (e x:ι→F):
    update D e*ᵥx=D*ᵥx+(e⬝ᵥx) • e := by
  rw [update,Matrix.add_mulVec,Matrix.vecMulVec_mulVec]
  congr 1
  funext i
  change e i*(e⬝ᵥx)=(e⬝ᵥx)*e i
  exact mul_comm _ _

omit [Fintype ι] [DecidableEq ι] in
theorem vec_add_self (x:ι→F):x+x=0:=by
  ext i
  exact bit_add_self (x i)

theorem bit_neg (a:F):-a=a:=by rcases bit_cases a with rfl|rfl <;> decide

omit [Fintype ι] [DecidableEq ι] in
theorem vec_neg (x:ι→F):-x=x:=by ext i; exact bit_neg (x i)

theorem update_kernel_eq_eta_zero (D:Matrix ι ι F) (hD:Dᵀ=D) (e z:ι→F)
    (hz:D*ᵥz=e) (hη:e⬝ᵥz=0) (x:ι→F):
    update D e*ᵥx=0 ↔ D*ᵥx=0 := by
  rw [update_mulVec]
  constructor
  · intro h
    have hd:D*ᵥx=(e⬝ᵥx) • e:=by rw [←neg_eq_of_add_eq_zero_right h,vec_neg]
    have H:e⬝ᵥx=z⬝ᵥ(D*ᵥx):=by rw [dot_symm D hD,hz]
    rw [hd,dotProduct_smul, dotProduct_comm z e,hη,smul_zero] at H
    rw [hd,H,zero_smul]
  · intro hx
    rw [hx,zero_add]
    have H:= (image_iff_orthogonal D hD e).1 ⟨z,hz⟩ x hx
    rw [H,zero_smul]

theorem update_rank_eta_zero (D:Matrix ι ι F) (hD:Dᵀ=D) (e z:ι→F)
    (hz:D*ᵥz=e) (hη:e⬝ᵥz=0):
    (update D e).rank=D.rank := by
  classical
  have H:=Fintype.card_congr (Equiv.subtypeEquivRight (update_kernel_eq_eta_zero D hD e z hz hη))
  rw [kernel_card,kernel_card] at H
  have HE:(Fintype.card ι-(update D e).rank)=(Fintype.card ι-D.rank):=Nat.pow_right_injective (by decide : 1<2) H
  have h1:=(update D e).rank_le_card_width
  have h2:=D.rank_le_card_width
  omega

noncomputable def updateKernelOneEquiv (D:Matrix ι ι F) (hD:Dᵀ=D) (e z:ι→F)
    (hz:D*ᵥz=e) (hη:e⬝ᵥz=1):
    {x:ι→F // update D e*ᵥx=0} ≃ {x:ι→F // D*ᵥx=0}×F where
  toFun x:=⟨⟨x.val+(e⬝ᵥx.val) • z,by
    have H:=x.property
    rw [update_mulVec] at H
    rw [Matrix.mulVec_add,Matrix.mulVec_smul,hz,H]⟩,e⬝ᵥx.val⟩
  invFun p:=⟨p.1.val+p.2 • z,by
    rw [update_mulVec,Matrix.mulVec_add,Matrix.mulVec_smul,p.1.property,hz,zero_add,
      dotProduct_add,dotProduct_smul,hη,smul_eq_mul,mul_one]
    rw [(image_iff_orthogonal D hD e).1 ⟨z,hz⟩ p.1.val p.1.property,zero_add,vec_add_self]⟩
  left_inv x:=Subtype.ext (by
    change x.val+(e⬝ᵥx.val) • z+(e⬝ᵥx.val) • z=x.val
    rw [add_assoc,vec_add_self,add_zero])
  right_inv p:=by
    have H:e⬝ᵥ(p.1.val+p.2 • z)=p.2:=by
      rw [dotProduct_add,dotProduct_smul,hη,smul_eq_mul,mul_one,(image_iff_orthogonal D hD e).1 ⟨z,hz⟩ _ p.1.property,zero_add]
    apply Prod.ext
    · apply Subtype.ext
      change p.1.val+p.2 • z+(e⬝ᵥ(p.1.val+p.2 • z)) • z=p.1.val
      rw [H,add_assoc,vec_add_self,add_zero]
    · exact H

theorem update_rank_eta_one (D:Matrix ι ι F) (hD:Dᵀ=D) (e z:ι→F)
    (hz:D*ᵥz=e) (hη:e⬝ᵥz=1):
    (update D e).rank+1=D.rank := by
  classical
  have H:=Fintype.card_congr (updateKernelOneEquiv D hD e z hz hη)
  rw [Fintype.card_prod,kernel_card,kernel_card,ZMod.card,←pow_succ] at H
  have HE:(Fintype.card ι-(update D e).rank)=(Fintype.card ι-D.rank)+1:=Nat.pow_right_injective (by decide : 1<2) H
  have h1:=(update D e).rank_le_card_width
  have h2:=D.rank_le_card_width
  omega

omit [DecidableEq ι] in
theorem update_kernel_iff_outside (D:Matrix ι ι F) (e:ι→F)
    (hn:¬∃z,D*ᵥz=e) (x:ι→F):
    update D e*ᵥx=0↔D*ᵥx=0 ∧ e⬝ᵥx=0 := by
  rw [update_mulVec]
  constructor
  · intro h
    rcases bit_cases (e⬝ᵥx) with h0|h1
    · rw [h0,zero_smul,add_zero] at h
      exact ⟨h,h0⟩
    · rw [h1,one_smul] at h
      exact False.elim (hn ⟨x,by rw [←neg_eq_of_add_eq_zero_right h,vec_neg]⟩)
  · rintro ⟨h0,h1⟩
    rw [h0,h1,zero_smul,add_zero]

noncomputable def updateKernelOutsideEquiv (D:Matrix ι ι F) (hD:Dᵀ=D) (e:ι→F)
    (hn:¬∃z,D*ᵥz=e):
    {x:ι→F // D*ᵥx=0} ≃ {x:ι→F // update D e*ᵥx=0}×F := by
  let z:=Classical.choose (radical_witness D hD e hn)
  have hz: D*ᵥz=0 := (Classical.choose_spec (radical_witness D hD e hn)).1
  have hη: e⬝ᵥz=1 := (Classical.choose_spec (radical_witness D hD e hn)).2
  refine ⟨fun x=>⟨⟨x.val+(e⬝ᵥx.val) • z,?_⟩,e⬝ᵥx.val⟩,
    fun p=>⟨p.1.val+p.2 • z,?_⟩,?_,?_⟩
  · apply (update_kernel_iff_outside D e hn _).2
    constructor
    · rw [Matrix.mulVec_add,Matrix.mulVec_smul,x.property,hz,smul_zero,add_zero]
    · rw [dotProduct_add,dotProduct_smul,hη,smul_eq_mul,mul_one,bit_add_self]
  · rw [Matrix.mulVec_add,Matrix.mulVec_smul,hz,smul_zero,add_zero]
    exact ((update_kernel_iff_outside D e hn _).1 p.1.property).1
  · intro x
    apply Subtype.ext
    change x.val+(e⬝ᵥx.val) • z+(e⬝ᵥx.val) • z=x.val
    rw [add_assoc,vec_add_self,add_zero]
  · intro p
    have H:e⬝ᵥ(p.1.val+p.2 • z)=p.2:=by
      rw [dotProduct_add,dotProduct_smul,hη,smul_eq_mul,mul_one,((update_kernel_iff_outside D e hn _).1 p.1.property).2,zero_add]
    apply Prod.ext
    · apply Subtype.ext
      change p.1.val+p.2 • z+(e⬝ᵥ(p.1.val+p.2 • z)) • z=p.1.val
      rw [H,add_assoc,vec_add_self,add_zero]
    · exact H

theorem update_rank_outside (D:Matrix ι ι F) (hD:Dᵀ=D) (e:ι→F) (hn:¬∃z,D*ᵥz=e):
    (update D e).rank=D.rank+1 := by
  classical
  have H:=Fintype.card_congr (updateKernelOutsideEquiv D hD e hn)
  rw [Fintype.card_prod,kernel_card,kernel_card,ZMod.card,←pow_succ] at H
  have HE:(Fintype.card ι-D.rank)=(Fintype.card ι-(update D e).rank)+1:=Nat.pow_right_injective (by decide : 1<2) H
  have h1:=(update D e).rank_le_card_width
  have h2:=D.rank_le_card_width
  omega

theorem diag_rank_parity (D:Matrix ι ι F) (hD:Dᵀ=D) (y:ι→F) (hy:D*ᵥy=fun i=>D i i):
    ((D.rank:F))=(fun i=>D i i)⬝ᵥy := by
  let d:ι→F:=fun i=>D i i
  have hd:∀i,update D d i i=0:=by
    intro i
    change D i i+D i i*D i i=0
    rcases bit_cases (D i i) with h|h <;> simp [h]; decide
  have hs:(update D d)ᵀ=update D d:=by
    ext i j
    change D j i+d j*d i=D i j+d i*d j
    rw [show D j i=D i j from congrFun (congrFun hD i) j,mul_comm (d j)]
  obtain ⟨m,hm⟩:=alternating_rank_even _ hs hd
  rcases bit_cases (d⬝ᵥy) with h0|h1
  · have H:=update_rank_eta_zero D hD d y hy h0
    rw [H] at hm
    change (D.rank:F)=d⬝ᵥy
    rw [h0,hm,Nat.cast_add,bit_add_self]
  · have H:=update_rank_eta_one D hD d y hy h1
    change (D.rank:F)=d⬝ᵥy
    rw [h1,←H,hm,Nat.cast_add,Nat.cast_add,bit_add_self,zero_add,Nat.cast_one]

end InterlaceGF2
#print axioms InterlaceGF2.update_mulVec
#print axioms InterlaceGF2.vec_add_self
#print axioms InterlaceGF2.bit_neg
#print axioms InterlaceGF2.vec_neg
#print axioms InterlaceGF2.update_kernel_eq_eta_zero
#print axioms InterlaceGF2.update_rank_eta_zero
#print axioms InterlaceGF2.update_rank_eta_one
#print axioms InterlaceGF2.update_kernel_iff_outside
#print axioms InterlaceGF2.update_rank_outside
#print axioms InterlaceGF2.diag_rank_parity
