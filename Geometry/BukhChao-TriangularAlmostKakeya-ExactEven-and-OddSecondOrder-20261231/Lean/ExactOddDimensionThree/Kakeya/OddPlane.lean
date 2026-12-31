import Kakeya.FirstWeights
open scoped BigOperators
namespace Kakeya
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

def secondUnion (f : F→F) (g : F→F→F) (s z : F) : Finset F :=
  (fibre F f s z).biUnion (fun x=>lineImage F (g x) s)

def planeImage (f : F→F) (g : F→F→F) (s : F) : Finset (F×F) :=
  Finset.univ.image (fun p : F×F=>(line F f s p.1,line F (g p.1) s p.2))

def planeSize (f : F→F) (g : F→F→F) : ℕ := ∑ s : F,(planeImage F f g s).card

theorem plane_decompose (f : F→F) (g : F→F→F) (s : F) :
    planeImage F f g s=(lineImage F f s).biUnion
      (fun z=>(secondUnion F f g s z).map ⟨fun v=>(z,v),by intro x y h; exact congrArg Prod.snd h⟩) := by
  ext p
  constructor
  · intro hp
    obtain ⟨x,_,he⟩ := Finset.mem_image.mp hp
    apply Finset.mem_biUnion.mpr
    refine ⟨line F f s x.1,Finset.mem_image.mpr ⟨x.1,Finset.mem_univ _,rfl⟩,?_⟩
    apply Finset.mem_map.mpr
    refine ⟨line F (g x.1) s x.2,?_ ,he⟩
    exact Finset.mem_biUnion.mpr ⟨x.1,by simp [fibre],Finset.mem_image.mpr ⟨x.2,Finset.mem_univ _,rfl⟩⟩
  · intro hp
    obtain ⟨z,_,hp⟩ := Finset.mem_biUnion.mp hp
    obtain ⟨v,hv,he⟩ := Finset.mem_map.mp hp
    obtain ⟨x,hx,hv⟩ := Finset.mem_biUnion.mp hv
    obtain ⟨y,_,hy⟩ := Finset.mem_image.mp hv
    apply Finset.mem_image.mpr
    refine ⟨(x,y),Finset.mem_univ _,?_⟩
    exact (Prod.ext (Finset.mem_filter.mp hx).2 hy).trans he

theorem plane_card (f : F→F) (g : F→F→F) (s : F) :
    (planeImage F f g s).card=∑ z∈lineImage F f s,(secondUnion F f g s z).card := by
  rw [plane_decompose,Finset.card_biUnion]
  · simp
  · intro a ha b hb hab
    apply Finset.disjoint_left.mpr
    intro x hx hy
    obtain ⟨u,hu,he⟩ := Finset.mem_map.mp hx
    obtain ⟨v,hv,hf⟩ := Finset.mem_map.mp hy
    exact hab (congrArg Prod.fst (he.trans hf.symm))

theorem plane_slice_weighted (f : F→F) (g : F→F→F) (s : F) :
    ∑ x : F,firstWeight F f s x*(M F (g x) s:ℚ) ≤ (planeImage F f g s).card := by
  rw [plane_card,Nat.cast_sum,←Finset.sum_fiberwise_of_maps_to
    (s:=Finset.univ) (t:=lineImage F f s) (g:=line F f s)
    (fun x _=>Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩) (fun x=>firstWeight F f s x*(M F (g x) s:ℚ))]
  apply Finset.sum_le_sum
  intro z hz
  calc _≤∑ x∈fibre F f s z, firstWeight F f s x*((secondUnion F f g s z).card:ℚ) := by
        apply Finset.sum_le_sum
        intro x hx
        apply mul_le_mul_of_nonneg_left _ (firstWeight_bounds F f s x).1
        have hsub : lineImage F (g x) s ⊆ secondUnion F f g s z := fun y hy=>Finset.mem_biUnion.mpr ⟨x,hx,hy⟩
        exact_mod_cast Finset.card_le_card hsub
    _=_:=by rw [←Finset.sum_mul,fibre_weight_eq F f s z hz,one_mul]

theorem plane_weighted_lower (f : F→F) (g : F→F→F) (hodd : Fintype.card F%2=1) :
    (b F:ℚ)*((Fintype.card F:ℚ)*(b F:ℚ))+
      ((b F:ℚ)-p0 F/2)*(∑ s : F,E F f s) ≤ (planeSize F f g:ℚ) := by
  have h1 := Finset.sum_le_sum (fun s (_:s∈Finset.univ)=>plane_slice_weighted F f g s)
  have h2 := Finset.sum_le_sum (fun x (_:x∈Finset.univ)=>weighted_planar F (g x) (fun s=>firstWeight F f s x)
    (fun s=>(firstWeight_bounds F f s x).1) (fun s=>(firstWeight_bounds F f s x).2) hodd)
  have h3 := firstWeight_sum F f hodd
  have h4 := firstWeight_loss F f
  have hq : (1:ℚ)≤Fintype.card F := by exact_mod_cast (Fintype.card_pos : 0<Fintype.card F)
  have hp : 0≤p0 F := by unfold p0; linarith
  have he := mul_le_mul_of_nonneg_left h4 hp
  simp only [Finset.sum_sub_distrib,←Finset.mul_sum] at h2
  rw [Finset.sum_comm (s:=Finset.univ) (t:=Finset.univ) (f:=fun x s=>firstWeight F f s x)] at h2
  rw [Finset.sum_comm (s:=Finset.univ) (t:=Finset.univ) (f:=fun x s=>max 0 (1/2-firstWeight F f s x))] at h2
  rw [Finset.sum_comm (s:=Finset.univ) (t:=Finset.univ) (f:=fun x s=>firstWeight F f s x*(M F (g x) s:ℚ))] at h2
  rw [h3] at h2
  have hps : (∑ s : F,((planeImage F f g s).card:ℚ))=(planeSize F f g:ℚ) := by simp [planeSize,Nat.cast_sum]
  rw [hps] at h1
  nlinarith

theorem odd_plane_lower (f : F→F) (g : F→F→F) (hodd : Fintype.card F%2=1) :
    Fintype.card F*(b F)^2 ≤ planeSize F f g := by
  have h := plane_weighted_lower F f g hodd
  have hE : 0≤∑ s : F,E F f s := Finset.sum_nonneg (fun s _=>E_nonneg F f s)
  have hcoef : 0≤(b F:ℚ)-p0 F/2 := by
    rw [b_formula F hodd]
    unfold p0
    have hq : (0:ℚ)≤Fintype.card F := by positivity
    linarith
  exact_mod_cast (show (Fintype.card F:ℚ)*(b F:ℚ)^2≤planeSize F f g by nlinarith [mul_nonneg hcoef hE])

end Kakeya

#print axioms Kakeya.secondUnion
#print axioms Kakeya.planeImage
#print axioms Kakeya.planeSize
#print axioms Kakeya.plane_decompose
#print axioms Kakeya.plane_card
#print axioms Kakeya.plane_slice_weighted
#print axioms Kakeya.plane_weighted_lower
#print axioms Kakeya.odd_plane_lower
