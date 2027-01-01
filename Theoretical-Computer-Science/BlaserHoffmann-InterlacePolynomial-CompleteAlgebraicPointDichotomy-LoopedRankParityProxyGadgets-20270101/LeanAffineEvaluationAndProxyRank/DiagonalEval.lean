import RankUpdate
namespace InterlaceGF2
open scoped BigOperators Matrix
open Matrix
variable {ι:Type*} [Fintype ι] [DecidableEq ι]

def diag (A:Matrix ι ι F):ι→F:=fun i=>A i i

omit [Fintype ι] [DecidableEq ι] in
theorem principal_symm (A:Matrix ι ι F) (hA:Aᵀ=A) (S:Finset ι):
    (principal A S)ᵀ=principal A S := by
  ext i j
  exact congrFun (congrFun hA i.val) j.val

noncomputable def principalAffineEquiv (A:Matrix ι ι F) (d:ι→F) (S:Finset ι)
    (z:S→F) (hz:principal A S*ᵥz=restrict S d):
    PrincipalSol A d S≃{x:S→F // principal A S*ᵥx=0} where
  toFun x:=⟨x.val+z,by rw [Matrix.mulVec_add,x.property,hz,vec_add_self]⟩
  invFun x:=⟨x.val+z,by rw [Matrix.mulVec_add,x.property,hz,zero_add]⟩
  left_inv x:=Subtype.ext (by change x.val+z+z=x.val; rw [add_assoc,vec_add_self,add_zero])
  right_inv x:=Subtype.ext (by change x.val+z+z=x.val; rw [add_assoc,vec_add_self,add_zero])

theorem principal_dot_extend (d:ι→F) (S:Finset ι) (x:S→F):
    d⬝ᵥextend S x=restrict S d⬝ᵥx:=by
  classical
  change (∑i:ι,d i*extend S x i)=∑i:S,d i.val*x i
  calc
    _ = ∑i∈S,d i*extend S x i:=by
      symm
      apply Finset.sum_subset (Finset.subset_univ _)
      intro i _ hi
      simp [extend,hi]
    _ = ∑i:S,d i.val*extend S x i.val:=Finset.sum_subtype S (fun _=>Iff.rfl) _
    _ = _:=by apply Finset.sum_congr rfl; intro i _; simp [extend,i.property]

theorem principal_diag_weight (A:Matrix ι ι F) (hA:Aᵀ=A) (S:Finset ι):
    (∑x:PrincipalSol A (diag A) S,char (diag A⬝ᵥextend S x.val))=
    (-1:ℤ)^(principal A S).rank * 2^(S.card-(principal A S).rank) := by
  classical
  have hD:=principal_symm A hA S
  obtain ⟨z,hz⟩:=diag_in_range (principal A S) hD
  have he:=principalAffineEquiv A (diag A) S z hz
  have H(x:PrincipalSol A (diag A) S):char (diag A⬝ᵥextend S x.val)=(-1:ℤ)^(principal A S).rank:=by
    rw [principal_dot_extend,←char_cast]
    congr 1
    exact (diag_rank_parity (principal A S) hD x.val x.property).symm
  simp_rw [H,Finset.sum_const,Finset.card_univ,Fintype.card_congr he,kernel_card,Fintype.card_coe,nsmul_eq_mul,Nat.cast_pow,Nat.cast_ofNat,mul_comm]

theorem interlaceQ_two_negone (A:Matrix ι ι F) (hA:Aᵀ=A):
    interlaceQ A 2 (-1)=∑x:ι→F,if (A+1)*ᵥx=(fun i=>1+diag A i) then char ((fun i=>1+diag A i)⬝ᵥx) else 0 := by
  classical
  have H:=affine_cancellation A (diag A) (fun x=>char (diag A⬝ᵥx))
  have HH(x:ι→F):char ((fun i=>1+diag A i)⬝ᵥx)=char (∑i,x i)*char (diag A⬝ᵥx):=by
    rw [show (fun i=>1+diag A i)=(1:ι→F)+diag A from rfl,add_dotProduct,char_add]
    congr 1
    simp [dotProduct]
  simp_rw [HH]
  rw [←H]
  unfold interlaceQ
  apply Finset.sum_congr rfl
  intro S _
  have hr:(principal A S).rank≤S.card:=by simpa using (principal A S).rank_le_card_width
  simp only [show (2:ℤ)-1=1 by decide,one_pow,one_mul,show (-1:ℤ)-1= -2 by decide]
  rw [principal_diag_weight A hA,←mul_assoc,←pow_add,show S.card+(principal A S).rank=(S.card-(principal A S).rank)+2*(principal A S).rank by omega,pow_add,pow_mul]
  norm_num
  rw [show (-2:ℤ)=(-1)*2 by norm_num,mul_pow]

end InterlaceGF2
#print axioms InterlaceGF2.principal_symm
#print axioms InterlaceGF2.principal_dot_extend
#print axioms InterlaceGF2.principal_diag_weight
#print axioms InterlaceGF2.interlaceQ_two_negone
