import Kakeya.OddPlane
import Mathlib.FieldTheory.Finite.Basic
open scoped BigOperators
namespace Kakeya
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

def square (u : F) : F := u^2
omit [Fintype F] [DecidableEq F] in
theorem odd_square_eq_iff (s u v : F) :
    line F (square F) s u=line F (square F) s v ↔ v=u ∨ v= -s-u := by
  unfold line square
  constructor
  · intro h
    have hp : (v-u)*(v+s+u)=0 := by linear_combination -h
    rcases mul_eq_zero.mp hp with h1|h1
    · exact Or.inl (sub_eq_zero.mp h1)
    · exact Or.inr (by linear_combination h1)
  · rintro (rfl|rfl)
    · rfl
    · ring

theorem odd_square_fibre (s u : F) (h2 : (2:F)≠0) :
    fibreSize F (square F) s u=if u= -s/2 then 1 else 2 := by
  have hset : fibre F (square F) s (line F (square F) s u)={u,-s-u} := by
    ext v
    simp only [fibre,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_insert,Finset.mem_singleton]
    rw [eq_comm,odd_square_eq_iff]
  rw [fibreSize,hset]
  have he : u= -s-u ↔ u= -s/2 := by
    rw [eq_div_iff h2]
    constructor <;> intro h <;> linear_combination h
  by_cases hu : u= -s/2
  · rw [←(he.mpr hu),if_pos hu]; simp
  · have hne : u≠ -s-u := fun h=>hu (he.mp h)
    simp [hu,hne]

theorem odd_square_image (s : F) (h2 : (2:F)≠0) (hodd : Fintype.card F%2=1) :
    M F (square F) s=b F := by
  have hq : 0<Fintype.card F := Fintype.card_pos
  have h := firstWeight_sum_slice F (square F) s
  unfold firstWeight at h
  simp_rw [odd_square_fibre F s _ h2] at h
  have he : (∑ x : F, (1:ℚ)/(↑(if x= -s/2 then (1:ℕ) else 2):ℚ)) =
      1+(Fintype.card F-1:ℕ)/2 := by
    rw [←Finset.sum_erase_add _ _ (Finset.mem_univ (-s/2))]
    simp only [ite_true,Nat.cast_one,div_one]
    have hs : (∑ x ∈ Finset.univ.erase (-s/2), (1:ℚ)/(↑(if x= -s/2 then (1:ℕ) else 2):ℚ)) =
        ((Fintype.card F-1:ℕ):ℚ)/2 := by
      calc _=∑ _x ∈ Finset.univ.erase (-s/2), (1:ℚ)/2 := by
            apply Finset.sum_congr rfl
            intro x hx
            simp [Finset.ne_of_mem_erase hx]
        _=_:=by simp [nsmul_eq_mul,div_eq_mul_inv]
    rw [hs,add_comm]
  rw [he] at h
  -- convert the explicit sum to b
  have hcast : (((Fintype.card F-1:ℕ):ℚ))=(Fintype.card F:ℚ)-1 := Nat.cast_sub (by omega)
  exact_mod_cast (show (M F (square F) s:ℚ)=(b F:ℚ) by rw [b_formula F hodd]; rw [hcast] at h; linarith)

theorem independent_plane_image (f g : F→F) (s : F) :
    planeImage F f (fun _=>g) s=(lineImage F f s) ×ˢ (lineImage F g s) := by
  ext z
  rw [Finset.mem_product]
  constructor
  · intro hz
    obtain ⟨x,_,he⟩ := Finset.mem_image.mp hz
    exact ⟨Finset.mem_image.mpr ⟨x.1,Finset.mem_univ _,congrArg Prod.fst he⟩,
      Finset.mem_image.mpr ⟨x.2,Finset.mem_univ _,congrArg Prod.snd he⟩⟩
  · rintro ⟨h1,h2⟩
    obtain ⟨x,_,he⟩ := Finset.mem_image.mp h1
    obtain ⟨y,_,hf⟩ := Finset.mem_image.mp h2
    exact Finset.mem_image.mpr ⟨(x,y),Finset.mem_univ _,Prod.ext he hf⟩

theorem odd_square_attains (h2 : (2:F)≠0) (hodd : Fintype.card F%2=1) :
    planeSize F (square F) (fun _=>square F)=Fintype.card F*(b F)^2 := by
  unfold planeSize
  simp_rw [independent_plane_image,Finset.card_product]
  change ∑ s : F,M F (square F) s*M F (square F) s=_
  simp_rw [odd_square_image F _ h2 hodd]
  simp [pow_two]

theorem exact_odd_plane_minimum (h2 : (2:F)≠0) (hodd : Fintype.card F%2=1) :
    (∀ (f : F→F) (g : F→F→F),Fintype.card F*(b F)^2≤planeSize F f g) ∧
      planeSize F (square F) (fun _=>square F)=Fintype.card F*(b F)^2 :=
  ⟨fun f g=>odd_plane_lower F f g hodd,odd_square_attains F h2 hodd⟩

