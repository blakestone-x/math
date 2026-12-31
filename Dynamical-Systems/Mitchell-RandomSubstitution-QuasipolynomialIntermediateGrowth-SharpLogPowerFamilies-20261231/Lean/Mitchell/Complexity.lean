import Mitchell.Composition
namespace Mitchell
noncomputable section

def allWords (P : Params) (n : ℕ) : Finset Word :=
  (Finset.univ : Finset (Fin n → Fin (P.r+2))).image (fun f => List.ofFn fun i => (f i).val)

theorem allWords_iff (P : Params) (n : ℕ) (w : Word) :
    w∈allWords P n ↔ w.length=n ∧ ∀ a∈w, a≤P.r+1 := by
  classical
  constructor
  · intro hw
    rcases Finset.mem_image.mp hw with ⟨f,_,rfl⟩
    refine ⟨by simp,?_⟩
    intro a ha
    rcases List.mem_iff_get.mp ha with ⟨i,hi⟩
    have hh : a=(f ⟨i.val,by simpa using i.isLt⟩).val := by simpa using hi.symm
    rw [hh]; exact Nat.le_of_lt_succ (f _).isLt
  · rintro ⟨hl,hb⟩
    let f : Fin n → Fin (P.r+2) := fun i =>
      ⟨w[i.val]'(by rw [hl]; exact i.isLt),by have hh := hb _ (List.getElem_mem (l:=w) (n:=i.val) (h:=by rw [hl]; exact i.isLt)); omega⟩
    refine Finset.mem_image.mpr ⟨f,Finset.mem_univ _,?_⟩
    apply List.ext_getElem
    · simp [hl]
    · intro i hi1 hi2
      simp only [List.getElem_ofFn]; rfl

theorem actual_allowed (P : Params) {w : Word} (hw : ActualWord P w) : Allowed P w := by
  rcases hw with ⟨x,hx,p,he⟩
  rw [← he]; exact hx p w.length

theorem allowed_letters (P : Params) {w : Word} (hw : Allowed P w) :
    ∀ a∈w, a≤P.r+1 := by
  rcases hw with ⟨m,a,ha,v,hv,l,r,rfl⟩
  intro b hb
  exact words_letters P m a _ hv ha b (by simp [hb])

def actualWords (P : Params) (n : ℕ) : Finset Word := by
  classical
  exact (allWords P n).filter (ActualWord P)

theorem actualWords_iff (P : Params) (n : ℕ) (w : Word) :
    w∈actualWords P n ↔ w.length=n ∧ ActualWord P w := by
  classical
  unfold actualWords
  rw [Finset.mem_filter,allWords_iff]
  constructor
  · rintro ⟨⟨hl,_⟩,hw⟩; exact ⟨hl,hw⟩
  · rintro ⟨hl,hw⟩; exact ⟨⟨hl,allowed_letters P (actual_allowed P hw)⟩,hw⟩

def p (P : Params) (n : ℕ) : ℕ := (actualWords P n).card

theorem p_lower (P : Params) (m : ℕ) :
    P.S.card^(factorT P P.r * m.choose P.r) ≤ p P (P.k^m) := by
  rw [← count_formula P m P.r (by have := P.hr; omega) (by rfl)]
  apply Finset.card_le_card
  intro w hw
  exact (actualWords_iff P _ _).mpr ⟨words_length P m P.r w hw,words_r_actual P m w hw⟩

theorem window_take (x : ℤ→ℕ) (p : ℤ) (n N : ℕ) (h : n≤N) :
    (window x p N).take n=window x p n := by
  apply List.ext_getElem
  · simp [window_length,Nat.min_eq_left h]
  · intro i hi1 hi2
    rw [List.getElem_take]
    simp only [window,List.getElem_ofFn]

theorem p_mono (P : Params) {n N : ℕ} (h : n≤N) : p P n≤p P N := by
  have hsub : actualWords P n ⊆ (actualWords P N).image (List.take n) := by
    intro w hw
    rcases (actualWords_iff P n w).mp hw with ⟨hl,x,hx,z,he⟩
    refine Finset.mem_image.mpr ⟨window x z N,?_ ,?_⟩
    · exact (actualWords_iff P N _).mpr ⟨window_length _ _ _,x,hx,z,by rw [window_length]⟩
    · rw [window_take x z n N h,← hl,he]
  exact (Finset.card_le_card hsub).trans Finset.card_image_le

end
end Mitchell

#print axioms Mitchell.allWords_iff
#print axioms Mitchell.actual_allowed
#print axioms Mitchell.allowed_letters
#print axioms Mitchell.actualWords_iff
#print axioms Mitchell.p_lower
#print axioms Mitchell.window_take
#print axioms Mitchell.p_mono
