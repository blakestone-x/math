import Counting.ModeShift
namespace A202062.Counting

def z1 (w : Word) : ℤ := stateA w+bit (mode w)
def z2 (w : Word) : ℤ := stateS w+1-bit (mode w)

theorem peak_zero_rises (w : Word) (h : peak w=0) : rises w=0 := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    have ha : a=0 := by have hh := Nat.le_max_left a (peak w); change max a (peak w)=0 at h; omega
    have hw : peak w=0 := by have hh := Nat.le_max_right a (peak w); change max a (peak w)=0 at h; omega
    have hr := ih hw
    subst a
    cases w with
    | nil => rfl
    | cons b w =>
      rw [rises,if_neg (by omega : ¬b<0),Nat.add_zero,hr]

theorem zero_not_forbidden (w : Word) : forbidden w 0=false := by
  induction w with
  | nil => rfl
  | cons a w ih => simp [forbidden,ih]

theorem positive_rises_positive_state {w : Word} (hr : 0<rises w) :
    1≤(legalBelow w).length := by
  have hpk : 0<peak w := by
    by_contra! h
    have he : peak w=0 := by omega
    have hf := peak_zero_rises w he
    omega
  have hmem : 0∈legalBelow w := mem_legalBelow.mpr ⟨hpk,zero_not_forbidden w⟩
  have hn : legalBelow w≠[] := fun he => by rw [he] at hmem; simp at hmem
  cases he : legalBelow w with
  | nil => contradiction
  | cons a w => simp

theorem first_seed_states :
    z1 [1,0]=1 ∧ z2 [1,0]=0 ∧ z1 [0,1,0]=0 ∧ z2 [0,1,0]=1 := by
  decide

theorem shifted_realize {w : Word} (hn : w≠[]) (hw : Valid w) (hp : Primitive w)
    (hr : 0<rises w) {z1' z2' g D : ℤ} {h' : Bool}
    (hs : ShiftStep (z1 w) (z2 w) z1' z2' g D (mode w) h') :
    ∃ v : Word, BlockStep w v ∧ z1 v=z1' ∧ z2 v=z2' ∧ mode v=h' := by
  let A' := z1'-bit h'
  let S' := z2'-1+bit h'
  let j := g+bit (mode w)
  have hlocal : Local (stateA w) (stateS w) A' S' j D (mode w) h' := by
    apply (mode_shift_iff _ _ _ _ _ _ _ _).mpr
    have h1 : A'+bit h'=z1' := by dsimp [A']; omega
    have h2 : S'+1-bit h'=z2' := by dsimp [S']; omega
    have h3 : j-bit (mode w)=g := by dsimp [j]; omega
    rw [h1,h2,h3]
    exact hs
  rcases literal_block_realize hn hw hp (positive_rises_positive_state hr) hlocal with ⟨v,hv,hA,hS,hm⟩
  refine ⟨v,hv,?_ ,?_ ,hm⟩
  · unfold z1; rw [hA,hm]; dsimp [A']; omega
  · unfold z2; rw [hS,hm]; dsimp [S']; omega

theorem actual_shifted_transition_iff {w : Word} (hn : w≠[]) (hw : Valid w) (hp : Primitive w)
    (hr : 0<rises w) (z1' z2' : ℤ) (h' : Bool) :
    (∃ v : Word, BlockStep w v ∧ z1 v=z1' ∧ z2 v=z2' ∧ mode v=h') ↔
      ∃ g D : ℤ, ShiftStep (z1 w) (z2 w) z1' z2' g D (mode w) h' := by
  constructor
  · rintro ⟨v,hv,hz1,hz2,hm⟩
    rcases literal_block_shifted hw hp (positive_rises_positive_state hr) hv with ⟨g,D,h⟩
    change ShiftStep (z1 w) (z2 w) (z1 v) (z2 v) g D (mode w) (mode v) at h
    rw [hz1,hz2,hm] at h
    exact ⟨g,D,h⟩
  · rintro ⟨g,D,h⟩
    exact shifted_realize hn hw hp hr h

end A202062.Counting

#print axioms A202062.Counting.peak_zero_rises
#print axioms A202062.Counting.zero_not_forbidden
#print axioms A202062.Counting.positive_rises_positive_state
#print axioms A202062.Counting.first_seed_states
#print axioms A202062.Counting.shifted_realize
#print axioms A202062.Counting.actual_shifted_transition_iff
