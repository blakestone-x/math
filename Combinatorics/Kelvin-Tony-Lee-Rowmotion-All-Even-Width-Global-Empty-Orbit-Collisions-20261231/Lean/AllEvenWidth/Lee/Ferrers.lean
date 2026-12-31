import Lee.Core
namespace Lee
set_option linter.unusedSimpArgs false

abbrev Cell := ℕ × ℕ
def coordLE (a b : Cell) : Prop := a.1≤b.1 ∧ a.2≤b.2
def inShape (n : ℕ) (lam : State) (a : Cell) : Prop := a.1<n ∧ a.2<lam a.1
def inIdeal (n : ℕ) (x : State) (a : Cell) : Prop := a.1<n ∧ a.2<x a.1

def admissible (n : ℕ) (lam x : State) : Prop :=
  (∀ i<n, x i≤lam i) ∧ (∀ i j, i≤j → x j≤x i) ∧ (∀ i≥n, x i=0)

theorem cap_mono (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) :
    ∀ i j, i≤j → cap r b h j ≤ cap r b h i := by
  intro i j hij
  simp only [cap]
  split_ifs <;> omega

theorem row_monotone (n : ℕ) (lam x : State) (i j : ℕ) (hij : i≤j) :
    row n lam x j ≤ row n lam x i := by
  unfold row
  apply Finset.sup_mono
  intro k hk
  simp only [Finset.mem_Ico] at hk ⊢
  omega

theorem row_admissible (n : ℕ) (lam x : State)
    (hmono : ∀ i j, i≤j → lam j≤lam i) : admissible n lam (row n lam x) := by
  refine ⟨?_,row_monotone n lam x,fun _ h => row_out n lam x h⟩
  intro i hi
  unfold row
  apply Finset.sup_le
  intro j hj
  have hle := hmono i j (Finset.mem_Ico.mp hj).1
  unfold cand
  split_ifs with hc
  · omega
  · omega

theorem init_admissible (r b h : ℕ) : admissible (2*r) (cap r b h) (initRamp r 0) := by
  have hz : ∀ i, initRamp r 0 i = 0 := by intro i; simp [initRamp,clip,Ramp]
  refine ⟨?_,?_,?_⟩ <;> simp [hz]

theorem ideal_downclosed {n : ℕ} {lam x : State} (hx : admissible n lam x)
    {a b : Cell} (hb : inIdeal n x b) (hab : coordLE a b) :
    inIdeal n x a := by
  unfold inIdeal coordLE at *
  refine ⟨by omega,?_⟩
  have hx' := hx.2.1 a.1 b.1 hab.1
  omega

def minimalOutside (n : ℕ) (lam x : State) (a : Cell) : Prop :=
  inShape n lam a ∧ ¬inIdeal n x a ∧
  ∀ b, inShape n lam b → coordLE b a → b≠a → inIdeal n x b

theorem minimal_outside_iff {n : ℕ} {lam x : State} (hx : admissible n lam x)
    (hm : ∀ i j, i≤j → lam j≤lam i) (a : Cell) :
    minimalOutside n lam x a ↔
    a.1<n ∧ a.2=x a.1 ∧ x a.1<lam a.1 ∧ (a.1=0 ∨ x a.1<x (a.1-1)) := by
  rcases a with ⟨i,j⟩
  unfold minimalOutside inShape inIdeal coordLE
  simp only
  constructor
  · rintro ⟨⟨hi,hj⟩,hn,hm'⟩
    have hle : x i≤j := by omega
    have he : j=x i := by
      by_contra! hc
      have hpre := hm' (i,j-1) (by simp; omega) (by simp) (by intro he; have := congrArg Prod.snd he; simp at this; omega)
      simp only [Prod.fst,Prod.snd] at hpre
      omega
    refine ⟨hi,he,by omega,?_⟩
    by_cases hi0 : i=0
    · exact Or.inl hi0
    · right
      have hc := hm' (i-1,j) (by simp; have := hm (i-1) i (by omega); omega)
        (by simp) (by intro he; have := congrArg Prod.fst he; simp at this; omega)
      simp only [Prod.fst,Prod.snd] at hc
      omega
  · rintro ⟨hi,rfl,hj,hpred⟩
    refine ⟨⟨hi,hj⟩,by simp,?_⟩
    rintro ⟨i',j'⟩ ⟨hi',hj'⟩ ⟨hii,hjj⟩ hne
    simp only [Prod.fst,Prod.snd] at *
    refine ⟨hi',?_⟩
    by_cases he : i'=i
    · subst i'
      have : j'≠x i := by intro h; exact hne (by simp [h])
      omega
    · have hprev : i' ≤ i-1 := by omega
      have hh := hx.2.1 i' (i-1) hprev
      omega

theorem row_ideal_generated {n : ℕ} {lam x : State} (hx : admissible n lam x)
    (hm : ∀ i j, i≤j → lam j≤lam i) (a : Cell) :
    inIdeal n (row n lam x) a ↔ ∃ b, minimalOutside n lam x b ∧ coordLE a b := by
  rcases a with ⟨i,j⟩
  constructor
  · rintro ⟨hi,hj⟩
    unfold row at hj
    have h : ∃ k ∈ Finset.Ico i n, j < cand n lam x k := by
      by_contra! hn
      exact (not_lt_of_ge (Finset.sup_le hn)) hj
    obtain ⟨k,hk,hjk⟩ := h
    have hk' := Finset.mem_Ico.mp hk
    unfold cand at hjk
    split_ifs at hjk with hc
    · refine ⟨(k,x k), (minimal_outside_iff hx hm _).mpr ?_, ?_⟩
      · exact ⟨hc.1,rfl,hc.2.1,hc.2.2⟩
      · exact ⟨hk'.1,by omega⟩
    · omega
  · rintro ⟨⟨k,l⟩,hk,hik⟩
    have hk' := (minimal_outside_iff hx hm _).mp hk
    simp only [Prod.fst,Prod.snd] at hk'
    unfold coordLE at hik
    simp only [Prod.fst,Prod.snd] at hik
    unfold inIdeal
    simp only [Prod.fst,Prod.snd]
    have hmem : k ∈ Finset.Ico i n := Finset.mem_Ico.mpr ⟨hik.1,hk'.1⟩
    have hle : cand n lam x k ≤ row n lam x i := Finset.le_sup hmem
    have hcan : cand n lam x k = x k+1 := by simp [cand,hk'.1,hk'.2.2.1,hk'.2.2.2]
    rw [hcan] at hle
    exact ⟨by omega,by omega⟩
#print axioms Lee.cap_mono
#print axioms Lee.row_monotone
#print axioms Lee.row_admissible
#print axioms Lee.init_admissible
#print axioms Lee.ideal_downclosed
#print axioms Lee.minimal_outside_iff
#print axioms Lee.row_ideal_generated

end Lee
