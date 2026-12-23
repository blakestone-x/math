import Projection

/-! Finite guarantee in the product, with the two error terms separated. -/
namespace Parity
open Finset Transfer

set_option maxHeartbeats 1500000

def cost (w p q L r M h : ℕ) := p * width w q L * width (p-1) r M + w*(q+L)*h

def loss (w d p q L r M : ℕ) :=
  (3*d+1)*(q*((q+L)*(r*(r+M)))) + 2*w*(q*((q+L)*(2*(r/p+1)*(r+M))))

theorem enumerate {w p : ℕ} (A : Finset (ZMod w)) (ha : A.card ≤ p-1) :
    ∃ f : ℕ → ZMod w, ∀ x ∈ A, ∃ k < p-1, f k = x := by
  classical
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card A ≤ Fintype.card (Fin (p-1)) by simpa using ha)
  let g (x : A) := (e x).val
  let f (i : ℕ) := if h : ∃ x, g x = i then h.choose.val else (0:ZMod w)
  refine ⟨f,fun x hx => ⟨g ⟨x,hx⟩,(e ⟨x,hx⟩).isLt,?_⟩⟩
  have h : ∃ y, g y = g ⟨x,hx⟩ := ⟨_,rfl⟩
  rw [show f (g ⟨x,hx⟩) = _ from dite_eq_left h]
  exact congrArg Subtype.val (e.injective (Fin.ext h.choose_spec))

theorem two_layers {w p d q L r M h : ℕ} [NeZero w] [Fact p.Prime]
    (hq : 0 < q) (hL : 0 < L) (hL' : w.factorial ∣ L) (hc : L.Coprime (q+L))
    (hr : 0 < r) (hM : 0 < M) (hM' : (p-1).factorial ∣ M) (hd : M.Coprime (r+M))
    (he : r+M=p*h) (hp : d < p)
    (S : Finset (ZMod w)) (hs : S.card ≤ d) (hn : ∀ x ∈ S, -x ∈ S)
    (ha : ∀ z : ZMod w, ∃ x ∈ S, ∃ y ∈ S, x+y=z) :
    ∃ T E : Finset (Space w q (q+L) r (r+M)),
      T.card ≤ cost w p q L r M h ∧ E.card ≤ loss w d p q L r M ∧
      (∀ x ∈ T, -x ∈ T) ∧
      ∀ z, z ∉ E → ∃ x ∈ T, ∃ y ∈ T, x+y=z := by
  classical
  let : NeZero q := ⟨hq.ne'⟩
  let : NeZero r := ⟨hr.ne'⟩
  let : NeZero (q+L) := ⟨by omega⟩
  let : NeZero (r+M) := ⟨by omega⟩
  obtain ⟨A,B,hA,hB,hneg,_,hrep⟩ := separate S ∅ hn (fun z _ => ha z)
  obtain ⟨f,hf⟩ := enumerate (p:=p) A (by omega)
  obtain ⟨Y,hy,hY⟩ := build f p q L r M
  obtain ⟨X,hx,negX,putX⟩ := odd_set (w:=w) (q:=q) (R:=q+L) (r:=r) p h he
  let E₁ : Finset (Space w q (q+L) r (r+M)) :=
    (B.image (dbl w)) ×ˢ (univ ×ˢ (univ ×ˢ (univ ×ˢ univ)))
  let E₂ : Finset (Space w q (q+L) r (r+M)) :=
    univ ×ˢ (univ ×ˢ (univ ×ˢ (bad p r ×ˢ univ)))
  refine ⟨Y ∪ X,E₁ ∪ E₂,(card_union_le _ _).trans (Nat.add_le_add hy hx),
    (card_union_le _ _).trans (Nat.add_le_add ?_ ?_),?_,?_⟩
  · have le : (B.image (dbl w)).card ≤ 3*d+1 := by
      rw [card_empty] at hB
      exact card_image_le.trans (by omega)
    simp only [E₁,card_product,card_univ,ZMod.card]
    exact Nat.mul_le_mul_right _ le
  · simp only [E₂,card_product,card_univ,ZMod.card]
    exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _
      (Nat.mul_le_mul_right _ (bad_card p r))))
  · intro x ht
    exact mem_union.mpr ((mem_union.mp ht).imp (hY.neg x) (negX x))
  rintro ⟨z,s,t,v,c⟩ hz
  rcases parity_cases z with ⟨a,rfl⟩|⟨a,rfl⟩
  · have hb : a ∉ B := by
      intro g
      exact hz (mem_union.mpr (.inl (mem_product.mpr ⟨mem_image_of_mem _ g,by simp⟩)))
    obtain ⟨i,hi,j,hj,eq⟩ := even_sum hY hq hL hL' hc hr hM hM' hd A hneg hf a (hrep a hb) s t v c
    exact ⟨_,mem_union.mpr (.inl hi),_,mem_union.mpr (.inl hj),eq⟩
  · have hv : v ∉ bad p r := by
      intro g
      exact hz (mem_union.mpr (.inr (by simp [E₂,g])))
    have h₁ (n x y : ℕ) : (x:ℤ)/2 ≤ height n x y := by
      unfold height
      exact le_add_of_nonneg_right (by positivity)
    obtain ⟨i,hi,j,hj,eq⟩ := odd_sum hY (h₁ _ _ _) (h₁ _ _ _) ⟨h,he⟩ X putX a s t v c hv
    exact ⟨_,mem_union.mpr (.inr hi),_,mem_union.mpr (.inl hj),eq⟩

#print axioms two_layers
end Parity
