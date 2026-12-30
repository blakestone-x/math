import OddTerminal
namespace OddSwitchGraph
open EvenSwitchGraph SwitchingWalk

def flipA {m : ℕ} (x : Fin m → Bool) (a : Fin m) : OV m → Bool :=
  fun u => toggle (pal x u) (oneFlip (some (a,false)) u)

def flipAB {m : ℕ} (x : Fin m → Bool) (a b : Fin m) : OV m → Bool :=
  fun u => toggle (pal x u) (twoFlip (some (a,false)) (some (b,false)) u)

theorem prefix_norm_bound {m k r : ℕ} (x : Fin m → Bool) (hw : word x=VWord k++up r)
    (i : Fin m) (hi : i.val < k*k) (b : Bool) :
    -(k:ℤ) ≤ degreeO (pal x) (some (i,b))-(m:ℤ) ∧ degreeO (pal x) (some (i,b))-(m:ℤ) ≤ (k:ℤ)-2 := by
  have hget : (annotate 0 (word x))[i.val]?=some (height x i,sign (x i)) := by
    rw [annotation_word,List.getElem?_ofFn]
    simp [i.isLt]
  rw [hw,annotate_append,List.getElem?_append_left (by rw [annotate_length_local,VWord_length]; exact hi)] at hget
  rw [pairNorm_actual]
  apply VWord_degree_bound k
  rw [degreeVals_annotate,List.mem_flatMap]
  refine ⟨_,List.mem_of_getElem? hget,?_⟩
  exact pairNorm_mem _ (by cases x i <;> simp [sign]) b

theorem tail_edge_prefix {m : ℕ} (x : Fin m → Bool) (i a : Fin m) (hi : i < a) (ha : x a=true) (b : Bool) :
    adjO (pal x) (some (i,b)) (some (a,false))= !x i := by
  rw [pal_edge]
  simp [hi.ne,adj,orig,hi,ha]

theorem tail_edge_tail {m : ℕ} (x : Fin m → Bool) (i a : Fin m) (hi : x i=true) (ha : x a=true) (b : Bool) :
    adjO (pal x) (some (i,b)) (some (a,false))=if a < i then b else false := by
  rw [pal_edge]
  by_cases h : i=a
  · subst a; simp
  · rcases lt_or_gt_of_ne h with hl|hl
    · simp [h,hl,adj,orig,hi,ha,not_lt_of_ge hl.le]
    · simp [h,hl,adj,orig,hi,ha,not_lt_of_ge hl.le]

theorem prefix_one_shift {m : ℕ} (x : Fin m → Bool) (a i : Fin m) (ha : x a=true)
    (hi : i < a) (b : Bool) :
    degreeO (flipA x a) (some (i,b))=degreeO (pal x) (some (i,b))+sign (x i) := by
  unfold flipA
  rw [degreeO_one_unselected _ _ _ (by simp [hi.ne]),tail_edge_prefix x i a hi ha b]
  cases x i <;> simp [weight,sign]; ring

theorem prefix_two_shift {m : ℕ} (x : Fin m → Bool) (a b i : Fin m) (ha : x a=true)
    (hb : x b=true) (hab : a≠b) (hia : i < a) (hib : i < b) (c : Bool) :
    degreeO (flipAB x a b) (some (i,c))=degreeO (pal x) (some (i,c))+2*sign (x i) := by
  unfold flipAB
  rw [degreeO_two_unselected _ _ _ _ (by simp [hab]) (by simp [hia.ne]) (by simp [hib.ne]),
      tail_edge_prefix x i a hia ha c,tail_edge_prefix x i b hib hb c]
  cases x i <;> simp [weight,sign]; ring

theorem square_prev (k : ℕ) (hk : 0 < k) : (k-1)*(k-1)+(2*k-1)=k*k := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : k≠0)
  rw [Nat.succ_sub_one,show 2*j.succ-1=2*j+1 by omega]
  simp only [Nat.succ_eq_add_one]
  ring

theorem VWord_split_last (k : ℕ) (hk : 0 < k) :
    VWord k=W (k-1)++down (2*k-1) := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : k≠0)
  rw [VWord_succ,Nat.succ_sub_one,show 2*j.succ-1=2*j+1 by omega]

