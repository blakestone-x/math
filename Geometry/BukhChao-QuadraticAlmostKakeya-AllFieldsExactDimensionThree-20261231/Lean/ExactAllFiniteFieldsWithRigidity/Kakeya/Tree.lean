import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
open scoped BigOperators
namespace Kakeya

universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

def Space : ℕ→Type u
| 0 => PUnit
| n+1 => Space n × F

instance spaceFintype (n : ℕ) : Fintype (Space F n) := by
  induction n with
  | zero => exact inferInstanceAs (Fintype PUnit)
  | succ n ih =>
    letI := ih
    exact inferInstanceAs (Fintype (Space F n × F))

instance spaceDecEq (n : ℕ) : DecidableEq (Space F n) := by
  induction n with
  | zero => exact inferInstanceAs (DecidableEq PUnit)
  | succ n ih =>
    letI := ih
    exact inferInstanceAs (DecidableEq (Space F n × F))

omit [Field F] [DecidableEq F] in
theorem space_card (n : ℕ) : Fintype.card (Space F n)=(Fintype.card F)^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change Fintype.card (Space F n × F)=_
    rw [Fintype.card_prod,ih,pow_succ]

def Offsets : ℕ→Type u
| 0 => PUnit
| n+1 => Offsets n × (Space F n → F → F)

def slice : (n : ℕ)→Offsets F n→F→Space F n→Space F n
| 0,_,_,_ => PUnit.unit
| n+1,f,s,x => (slice n f.1 s x.1,s*x.2+f.2 x.1 x.2)

def line (f : F→F) (s u : F) : F := s*u+f u

def fibre (f : F→F) (s z : F) : Finset F :=
  Finset.univ.filter (fun u=>line F f s u=z)

def fibreSize (f : F→F) (s u : F) : ℕ := (fibre F f s (line F f s u)).card

theorem fibreSize_pos (f : F→F) (s u : F) : 0<fibreSize F f s u := by
  apply Finset.card_pos.mpr
  exact ⟨u,by simp [fibre]⟩

def weight : (n : ℕ)→Offsets F n→F→Space F n→ℚ
| 0,_,_,_ => 1
| n+1,f,s,x => weight n f.1 s x.1 / (fibreSize F (f.2 x.1) s x.2 : ℚ)

theorem weight_nonneg (n : ℕ) (f : Offsets F n) (s : F) (x : Space F n) : 0≤weight F n f s x := by
  induction n with
  | zero => simp [weight]
  | succ n ih =>
    exact div_nonneg (ih f.1 x.1) (by positivity)

