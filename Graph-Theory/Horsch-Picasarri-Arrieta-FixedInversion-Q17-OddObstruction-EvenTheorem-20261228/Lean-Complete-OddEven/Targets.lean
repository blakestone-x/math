import Strong

namespace FixedInversion
open Finset
open scoped BigOperators

variable {V : Type*} [Fintype V] [DecidableEq V]

theorem triangle_degree (T : Tour V) (a b c : V) (hab : a≠b) (hac : a≠c) (hbc : b≠c)
    (h1 : T.arc a b=true) (h2 : T.arc b c=true) (h3 : T.arc c a=true) :
    ∀ x, (T.invert {a,b,c}).out x=T.out x := by
  classical
  let S : Finset V := {a,b,c}
  have hS : S.card=3 := by simp [S,hab,hac,hbc]
  have h4 : T.arc b a=false := by rw [T.opposite b a (Ne.symm hab),h1]; rfl
  have h5 : T.arc c b=false := by rw [T.opposite c b (Ne.symm hbc),h2]; rfl
  have h6 : T.arc a c=false := by rw [T.opposite a c hac,h3]; rfl
  intro x
  by_cases hx : x∈S
  · have hid := selected_degree_identity T S x hx
    have hi : ∑ y ∈ S, bit (T.arc x y)=1 := by
      unfold S
      rw [sum_insert (by simp [hab,hac]),sum_insert (by simp [hbc]),sum_singleton]
      simp [S] at hx
      rcases hx with rfl|rfl|rfl <;> simp_all [T.loopless,bit]
    have hdec : T.out x=(∑ y ∈ Sᶜ, bit (T.arc x y))+1 := by
      unfold Tour.out
      rw [←sum_compl_add_sum S,hi]
    rw [hS] at hid
    change (T.invert S).out x = T.out x
    omega
  · exact invert_out_unselected T S x hx

def triA (k : ℕ) : Fin (2*k+1) := 0
def triB (k : ℕ) : Fin (2*k+1) := ⟨k,by omega⟩
def triC (k : ℕ) (hk : 1≤k) : Fin (2*k+1) := ⟨k+1,by omega⟩

theorem tri_distinct (k : ℕ) (hk : 1≤k) : triA k ≠ triB k ∧ triA k ≠ triC k hk ∧ triB k ≠ triC k hk := by
  simp [triA,triB,triC,Fin.ext_iff]
  omega

theorem tri_directions (k : ℕ) (hk : 1≤k) :
    (cyclic k).arc (triA k) (triB k)=true ∧ (cyclic k).arc (triB k) (triC k hk)=true ∧
      (cyclic k).arc (triC k hk) (triA k)=true := by
  simp [cyclic,cyclicArc,triA,triB,triC,dist]
  omega

def triSet (k : ℕ) (hk : 1≤k) : Finset (Fin (2*k+1)) := {triA k,triB k,triC k hk}

theorem flipped_regular (k : ℕ) (hk : 1≤k) (x : Fin (2*k+1)) :
    ((cyclic k).invert (triSet k hk)).out x=k := by
  obtain ⟨h1,h2,h3⟩ := tri_distinct k hk
  obtain ⟨h4,h5,h6⟩ := tri_directions k hk
  rw [triSet,triangle_degree _ _ _ _ h1 h2 h3 h4 h5 h6,cyclic_out]

theorem flipped_strong (k : ℕ) (hk : 1≤k) :
    ((cyclic k).invert (triSet k hk)).strong k :=
  regular_strong _ k (by simp) (flipped_regular k hk)

