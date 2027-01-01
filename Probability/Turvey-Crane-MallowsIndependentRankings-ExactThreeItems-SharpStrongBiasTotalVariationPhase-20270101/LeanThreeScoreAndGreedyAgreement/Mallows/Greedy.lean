import Mathlib.Data.Real.Basic
import Mathlib.Data.List.Chain
import Mathlib.Tactic
namespace Mallows
structure Tags where
  D : ℕ → Bool
  P : ℕ → Bool
  N : ℕ → Bool

-- N is stored by its left endpoint; its score is attached at the right endpoint.
def clearNear (t : Tags) (s : ℕ) (one : Bool) : Prop := 
  (∀ i, i   ≤   s + 2 → s   ≤   i + 1 → t.D i = false) ∧
  (∀ i, i   ≤   s + 2 → s   ≤   i + 2 → i  ≠  s → t.P i = false) ∧
  (∀ i, i   ≤   s + 2 → s   ≤   i + 2 → i  ≠  s → t.N i = false) ∧
  (if one then t.N s = false else t.P s = false)
def Good (t : Tags) : Prop := 
  (∀ i, t.D i = true → t.D (i + 1) = true → t.D (i + 2) = false) ∧
  (∀ i, t.P i = true → clearNear t i true) ∧
  (∀ i, t.N i = true → clearNear t i false)
def Closed (t : Tags) (n : ℕ) : Prop := 
  (∀ i, i < n → n   ≤   i + 1 → t.D i = false) ∧
  (∀ i, i < n → n   ≤   i + 2 → t.P i = false) ∧
  (∀ i, i < n → n   ≤   i + 2 → t.N i = false)
noncomputable def taggedScore (t : Tags) (eps : ℕ → ℝ) (i : ℕ) : ℝ := 
  if t.P i then (i:ℝ) + 2+eps i else
  if 2   ≤   i ∧ t.N (i-2) = true then (i:ℝ)-2-eps i else
  if t.D i then (i:ℝ) + 1+eps i else i

-- Right-endpoint greedy, literally as in the manuscript (0-based).
def greedy (t : Tags) (n : ℕ) : List ℕ := 
  if _hn0 : n = 0 then [] else
  if _hn3 : 3   ≤   n ∧ t.P (n-3) = true then
    greedy t (n-3) ++ [n-2,n-1,n-3]
  else if _hnN : 3   ≤   n ∧ t.N (n-3) = true then
    greedy t (n-3) ++ [n-1,n-3,n-2]
  else if _hnD : 2   ≤   n ∧ t.D (n-2) = true then
    greedy t (n-2) ++ [n-1,n-2]
  else greedy t (n-1) ++ [n-1]
termination_by n
decreasing_by all_goals omega

theorem no_cross_score {t : Tags} {eps : ℕ → ℝ}
    (he : ∀ i, 0<eps i ∧ eps i<1/5) {n : ℕ} (hc : Closed t n) :
    ∀ i < n, taggedScore t eps i < (n:ℝ)-1 + 1/5 :=  by
  intro i hi
  unfold taggedScore
  split
  · rename_i h
    have H : i + 2 < n :=  by
      by_contra! hn
      have :=  hc.2.1 i hi hn
      simp_all
    have h' : (i:ℝ) + 2   ≤   (n:ℝ)-1 :=  by
      have : (i:ℝ)+3   ≤   n := by exact_mod_cast (show i+3  ≤  n by omega)
      linarith
    linarith [(he i).2]
  · split
    · have h' : (i:ℝ)   ≤   (n:ℝ)-1 :=  by
        have : (i:ℝ) + 1   ≤   n :=  by exact_mod_cast (show i + 1   ≤   n by omega)
        linarith
      linarith [(he i).1]
    · split
      · rename_i h
        have H : i + 1 < n :=  by
          by_contra! hn
          have :=  hc.1 i hi hn
          simp_all
        have h' : (i:ℝ) + 1   ≤   (n:ℝ)-1 :=  by
          have : (i:ℝ) + 2   ≤   n :=  by exact_mod_cast (show i + 2   ≤   n by omega)
          linarith
        linarith [(he i).2]
      · have h' : (i:ℝ) + 1   ≤   n :=  by exact_mod_cast (show i + 1   ≤   n by omega)
        linarith
theorem closed_trimer {t : Tags} {s : ℕ} {b : Bool} (h : clearNear t s b) :
    Closed t s := by
  refine ⟨?_,?_,?_⟩
  · intro i hi hc; exact h.1 i (by omega) (by omega)
  · intro i hi hc; exact h.2.1 i (by omega) (by omega) (by omega)
  · intro i hi hc; exact h.2.2.1 i (by omega) (by omega) (by omega)

