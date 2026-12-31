import Mathlib.Tactic
open scoped BigOperators
namespace ArslanTwo
def load (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (p:Bool) : ℝ :=
    ∑ i∈Finset.range n,if w i=p then x i else 0
def jobs (w:ℕ→Bool) (n:ℕ) (p:Bool) : ℕ :=
    ∑ i∈Finset.range n,if w i=p then 1 else 0
def total (x:ℕ→ℝ) (n:ℕ) : ℝ := ∑ i∈Finset.range n,x i
def high (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) : ℝ := max (load x w n false) (load x w n true)
def low (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) : ℝ := min (load x w n false) (load x w n true)
def Nonnegative (x:ℕ→ℝ) (n:ℕ) : Prop := ∀ i<n,0≤x i
def Decreasing (x:ℕ→ℝ) (n:ℕ) : Prop := ∀ i j,i≤j→j<n→x j≤x i
def LPT (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) : Prop :=
    ∀ i<n,load x w i (w i)≤load x w i (!w i)
def Justified (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) : Prop :=
    ∀ i<n,jobs w i (!w i)≤jobs w i (w i)→load x w i (w i)≤load x w i (!w i)
theorem load_succ (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (p:Bool) :
    load x w (n+1) p=load x w n p+(if w n=p then x n else 0) := by rw [load,Finset.sum_range_succ];rfl
theorem jobs_succ (w:ℕ→Bool) (n:ℕ) (p:Bool) :
    jobs w (n+1) p=jobs w n p+(if w n=p then 1 else 0) := by rw [jobs,Finset.sum_range_succ];rfl
theorem load_split (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (p:Bool) :
    load x w n p+load x w n (!p)=total x n := by
  unfold load total
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  cases p <;> cases w i <;> simp
theorem jobs_split (w:ℕ→Bool) (n:ℕ) : jobs w n false+jobs w n true=n := by
  unfold jobs
  rw [←Finset.sum_add_distrib]
  calc _=∑ _i∈Finset.range n,1 := Finset.sum_congr rfl (by intro i hi;cases w i <;> decide)
    _=n := by simp
theorem high_low_total (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) : high x w n+low x w n=total x n := by
  unfold high low
  rw [max_add_min]
  exact load_split x w n false
theorem load_le_high (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (p:Bool) : load x w n p≤high x w n := by
  cases p
  · exact le_max_left _ _
  · exact le_max_right _ _
theorem high_eq_player (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) : ∃ p,load x w n p=high x w n := by
  unfold high
  rcases le_total (load x w n false) (load x w n true) with h|h
  · exact ⟨true,(max_eq_right h).symm⟩
  · exact ⟨false,(max_eq_left h).symm⟩
theorem player_complement_low (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (p:Bool)
    (h:load x w n p=high x w n) : load x w n (!p)=low x w n := by
  have hh:=load_split x w n p
  have hg:=high_low_total x w n
  linarith
theorem load_nonnegative (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (hx:Nonnegative x n) (p:Bool) :
    0≤load x w n p := by
  apply Finset.sum_nonneg
  intro i hi
  split_ifs
  · exact hx i (Finset.mem_range.1 hi)
  · rfl
theorem load_mono (x:ℕ→ℝ) (w:ℕ→Bool) (m n:ℕ) (hm:m≤n) (hx:Nonnegative x n) (p:Bool) :
    load x w m p≤load x w n p := by
  apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hm)
  intro i hi _
  split_ifs
  · exact hx i (Finset.mem_range.1 hi)
  · rfl
theorem high_mono (x:ℕ→ℝ) (w:ℕ→Bool) (m n:ℕ) (hm:m≤n) (hx:Nonnegative x n) :
    high x w m≤high x w n :=
  max_le_max (load_mono x w m n hm hx false) (load_mono x w m n hm hx true)
theorem low_mono (x:ℕ→ℝ) (w:ℕ→Bool) (m n:ℕ) (hm:m≤n) (hx:Nonnegative x n) :
    low x w m≤low x w n :=
  min_le_min (load_mono x w m n hm hx false) (load_mono x w m n hm hx true)
theorem low_nonnegative (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (hx:Nonnegative x n) :
    0≤low x w n := le_min (load_nonnegative x w n hx false) (load_nonnegative x w n hx true)
theorem high_nonnegative (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (hx:Nonnegative x n) :
    0≤high x w n := (load_nonnegative x w n hx false).trans (load_le_high x w n false)
theorem low_le_high (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) : low x w n≤high x w n :=
  (min_le_left _ _).trans (le_max_left _ _)
theorem critical_job (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (hx:Nonnegative x n)
    (hpos:0<high x w n) :
    ∃ i<n,∃ p,0<x i∧w i=p∧load x w (i+1) p=high x w n := by
  obtain ⟨p,hp⟩:=high_eq_player x w n
  let S:Finset ℕ:=(Finset.range n).filter (fun i=>w i=p∧0<x i)
  have hS:S.Nonempty := by
    by_contra hn
    have he:S=∅:=Finset.not_nonempty_iff_eq_empty.1 hn
    have hz:load x w n p=0 := by
      unfold load
      apply Finset.sum_eq_zero
      intro i hi
      by_cases hw:w i=p
      · have hnp:¬0<x i:=by intro hh;have hm:i∈S:=Finset.mem_filter.2 ⟨hi,hw,hh⟩;rw [he] at hm;exact Finset.notMem_empty i hm
        have hn:=hx i (Finset.mem_range.1 hi)
        simp [hw,le_antisymm (not_lt.1 hnp) hn]
      · simp [hw]
    linarith
  let i:=S.max' hS
  have hi:i∈S:=Finset.max'_mem S hS
  obtain ⟨hin,hwi,hxi⟩:=Finset.mem_filter.1 hi
  have hin':i<n:=Finset.mem_range.1 hin
  refine ⟨i,hin',p,hxi,hwi,?_⟩
  rw [←hp]
  unfold load
  apply Finset.sum_subset (Finset.range_mono (by omega))
  intro j hj hjn
  by_cases hw:w j=p
  · have hn:¬0<x j:=by
      intro hh
      have hjS:j∈S:=Finset.mem_filter.2 ⟨hj,hw,hh⟩
      have hle : j ≤ i :=Finset.le_max' S j hjS
      have hnot : ¬(j < i+1) := fun hh=>hjn (Finset.mem_range.2 hh)
      omega
    have hnonneg:=hx j (Finset.mem_range.1 hj)
    simp [hw,le_antisymm (not_lt.1 hn) hnonneg]
  · simp [hw]
theorem critical_prefix (x:ℕ→ℝ) (w:ℕ→Bool) (n i:ℕ) (p:Bool) (hx:Nonnegative x n)
    (hL:LPT x w n) (hi:i<n) (hw:w i=p) (hc:load x w (i+1) p=high x w n) :
    high x w (i+1)=high x w n ∧ high x w (i+1)-low x w (i+1)≤x i := by
  have hmono:=high_mono x w (i+1) n (by omega) hx
  have hle:=load_le_high x w (i+1) p
  have hH:high x w (i+1)=high x w n:=by linarith
  have hLstep:=hL i hi
  rw [hw] at hLstep
  have hP:=load_succ x w i p
  have hQ:=load_succ x w i (!p)
  rw [hw] at hP hQ
  have hpne:p≠(!p):=by cases p <;> decide
  simp [hpne] at hP hQ
  have hl:=player_complement_low x w (i+1) p (hc.trans hH.symm)
  exact ⟨hH,by linarith⟩
theorem load_atleast_count (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (p:Bool) (a:ℝ)
    (ha:∀ i<n,a≤x i) : (jobs w n p:ℝ)*a≤load x w n p := by
  unfold jobs load
  push_cast
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i hi
  split_ifs
  · simpa using ha i (Finset.mem_range.1 hi)
  · simp

theorem count_bound (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (a:ℝ) (ha:0<a)
    (hmin:∀ i<n,a≤x i) (hmax:high x w n<5*a) (p:Bool) : jobs w n p≤4 := by
  by_contra hn
  have h5:5≤jobs w n p:=by omega
  have hc : (5:ℝ)≤(jobs w n p:ℝ) := by exact_mod_cast h5
  have hh:=mul_le_mul_of_nonneg_right hc (le_of_lt ha)
  have hload:=load_atleast_count x w n p a hmin
  have hle:=load_le_high x w n p
  linarith
theorem critical_makespan_reduction (x:ℕ→ℝ) (l j:ℕ→Bool) (n:ℕ)
    (hx:Nonnegative x n) (hd:Decreasing x n) (hL:LPT x l n)
    (hviol:high x l n>(11/10:ℝ)*high x j n) :
    ∃ k≤n, k≤8∧(∀ p,jobs j k p≤4)∧high x l k>(11/10:ℝ)*high x j k := by
  have hj0:=high_nonnegative x j n hx
  have hl0:0<high x l n:=by linarith
  obtain ⟨i,hi,p,hpos,hw,hload⟩:=critical_job x l n hx hl0
  obtain ⟨hH,hgap⟩:=critical_prefix x l n i p hx hL hi hw hload
  let k:=i+1
  have hk:k≤n:=by dsimp [k];omega
  have hJ:=high_mono x j k n hk hx
  have hv:high x l k>(11/10:ℝ)*high x j k := by
    change high x l k=high x l n at hH
    linarith
  have hsumL:=high_low_total x l k
  have hsumJ:=high_low_total x j k
  have hlowJ:=low_le_high x j k
  change high x l k-low x l k≤x i at hgap
  have hmax:high x j k<5*x i:=by linarith
  have hmin:∀ a<k,x i≤x a:=by intro a ha;exact hd a i (by dsimp [k] at ha;omega) hi
  have hcount:∀ p,jobs j k p≤4:=count_bound x j k (x i) hpos hmin hmax
  have ht:=jobs_split j k
  exact ⟨k,hk,by have h1:=hcount false;have h2:=hcount true;omega,hcount,hv⟩
theorem critical_minload_reduction (x:ℕ→ℝ) (l j:ℕ→Bool) (n:ℕ)
    (hx:Nonnegative x n) (hd:Decreasing x n) (hL:LPT x l n)
    (hviol:low x j n>(10/9:ℝ)*low x l n) :
    ∃ k≤n,k≤8∧(∀ p,jobs j k p≤4)∧low x j k>(10/9:ℝ)*low x l k := by
  have hl0:=low_nonnegative x l n hx
  have hj0:0<low x j n:=by linarith
  have hsumL:=high_low_total x l n
  have hsumJ:=high_low_total x j n
  have hJ0:=high_nonnegative x j n hx
  have hLp:0<high x l n:=by linarith
  obtain ⟨i,hi,p,hpos,hw,hload⟩:=critical_job x l n hx hLp
  obtain ⟨hH,hgap⟩:=critical_prefix x l n i p hx hL hi hw hload
  let k:=i+1
  have hk:k≤n:=by dsimp [k];omega
  have hJ:=high_mono x j k n hk hx
  have hLm:=low_mono x l k n hk hx
  change high x l k=high x l n at hH
  change high x l k-low x l k≤x i at hgap
  have hsumL':=high_low_total x l k
  have hsumJ':=high_low_total x j k
  have hdiff:high x l k-high x j k>low x l k/9:=by linarith
  have hv:low x j k>(10/9:ℝ)*low x l k:=by linarith
  have hJm:=low_le_high x j k
  have hg:high x l k-high x j k≤x i/2:=by linarith
  have hmax:high x j k<5*x i:=by linarith
  have hmin:∀ a<k,x i≤x a:=by intro a ha;exact hd a i (by dsimp [k] at ha;omega) hi
  have hcount:∀ p,jobs j k p≤4:=count_bound x j k (x i) hpos hmin hmax
  have ht:=jobs_split j k
  exact ⟨k,hk,by have h1:=hcount false;have h2:=hcount true;omega,hcount,hv⟩

def extend {A:Type*} (f:ℕ→A) (n:ℕ) (a:A) : ℕ→A := fun i=>if i=n then a else f i
theorem extend_old {A:Type*} (f:ℕ→A) (n i:ℕ) (a:A) (hi:i<n) : extend f n a i=f i := by simp [extend,show i≠n by omega]
theorem extend_new {A:Type*} (f:ℕ→A) (n:ℕ) (a:A) : extend f n a n=a := by simp [extend]
theorem load_congr (x x':ℕ→ℝ) (w w':ℕ→Bool) (n:ℕ) (p:Bool)
    (hx:∀ i<n,x i=x' i) (hw:∀ i<n,w i=w' i) : load x w n p=load x' w' n p := by
  unfold load
  apply Finset.sum_congr rfl
  intro i hi
  rw [hx i (Finset.mem_range.1 hi),hw i (Finset.mem_range.1 hi)]
theorem jobs_congr (w w':ℕ→Bool) (n:ℕ) (p:Bool) (hw:∀ i<n,w i=w' i) :
    jobs w n p=jobs w' n p := by
  unfold jobs
  apply Finset.sum_congr rfl
  intro i hi
  rw [hw i (Finset.mem_range.1 hi)]
theorem load_extend_old (x:ℕ→ℝ) (w:ℕ→Bool) (n k:ℕ) (a:Bool) (p:Bool) (hk:k≤n) :
    load (extend x n 0) (extend w n a) k p=load x w k p :=
  load_congr _ _ _ _ _ _ (fun i hi=>extend_old x n i 0 (by omega)) (fun i hi=>extend_old w n i a (by omega))
theorem jobs_extend_old (w:ℕ→Bool) (n k:ℕ) (a:Bool) (p:Bool) (hk:k≤n) :
    jobs (extend w n a) k p=jobs w k p :=
  jobs_congr _ _ _ _ (fun i hi=>extend_old w n i a (by omega))
theorem load_extend_zero (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (a p:Bool) :
    load (extend x n 0) (extend w n a) (n+1) p=load x w n p := by
  rw [load_succ,load_extend_old _ _ _ _ _ _ (le_refl _),extend_new,extend_new]
  split_ifs <;> simp
theorem jobs_extend (w:ℕ→Bool) (n:ℕ) (a p:Bool) :
    jobs (extend w n a) (n+1) p=jobs w n p+(if a=p then 1 else 0) := by
  rw [jobs_succ,jobs_extend_old _ _ _ _ _ (le_refl _),extend_new]
noncomputable def chooseL (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) : Bool :=
    if load x w n false≤load x w n true then false else true
noncomputable def chooseJ (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) : Bool :=
    if jobs w n false<jobs w n true then false else
      if jobs w n true<jobs w n false then true else chooseL x w n
noncomputable section
theorem chooseL_valid (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) :
    load x w n (chooseL x w n)≤load x w n (!(chooseL x w n)) := by
  unfold chooseL
  split_ifs with h
  · exact h
  · exact le_of_not_ge h
theorem chooseJ_count (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) :
    jobs w n (chooseJ x w n)≤jobs w n (!(chooseJ x w n)) := by
  unfold chooseJ
  split_ifs with h1 h2
  · exact le_of_lt h1
  · exact le_of_lt h2
  · cases chooseL x w n <;> simp <;> omega
theorem chooseJ_valid (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ)
    (h:jobs w n (!(chooseJ x w n))≤jobs w n (chooseJ x w n)) :
    load x w n (chooseJ x w n)≤load x w n (!(chooseJ x w n)) := by
  unfold chooseJ at h ⊢
  split_ifs at h ⊢
  · simp at h;omega
  · simp at h;omega
  · exact chooseL_valid x w n
theorem nonneg_extend (x:ℕ→ℝ) (n:ℕ) (hx:Nonnegative x n) : Nonnegative (extend x n 0) (n+1) := by
  intro i hi
  by_cases h:i=n
  · subst i;rw [extend_new]
  · rw [extend_old _ _ _ _ (by omega)]
    exact hx i (by omega)
theorem decreasing_extend (x:ℕ→ℝ) (n:ℕ) (hx:Nonnegative x n) (hd:Decreasing x n) :
    Decreasing (extend x n 0) (n+1) := by
  intro i j hij hj
  by_cases h:j=n
  · subst j
    rw [extend_new]
    exact nonneg_extend x n hx i (by omega)
  · rw [extend_old _ _ _ _ (by omega),extend_old _ _ _ _ (by omega)]
    exact hd i j hij (by omega)
theorem LPT_extend (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (h:LPT x w n) :
    LPT (extend x n 0) (extend w n (chooseL x w n)) (n+1) := by
  intro i hi
  by_cases he:i=n
  · subst i
    rw [extend_new,load_extend_old _ _ _ _ _ _ (le_refl _),load_extend_old _ _ _ _ _ _ (le_refl _)]
    exact chooseL_valid x w n
  · have hi':i<n:=by omega
    rw [extend_old _ _ _ _ hi',load_extend_old _ _ _ _ _ _ (by omega),load_extend_old _ _ _ _ _ _ (by omega)]
    exact h i hi'
theorem Justified_extend (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (h:Justified x w n) :
    Justified (extend x n 0) (extend w n (chooseJ x w n)) (n+1) := by
  intro i hi
  by_cases he:i=n
  · subst i
    rw [extend_new,jobs_extend_old _ _ _ _ _ (le_refl _),jobs_extend_old _ _ _ _ _ (le_refl _),
      load_extend_old _ _ _ _ _ _ (le_refl _),load_extend_old _ _ _ _ _ _ (le_refl _)]
    exact chooseJ_valid x w n
  · have hi':i<n:=by omega
    rw [extend_old _ _ _ _ hi',jobs_extend_old _ _ _ _ _ (by omega),jobs_extend_old _ _ _ _ _ (by omega),
      load_extend_old _ _ _ _ _ _ (by omega),load_extend_old _ _ _ _ _ _ (by omega)]
    exact h i hi'
theorem counts_extend (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (hn:n<8)
    (hc:∀ p,jobs w n p≤4) : ∀ p,jobs (extend w n (chooseJ x w n)) (n+1) p≤4 := by
  intro p
  rw [jobs_extend]
  have hsum:=jobs_split w n
  have hch:=chooseJ_count x w n
  have h1:=hc false
  have h2:=hc true
  cases hp:chooseJ x w n <;> cases p <;> simp [hp] at * <;> omega
theorem pad_steps (r n:ℕ) (x:ℕ→ℝ) (l j:ℕ→Bool) (hn:n+r=8)
    (hx:Nonnegative x n) (hd:Decreasing x n) (hl:LPT x l n) (hj:Justified x j n)
    (hc:∀ p,jobs j n p≤4) :
    ∃ x':ℕ→ℝ,∃ l' j':ℕ→Bool,Nonnegative x' 8∧Decreasing x' 8∧LPT x' l' 8∧Justified x' j' 8∧
      (∀ p,jobs j' 8 p=4)∧(∀ p,load x' l' 8 p=load x l n p)∧(∀ p,load x' j' 8 p=load x j n p) := by
  induction r generalizing n x l j with
  | zero =>
    have he:n=8:=by omega
    subst n
    have hs:=jobs_split j 8
    have h1:=hc false
    have h2:=hc true
    exact ⟨x,l,j,hx,hd,hl,hj,by intro p;cases p <;> omega,fun _=>rfl,fun _=>rfl⟩
  | succ r ih =>
    obtain ⟨x',l',j',hx',hd',hl',hj',hc',hloadL,hloadJ⟩:=
      ih (n+1) (extend x n 0) (extend l n (chooseL x l n)) (extend j n (chooseJ x j n))
        (by omega) (nonneg_extend x n hx) (decreasing_extend x n hx hd) (LPT_extend x l n hl)
        (Justified_extend x j n hj) (counts_extend x j n (by omega) hc)
    exact ⟨x',l',j',hx',hd',hl',hj',hc',fun p=>(hloadL p).trans (load_extend_zero x l n _ p),
      fun p=>(hloadJ p).trans (load_extend_zero x j n _ p)⟩

theorem all_makespan_from_eight (hsmall:∀ (x:ℕ→ℝ) (l j:ℕ→Bool),
    Nonnegative x 8→Decreasing x 8→LPT x l 8→Justified x j 8→(∀ p,jobs j 8 p=4)→
      high x l 8≤(11/10:ℝ)*high x j 8)
    (n:ℕ) (x:ℕ→ℝ) (l j:ℕ→Bool)
    (hx:Nonnegative x n) (hd:Decreasing x n) (hl:LPT x l n) (hj:Justified x j n) :
    high x l n≤(11/10:ℝ)*high x j n := by
  by_contra hn
  have hv:=lt_of_not_ge hn
  obtain ⟨k,hk,hk8,hc,hv'⟩:=critical_makespan_reduction x l j n hx hd hl hv
  obtain ⟨x',l',j',hx',hd',hl',hj',hc',hloadL,hloadJ⟩:=
    pad_steps (8-k) k x l j (by omega) (fun i hi=>hx i (by omega))
      (fun i a hia ha=>hd i a hia (by omega)) (fun i hi=>hl i (by omega))
      (fun i hi=>hj i (by omega)) hc
  have hh:=hsmall x' l' j' hx' hd' hl' hj' hc'
  unfold high at hh hv'
  rw [hloadL,hloadL,hloadJ,hloadJ] at hh
  exact (not_lt_of_ge hh) hv'
theorem all_minload_from_eight (hsmall:∀ (x:ℕ→ℝ) (l j:ℕ→Bool),
    Nonnegative x 8→Decreasing x 8→LPT x l 8→Justified x j 8→(∀ p,jobs j 8 p=4)→
      low x j 8≤(10/9:ℝ)*low x l 8)
    (n:ℕ) (x:ℕ→ℝ) (l j:ℕ→Bool)
    (hx:Nonnegative x n) (hd:Decreasing x n) (hl:LPT x l n) (hj:Justified x j n) :
    low x j n≤(10/9:ℝ)*low x l n := by
  by_contra hn
  have hv:=lt_of_not_ge hn
  obtain ⟨k,hk,hk8,hc,hv'⟩:=critical_minload_reduction x l j n hx hd hl hv
  obtain ⟨x',l',j',hx',hd',hl',hj',hc',hloadL,hloadJ⟩:=
    pad_steps (8-k) k x l j (by omega) (fun i hi=>hx i (by omega))
      (fun i a hia ha=>hd i a hia (by omega)) (fun i hi=>hl i (by omega))
      (fun i hi=>hj i (by omega)) hc
  have hh:=hsmall x' l' j' hx' hd' hl' hj' hc'
  unfold low at hh hv'
  rw [hloadL,hloadL,hloadJ,hloadJ] at hh
  exact (not_lt_of_ge hh) hv'
def flip (w:ℕ→Bool) : ℕ→Bool := fun i=> !(w i)
theorem load_flip (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (p:Bool) : load x (flip w) n p=load x w n (!p) := by
  unfold load flip
  apply Finset.sum_congr rfl
  intro i hi
  cases p <;> cases w i <;> rfl
theorem jobs_flip (w:ℕ→Bool) (n:ℕ) (p:Bool) : jobs (flip w) n p=jobs w n (!p) := by
  unfold jobs flip
  apply Finset.sum_congr rfl
  intro i hi
  cases p <;> cases w i <;> rfl
theorem LPT_flip (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (h:LPT x w n) : LPT x (flip w) n := by
  intro i hi
  simp only [load_flip,flip,Bool.not_not]
  exact h i hi
theorem Justified_flip (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (h:Justified x w n) : Justified x (flip w) n := by
  intro i hi
  simp only [load_flip,jobs_flip,flip,Bool.not_not]
  exact h i hi
def normalize (w:ℕ→Bool) : ℕ→Bool := if w 0 then flip w else w
theorem normalize_first (w:ℕ→Bool) : normalize w 0=false := by unfold normalize;split_ifs with h <;> simp_all [flip]
theorem normalize_LPT (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (h:LPT x w n) : LPT x (normalize w) n := by
  unfold normalize;split_ifs
  · exact LPT_flip x w n h
  · exact h
theorem normalize_justified (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (h:Justified x w n) : Justified x (normalize w) n := by
  unfold normalize;split_ifs
  · exact Justified_flip x w n h
  · exact h
theorem normalize_balanced (w:ℕ→Bool) (n k:ℕ) (h:∀ p,jobs w n p=k) : ∀ p,jobs (normalize w) n p=k := by
  intro p;unfold normalize;split_ifs
  · rw [jobs_flip];exact h _
  · exact h _
theorem normalize_high (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) : high x (normalize w) n=high x w n := by
  unfold normalize
  split_ifs
  · simp only [high,load_flip,Bool.not_false,Bool.not_true,max_comm]
  · rfl
theorem normalize_low (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) : low x (normalize w) n=low x w n := by
  unfold normalize
  split_ifs
  · simp only [low,load_flip,Bool.not_false,Bool.not_true,min_comm]
  · rfl
def scale (a:ℝ) (x:ℕ→ℝ) : ℕ→ℝ := fun i=>a*x i
theorem scale_load (a:ℝ) (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (p:Bool) :
    load (scale a x) w n p=a*load x w n p := by
  unfold load scale
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  split_ifs <;> simp
theorem scale_nonneg (a:ℝ) (x:ℕ→ℝ) (n:ℕ) (ha:0≤a) (h:Nonnegative x n) : Nonnegative (scale a x) n :=
    fun i hi=>mul_nonneg ha (h i hi)
theorem scale_decreasing (a:ℝ) (x:ℕ→ℝ) (n:ℕ) (ha:0≤a) (h:Decreasing x n) : Decreasing (scale a x) n :=
    fun i k hik hk=>mul_le_mul_of_nonneg_left (h i k hik hk) ha
theorem scale_LPT (a:ℝ) (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (ha:0≤a) (h:LPT x w n) : LPT (scale a x) w n := by
  intro i hi
  rw [scale_load,scale_load]
  exact mul_le_mul_of_nonneg_left (h i hi) ha
theorem scale_justified (a:ℝ) (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (ha:0≤a) (h:Justified x w n) : Justified (scale a x) w n := by
  intro i hi hc
  rw [scale_load,scale_load]
  exact mul_le_mul_of_nonneg_left (h i hi hc) ha
theorem scale_high (a:ℝ) (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (ha:0≤a) :
    high (scale a x) w n=a*high x w n := by
  unfold high
  rw [scale_load,scale_load,←mul_max_of_nonneg _ _ ha]
theorem scale_low (a:ℝ) (x:ℕ→ℝ) (w:ℕ→Bool) (n:ℕ) (ha:0≤a) :
    low (scale a x) w n=a*low x w n := by
  unfold low
  rw [scale_load,scale_load,←mul_min_of_nonneg _ _ ha]
theorem normalized_homogeneous (r s c:ℝ) (hr:0≤r) (hc:0≤c)
    (h:∀ a:ℝ,0<a→a*r≤1→a*s≤c) : s≤c*r := by
  by_cases he:r=0
  · subst r
    by_contra hn
    have hs:0<s:=by linarith
    have ha:0<(c+1)/s:=div_pos (by linarith) hs
    have hh:=h ((c+1)/s) ha (by simp)
    field_simp at hh
    linarith
  · have hp:0<r:=lt_of_le_of_ne hr (Ne.symm he)
    have ha:0<r⁻¹:=inv_pos.2 hp
    have hh:=h r⁻¹ ha (by rw [inv_mul_cancel₀ he])
    have hh':s≤c*r := by
      calc s=(r⁻¹*s)*r := by field_simp
        _≤c*r := mul_le_mul_of_nonneg_right hh hr
    exact hh'

def MakespanCertificate : Prop :=
  ∀ (x:ℕ→ℝ) (l j:ℕ→Bool) (r:Bool),Nonnegative x 8→Decreasing x 8→LPT x l 8→Justified x j 8→
    l 0=false→j 0=false→(∀ p,jobs j 8 p=4)→(∀ p,load x j 8 p≤1)→load x l 8 r≤(11/10:ℝ)
def MinloadCertificate : Prop :=
  ∀ (x:ℕ→ℝ) (l j:ℕ→Bool) (r:Bool) (t:ℝ),Nonnegative x 8→Decreasing x 8→LPT x l 8→Justified x j 8→
    l 0=false→j 0=false→(∀ p,jobs j 8 p=4)→0≤t→(∀ p,t≤load x j 8 p)→load x l 8 r≤1→t≤(10/9:ℝ)
theorem makespan_certificate_eight (hcert:MakespanCertificate) (x:ℕ→ℝ) (l j:ℕ→Bool)
    (hx:Nonnegative x 8) (hd:Decreasing x 8) (hl:LPT x l 8) (hj:Justified x j 8) (hc:∀ p,jobs j 8 p=4) :
    high x l 8≤(11/10:ℝ)*high x j 8 := by
  apply normalized_homogeneous (high x j 8) (high x l 8) _ (high_nonnegative x j 8 hx) (by norm_num)
  intro a ha hn
  let x':=scale a x
  let l':=normalize l
  let j':=normalize j
  have hxa:Nonnegative x' 8:=scale_nonneg a x 8 ha.le hx
  have hda:Decreasing x' 8:=scale_decreasing a x 8 ha.le hd
  have hla:LPT x' l' 8:=scale_LPT a x l' 8 ha.le (normalize_LPT x l 8 hl)
  have hja:Justified x' j' 8:=scale_justified a x j' 8 ha.le (normalize_justified x j 8 hj)
  have hnorm:∀ p,load x' j' 8 p≤1 := by
    intro p
    apply (load_le_high x' j' 8 p).trans
    dsimp [x',j']
    rw [scale_high _ _ _ _ ha.le,normalize_high]
    exact hn
  obtain ⟨r,hr⟩:=high_eq_player x' l' 8
  have hh:=hcert x' l' j' r hxa hda hla hja (normalize_first l) (normalize_first j) (normalize_balanced j 8 4 hc) hnorm
  rw [hr] at hh
  dsimp [x',l'] at hh
  rw [scale_high _ _ _ _ ha.le,normalize_high] at hh
  exact hh
theorem minload_certificate_eight (hcert:MinloadCertificate) (x:ℕ→ℝ) (l j:ℕ→Bool)
    (hx:Nonnegative x 8) (hd:Decreasing x 8) (hl:LPT x l 8) (hj:Justified x j 8) (hc:∀ p,jobs j 8 p=4) :
    low x j 8≤(10/9:ℝ)*low x l 8 := by
  apply normalized_homogeneous (low x l 8) (low x j 8) _ (low_nonnegative x l 8 hx) (by norm_num)
  intro a ha hn
  let x':=scale a x
  let l':=normalize l
  let j':=normalize j
  have hxa:Nonnegative x' 8:=scale_nonneg a x 8 ha.le hx
  have hda:Decreasing x' 8:=scale_decreasing a x 8 ha.le hd
  have hla:LPT x' l' 8:=scale_LPT a x l' 8 ha.le (normalize_LPT x l 8 hl)
  have hja:Justified x' j' 8:=scale_justified a x j' 8 ha.le (normalize_justified x j 8 hj)
  have hmin:∀ p,low x' j' 8≤load x' j' 8 p:=by intro p;cases p;exact min_le_left _ _;exact min_le_right _ _
  obtain ⟨r,hr⟩:=high_eq_player x' l' 8
  have hnorm:load x' l' 8 (!r)≤1 := by
    rw [player_complement_low x' l' 8 r hr]
    dsimp [x',l']
    rw [scale_low _ _ _ _ ha.le,normalize_low]
    exact hn
  have hh:=hcert x' l' j' (!r) (low x' j' 8) hxa hda hla hja (normalize_first l) (normalize_first j)
    (normalize_balanced j 8 4 hc) (low_nonnegative x' j' 8 hxa) hmin hnorm
  dsimp [x',j'] at hh
  rw [scale_low _ _ _ _ ha.le,normalize_low] at hh
  exact hh
theorem makespan_from_certificate (hcert:MakespanCertificate) (n:ℕ)
    (x:ℕ→ℝ) (l j:ℕ→Bool) (hx:Nonnegative x n) (hd:Decreasing x n) (hl:LPT x l n) (hj:Justified x j n) :
    high x l n≤(11/10:ℝ)*high x j n :=
  all_makespan_from_eight (makespan_certificate_eight hcert) n x l j hx hd hl hj
theorem minload_from_certificate (hcert:MinloadCertificate) (n:ℕ)
    (x:ℕ→ℝ) (l j:ℕ→Bool) (hx:Nonnegative x n) (hd:Decreasing x n) (hl:LPT x l n) (hj:Justified x j n) :
    low x j n≤(10/9:ℝ)*low x l n :=
  all_minload_from_eight (minload_certificate_eight hcert) n x l j hx hd hl hj
theorem weak_duality {I J:Type*} [Fintype I] [Fintype J] (A:I→J→ℝ) (b y:I→ℝ) (c x:J→ℝ)
    (hx:∀ j,0≤x j) (hy:∀ i,0≤y i)
    (hp:∀ i,∑ j:J,A i j*x j≤b i) (hd:∀ j,c j≤∑ i:I,y i*A i j) :
    ∑ j:J,c j*x j≤∑ i:I,y i*b i := by
  calc _≤∑ j:J,(∑ i:I,y i*A i j)*x j := Finset.sum_le_sum (fun j _=>mul_le_mul_of_nonneg_right (hd j) (hx j))
    _=∑ j:J,∑ i:I,y i*(A i j*x j) := by
      apply Finset.sum_congr rfl
      intro j _
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl (fun i _=>by ring)
    _=∑ i:I,∑ j:J,y i*(A i j*x j) := Finset.sum_comm
    _=∑ i:I,y i*(∑ j:J,A i j*x j) := by
      exact Finset.sum_congr rfl (fun i _=> (Finset.mul_sum ..).symm)
    _≤_ := Finset.sum_le_sum (fun i _=>mul_le_mul_of_nonneg_left (hp i) (hy i))
end
def exampleSize (i:ℕ) : ℝ := if i=0 then 7 else if i<4 then 3 else if i<6 then 2 else 0
def exampleL (i:ℕ) : Bool := decide (i=1∨i=2∨i=3)
def exampleJ (i:ℕ) : Bool := decide (i=1∨i=2∨i=4∨i=5)
theorem example_valid : Nonnegative exampleSize 6 ∧ Decreasing exampleSize 6 ∧
    LPT exampleSize exampleL 6 ∧ Justified exampleSize exampleJ 6 := by
  refine ⟨?_,?_,?_,?_⟩
  · intro i hi
    interval_cases i <;> norm_num [exampleSize]
  · intro i k hik hk
    have hi:i<6:=by omega
    interval_cases i <;> interval_cases k <;> norm_num [exampleSize] at *
  · intro i hi
    interval_cases i <;> norm_num [load,Finset.sum_range_succ,exampleSize,exampleL]
  · intro i hi hc
    interval_cases i <;> norm_num [load,jobs,Finset.sum_range_succ,exampleSize,exampleJ] at *
    exact (by decide : ¬({x∈Finset.range 3 | x=1∨x=2∨x=4∨x=5}.card≤{x∈Finset.range 3| ¬(x=1)∧¬(x=2)∧¬(x=4)∧¬(x=5)}.card)) hc
theorem example_loads : high exampleSize exampleL 6=11 ∧ low exampleSize exampleL 6=9 ∧
    high exampleSize exampleJ 6=10 ∧ low exampleSize exampleJ 6=10 := by
  norm_num [high,low,load,Finset.sum_range_succ,exampleSize,exampleL,exampleJ]
end ArslanTwo

#print axioms ArslanTwo.load_succ
#print axioms ArslanTwo.jobs_succ
#print axioms ArslanTwo.load_split
#print axioms ArslanTwo.jobs_split
#print axioms ArslanTwo.high_low_total
#print axioms ArslanTwo.load_le_high
#print axioms ArslanTwo.high_eq_player
#print axioms ArslanTwo.player_complement_low
#print axioms ArslanTwo.load_nonnegative
#print axioms ArslanTwo.load_mono
#print axioms ArslanTwo.high_mono
#print axioms ArslanTwo.low_mono
#print axioms ArslanTwo.low_nonnegative
#print axioms ArslanTwo.high_nonnegative
#print axioms ArslanTwo.low_le_high
#print axioms ArslanTwo.critical_job
#print axioms ArslanTwo.critical_prefix
#print axioms ArslanTwo.load_atleast_count
#print axioms ArslanTwo.count_bound
#print axioms ArslanTwo.critical_makespan_reduction
#print axioms ArslanTwo.critical_minload_reduction
#print axioms ArslanTwo.extend_old
#print axioms ArslanTwo.extend_new
#print axioms ArslanTwo.load_congr
#print axioms ArslanTwo.jobs_congr
#print axioms ArslanTwo.load_extend_old
#print axioms ArslanTwo.jobs_extend_old
#print axioms ArslanTwo.load_extend_zero
#print axioms ArslanTwo.jobs_extend
#print axioms ArslanTwo.chooseL_valid
#print axioms ArslanTwo.chooseJ_count
#print axioms ArslanTwo.chooseJ_valid
#print axioms ArslanTwo.nonneg_extend
#print axioms ArslanTwo.decreasing_extend
#print axioms ArslanTwo.LPT_extend
#print axioms ArslanTwo.Justified_extend
#print axioms ArslanTwo.counts_extend
#print axioms ArslanTwo.pad_steps
#print axioms ArslanTwo.all_makespan_from_eight
#print axioms ArslanTwo.all_minload_from_eight
#print axioms ArslanTwo.load_flip
#print axioms ArslanTwo.jobs_flip
#print axioms ArslanTwo.LPT_flip
#print axioms ArslanTwo.Justified_flip
#print axioms ArslanTwo.normalize_first
#print axioms ArslanTwo.normalize_LPT
#print axioms ArslanTwo.normalize_justified
#print axioms ArslanTwo.normalize_balanced
#print axioms ArslanTwo.normalize_high
#print axioms ArslanTwo.normalize_low
#print axioms ArslanTwo.scale_load
#print axioms ArslanTwo.scale_nonneg
#print axioms ArslanTwo.scale_decreasing
#print axioms ArslanTwo.scale_LPT
#print axioms ArslanTwo.scale_justified
#print axioms ArslanTwo.scale_high
#print axioms ArslanTwo.scale_low
#print axioms ArslanTwo.normalized_homogeneous
#print axioms ArslanTwo.makespan_certificate_eight
#print axioms ArslanTwo.minload_certificate_eight
#print axioms ArslanTwo.makespan_from_certificate
#print axioms ArslanTwo.minload_from_certificate
#print axioms ArslanTwo.weak_duality
#print axioms ArslanTwo.example_valid
#print axioms ArslanTwo.example_loads