theorem one_fibre_mass (f : F→F) (s z : F) : ∑ u ∈ fibre F f s z, (1:ℚ)/(fibreSize F f s u : ℚ) ≤ 1 := by
  classical
  by_cases he : (fibre F f s z).Nonempty
  · have hcard : (0:ℚ)<(fibre F f s z).card := by exact_mod_cast Finset.card_pos.mpr he
    calc _ = ∑ _u ∈ fibre F f s z, (1:ℚ)/(fibre F f s z).card := by
          apply Finset.sum_congr rfl
          intro u hu
          have hu' : line F f s u=z := (Finset.mem_filter.mp hu).2
          rw [fibreSize,hu']
      _ = 1 := by simp [hcard.ne']
      _ ≤ 1 := le_rfl
  · have hzero := Finset.not_nonempty_iff_eq_empty.mp he
    simp [hzero]

def outputFibre (n : ℕ) (f : Offsets F n) (s : F) (z : Space F n) : Finset (Space F n) :=
  Finset.univ.filter (fun x=>slice F n f s x=z)

theorem outputFibre_succ (n : ℕ) (f : Offsets F (n+1)) (s : F) (z : Space F (n+1)) :
    outputFibre F (n+1) f s z=
    (outputFibre F n f.1 s z.1).biUnion (fun x=>(fibre F (f.2 x) s z.2).map ⟨fun u=> (show Space F (n+1) from (x,u)),by intro u v h; exact congrArg Prod.snd h⟩) := by
  ext x
  change _ ↔ _
  simp only [outputFibre,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_biUnion,Finset.mem_map,Function.Embedding.coeFn_mk]
  constructor
  · intro h
    have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    exact ⟨x.1,h1,x.2,by simp [fibre,line,slice] at h2 ⊢; exact h2,rfl⟩
  · rintro ⟨y,hy,u,hu,he⟩
    cases x with | mk a b =>
      change (y,u)=(a,b) at he
      cases he
      apply Prod.ext hy
      simpa [fibre,line,slice] using hu

theorem tree_mass (n : ℕ) (f : Offsets F n) (s : F) (z : Space F n) :
    ∑ x ∈ outputFibre F n f s z, weight F n f s x ≤ 1 := by
  induction n with
  | zero =>
    have h : outputFibre F 0 f s z=Finset.univ := by ext x; simp [outputFibre,slice]; exact Subsingleton.elim (α:=PUnit) _ _
    rw [h]
    simp [weight,Space]
  | succ n ih =>
    rw [outputFibre_succ]
    rw [Finset.sum_biUnion]
    · simp only [Finset.sum_map,Function.Embedding.coeFn_mk,weight,div_eq_mul_inv]
      calc _ = ∑ x ∈ outputFibre F n f.1 s z.1, weight F n f.1 s x * (∑ u ∈ fibre F (f.2 x) s z.2, (1:ℚ)/(fibreSize F (f.2 x) s u : ℚ)) := by simp [Finset.mul_sum,div_eq_mul_inv]
        _ ≤ ∑ x ∈ outputFibre F n f.1 s z.1, weight F n f.1 s x := Finset.sum_le_sum (fun x _=>by
            simpa using mul_le_mul_of_nonneg_left (one_fibre_mass F (f.2 x) s z.2) (weight_nonneg F n f.1 s x))
        _ ≤ 1 := ih f.1 z.1
    · intro a ha b hb hab
      apply Finset.disjoint_left.mpr
      intro x hx hy
      obtain ⟨u,hu,he⟩ := Finset.mem_map.mp hx
      obtain ⟨v,hv,hf⟩ := Finset.mem_map.mp hy
      apply hab
      exact congrArg Prod.fst (he.trans hf.symm)

def sliceImage (n : ℕ) (f : Offsets F n) (s : F) : Finset (Space F n) :=
  Finset.univ.image (slice F n f s)

theorem image_weight_lower (n : ℕ) (f : Offsets F n) (s : F) :
    ∑ x : Space F n, weight F n f s x ≤ (sliceImage F n f s).card := by
  classical
  rw [←Finset.sum_fiberwise_of_maps_to (s:=Finset.univ) (t:=sliceImage F n f s) (g:=slice F n f s) (fun x _=>Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩) (weight F n f s)]
  calc _ ≤ ∑ _z ∈ sliceImage F n f s, (1:ℚ) := Finset.sum_le_sum (fun z _=>tree_mass F n f s z)
    _ = _ := by simp

def kakeyaSize (n : ℕ) (f : Offsets F n) : ℕ := ∑ s : F, (sliceImage F n f s).card

theorem literal_image_size (n : ℕ) (f : Offsets F n) :
    (Finset.univ.image (fun p : F×Space F n => (p.1,slice F n f p.1 p.2))).card=kakeyaSize F n f := by
  classical
  let S := Finset.univ.image (fun p : F×Space F n => (p.1,slice F n f p.1 p.2))
  have he : S=Finset.univ.biUnion (fun s : F=>(sliceImage F n f s).map ⟨fun x=>(s,x),by intro x y h; exact congrArg Prod.snd h⟩) := by
    ext p
    simp [S,sliceImage,Prod.ext_iff,Finset.mem_image]
  change S.card=_
  rw [he,Finset.card_biUnion]
  · simp [kakeyaSize]
  · intro a _ b _ hab
    simp only [Finset.disjoint_left,Finset.mem_map,Function.Embedding.coeFn_mk]
    rintro p ⟨x,hx,h⟩ ⟨y,hy,h'⟩
    exact hab (congrArg Prod.fst (h.trans h'.symm))

theorem total_weight_lower (n : ℕ) (f : Offsets F n) :
    ∑ s : F, ∑ x : Space F n, weight F n f s x ≤ kakeyaSize F n f := by
  unfold kakeyaSize
  rw [Nat.cast_sum]
  exact Finset.sum_le_sum (fun s _=>image_weight_lower F n f s)
end Kakeya

#print axioms Kakeya.Space
#print axioms Kakeya.spaceFintype
#print axioms Kakeya.spaceDecEq
#print axioms Kakeya.space_card
#print axioms Kakeya.Offsets
#print axioms Kakeya.slice
#print axioms Kakeya.line
#print axioms Kakeya.fibre
#print axioms Kakeya.fibreSize
#print axioms Kakeya.fibreSize_pos
#print axioms Kakeya.weight
#print axioms Kakeya.weight_nonneg
#print axioms Kakeya.one_fibre_mass
#print axioms Kakeya.outputFibre
#print axioms Kakeya.outputFibre_succ
#print axioms Kakeya.tree_mass
#print axioms Kakeya.sliceImage
#print axioms Kakeya.image_weight_lower
#print axioms Kakeya.kakeyaSize
#print axioms Kakeya.literal_image_size
#print axioms Kakeya.total_weight_lower
