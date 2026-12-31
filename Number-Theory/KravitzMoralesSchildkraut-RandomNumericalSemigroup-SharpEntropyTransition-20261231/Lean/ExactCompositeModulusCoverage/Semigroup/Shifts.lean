import Semigroup.SecondMoment
open scoped BigOperators
namespace SemigroupCover
set_option linter.unusedSectionVars false
variable {G : Type*} [AddCommGroup G] [Fintype G] [DecidableEq G]

abbrev missingAt (H : Finset G) (y : G) := {z : G // y-z∉H}

theorem missingAt_card (H : Finset G) (y : G) :
    Nat.card (missingAt H y)=Fintype.card G-H.card := by
  classical
  let e : missingAt H y≃{z : G // z∉H} := {
    toFun z:=⟨y-z.val,z.property⟩
    invFun z:=⟨y-z.val,by
      have he : y-(y-z.val)=z.val := by abel
      rw [he]
      exact z.property⟩
    left_inv z:=Subtype.ext (by change y-(y-z.val)=z.val; abel)
    right_inv z:=Subtype.ext (by change y-(y-z.val)=z.val; abel)}
  rw [Nat.card_congr e,Nat.card_eq_fintype_card,Fintype.card_subtype]
  have he : (Finset.univ.filter fun z : G=>z∉H)=Hᶜ := by ext z; simp
  rw [he,Finset.card_compl]

abbrev misses (H : Finset G) (y : G) (k : ℕ) := {Z : Fin k→G // ∀ j,y-Z j∉H}

theorem misses_card (H : Finset G) (y : G) (k : ℕ) :
    Nat.card (misses H y k)=(Fintype.card G-H.card)^k := by
  let e : misses H y k≃(Fin k→missingAt H y) := {
    toFun Z j:=⟨Z.val j,Z.property j⟩
    invFun Z:=⟨fun j=>(Z j).val,fun j=>(Z j).property⟩
    left_inv Z:=Subtype.ext rfl
    right_inv Z:=by funext j; rfl}
  rw [Nat.card_congr e,Nat.card_pi]
  simp only [missingAt_card,Finset.prod_const,Finset.card_univ,Fintype.card_fin]

theorem shift_cover_exists (H : Finset G) (k : ℕ)
    (h : Fintype.card G*(Fintype.card G-H.card)^k < (Fintype.card G)^k) :
    ∃ Z : Fin k→G,∀ y : G,∃ j : Fin k,y-Z j∈H := by
  classical
  by_contra! hn
  choose y hy using hn
  let f : (Fin k→G)→Σ y : G,misses H y k := fun Z=>⟨y Z,⟨Z,hy Z⟩⟩
  have hf : Function.Injective f := by intro X Y he; exact congrArg (fun t : Σ y : G,misses H y k=>t.2.val) he
  have hcard := Nat.card_le_card_of_injective f hf
  rw [Nat.card_eq_fintype_card,Fintype.card_fun,Fintype.card_fin,Nat.card_sigma] at hcard
  simp_rw [misses_card] at hcard
  rw [Finset.sum_const,Finset.card_univ,nsmul_eq_mul] at hcard
  exact (not_lt_of_ge hcard) h

variable {q : ℕ} [NeZero q]

theorem semigroup_saturation (S : AddSubmonoid ℕ) (hq : q∈S) (R : ℕ)
    (h : ∀ y : ZMod q,∃ a∈S,a≤R ∧ (a:ZMod q)=y) :
    ∀ n≥R,n∈S := by
  intro n hn
  obtain ⟨a,ha,har,he⟩:=h (n:ZMod q)
  have han : a≤n := le_trans har hn
  have hd : q∣n-a := (Nat.modEq_iff_dvd' han).mp ((ZMod.natCast_eq_natCast_iff a n q).mp he)
  obtain ⟨k,hk⟩:=hd
  have hrep : n=a+k•q := by change n=a+k*q; rw [mul_comm,←hk]; omega
  rw [hrep]
  exact S.add_mem ha (S.nsmul_mem hq k)

theorem modular_shift_saturation (S : AddSubmonoid ℕ) (hq : q∈S)
    (R U : ℕ) (H : Finset (ZMod q)) (k : ℕ) (a : Fin k→ℕ)
    (ha : ∀ j,a j∈S ∧ a j≤U)
    (hrep : ∀ y∈H,∃ x∈S,x≤R ∧ (x:ZMod q)=y)
    (hcover : ∀ y : ZMod q,∃ j : Fin k,y-(a j:ZMod q)∈H) :
    ∀ n≥R+U,n∈S := by
  apply semigroup_saturation S hq (R+U)
  intro y
  obtain ⟨j,hj⟩:=hcover y
  obtain ⟨x,hx,hxR,he⟩:=hrep _ hj
  exact ⟨x+a j,S.add_mem hx (ha j).1,Nat.add_le_add hxR (ha j).2,by push_cast; rw [he,sub_add_cancel]⟩

end SemigroupCover

#print axioms SemigroupCover.missingAt
#print axioms SemigroupCover.missingAt_card
#print axioms SemigroupCover.misses
#print axioms SemigroupCover.misses_card
#print axioms SemigroupCover.shift_cover_exists
#print axioms SemigroupCover.semigroup_saturation
#print axioms SemigroupCover.modular_shift_saturation
