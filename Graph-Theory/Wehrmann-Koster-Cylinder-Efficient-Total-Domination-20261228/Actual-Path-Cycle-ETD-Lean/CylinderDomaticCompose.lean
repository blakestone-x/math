import CylinderDomatic

noncomputable section
namespace CylinderDomatic
open CylinderETD
section Compose
variable {m r n p : ℕ} [NeZero n] [NeZero p]

def inTop (v : Site m n) : Site (m+r) n := (⟨v.1.val,by omega⟩,v.2)
def inBottom (v : Site r n) : Site (m+r) n := (⟨m+v.1.val,by omega⟩,v.2)

def stackColor (a : Site m n → Color) (b : Site r n → Color) (v : Site (m+r) n) : Color :=
  if h : v.1.val<m then a (⟨v.1.val,h⟩,v.2) else b (⟨v.1.val-m,by omega⟩,v.2)

omit [NeZero n] in
theorem stackColor_top (a : Site m n → Color) (b : Site r n → Color) (v : Site m n) :
    stackColor a b (inTop (r:=r) v)=a v := by
  unfold stackColor inTop
  rw [dif_pos v.1.isLt]

omit [NeZero n] in
theorem stackColor_bottom (a : Site m n → Color) (b : Site r n → Color) (v : Site r n) :
    stackColor a b (inBottom (m:=m) v)=b v := by
  unfold stackColor inBottom
  rw [dif_neg (by dsimp; omega)]
  congr 1
  apply Prod.ext
  · apply Fin.ext; simp
  · rfl

omit [NeZero n] in
theorem inTop_neighbors (v w : Site m n) (h : w∈neighbors v) :
    inTop (r:=r) w∈neighbors (inTop (r:=r) v) := by
  rw [neighbors_member] at h ⊢
  rcases h with h|h
  · exact Or.inl ⟨by apply Fin.ext; change w.1.val=v.1.val; exact congrArg Fin.val h.1,h.2⟩
  · exact Or.inr h

omit [NeZero n] in
theorem inBottom_neighbors (v w : Site r n) (h : w∈neighbors v) :
    inBottom (m:=m) w∈neighbors (inBottom (m:=m) v) := by
  rw [neighbors_member] at h ⊢
  rcases h with h|h
  · refine Or.inl ⟨?_,h.2⟩
    apply Fin.ext
    simp [inBottom,h.1]
  · refine Or.inr ⟨?_,h.2⟩
    rcases h.1 with h|h
    · left; dsimp [inBottom]; omega
    · right; dsimp [inBottom]; omega

theorem coupon_stack (hn : 3≤n) (a : Site m n → Color) (b : Site r n → Color)
    (ha : Coupon m n a) (hb : Coupon r n b) :
    Coupon (m+r) n (stackColor a b) := by
  apply check_to_coupon hn
  intro v x
  by_cases h : v.1.val<m
  · let v' : Site m n := (⟨v.1.val,h⟩,v.2)
    have hv : inTop (r:=r) v'=v := by rfl
    obtain ⟨w,hw,he⟩ := ha v' x
    refine ⟨inTop (r:=r) w,?_,?_⟩
    · rw [← hv]
      exact inTop_neighbors v' w ((actualCylinder_adj hn v' w).mp hw)
    · rw [stackColor_top,he]
  · let v' : Site r n := (⟨v.1.val-m,by omega⟩,v.2)
    have hv : inBottom (m:=m) v'=v := by
      apply Prod.ext
      · apply Fin.ext; dsimp [inBottom,v']; omega
      · rfl
    obtain ⟨w,hw,he⟩ := hb v' x
    refine ⟨inBottom (m:=m) w,?_,?_⟩
    · rw [← hv]
      exact inBottom_neighbors v' w ((actualCylinder_adj hn v' w).mp hw)
    · rw [stackColor_bottom,he]

def Column (f : Site m n → Color) (j : ZMod n) : Fin m → Color :=
  fun i => f (i,j)

def ColumnValid (left mid right : Fin m → Color) : Prop :=
  ∀ i x, left i=x ∨ right i=x ∨
    ∃ j : Fin m, (j.val+1=i.val ∨ i.val+1=j.val) ∧ mid j=x

theorem coupon_iff_columns (hn : 3≤n) (f : Site m n → Color) :
    Coupon m n f ↔ ∀ j, ColumnValid (Column f (j-1)) (Column f j) (Column f (j+1)) := by
  constructor
  · intro h j i x
    obtain ⟨q,hq,hx⟩ := h (i,j) x
    rw [actualCylinder_adj hn,neighbors_member] at hq
    rcases hq with hq|hq
    · rcases hq.2 with h|h
      · left
        have he : q=(i,j-1) := Prod.ext hq.1 h
        simpa [Column,he] using hx
      · right; left
        have he : q=(i,j+1) := Prod.ext hq.1 h
        simpa [Column,he] using hx
    · right; right
      refine ⟨q.1,hq.1,?_⟩
      change f (q.1,j)=x
      have he : q.2=j := hq.2
      rw [←he]
      exact hx
  · intro h v x
    have he := h v.2 v.1 x
    rcases he with he|he|⟨i,hi,hx⟩
    · refine ⟨(v.1,v.2-1),?_,he⟩
      rw [actualCylinder_adj hn,neighbors_member]
      exact Or.inl ⟨rfl,Or.inl rfl⟩
    · refine ⟨(v.1,v.2+1),?_,he⟩
      rw [actualCylinder_adj hn,neighbors_member]
      exact Or.inl ⟨rfl,Or.inr rfl⟩
    · refine ⟨(i,v.2),?_,hx⟩
      rw [actualCylinder_adj hn,neighbors_member]
      exact Or.inr ⟨hi,rfl⟩

theorem val_succ (hn : 2≤n) (j : ZMod n) :
    (j+1).val = if j.val+1=n then 0 else j.val+1 := by
  rw [ZMod.val_add,ZMod.val_one'' (by omega : n≠1)]
  by_cases h : j.val+1=n
  · rw [if_pos h,h,Nat.mod_self]
  · rw [if_neg h,Nat.mod_eq_of_lt]
    have h' := ZMod.val_lt j
    omega

