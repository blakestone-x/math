import PairCount
import Mathlib.GroupTheory.Perm.Cycle.Type
namespace InterlaceGF2
open scoped BigOperators Matrix
open Matrix
variable {ι:Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem pair_swap_symm (D:Matrix ι ι F) (hD:Dᵀ=D) (x y:ι→F):
    x⬝ᵥ(D*ᵥy)=y⬝ᵥ(D*ᵥx) := by
  rw [dot_symm D hD,dotProduct_comm]

theorem alt_self_zero (D:Matrix ι ι F) (hD:Dᵀ=D) (hdiag:∀i,D i i=0) (x:ι→F):
    x⬝ᵥ(D*ᵥx)=0 := by
  rw [dot_self_diag D hD]
  simp [dotProduct,hdiag]

noncomputable def pairRotate (D:Matrix ι ι F) (hD:Dᵀ=D) (hdiag:∀i,D i i=0):
    Function.End (bilPair D) :=
  fun p=>⟨(p.val.2,p.val.1+p.val.2),by
    change p.val.2⬝ᵥ(D*ᵥ(p.val.1+p.val.2))=1
    rw [Matrix.mulVec_add,dotProduct_add,alt_self_zero D hD hdiag,
      ←pair_swap_symm D hD,add_zero]
    exact p.property⟩

theorem pairRotate_cube (D:Matrix ι ι F) (hD:Dᵀ=D) (hdiag:∀i,D i i=0):
    (pairRotate D hD hdiag)^3=1 := by
  funext p
  apply Subtype.ext
  apply Prod.ext
  · funext i
    change p.val.2 i+(p.val.1 i+p.val.2 i)=p.val.1 i
    rw [add_comm (p.val.2 i),add_assoc,bit_add_self,add_zero]
  · funext i
    change (p.val.1 i+p.val.2 i)+(p.val.2 i+(p.val.1 i+p.val.2 i))=p.val.2 i
    rw [show p.val.2 i+(p.val.1 i+p.val.2 i)=p.val.1 i by rw [add_comm (p.val.2 i),add_assoc,bit_add_self,add_zero]]
    rw [add_comm (p.val.1 i) (p.val.2 i),add_assoc,bit_add_self,add_zero]

theorem pairRotate_nofix (D:Matrix ι ι F) (hD:Dᵀ=D) (hdiag:∀i,D i i=0) (p:bilPair D):
    pairRotate D hD hdiag p≠p := by
  intro he
  have H:p.val.2=p.val.1:=congrArg (fun p:bilPair D=>p.val.1) he
  have HH:=p.property
  rw [H,alt_self_zero D hD hdiag] at HH
  exact zero_ne_one HH

theorem bilPair_card_dvd_three (D:Matrix ι ι F) (hD:Dᵀ=D) (hdiag:∀i,D i i=0):
    3∣Fintype.card (bilPair D) := by
  classical
  letI : Fact (Nat.Prime 3):=⟨by decide⟩
  have hf:(pairRotate D hD hdiag)^(3^1)=1:=by simpa using pairRotate_cube D hD hdiag
  have H:=Equiv.Perm.card_fixedPoints_modEq (p:=3) (n:=1) hf
  have he:IsEmpty (Function.fixedPoints (pairRotate D hD hdiag)):=⟨fun p=>pairRotate_nofix D hD hdiag p.val p.property⟩
  letI:=he
  have Hzero:Fintype.card (Function.fixedPoints (pairRotate D hD hdiag))=0:=Fintype.card_eq_zero
  rw [Hzero] at H
  exact Nat.modEq_zero_iff_dvd.mp H

theorem alternating_rank_even (D:Matrix ι ι F) (hD:Dᵀ=D) (hdiag:∀i,D i i=0):
    Even D.rank := by
  have H:=bilPair_card_dvd_three D hD hdiag
  rw [bilPair_card D hD] at H
  have hr:D.rank≤Fintype.card ι:=D.rank_le_card_width
  have Hpow:2^(Fintype.card ι-D.rank)≤2^(Fintype.card ι):=Nat.pow_le_pow_right (by decide) (Nat.sub_le _ _)
  have HZ:((2:ZMod 3)^Fintype.card ι-(2:ZMod 3)^(Fintype.card ι-D.rank))*2^(Fintype.card ι-1)=0:=by
    obtain ⟨k,hk⟩:=H
    calc
      _ = (((2^Fintype.card ι-2^(Fintype.card ι-D.rank))*2^(Fintype.card ι-1):ℕ):ZMod 3) := by push_cast [Nat.cast_sub Hpow]; rfl
      _ = 0 := by rw [hk,Nat.cast_mul]; exact mul_eq_zero.mpr (Or.inl (by decide))
  have Hdiff:(2:ZMod 3)^Fintype.card ι=(2:ZMod 3)^(Fintype.card ι-D.rank):=by
    exact sub_eq_zero.mp ((mul_eq_zero.mp HZ).resolve_right (pow_ne_zero _ (by decide)))
  have Hfac:(2:ZMod 3)^Fintype.card ι=(2:ZMod 3)^(Fintype.card ι-D.rank)*(2:ZMod 3)^D.rank:=by rw [←pow_add,Nat.sub_add_cancel hr]
  rw [Hfac] at Hdiff
  have H1:(2:ZMod 3)^D.rank=1:=by
    exact mul_left_cancel₀ (pow_ne_zero _ (by decide)) (Hdiff.trans (mul_one _).symm)
  rcases Nat.even_or_odd D.rank with h|h
  · exact h
  · rw [show (2:ZMod 3)=-1 by decide,h.neg_one_pow] at H1
    exact False.elim ((by decide : (-1:ZMod 3)≠1) H1)

end InterlaceGF2
#print axioms InterlaceGF2.pair_swap_symm
#print axioms InterlaceGF2.alt_self_zero
#print axioms InterlaceGF2.pairRotate_cube
#print axioms InterlaceGF2.pairRotate_nofix
#print axioms InterlaceGF2.bilPair_card_dvd_three
#print axioms InterlaceGF2.alternating_rank_even
