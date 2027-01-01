import PalSelect
import PalActualCount
namespace Palindrome
open scoped BigOperators
noncomputable section
local instance (g n:ℕ):Fintype (FreeDigits g n):=inferInstanceAs (Fintype (Fin (g-1) × (Fin (half n-1) → Fin g)))
local instance (g m d:ℕ):Fintype (PairSample g m d):=inferInstanceAs (Fintype (FreeDigits g (m+d) × FreeDigits g m))

def sampleValues (g m d:ℕ) (x:PairSample g m d):ℤ×ℤ:=
  (val (g:ℤ) (m+d) (freeDecode g (m+d) x.1),val (g:ℤ) m (freeDecode g m x.2))

theorem sampleValues_mem (g m d:ℕ) (hg:2 ≤ g) (hm:0<m) (x:PairSample g m d):
    sampleValues g m d x∈numericPairs g m d:=by
  exact Finset.mem_product.mpr
    ⟨(mem_numericP g (m+d) hg (by omega) _).mpr ⟨_,decode_pal g (m+d) hg (by omega) x.1,rfl⟩,
      (mem_numericP g m hg hm _).mpr ⟨_,decode_pal g m hg hm x.2,rfl⟩⟩

theorem sampleValues_injective (g m d:ℕ) (hg:2 ≤ g) (hm:0<m):
    Function.Injective (sampleValues g m d):=by
  intro x y he
  apply Prod.ext
  · have H:val (g:ℤ) (m+d) (freeDecode g (m+d) x.1)=val (g:ℤ) (m+d) (freeDecode g (m+d) y.1):=congrArg Prod.fst he
    have H':=val_inj_pal (g:ℤ) (by omega) (m+d) _ _ (decode_pal g (m+d) hg (by omega) x.1) (decode_pal g (m+d) hg (by omega) y.1) H
    apply (freeEquiv g (m+d) hg (by omega)).injective
    exact Subtype.ext H'
  · have H:val (g:ℤ) m (freeDecode g m x.2)=val (g:ℤ) m (freeDecode g m y.2):=congrArg Prod.snd he
    have H':=val_inj_pal (g:ℤ) (by omega) m _ _ (decode_pal g m hg hm x.2) (decode_pal g m hg hm y.2) H
    apply (freeEquiv g m hg hm).injective
    exact Subtype.ext H'

def sampleNumericEquiv (g m d:ℕ) (hg:2 ≤ g) (hm:0<m):
    PairSample g m d ≃ {x:ℤ×ℤ // x∈numericPairs g m d}:=
  Equiv.ofBijective (fun x=>⟨sampleValues g m d x,sampleValues_mem g m d hg hm x⟩) (by
    constructor
    · intro x y H
      exact sampleValues_injective g m d hg hm (congrArg Subtype.val H)
    · intro x
      obtain ⟨h1,h2⟩:=Finset.mem_product.mp x.property
      obtain ⟨p,hp,he⟩:=(mem_numericP g (m+d) hg (by omega) x.val.1).mp h1
      obtain ⟨q,hq,hf⟩:=(mem_numericP g m hg hm x.val.2).mp h2
      refine ⟨(freeEncode g (m+d) hg (by omega) ⟨p,hp⟩,freeEncode g m hg hm ⟨q,hq⟩),?_⟩
      apply Subtype.ext
      apply Prod.ext
      · change val (g:ℤ) (m+d) (freeDecode g (m+d) (freeEncode g (m+d) hg (by omega) ⟨p,hp⟩))=x.val.1
        rw [decode_encode g (m+d) hg (by omega) ⟨p,hp⟩,he]
      · change val (g:ℤ) m (freeDecode g m (freeEncode g m hg hm ⟨q,hq⟩))=x.val.2
        rw [decode_encode g m hg hm ⟨q,hq⟩,hf])

theorem sample_fiber_bound (g m d:ℕ) (hg:2 ≤ g) (hm:0<m) (x:PairSample g m d):
    2^(chosenWindows g m d x).card ≤ repCount (numericPairs g m d) (fun z=>z.1+z.2)
      ((sampleValues g m d x).1+(sampleValues g m d x).2):=by
  have H:=chosen_valid g m d x
  exact actual_fiber_lower g m d hg hm (chosenWindows g m d x) _ _ (decode_pal g (m+d) hg (by omega) x.1)
    (decode_pal g m hg hm x.2) H.1 H.2

theorem finite_upper_bound (g m d:ℕ) (hg:2 ≤ g) (hm:0<m):
    let a:ℚ:=(((g:ℚ)-1)/g)^4
    (((numericPairs g m d).image (fun x=>x.1+x.2)).card:ℚ) ≤ 
      ((numericPairs g m d).card:ℚ)*(1-a/(1+8*a))^(layoutBlocks g m d).card:=by
  classical
  dsimp only
  let A:=numericPairs g m d
  let e:=sampleNumericEquiv g m d hg hm
  let f:ℤ×ℤ → ℤ:=fun x=>x.1+x.2
  have Hsum:(∑x∈A,1/(repCount A f (f x):ℚ))=
      ∑x:PairSample g m d,1/(repCount A f (f (sampleValues g m d x)):ℚ):=by
    rw [←Finset.sum_coe_sort]
    exact Fintype.sum_equiv e.symm (fun x=>1/(repCount A f (f x.val):ℚ))
      (fun x=>1/(repCount A f (f (sampleValues g m d x)):ℚ)) (fun x=>by have H:=e.apply_symm_apply x; have h:=congrArg Subtype.val H; change sampleValues g m d (e.symm x)=x.val at h; change 1/(repCount A f (f x.val):ℚ)=1/(repCount A f (f (sampleValues g m d (e.symm x))):ℚ); rw [h])
  change ((A.image f).card:ℚ) ≤ _
  rw [reciprocal_image A f,Hsum]
  have Hbound:(∑x:PairSample g m d,1/(repCount A f (f (sampleValues g m d x)):ℚ)) ≤ 
      ∑x:PairSample g m d,(1/2:ℚ)^(chosenWindows g m d x).card:=by
    apply Finset.sum_le_sum
    intro x _
    have H:=sample_fiber_bound g m d hg hm x
    have H' : ((2:ℚ)^(chosenWindows g m d x).card) ≤ repCount A f (f (sampleValues g m d x)):=by exact_mod_cast H
    rw [div_pow,one_pow]
    exact one_div_le_one_div_of_le (by positivity) H'
  apply Hbound.trans
  simp_rw [chosen_weight_product]
  have HC:Fintype.card (PairSample g m d)=A.card:=by rw [Fintype.card_congr e,Fintype.card_coe]
  have H:=layout_mean_bound g m d hg
  dsimp [mean] at H
  have hN:0<(Fintype.card (PairSample g m d):ℚ):=by
    have x:PairSample g m d:=((⟨0,by omega⟩,fun _=>⟨0,by omega⟩),(⟨0,by omega⟩,fun _=>⟨0,by omega⟩))
    exact_mod_cast (Fintype.card_pos_iff.mpr ⟨x⟩)
  have HH:=(div_le_iff₀ hN).mp H
  rw [HC] at HH
  simpa [mul_comm] using HH

end
end Palindrome
#print axioms Palindrome.sampleValues_mem
#print axioms Palindrome.sampleValues_injective
#print axioms Palindrome.sample_fiber_bound
#print axioms Palindrome.finite_upper_bound
