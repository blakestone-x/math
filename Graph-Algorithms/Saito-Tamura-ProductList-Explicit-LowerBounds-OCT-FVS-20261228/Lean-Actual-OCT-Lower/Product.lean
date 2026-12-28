import Obstruction

namespace OCTLower
open Finset
open scoped BigOperators

structure Product (r t : ℕ) where
  q : ℕ
  factor : Fin q → Finset (Vertex r t)
  nonempty : ∀ i, (factor i).Nonempty
  disjoint : ∀ i j, i≠j → Disjoint (factor i) (factor j)
  valid : ∀ f : Fin q→Vertex r t, (∀ i, f i∈factor i) → IsOCT (univ.image f)

def Product.covers {r t : ℕ} (C : Product r t) (D : Finset (Vertex r t)) :=
  ∀ i, ∃ x∈D, x∈C.factor i

theorem select_injective {r t : ℕ} (C : Product r t) (f : Fin C.q→Vertex r t) (hf : ∀ i, f i∈C.factor i) :
    Function.Injective f := by
  intro i j he
  by_contra hn
  exact (disjoint_left.mp (C.disjoint i j hn) (hf i)) (he ▸ hf j)

theorem choose_target {r t : ℕ} (C : Product r t) (_hq : C.q≤2*t) (a : Fin t→Fin r)
    (hcover : C.covers (target a)) :
    ∃ f : Fin C.q→Vertex r t, (∀ i, f i ∈ C.factor i) ∧ Function.Injective f ∧ univ.image f=target a := by
  classical
  choose f hfD hfC using hcover
  have hi := select_injective C f hfC
  have hs : univ.image f ⊆ target a := by
    intro x hx
    obtain ⟨i,_,rfl⟩ := mem_image.mp hx
    exact hfD i
  have hmin := minimum_lower _ (C.valid f hfC)
  have hc : (univ.image f).card=C.q := by rw [card_image_of_injective _ hi,card_univ,Fintype.card_fin]
  rw [hc] at hmin
  refine ⟨f,hfC,hi,?_⟩
  apply eq_of_subset_of_card_le hs
  rw [target_card,hc]
  exact hmin

def updated {r t : ℕ} (C : Product r t) (f : Fin C.q→Vertex r t) (i : Fin C.q) (y : Vertex r t) :=
  Function.update f i y

theorem updated_valid {r t : ℕ} (C : Product r t) (f : Fin C.q→Vertex r t)
    (hf : ∀ i, f i∈C.factor i) (i : Fin C.q) (y : Vertex r t) (hy : y∈C.factor i) :
    IsOCT (univ.image (updated C f i y)) := by
  apply C.valid
  intro k
  by_cases h : k=i
  · subst k; simpa [updated] using hy
  · simpa [updated,Function.update_of_ne h] using hf k

