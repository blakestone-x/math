import SetDelete
import Mathlib.Data.Fintype.Perm
import Mathlib.Logic.Equiv.Set
namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset
open scoped BigOperators Nat
noncomputable section
attribute [local instance] Classical.propDecidable

def injectionImage {A V:Type*} [Fintype A] (e:A↪V) : Finset V := univ.map e

theorem injectionImage_card {A V:Type*} [Fintype A] (e:A↪V) :
    (injectionImage e).card=Fintype.card A := by simp [injectionImage]

theorem markedEquiv_image {L V:Type*} [Fintype L] [Fintype V] (J:Finset L) (e:J↪V) :
    markedImage ((markedEquiv J).symm e).1=injectionImage e := by
  ext v
  simp only [markedImage,mem_filter,mem_univ,true_and,injectionImage,mem_map]
  constructor
  · rintro ⟨l,hl⟩
    change (if h:l∈J then some (e ⟨l,h⟩) else none)=some v at hl
    by_cases h:l∈J
    · rw [dif_pos h] at hl
      exact ⟨⟨l,h⟩,Option.some.inj hl⟩
    · simp [h] at hl
  · rintro ⟨l,hl⟩
    refine ⟨l.1,?_⟩
    change (if h:l.1∈J then some (e ⟨l.1,h⟩) else none)=some v
    rw [dif_pos l.2]
    exact congrArg some hl

def injectionImageEquiv {A V:Type*} [Fintype A] (e:A↪V) :
    A ≃ (injectionImage e) where
  toFun a:=⟨e a,mem_map.mpr ⟨a,mem_univ _,rfl⟩⟩
  invFun v:=Classical.choose (mem_map.mp v.2)
  left_inv a:=by
    apply e.injective
    exact (Classical.choose_spec (mem_map.mp (show e a∈injectionImage e from mem_map.mpr ⟨a,mem_univ _,rfl⟩))).2
  right_inv v:=Subtype.ext (Classical.choose_spec (mem_map.mp v.2)).2