def attach (k m : ℕ) (C : Tour (Fin (2*k+1))) : Tour (Fin (2*k+1) ⊕ Fin m) where
  arc x y := match x,y with
  | .inl x,.inl y => C.arc x y
  | .inr _,.inl y => decide (y.val<k)
  | .inl x,.inr _ => decide (k≤x.val)
  | .inr x,.inr y => decide (x<y)
  loopless := by
    intro x
    cases x
    · exact C.loopless _
    · simp
  opposite := by
    intro x y h
    cases x with
    | inl x =>
      cases y with
      | inl y => exact C.opposite x y (fun hh => h (congrArg Sum.inl hh))
      | inr y =>
        change decide (k ≤ x.val) = !decide (x.val < k)
        by_cases h : x.val < k
        · simp [h,not_le_of_gt h]
        · simp [h,Nat.le_of_not_gt h]
    | inr x =>
      cases y with
      | inl y =>
        change decide (y.val < k) = !decide (k ≤ y.val)
        by_cases h : y.val < k
        · simp [h,not_le_of_gt h]
        · simp [h,Nat.le_of_not_gt h]
      | inr y =>
        have hxy : x≠y := fun hh => h (congrArg Sum.inr hh)
        change decide (x<y) = !decide (y<x)
        by_cases hh : x<y
        · simp [hh,not_lt_of_ge hh.le]
        · have hlt : y<x := lt_of_le_of_ne (le_of_not_gt hh) (Ne.symm hxy)
          simp [hh,hlt]

theorem attach_out (k m : ℕ) (C : Tour (Fin (2*k+1))) (w : Fin m) :
    ∑ v : Fin (2*k+1), bit ((attach k m C).arc (.inr w) (.inl v)) = k := by
  simp [attach,bit]
  have h : (univ.filter (fun v : Fin (2*k+1) => v.val<k)) = univ.image (Fin.castLE (show k≤2*k+1 by omega)) := by
    ext v
    simp only [mem_filter,mem_univ,true_and,mem_image]
    constructor
    · intro hv
      exact ⟨⟨v.val,hv⟩,Fin.ext rfl⟩
    · rintro ⟨x,rfl⟩
      exact x.isLt
  rw [h]
  rw [card_image_of_injective _ (Fin.castLE_injective _),card_univ,Fintype.card_fin]

theorem attach_in (k m : ℕ) (C : Tour (Fin (2*k+1))) (w : Fin m) :
    ∑ v : Fin (2*k+1), bit ((attach k m C).arc (.inl v) (.inr w)) = k+1 := by
  have h := attach_out k m C w
  have hh : ∑ v : Fin (2*k+1), (bit ((attach k m C).arc (.inr w) (.inl v)) +
      bit ((attach k m C).arc (.inl v) (.inr w))) = ∑ _v : Fin (2*k+1), 1 := by
    apply sum_congr rfl
    intro v _
    simpa using arc_pair (attach k m C) (.inr w) (.inl v)
  rw [sum_add_distrib,h] at hh
  simp at hh
  omega

theorem attach_strong (k m : ℕ) (C : Tour (Fin (2*k+1))) (hC : C.strong k) :
    (attach k m C).strong k :=
  extension_strong _ C k hC (fun _ _ => rfl)
    (fun w => by rw [attach_out])
    (fun w => by rw [attach_in]; omega)

def fullTri (k m : ℕ) (hk : 1≤k) : Finset (Fin (2*k+1) ⊕ Fin m) :=
  (triSet k hk).image Sum.inl

theorem fullTri_card (k m : ℕ) (hk : 1≤k) : (fullTri k m hk).card=3 := by
  obtain ⟨h1,h2,h3⟩ := tri_distinct k hk
  rw [fullTri,card_image_of_injective _ Sum.inl_injective]
  simp [triSet,h1,h2,h3]

theorem attach_flip (k m : ℕ) (hk : 1≤k) :
    (attach k m (cyclic k)).invert (fullTri k m hk) =
      attach k m ((cyclic k).invert (triSet k hk)) := by
  have he : ∀ x y, ((attach k m (cyclic k)).invert (fullTri k m hk)).arc x y =
    (attach k m ((cyclic k).invert (triSet k hk))).arc x y := by
    intro x y
    cases x <;> cases y <;> simp [Tour.invert,attach,fullTri]
  cases ha : (attach k m (cyclic k)).invert (fullTri k m hk)
  cases hb : attach k m ((cyclic k).invert (triSet k hk))
  rw [ha,hb] at he
  congr
  funext x y
  exact he x y

#print axioms triangle_degree
#print axioms triA
#print axioms triB
#print axioms triC
#print axioms tri_distinct
#print axioms tri_directions
#print axioms triSet
#print axioms flipped_regular
#print axioms flipped_strong
#print axioms attach
#print axioms attach_out
#print axioms attach_in
#print axioms attach_strong
#print axioms fullTri
#print axioms fullTri_card
#print axioms attach_flip

end FixedInversion