omit [DecidableEq F] in
theorem odd_two_ne_zero (hodd : Fintype.card F%2=1) : (2:F)≠0 := by
  apply Ring.two_ne_zero
  intro h
  have h' := (FiniteField.even_card_iff_char_two (F:=F)).mp h
  omega

def globalPlaneImage (f : F→F) (g : F→F→F) : Finset (F×(F×F)) :=
  Finset.univ.image (fun p : F×(F×F)=>(p.1,(line F f p.1 p.2.1,line F (g p.2.1) p.1 p.2.2)))

theorem global_plane_card (f : F→F) (g : F→F→F) :
    (globalPlaneImage F f g).card=planeSize F f g := by
  have he : globalPlaneImage F f g=Finset.univ.biUnion (fun s : F=>
      (planeImage F f g s).map ⟨fun x=>(s,x),by intro x y h;exact congrArg Prod.snd h⟩) := by
    ext z
    simp [globalPlaneImage,planeImage,Finset.mem_image,Prod.ext_iff]
  rw [he,Finset.card_biUnion]
  · simp [planeSize]
  · intro a _ b _ hab
    apply Finset.disjoint_left.mpr
    intro x hx hy
    obtain ⟨u,hu,he⟩ := Finset.mem_map.mp hx
    obtain ⟨v,hv,hf⟩ := Finset.mem_map.mp hy
    exact hab (congrArg Prod.fst (he.trans hf.symm))

theorem literal_odd_dimension_three (hodd : Fintype.card F%2=1) :
    (∀ (f : F→F) (g : F→F→F),Fintype.card F*(b F)^2≤(globalPlaneImage F f g).card) ∧
      (globalPlaneImage F (square F) (fun _=>square F)).card=Fintype.card F*(b F)^2 := by
  simp_rw [global_plane_card]
  exact exact_odd_plane_minimum F (odd_two_ne_zero F hodd) hodd

theorem odd_plane_equality_excess (f : F→F) (g : F→F→F) (hodd : Fintype.card F%2=1)
    (he : (globalPlaneImage F f g).card=Fintype.card F*(b F)^2) :
    ∑ s : F,E F f s=0 := by
  rw [global_plane_card] at he
  have h := plane_weighted_lower F f g hodd
  rw [he] at h
  push_cast at h
  have hn : 0≤∑ s : F,E F f s := Finset.sum_nonneg (fun s _=>E_nonneg F f s)
  have hp : 0<(b F:ℚ)-p0 F/2 := by
    rw [b_formula F hodd]
    unfold p0
    have hq : (0:ℚ)≤Fintype.card F := by positivity
    linarith
  by_contra hne
  have ht := mul_pos hp (lt_of_le_of_ne hn (Ne.symm hne))
  nlinarith

theorem odd_plane_equality_fibres (f : F→F) (g : F→F→F) (hodd : Fintype.card F%2=1)
    (he : (globalPlaneImage F f g).card=Fintype.card F*(b F)^2) :
    ∀ s x : F, fibreSize F f s x≤2 := by
  intro s x
  have htotal := odd_plane_equality_excess F f g hodd he
  have hE : E F f s≤∑ z : F,E F f z := Finset.single_le_sum (fun i _=>E_nonneg F f i) (Finset.mem_univ s)
  rw [htotal] at hE
  have hz : line F f s x∈lineImage F f s := Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩
  have h1 : max 0 ((fibreSize F f s x:ℚ)-2)≤∑ z∈lineImage F f s,max (0:ℚ) (((fibre F f s z).card:ℚ)-2) := by
    unfold fibreSize
    exact Finset.single_le_sum (fun i _=>le_max_left (0:ℚ) (((fibre F f s i).card:ℚ)-2)) hz
  have h2 := E_ge_excess F f s
  have h3 : (fibreSize F f s x:ℚ)-2≤0 := (le_max_right _ _).trans (h1.trans (h2.trans hE))
  exact_mod_cast (show (fibreSize F f s x:ℚ)≤2 by linarith)

end Kakeya

#print axioms Kakeya.square
#print axioms Kakeya.odd_square_eq_iff
#print axioms Kakeya.odd_square_fibre
#print axioms Kakeya.odd_square_image
#print axioms Kakeya.independent_plane_image
#print axioms Kakeya.odd_square_attains
#print axioms Kakeya.exact_odd_plane_minimum
#print axioms Kakeya.odd_two_ne_zero
#print axioms Kakeya.globalPlaneImage
#print axioms Kakeya.global_plane_card
#print axioms Kakeya.literal_odd_dimension_three
#print axioms Kakeya.odd_plane_equality_excess
#print axioms Kakeya.odd_plane_equality_fibres