theorem val_pred (hn : 2≤n) (j : ZMod n) :
    (j-1).val = if j.val=0 then n-1 else j.val-1 := by
  by_cases h : j.val=0
  · rw [if_pos h]
    have hj : j=0 := by
      rw [← ZMod.natCast_zmod_val j,h,Nat.cast_zero]
    haveI : NeZero (1:ZMod n) := ⟨by
      intro h
      have hd := (ZMod.natCast_eq_zero_iff 1 n).mp (by simpa using h)
      have he := Nat.le_of_dvd (by decide : 0<1) hd
      omega⟩
    rw [hj,zero_sub,ZMod.val_neg_of_ne_zero,ZMod.val_one'' (by omega : n≠1)]
  · rw [if_neg h,ZMod.val_sub]
    · rw [ZMod.val_one'' (by omega : n≠1)]
    · rw [ZMod.val_one'' (by omega : n≠1)]; omega

def wordJoin (a : Site m n → Color) (b : Site m p → Color) (t : ℕ) : Fin m → Color :=
  if t<n then Column a (t:ZMod n) else Column b ((t-n:ℕ):ZMod p)

def joinColor (a : Site m n → Color) (b : Site m p → Color) : Site m (n+p) → Color :=
  fun v => wordJoin a b v.2.val v.1

omit [NeZero n] [NeZero p] in
theorem join_col (a : Site m n → Color) (b : Site m p → Color) (j : ZMod (n+p)) :
    Column (joinColor a b) j = wordJoin a b j.val := rfl

omit [NeZero n] [NeZero p] in
theorem shared_col_zero (a : Site m n → Color) (b : Site m p → Color)
    (h : SharedFront a b) : Column a 0=Column b 0 := by
  funext i
  exact (h i).1

omit [NeZero n] [NeZero p] in
theorem shared_col_one (a : Site m n → Color) (b : Site m p → Color)
    (h : SharedFront a b) : Column a 1=Column b 1 := by
  funext i
  exact (h i).2

