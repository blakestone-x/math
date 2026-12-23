import Increments
import Fill
import Mathlib.Data.Int.Interval

/-! Lift each negation orbit by one slope. The exceptions are a
controlled set of whole fibers, repaired in a separate construction. -/
namespace Transfer
open Finset
abbrev V (n q p : ℕ) := ZMod n × ZMod q × ZMod p
variable {n : ℕ} [NeZero n]

def slope (x : ZMod n) : ℕ := min x.val (-x).val

private theorem same_orbit (x y : ZMod n) (h : slope x = slope y) :
    x = y ∨ x = -y := by
  unfold slope at h
  rw [min_def,min_def] at h
  split at h <;> split at h <;> have he := ZMod.val_injective n h
  · exact .inl he
  · exact .inr he
  · exact .inr (by rw [← he, neg_neg])
  · exact .inl (neg_injective he)

theorem separate (S E : Finset (ZMod n))
    (hs : ∀ x ∈ S, -x ∈ S)
    (hc : ∀ z : ZMod n, z ∉ E → ∃ x ∈ S, ∃ y ∈ S, x+y=z) :
    ∃ A B : Finset (ZMod n), A.card ≤ S.card ∧ B.card ≤ E.card + 3*S.card + 1 ∧
      (∀ x ∈ A, -x ∈ A) ∧ (∀ x ∈ A, -x ≠ x) ∧
      ∀ z : ZMod n, z ∉ B → ∃ x ∈ A, ∃ y ∈ A, x+y=z ∧ slope x ≠ slope y := by
  let A := S.filter (fun x => -x ≠ x)
  let F := S.image (fun x => half n + x)
  let D := S.image (fun x => x+x)
  let B := insert 0 (D ∪ (F ∪ (S ∪ E)))
  refine ⟨A,B,card_filter_le _ _,?_,?_,fun _ hx => (mem_filter.mp hx).2,?_⟩
  · have := card_insert_le (0:ZMod n) (D ∪ (F ∪ (S ∪ E)))
    have := card_union_le D (F ∪ (S ∪ E))
    have := card_union_le F (S ∪ E)
    have := card_union_le S E
    have : F.card ≤ S.card := card_image_le
    have : D.card ≤ S.card := card_image_le
    unfold B
    omega
  · intro x hx
    obtain ⟨h,g⟩ := mem_filter.mp hx
    exact mem_filter.mpr ⟨hs _ h,fun e => g (neg_injective e)⟩
  intro z hz
  simp only [B,mem_insert,mem_union,not_or] at hz
  obtain ⟨no0,noD,noF,noS,noE⟩ := hz
  obtain ⟨x,hx,y,hy,he⟩ := hc z noE
  have keep (a b : ZMod n) (ha : a ∈ S) (hb : b ∈ S) (hab : a+b=z) : a ∈ A := by
    refine mem_filter.mpr ⟨ha,fun h => ?_⟩
    rcases fixed h with h|h
    · exact noS (by rwa [← hab,h,zero_add])
    · exact noF (mem_image.mpr ⟨b,hb,by rw [← h,hab]⟩)
  refine ⟨x,keep x y hx hy he,y,keep y x hy hx ((add_comm _ _).trans he),he,?_⟩
  intro h
  rcases same_orbit x y h with h|h
  · exact noD (mem_image.mpr ⟨y,hy,by rw [← he,h]⟩)
  · exact no0 (by rw [← he,h,neg_add_cancel])

def point (q p : ℕ) (x : ZMod n) (u : ℤ) : V n q p :=
  (x,↑u,↑((slope x:ℤ)*u))

theorem liftLines (q L : ℕ) (hq : 0 < q) (hpos : 0 < L)
    (hL : n.factorial ∣ L) (hp : L.Coprime (q+L))
    (A B : Finset (ZMod n)) (hs : ∀ x ∈ A, -x ∈ A) (hf : ∀ x ∈ A, -x ≠ x)
    (hc : ∀ z : ZMod n, z ∉ B → ∃ x ∈ A, ∃ y ∈ A, x+y=z ∧ slope x ≠ slope y) :
    ∃ T : Finset (V n q (q+L)), T.card ≤ A.card * (q + 2*(n+1)*L + 1) ∧
      (∀ x ∈ T, -x ∈ T) ∧ (∀ x ∈ T, -x ≠ x) ∧
      ∀ z : V n q (q+L), z.1 ∉ B → ∃ x ∈ T, ∃ y ∈ T, x+y=z := by
  let H := height n q L
  let I := Icc (-H) H
  let P := fun t : ZMod n × ℤ => point q (q+L) t.1 t.2
  let T := (A ×ˢ I).image P
  have incl (x : ZMod n) (hx : x ∈ A) (u : ℤ) (hu : |u| ≤ H) :
      point q (q+L) x u ∈ T :=
    mem_image.mpr ⟨(x,u),mem_product.mpr ⟨hx, mem_Icc.mpr (abs_le.mp hu)⟩,rfl⟩
  refine ⟨T,?_,?_,?_,?_⟩
  · apply card_image_le.trans
    rw [card_product]
    apply Nat.mul_le_mul_left
    unfold I H height
    rw [Int.card_Icc, Int.toNat_le]
    rw [mul_assoc 2]
    push_cast
    omega
  · intro a ha
    obtain ⟨⟨x,u⟩,h,rfl⟩ := mem_image.mp ha
    obtain ⟨hx,hu⟩ := mem_product.mp h
    have e : -P (x,u) = point q (q+L) (-x) (-u) := by
      simp [P,point,slope,min_comm]
    rw [e]
    exact incl _ (hs _ hx) _ (by rw [abs_neg]; exact abs_le.mpr (mem_Icc.mp hu))
  · intro a ha e
    obtain ⟨⟨x,u⟩,h,rfl⟩ := mem_image.mp ha
    exact hf x (mem_product.mp h).1 (congrArg Prod.fst e)
  · rintro ⟨z,s,t⟩ h
    obtain ⟨x,hx,y,hy,he,hne⟩ := hc z h
    obtain ⟨u,v,hu,hv,huv,hst⟩ := solve n q L _ _ hq hpos hL hp
      (lt_of_le_of_lt (min_le_left _ _) x.val_lt)
      (lt_of_le_of_lt (min_le_left _ _) y.val_lt) hne s t
    exact ⟨_,incl x hx _ hu,_,incl y hy _ hv,Prod.ext he (Prod.ext huv hst)⟩

#print axioms liftLines
end Transfer