theorem VWord_split_last_two (k : ℕ) (hk : 2 ≤ k) :
    VWord k=VWord (k-2)++up (2*k-3)++down (2*k-1) := by
  rw [VWord_split_last k (by omega)]
  have h : k-1=(k-2)+1 := by omega
  rw [h,W]
  have hlen : 2*(k-2)+1=2*k-3 := by omega
  rw [hlen]
  rfl

theorem terminal_neg_at {m k r : ℕ} (x : Fin m → Bool) (hk : 0 < k) (hw : word x=VWord k++up r)
    (q : ℕ) (hq : q < 2*k-1) (i : Fin m) (hi : i.val=(k-1)*(k-1)+q) :
    x i=false ∧ height x i=(k:ℤ)-1-q := by
  have h' : word x=W (k-1)++down (2*k-1)++up r := by rw [hw,VWord_split_last k hk]
  have hh := word_block_down_at x (W (k-1)) (up r) (2*k-1) q hq h' i (by rwa [W_length])
  rw [W_sum] at hh
  have hc : ((k-1:ℕ):ℤ)=(k:ℤ)-1 := by omega
  simpa only [hc] using hh

theorem terminal_pos_at {m k r : ℕ} (x : Fin m → Bool) (hk : 2 ≤ k) (hw : word x=VWord k++up r)
    (q : ℕ) (hq : q < 2*k-3) (i : Fin m) (hi : i.val=(k-2)*(k-2)+q) :
    x i=true ∧ height x i=2-(k:ℤ)+q := by
  have h' : word x=VWord (k-2)++up (2*k-3)++(down (2*k-1)++up r) := by
    rw [hw,VWord_split_last_two k hk,List.append_assoc]
  have hh := word_block_up_at x (VWord (k-2)) (down (2*k-1)++up r) (2*k-3) q hq h' i (by rwa [VWord_length])
  rw [VWord_sum] at hh
  have hc : -((k-2:ℕ):ℤ)=2-(k:ℤ) := by omega
  simpa only [hc] using hh

theorem repeated_shifted_neg {m k r : ℕ} (x : Fin m → Bool) (y : OV m → Bool) (D : ℤ)
    (hk : 2 ≤ k) (hw : word x=VWord k++up r)
    (hshift : ∀ (i : Fin m), i.val < k*k → ∀ b, degreeO y (some (i,b))=
      degreeO (pal x) (some (i,b))+D*sign (x i)) :
    RepeatInterval y (-(k:ℤ)-D) ((k:ℤ)-2-D) := by
  intro z hz1 hz2
  let h := z+1+D
  have hb : 1-(k:ℤ) ≤ h ∧ h ≤ (k:ℤ)-1 := by dsimp [h]; omega
  let q1 := Int.toNat ((k:ℤ)-1-h)
  let q2 := Int.toNat ((k:ℤ)-1+h)
  have hq1 : (q1:ℤ)=(k:ℤ)-1-h := by dsimp [q1]; rw [Int.toNat_of_nonneg (by omega)]
  have hq2 : (q2:ℤ)=(k:ℤ)-1+h := by dsimp [q2]; rw [Int.toNat_of_nonneg (by omega)]
  have hq1' : q1 < 2*k-1 := by omega
  have hq2' : q2 < 2*k-1 := by omega
  have hm := terminal_m_eq x hw
  have hs := square_prev k (by omega)
  let i : Fin m := ⟨(k-1)*(k-1)+q1,by omega⟩
  let j : Fin m := ⟨(k-1)*(k-1)+q2,by omega⟩
  have hi := terminal_neg_at x (by omega) hw q1 hq1' i rfl
  have hj := terminal_neg_at x (by omega) hw q2 hq2' j rfl
  refine ⟨some (i,false),some (j,true),by simp,?_ ,?_⟩
  · rw [hshift i (by dsimp [i]; omega) false,degreeO_pair_formula,hi.1,hi.2,hq1]
    simp [sign]
    dsimp [h]
    ring
  · rw [hshift j (by dsimp [j]; omega) true,degreeO_pair_formula,hj.1,hj.2,hq2]
    simp [sign]
    dsimp [h]
    ring