def imageFibreEquiv {A V:Type*} [Fintype A] (S:Finset V) :
    {e:A↪V // injectionImage e=S} ≃ (A ≃ S) where
  toFun e:=Equiv.ofBijective (fun a=> (⟨e.1 a,by
      exact Eq.mp (congrArg (fun T:Finset V=>e.1 a∈T) e.2)
        (mem_map.mpr ⟨a,mem_univ _,rfl⟩)⟩:S))
    ⟨fun a b h=>e.1.injective (congrArg Subtype.val h),
      fun v=>by
        have hv:v.1∈injectionImage e.1:=Eq.mp (congrArg (fun T:Finset V=>v.1∈T) e.2.symm) v.2
        obtain ⟨a,_,ha⟩:=mem_map.mp hv
        exact ⟨a,Subtype.ext ha⟩⟩
  invFun e:=⟨e.toEmbedding.trans ⟨Subtype.val,Subtype.val_injective⟩,by
    ext v
    constructor
    · intro h
      obtain ⟨a,_,ha⟩:=mem_map.mp h
      exact ha ▸ (e a).2
    · intro h
      exact mem_map.mpr ⟨e.symm ⟨v,h⟩,mem_univ _,by simp⟩⟩
  left_inv e:=by apply Subtype.ext; ext a; rfl
  right_inv e:=by ext a; rfl

theorem imageFibre_card {A V:Type*} [Fintype A] [Fintype V] (S:Finset V) (h:S.card=Fintype.card A) :
    Fintype.card {e:A↪V // injectionImage e=S}=(Fintype.card A)! := by
  rw [Fintype.card_congr (imageFibreEquiv S)]
  exact Fintype.card_equiv (Fintype.equivOfCardEq (by simpa using h.symm))

def graphSetHist {V:Type*} [Fintype V] (g:RootedGraph V) (j:ℕ)
    (z:ℤ×DegreePoly×DegreePoly×DegreePoly) : ℕ :=
  ((univ:Finset (Finset V)).filter (fun S=>S.card=j ∧ graphSetOutput g S=z)).card

theorem labelled_to_injection_hist {L V:Type*} [Fintype L] [Fintype V] (g:RootedGraph V)
    (J:Finset L) (z:ℤ×DegreePoly×DegreePoly×DegreePoly) :
    Hist (graphPolyOutput g) J z=
      ((univ:Finset (J↪V)).filter (fun e=>graphSetOutput g (injectionImage e)=z)).card := by
  unfold Hist
  rw [←Fintype.card_subtype,←Fintype.card_subtype]
  let e:=markedEquiv (V:=V) J
  have hh:∀a:J↪V,graphPolyOutput g (e.symm a).1=graphSetOutput g (injectionImage a) := by
    intro a
    rw [graphSetOutput_eq,markedEquiv_image]
  exact Fintype.card_congr
    {toFun:=fun f=>⟨e ⟨f.1,f.2.1⟩,by rw [←hh,e.symm_apply_apply]; exact f.2.2⟩,
      invFun:=fun a=>⟨(e.symm a.1).1,⟨(e.symm a.1).2,by rw [hh]; exact a.2⟩⟩,
      left_inv:=fun f=>by
        apply Subtype.ext
        change (e.symm (e ⟨f.1,f.2.1⟩)).1=f.1
        exact congrArg (fun q:{q:Partial L V // TreeAllocation.support q=J}=>q.1) (e.symm_apply_apply ⟨f.1,f.2.1⟩),
      right_inv:=fun a=>Subtype.ext (e.apply_symm_apply a.1)}

theorem injection_hist_factorial {A V:Type*} [Fintype A] [Fintype V] (g:RootedGraph V)
    (z:ℤ×DegreePoly×DegreePoly×DegreePoly) :
      ((univ:Finset (A↪V)).filter (fun e=>graphSetOutput g (injectionImage e)=z)).card =
      graphSetHist g (Fintype.card A) z * (Fintype.card A)! := by
  let B:Finset (Finset V):=univ.filter (fun S:Finset V=>S.card=Fintype.card A ∧ graphSetOutput g S=z)
  let C:Finset (A↪V):=univ.filter (fun e:A↪V=>graphSetOutput g (injectionImage e)=z)
  have hB:∀ e∈C,injectionImage e∈B:=by
    intro e he
    simp only [C,mem_filter,mem_univ,true_and] at he
    simp [B,injectionImage_card,he]
  change C.card=B.card*(Fintype.card A)!
  rw [Finset.card_eq_sum_card_fiberwise hB]
  have he:∀S∈B,(C.filter (fun e=>injectionImage e=S)).card=(Fintype.card A)! := by
    intro S hS
    have hS':S.card=Fintype.card A ∧ graphSetOutput g S=z := by simpa [B] using hS
    have hh:C.filter (fun e=>injectionImage e=S)=(univ:Finset (A↪V)).filter (fun e=>injectionImage e=S) := by
      ext e
      simp only [C,mem_filter,mem_univ,true_and]
      constructor
      · exact And.right
      · intro he; exact ⟨by rw [he]; exact hS'.2,he⟩
    rw [hh,←Fintype.card_subtype]
    exact imageFibre_card S hS'.1
  rw [Finset.sum_congr rfl he]
  simp

theorem labelled_hist_factorial {L V:Type*} [Fintype L] [Fintype V] (g:RootedGraph V)
    (J:Finset L) (z:ℤ×DegreePoly×DegreePoly×DegreePoly) :
    Hist (graphPolyOutput g) J z=graphSetHist g J.card z * (J.card)! := by
  rw [labelled_to_injection_hist,injection_hist_factorial]
  simp

theorem graphProfileEq_set {L V W:Type*} [Fintype L] [Fintype V] [Fintype W]
    {M:ℕ} {g:RootedGraph V} {h:RootedGraph W} (he:GraphProfileEq L M g h)
    (J:Finset L) (hJ:J.card<M) (z:ℤ×DegreePoly×DegreePoly×DegreePoly) :
    graphSetHist g J.card z=graphSetHist h J.card z := by
  have hh:=graphProfileEq_poly he J hJ z
  rw [labelled_hist_factorial,labelled_hist_factorial] at hh
  exact (Nat.mul_left_inj (Nat.ne_of_gt (Nat.factorial_pos _))).1 hh

#print axioms injectionImage_card
#print axioms markedEquiv_image
#print axioms injectionImageEquiv
#print axioms imageFibreEquiv
#print axioms imageFibre_card
#print axioms labelled_to_injection_hist
#print axioms injection_hist_factorial
#print axioms labelled_hist_factorial
#print axioms graphProfileEq_set

end
end TreeGraphBridge
