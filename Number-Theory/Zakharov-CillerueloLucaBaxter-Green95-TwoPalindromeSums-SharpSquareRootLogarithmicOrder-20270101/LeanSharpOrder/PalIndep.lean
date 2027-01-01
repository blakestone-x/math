import PalFiber
namespace Palindrome
open scoped BigOperators
noncomputable section
variable {ι γ:Type*} [Fintype ι] [Fintype γ] [DecidableEq ι] [Nonempty γ]

def DependsOn (S:Finset ι) (w:(ι → γ) → ℚ):Prop:=
  ∀ f h, (∀i∈S,f i=h i) → w f=w h

def splitCoords (S:Finset ι):(ι → γ) ≃ ({i // i∈S} → γ) × ({i // i∉S} → γ) where
  toFun f:=(fun i=>f i.val,fun i=>f i.val)
  invFun p i:=if h:i∈S then p.1 ⟨i,h⟩ else p.2 ⟨i,h⟩
  left_inv f:=by funext i; dsimp only; split <;> rfl
  right_inv p:=by
    apply Prod.ext
    · funext i
      simp only [dif_pos i.property]
    · funext i
      simp only [dif_neg i.property]

def leftExtend (S:Finset ι) (f:{i // i∈S} → γ):ι → γ:=
  (splitCoords S).symm (f,fun _=>Classical.choice inferInstance)

def rightExtend (S:Finset ι) (f:{i // i∉S} → γ):ι → γ:=
  (splitCoords S).symm (fun _=>Classical.choice inferInstance,f)

omit [Fintype ι] [Fintype γ] in theorem left_agree (S:Finset ι) (f:ι → γ) (i:ι) (hi:i∈S):
    f i=leftExtend S ((splitCoords S) f).1 i:=by simp [leftExtend,splitCoords,hi]

omit [Fintype ι] [Fintype γ] in theorem right_agree (S:Finset ι) (f:ι → γ) (i:ι) (hi:i∉S):
    f i=rightExtend S ((splitCoords S) f).2 i:=by simp [rightExtend,splitCoords,hi]

def mean {ω:Type*} [Fintype ω] (w:ω → ℚ):ℚ:=(∑x,w x)/(Fintype.card ω:ℚ)

theorem mean_mul_disjoint (S T:Finset ι) (w v:(ι → γ) → ℚ)
    (hST:Disjoint S T) (hw:DependsOn S w) (hv:DependsOn T v):
    mean (fun f=>w f*v f)=mean w*mean v:=by
  classical
  let X:Type _:= {i // i∈S} → γ
  let Y:Type _:= {i // i∉S} → γ
  let e:(ι → γ)≃X×Y:=splitCoords S
  let a:X → ℚ:=fun x=>w (leftExtend S x)
  let b:Y → ℚ:=fun y=>v (rightExtend S y)
  have H1(f:ι → γ):w f=a (e f).1:=hw f _ (fun i hi=>left_agree S f i hi)
  have H2(f:ι → γ):v f=b (e f).2:=hv f _ (fun i hi=>right_agree S f i (fun h=>Finset.disjoint_left.mp hST h hi))
  have HC:Fintype.card (ι → γ)=Fintype.card X*Fintype.card Y:=by rw [Fintype.card_congr e,Fintype.card_prod]
  have Hsum1:(∑f:(ι → γ),w f)=(∑x:X,a x)*(Fintype.card Y:ℚ):=by
    rw [Fintype.sum_equiv e w (fun p=>a p.1) (fun f=>H1 f)]
    rw [Fintype.sum_prod_type]
    simp [Finset.sum_const,nsmul_eq_mul,←Finset.sum_mul,mul_comm]
  have Hsum2:(∑f:(ι → γ),v f)=(Fintype.card X:ℚ)*(∑y:Y,b y):=by
    rw [Fintype.sum_equiv e v (fun p=>b p.2) (fun f=>H2 f)]
    rw [Fintype.sum_prod_type]
    simp [Finset.sum_const,nsmul_eq_mul]
  have Hsum3:(∑f:(ι → γ),w f*v f)=(∑x:X,a x)*(∑y:Y,b y):=by
    rw [Fintype.sum_equiv e (fun f=>w f*v f) (fun p=>a p.1*b p.2) (fun f=>by change w f*v f=a (e f).1*b (e f).2; rw [H1,H2])]
    rw [Fintype.sum_prod_type]
    simp only [←Finset.mul_sum,←Finset.sum_mul]
  have hX:(Fintype.card X:ℚ) ≠ 0:=by exact_mod_cast (Fintype.card_ne_zero : Fintype.card X ≠ 0)
  have hY:(Fintype.card Y:ℚ) ≠ 0:=by exact_mod_cast (Fintype.card_ne_zero : Fintype.card Y ≠ 0)
  unfold mean
  rw [Hsum1,Hsum2,Hsum3,HC]
  push_cast
  field_simp

omit [Fintype ι] [Fintype γ] [Nonempty γ] in theorem depends_prod {β:Type*} (J:Finset β) (S:β → Finset ι) (w:β → (ι → γ) → ℚ)
    (hw:∀j∈J,DependsOn (S j) (w j)):
    DependsOn (J.biUnion S) (fun f=>∏j∈J,w j f):=by
  intro f h he
  apply Finset.prod_congr rfl
  intro j hj
  exact hw j hj f h (fun i hi=>he i (Finset.mem_biUnion.mpr ⟨j,hj,hi⟩))

theorem mean_prod_disjoint {β:Type*} [DecidableEq β] (J:Finset β)
    (S:β → Finset ι) (w:β → (ι → γ) → ℚ)
    (hw:∀j∈J,DependsOn (S j) (w j))
    (hd:∀j∈J,∀k∈J,j ≠ k → Disjoint (S j) (S k)):
    mean (fun f=>∏j∈J,w j f)=∏j∈J,mean (w j):=by
  classical
  induction J using Finset.induction_on with
  | empty=>simp [mean,Fintype.card_ne_zero]
  | @insert j J hj ih=>
    have hsub:∀k∈J,k∈insert j J:=fun k hk=>Finset.mem_insert_of_mem hk
    have hj':j∈insert j J:=Finset.mem_insert_self _ _
    have hdis:Disjoint (S j) (J.biUnion S):=by
      apply Finset.disjoint_left.mpr
      intro i hi H
      obtain ⟨k,hk,hki⟩:=Finset.mem_biUnion.mp H
      exact Finset.disjoint_left.mp (hd j hj' k (hsub k hk) (fun he=>hj (he.symm ▸ hk))) hi hki
    have HH:DependsOn (J.biUnion S) (fun f=>∏k∈J,w k f):=depends_prod J S w (fun k hk=>hw k (hsub k hk))
    have Hdep:=mean_mul_disjoint (S j) (J.biUnion S) (w j) (fun f=>∏k∈J,w k f) hdis (hw j hj') HH
    simp only [Finset.prod_insert hj]
    rw [Hdep,ih (fun k hk=>hw k (hsub k hk)) (fun k hk l hl hne=>hd k (hsub k hk) l (hsub l hl) hne)]

end
end Palindrome
#print axioms Palindrome.mean_mul_disjoint
#print axioms Palindrome.mean_prod_disjoint