theorem repeated_shifted_pos {m k r : ℕ} (x : Fin m → Bool) (y : OV m → Bool) (D : ℤ)
    (hk : 2 ≤ k) (hw : word x=VWord k++up r)
    (hshift : ∀ (i : Fin m), i.val < k*k → ∀ b, degreeO y (some (i,b))=
      degreeO (pal x) (some (i,b))+D*sign (x i)) :
    RepeatInterval y (2-(k:ℤ)+D) ((k:ℤ)-2+D) := by
  intro z hz1 hz2
  let h := z-D
  have hb : 2-(k:ℤ) ≤ h ∧ h ≤ (k:ℤ)-2 := by dsimp [h]; omega
  let q1 := Int.toNat ((k:ℤ)-2-h)
  let q2 := Int.toNat ((k:ℤ)-2+h)
  have hq1 : (q1:ℤ)=(k:ℤ)-2-h := by dsimp [q1]; rw [Int.toNat_of_nonneg (by omega)]
  have hq2 : (q2:ℤ)=(k:ℤ)-2+h := by dsimp [q2]; rw [Int.toNat_of_nonneg (by omega)]
  have hq1' : q1 < 2*k-3 := by omega
  have hq2' : q2 < 2*k-3 := by omega
  have hm := terminal_m_eq x hw
  have hs := square_prev k (by omega)
  have hs' := square_prev (k-1) (by omega)
  rw [show k-1-1=k-2 by omega,show 2*(k-1)-1=2*k-3 by omega] at hs'
  let i : Fin m := ⟨(k-2)*(k-2)+q1,by omega⟩
  let j : Fin m := ⟨(k-2)*(k-2)+q2,by omega⟩
  have hi := terminal_pos_at x hk hw q1 hq1' i rfl
  have hj := terminal_pos_at x hk hw q2 hq2' j rfl
  refine ⟨some (i,false),some (j,true),by simp,?_ ,?_⟩
  · rw [hshift i (by dsimp [i]; omega) false,degreeO_pair_formula,hi.1,hi.2,hq1]
    simp [sign]
    dsimp [h]
    ring
  · rw [hshift j (by dsimp [j]; omega) true,degreeO_pair_formula,hj.1,hj.2,hq2]
    simp [sign]
    dsimp [h]
    ring

theorem flipA_tail_norm {m k r : ℕ} (x : Fin m → Bool) (hw : word x=VWord k++up r)
    (a i : Fin m) (ha : a.val=k*k) (hi : k*k ≤ i.val) (b : Bool) :
    degreeO (flipA x a) (some (i,b))-(m:ℤ)=
      if i=a then (if b then -(k:ℤ)+1 else -(k:ℤ))
      else sign b*(-(k:ℤ)+(i.val-k*k:ℕ)-1) := by
  have hxa := (terminal_tail_at x hw a (by omega)).1
  have hxi := (terminal_tail_at x hw i hi).1
  have hd := terminal_tail_degree x hw i hi b
  by_cases he : i=a
  · subst i
    rw [ha,Nat.sub_self] at hd
    cases b
    · unfold flipA
      rw [degreeO_one_selected]
      simp [sign] at hd
      simp
      omega
    · unfold flipA
      rw [degreeO_one_unselected _ _ _ (by simp),tail_edge_tail x a a hxa hxa true]
      simp [sign] at hd
      simp [weight]
      omega
  · have hlt : a < i := by
      have hv : a.val≠i.val := fun h => he (Fin.ext h.symm)
      change a.val < i.val
      omega
    unfold flipA
    rw [degreeO_one_unselected _ _ _ (by simp [he]),tail_edge_tail x i a hxi hxa b,if_pos hlt,if_neg he]
    cases b <;> simp [sign,weight] at hd ⊢ <;> omega

