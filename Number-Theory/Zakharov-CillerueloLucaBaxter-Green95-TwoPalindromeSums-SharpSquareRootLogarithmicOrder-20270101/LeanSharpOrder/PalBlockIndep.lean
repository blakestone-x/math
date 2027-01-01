import PalBlock
import PalIndep
namespace Palindrome
open scoped BigOperators
noncomputable section
local instance (g n:ℕ):Fintype (FreeDigits g n):=inferInstanceAs (Fintype (Fin (g-1) × (Fin (half n-1) → Fin g)))
local instance (g m d:ℕ):Fintype (PairSample g m d):=inferInstanceAs (Fintype (FreeDigits g (m+d) × FreeDigits g m))

def supportWindow (L R d j:ℕ):Finset (Coords L R):=Bound L R d j∪Mid L R d j

def blockSupport (L R d:ℕ) (B:Finset ℕ):Finset (Coords L R):=B.biUnion (supportWindow L R d)

theorem support_far (L R d j k:ℕ) (h:j+d+2 ≤ k):
    Disjoint (supportWindow L R d j) (supportWindow L R d k):=by
  have H:=mid_cross_disjoint L R d j k (by omega)
  apply Finset.disjoint_left.mpr
  intro i hi hk
  rcases Finset.mem_union.mp hi with hi|hi <;> rcases Finset.mem_union.mp hk with hk|hk
  · exact Finset.disjoint_left.mp (boundary_inter_far L R d j k h) hi hk
  · exact Finset.disjoint_left.mp H.2.2 hi hk
  · exact Finset.disjoint_left.mp H.2.1 hi hk
  · exact Finset.disjoint_left.mp H.1 hi hk

theorem blockSupport_disjoint (L R d:ℕ) (B C:Finset ℕ)
    (h:∀j∈B,∀ k∈C,j+d+2 ≤ k ∨ k+d+2 ≤ j):
    Disjoint (blockSupport L R d B) (blockSupport L R d C):=by
  apply Finset.disjoint_left.mpr
  intro i hi hk
  obtain ⟨j,hj,hij⟩:=Finset.mem_biUnion.mp hi
  obtain ⟨k,hk,hik⟩:=Finset.mem_biUnion.mp hk
  rcases h j hj k hk with h|h
  · exact Finset.disjoint_left.mp (support_far L R d j k h) hij hik
  · exact Finset.disjoint_left.mp (support_far L R d k j h) hik hij

def MaskSuccess (g L R d j:ℕ) (hg:0<g) (f:Coords L R → Fin g):Prop:=
  ∀ i,f i∈globalMask g L R d j hg i

def maskBlockWeight (g L R d:ℕ) (hg:0<g) (B:Finset ℕ) (f:Coords L R → Fin g):ℚ:=by
  classical
  exact if ∃j∈B,MaskSuccess g L R d j hg f then 1/2 else 1

theorem mask_success_agree (g L R d j:ℕ) (hg:0<g) (f h:Coords L R → Fin g)
    (he:∀i∈supportWindow L R d j,f i=h i):
    MaskSuccess g L R d j hg f ↔ MaskSuccess g L R d j hg h:=by
  unfold MaskSuccess
  have H (i:Coords L R): f i∈globalMask g L R d j hg i ↔ h i∈globalMask g L R d j hg i:=by
    by_cases hi:i∈supportWindow L R d j
    · rw [he i hi]
    · have hB:i∉Bound L R d j:=fun h=>hi (Finset.mem_union_left _ h)
      have hM:i∉Mid L R d j:=fun h=>hi (Finset.mem_union_right _ h)
      simp [globalMask,hB,hM]
  exact ⟨fun hf i=>(H i).mp (hf i),fun hh i=>(H i).mpr (hh i)⟩

theorem mask_block_depends (g L R d:ℕ) (hg:0<g) (B:Finset ℕ):
    DependsOn (blockSupport L R d B) (maskBlockWeight g L R d hg B):=by
  intro f h he
  have H:(∃j∈B,MaskSuccess g L R d j hg f)↔(∃j∈B,MaskSuccess g L R d j hg h):=by
    constructor <;> rintro ⟨j,hj,hs⟩
    · exact ⟨j,hj,(mask_success_agree g L R d j hg f h (fun i hi=>he i (Finset.mem_biUnion.mpr ⟨j,hj,hi⟩))).mp hs⟩
    · exact ⟨j,hj,(mask_success_agree g L R d j hg f h (fun i hi=>he i (Finset.mem_biUnion.mpr ⟨j,hj,hi⟩))).mpr hs⟩
  unfold maskBlockWeight
  by_cases hf:∃j∈B,MaskSuccess g L R d j hg f
  · rw [if_pos hf,if_pos (H.mp hf)]
  · rw [if_neg hf,if_neg (fun h'=>hf (H.mpr h'))]

def sampleBlockWeight (g m d:ℕ) (B:Finset ℕ) (x:PairSample g m d):ℚ:=by
  classical
  exact if ∃j∈B,SampleSuccess g m d j x then 1/2 else 1

