import PalFullSample
namespace Palindrome
open scoped BigOperators
noncomputable section
local instance (L R:ℕ):Fintype (Coords L R):=inferInstanceAs (Fintype (Fin L ⊕ Fin R))

def sampleProbability (g m d:ℕ) (E:PairSample g m d → Prop):ℚ:=
  (Nat.card {x:PairSample g m d // E x}:ℚ)/(Nat.card (PairSample g m d):ℚ)

def sampleMaskEquiv (g m d:ℕ) (A:Coords (half (m+d)-1) (half m-1) → Finset (Fin g)):
    {x:PairSample g m d // ∀ i,fullCoord g m d x i∈A i} ≃
    (Fin (g-1) × Fin (g-1)) × {f:Coords (half (m+d)-1) (half m-1) → Fin g // ∀i,f i∈A i} where
  toFun x:=((sampleEquiv g m d x.val).1,⟨(sampleEquiv g m d x.val).2,x.property⟩)
  invFun x:=⟨(sampleEquiv g m d).symm (x.1,x.2.val),by
    have H:= (sampleEquiv g m d).apply_symm_apply (x.1,x.2.val)
    have H' := congrArg Prod.snd H
    change fullCoord g m d ((sampleEquiv g m d).symm (x.1,x.2.val))=x.2.val at H'
    rw [H']
    exact x.2.property⟩
  left_inv x:=Subtype.ext ((sampleEquiv g m d).symm_apply_apply x.val)
  right_inv x:=by
    apply Prod.ext
    · change ((sampleEquiv g m d) ((sampleEquiv g m d).symm (x.1,x.2.val))).1=x.1
      exact congrArg Prod.fst ((sampleEquiv g m d).apply_symm_apply (x.1,x.2.val))
    · apply Subtype.ext
      change ((sampleEquiv g m d) ((sampleEquiv g m d).symm (x.1,x.2.val))).2=x.2.val
      exact congrArg Prod.snd ((sampleEquiv g m d).apply_symm_apply (x.1,x.2.val))

theorem sample_mask_prob (g m d:ℕ) (hg:2 ≤ g) (A:Coords (half (m+d)-1) (half m-1) → Finset (Fin g)):
    sampleProbability g m d (fun x=>∀i,fullCoord g m d x i∈A i)=coordProbability g A:=by
  classical
  unfold sampleProbability coordProbability
  rw [Nat.card_congr (sampleMaskEquiv g m d A),Nat.card_congr (sampleEquiv g m d)]
  simp only [Nat.card_prod,Nat.card_fin]
  have HF:Nat.card (Coords (half (m+d)-1) (half m-1) → Fin g)=g^Fintype.card (Coords (half (m+d)-1) (half m-1)):=by
    rw [Nat.card_eq_fintype_card,Fintype.card_fun,Fintype.card_fin]
  rw [HF]
  push_cast [show 1 ≤ g by omega]
  have h0:(g:ℚ)-1 ≠ 0:=by
    have H:(1:ℚ)<g:=by exact_mod_cast (show 1<g by omega)
    linarith
  have h1:(g:ℚ) ≠ 0:=by exact_mod_cast (show g ≠ 0 by omega)
  field_simp

def SampleSuccess (g m d j:ℕ) (x:PairSample g m d):Prop:=
  Successful (g:ℤ) m d (freeDecode g (m+d) x.1) (freeDecode g m x.2) j

theorem literal_sample_probability (g m d j:ℕ) (hg:2 ≤ g) (hj:1 ≤ j) (hw:j+d+2 ≤ m/2):
    sampleProbability g m d (SampleSuccess g m d j)=(((g:ℚ)-1)/g)^4/(g:ℚ)^d:=by
  have H:Nat.card {x:PairSample g m d // SampleSuccess g m d j x}=
      Nat.card {x:PairSample g m d // ∀i,fullCoord g m d x i∈globalMask g (half (m+d)-1) (half m-1) d j (by omega) i}:=
    Nat.card_congr (Equiv.subtypeEquivRight (actual_success_iff g m d j hg hj hw))
  unfold sampleProbability
  rw [H]
  change sampleProbability g m d (fun x=>∀i,fullCoord g m d x i∈globalMask g (half (m+d)-1) (half m-1) d j (by omega) i)=_
  rw [sample_mask_prob g m d hg]
  exact global_probability g (half (m+d)-1) (half m-1) d j hg hj (eligible_bounds m d j hj hw).1 (eligible_bounds m d j hj hw).2

theorem literal_pair_mask (g m d j k:ℕ) (hg:2 ≤ g) (hj:1 ≤ j) (hk:1 ≤ k)
    (hwj:j+d+2 ≤ m/2) (hwk:k+d+2 ≤ m/2):
    sampleProbability g m d (fun x=>SampleSuccess g m d j x  ∧  SampleSuccess g m d k x)=
      coordProbability g (fun i=>globalMask g (half (m+d)-1) (half m-1) d j (by omega) i∩
          globalMask g (half (m+d)-1) (half m-1) d k (by omega) i):=by
  let A:=fun i=>globalMask g (half (m+d)-1) (half m-1) d j (by omega) i∩
          globalMask g (half (m+d)-1) (half m-1) d k (by omega) i
  have H(x:PairSample g m d):(SampleSuccess g m d j x  ∧  SampleSuccess g m d k x)↔∀i,fullCoord g m d x i∈A i:=by
    change (Successful (g:ℤ) m d (freeDecode g (m+d) x.1) (freeDecode g m x.2) j  ∧ 
      Successful (g:ℤ) m d (freeDecode g (m+d) x.1) (freeDecode g m x.2) k)↔_
    rw [actual_success_iff g m d j hg hj hwj,actual_success_iff g m d k hg hk hwk]
    simp only [A,Finset.mem_inter]
    exact ⟨fun h i=>⟨h.1 i,h.2 i⟩,fun h=>⟨fun i=>(h i).1,fun i=>(h i).2⟩⟩
  have HC:=Nat.card_congr (Equiv.subtypeEquivRight H)
  unfold sampleProbability
  rw [HC]
  exact sample_mask_prob g m d hg A

end
end Palindrome
#print axioms Palindrome.sample_mask_prob
#print axioms Palindrome.literal_sample_probability
#print axioms Palindrome.literal_pair_mask
