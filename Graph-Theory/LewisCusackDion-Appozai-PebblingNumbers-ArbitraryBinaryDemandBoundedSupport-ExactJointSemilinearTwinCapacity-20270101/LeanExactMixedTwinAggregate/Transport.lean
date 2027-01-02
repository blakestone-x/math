import Attain
open scoped BigOperators
namespace PebbleTwin
variable {X Y : Type*} [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y]
omit [Fintype X] [Fintype Y] in theorem transport (S : Finset X) (T : Finset Y) (r : X→ℕ) (c : Y→ℕ)
  (H : ∑ x∈S,r x = ∑ y∈T,c y) :
  ∃ M : X→Y→ℕ,
    (∀ x y, x∉S ∨ y∉T → M x y=0) ∧
    (∀ x∈S, (∑ y∈T,M x y)=r x) ∧
    (∀ y∈T, (∑ x∈S,M x y)=c y) := by
  classical
  induction S using Finset.induction_on generalizing c with
  | empty =>
    refine ⟨fun _ _ => 0,by simp,by simp,?_⟩
    intro y hy
    have h0 : ∑ y∈T,c y=0 := by simpa using H.symm
    have hb : c y≤∑ y∈T,c y := Finset.single_le_sum (fun _ _ => Nat.zero_le _) hy
    simp
    omega
  | @insert a S ha ih =>
    rw [Finset.sum_insert ha] at H
    have hr : r a≤∑ y∈T,c y := by omega
    obtain ⟨b,hbSupp,hbCap,hbSum⟩ := allocate T c (r a) hr
    let c' : Y→ℕ := fun y => c y-b y
    have hsum : (∑ y∈T,c' y)+(∑ y∈T,b y)=∑ y∈T,c y := by
      rw [← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro y hy
      dsimp [c']
      have hcap := hbCap y hy
      omega
    have H' : ∑ x∈S,r x=∑ y∈T,c' y := by omega
    obtain ⟨M,hSupp,hRow,hCol⟩ := ih c' H'
    let M' : X→Y→ℕ := fun x y => if x=a then b y else M x y
    refine ⟨M',?_,?_,?_⟩
    · intro x y h
      rcases h with hx|hy
      · have hna : x≠a := fun he => hx (by simp [he])
        have hns : x∉S := fun he => hx (Finset.mem_insert_of_mem he)
        simp [M',hna,hSupp x y (Or.inl hns)]
      · by_cases hx : x=a
        · simp [M',hx,hbSupp y hy]
        · simp [M',hx,hSupp x y (Or.inr hy)]
    · intro x hx
      rcases Finset.mem_insert.mp hx with rfl|hx
      · simp [M',hbSum]
      · have hna : x≠a := fun he => ha (he ▸ hx)
        simpa [M',hna] using hRow x hx
    · intro y hy
      rw [Finset.sum_insert ha]
      have H1 : ∑ x∈S,M' x y=∑ x∈S,M x y := by
        apply Finset.sum_congr rfl
        intro x hx
        have hna : x≠a := fun he => ha (he ▸ hx)
        simp [M',hna]
      rw [H1,hCol y hy,show M' a y=b y by simp [M']]
      dsimp [c']
      have hcap := hbCap y hy
      omega
end PebbleTwin
#print axioms PebbleTwin.transport
