import Kakeya.Jensen
open scoped BigOperators
namespace Kakeya
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

def squareLine (c s u : F) : F := u^2+(s+c)*u

omit [Fintype F] [DecidableEq F] in
theorem square_line_eq_iff (c s u v : F) (h2 : (2:F)=0) :
    squareLine F c s u=squareLine F c s v ↔ v=u ∨ v=u+(s+c) := by
  constructor
  · intro he
    have hprod : (v-u)*(v-(u+(s+c)))=0 := by
      unfold squareLine at he
      linear_combination -he + (u+s+c)*(u-v)*h2
    rcases mul_eq_zero.mp hprod with h|h
    · exact Or.inl (sub_eq_zero.mp h)
    · exact Or.inr (sub_eq_zero.mp h)
  · rintro (rfl|rfl)
    · rfl
    · unfold squareLine
      have hh := congrArg (fun z : F=>z*(s+c)*(u+s+c)) h2
      linear_combination -hh

def squareImage (c s : F) : Finset F := Finset.univ.image (squareLine F c s)

theorem square_fibre_card (c s u : F) (h2 : (2:F)=0) :
    (Finset.univ.filter (fun v=>squareLine F c s v=squareLine F c s u)).card =
      if s=c then 1 else 2 := by
  have hneg (x : F) : -x=x := by
    have hh := congrArg (fun z : F=>z*x) h2
    linear_combination -hh
  have hset : Finset.univ.filter (fun v=>squareLine F c s v=squareLine F c s u) =
      {u,u+(s+c)} := by
    ext v
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_insert,Finset.mem_singleton]
    rw [eq_comm,square_line_eq_iff F c s u v h2]
  rw [hset]
  by_cases hs : s=c
  · rw [hs]
    have hcc : c+c=0 := by linear_combination congrArg (fun z : F=>z*c) h2
    simp [hcc]
  · have hh : u+(s+c)≠u := by
      intro he
      have he' : s+c=0 := by linear_combination he
      apply hs
      calc s=-c := eq_neg_of_add_eq_zero_left he'
        _=c := hneg c
    have hh' : u≠u+(s+c) := hh.symm
    simp [hs,hh']

theorem square_image_card (c s : F) (h2 : (2:F)=0) :
    (if s=c then 1 else 2)*(squareImage F c s).card=Fintype.card F := by
  have h := Finset.card_eq_sum_card_image (s:=Finset.univ) (f:=squareLine F c s)
  change Fintype.card F=∑ z∈squareImage F c s,(Finset.univ.filter (fun v=>squareLine F c s v=z)).card at h
  have he (z : F) (hz : z∈squareImage F c s) : (Finset.univ.filter (fun v=>squareLine F c s v=z)).card=(if s=c then 1 else 2) := by
    obtain ⟨u,_,rfl⟩ := Finset.mem_image.mp hz
    exact square_fibre_card F c s u h2
  rw [Finset.sum_congr rfl he] at h
  simpa [mul_comm] using h.symm

theorem square_image_card_rat (c s : F) (h2 : (2:F)=0) :
    ((squareImage F c s).card:ℚ)=(Fintype.card F:ℚ)/2*(if s=c then 2 else 1) := by
  have h := square_image_card F c s h2
  by_cases he : s=c
  · simp [he] at h ⊢
    exact_mod_cast h
  · simp [he] at h ⊢
    have hh : (2:ℚ)*((squareImage F c s).card:ℚ)=Fintype.card F := by exact_mod_cast h
    linarith

def shiftedOffsets : (l : List F)→Offsets F l.length
| [] => PUnit.unit
| c::l => (shiftedOffsets l, fun _ u=>u^2+c*u)

theorem shifted_slice_product (c s : F) (l : List F) :
    sliceImage F (c::l).length (shiftedOffsets F (c::l)) s=
      (sliceImage F l.length (shiftedOffsets F l) s) ×ˢ squareImage F c s := by
  ext z
  change z∈Finset.univ.image (slice F (c::l).length (shiftedOffsets F (c::l)) s) ↔ _
  change _ ↔ ((z.1,z.2):Space F l.length×F) ∈ (sliceImage F l.length (shiftedOffsets F l) s) ×ˢ squareImage F c s
  rw [Finset.mem_product]
  constructor
  · intro hz
    obtain ⟨x,_,he⟩ := Finset.mem_image.mp hz
    have h1 : slice F l.length (shiftedOffsets F l) s x.1=z.1 := congrArg Prod.fst he
    have h2 : squareLine F c s x.2=z.2 := by
      have hh := congrArg Prod.snd he
      change s*x.2+(x.2^2+c*x.2)=z.2 at hh
      unfold squareLine
      linear_combination hh
    exact ⟨Finset.mem_image.mpr ⟨x.1,Finset.mem_univ _,h1⟩,Finset.mem_image.mpr ⟨x.2,Finset.mem_univ _,h2⟩⟩
  · rintro ⟨hz1,hz2⟩
    obtain ⟨x,_,he⟩ := Finset.mem_image.mp hz1
    obtain ⟨u,_,hu⟩ := Finset.mem_image.mp hz2
    apply Finset.mem_image.mpr
    refine ⟨(x,u),Finset.mem_univ _,?_⟩
    apply Prod.ext he
    change s*u+(u^2+c*u)=z.2
    unfold squareLine at hu
    linear_combination hu

theorem shifted_slice_card (l : List F) (s : F) (h2 : (2:F)=0) :
    ((sliceImage F l.length (shiftedOffsets F l) s).card:ℚ)=
      ((Fintype.card F:ℚ)/2)^l.length * (2:ℚ)^(l.count s) := by
  induction l with
  | nil =>
    have he : sliceImage F 0 (shiftedOffsets F []) s={PUnit.unit} := by
      ext x
      have hx : x=PUnit.unit := Subsingleton.elim (α:=PUnit) _ _
      subst x
      constructor
      · intro _; exact Finset.mem_singleton_self _
      · intro _; apply Finset.mem_image.mpr; exact ⟨PUnit.unit,Finset.mem_univ _,rfl⟩
    change ((sliceImage F 0 (shiftedOffsets F []) s).card:ℚ)=_
    rw [he]
    simp only [List.length_nil,List.count_nil,pow_zero,mul_one]
    change (({PUnit.unit}:Finset PUnit).card:ℚ)=1
    simp
  | cons c l ih =>
    rw [shifted_slice_product]
    change (((sliceImage F l.length (shiftedOffsets F l) s ×ˢ squareImage F c s : Finset (Space F l.length×F)).card:ℚ))=_
    rw [Finset.card_product,Nat.cast_mul,ih,square_image_card_rat F c s h2]
    by_cases hsc : s=c
    · simp [hsc,pow_succ]
      ring
    · simp [hsc,Ne.symm hsc,pow_succ]
      ring

theorem shifted_total (l : List F) (h2 : (2:F)=0) :
    (kakeyaSize F l.length (shiftedOffsets F l):ℚ)=((Fintype.card F:ℚ)/2)^l.length * ∑ s : F, (2:ℚ)^(l.count s) := by
  unfold kakeyaSize
  rw [Nat.cast_sum,Finset.mul_sum]
  exact Finset.sum_congr rfl (fun s _=>shifted_slice_card F l s h2)

end Kakeya

#print axioms Kakeya.squareLine
#print axioms Kakeya.square_line_eq_iff
#print axioms Kakeya.squareImage
#print axioms Kakeya.square_fibre_card
#print axioms Kakeya.square_image_card
#print axioms Kakeya.square_image_card_rat
#print axioms Kakeya.shiftedOffsets
#print axioms Kakeya.shifted_slice_product
#print axioms Kakeya.shifted_slice_card
#print axioms Kakeya.shifted_total
