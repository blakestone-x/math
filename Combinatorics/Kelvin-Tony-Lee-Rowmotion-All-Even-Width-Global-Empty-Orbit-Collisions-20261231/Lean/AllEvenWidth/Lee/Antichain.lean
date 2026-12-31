import Lee.Ferrers
import Lee.Weights
namespace Lee
instance : DecidableEq Cell := inferInstanceAs (DecidableEq (ℕ×ℕ))
set_option linter.unusedSimpArgs false

def maximalIdeal (n : ℕ) (x : State) (a : Cell) : Prop :=
  inIdeal n x a ∧ ∀ b, inIdeal n x b → coordLE a b → b=a

theorem maximal_iff {n : ℕ} {lam x : State} (hx : admissible n lam x) (a : Cell) :
    maximalIdeal n x a ↔
    a.1<n ∧ a.2+1=x a.1 ∧ x (a.1+1)<x a.1 := by
  rcases a with ⟨i,j⟩
  unfold maximalIdeal inIdeal coordLE
  simp only [Prod.fst,Prod.snd]
  constructor
  · rintro ⟨⟨hi,hj⟩,hm⟩
    have he : j+1=x i := by
      by_contra! hc
      have h := hm (i,j+1) (by simp; omega) (by simp)
      have := congrArg Prod.snd h
      simp at this
    refine ⟨hi,he,?_⟩
    by_cases hi' : i+1<n
    · by_contra! hc
      have h := hm (i+1,j) (by simp; omega) (by simp)
      have := congrArg Prod.fst h
      simp at this
    · rw [hx.2.2 _ (by omega)]
      omega
  · rintro ⟨hi,hj,hd⟩
    refine ⟨⟨hi,by omega⟩,?_⟩
    rintro ⟨k,l⟩ ⟨hk,hl⟩ ⟨hik,hjl⟩
    have he : i=k := by
      by_contra hc
      have hmono := hx.2.1 (i+1) k (by omega)
      simp only [Prod.fst,Prod.snd] at *
      omega
    subst k
    congr
    simp only [Prod.fst,Prod.snd] at *
    omega

def maximalCells (n : ℕ) (x : State) : Finset Cell :=
  (descents n x).image (fun i => (i,x i-1))

theorem maximalCells_iff {n : ℕ} {lam x : State} (hx : admissible n lam x) (a : Cell) :
    a ∈ maximalCells n x ↔ maximalIdeal n x a := by
  rw [maximal_iff hx]
  rcases a with ⟨i,j⟩
  simp only [maximalCells,Finset.mem_image,descents,Finset.mem_filter,Finset.mem_range,Prod.mk.injEq]
  constructor
  · rintro ⟨k,⟨hk,hd⟩,rfl,rfl⟩
    exact ⟨hk,by omega,hd⟩
  · rintro ⟨hi,hj,hd⟩
    exact ⟨i,⟨hi,hd⟩,by omega⟩

theorem maximalCells_card (n : ℕ) (x : State) :
    (maximalCells n x).card = weight n x := by
  unfold maximalCells weight
  apply Finset.card_image_of_injective
  intro i j h
  exact congrArg Prod.fst h

#print axioms Lee.maximal_iff
#print axioms Lee.maximalCells_iff
#print axioms Lee.maximalCells_card

end Lee
