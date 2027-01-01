import BlockProxy
namespace InterlaceGF2
open scoped BigOperators Matrix
open Matrix
variable {ι κ:Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

omit [DecidableEq κ] in
theorem proxy_zero_equations (C:Matrix κ κ F) (b:κ→F) (a:Unit→F) (y:κ→F):
    ((fun (_ _) => (0:F):Matrix Unit Unit F)*ᵥa+(b⬝ᵥy) • (fun _:Unit=>(1:F))=0 ∧
      C*ᵥy+((fun _:Unit=>1)⬝ᵥa) • b=0) ↔
      b⬝ᵥy=0 ∧ C*ᵥy+(a ()) • b=0:=by
  change ((0:Matrix Unit Unit F)*ᵥa+(b⬝ᵥy) • (fun _:Unit=>(1:F))=0 ∧ C*ᵥy+((fun _:Unit=>1)⬝ᵥa) • b=0) ↔ _
  rw [Matrix.zero_mulVec,zero_add]
  have H:((fun _:Unit=>1)⬝ᵥa)=a ():=by simp [dotProduct]
  rw [H]
  constructor
  · intro h
    have hh:=congrFun h.1 ()
    change (b⬝ᵥy)*1=0 at hh
    rw [mul_one] at hh
    exact ⟨hh,h.2⟩
  · rintro ⟨h,h'⟩
    rw [h,zero_smul]
    exact ⟨rfl,h'⟩

noncomputable def blockOutsideEquiv (D:Matrix ι ι F) (C:Matrix κ κ F) (hD:Dᵀ=D)
    (e:ι→F) (b:κ→F) (hn:¬∃z,D*ᵥz=e):
    BlockKer D C e b ≃ {x:ι→F // update D e*ᵥx=0} ×
      BlockKer (fun (_ _) => (0:F):Matrix Unit Unit F) C (fun _=>1) b := by
  let z:=Classical.choose (radical_witness D hD e hn)
  have hz:D*ᵥz=0:=(Classical.choose_spec (radical_witness D hD e hn)).1
  have hη:e⬝ᵥz=1:=(Classical.choose_spec (radical_witness D hD e hn)).2
  refine ⟨fun p=>?_,fun p=>?_,?_,?_⟩
  · have h1:=p.property.1
    have h2:=p.property.2
    have hb:b⬝ᵥp.val.2=0:=by
      rcases bit_cases (b⬝ᵥp.val.2) with h0|h1'
      · exact h0
      · rw [h1',one_smul] at h1
        exact False.elim (hn ⟨p.val.1,(eq_neg_of_add_eq_zero_left h1).trans (vec_neg e)⟩)
    rw [hb,zero_smul,add_zero] at h1
    refine ⟨⟨p.val.1+(e⬝ᵥp.val.1) • z,?_⟩,⟨(fun _=>e⬝ᵥp.val.1,p.val.2),?_⟩⟩
    · apply (update_kernel_iff_outside D e hn _).2
      constructor
      · rw [Matrix.mulVec_add,Matrix.mulVec_smul,h1,hz,smul_zero,add_zero]
      · rw [dotProduct_add,dotProduct_smul,hη,smul_eq_mul,mul_one,bit_add_self]
    · apply (proxy_zero_equations C b _ _).2
      exact ⟨hb,h2⟩
  · have h1:= (update_kernel_iff_outside D e hn _).1 p.1.property
    have h2:= (proxy_zero_equations C b _ _).1 p.2.property
    refine ⟨(p.1.val+(p.2.val.1 ()) • z,p.2.val.2),?_,?_⟩
    · change D*ᵥ(p.1.val+(p.2.val.1 ()) • z)+(b⬝ᵥp.2.val.2) • e=0
      rw [Matrix.mulVec_add,Matrix.mulVec_smul,h1.1,hz,smul_zero,add_zero,h2.1,zero_smul,add_zero]
    · change C*ᵥp.2.val.2+(e⬝ᵥ(p.1.val+(p.2.val.1 ()) • z)) • b=0
      rw [dotProduct_add,dotProduct_smul,hη,smul_eq_mul,mul_one,h1.2,zero_add]
      exact h2.2
  · intro p
    apply Subtype.ext
    apply Prod.ext
    · change p.val.1+(e⬝ᵥp.val.1) • z+(e⬝ᵥp.val.1) • z=p.val.1
      rw [add_assoc,vec_add_self,add_zero]
    · rfl
  · intro p
    have h1:=(update_kernel_iff_outside D e hn _).1 p.1.property
    have H:e⬝ᵥ(p.1.val+(p.2.val.1 ()) • z)=p.2.val.1 ():=by
      rw [dotProduct_add,dotProduct_smul,hη,smul_eq_mul,mul_one,h1.2,zero_add]
    apply Prod.ext
    · apply Subtype.ext
      change p.1.val+(p.2.val.1 ()) • z+(e⬝ᵥ(p.1.val+(p.2.val.1 ()) • z)) • z=p.1.val
      rw [H,add_assoc,vec_add_self,add_zero]
    · apply Subtype.ext
      apply Prod.ext
      · funext i
        cases i
        exact H
      · rfl

theorem block_rank_outside (D:Matrix ι ι F) (C:Matrix κ κ F) (hD:Dᵀ=D)
    (e:ι→F) (b:κ→F) (hn:¬∃z,D*ᵥz=e):
    (block D C e b).rank=D.rank+(proxy C b 0).rank:=by
  classical
  have H:=Fintype.card_congr (blockOutsideEquiv D C hD e b hn)
  rw [Fintype.card_prod,blockKer_card,kernel_card,blockKer_card,←pow_add] at H
  change 2^(Fintype.card ι+Fintype.card κ-(block D C e b).rank)=
    2^((Fintype.card ι-(update D e).rank)+(Fintype.card Unit+Fintype.card κ-(proxy C b 0).rank)) at H
  rw [update_rank_outside D hD e hn,Fintype.card_unit] at H
  have HE:=Nat.pow_right_injective (by decide:1<2) H
  have h1:=(update D e).rank_le_card_width
  rw [update_rank_outside D hD e hn] at h1
  have h2:=(proxy C b 0).rank_le_card_width
  rw [Fintype.card_sum,Fintype.card_unit] at h2
  have h3:=(block D C e b).rank_le_card_width
  rw [Fintype.card_sum] at h3
  omega
end InterlaceGF2
#print axioms InterlaceGF2.proxy_zero_equations
#print axioms InterlaceGF2.block_rank_outside