theorem score_trim_pos {t : Tags} {eps : ℕ → ℝ} {s : ℕ} (hp : t.P s=true)
    (h : clearNear t s true) :
    taggedScore t eps s=(s:ℝ)+2+eps s ∧
    taggedScore t eps (s+1)=(s:ℝ)+1 ∧
    taggedScore t eps (s+2)=(s:ℝ)+2 := by
  have hp1 := h.2.1 (s+1) (by omega) (by omega) (by omega)
  have hp2 := h.2.1 (s+2) (by omega) (by omega) (by omega)
  have hd1 := h.1 (s+1) (by omega) (by omega)
  have hd2 := h.1 (s+2) (by omega) (by omega)
  have hn0 : t.N s=false := h.2.2.2
  have hn1 : 2  ≤  s+1 → t.N (s+1-2)=false := by
    intro hh; exact h.2.2.1 _ (by omega) (by omega) (by omega)
  simp [taggedScore,hp,hp1,hp2,hd1,hd2,hn0,show s+2-2=s by omega]
  intro hh
  have H := hn1 (by omega); have E : s+1-2=s-1 := by omega
  rw [E] at H
  simp [H]

theorem score_trim_neg {t : Tags} {eps : ℕ → ℝ} {s : ℕ} (hn : t.N s=true)
    (h : clearNear t s false) :
    taggedScore t eps s=(s:ℝ) ∧
    taggedScore t eps (s+1)=(s:ℝ)+1 ∧
    taggedScore t eps (s+2)=(s:ℝ)-eps (s+2) := by
  have hp0 : t.P s=false := h.2.2.2
  have hp1 := h.2.1 (s+1) (by omega) (by omega) (by omega)
  have hp2 := h.2.1 (s+2) (by omega) (by omega) (by omega)
  have hd0 := h.1 s (by omega) (by omega)
  have hd1 := h.1 (s+1) (by omega) (by omega)
  have hn0 : 2  ≤  s → t.N (s-2)=false := by
    intro hh; exact h.2.2.1 _ (by omega) (by omega) (by omega)
  have hn1 : 2  ≤  s+1 → t.N (s+1-2)=false := by
    intro hh; exact h.2.2.1 _ (by omega) (by omega) (by omega)
  simp [taggedScore,hp0,hp1,hp2,hd0,hd1,hn,show s+2-2=s by omega]
  constructor
  · intro hh; simp [hn0 hh]
  · intro hh
    have H := hn1 (by omega)
    have E : s+1-2=s-1 := by omega
    rw [E] at H
    simp [H]

-- Any trimer intersecting an active dimer is absent.
theorem dimer_forbid_P {t : Tags} (hg : Good t) {s i : ℕ}
    (h : t.D s=true) (h1 : i  ≤  s+1) (h2 : s  ≤  i+2) : t.P i=false := by
  cases hp : t.P i
  · rfl
  · have := (hg.2.1 i hp).1 s h2 h1
    simp_all
theorem dimer_forbid_N {t : Tags} (hg : Good t) {s i : ℕ}
    (h : t.D s=true) (h1 : i  ≤  s+1) (h2 : s  ≤  i+2) : t.N i=false := by
  cases hn : t.N i
  · rfl
  · have := (hg.2.2 i hn).1 s h2 h1
    simp_all
theorem closed_dimer_start {t : Tags} (hg : Good t) {s : ℕ}
    (h : t.D s=true) (hp : s>0 → t.D (s-1)=false) : Closed t s := by
  refine ⟨?_,?_,?_⟩
  · intro i hi hc
    have hs : i=s-1 := by omega
    rw [hs]
    exact hp (by omega)
  · intro i hi hc; exact dimer_forbid_P hg h (by omega) (by omega)
  · intro i hi hc; exact dimer_forbid_N hg h (by omega) (by omega)

theorem score_dimer_left {t : Tags} {eps : ℕ → ℝ} (hg : Good t) {s : ℕ}
    (h : t.D s=true) : taggedScore t eps s=(s:ℝ)+1+eps s := by
  have hp := dimer_forbid_P hg h (i:=s) (by omega) (by omega)
  have hn : 2  ≤  s → t.N (s-2)=false := by
    intro hh; exact dimer_forbid_N hg h (by omega) (by omega)
  simp [taggedScore,hp,h]
  intro hh
  simp [hn hh]
theorem score_dimer_right {t : Tags} {eps : ℕ → ℝ} (hg : Good t) {s : ℕ}
    (h : t.D s=true) (hd : t.D (s+1)=false) :
    taggedScore t eps (s+1)=(s:ℝ)+1 := by
  have hp := dimer_forbid_P hg h (i:=s+1) (by omega) (by omega)
  have hn : 2  ≤  s+1 → t.N (s+1-2)=false := by
    intro hh; exact dimer_forbid_N hg h (by omega) (by omega)
  simp [taggedScore,hp,hd]
  intro hh
  have H := hn (by omega)
  have E : s+1-2=s-1 := by omega
  rw [E] at H
  simp [H]