theorem sample_weight_mask (g m d:ℕ) (hg:2 ≤ g) (B:Finset ℕ)
    (hs:∀j∈B,1 ≤ j  ∧  j+d+2 ≤ m/2) (x:PairSample g m d):
    sampleBlockWeight g m d B x=maskBlockWeight g (half (m+d)-1) (half m-1) d (by omega) B (fullCoord g m d x):=by
  have H:(∃j∈B,SampleSuccess g m d j x)↔(∃j∈B,MaskSuccess g (half (m+d)-1) (half m-1) d j (by omega) (fullCoord g m d x)):=by
    constructor <;> rintro ⟨j,hj,h⟩
    · exact ⟨j,hj,(actual_success_iff g m d j hg (hs j hj).1 (hs j hj).2 x).mp h⟩
    · exact ⟨j,hj,(actual_success_iff g m d j hg (hs j hj).1 (hs j hj).2 x).mpr h⟩
  unfold sampleBlockWeight maskBlockWeight
  by_cases hf:∃j∈B,SampleSuccess g m d j x
  · rw [if_pos hf,if_pos (H.mp hf)]
  · rw [if_neg hf,if_neg (fun h'=>hf (H.mpr h'))]

theorem pair_mean_coordinates (g m d:ℕ) (hg:2 ≤ g)
    (w:(Coords (half (m+d)-1) (half m-1) → Fin g) → ℚ):
    mean (fun x:PairSample g m d=>w (fullCoord g m d x))=mean w:=by
  classical
  let X:=Fin (g-1) × Fin (g-1)
  let Y:=Coords (half (m+d)-1) (half m-1) → Fin g
  let e:PairSample g m d≃X×Y:=sampleEquiv g m d
  have HC:Fintype.card (PairSample g m d)=Fintype.card X*Fintype.card Y:=by rw [Fintype.card_congr e,Fintype.card_prod]
  have Hsum:(∑x:PairSample g m d,w (fullCoord g m d x))=(Fintype.card X:ℚ)*(∑y:Y,w y):=by
    rw [Fintype.sum_equiv e (fun x=>w (fullCoord g m d x)) (fun p=>w p.2) (fun x=>rfl),Fintype.sum_prod_type]
    simp [Finset.sum_const,nsmul_eq_mul]
  unfold mean
  rw [Hsum,HC]
  push_cast
  have hX:(Fintype.card X:ℚ) ≠ 0:=by
    have HF:Fintype.card X=(g-1)^2:=by dsimp [X]; rw [Fintype.card_prod]; simp [pow_two]
    rw [HF]
    exact_mod_cast (pow_ne_zero 2 (show g-1 ≠ 0 by omega))
  have hY:(Fintype.card Y:ℚ) ≠ 0:=by
    have HF:Fintype.card Y=g^Fintype.card (Coords (half (m+d)-1) (half m-1)):=by dsimp [Y]; rw [Fintype.card_fun,Fintype.card_fin]
    rw [HF]
    exact_mod_cast (pow_ne_zero _ (show g ≠ 0 by omega))
  field_simp
  change (∑y:Y,w y)*(Fintype.card Y:ℚ)=(Fintype.card Y:ℚ)*∑y:Y,w y
  ring

theorem actual_block_independence {β:Type*} [DecidableEq β] (g m d:ℕ) (hg:2 ≤ g) (J:Finset β)
    (B:β → Finset ℕ)
    (hs:∀ b∈J,∀j∈B b,1 ≤ j  ∧  j+d+2 ≤ m/2)
    (hd:∀ b∈J,∀ c∈J,b ≠ c → ∀ j∈B b,∀ k∈B c,j+d+2 ≤ k ∨ k+d+2 ≤ j):
    mean (fun x:PairSample g m d=>∏b∈J,sampleBlockWeight g m d (B b) x)=
      ∏b∈J,mean (sampleBlockWeight g m d (B b)):=by
  classical
  let L:=half (m+d)-1
  let R:=half m-1
  let w:=fun b=>maskBlockWeight g L R d (by omega) (B b)
  have HE (b:β) (hb:b∈J):
      sampleBlockWeight g m d (B b)=fun x=>w b (fullCoord g m d x):=
    funext fun x=>sample_weight_mask g m d hg (B b) (hs b hb) x
  have Hprod:(fun x:PairSample g m d=>∏b∈J,sampleBlockWeight g m d (B b) x)=
      (fun x=>∏b∈J,w b (fullCoord g m d x)):=by
    funext x
    exact Finset.prod_congr rfl (fun b hb=>congrFun (HE b hb) x)
  rw [Hprod,pair_mean_coordinates g m d hg (fun f=>∏b∈J,w b f)]
  letI : Nonempty (Fin g):=⟨⟨0,by omega⟩⟩
  rw [mean_prod_disjoint J (fun b=>blockSupport L R d (B b)) w
    (fun b _=>mask_block_depends g L R d (by omega) (B b))
    (fun b hb c hc hne=>blockSupport_disjoint L R d (B b) (B c) (hd b hb c hc hne))]
  apply Finset.prod_congr rfl
  intro b hb
  rw [HE b hb,pair_mean_coordinates g m d hg]

end
end Palindrome
#print axioms Palindrome.support_far
#print axioms Palindrome.blockSupport_disjoint
#print axioms Palindrome.mask_block_depends
#print axioms Palindrome.sample_weight_mask
#print axioms Palindrome.pair_mean_coordinates
#print axioms Palindrome.actual_block_independence
