import OddEarly
namespace OddSwitchGraph
open EvenSwitchGraph SwitchingWalk

theorem terminal_count_k (k r : ℕ) (hk : 4 ≤ k) (hr : r ≤ 2*k) :
    (degreeTotal (VWord k++up r)).count (k:ℤ)=
      if r=0 then 0 else if r=2*k then 2 else 1 := by
  rw [degreeTotal_early_formula]
  have hc : (degreeVals 0 (VWord k)).count (k:ℤ)=0 := by
    apply List.count_eq_zero.mpr
    intro h
    have hh := VWord_degree_bound k _ h
    omega
  rw [hc]
  split <;> split <;> split <;> split <;> try split
  all_goals omega

theorem terminal_count_kminus (k r : ℕ) (hk : 4 ≤ k) (hr : r ≤ 2*k) :
    (degreeTotal (VWord k++up r)).count ((k:ℤ)-1)=
      if r ≤ 1 then 0 else if 2*k-1 ≤ r then 2 else 1 := by
  rw [degreeTotal_early_formula]
  have hc : (degreeVals 0 (VWord k)).count ((k:ℤ)-1)=0 := by
    apply List.count_eq_zero.mpr
    intro h
    have hh := VWord_degree_bound k _ h
    omega
  rw [hc]
  split <;> split <;> split <;> split <;> try split
  all_goals omega

theorem terminal_count_middle (k r : ℕ) (hk : 4 ≤ k) (z : ℤ)
    (hz1 : -(k:ℤ) ≤ z) (hz2 : z ≤ (k:ℤ)-2) :
    2 ≤ (degreeTotal (VWord k++up r)).count z := by
  rw [degreeTotal_early_formula]
  have hh := VWord_repeated k (by omega) z hz1 hz2
  omega

theorem terminal_count_bound (k r : ℕ) (hk : 4 ≤ k) (hr : r ≤ 2*k) (z : ℤ)
    (hz : 0 < (degreeTotal (VWord k++up r)).count z) :
    -(k:ℤ) ≤ z ∧ z ≤ (k:ℤ) := by
  rw [degreeTotal_early_formula] at hz
  by_contra hn
  have hc : (degreeVals 0 (VWord k)).count z=0 := by
    apply List.count_eq_zero.mpr
    intro h
    have hh := VWord_degree_bound k z h
    exact hn ⟨hh.1,by omega⟩
  rw [hc] at hz
  split at hz <;> split at hz <;> split at hz <;> omega

theorem actual_count_positive {m : ℕ} (x : Fin m → Bool) (u : OV m) :
    0 < (degreeTotal (word x)).count (degreeO (pal x) u-(m:ℤ)) := by
  rw [actual_total_count,← Finset.card_filter]
  apply Finset.card_pos.mpr
  exact ⟨u,by simp⟩

theorem terminal_degree_bound {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k) (hr : r ≤ 2*k)
    (hw : word x=VWord k++up r) (u : OV m) :
    -(k:ℤ) ≤ degreeO (pal x) u-(m:ℤ) ∧ degreeO (pal x) u-(m:ℤ) ≤ k := by
  have h := actual_count_positive x u
  rw [hw] at h
  exact terminal_count_bound k r hk hr _ h

