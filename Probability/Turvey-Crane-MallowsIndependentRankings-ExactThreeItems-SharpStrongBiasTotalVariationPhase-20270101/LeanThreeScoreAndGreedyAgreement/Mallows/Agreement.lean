import Mallows.Greedy
namespace Mallows
theorem append_sorted {t : Tags} {eps : ℕ → ℝ}
    (he : ∀ i, 0<eps i ∧ eps i<1/5) {s : ℕ}
    (hc : Closed t s)
    (hs : List.Pairwise (fun i j => taggedScore t eps i < taggedScore t eps j) (greedy t s))
    {l : List ℕ}
    (hl : List.Pairwise (fun i j => taggedScore t eps i < taggedScore t eps j) l)
    (hb : ∀ i∈l, (s:ℝ)-1/5 < taggedScore t eps i) :
    List.Pairwise (fun i j => taggedScore t eps i < taggedScore t eps j) (greedy t s ++ l) := by
  apply List.pairwise_append.mpr
  refine ⟨hs,hl,?_⟩
  intro i hi j hj
  have H := no_cross_score he hc i ((greedy_mem t s i).1 hi)
  linarith [hb j hj]

theorem greedy_sorted {t : Tags} {eps : ℕ → ℝ} (hg : Good t)
    (he : ∀ i, 0<eps i ∧ eps i<1/5) (n : ℕ) (hc : Closed t n) :
    List.Pairwise (fun i j => taggedScore t eps i < taggedScore t eps j) (greedy t n) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases h0 : n=0
    · rw [greedy.eq_def, dif_pos h0]
      simp
    by_cases hP : 3 ≤ n ∧ t.P (n-3)=true
    · let s := n-3
      have hn : n=s+3 := by dsimp [s]; omega
      have hp : t.P s=true := hP.2
      have H := hg.2.1 s hp
      have Hc := closed_trimer H
      have Hs := score_trim_pos (eps:=eps) hp H
      rw [greedy.eq_def, dif_neg h0, dif_pos hP]
      rw [show n-2=s+1 by omega,show n-1=s+2 by omega]
      apply append_sorted he Hc (ih s (by omega) Hc)
      · change List.Pairwise (fun i j => taggedScore t eps i < taggedScore t eps j) [s+1,s+2,s]
        simp [List.pairwise_cons,Hs.1,Hs.2.1,Hs.2.2]
        all_goals (try constructor) <;> linarith [(he s).1]
      · intro i hi
        simp only [List.mem_cons,List.not_mem_nil,or_false] at hi
        change i=s+1 ∨ i=s+2 ∨ i=s at hi
        rcases hi with rfl|rfl|rfl
        all_goals simp [Hs.1,Hs.2.1,Hs.2.2] ; linarith [(he s).1]
    by_cases hN : 3 ≤ n ∧ t.N (n-3)=true
    · let s := n-3
      have hn : n=s+3 := by dsimp [s]; omega
      have h : t.N s=true := hN.2
      have H := hg.2.2 s h
      have Hc := closed_trimer H
      have Hs := score_trim_neg (eps:=eps) h H
      rw [greedy.eq_def,dif_neg h0,dif_neg hP,dif_pos hN]
      rw [show n-2=s+1 by omega,show n-1=s+2 by omega]
      apply append_sorted he Hc (ih s (by omega) Hc)
      · change List.Pairwise (fun i j => taggedScore t eps i < taggedScore t eps j) [s+2,s,s+1]
        simp [List.pairwise_cons,Hs.1,Hs.2.1,Hs.2.2]
        all_goals (try constructor) <;> linarith [(he (s+2)).1]
      · intro i hi
        simp only [List.mem_cons,List.not_mem_nil,or_false] at hi
        change i=s+2 ∨ i=s ∨ i=s+1 at hi
        rcases hi with rfl|rfl|rfl
        all_goals simp [Hs.1,Hs.2.1,Hs.2.2] <;> linarith [(he (s+2)).2]
    by_cases hD : 2 ≤ n ∧ t.D (n-2)=true
    · let s := n-2
      have hn : n=s+2 := by dsimp [s]; omega
      have h : t.D s=true := hD.2
      have hdRight : t.D (s+1)=false := hc.1 (s+1) (by omega) (by omega)
      have hL := score_dimer_left (eps:=eps) hg h
      have hR := score_dimer_right (eps:=eps) hg h hdRight
      by_cases hprev : s>0 ∧ t.D (s-1)=true
      · let r := s-1
        have hr : r+1=s := by dsimp [r]; omega
        have hR0 : t.D r=true := hprev.2
        have hR1 : t.D (r+1)=true := by rwa [hr]
        have hN' : ¬(3 ≤ r+3 ∧ t.N (r+3-3)=true) := by rw [show r+3=n by omega]; exact hN
        have hP' : ¬(3 ≤ r+3 ∧ t.P (r+3-3)=true) := by rw [show r+3=n by omega]; exact hP
        have eq := greedy_double hg hR0 hR1 hP' hN'
        rw [show r+3=n by omega] at eq
        rw [eq]
        have hdprev : r>0 → t.D (r-1)=false := by
          intro hpos
          cases H : t.D (r-1)
          · rfl
          · have hh := hg.1 (r-1) H (by rwa [show r-1+1=r by omega])
            rw [show r-1+2=r+1 by omega,hR1] at hh
            contradiction
        have Hc := closed_dimer_start hg hR0 hdprev
        have hR0s := score_dimer_left (eps:=eps) hg hR0
        have hR1s := score_dimer_left (eps:=eps) hg hR1
        have hR2s : taggedScore t eps (r+2)=(r:ℝ)+2 := by
          rw [show r+2=s+1 by omega,hR]
          have hr' : (r:ℝ)+1=s := by exact_mod_cast hr
          linarith
        have hR1s' : taggedScore t eps (r+1)=(r:ℝ)+2+eps (r+1) := by
          rw [hR1s]; push_cast; ring
        apply append_sorted he Hc (ih r (by omega) Hc)
        · simp [List.pairwise_cons,hR0s,hR1s',hR2s]
          refine ⟨⟨?_,?_⟩,?_⟩ <;> linarith [(he r).2,(he (r+1)).1]
        · intro i hi
          simp only [List.mem_cons,List.not_mem_nil,or_false] at hi
          rcases hi with rfl|rfl|rfl
          all_goals simp [hR0s,hR1s',hR2s] ; linarith [(he r).1,(he (r+1)).1]
      · have hdprev : s>0 → t.D (s-1)=false := by
          intro hpos
          cases hh : t.D (s-1)
          · rfl
          · exact False.elim (hprev ⟨hpos,hh⟩)
        have Hc := closed_dimer_start hg h hdprev
        rw [greedy.eq_def,dif_neg h0,dif_neg hP,dif_neg hN,dif_pos hD]
        rw [show n-1=s+1 by omega]
        apply append_sorted he Hc (ih s (by omega) Hc)
        · change List.Pairwise (fun i j => taggedScore t eps i < taggedScore t eps j) [s+1,s]
          simp [List.pairwise_cons,hL,hR,(he s).1]
        · intro i hi
          simp only [List.mem_cons,List.not_mem_nil,or_false] at hi
          change i=s+1 ∨ i=s at hi
          rcases hi with rfl|rfl
          all_goals simp [hL,hR] ; linarith [(he s).1]
    · let s := n-1
      have hn : n=s+1 := by dsimp [s]; omega
      rw [hn] at hc hP hN hD
      have Hc := closed_mono hc hP hN hD
      have Hs := score_mono (eps:=eps) hc hN
      rw [greedy.eq_def,dif_neg h0]
      have hP' : ¬(3 ≤ n ∧ t.P (n-3)=true) := by rwa [hn]
      have hN' : ¬(3 ≤ n ∧ t.N (n-3)=true) := by rwa [hn]
      have hD' : ¬(2 ≤ n ∧ t.D (n-2)=true) := by rwa [hn]
      rw [dif_neg hP',dif_neg hN',dif_neg hD']
      apply append_sorted he Hc (ih s (by omega) Hc)
      · simp
      · intro i hi
        have hi' : i=s := List.mem_singleton.mp hi
        rw [hi',Hs]
        norm_num

theorem tag_greedy_rank {t : Tags} {eps : ℕ → ℝ} (hg : Good t)
    (he : ∀ i, 0<eps i ∧ eps i<1/5) (n : ℕ) (hc : Closed t n) :
    (∀ i, i ∈ greedy t n ↔ i<n) ∧
    List.Pairwise (fun i j => taggedScore t eps i < taggedScore t eps j) (greedy t n) ∧
    (greedy t n).Nodup := by
  have hs := greedy_sorted hg he n hc
  have hd : List.Pairwise (fun i j => i≠j) (greedy t n) := hs.imp (fun h => ne_of_apply_ne (taggedScore t eps) (ne_of_lt h))
  letI : Std.Irrefl (fun i j : ℕ => i≠j) := ⟨fun i h => h rfl⟩
  exact ⟨greedy_mem t n,hs,hd.nodup⟩
end Mallows

#print axioms Mallows.append_sorted
#print axioms Mallows.greedy_sorted
#print axioms Mallows.tag_greedy_rank