theorem coupon_join (hn : 3≤n) (hp : 3≤p) (a : Site m n → Color) (b : Site m p → Color)
    (ha : Coupon m n a) (hb : Coupon m p b) (hfront : SharedFront a b) :
    Coupon m (n+p) (joinColor a b) := by
  haveI : NeZero (n+p) := ⟨by omega⟩
  apply (coupon_iff_columns (by omega) _).mpr
  intro j
  simp_rw [join_col]
  let t := j.val
  have ht : t<n+p := ZMod.val_lt j
  have hsucc : (j+1).val = if t+1=n+p then 0 else t+1 := val_succ (by omega) j
  have hpred : (j-1).val = if t=0 then n+p-1 else t-1 := val_pred (by omega) j
  rw [hsucc,hpred]
  change ColumnValid (wordJoin a b (if t=0 then n+p-1 else t-1)) (wordJoin a b t)
    (wordJoin a b (if t+1=n+p then 0 else t+1))
  have h0 := shared_col_zero a b hfront
  have h1 := shared_col_one a b hfront
  by_cases ht0 : t=0
  · rw [ht0]
    have hn' : ¬n+p-1<n := by omega
    have hnp : ¬1=n+p := by omega
    simp only [if_true,if_neg hnp,zero_add,wordJoin,if_neg hn',if_pos (by omega : 0<n),if_pos (by omega : 1<n),
      show n+p-1-n=p-1 by omega,Nat.cast_zero,Nat.cast_one,h0,h1]
    have he : ((p-1:ℕ):ZMod p)=0-1 := by
      rw [Nat.cast_sub (by omega),ZMod.natCast_self,Nat.cast_one]
    rw [he]
    simpa only [zero_add] using (coupon_iff_columns hp b).mp hb 0
  · by_cases htn : t=n
    · rw [htn]
      have hn' : ¬n+1=n+p := by omega
      simp only [if_neg (by omega : n≠0),if_neg hn',wordJoin,if_pos (by omega : n-1<n),
        if_neg (by omega : ¬n<n),if_neg (by omega : ¬n+1<n),Nat.sub_self,
        show n+1-n=1 by omega,Nat.cast_zero,Nat.cast_one,← h0,← h1]
      have he : ((n-1:ℕ):ZMod n)=0-1 := by
        rw [Nat.cast_sub (by omega),ZMod.natCast_self,Nat.cast_one]
      rw [he]
      simpa only [zero_add] using (coupon_iff_columns hn a).mp ha 0
    · by_cases htn' : t<n
      · have hnt : ¬t+1=n+p := by omega
        simp only [if_neg ht0,if_neg hnt,wordJoin,if_pos (by omega : t-1<n),if_pos htn']
        have he := (coupon_iff_columns hn a).mp ha (t:ZMod n)
        have hl : (t:ZMod n)-1=((t-1:ℕ):ZMod n) := by rw [Nat.cast_sub (by omega : 1≤t),Nat.cast_one]
        have hr : (t:ZMod n)+1=((t+1:ℕ):ZMod n) := by simp
        rw [hl,hr] at he
        by_cases hlast : t+1=n
        · rw [if_neg (by omega : ¬t+1<n),show t+1-n=0 by omega,Nat.cast_zero,← h0]
          rw [hlast,ZMod.natCast_self] at he
          exact he
        · rw [if_pos (by omega : t+1<n)]
          exact he
      · have hleft : ¬t-1<n := by omega
        simp only [if_neg ht0,wordJoin,if_neg hleft,if_neg htn']
        have he := (coupon_iff_columns hp b).mp hb ((t-n:ℕ):ZMod p)
        have hl : ((t-n:ℕ):ZMod p)-1=((t-n-1:ℕ):ZMod p) := by rw [Nat.cast_sub (by omega : 1≤t-n),Nat.cast_one]
        have hr : ((t-n:ℕ):ZMod p)+1=((t-n+1:ℕ):ZMod p) := by simp
        rw [hl,hr,show t-n-1=t-1-n by omega] at he
        by_cases hlast : t+1=n+p
        · rw [if_pos hlast,if_pos (by omega : 0<n),Nat.cast_zero,h0]
          rw [show t-n+1=p by omega,ZMod.natCast_self] at he
          exact he
        · rw [if_neg hlast,if_neg (by omega : ¬t+1<n),show t+1-n=t-n+1 by omega]
          exact he

omit [NeZero n] [NeZero p] in
theorem join_front (hn : 3≤n) (hp : 3≤p) (a : Site m n → Color) (b : Site m p → Color) :
    SharedFront a (joinColor a b) := by
  intro i
  constructor
  · simp [joinColor,wordJoin,Column,show 0<n by omega]
  · have hv : (1:ZMod (n+p)).val=1 := ZMod.val_one'' (by omega)
    simp [joinColor,wordJoin,Column,hv,show 1<n by omega]

theorem full3_same_third (a a' c c' b : Color)
    (h1 : full3 a a' b) (h2 : full3 c c' b) :
    (a=c ∧ a'=c') ∨ (a=c' ∧ a'=c) := by
  have ha := (full3_iff _ _ _).mp h1
  have hc := (full3_iff _ _ _).mp h2
  by_cases he : a=c
  · left
    exact ⟨he,unique_third a b a' c' ha.2.1 (Ne.symm ha.1) ha.2.2 (by rw [he]; exact Ne.symm hc.1) hc.2.2⟩
  · right
    have hca : c=a' := unique_third a b c a' ha.2.1 (Ne.symm he) hc.2.1 (Ne.symm ha.1) ha.2.2
    refine ⟨?_,hca.symm⟩
    have h' : c'≠a' := by rw [←hca]; exact Ne.symm hc.1 
    exact unique_third a' b a c' ha.2.2 ha.1 ha.2.1 h' hc.2.2

omit [NeZero n] in
theorem boundary_swap {a b c : ZMod n → Color} (ha : Boundary a b) (hc : Boundary c b)
    (j : ZMod n) (he : a j≠c j) :
    a (j+2)=c j ∧ c (j+2)=a j := by
  have h1 := ha (j+1)
  have h2 := hc (j+1)
  rw [show j+1-1=j by ring,show j+1+1=j+2 by ring] at h1 h2
  rcases full3_same_third _ _ _ _ _ h1 h2 with h|h
  · exact False.elim (he h.1)
  · exact ⟨h.2,h.1.symm⟩

omit [NeZero n] in
theorem boundary_equal_if_not_four_dvd {a b c : ZMod n → Color}
    (ha : Boundary a b) (hc : Boundary c b) (hn : ¬4∣n) :
    a=c := by
  funext j
  by_contra! hbad
  have h (t : ℕ) :
      a (j+(2*t:ℕ))=(if t%2=0 then a j else c j) ∧
      c (j+(2*t:ℕ))=(if t%2=0 then c j else a j) := by
    induction t with
    | zero => simp
    | succ t ih =>
      have he : a (j+(2*t:ℕ))≠c (j+(2*t:ℕ)) := by
        rw [ih.1,ih.2]
        split_ifs <;> aesop
      have hp := boundary_swap ha hc (j+(2*t:ℕ)) he
      have hh : j+((2*(t+1):ℕ):ZMod n)=j+(2*t:ℕ)+2 := by push_cast; ring
      rw [hh,hp.1,hp.2,ih.1,ih.2]
      by_cases ht : t%2=0
      · have ht' : (t+1)%2≠0 := by omega
        simp [ht,ht']
      · have ht' : (t+1)%2=0 := by omega
        simp [ht,ht']
  have hperiod (t : ℕ) (ht : t%2=1) (hz : ((2*t:ℕ):ZMod n)=0) : False := by
    have hh := (h t).1
    rw [hz,add_zero,if_neg (by omega)] at hh
    exact hbad hh
  by_cases he : n%2=1
  · apply hperiod n he
    push_cast
    simp
  · have he' : n%2=0 := by omega
    have h2 : (n/2)%2=1 := by
      by_contra! hbad
      apply hn
      omega
    apply hperiod (n/2) h2
    rw [show 2*(n/2)=n by omega,ZMod.natCast_self]

def castColor (a : Color) : ZMod 3 := ZMod.finEquiv 3 a

theorem full3_sum_zero (a b c : Color) (h : full3 a b c) :
    castColor a+castColor b+castColor c=0 := by
  have he := (full3_iff _ _ _).mp h
  revert he
  fin_cases a <;> fin_cases b <;> fin_cases c <;> decide

omit [NeZero n] in
theorem height3_period_three {a b : ZMod n → Color}
    (ha : Boundary a b) (hb : ∀ j, full3 (a j) (b (j-1)) (b (j+1))) (j : ZMod n) :
    a (j+6)=a j := by
  have h (j : ZMod n) :
      castColor (a (j-2))+castColor (a j)+castColor (a (j+2))=0 := by
    have h1 := full3_sum_zero _ _ _ (ha (j-1))
    have h2 := full3_sum_zero _ _ _ (ha (j+1))
    have h3 := full3_sum_zero _ _ _ (hb j)
    rw [show j-1-1=j-2 by ring,show j-1+1=j by ring] at h1
    rw [show j+1-1=j by ring,show j+1+1=j+2 by ring] at h2
    linear_combination h1+h2-h3
  have h1 := h (j+2)
  have h2 := h (j+4)
  rw [show j+2-2=j by ring,show j+2+2=j+4 by ring] at h1
  rw [show j+4-2=j+2 by ring,show j+4+2=j+6 by ring] at h2
  apply (ZMod.finEquiv 3).injective
  change castColor (a (j+6))=castColor (a j)
  linear_combination h2-h1

omit [NeZero n] in
theorem period_three_dvd {a : ZMod n → Color}
    (hperiod : ∀ j, a (j+6)=a j) (hd : ∀ j, a j≠a (j+2)) : 3∣n := by
  have h (t : ℕ) : a ((2*t:ℕ):ZMod n)=a ((2*(t%3):ℕ):ZMod n) := by
    induction t using Nat.strong_induction_on with
    | h t ih =>
      by_cases ht : t<3
      · rw [Nat.mod_eq_of_lt ht]
      · have h3 : 3≤t := by omega
        have he : ((2*t:ℕ):ZMod n)=((2*(t-3):ℕ):ZMod n)+6 := by
          have h := congrArg (fun k : ℕ => (k:ZMod n)) (show 2*t=2*(t-3)+6 by omega)
          simpa only [Nat.cast_add] using h
        rw [he,hperiod,ih (t-3) (by omega),show (t-3)%3=t%3 by omega]
  have hn := h n
  have hz : ((2*n:ℕ):ZMod n)=0 := by push_cast; simp
  rw [hz] at hn
  by_contra! hnd
  have hcases : n%3=1 ∨ n%3=2 := by omega
  rcases hcases with h1|h2
  · rw [h1] at hn
    exact hd 0 (by simpa using hn)
  · rw [h2] at hn
    have hn' : a 0=a 4 := hn
    have hp := hperiod 0
    have hd' := hd 4
    rw [show (4:ZMod n)+2=0+6 by ring,hp,hn'] at hd'
    exact hd' rfl

omit [NeZero n] in
theorem height3_three_or_four {a b c : ZMod n → Color}
    (ha : Boundary a b) (hb : Middle a b c) (hc : Boundary c b) :
    3∣n ∨ 4∣n := by
  by_cases hn : 4∣n
  · exact Or.inr hn
  · left
    have h := boundary_equal_if_not_four_dvd ha hc hn
    subst c
    have hm (j : ZMod n) : full3 (a j) (b (j-1)) (b (j+1)) := by
      have he := hb j
      unfold full3 full4 at *
      intro x
      rcases he x with h|h|h|h <;> aesop
    exact period_three_dvd (height3_period_three ha hm) (boundary_distinct ha)

theorem coupon_height3 {n : ℕ} [NeZero n] (hn : 3≤n) (f : Site 3 n → Color)
    (h : Coupon 3 n f) :
    Boundary (fun j => f (0,j)) (fun j => f (1,j)) ∧
    Middle (fun j => f (0,j)) (fun j => f (1,j)) (fun j => f (2,j)) ∧
    Boundary (fun j => f (2,j)) (fun j => f (1,j)) := by
  have H := (coupon_iff_columns hn f).mp h
  refine ⟨?_,?_,?_⟩
  · intro j x
    rcases H j 0 x with h|h|⟨i,hi,h⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · have he : i=1 := by
        apply Fin.ext
        change i.val+1=0 ∨ 0+1=i.val at hi
        omega
      subst i
      exact Or.inr (Or.inr h)
  · intro j x
    rcases H j 1 x with h|h|⟨i,hi,h⟩
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr (Or.inl h))
    · have he : i=0 ∨ i=2 := by
        change i.val+1=1 ∨ 1+1=i.val at hi
        rcases hi with hi|hi
        · left; apply Fin.ext; omega
        · right; apply Fin.ext; omega
      rcases he with rfl|rfl
      · exact Or.inl h
      · exact Or.inr (Or.inr (Or.inr h))
  · intro j x
    rcases H j 2 x with h|h|⟨i,hi,h⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · have he : i=1 := by
        apply Fin.ext
        change i.val+1=2 ∨ 2+1=i.val at hi
        omega
      subst i
      exact Or.inr (Or.inr h)

theorem actual_height3_necessary (hn : 3≤n) (f : Site 3 n → Color) (h : Coupon 3 n f) :
    3∣n ∨ 4∣n := by
  obtain ⟨h1,h2,h3⟩ := coupon_height3 hn f h
  exact height3_three_or_four h1 h2 h3

theorem coupon_height2 {n : ℕ} [NeZero n] (hn : 3≤n) (f : Site 2 n → Color)
    (h : Coupon 2 n f) :
    Boundary (fun j => f (0,j)) (fun j => f (1,j)) ∧
    Boundary (fun j => f (1,j)) (fun j => f (0,j)) := by
  have H := (coupon_iff_columns hn f).mp h
  constructor
  · intro j x
    rcases H j 0 x with h|h|⟨i,hi,h⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · have he : i=1 := by
        apply Fin.ext
        change i.val+1=0 ∨ 0+1=i.val at hi
        omega
      subst i
      exact Or.inr (Or.inr h)
  · intro j x
    rcases H j 1 x with h|h|⟨i,hi,h⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · have he : i=0 := by
        apply Fin.ext
        change i.val+1=1 ∨ 1+1=i.val at hi
        omega
      subst i
      exact Or.inr (Or.inr h)

def ind (a : Color) : ℤ := if a=0 then 1 else 0

theorem full3_ind (a b c : Color) (h : full3 a b c) : ind a+ind b+ind c=1 := by
  have he := (full3_iff _ _ _).mp h
  revert he
  fin_cases a <;> fin_cases b <;> fin_cases c <;> decide

theorem actual_height2_necessary (hn : 3≤n) (f : Site 2 n → Color) (h : Coupon 2 n f) : 3∣n := by
  obtain ⟨h1,h2⟩ := coupon_height2 hn f h
  let g : ℕ → ZMod n → ℤ := fun i j => if i=1 then ind (f (0,j)) else if i=2 then ind (f (1,j)) else 0
  have hg : Pattern 2 n 1 g := by
    refine ⟨?_,?_,?_⟩
    · intro i hi j
      dsimp [g,ind]
      split_ifs <;> simp
    · intro j
      simp [g]
    · intro i hi hi' j
      have he : i=1 ∨ i=2 := by omega
      rcases he with rfl|rfl
      · have hh := full3_ind _ _ _ (h1 j)
        norm_num [g]
        linarith
      · have hh := full3_ind _ _ _ (h2 j)
        norm_num [g]
        linarith
  have he := (complete_classification (m:=2) (by decide) hn 1 (by decide)).mp ⟨g,hg⟩
  norm_num at he
  exact he

def ExistsCoupon (m n : ℕ) : Prop :=
  ∃ h : NeZero n, ∃ f : Site m n → Color, @Coupon m n h f

theorem coupon_exists_of {m n : ℕ} [NeZero n] {f : Site m n → Color} (h : Coupon m n f) :
    ExistsCoupon m n := ⟨inferInstance,f,h⟩

def color3 (j : ZMod 3) : Color := (ZMod.finEquiv 3).symm j

theorem color3_neighbors (j : ZMod 3) : full3 (color3 (j-1)) (color3 (j+1)) (color3 j) := by
  apply (full3_iff _ _ _).mpr
  fin_cases j <;> decide

omit [NeZero n] in
theorem universal_three (hm : 2≤m) (hn : 3≤n) (hd : 3∣n) : ExistsCoupon m n := by
  letI : NeZero n := ⟨by omega⟩
  let φ := ZMod.castHom hd (ZMod 3)
  let f : Site m n → Color := fun v => color3 (φ v.2)
  apply coupon_exists_of
  apply (coupon_iff_columns hn f).mpr
  intro j i x
  have h := color3_neighbors (φ j) x
  rcases h with h|h|h
  · left
    change color3 (φ (j-1))=x
    simpa only [map_sub,map_one] using h
  · right; left
    change color3 (φ (j+1))=x
    simpa only [map_add,map_one] using h
  · right; right
    by_cases hi : 0 < i.val
    · exact ⟨⟨i.val-1,by omega⟩,Or.inl (by dsimp; omega),h⟩
    · exact ⟨⟨i.val+1,by omega⟩,Or.inr rfl,h⟩

def word4 (j : ZMod 4) : Color := if j.val<2 then 0 else 1
def word4Flip (j : ZMod 4) : Color := if word4 j=0 then 1 else 0

theorem word4_pair (j : ZMod 4) : full3 (word4 (j-1)) (word4 (j+1)) 2 := by
  apply (full3_iff _ _ _).mpr
  fin_cases j <;> decide

theorem word4Flip_pair (j : ZMod 4) : full3 (word4Flip (j-1)) (word4Flip (j+1)) 2 := by
  apply (full3_iff _ _ _).mpr
  fin_cases j <;> decide

theorem word4_complement (j : ZMod 4) : full3 (word4 j) (word4Flip j) 2 := by
  apply (full3_iff _ _ _).mpr
  fin_cases j <;> decide

def oddColor4 (i : ℕ) (j : ZMod 4) : Color :=
  if i%2=1 then 2 else if i%4=0 then word4 j else word4Flip j

omit [NeZero n] in
theorem odd_color_four (hm : 3≤m) (ho : m%2=1) (hn : 3≤n) (hd : 4∣n) : ExistsCoupon m n := by
  letI : NeZero n := ⟨by omega⟩
  let φ := ZMod.castHom hd (ZMod 4)
  let f : Site m n → Color := fun v => oddColor4 v.1.val (φ v.2)
  apply coupon_exists_of
  apply (coupon_iff_columns hn f).mpr
  intro j i x
  by_cases hi : i.val%2=1
  · have hil : 0 < i.val := by omega
    have hir : i.val+1<m := by omega
    let u : Fin m := ⟨i.val-1,by omega⟩
    let v : Fin m := ⟨i.val+1,hir⟩
    have hu : u.val%2≠1 := by dsimp [u]; omega
    have hv : v.val%2≠1 := by dsimp [v]; omega
    have hx : full3 (oddColor4 u.val (φ j)) (oddColor4 v.val (φ j)) 2 := by
      unfold oddColor4
      rw [if_neg hu,if_neg hv]
      have hc := word4_complement (φ j)
      split_ifs with h1 h2 h2
      · dsimp [u,v] at *; omega
      · exact hc
      · unfold full3 at *
        intro x
        rcases hc x with h|h|h
        · exact Or.inr (Or.inl h)
        · exact Or.inl h
        · exact Or.inr (Or.inr h)
      · dsimp [u,v] at *; omega
    rcases hx x with h|h|h
    · right; right
      exact ⟨u,Or.inl (by dsimp [u]; omega),h⟩
    · right; right
      exact ⟨v,Or.inr rfl,h⟩
    · left
      change oddColor4 i.val (φ (j-1))=x
      simpa [oddColor4,hi] using h
  · have hpair : full3 (oddColor4 i.val (φ (j-1))) (oddColor4 i.val (φ (j+1))) 2 := by
      simp only [oddColor4,if_neg hi,map_sub,map_add,map_one]
      split_ifs
      · exact word4_pair _
      · exact word4Flip_pair _
    rcases hpair x with h|h|h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · right; right
      by_cases hi0 : i.val=0
      · let v : Fin m := ⟨i.val+1,by omega⟩
        refine ⟨v,Or.inr rfl,?_⟩
        change oddColor4 v.val (φ j)=x
        have hv : v.val%2=1 := by dsimp [v]; omega
        simpa [oddColor4,hv] using h
      · let u : Fin m := ⟨i.val-1,by omega⟩
        refine ⟨u,Or.inl (by dsimp [u]; omega),?_⟩
        change oddColor4 u.val (φ j)=x
        have hu : u.val%2=1 := by dsimp [u]; omega
        simpa [oddColor4,hu] using h

def WithFront (m n : ℕ) (F : Fin m → Color × Color) : Prop :=
  ∃ hn : NeZero n, ∃ f : Site m n → Color, @Coupon m n hn f ∧
    ∀ i, (f (i,0),f (i,1))=F i

def frontOf (f : Site m n → Color) : Fin m → Color × Color :=
  fun i => (f (i,0),f (i,1))

theorem with_front_of {m n : ℕ} [NeZero n] {f : Site m n → Color} (h : Coupon m n f) :
    WithFront m n (frontOf f) := ⟨inferInstance,f,h,fun _=>rfl⟩

theorem with_front_same {m n p : ℕ} [NeZero n] [NeZero p]
    {f : Site m n → Color} {g : Site m p → Color} (hg : Coupon m p g)
    (h : SharedFront f g) : WithFront m p (frontOf f) := by
  refine ⟨inferInstance,g,hg,?_⟩
  intro i
  exact Prod.ext (h i).1.symm (h i).2.symm

omit [NeZero n] [NeZero p] in
theorem with_front_coupon {F : Fin m → Color × Color} (h : WithFront m n F) :
    ExistsCoupon m n := by
  obtain ⟨hn,f,hf,hfront⟩ := h
  exact ⟨hn,f,hf⟩

omit [NeZero n] [NeZero p] in
theorem append_front (hn : 3≤n) (hp : 3≤p) {F : Fin m → Color × Color}
    (ha : WithFront m n F) (hb : WithFront m p F) : WithFront m (n+p) F := by
  obtain ⟨hna,a,ha,haf⟩ := ha
  obtain ⟨hnb,b,hb,hbf⟩ := hb
  letI := hna
  letI := hnb
  letI : NeZero (n+p) := ⟨by omega⟩
  have h : SharedFront a b := by
    intro i
    have he := (haf i).trans (hbf i).symm
    exact ⟨congrArg Prod.fst he,congrArg Prod.snd he⟩
  refine ⟨inferInstance,joinColor a b,coupon_join hn hp a b ha hb h,?_⟩
  intro i
  have hh := join_front hn hp a b i
  exact (Prod.ext hh.1.symm hh.2.symm).trans (haf i)

omit [NeZero n] [NeZero p] in
theorem front_multiple (hn : 3≤n) {F : Fin m → Color × Color}
    (ha : WithFront m n F) (q : ℕ) (hq : 1≤q) : WithFront m (q*n) F := by
  induction q with
  | zero => omega
  | succ q ih =>
    by_cases hq0 : q=0
    · subst q
      simpa using ha
    · have hq' : 1≤q := by omega
      have hnq : 3≤q*n := hn.trans (Nat.le_mul_of_pos_left n (by omega))
      rw [Nat.succ_mul]
      exact append_front hnq hn (ih hq') ha

omit [NeZero n] [NeZero p] in
theorem front_semigroup (hn : 3≤n) (hp : 3≤p) {F : Fin m → Color × Color}
    (ha : WithFront m n F) (hb : WithFront m p F) (a b : ℕ) (hab : 0<a+b) :
    ExistsCoupon m (a*n+b*p) := by
  by_cases ha0 : a=0
  · subst a
    simp only [zero_mul,zero_add]
    exact with_front_coupon (front_multiple hp hb b (by omega))
  · by_cases hb0 : b=0
    · subst b
      simp only [zero_mul,add_zero]
      exact with_front_coupon (front_multiple hn ha a (by omega))
    · have hna : 3≤a*n := hn.trans (Nat.le_mul_of_pos_left n (by omega))
      have hpb : 3≤b*p := hp.trans (Nat.le_mul_of_pos_left p (by omega))
      exact with_front_coupon (append_front hna hpb (front_multiple hn ha a (by omega))
        (front_multiple hp hb b (by omega)))

omit [NeZero n] in
theorem stack_exists (hn : 3≤n) (ha : ExistsCoupon m n) (hb : ExistsCoupon r n) :
    ExistsCoupon (m+r) n := by
  obtain ⟨hna,a,ha⟩ := ha
  obtain ⟨hnb,b,hb⟩ := hb
  letI := hna
  exact coupon_exists_of (coupon_stack hn a b ha hb)

theorem width4_semigroup (a b : ℕ) (hab : 0<a+b) : ExistsCoupon 4 (a*3+b*7) :=
  front_semigroup (by decide) (by decide) (with_front_of template_m4_n3)
    (with_front_same template_4_7 seam_m4pair_7) a b hab

omit [NeZero n] in
theorem height4_exists (hn : 3≤n) (h4 : n≠4) (h8 : n≠8) : ExistsCoupon 4 n := by
  by_cases hlarge : 14≤n
  · let b := n%3
    let a := (n-7*b)/3
    have he : n=a*3+b*7 := by dsimp [a,b]; omega
    have hp : 0<a+b := by omega
    rw [he]
    exact width4_semigroup a b hp
  · have hc : n=3 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 := by omega
    rcases hc with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact coupon_exists_of template_m4_n3
    · exact coupon_exists_of template_4_5
    · exact width4_semigroup 2 0 (by decide)
    · exact coupon_exists_of template_4_7
    · exact width4_semigroup 3 0 (by decide)
    · exact width4_semigroup 1 1 (by decide)
    · exact coupon_exists_of template_4_11
    · exact width4_semigroup 4 0 (by decide)
    · exact width4_semigroup 2 1 (by decide)

theorem width5_56 (a b : ℕ) (hab : 0<a+b) : ExistsCoupon 5 (a*5+b*6) :=
  front_semigroup (by decide) (by decide) (with_front_of template_5_5)
    (with_front_same template_5_6 seam_m5pair56_6) a b hab

theorem width5_67 (a b : ℕ) (hab : 0<a+b) : ExistsCoupon 5 (a*6+b*7) :=
  front_semigroup (by decide) (by decide) (with_front_of template_5_6_second)
    (with_front_same template_5_7 seam_m5pair67_7) a b hab

theorem width7_56 (a b : ℕ) (hab : 0<a+b) : ExistsCoupon 7 (a*5+b*6) :=
  front_semigroup (by decide) (by decide) (with_front_of template_7_5)
    (with_front_same template_7_6 seam_m7pair56_6) a b hab

theorem width7_67 (a b : ℕ) (hab : 0<a+b) : ExistsCoupon 7 (a*6+b*7) :=
  front_semigroup (by decide) (by decide) (with_front_of template_7_6_second)
    (with_front_same template_7_7 seam_m7pair67_7) a b hab

omit [NeZero n] in
theorem odd_template_widths (hm : 3≤m) (ho : m%2=1) (hn : 3≤n)
    (h56 : ∀ a b : ℕ, 0<a+b → ExistsCoupon m (a*5+b*6))
    (h67 : ∀ a b : ℕ, 0<a+b → ExistsCoupon m (a*6+b*7)) : ExistsCoupon m n := by
  by_cases h3 : 3∣n
  · exact universal_three (by omega) hn h3
  by_cases h4 : 4∣n
  · exact odd_color_four hm ho hn h4
  by_cases hlarge : 24≤n
  · let b := n%5
    let a := (n-6*b)/5
    have he : n=a*5+b*6 := by dsimp [a,b]; omega
    have hp : 0<a+b := by omega
    rw [he]
    exact h56 a b hp
  · have hc : n=5 ∨ n=7 ∨ n=10 ∨ n=11 ∨ n=13 ∨ n=14 ∨ n=17 ∨ n=19 ∨ n=22 ∨ n=23 := by omega
    rcases hc with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact h56 1 0 (by decide)
    · exact h67 0 1 (by decide)
    · exact h56 2 0 (by decide)
    · exact h56 1 1 (by decide)
    · exact h67 1 1 (by decide)
    · exact h67 0 2 (by decide)
    · exact h56 1 2 (by decide)
    · exact h67 2 1 (by decide)
    · exact h56 2 2 (by decide)
    · exact h56 1 3 (by decide)

omit [NeZero n] in
theorem height5_exists (hn : 3≤n) : ExistsCoupon 5 n :=
  odd_template_widths (by decide) (by decide) hn width5_56 width5_67

omit [NeZero n] in
theorem height7_exists (hn : 3≤n) : ExistsCoupon 7 n :=
  odd_template_widths (by decide) (by decide) hn width7_56 width7_67

omit [NeZero n] in
theorem height6_exists (hn : 3≤n) : ExistsCoupon 6 n := by
  by_cases h3 : n=3
  · subst n
    exact universal_three (by decide) (by decide) (by decide)
  let a := (n-4)/4
  have hc : n=a*4+4 ∨ n=a*4+5 ∨ n=a*4+6 ∨ n=a*4+7 := by dsimp [a]; omega
  have h4 := with_front_of template_6_4
  rcases hc with he|he|he|he
  · rw [he]
    exact front_semigroup (by decide) (by decide) h4 h4 a 1 (by omega)
  · rw [he]
    exact front_semigroup (by decide) (by decide) h4 (with_front_same template_6_5 seam_m6blocks_5) a 1 (by omega)
  · rw [he]
    exact front_semigroup (by decide) (by decide) h4 (with_front_same template_6_6 seam_m6blocks_6) a 1 (by omega)
  · rw [he]
    exact front_semigroup (by decide) (by decide) h4 (with_front_same template_6_7 seam_m6blocks_7) a 1 (by omega)

omit [NeZero n] in
theorem tall_exists (hm : 5≤m) (hn : 3≤n) : ExistsCoupon m n := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    by_cases hsmall : m<8
    · have hc : m=5 ∨ m=6 ∨ m=7 := by omega
      rcases hc with rfl|rfl|rfl
      · exact height5_exists hn
      · exact height6_exists hn
      · exact height7_exists hn
    · by_cases hspecial : n=4 ∨ n=8
      · have hdiv : 4∣n := by rcases hspecial with rfl|rfl <;> decide
        have he : m=3+(m-3) := by omega
        have hrest := ih (m-3) (by omega) (by omega)
        rw [he]
        exact stack_exists hn (odd_color_four (by decide) (by decide) hn hdiv) hrest
      · by_cases hm8 : m=8
        · subst m
          exact stack_exists hn (height4_exists hn (by omega) (by omega))
            (height4_exists hn (by omega) (by omega))
        · have he : m=4+(m-4) := by omega
          have hrest := ih (m-4) (by omega) (by omega)
          rw [he]
          exact stack_exists hn (height4_exists hn (by omega) (by omega)) hrest

omit [NeZero n] in
theorem coupon_classification (hm : 2≤m) (hn : 3≤n) :
    ExistsCoupon m n ↔
      ¬ ((m=2 ∧ ¬ 3∣n) ∨ (m=3 ∧ ¬ 3∣n ∧ ¬ 4∣n) ∨ (m=4 ∧ (n=4 ∨ n=8))) := by
  constructor
  · rintro ⟨hnz,f,hf⟩ he
    letI := hnz
    rcases he with ⟨rfl,h3⟩ | ⟨rfl,h3,h4⟩ | ⟨rfl,rfl|rfl⟩
    · exact h3 (actual_height2_necessary hn f hf)
    · rcases actual_height3_necessary hn f hf with h|h
      · exact h3 h
      · exact h4 h
    · exact actual_height4_width4_no_coupon f hf
    · exact actual_height4_width8_no_coupon f hf
  · intro h
    by_cases h2 : m=2
    · subst m
      exact universal_three (by decide) hn (by omega)
    by_cases h3 : m=3
    · subst m
      by_cases hd : 3∣n
      · exact universal_three (by decide) hn hd
      · exact odd_color_four (by decide) (by decide) hn (by omega)
    by_cases h4 : m=4
    · subst m
      exact height4_exists hn (by omega) (by omega)
    · exact tall_exists (by omega) hn

def TotalCoupon (m n k : ℕ) [NeZero n] (f : Site m n → Fin k) : Prop :=
  ∀ p x, ∃ q, (actualCylinder m n).Adj p q ∧ f q=x

theorem totalCoupon_upper (hm : 2≤m) (hn : 3≤n) {k : ℕ}
    {f : Site m n → Fin k} (hf : TotalCoupon m n k f) : k≤3 := by
  let i : Fin m := ⟨0,by omega⟩
  let u : Fin m := ⟨1,by omega⟩
  let S : Finset (Fin k) := {f (i,-1),f (i,1),f (u,0)}
  have hmem (x : Fin k) : x∈S := by
    obtain ⟨q,hq,hx⟩ := hf (i,0) x
    have hq := (actualCylinder_adj hn _ _).mp hq
    rw [neighbors_member] at hq
    rcases hq with ⟨h1,h2|h2⟩ | ⟨h1,h2⟩
    · have he : q=(i,-1) := Prod.ext h1 (by simpa using h2)
      subst q
      simp [S,← hx]
    · have he : q=(i,1) := Prod.ext h1 (by simpa using h2)
      subst q
      simp [S,← hx]
    · have he : q.1=u := by apply Fin.ext; dsimp [i,u] at h1 ⊢; omega
      have he' : q=(u,0) := Prod.ext he h2
      subst q
      simp [S,← hx]
  have hall : (Finset.univ : Finset (Fin k))⊆S := fun x _=>hmem x
  have hc := Finset.card_le_card hall
  have hs : S.card≤3 := by
    dsimp [S]
    calc
      _ ≤ ({f (i,1),f (u,0)} : Finset (Fin k)).card+1 := Finset.card_insert_le _ _
      _ ≤ 3 := by
        have hh := Finset.card_insert_le (f (i,1)) ({f (u,0)} : Finset (Fin k))
        simp at hh
        omega
  simpa using hc.trans hs

theorem totalCoupon_two (hm : 2≤m) (hn : 3≤n) :
    ∃ f : Site m n → Fin 2, TotalCoupon m n 2 f := by
  let f : Site m n → Fin 2 := fun p=>⟨p.1.val%2,Nat.mod_lt _ (by decide)⟩
  refine ⟨f,?_⟩
  intro p x
  by_cases hx : f p=x
  · refine ⟨(p.1,p.2-1),(actualCylinder_adj hn _ _).mpr ((neighbors_member _ _).mpr
      (Or.inl ⟨rfl,Or.inl rfl⟩)),?_⟩
    exact hx
  · by_cases hi : p.1.val=0
    · let i : Fin m := ⟨p.1.val+1,by omega⟩
      refine ⟨(i,p.2),(actualCylinder_adj hn _ _).mpr ((neighbors_member _ _).mpr
        (Or.inr ⟨Or.inr rfl,rfl⟩)),?_⟩
      apply Fin.ext
      have hv : p.1.val%2≠x.val := by intro h; apply hx; exact Fin.ext h
      dsimp [f,i]
      omega
    · let i : Fin m := ⟨p.1.val-1,by omega⟩
      refine ⟨(i,p.2),(actualCylinder_adj hn _ _).mpr ((neighbors_member _ _).mpr
        (Or.inr ⟨Or.inl (by dsimp [i]; omega),rfl⟩)),?_⟩
      apply Fin.ext
      have hv : p.1.val%2≠x.val := by intro h; apply hx; exact Fin.ext h
      dsimp [f,i]
      omega

theorem exact_three_coupons (hm : 2≤m) (hn : 3≤n) :
    (∃ f : Site m n → Fin 3, TotalCoupon m n 3 f) ↔
      ¬ ((m=2 ∧ ¬ 3∣n) ∨ (m=3 ∧ ¬ 3∣n ∧ ¬ 4∣n) ∨ (m=4 ∧ (n=4 ∨ n=8))) := by
  rw [←coupon_classification hm hn]
  constructor
  · rintro ⟨f,hf⟩
    exact ⟨inferInstance,f,hf⟩
  · rintro ⟨_,f,hf⟩
    exact ⟨f,hf⟩

theorem total_domatic_exact (hm : 2≤m) (hn : 3≤n) :
    IsGreatest {k : ℕ | ∃ f : Site m n → Fin k, TotalCoupon m n k f}
      (if (m=2 ∧ ¬ 3∣n) ∨ (m=3 ∧ ¬ 3∣n ∧ ¬ 4∣n) ∨ (m=4 ∧ (n=4 ∨ n=8))
        then 2 else 3) := by
  classical
  split_ifs with he
  · refine ⟨totalCoupon_two hm hn,?_⟩
    rintro k ⟨f,hf⟩
    have hk := totalCoupon_upper hm hn hf
    by_contra! h
    have h3 : k=3 := by omega
    subst k
    exact ((exact_three_coupons hm hn).mp ⟨f,hf⟩) he
  · refine ⟨(exact_three_coupons hm hn).mpr he,?_⟩
    rintro k ⟨f,hf⟩
    exact totalCoupon_upper hm hn hf

end Compose
end CylinderDomatic

#print axioms CylinderDomatic.stackColor_top
#print axioms CylinderDomatic.stackColor_bottom
#print axioms CylinderDomatic.inTop_neighbors
#print axioms CylinderDomatic.inBottom_neighbors
#print axioms CylinderDomatic.coupon_stack
#print axioms CylinderDomatic.coupon_iff_columns
#print axioms CylinderDomatic.val_succ
#print axioms CylinderDomatic.val_pred
#print axioms CylinderDomatic.join_col
#print axioms CylinderDomatic.shared_col_zero
#print axioms CylinderDomatic.shared_col_one
#print axioms CylinderDomatic.coupon_join
#print axioms CylinderDomatic.join_front
#print axioms CylinderDomatic.full3_same_third
#print axioms CylinderDomatic.boundary_swap
#print axioms CylinderDomatic.boundary_equal_if_not_four_dvd
#print axioms CylinderDomatic.full3_sum_zero
#print axioms CylinderDomatic.height3_period_three
#print axioms CylinderDomatic.period_three_dvd
#print axioms CylinderDomatic.height3_three_or_four
#print axioms CylinderDomatic.coupon_height3
#print axioms CylinderDomatic.actual_height3_necessary
#print axioms CylinderDomatic.coupon_height2
#print axioms CylinderDomatic.full3_ind
#print axioms CylinderDomatic.actual_height2_necessary
#print axioms CylinderDomatic.coupon_exists_of
#print axioms CylinderDomatic.color3_neighbors
#print axioms CylinderDomatic.universal_three
#print axioms CylinderDomatic.word4_pair
#print axioms CylinderDomatic.word4Flip_pair
#print axioms CylinderDomatic.word4_complement
#print axioms CylinderDomatic.odd_color_four
#print axioms CylinderDomatic.with_front_of
#print axioms CylinderDomatic.with_front_same
#print axioms CylinderDomatic.with_front_coupon
#print axioms CylinderDomatic.append_front
#print axioms CylinderDomatic.front_multiple
#print axioms CylinderDomatic.front_semigroup
#print axioms CylinderDomatic.stack_exists
#print axioms CylinderDomatic.width4_semigroup
#print axioms CylinderDomatic.height4_exists
#print axioms CylinderDomatic.width5_56
#print axioms CylinderDomatic.width5_67
#print axioms CylinderDomatic.width7_56
#print axioms CylinderDomatic.width7_67
#print axioms CylinderDomatic.odd_template_widths
#print axioms CylinderDomatic.height5_exists
#print axioms CylinderDomatic.height7_exists
#print axioms CylinderDomatic.height6_exists
#print axioms CylinderDomatic.tall_exists
#print axioms CylinderDomatic.coupon_classification
#print axioms CylinderDomatic.totalCoupon_upper
#print axioms CylinderDomatic.totalCoupon_two
#print axioms CylinderDomatic.exact_three_coupons
#print axioms CylinderDomatic.total_domatic_exact