theorem terminal_none_repeated {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k) (hr : r ≤ 2*k)
    (hw : word x=VWord k++up r) : RepeatedO (pal x) none := by
  rw [actual_repeated_iff_count,degreeO_universal,hw]
  have hh : (∑ i : Fin m, sign (x i))=(r:ℤ)-k := by
    have he : (word x).sum=∑ i : Fin m, sign (x i) := by simp [word,List.sum_ofFn]
    rw [hw,List.sum_append,VWord_sum,up_sum] at he
    omega
  rw [hh,show (m:ℤ)+((r:ℤ)-k)-(m:ℤ)=(r:ℤ)-k by ring]
  by_cases h : r ≤ 2*k-2
  · exact terminal_count_middle k r hk _ (by omega) (by omega)
  · have h' : r=2*k-1 ∨ r=2*k := by omega
    rcases h' with h'|h'
    · rw [show (r:ℤ)-k=(k:ℤ)-1 by omega,terminal_count_kminus k r hk hr]
      simp [show ¬r ≤ 1 by omega,show 2*k-1 ≤ r by omega]
    · rw [show (r:ℤ)-k=(k:ℤ) by omega,terminal_count_k k r hk hr]
      simp [h',show k≠0 by omega]

theorem terminal_edge_fixed {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k) (hr : r ≤ 2*k)
    (hw : word x=VWord k++up r) (hend : r=0 ∨ r=2*k) :
    GaugeStep (pal x)=pal x := by
  classical
  have hAll : ∀ u : OV m, RepeatedO (pal x) u := by
    intro u
    have hb := terminal_degree_bound x hk hr hw u
    have hp := actual_count_positive x u
    rw [hw] at hp
    rw [actual_repeated_iff_count,hw]
    let z := degreeO (pal x) u-(m:ℤ)
    change -(k:ℤ) ≤ z ∧ z ≤ k at hb
    change 0 < (degreeTotal (VWord k++up r)).count z at hp
    change 2 ≤ (degreeTotal (VWord k++up r)).count z
    by_cases h : z ≤ (k:ℤ)-2
    · exact terminal_count_middle k r hk z hb.1 h
    · have h' : z=(k:ℤ)-1 ∨ z=k := by omega
      rcases h' with h'|h'
      · rw [h',terminal_count_kminus k r hk hr]
        rw [h',terminal_count_kminus k r hk hr] at hp
        rcases hend with he|he
        · simp [he] at hp
        · simp [he,show ¬2*k ≤ 1 by omega,show 2*k-1 ≤ 2*k by omega]
      · rw [h',terminal_count_k k r hk hr]
        rw [h',terminal_count_k k r hk hr] at hp
        rcases hend with he|he
        · simp [he] at hp
        · simp [he,show k≠0 by omega]
  funext u
  simp [GaugeStep,hAll,QUniqueSignsO,toggle]

theorem annotate_up_get (h : ℤ) (r q : ℕ) (hq : q < r) :
    (annotate h (up r))[q]?=some (h+q,1) := by
  induction q generalizing r h with
  | zero =>
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : r≠0)
    rw [up,List.replicate_succ,annotate]
    simp
  | succ q ih =>
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : r≠0)
    change (annotate (h+1) (up j))[q]?=some (h+(q+1:ℕ),1)
    rw [ih _ _ (by omega)]
    congr 2
    push_cast
    ring

theorem annotate_down_get (h : ℤ) (r q : ℕ) (hq : q < r) :
    (annotate h (down r))[q]?=some (h-q,-1) := by
  induction q generalizing r h with
  | zero =>
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : r≠0)
    rw [down,List.replicate_succ,annotate]
    simp
  | succ q ih =>
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : r≠0)
    change (annotate (h+(-1)) (down j))[q]?=some (h-(q+1:ℕ),-1)
    rw [ih _ _ (by omega)]
    congr 2
    push_cast
    ring

theorem annotate_length_local (h : ℤ) (w : Word) : (annotate h w).length=w.length := by
  induction w generalizing h with
  | nil => rfl
  | cons a w ih => simp [annotate,ih]

theorem word_block_up_at {m : ℕ} (x : Fin m → Bool) (P S : Word) (r q : ℕ) (hq : q < r)
    (hw : word x=P++up r++S) (i : Fin m) (hi : i.val=P.length+q) :
    x i=true ∧ height x i=P.sum+q := by
  have hget : (annotate 0 (word x))[i.val]?=some (height x i,sign (x i)) := by
    rw [annotation_word,List.getElem?_ofFn]
    simp [i.isLt]
  rw [hw,List.append_assoc,annotate_append,zero_add,hi,List.getElem?_append_right (by rw [annotate_length_local]; omega),
      show P.length+q-(annotate 0 P).length=q by rw [annotate_length_local]; omega,
      annotate_append,List.getElem?_append_left (by rw [annotate_length_local]; simpa [up] using hq),annotate_up_get P.sum r q hq] at hget
  have hh := Option.some.inj hget
  have hx := congrArg Prod.snd hh
  have hH := congrArg Prod.fst hh
  cases h : x i <;> simp [h,sign] at hx ⊢
  exact hH.symm

theorem word_block_down_at {m : ℕ} (x : Fin m → Bool) (P S : Word) (r q : ℕ) (hq : q < r)
    (hw : word x=P++down r++S) (i : Fin m) (hi : i.val=P.length+q) :
    x i=false ∧ height x i=P.sum-q := by
  have hget : (annotate 0 (word x))[i.val]?=some (height x i,sign (x i)) := by
    rw [annotation_word,List.getElem?_ofFn]
    simp [i.isLt]
  rw [hw,List.append_assoc,annotate_append,zero_add,hi,List.getElem?_append_right (by rw [annotate_length_local]; omega),
      show P.length+q-(annotate 0 P).length=q by rw [annotate_length_local]; omega,
      annotate_append,List.getElem?_append_left (by rw [annotate_length_local]; simpa [down] using hq),annotate_down_get P.sum r q hq] at hget
  have hh := Option.some.inj hget
  have hx := congrArg Prod.snd hh
  have hH := congrArg Prod.fst hh
  cases h : x i <;> simp [h,sign] at hx ⊢
  exact hH.symm

theorem VWord_length (k : ℕ) : (VWord k).length=k*k := by
  simp [VWord,negWord,W_length]

theorem word_length_local {m : ℕ} (x : Fin m → Bool) : (word x).length=m := by simp [word]

theorem terminal_m_eq {m k r : ℕ} (x : Fin m → Bool) (hw : word x=VWord k++up r) :
    m=k*k+r := by
  have hh := congrArg List.length hw
  simpa [word_length_local,VWord_length,up] using hh

theorem terminal_tail_at {m k r : ℕ} (x : Fin m → Bool) (hw : word x=VWord k++up r)
    (i : Fin m) (hi : k*k ≤ i.val) :
    x i=true ∧ height x i=-(k:ℤ)+(i.val-k*k:ℕ) := by
  let q := i.val-k*k
  have hm := terminal_m_eq x hw
  have hi' := i.isLt
  have hq : q < r := by dsimp [q]; omega
  have ha := word_block_up_at x (VWord k) [] r q hq (by simpa using hw) i
    (by rw [VWord_length]; dsimp [q]; omega)
  simpa [VWord_sum,q] using ha

theorem terminal_tail_degree {m k r : ℕ} (x : Fin m → Bool) (hw : word x=VWord k++up r)
    (i : Fin m) (hi : k*k ≤ i.val) (b : Bool) :
    degreeO (pal x) (some (i,b))-(m:ℤ)=sign b*(-(k:ℤ)+(i.val-k*k:ℕ)) := by
  have ht := terminal_tail_at x hw i hi
  rw [degreeO_pair_formula,ht.1,ht.2]
  simp [sign]

theorem terminal_unique_a_count {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k)
    (hr : 0 < r ∧ r < 2*k) (hw : word x=VWord k++up r)
    (a : Fin m) (ha : a.val=k*k) :
    ¬ RepeatedO (pal x) (some (a,false)) := by
  rw [actual_repeated_iff_count,hw,terminal_tail_degree x hw a (by omega) false]
  rw [ha,Nat.sub_self]
  norm_num [sign,terminal_count_k k r hk (by omega)]
  simp [show r≠0 by omega,show r≠2*k by omega]

theorem terminal_unique_b_count {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k)
    (hr : 2 ≤ r ∧ r ≤ 2*k-2) (hw : word x=VWord k++up r)
    (b : Fin m) (hb : b.val=k*k+1) :
    ¬ RepeatedO (pal x) (some (b,false)) := by
  rw [actual_repeated_iff_count,hw,terminal_tail_degree x hw b (by omega) false]
  rw [hb,show k*k+1-k*k=1 by omega]
  have h : sign false*(-(k:ℤ)+(↑(1:ℕ):ℤ))=(k:ℤ)-1 := by simp [sign]; ring
  rw [h,terminal_count_kminus k r hk (by omega)]
  simp [show ¬r ≤ 1 by omega,show ¬2*k-1 ≤ r by omega]

theorem terminal_unique_one {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k)
    (hr : r=1 ∨ r=2*k-1) (hw : word x=VWord k++up r)
    (a : Fin m) (ha : a.val=k*k) (u : OV m) :
    ¬ RepeatedO (pal x) u ↔ u=some (a,false) := by
  have hhr : 0 < r ∧ r < 2*k := by rcases hr with h|h <;> omega
  constructor
  · intro hnot
    have hb := terminal_degree_bound x hk (by omega) hw u
    have hp := actual_count_positive x u
    rw [hw] at hp
    have hn := hnot
    rw [actual_repeated_iff_count,hw] at hn
    let z := degreeO (pal x) u-(m:ℤ)
    change 0 < (degreeTotal (VWord k++up r)).count z at hp
    change ¬ 2 ≤ (degreeTotal (VWord k++up r)).count z at hn
    change -(k:ℤ) ≤ z ∧ z ≤ k at hb
    have hz : z=(k:ℤ) := by
      by_contra hne
      by_cases hl : z ≤ (k:ℤ)-2
      · exact hn (terminal_count_middle k r hk z hb.1 hl)
      · have hh : z=(k:ℤ)-1 := by omega
        rw [hh,terminal_count_kminus k r hk (by omega)] at hp hn
        rcases hr with he|he
        · simp [he] at hp
        · simp [he,show ¬2*k-1 ≤ 1 by omega] at hn
    by_contra hne
    apply hnot
    refine ⟨some (a,false),Ne.symm hne,?_⟩
    have hdeg := terminal_tail_degree x hw a (by omega) false
    rw [ha,Nat.sub_self] at hdeg
    simp [sign] at hdeg
    dsimp [z] at hz
    omega
  · intro h
    subst u
    exact terminal_unique_a_count x hk hhr hw a ha

theorem terminal_unique_two {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k)
    (hr : 2 ≤ r ∧ r ≤ 2*k-2) (hw : word x=VWord k++up r)
    (a b : Fin m) (ha : a.val=k*k) (hb : b.val=k*k+1) (u : OV m) :
    ¬ RepeatedO (pal x) u ↔ u=some (a,false) ∨ u=some (b,false) := by
  constructor
  · intro hnot
    have hbd := terminal_degree_bound x hk (by omega) hw u
    have hn := hnot
    rw [actual_repeated_iff_count,hw] at hn
    let z := degreeO (pal x) u-(m:ℤ)
    change ¬ 2 ≤ (degreeTotal (VWord k++up r)).count z at hn
    change -(k:ℤ) ≤ z ∧ z ≤ k at hbd
    have hz : z=(k:ℤ) ∨ z=(k:ℤ)-1 := by
      by_contra hne
      push Not at hne
      have hl : z ≤ (k:ℤ)-2 := by omega
      exact hn (terminal_count_middle k r hk z hbd.1 hl)
    rcases hz with hz|hz
    · left
      by_contra hne
      apply hnot
      refine ⟨some (a,false),Ne.symm hne,?_⟩
      have hdeg := terminal_tail_degree x hw a (by omega) false
      rw [ha,Nat.sub_self] at hdeg
      simp [sign] at hdeg
      dsimp [z] at hz
      omega
    · right
      by_contra hne
      apply hnot
      refine ⟨some (b,false),Ne.symm hne,?_⟩
      have hdeg := terminal_tail_degree x hw b (by omega) false
      rw [hb,show k*k+1-k*k=1 by omega] at hdeg
      simp [sign] at hdeg
      dsimp [z] at hz
      omega
  · rintro (h|h)
    · subst u
      exact terminal_unique_a_count x hk (by omega) hw a ha
    · subst u
      exact terminal_unique_b_count x hk hr hw b hb

theorem terminal_step_one {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k)
    (hr : r=1 ∨ r=2*k-1) (hw : word x=VWord k++up r)
    (a : Fin m) (ha : a.val=k*k) :
    GaugeStep (pal x)=fun u => toggle (pal x u) (oneFlip (some (a,false)) u) := by
  classical
  have hr' : r ≤ 2*k := by rcases hr with h|h <;> omega
  rw [GaugeStep,if_pos (terminal_none_repeated x hk hr' hw)]
  funext u
  unfold QUniqueSignsO oneFlip
  congr 1
  apply Bool.eq_iff_iff.mpr
  simpa using terminal_unique_one x hk hr hw a ha u

theorem terminal_step_two {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k)
    (hr : 2 ≤ r ∧ r ≤ 2*k-2) (hw : word x=VWord k++up r)
    (a b : Fin m) (ha : a.val=k*k) (hb : b.val=k*k+1) :
    GaugeStep (pal x)=fun u => toggle (pal x u) (twoFlip (some (a,false)) (some (b,false)) u) := by
  classical
  rw [GaugeStep,if_pos (terminal_none_repeated x hk (by omega) hw)]
  funext u
  unfold QUniqueSignsO twoFlip
  congr 1
  apply Bool.eq_iff_iff.mpr
  simpa using terminal_unique_two x hk hr hw a b ha hb u

#print axioms terminal_count_k
#print axioms terminal_count_kminus
#print axioms terminal_count_middle
#print axioms terminal_count_bound
#print axioms actual_count_positive
#print axioms terminal_degree_bound
#print axioms terminal_none_repeated
#print axioms terminal_edge_fixed
#print axioms annotate_up_get
#print axioms annotate_down_get
#print axioms annotate_length_local
#print axioms word_block_up_at
#print axioms word_block_down_at
#print axioms VWord_length
#print axioms word_length_local
#print axioms terminal_m_eq
#print axioms terminal_tail_at
#print axioms terminal_tail_degree
#print axioms terminal_unique_a_count
#print axioms terminal_unique_b_count
#print axioms terminal_unique_one
#print axioms terminal_unique_two
#print axioms terminal_step_one
#print axioms terminal_step_two

end OddSwitchGraph
