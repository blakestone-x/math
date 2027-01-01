import LinearGF2
namespace InterlaceGF2
open scoped BigOperators Matrix
open Matrix
variable {ι:Type*} [Fintype ι] [DecidableEq ι]

def dotOne (v:ι→F):={x:ι→F // v⬝ᵥx=1}

noncomputable instance dotOneFintype (v:ι→F):Fintype (dotOne v):=by
  classical
  unfold dotOne
  infer_instance

theorem dotOne_card_zero:Fintype.card (dotOne (0:ι→F))=0 := by
  letI : IsEmpty (dotOne (0:ι→F)) := ⟨fun p=>by have h:=p.property; simp at h⟩
  exact Fintype.card_eq_zero

theorem dotOne_card_nonzero (v:ι→F) (hv:v≠0):
    Fintype.card (dotOne v)=2^(Fintype.card ι-1) := by
  classical
  obtain ⟨i,hi⟩:∃i,v i=1:=by
    by_contra hn
    push Not at hn
    exact hv (funext fun i=>(bit_cases _).resolve_right (hn i))
  let z:ι→F:=Pi.single i 1
  have hz:v⬝ᵥz=1:=by rw [dotProduct_single_one,hi]
  let eqv:dotOne v≃LinearMap.ker (dotLin v) := {
    toFun x:=⟨x.val+z,by rw [LinearMap.mem_ker]; change v⬝ᵥ(x.val+z)=0; rw [dotProduct_add,x.property,hz]; decide⟩
    invFun x:=⟨x.val+z,by rw [dotProduct_add,show v⬝ᵥx.val=0 from x.property,hz,zero_add]⟩
    left_inv x:=Subtype.ext (by funext j; change x.val j+z j+z j=x.val j; rw [add_assoc,bit_add_self,add_zero])
    right_inv x:=Subtype.ext (by funext j; change x.val j+z j+z j=x.val j; rw [add_assoc,bit_add_self,add_zero])
    }
  rw [Fintype.card_congr eqv,Module.card_eq_pow_finrank (K:=F),ZMod.card]
  have hs:Function.Surjective (dotLin v):=by
    intro a
    refine ⟨a • z,?_⟩
    rw [map_smul]
    change a*(v⬝ᵥz)=a
    rw [hz,mul_one]
  have H:=LinearMap.finrank_range_add_finrank_ker (dotLin v)
  rw [LinearMap.range_eq_top.mpr hs,finrank_top,Module.finrank_self,Module.finrank_pi] at H
  congr 1
  omega

def bilPair (D:Matrix ι ι F) := {xy:(ι→F)×(ι→F) // xy.1⬝ᵥ(D*ᵥxy.2)=1}

noncomputable instance bilPairFintype (D:Matrix ι ι F):Fintype (bilPair D):=by
  classical
  unfold bilPair
  infer_instance

noncomputable def bilPairEquiv (D:Matrix ι ι F) (hD:Dᵀ=D):
    bilPair D≃Σ x:ι→F,dotOne (D*ᵥx) where
  toFun p:=⟨p.val.1,p.val.2,by rw [←dot_symm D hD]; exact p.property⟩
  invFun p:=⟨(p.1,p.2.val),by rw [dot_symm D hD]; exact p.2.property⟩
  left_inv p:=Subtype.ext rfl
  right_inv p:=by rcases p with ⟨x,y⟩; congr

theorem bilPair_card (D:Matrix ι ι F) (hD:Dᵀ=D):
    Fintype.card (bilPair D)=(2^(Fintype.card ι)-2^(Fintype.card ι-D.rank))*2^(Fintype.card ι-1) := by
  classical
  rw [Fintype.card_congr (bilPairEquiv D hD),Fintype.card_sigma]
  have H(x:ι→F):Fintype.card (dotOne (D*ᵥx))=if D*ᵥx=0 then 0 else 2^(Fintype.card ι-1):=by
    by_cases hx:D*ᵥx=0
    · rw [if_pos hx,hx,dotOne_card_zero]
    · rw [if_neg hx,dotOne_card_nonzero _ hx]
  simp_rw [H,Finset.sum_ite]
  simp only [Finset.sum_const,nsmul_eq_mul]
  have hk:(Finset.univ.filter (fun x:ι→F=>D*ᵥx=0)).card=2^(Fintype.card ι-D.rank):=by
    rw [←Fintype.card_subtype,kernel_card]
  have he:=Finset.card_filter_add_card_filter_not (s:=(Finset.univ:Finset (ι→F))) (fun x=>D*ᵥx=0)
  rw [hk,Finset.card_univ,Fintype.card_fun,ZMod.card] at he
  have hn:(Finset.univ.filter (fun x:ι→F=>¬D*ᵥx=0)).card=2^(Fintype.card ι)-2^(Fintype.card ι-D.rank):=by omega
  rw [hn, mul_zero,zero_add]
  rfl

end InterlaceGF2
#print axioms InterlaceGF2.dotOne_card_zero
#print axioms InterlaceGF2.dotOne_card_nonzero
#print axioms InterlaceGF2.bilPair_card