theorem closed_mono {t : Tags} {s : ℕ} (hc : Closed t (s+1))
    (hp : ¬(3 ≤ s+1 ∧ t.P (s+1-3)=true))
    (hn : ¬(3 ≤ s+1 ∧ t.N (s+1-3)=true))
    (hd : ¬(2 ≤ s+1 ∧ t.D (s+1-2)=true)) : Closed t s := by
  refine ⟨?_,?_,?_⟩
  · intro i hi h
    have E : i=s+1-2 := by omega
    rw [E]
    cases H : t.D (s+1-2)
    · rfl
    · exact False.elim (hd ⟨by omega,H⟩)
  · intro i hi h
    by_cases hi' : s+1 ≤ i+2
    · exact hc.2.1 i (by omega) hi'
    · have E : i=s+1-3 := by omega
      rw [E]; cases H : t.P (s+1-3)
      · rfl
      · exact False.elim (hp ⟨by omega,H⟩)
  · intro i hi h
    by_cases hi' : s+1 ≤ i+2
    · exact hc.2.2 i (by omega) hi'
    · have E : i=s+1-3 := by omega
      rw [E]; cases H : t.N (s+1-3)
      · rfl
      · exact False.elim (hn ⟨by omega,H⟩)

theorem score_mono {t : Tags} {eps : ℕ → ℝ} {s : ℕ}
    (hc : Closed t (s+1))
    (hn : ¬(3 ≤ s+1 ∧ t.N (s+1-3)=true)) : taggedScore t eps s=s := by
  have hp := hc.2.1 s (by omega) (by omega)
  have hd := hc.1 s (by omega) (by omega)
  have H : ¬(2 ≤ s ∧ t.N (s-2)=true) := by
    rintro ⟨h1,h2⟩
    apply hn
    exact ⟨by omega,by convert h2 using 2⟩
  simp [taggedScore,hp,hd,H]

theorem greedy_mem (t : Tags) (n i : ℕ) : i ∈ greedy t n ↔ i<n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rw [greedy]
    split
    · simp_all
    · split
      · rename_i h
        simp [ih (n-3) (by omega),List.mem_append]
        omega
      · split
        · rename_i h
          simp [ih (n-3) (by omega),List.mem_append]
          omega
        · split
          · rename_i h
            simp [ih (n-2) (by omega),List.mem_append]
            omega
          · simp [ih (n-1) (by omega),List.mem_append]
            omega

theorem greedy_double {t : Tags} (hg : Good t) {s : ℕ}
    (h0 : t.D s=true) (h1 : t.D (s+1)=true)
    (hp : ¬(3 ≤ s+3 ∧ t.P (s+3-3)=true))
    (hn : ¬(3 ≤ s+3 ∧ t.N (s+3-3)=true)) :
    greedy t (s+3)=greedy t s ++ [s,s+2,s+1] := by
  have hD : 2 ≤ s+3 ∧ t.D (s+3-2)=true := ⟨by omega,by simpa using h1⟩
  rw [greedy.eq_def t (s+3)]
  rw [dif_neg (show s+3 ≠ 0 by omega),dif_neg hp,dif_neg hn,dif_pos hD]
  have hp' : ¬(3 ≤ s+1 ∧ t.P (s+1-3)=true) := by
    rintro ⟨ha,hb⟩
    have H := dimer_forbid_P hg h0 (i:=s+1-3) (by omega) (by omega)
    simp_all
  have hn' : ¬(3 ≤ s+1 ∧ t.N (s+1-3)=true) := by
    rintro ⟨ha,hb⟩
    have H := dimer_forbid_N hg h0 (i:=s+1-3) (by omega) (by omega)
    simp_all
  have hd' : ¬(2 ≤ s+1 ∧ t.D (s+1-2)=true) := by
    rintro ⟨ha,hb⟩
    have H := hg.1 (s-1) (by convert hb using 2)
      (by convert h0 using 2 ; omega)
    have e : s-1+2=s+1 := by omega
    rw [e,h1] at H
    contradiction
  have e : s+3-2=s+1 := by omega
  rw [e, greedy.eq_def t (s+1)]
  rw [dif_neg (show s+1 ≠ 0 by omega),dif_neg hp',dif_neg hn',dif_neg hd']
  simp [List.append_assoc]
end Mallows

#print axioms Mallows.no_cross_score
#print axioms Mallows.closed_trimer
#print axioms Mallows.score_trim_pos
#print axioms Mallows.score_trim_neg
#print axioms Mallows.dimer_forbid_P
#print axioms Mallows.dimer_forbid_N
#print axioms Mallows.closed_dimer_start
#print axioms Mallows.score_dimer_left
#print axioms Mallows.score_dimer_right
#print axioms Mallows.closed_mono
#print axioms Mallows.score_mono
#print axioms Mallows.greedy_mem
#print axioms Mallows.greedy_double
