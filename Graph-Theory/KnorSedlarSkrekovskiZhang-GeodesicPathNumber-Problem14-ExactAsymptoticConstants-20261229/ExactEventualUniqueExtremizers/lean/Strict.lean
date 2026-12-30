import Full

namespace GeodesicComposition

theorem W_one_strict (m : ℕ) (hm : 2≤m) : W m+2<W (m+1) := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    by_cases hsmall : m<8
    · interval_cases m <;> norm_num [W] at *
    · have h := ih (m-3) (by omega) (by omega)
      have h1 : m-3+3=m := by omega
      have h2 : m-3+1+3=m+1 := by omega
      have h3 := W_step (m-3) (by omega)
      have h4 := W_step (m-3+1) (by omega)
      rw [h1] at h3
      rw [h2] at h4
      omega

theorem W_two_strict (m : ℕ) (hm : 6≤m) : 2*W m+1<W (m+2) := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    by_cases hsmall : m<9
    · interval_cases m <;> norm_num [W] at *
    · have h := ih (m-3) (by omega) (by omega)
      have h1 : m-3+3=m := by omega
      have h2 : m-3+2+3=m+2 := by omega
      have h3 := W_step (m-3) (by omega)
      have h4 := W_step (m-3+2) (by omega)
      rw [h1] at h3
      rw [h2] at h4
      omega

def Optimal (l : List ℕ) : Prop := Positive l ∧ 2*T l+1=W l.sum