theorem confined_factor {r t : ℕ} (C : Product r t) (a : Fin t→Fin r)
    (f : Fin C.q→Vertex r t) (hf : ∀ i, f i∈C.factor i) (hi : Function.Injective f)
    (himg : univ.image f=target a) (i : Fin C.q) (j : Fin t) (l : Bool)
    (hx : f i=ring j l (targetCol (a j))) (y : Vertex r t) (hy : y∈C.factor i) :
    ∃ z : Fin (M r), y=ring j l z := by
  classical
  by_contra hn
  have ho := updated_valid C f hf i y hy
  obtain ⟨z,hz⟩ := ring_hit _ ho j l
  obtain ⟨k,_,hk⟩ := mem_image.mp hz
  by_cases hki : k=i
  · subst k
    exact hn ⟨z,by simpa [updated] using hk⟩
  · have hfk : f k=ring j l z := by simpa [updated,Function.update_of_ne hki] using hk
    have hm : ring j l z∈target a := by
      rw [←himg,←hfk]
      exact mem_image_of_mem f (mem_univ k)
    have hz' := (target_ring_mem a j l z).mp hm
    have he : f k=f i := by rw [hfk,hz',hx]
    exact hki (hi he)

theorem targetCol_injective {r : ℕ} : Function.Injective (targetCol (r:=r)) := by
  intro x y h
  apply Fin.ext
  have hh := congrArg Fin.val h
  simp [targetCol] at hh
  omega

theorem target_injective {r t : ℕ} : Function.Injective (target (r:=r) (t:=t)) := by
  intro a b h
  funext j
  apply targetCol_injective
  apply (target_ring_mem b j false _).mp
  rw [←h,target_ring_mem]

theorem product_one_target {r t : ℕ} (hr : 2≤r) (C : Product r t) (hq : C.q≤2*t)
    (a b : Fin t→Fin r) (ha : C.covers (target a)) (hb : C.covers (target b)) : a=b := by
  classical
  obtain ⟨f,hf,hfi,hfimg⟩ := choose_target C hq a ha
  obtain ⟨g,hg,hgi,hgimg⟩ := choose_target C hq b hb
  funext j
  by_contra hneq
  have hy : ring j true (targetCol (b j))∈target b := (target_ring_mem b j true _).mpr rfl
  rw [←hgimg] at hy
  obtain ⟨i,_,hgi'⟩ := mem_image.mp hy
  have hgiC : ring j true (targetCol (b j))∈C.factor i := hgi' ▸ hg i
  have hfiD : f i∈target a := by rw [←hfimg]; exact mem_image_of_mem f (mem_univ _)
  obtain ⟨k,l,hfi'⟩ := (target_mem_iff a _).mp hfiD
  obtain ⟨z,hz⟩ := confined_factor C a f hf hfi hfimg i k l hfi' _ hgiC
  simp [ring] at hz
  obtain ⟨rfl,rfl,_⟩ := hz
  let y := ring j true (targetCol (b j))
  let D := univ.image (updated C f i y)
  have hD : IsOCT D := updated_valid C f hf i y hgiC
  apply mixed_obstruction hr D j (a j) (b j) hneq _ _ hD
  · intro x hx hmem
    obtain ⟨w,_,hw⟩ := mem_image.mp hmem
    by_cases hwi : w=i
    · subst w
      simp [updated,y,ring] at hw
    · have he : f w=ring j false x := by simpa [updated,Function.update_of_ne hwi] using hw
      have hh : ring j false x∈target a := by rw [←he,←hfimg]; exact mem_image_of_mem _ (mem_univ _)
      exact hx ((target_ring_mem a j false x).mp hh)
  · intro x hx hmem
    obtain ⟨w,_,hw⟩ := mem_image.mp hmem
    by_cases hwi : w=i
    · subst w
      simp [updated,y,ring] at hw
      exact hx hw.symm
    · have he : f w=ring j true x := by simpa [updated,Function.update_of_ne hwi] using hw
      have hh : ring j true x∈target a := by rw [←he,←hfimg]; exact mem_image_of_mem _ (mem_univ _)
      have hx' := (target_ring_mem a j true x).mp hh
      have hsame : f w=f i := by rw [he,hx',hfi']
      exact hwi (hfi hsame)

def inclusionMinimalOCT {r t : ℕ} (D : Finset (Vertex r t)) :=
  IsOCT D ∧ ∀ E : Finset (Vertex r t), E ⊂ D → ¬ IsOCT E

theorem target_minimal {r t : ℕ} (a : Fin t→Fin r) : inclusionMinimalOCT (target a) := by
  refine ⟨aligned_oct a,?_⟩
  intro E hE hO
  have hh := card_lt_card hE
  rw [target_card] at hh
  have hmin := minimum_lower E hO
  omega

theorem product_list_lower (r t N : ℕ) (hr : 2≤r)
    (L : Fin N→Product r t)
    (hsize : ∀ i, (L i).q≤2*t)
    (hcover : ∀ D : Finset (Vertex r t), inclusionMinimalOCT D → D.card≤2*t → ∃ i, (L i).covers D) :
    r^t≤N := by
  classical
  have htarget (a : Fin t→Fin r) : ∃ i, (L i).covers (target a) :=
    hcover _ (target_minimal a) (by rw [target_card])
  choose select hselect using htarget
  have hi : Function.Injective select := by
    intro a b h
    have hh := hselect b
    rw [←h] at hh
    exact product_one_target hr (L (select a)) (hsize _) a b (hselect a) hh
  have hh := Fintype.card_le_of_injective select hi
  simpa [Fintype.card_fun] using hh

theorem full_oct_lower_bound (r t N : ℕ) (hr : 2≤r) (_ht : 1≤t)
    (L : Fin N→Product r t)
    (hsize : ∀ i, (L i).q≤2*t)
    (hcover : ∀ D : Finset (Vertex r t), inclusionMinimalOCT D → D.card≤2*t → ∃ i, (L i).covers D) :
    Fintype.card (Vertex r t)=(4*r+4)*t ∧
      (∃ D : Finset (Vertex r t), IsOCT D ∧ D.card=2*t) ∧
      (∀ D : Finset (Vertex r t), IsOCT D → 2*t≤D.card) ∧ r^t≤N := by
  refine ⟨vertex_card r t,?_,minimum_lower,product_list_lower r t N hr L hsize hcover⟩
  have h0 : 0<r := by omega
  let a : Fin t→Fin r := fun _ => ⟨0,h0⟩
  exact ⟨target a,aligned_oct a,target_card a⟩

#print axioms Product
#print axioms Product.covers
#print axioms select_injective
#print axioms choose_target
#print axioms updated
#print axioms updated_valid
#print axioms confined_factor
#print axioms targetCol_injective
#print axioms target_injective
#print axioms product_one_target
#print axioms inclusionMinimalOCT
#print axioms target_minimal
#print axioms product_list_lower
#print axioms full_oct_lower_bound
#print axioms Product.mk
#print axioms Product.q
#print axioms Product.factor
#print axioms Product.nonempty
#print axioms Product.disjoint
#print axioms Product.valid

end OCTLower