theorem flipAB_tail_norm {m k r : ℕ} (x : Fin m → Bool) (hw : word x=VWord k++up r)
    (a b i : Fin m) (ha : a.val=k*k) (hb : b.val=k*k+1) (hi : k*k ≤ i.val) (c : Bool) :
    degreeO (flipAB x a b) (some (i,c))-(m:ℤ)=
      if i=a then (if c then -(k:ℤ)+2 else -(k:ℤ)-1)
      else if i=b then (if c then -(k:ℤ)+1 else -(k:ℤ))
      else sign c*(-(k:ℤ)+(i.val-k*k:ℕ)-2) := by
  have hxa := (terminal_tail_at x hw a (by omega)).1
  have hxb := (terminal_tail_at x hw b (by omega)).1
  have hxi := (terminal_tail_at x hw i hi).1
  have hab : a≠b := fun h => by have hh := congrArg Fin.val h; omega
  have hlt : a < b := by change a.val < b.val; omega
  have hnl : ¬b < a := not_lt_of_ge hlt.le
  have hd := terminal_tail_degree x hw i hi c
  by_cases he : i=a
  · subst i
    rw [ha,Nat.sub_self] at hd
    cases c
    · unfold flipAB
      rw [degreeO_two_selected _ _ _ (by simp [hab]),tail_edge_tail x a b hxa hxb false]
      simp [sign] at hd
      simp [weight]
      omega
    · unfold flipAB
      rw [degreeO_two_unselected _ _ _ _ (by simp [hab]) (by simp) (by simp),
        tail_edge_tail x a a hxa hxa true,tail_edge_tail x a b hxa hxb true]
      simp [sign] at hd
      simp [weight,hnl]
      omega
  · by_cases he' : i=b
    · subst i
      rw [hb,show k*k+1-k*k=1 by omega] at hd
      cases c
      · have hcomm : flipAB x a b=flipAB x b a := by
          funext u
          simp [flipAB,twoFlip,or_comm]
        rw [hcomm]
        unfold flipAB
        rw [degreeO_two_selected _ _ _ (by simp [Ne.symm hab]),tail_edge_tail x b a hxb hxa false]
        simp [sign] at hd
        simp [weight,Ne.symm hab]
        omega
      · unfold flipAB
        rw [degreeO_two_unselected _ _ _ _ (by simp [hab]) (by simp) (by simp),
          tail_edge_tail x b a hxb hxa true,tail_edge_tail x b b hxb hxb true]
        simp [sign] at hd
        simp [weight,Ne.symm hab,hlt]
        omega
    · have hia : a < i := by
        have hv : a.val≠i.val := fun h => he (Fin.ext h.symm)
        change a.val < i.val; omega
      have hib : b < i := by
        have hv : b.val≠i.val := fun h => he' (Fin.ext h.symm)
        change b.val < i.val; omega
      unfold flipAB
      rw [degreeO_two_unselected _ _ _ _ (by simp [hab]) (by simp [he]) (by simp [he']),
        tail_edge_tail x i a hxi hxa c,tail_edge_tail x i b hxi hxb c,if_pos hia,if_pos hib,if_neg he,if_neg he']
      cases c <;> simp [sign,weight] at hd ⊢ <;> omega

theorem terminal_none_norm {m k r : ℕ} (x : Fin m → Bool) (hw : word x=VWord k++up r) :
    degreeO (pal x) none-(m:ℤ)=(r:ℤ)-k := by
  have hh : (word x).sum=∑ i : Fin m, sign (x i) := by simp [word,List.sum_ofFn]
  rw [hw,List.sum_append,VWord_sum,up_sum] at hh
  rw [degreeO_universal,← hh]
  ring

theorem flipA_none_norm {m k r : ℕ} (x : Fin m → Bool) (hw : word x=VWord k++up r)
    (a : Fin m) (ha : a.val=k*k) :
    degreeO (flipA x a) none-(m:ℤ)=(r:ℤ)-k-1 := by
  have hxa := (terminal_tail_at x hw a (by omega)).1
  have hh := terminal_none_norm x hw
  unfold flipA
  rw [degreeO_one_unselected _ _ _ (by simp),(pal_universal x (a,false)).2,hxa]
  simp [weight]
  omega

theorem flipAB_none_norm {m k r : ℕ} (x : Fin m → Bool) (hw : word x=VWord k++up r)
    (a b : Fin m) (ha : a.val=k*k) (hb : b.val=k*k+1) :
    degreeO (flipAB x a b) none-(m:ℤ)=(r:ℤ)-k-2 := by
  have hxa := (terminal_tail_at x hw a (by omega)).1
  have hxb := (terminal_tail_at x hw b (by omega)).1
  have hab : a≠b := fun h => by have hh := congrArg Fin.val h; omega
  have hh := terminal_none_norm x hw
  unfold flipAB
  rw [degreeO_two_unselected _ _ _ _ (by simp [hab]) (by simp) (by simp),
    (pal_universal x (a,false)).2,(pal_universal x (b,false)).2,hxa,hxb]
  simp [weight]
  omega

theorem flipA_repeat_interval {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k)
    (hw : word x=VWord k++up r) (a : Fin m) (ha : a.val=k*k) :
    RepeatInterval (flipA x a) (-(k:ℤ)-1) ((k:ℤ)-1) := by
  have hxa := (terminal_tail_at x hw a (by omega)).1
  have hs : ∀ (i : Fin m), i.val < k*k → ∀ b, degreeO (flipA x a) (some (i,b))=
      degreeO (pal x) (some (i,b))+1*sign (x i) := by
    intro i hi b
    rw [prefix_one_shift x a i hxa (by change i.val < a.val; omega) b,one_mul]
  have hn := repeated_shifted_neg x (flipA x a) 1 (by omega) hw hs
  have hp := repeated_shifted_pos x (flipA x a) 1 (by omega) hw hs
  have hj : 2-(k:ℤ)+1 ≤ (k:ℤ)-2-1+1 := by omega
  have h := repeat_interval_union _ hn hp hj
  convert h using 1; ring

theorem flipAB_repeat_interval {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k)
    (hw : word x=VWord k++up r) (a b : Fin m) (ha : a.val=k*k) (hb : b.val=k*k+1) :
    RepeatInterval (flipAB x a b) (-(k:ℤ)-2) (k:ℤ) := by
  have hxa := (terminal_tail_at x hw a (by omega)).1
  have hxb := (terminal_tail_at x hw b (by omega)).1
  have hab : a≠b := fun h => by have hh := congrArg Fin.val h; omega
  have hs : ∀ (i : Fin m), i.val < k*k → ∀ c, degreeO (flipAB x a b) (some (i,c))=
      degreeO (pal x) (some (i,c))+2*sign (x i) := by
    intro i hi c
    exact prefix_two_shift x a b i hxa hxb hab (by change i.val < a.val; omega) (by change i.val < b.val; omega) c
  have hn := repeated_shifted_neg x (flipAB x a b) 2 (by omega) hw hs
  have hp := repeated_shifted_pos x (flipAB x a b) 2 (by omega) hw hs
  have hj : 2-(k:ℤ)+2 ≤ (k:ℤ)-2-2+1 := by omega
  have h := repeat_interval_union _ hn hp hj
  simpa only [show (k:ℤ)-2+2=k by ring] using h

theorem flipAB_bound {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k)
    (hr : 2 ≤ r ∧ r ≤ 2*k-1) (hw : word x=VWord k++up r)
    (a b : Fin m) (ha : a.val=k*k) (hb : b.val=k*k+1) (u : OV m) :
    -(k:ℤ)-2 ≤ degreeO (flipAB x a b) u-(m:ℤ) ∧ degreeO (flipAB x a b) u-(m:ℤ) ≤ k := by
  have hxa := (terminal_tail_at x hw a (by omega)).1
  have hxb := (terminal_tail_at x hw b (by omega)).1
  have hab : a≠b := fun h => by have hh := congrArg Fin.val h; omega
  have hm := terminal_m_eq x hw
  cases u with
  | none =>
    rw [flipAB_none_norm x hw a b ha hb]
    omega
  | some u =>
    rcases u with ⟨i,c⟩
    by_cases h : i.val < k*k
    · have hbd := prefix_norm_bound x hw i h c
      rw [prefix_two_shift x a b i hxa hxb hab (by change i.val < a.val; omega) (by change i.val < b.val; omega) c]
      cases hx : x i <;> simp [sign] <;> omega
    · have hi : k*k ≤ i.val := by omega
      have hit := i.isLt
      rw [flipAB_tail_norm x hw a b i ha hb hi c]
      by_cases h1 : i=a
      · rw [if_pos h1]
        cases c <;> simp
        all_goals omega
      · rw [if_neg h1]
        by_cases h2 : i=b
        · rw [if_pos h2]
          cases c <;> simp
          all_goals omega
        · rw [if_neg h2]
          have ha' : i.val≠a.val := fun h => h1 (Fin.ext h)
          have hb' : i.val≠b.val := fun h => h2 (Fin.ext h)
          cases c <;> simp [sign] <;> omega

theorem flipA_bound {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k)
    (hr : 1 ≤ r ∧ r ≤ 2*k-1) (hw : word x=VWord k++up r)
    (a : Fin m) (ha : a.val=k*k) (u : OV m) :
    let z := degreeO (flipA x a) u-(m:ℤ);
    -(k:ℤ)-1 ≤ z ∧ z ≤ k ∧
      (z=k → ∃ j : Fin m, j.val=k*k+1 ∧ u=some (j,false)) := by
  dsimp
  have hxa := (terminal_tail_at x hw a (by omega)).1
  have hm := terminal_m_eq x hw
  cases u with
  | none =>
    rw [flipA_none_norm x hw a ha]
    refine ⟨by omega,by omega,?_⟩
    intro h
    omega
  | some u =>
    rcases u with ⟨i,c⟩
    by_cases h : i.val < k*k
    · have hbd := prefix_norm_bound x hw i h c
      rw [prefix_one_shift x a i hxa (by change i.val < a.val; omega) c]
      cases hx : x i <;> simp [sign] <;> omega
    · have hi : k*k ≤ i.val := by omega
      have hit := i.isLt
      rw [flipA_tail_norm x hw a i ha hi c]
      by_cases h1 : i=a
      · rw [if_pos h1]
        cases c <;> simp <;> omega
      · rw [if_neg h1]
        have ha' : i.val≠a.val := fun h => h1 (Fin.ext h)
        cases c
        · simp only [sign,Bool.false_eq_true,if_false,neg_one_mul]
          refine ⟨by omega,by omega,?_⟩
          intro hh
          exact ⟨i,by omega,rfl⟩
        · simp only [sign,if_true,one_mul]
          refine ⟨by omega,by omega,?_⟩
          intro hh
          omega

theorem interval_repeated_at {m : ℕ} (x : OV m → Bool) {a b : ℤ}
    (hrep : RepeatInterval x a b) (u : OV m)
    (hbound : a ≤ degreeO x u-(m:ℤ) ∧ degreeO x u-(m:ℤ) ≤ b) : RepeatedO x u := by
  obtain ⟨v,w,hvw,hv,hw⟩ := hrep _ hbound.1 hbound.2
  by_cases h : v=u
  · subst v
    exact ⟨w,Ne.symm hvw,by omega⟩
  · exact ⟨v,h,by omega⟩

theorem gauge_all_repeated_fixed {m : ℕ} (x : OV m → Bool) (h : ∀ u, RepeatedO x u) :
    GaugeStep x=x := by
  classical
  funext u
  simp [GaugeStep,h,QUniqueSignsO,toggle]

theorem flipAB_fixed {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k)
    (hr : 2 ≤ r ∧ r ≤ 2*k-1) (hw : word x=VWord k++up r)
    (a b : Fin m) (ha : a.val=k*k) (hb : b.val=k*k+1) :
    GaugeStep (flipAB x a b)=flipAB x a b :=
  gauge_all_repeated_fixed _ (interval_all_repeated _ (flipAB_repeat_interval x hk hw a b ha hb)
    (flipAB_bound x hk hr hw a b ha hb))

theorem flipA_fixed_r1 {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k) (hr : r=1)
    (hw : word x=VWord k++up r) (a : Fin m) (ha : a.val=k*k) :
    GaugeStep (flipA x a)=flipA x a := by
  apply gauge_all_repeated_fixed
  intro u
  apply interval_repeated_at _ (flipA_repeat_interval x hk hw a ha) u
  have h := flipA_bound x hk (by omega) hw a ha u
  refine ⟨h.1,?_⟩
  by_contra hn
  obtain ⟨j,hj,hu⟩ := h.2.2 (by omega)
  have hm := terminal_m_eq x hw
  have hj' := j.isLt
  omega

theorem flipA_exceptional_unique {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k) (hr : r=2*k-1)
    (hw : word x=VWord k++up r) (a b : Fin m) (ha : a.val=k*k) (hb : b.val=k*k+1) (u : OV m) :
    ¬ RepeatedO (flipA x a) u ↔ u=some (b,false) := by
  have hab : b≠a := fun h => by have hh := congrArg Fin.val h; omega
  have hb0 := flipA_tail_norm x hw a b ha (by omega) false
  rw [if_neg hab,hb,show k*k+1-k*k=1 by omega] at hb0
  have hbdeg : degreeO (flipA x a) (some (b,false))-(m:ℤ)=k := by simp [sign] at hb0; omega
  constructor
  · intro hn
    have h := flipA_bound x hk (by omega) hw a ha u
    have hz : degreeO (flipA x a) u-(m:ℤ)=(k:ℤ) := by
      by_contra hne
      exact hn (interval_repeated_at _ (flipA_repeat_interval x hk hw a ha) u ⟨h.1,by omega⟩)
    obtain ⟨j,hj,hu⟩ := h.2.2 hz
    rw [hu,show j=b by apply Fin.ext; omega]
  · intro hu
    subst u
    rintro ⟨v,hv,he⟩
    have h := flipA_bound x hk (by omega) hw a ha v
    obtain ⟨j,hj,hv'⟩ := h.2.2 (by omega)
    exact hv (hv'.trans (by rw [show j=b by apply Fin.ext; omega]))

theorem flipA_exceptional_step {m k r : ℕ} (x : Fin m → Bool) (hk : 4 ≤ k) (hr : r=2*k-1)
    (hw : word x=VWord k++up r) (a b : Fin m) (ha : a.val=k*k) (hb : b.val=k*k+1) :
    GaugeStep (flipA x a)=flipAB x a b := by
  classical
  have hn : RepeatedO (flipA x a) none := by
    by_contra h
    have he := (flipA_exceptional_unique x hk hr hw a b ha hb none).1 h
    cases he
  rw [GaugeStep,if_pos hn]
  funext u
  have hf : (!(decide (RepeatedO (flipA x a) u)))=oneFlip (some (b,false)) u := by
    apply Bool.eq_iff_iff.mpr
    simpa only [Bool.not_eq_true',decide_eq_false_iff_not,oneFlip,decide_eq_true_eq] using flipA_exceptional_unique x hk hr hw a b ha hb u
  change toggle (flipA x a u) (!(decide (RepeatedO (flipA x a) u)))=flipAB x a b u
  rw [hf]
  unfold flipA flipAB
  have hab : a≠b := fun h => by have hh := congrArg Fin.val h; omega
  by_cases ha' : u=some (a,false) <;> by_cases hb' : u=some (b,false)
  · exact (hab (congrArg Prod.fst (Option.some.inj (ha'.symm.trans hb')))).elim
  · simp [oneFlip,twoFlip,ha',toggle,hab]
  · simp [oneFlip,twoFlip,hb',toggle,Ne.symm hab]
  · simp [oneFlip,twoFlip,ha',hb',toggle]

#print axioms prefix_norm_bound
#print axioms tail_edge_prefix
#print axioms tail_edge_tail
#print axioms prefix_one_shift
#print axioms prefix_two_shift
#print axioms square_prev
#print axioms VWord_split_last
#print axioms VWord_split_last_two
#print axioms terminal_neg_at
#print axioms terminal_pos_at
#print axioms repeated_shifted_neg
#print axioms repeated_shifted_pos
#print axioms flipA_tail_norm
#print axioms flipAB_tail_norm
#print axioms terminal_none_norm
#print axioms flipA_none_norm
#print axioms flipAB_none_norm
#print axioms flipA_repeat_interval
#print axioms flipAB_repeat_interval
#print axioms flipAB_bound
#print axioms flipA_bound
#print axioms interval_repeated_at
#print axioms gauge_all_repeated_fixed
#print axioms flipAB_fixed
#print axioms flipA_fixed_r1
#print axioms flipA_exceptional_unique
#print axioms flipA_exceptional_step

end OddSwitchGraph
