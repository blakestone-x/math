import OutsideProxy
namespace GeRank
open scoped BigOperators Matrix
open Matrix InterlaceGF2
variable {ι κ:Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

omit [DecidableEq ι] [DecidableEq κ] in
theorem rect_dot (B:Matrix ι κ F) (z:κ→F) (x:ι→F):
    z⬝ᵥ(Bᵀ*ᵥx)=(B*ᵥz)⬝ᵥx:=by
  rw [dotProduct_mulVec,←mulVec_transpose,transpose_transpose]

theorem rect_image (B:Matrix ι κ F) (e:ι→F):
    (∃z,B*ᵥz=e)↔∀x,Bᵀ*ᵥx=0→e⬝ᵥx=0:=by
  constructor
  · rintro ⟨z,rfl⟩ x hx
    rw [←rect_dot B,hx,dotProduct_zero]
  · intro h
    have H:(dotLin e)∈(LinearMap.ker Bᵀ.mulVecLin).dualAnnihilator:=by
      apply (Submodule.mem_dualAnnihilator _).mpr
      intro x hx
      exact h x hx
    rw [←LinearMap.range_dualMap_eq_dualAnnihilator_ker] at H
    obtain ⟨f,hf⟩:=H
    let z:κ→F:=fun i=>f (Pi.single i 1)
    have hz:f=dotLin z:=dotLin_rep f
    refine ⟨z,?_⟩
    funext i
    have HH:=congrArg (fun f:(ι→F)→ₗ[F]F=>f (Pi.single i 1)) hf
    change f (Bᵀ*ᵥPi.single i 1)=e⬝ᵥPi.single i 1 at HH
    rw [hz] at HH
    change z⬝ᵥ(Bᵀ*ᵥPi.single i 1)=e⬝ᵥPi.single i 1 at HH
    rw [rect_dot B,dotProduct_single_one,dotProduct_single_one] at HH
    exact HH

omit [DecidableEq ι] in
theorem rect_kernel_card (B:Matrix ι κ F):
    Fintype.card {y:κ→F // B*ᵥy=0}=2^(Fintype.card κ-B.rank):=by
  classical
  let e:{y:κ→F // B*ᵥy=0}≃LinearMap.ker B.mulVecLin:=Equiv.subtypeEquivRight (fun y=>by rw [LinearMap.mem_ker,Matrix.mulVecLin_apply])
  rw [Fintype.card_congr e,Module.card_eq_pow_finrank (K:=F),ZMod.card]
  have H:=LinearMap.finrank_range_add_finrank_ker B.mulVecLin
  change B.rank+Module.finrank F (LinearMap.ker B.mulVecLin)=Module.finrank F (κ→F) at H
  rw [Module.finrank_pi] at H
  congr 1
  omega

abbrev K (B:Matrix ι κ F):=LinearMap.ker Bᵀ.mulVecLin

def restricted (A:Matrix ι ι F) (B:Matrix ι κ F):K B→ₗ[F]Module.Dual F (K B) where
  toFun x:=(dotLin (A*ᵥx.val)).comp (K B).subtype
  map_add' x y:=by
    ext z
    change (A*ᵥ(x.val+y.val))⬝ᵥz.val=(A*ᵥx.val)⬝ᵥz.val+(A*ᵥy.val)⬝ᵥz.val
    rw [Matrix.mulVec_add,add_dotProduct]
  map_smul' a x:=by
    ext z
    change (A*ᵥ(a • x.val))⬝ᵥz.val=a*((A*ᵥx.val)⬝ᵥz.val)
    rw [Matrix.mulVec_smul,smul_dotProduct,smul_eq_mul]

noncomputable def restrictRank (A:Matrix ι ι F) (B:Matrix ι κ F):ℕ:=Module.finrank F (LinearMap.range (restricted A B))

theorem restricted_ker (A:Matrix ι ι F) (B:Matrix ι κ F) (x:K B):
    x∈LinearMap.ker (restricted A B)↔∃y,B*ᵥy=A*ᵥx.val:=by
  rw [rect_image]
  constructor
  · intro hx z hz
    have h:=LinearMap.mem_ker.mp hx
    have hh:=congrArg (fun f:Module.Dual F (K B)=>f ⟨z,hz⟩) h
    exact hh
  · intro h
    apply LinearMap.mem_ker.mpr
    ext z
    exact h z.val z.property

def block (A:Matrix ι ι F) (B:Matrix ι κ F):Matrix (ι⊕κ) (ι⊕κ) F:=fromBlocks A B Bᵀ 0

def BlockKer (A:Matrix ι ι F) (B:Matrix ι κ F):=
  {p:(ι→F)×(κ→F) // Bᵀ*ᵥp.1=0 ∧ A*ᵥp.1+B*ᵥp.2=0}

noncomputable instance (A:Matrix ι ι F) (B:Matrix ι κ F):Fintype (BlockKer A B):=by
  classical
  unfold BlockKer
  infer_instance

noncomputable def blockKerEquiv (A:Matrix ι ι F) (B:Matrix ι κ F):
    {x:ι⊕κ→F // block A B*ᵥx=0}≃BlockKer A B:=by
  let E:=Equiv.sumArrowEquivProdArrow ι κ F
  apply Equiv.subtypeEquiv E
  intro x
  change block A B*ᵥx=0 ↔ Bᵀ*ᵥ(E x).1=0 ∧ A*ᵥ(E x).1+B*ᵥ(E x).2=0
  have H:Sum.elim (E x).1 (E x).2=x:=E.symm_apply_apply x
  conv_lhs=> rw [←H,block,Matrix.fromBlocks_mulVec]
  simp only [Function.comp_def,Sum.elim_inl,Sum.elim_inr,Matrix.zero_mulVec,add_zero]
  constructor
  · intro h
    exact ⟨funext fun j=>congrFun h (Sum.inr j),funext fun i=>congrFun h (Sum.inl i)⟩
  · rintro ⟨h1,h2⟩
    rw [h1,h2]
    funext i
    cases i <;> rfl

abbrev Rad (A:Matrix ι ι F) (B:Matrix ι κ F):=LinearMap.ker (restricted A B)

noncomputable def fiberBase (A:Matrix ι ι F) (B:Matrix ι κ F) (x:Rad A B):κ→F:=
  Classical.choose ((restricted_ker A B x.val).1 x.property)

theorem fiberBase_spec (A:Matrix ι ι F) (B:Matrix ι κ F) (x:Rad A B):
    B*ᵥfiberBase A B x=A*ᵥx.val.val :=
  Classical.choose_spec ((restricted_ker A B x.val).1 x.property)

noncomputable def toRad (A:Matrix ι ι F) (B:Matrix ι κ F) (p:BlockKer A B):Rad A B:=
  ⟨⟨p.val.1,p.property.1⟩,(restricted_ker A B _).2 ⟨p.val.2,
    (eq_neg_of_add_eq_zero_right p.property.2).trans (vec_neg _)⟩⟩

noncomputable def radicalFiberEquiv (A:Matrix ι ι F) (B:Matrix ι κ F):
    BlockKer A B≃Rad A B×{y:κ→F // B*ᵥy=0} where
  toFun p:=⟨toRad A B p,⟨p.val.2+fiberBase A B (toRad A B p),by
    rw [Matrix.mulVec_add,fiberBase_spec]
    exact (add_comm _ _).trans p.property.2⟩⟩
  invFun p:=⟨(p.1.val.val,p.2.val+fiberBase A B p.1),p.1.val.property,by
    rw [Matrix.mulVec_add,p.2.property,zero_add,fiberBase_spec,vec_add_self]⟩
  left_inv p:=Subtype.ext (Prod.ext rfl (by
    change p.val.2+fiberBase A B (toRad A B p)+fiberBase A B (toRad A B p)=p.val.2
    rw [add_assoc,vec_add_self,add_zero]))
  right_inv p:=by
    apply Prod.ext
    · apply Subtype.ext; apply Subtype.ext; rfl
    · apply Subtype.ext
      change p.2.val+fiberBase A B p.1+fiberBase A B p.1=p.2.val
      rw [add_assoc,vec_add_self,add_zero]

theorem block_rank (A:Matrix ι ι F) (B:Matrix ι κ F):
    (block A B).rank=2*B.rank+restrictRank A B:=by
  classical
  have H:=Fintype.card_congr ((blockKerEquiv A B).trans (radicalFiberEquiv A B))
  have HR:Fintype.card (Rad A B)=2^Module.finrank F (Rad A B):=by rw [Module.card_eq_pow_finrank (K:=F),ZMod.card]
  rw [kernel_card,Fintype.card_sum,Fintype.card_prod,HR,rect_kernel_card,←pow_add] at H
  have HE:=Nat.pow_right_injective (by decide:1<2) H
  have H1:=LinearMap.finrank_range_add_finrank_ker Bᵀ.mulVecLin
  change Bᵀ.rank+Module.finrank F (K B)=Module.finrank F (ι→F) at H1
  rw [Matrix.rank_transpose,Module.finrank_pi] at H1
  have H2:=LinearMap.finrank_range_add_finrank_ker (restricted A B)
  change restrictRank A B+Module.finrank F (Rad A B)=Module.finrank F (K B) at H2
  have hb1:=B.rank_le_card_width
  have hb2:=(block A B).rank_le_card_width
  rw [Fintype.card_sum] at hb2
  omega

end GeRank
#print axioms GeRank.rect_dot
#print axioms GeRank.rect_image
#print axioms GeRank.rect_kernel_card
#print axioms GeRank.restricted_ker
#print axioms GeRank.fiberBase_spec
#print axioms GeRank.block_rank
