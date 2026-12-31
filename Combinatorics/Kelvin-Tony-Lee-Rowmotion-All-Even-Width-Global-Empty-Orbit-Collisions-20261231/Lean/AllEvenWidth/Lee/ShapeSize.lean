import Lee.Shapes
namespace Lee
noncomputable section
open Classical
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

theorem common_card (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) :
    (common r b).card=3*r*b := by
  have he : common r b =
    ((Finset.range r) ×ˢ (Finset.range (2*b))) ∪
      ((Finset.Ico r (2*r)) ×ˢ (Finset.range b)) := by
    ext a
    rcases a with ⟨i,j⟩
    simp only [common,Finset.mem_filter,Finset.mem_product,Finset.mem_range,Finset.mem_union,Finset.mem_Ico,Prod.fst,Prod.snd]
    split_ifs <;> omega
  rw [he,Finset.card_union_of_disjoint]
  · simp only [Finset.card_product,Finset.card_range,Nat.card_Ico,show 2*r-r=r by omega]
    ring
  · rw [Finset.disjoint_left]
    rintro ⟨i,j⟩
    simp only [Finset.mem_product,Finset.mem_range,Finset.mem_Ico,Prod.fst,Prod.snd]
    omega

theorem young_card (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    (young r b h).card=3*r*b-1 := by
  have he : h=0 ∨ h=1 := by omega
  rcases he with rfl | rfl
  · rw [young_P _ _ hr hb,Finset.card_erase_of_mem (common_C _ _ hr hb),common_card _ _ hr hb]
  · rw [young_Q _ _ hr hb,Finset.card_erase_of_mem (common_D _ _ hr hb),common_card _ _ hr hb]

theorem young_width_upper (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (A : Finset Cell) (hA : A∈antis (young r b h)) :
    A.card≤2*r := by
  have hs := ((mem_antis _ _).mp hA).1
  have ha := ((mem_antis _ _).mp hA).2
  have hinj : Set.InjOn (fun a : Cell => a.1) A := by
    intro a ham b hbm hab
    rcases a with ⟨i,j⟩
    rcases b with ⟨i',j'⟩
    change i=i' at hab
    subst i'
    by_contra hne
    by_cases hj : j≤j'
    · exact ha _ ham _ hbm hne ⟨le_rfl,hj⟩
    · exact ha _ hbm _ ham (fun he => hne he.symm) ⟨le_rfl,by omega⟩
  rw [← Finset.card_image_of_injOn hinj,← Finset.card_range (2*r)]
  apply Finset.card_le_card
  intro i hi
  obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hi
  have hm := (young_mem r b h a hr hb).mp (hs ha)
  exact Finset.mem_range.mpr hm.1

def diagonal (r : ℕ) : Finset Cell :=
  (Finset.range (2*r)).image (fun i => (i,2*r-1-i))

theorem diag_antichain (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    diagonal r ∈ antis (young r b h) ∧ (diagonal r).card=2*r := by
  constructor
  · rw [mem_antis]
    constructor
    · intro a ha
      obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp ha
      have hi' := Finset.mem_range.mp hi
      rw [young_mem _ _ _ _ hr hb]
      unfold inShape cap
      simp only [Prod.fst,Prod.snd]
      split_ifs <;> omega
    · intro a ha z hz hne hc
      obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp ha
      obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hz
      have hi' := Finset.mem_range.mp hi
      have hj' := Finset.mem_range.mp hj
      unfold coordLE at hc
      simp only [Prod.fst,Prod.snd] at hc
      have he : i=j := by omega
      exact hne (by rw [he])
  · unfold diagonal
    rw [Finset.card_image_of_injective]
    · simp
    · intro a b h
      exact congrArg Prod.fst h

theorem young_distinct (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) :
    young r b 0 ≠ young r b 1 := by
  intro he
  rw [young_P _ _ hr hb,young_Q _ _ hr hb] at he
  have hc : cornerC r b ∈ (common r b).erase (cornerD r b) :=
    Finset.mem_erase.mpr ⟨by
      intro he
      have hc := congrArg Prod.fst he
      simp [cornerC,cornerD] at hc
      omega,common_C _ _ hr hb⟩
  rw [← he] at hc
  exact (Finset.mem_erase.mp hc).1 rfl

theorem young_nontranspose (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) :
    young r b 0 ≠ (young r b 1).image (fun a => (a.2,a.1)) := by
  intro he
  have hmem : (0,2*b-1) ∈ young r b 0 := by
    rw [young_mem _ _ _ _ hr hb]
    simp [inShape,cap,show 0<r by omega,show 1≠r by omega]
    omega
  rw [he] at hmem
  obtain ⟨a,ha,hpair⟩ := Finset.mem_image.mp hmem
  have hh := (young_mem _ _ _ _ hr hb).mp ha
  have hf : a.1=2*b-1 := congrArg Prod.snd hpair
  have hrow : a.1<2*r := hh.1
  omega

end
#print axioms Lee.common_card
#print axioms Lee.young_card
#print axioms Lee.young_width_upper
#print axioms Lee.diag_antichain
#print axioms Lee.young_distinct
#print axioms Lee.young_nontranspose

end Lee