theorem optimal_tail {a : ℕ} {l : List ℕ} (h : Optimal (a::l)) : Optimal l := by
  rcases h with ⟨hp,he⟩
  have ha : 0<a := hp a (by simp)
  have hl : Positive l := fun b hb => hp b (by simp [hb])
  refine ⟨hl,?_⟩
  have hb := arbitrary_composition_bound l hl
  by_contra hne
  have hlt : 2*T l+1<W l.sum := by omega
  obtain ⟨l',hp',hs',hW⟩ := optimum_attained_all l.sum
  have hlt' : T l<T l' := by omega
  have hp'' : Positive (a::l') := by
    intro c hc
    simp only [List.mem_cons] at hc
    rcases hc with rfl|hc
    · exact ha
    · exact hp' _ hc
  have hbound := arbitrary_composition_bound _ hp''
  have hprod : a*T l<a*T l' := Nat.mul_lt_mul_of_pos_left hlt' ha
  simp only [T,List.sum_cons] at he hbound
  rw [hs'] at hbound
  omega

theorem optimal_head_le_three {a : ℕ} {l : List ℕ} (h : Optimal (a::l)) : a≤3 := by
  rcases h with ⟨hp,he⟩
  by_contra hn
  have hl : Positive l := fun b hb => hp b (by simp [hb])
  by_cases hfour : a=4
  · subst a
    have hp' : Positive (2::2::l) := by
      intro b hb
      simp only [List.mem_cons] at hb
      rcases hb with rfl|rfl|hb
      · decide
      · decide
      · exact hl _ hb
    have hbound := arbitrary_composition_bound _ hp'
    have hlt := split_four l
    simp only [List.sum_cons] at he hbound
    have hh : 2+(2+l.sum)=4+l.sum := by omega
    rw [hh] at hbound
    omega
  · have ha : 5≤a := by omega
    have hp' : Positive (3::(a-3)::l) := by
      intro b hb
      simp only [List.mem_cons] at hb
      rcases hb with rfl|rfl|hb
      · decide
      · omega
      · exact hl _ hb
    have hbound := arbitrary_composition_bound _ hp'
    have hlt := split_large a l ha
    simp only [List.sum_cons] at he hbound
    have hh : 3+(a-3+l.sum)=a+l.sum := by omega
    rw [hh] at hbound
    omega

theorem optimal_large_head {a : ℕ} {l : List ℕ} (h : Optimal (a::l))
    (hm : 8≤(a::l).sum) : a=3 := by
  have ha : 0<a := h.1 a (by simp)
  have hb := optimal_head_le_three h
  have ht := (optimal_tail h).2
  have he := h.2
  simp only [List.sum_cons,T] at he hm
  interval_cases a
  · have hh := W_one_strict l.sum (by omega)
    rw [show 1+l.sum=l.sum+1 by omega] at he
    omega
  · have hh := W_two_strict l.sum (by omega)
    rw [show 2+l.sum=l.sum+2 by omega] at he
    omega
  · rfl

theorem all_optimal_heads_small {a : ℕ} {l : List ℕ} (h : Optimal (a::l))
    (_hm : (a::l).sum=1 ∨ (a::l).sum=3 ∨ (a::l).sum=5 ∨ (a::l).sum=6 ∨ (a::l).sum=7) :
    ((a::l).sum=1 → a=1) ∧ ((a::l).sum=3 → a=2) ∧
    ((a::l).sum=5 → a=2) ∧ ((a::l).sum=6 → a=3) ∧ ((a::l).sum=7 → a=2) := by
  have ha : 0<a := h.1 a (by simp)
  have hb := optimal_head_le_three h
  have ht := (optimal_tail h).2
  have he := h.2
  simp only [List.sum_cons,T] at he ⊢
  constructor
  · omega
  constructor
  · intro hh
    rcases (show a=1 ∨ a=2 ∨ a=3 by omega) with rfl|rfl|rfl
    · have hls : l.sum=2 := by omega
      rw [hls] at ht
      rw [hh] at he
      norm_num [W] at ht he
      omega
    · rfl
    · have hls : l.sum=0 := by omega
      rw [hls] at ht
      rw [hh] at he
      norm_num [W] at ht he
      omega
  constructor
  · intro hh
    rcases (show a=1 ∨ a=2 ∨ a=3 by omega) with rfl|rfl|rfl
    · have hls : l.sum=4 := by omega
      rw [hls] at ht
      rw [hh] at he
      norm_num [W] at ht he
      omega
    · rfl
    · have hls : l.sum=2 := by omega
      rw [hls] at ht
      rw [hh] at he
      norm_num [W] at ht he
      omega
  constructor
  · intro hh
    rcases (show a=1 ∨ a=2 ∨ a=3 by omega) with rfl|rfl|rfl
    · have hls : l.sum=5 := by omega
      rw [hls] at ht
      rw [hh] at he
      norm_num [W] at ht he
      omega
    · have hls : l.sum=4 := by omega
      rw [hls] at ht
      rw [hh] at he
      norm_num [W] at ht he
      omega
    · rfl
  · intro hh
    rcases (show a=1 ∨ a=2 ∨ a=3 by omega) with rfl|rfl|rfl
    · have hls : l.sum=6 := by omega
      rw [hls] at ht
      rw [hh] at he
      norm_num [W] at ht he
      omega
    · rfl
    · have hls : l.sum=4 := by omega
      rw [hls] at ht
      rw [hh] at he
      norm_num [W] at ht he
      omega

theorem optimal_empty {l : List ℕ} (h : Optimal l) (hs : l.sum=0) : l=[] := by
  cases l with
  | nil => rfl
  | cons a l =>
    have ha : 0<a := h.1 a (by simp)
    simp at hs
    omega

theorem optimal_one {l : List ℕ} (h : Optimal l) (hs : l.sum=1) : l=[1] := by
  cases l with
  | nil => simp at hs
  | cons a l =>
    have ha := (all_optimal_heads_small h (Or.inl hs)).1 hs
    have hl : l.sum=0 := by simp [ha] at hs; omega
    rw [ha,optimal_empty (optimal_tail h) hl]

theorem optimal_three {l : List ℕ} (h : Optimal l) (hs : l.sum=3) : l=[2,1] := by
  cases l with
  | nil => simp at hs
  | cons a l =>
    have ha := (all_optimal_heads_small h (Or.inr (Or.inl hs))).2.1 hs
    have hl : l.sum=1 := by simp [ha] at hs; omega
    rw [ha,optimal_one (optimal_tail h) hl]

theorem optimal_five_unique {l : List ℕ} (h : Optimal l) (hs : l.sum=5) : l=[2,2,1] := by
  cases l with
  | nil => simp at hs
  | cons a l =>
    have ha := (all_optimal_heads_small h (Or.inr (Or.inr (Or.inl hs)))).2.2.1 hs
    have hl : l.sum=3 := by simp [ha] at hs; omega
    rw [ha,optimal_three (optimal_tail h) hl]

theorem optimal_six_unique {l : List ℕ} (h : Optimal l) (hs : l.sum=6) : l=[3,2,1] := by
  cases l with
  | nil => simp at hs
  | cons a l =>
    have ha := (all_optimal_heads_small h (Or.inr (Or.inr (Or.inr (Or.inl hs))))).2.2.2.1 hs
    have hl : l.sum=3 := by simp [ha] at hs; omega
    rw [ha,optimal_three (optimal_tail h) hl]

theorem optimal_seven_unique {l : List ℕ} (h : Optimal l) (hs : l.sum=7) : l=[2,2,2,1] := by
  cases l with
  | nil => simp at hs
  | cons a l =>
    have ha := (all_optimal_heads_small h (Or.inr (Or.inr (Or.inr (Or.inr hs))))).2.2.2.2 hs
    have hl : l.sum=5 := by simp [ha] at hs; omega
    rw [ha,optimal_five_unique (optimal_tail h) hl]

theorem optimal_five_shape (k : ℕ) (l : List ℕ) (h : Optimal l) (hs : l.sum=5+3*k) :
    l=List.replicate k 3++[2,2,1] := by
  induction k generalizing l with
  | zero => simp at hs; simpa using optimal_five_unique h hs
  | succ k ih =>
    cases l with
    | nil => simp at hs
    | cons a l =>
      have ha := optimal_large_head h (by omega)
      have hl : l.sum=5+3*k := by simp [ha] at hs; omega
      rw [ha,ih l (optimal_tail h) hl,List.replicate_succ,List.cons_append]

theorem optimal_six_shape (k : ℕ) (l : List ℕ) (h : Optimal l) (hs : l.sum=6+3*k) :
    l=List.replicate (k+1) 3++[2,1] := by
  induction k generalizing l with
  | zero => simp at hs; simpa using optimal_six_unique h hs
  | succ k ih =>
    cases l with
    | nil => simp at hs
    | cons a l =>
      have ha := optimal_large_head h (by omega)
      have hl : l.sum=6+3*k := by simp [ha] at hs; omega
      rw [ha,ih l (optimal_tail h) hl]
      simp [List.replicate_succ]

theorem optimal_seven_shape (k : ℕ) (l : List ℕ) (h : Optimal l) (hs : l.sum=7+3*k) :
    l=List.replicate k 3++[2,2,2,1] := by
  induction k generalizing l with
  | zero => simp at hs; simpa using optimal_seven_unique h hs
  | succ k ih =>
    cases l with
    | nil => simp at hs
    | cons a l =>
      have ha := optimal_large_head h (by omega)
      have hl : l.sum=7+3*k := by simp [ha] at hs; omega
      rw [ha,ih l (optimal_tail h) hl,List.replicate_succ,List.cons_append]

theorem unique_optimal_composition (l l' : List ℕ) (h : Optimal l) (h' : Optimal l')
    (hs : l.sum=l'.sum) (hm : 5≤l.sum) : l=l' := by
  let k := (l.sum-5)/3
  have hh : l.sum=5+3*k ∨ l.sum=6+3*k ∨ l.sum=7+3*k := by dsimp [k]; omega
  rcases hh with h5|h6|h7
  · rw [optimal_five_shape k l h h5,optimal_five_shape k l' h' (hs.symm.trans h5)]
  · rw [optimal_six_shape k l h h6,optimal_six_shape k l' h' (hs.symm.trans h6)]
  · rw [optimal_seven_shape k l h h7,optimal_seven_shape k l' h' (hs.symm.trans h7)]

theorem W_one_gap (m : ℕ) (hm : 2≤m) : 100*(W m+2)≤99*W (m+1) := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    by_cases hsmall : m<8
    · interval_cases m <;> norm_num [W] at *
    · have h := ih (m-3) (by omega) (by omega)
      have h1 : m-3+3=m := by omega
      have h2 : m-3+1+3=m+1 := by omega
      have h3 := W_step (m-3) (by omega)
      have h4 := W_step (m-3+1) (by omega)
      rw [h1] at h3
      rw [h2] at h4
      omega

theorem W_two_gap (m : ℕ) (hm : 6≤m) : 100*(2*W m+1)≤99*W (m+2) := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    by_cases hsmall : m<9
    · interval_cases m <;> norm_num [W] at *
    · have h := ih (m-3) (by omega) (by omega)
      have h1 : m-3+3=m := by omega
      have h2 : m-3+2+3=m+2 := by omega
      have h3 := W_step (m-3) (by omega)
      have h4 := W_step (m-3+2) (by omega)
      rw [h1] at h3
      rw [h2] at h4
      omega

theorem head_one_gap (l : List ℕ) (hp : Positive l) (hm : 2≤l.sum) :
    100*(2*T (1::l)+1)≤99*W (1::l).sum := by
  have h := arbitrary_composition_bound l hp
  have hh := W_one_gap l.sum hm
  simp only [T,List.sum_cons]
  rw [show 1+l.sum=l.sum+1 by omega]
  omega

theorem head_two_gap (l : List ℕ) (hp : Positive l) (hm : 6≤l.sum) :
    100*(2*T (2::l)+1)≤99*W (2::l).sum := by
  have h := arbitrary_composition_bound l hp
  have hh := W_two_gap l.sum hm
  simp only [T,List.sum_cons]
  rw [show 2+l.sum=l.sum+2 by omega]
  omega

theorem large_split_relative (a : ℕ) (l : List ℕ) (ha : 5≤a) :
    6*(2*T (a::l)+1)≤5*(2*T (3::(a-3)::l)+1) := by
  simp only [T]
  have ha' : 6*a≤15*(a-3) := by omega
  have hh := Nat.mul_le_mul_right (T l) ha'
  nlinarith

/-- A uniform quantitative stability theorem: any nonoptimal composition of
    mass at least five loses at least one percent of W=2S+1. -/
theorem nonoptimal_gap (l : List ℕ) (hp : Positive l) (hm : 5≤l.sum)
    (hne : 2*T l+1≠W l.sum) :
    100*(2*T l+1)≤99*W l.sum := by
  generalize hs : l.sum=m
  induction m using Nat.strong_induction_on generalizing l with
  | h m ih =>
    by_cases hsmall : m<8
    · have hb := arbitrary_composition_bound l hp
      rw [hs] at hb hne
      have hw : W m≤100 := by
        have hm' : 5≤m := by omega
        interval_cases m <;> norm_num [W]
      omega
    · cases l with
      | nil => simp at hs; omega
      | cons a l =>
        have ha : 0<a := hp a (by simp)
        have hl : Positive l := fun b hb => hp b (by simp [hb])
        have hsum : a+l.sum=m := by simpa using hs
        by_cases h1 : a=1
        · subst a; rw [← hs]; exact head_one_gap l hl (by omega)
        by_cases h2 : a=2
        · subst a; rw [← hs]; exact head_two_gap l hl (by omega)
        by_cases h3 : a=3
        · subst a
          have hlm : 5≤l.sum := by omega
          have hlt : l.sum<m := by omega
          have hW : W m=3*W l.sum := by
            rw [← hsum,show 3+l.sum=l.sum+3 by omega,W_step _ hlm]
          have hne' : 2*T l+1≠W l.sum := by
            intro hh
            apply hne
            rw [hs,hW]
            simp only [T]
            omega
          have hg := ih l.sum hlt l hl hlm hne' rfl
          rw [hW]
          simp only [T]
          omega
        by_cases h4 : a=4
        · subst a
          have hp' : Positive (2::l) := by
            intro b hb
            simp only [List.mem_cons] at hb
            rcases hb with rfl|hb
            · decide
            · exact hl _ hb
          have hg := head_two_gap (2::l) hp' (by simp; omega)
          have hlt := split_four l
          have hsum' : (2::2::l).sum=m := by simp; omega
          rw [hsum'] at hg
          omega
        · have hlarge : 5≤a := by omega
          have hp' : Positive (3::(a-3)::l) := by
            intro b hb
            simp only [List.mem_cons] at hb
            rcases hb with rfl|rfl|hb
            · decide
            · omega
            · exact hl _ hb
          have hb := arbitrary_composition_bound _ hp'
          have hrel := large_split_relative a l hlarge
          have hsum' : (3::(a-3)::l).sum=m := by simp; omega
          rw [hsum'] at hb
          omega

theorem near_optimal_forces_exact (l : List ℕ) (hp : Positive l) (hm : 5≤l.sum)
    (hnear : 99*W l.sum<100*(2*T l+1)) : Optimal l := by
  refine ⟨hp,?_⟩
  by_contra hne
  exact (not_lt_of_ge (nonoptimal_gap l hp hm hne)) hnear

#print axioms W_one_strict
#print axioms W_two_strict
#print axioms optimal_tail
#print axioms optimal_head_le_three
#print axioms optimal_large_head
#print axioms all_optimal_heads_small
#print axioms optimal_empty
#print axioms optimal_one
#print axioms optimal_three
#print axioms optimal_five_unique
#print axioms optimal_six_unique
#print axioms optimal_seven_unique
#print axioms optimal_five_shape
#print axioms optimal_six_shape
#print axioms optimal_seven_shape
#print axioms unique_optimal_composition
#print axioms W_one_gap
#print axioms W_two_gap
#print axioms head_one_gap
#print axioms head_two_gap
#print axioms large_split_relative
#print axioms nonoptimal_gap
#print axioms near_optimal_forces_exact
end GeodesicComposition
