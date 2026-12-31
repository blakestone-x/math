import Mathlib.Tactic
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
namespace ArslanAllN

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def load (x : ℕ → ℝ) (w : ℕ → ι) (m : ℕ) (i : ι) : ℝ :=
  ∑ j ∈ Finset.range m, if w j = i then x j else 0

def jobs (w : ℕ → ι) (m : ℕ) (i : ι) : ℕ :=
  ∑ j ∈ Finset.range m, if w j = i then 1 else 0

def baseSuffix (b : ι → ℝ) (x : ℕ → ℝ) (w : ℕ → ι) (m : ℕ) (i : ι) : ℝ :=
  b i + load x w m i

def LPT (x : ℕ → ℝ) (w : ℕ → ι) (m : ℕ) : Prop :=
  ∀ j < m, ∀ i, load x w j (w j) ≤ load x w j i

def Justified (x : ℕ → ℝ) (w : ℕ → ι) (m : ℕ) : Prop :=
  ∀ j < m, ∀ i, jobs w j i ≤ jobs w j (w j) → load x w j (w j) ≤ load x w j i

theorem load_succ (x : ℕ → ℝ) (w : ℕ → ι) (m : ℕ) (i : ι) :
    load x w (m+1) i = load x w m i + (if w m = i then x m else 0) := by
  rw [load, Finset.sum_range_succ]; rfl

theorem jobs_succ (w : ℕ → ι) (m : ℕ) (i : ι) :
    jobs w (m+1) i = jobs w m i + (if w m = i then 1 else 0) := by
  rw [jobs, Finset.sum_range_succ]; rfl

theorem sum_jobs (w : ℕ → ι) (m : ℕ) :
    ∑ i, jobs w m i = m := by
  classical
  unfold jobs
  rw [Finset.sum_comm]
  simp

theorem sum_load (x : ℕ → ℝ) (w : ℕ → ι) (m : ℕ) :
    ∑ i, load x w m i = ∑ j ∈ Finset.range m, x j := by
  classical
  unfold load
  rw [Finset.sum_comm]
  simp

theorem load_ge_count (x : ℕ → ℝ) (w : ℕ → ι) (m : ℕ) (i : ι) (p : ℝ)
    (h : ∀ j < m, p ≤ x j) :
    (jobs w m i : ℝ) * p ≤ load x w m i := by
  unfold jobs load
  push_cast
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro j hj
  by_cases hji : w j = i
  · simpa [hji] using h j (Finset.mem_range.mp hj)
  · simp [hji]

theorem load_le_count (x : ℕ → ℝ) (w : ℕ → ι) (m : ℕ) (i : ι) (p : ℝ)
    (h : ∀ j < m, x j ≤ p) :
    load x w m i ≤ (jobs w m i : ℝ) * p := by
  unfold jobs load
  push_cast
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro j hj
  by_cases hji : w j = i
  · simpa [hji] using h j (Finset.mem_range.mp hj)
  · simp [hji]

theorem load_nonnegative (x : ℕ → ℝ) (w : ℕ → ι) (m : ℕ) (i : ι)
    (h : ∀ j < m, 0 ≤ x j) : 0 ≤ load x w m i := by
  simpa using load_ge_count x w m i 0 h

theorem load_zero_of_jobs_zero (x : ℕ → ℝ) (w : ℕ → ι) (m : ℕ) (i : ι)
    (h : jobs w m i = 0) : load x w m i = 0 := by
  unfold jobs at h
  unfold load
  apply Finset.sum_eq_zero
  intro j hj
  by_cases hji : w j = i
  · have hh := Finset.single_le_sum (fun a _ => Nat.zero_le (if w a = i then 1 else 0)) hj
    rw [h] at hh
    simp [hji] at hh
  · simp [hji]

-- Source justification at first strict nonminimum choice after a shared prefix.
theorem first_nonminimum_base (x : ℕ → ℝ) (w : ℕ → ι) (m : ℕ) (r s : ι) (a : ℝ)
    (ha : 0 ≤ a) (hlarge : ∀ j < m, a ≤ x j)
    (hmin : ∀ i, load x w m s ≤ load x w m i)
    (hstrict : load x w m s < load x w m r)
    (hjust : ∀ i, jobs w m i ≤ jobs w m r → load x w m r ≤ load x w m i) :
    ∀ i, 2*a ≤ load x w m i := by
  have hnonneg : 0 ≤ load x w m s :=
    load_nonnegative x w m s (fun j hj => ha.trans (hlarge j hj))
  have hr : 1 ≤ jobs w m r := by
    by_contra! hh
    have hz := load_zero_of_jobs_zero x w m r (by omega)
    linarith
  have hs : jobs w m r < jobs w m s := by
    by_contra! hh
    exact (not_le_of_gt hstrict) (hjust s hh)
  have hs2 : (2:ℝ) ≤ (jobs w m s:ℝ) := by exact_mod_cast (show 2 ≤ jobs w m s by omega)
  have hbase := load_ge_count x w m s a hlarge
  intro i
  calc
    2*a ≤ (jobs w m s:ℝ)*a := mul_le_mul_of_nonneg_right hs2 ha
    _ ≤ load x w m s := hbase
    _ ≤ load x w m i := hmin i


theorem residual_capacity (b : ι → ℝ) (x : ℕ → ℝ)
    (wl wj : ℕ → ι) (N : ℕ) (r : ι) (J L a p : ℝ)
    (hp : 0 < p) (hpa : p ≤ a)
    (hlower : ∀ j < N+1, p ≤ x j)
    (hupper : ∀ j < N+1, x j ≤ a)
    (hcrit : x N = p) (hr : wl N = r)
    (hbase : ∀ i, 2*a ≤ b i)
    (hJ : ∀ i, baseSuffix b x wj (N+1) i ≤ J)
    (hL : baseSuffix b x wl (N+1) r = L)
    (hmin : ∀ i, baseSuffix b x wl N r ≤ baseSuffix b x wl N i)
    (hgap : J < L) :
    ∃ K : ℕ, 2 ≤ K ∧ 2*a + (K:ℝ)*p ≤ J ∧ L-J ≤ ((K:ℝ)-1)*(a-p) := by
  classical
  let c : ι → ℕ := jobs wj (N+1)
  let k : ι → ℕ := jobs wl (N+1)
  obtain ⟨s, _, hs⟩ := Finset.exists_max_image Finset.univ c ⟨r, Finset.mem_univ r⟩
  let K := c s
  have hK : ∀ i, c i ≤ K := fun i => hs i (Finset.mem_univ i)
  have hc : ∀ i, b i + (c i : ℝ)*p ≤ J := by
    intro i
    have hh := load_ge_count x wj (N+1) i p hlower
    have hj := hJ i
    unfold baseSuffix at hj
    dsimp [c]
    linarith
  have hKJ : 2*a + (K:ℝ)*p ≤ J := by
    have hh := hc s
    have hb := hbase s
    dsimp [K]
    linarith
  have hKpos : 1 ≤ K := by
    by_contra! hh
    have hz : ∀ i, c i = 0 := fun i => by have := hK i; omega
    have hsum := sum_jobs wj (N+1)
    change (∑ i, c i) = N+1 at hsum
    simp [hz] at hsum
  have hLcrit : L = b r + load x wl N r + p := by
    unfold baseSuffix at hL
    rw [load_succ, hr, if_pos rfl, hcrit] at hL
    linarith
  have hkr_succ : k r = jobs wl N r + 1 := by
    unfold k
    rw [jobs_succ, hr, if_pos rfl]
  have hdiff : L-J ≤ ((K:ℝ)-1)*(a-p) := by
    by_cases hkr : k r ≤ c r
    · have hkK : k r ≤ K := hkr.trans (hK r)
      have hh := load_le_count x wl N r a (fun j hj => hupper j (by omega))
      have hpc : (k r : ℝ)*p ≤ (c r : ℝ)*p :=
        mul_le_mul_of_nonneg_right (by exact_mod_cast hkr) hp.le
      have hkc : (k r:ℝ) ≤ (K:ℝ) := by exact_mod_cast hkK
      have hkk : ((k r:ℝ)-1)*(a-p) ≤ ((K:ℝ)-1)*(a-p) :=
        mul_le_mul_of_nonneg_right (by linarith) (sub_nonneg.mpr hpa)
      have hc' := hc r
      have hkcast : (k r:ℝ) = (jobs wl N r:ℝ)+1 := by exact_mod_cast hkr_succ
      nlinarith
    · have hsmk := sum_jobs wl (N+1)
      have hsmc := sum_jobs wj (N+1)
      change (∑ i, k i)=N+1 at hsmk
      change (∑ i, c i)=N+1 at hsmc
      have hex : ∃ j, k j < c j := by
        by_contra! hh
        have hss : ∑ i, c i < ∑ i, k i := by
          apply Finset.sum_lt_sum (fun i _ => hh i)
          exact ⟨r,Finset.mem_univ r, Nat.lt_of_not_ge hkr⟩
        omega
      obtain ⟨j,hj⟩ := hex
      have hjne : j ≠ r := by
        intro hjr
        subst j
        omega
      have hkj : k j = jobs wl N j := by
        unfold k
        rw [jobs_succ, hr, if_neg (Ne.symm hjne), add_zero]
      have hminj := hmin j
      unfold baseSuffix at hminj
      have hlj := load_le_count x wl N j a (fun t ht => hupper t (by omega))
      have hjK : k j+1 ≤ K := (show k j+1 ≤ c j by omega).trans (hK j)
      have hpj : ((k j:ℝ)+1)*p ≤ (c j:ℝ)*p :=
        mul_le_mul_of_nonneg_right (by exact_mod_cast (show k j+1 ≤ c j by omega)) hp.le
      have hjcast : (k j:ℝ)+1 ≤ (K:ℝ) := by exact_mod_cast hjK
      have hgj : (k j:ℝ)*(a-p) ≤ ((K:ℝ)-1)*(a-p) :=
        mul_le_mul_of_nonneg_right (by linarith) (sub_nonneg.mpr hpa)
      have hcj := hc j
      rw [← hkj] at hlj
      nlinarith
  have hKtwo : 2 ≤ K := by
    by_contra! hh
    have he : K=1 := by omega
    rw [he] at hdiff
    norm_num at hdiff
    linarith
  exact ⟨K,hKtwo,hKJ,hdiff⟩

theorem scalar_sharp (n K : ℕ) (J L a p : ℝ)
    (hn : 2 ≤ n) (hK : 2 ≤ K) (hp : 0 < p) (hpa : p ≤ a)
    (hgap : J < L)
    (hcritical : (n:ℝ)*(L-J) ≤ ((n:ℝ)-1)*p)
    (hKJ : 2*a+(K:ℝ)*p ≤ J)
    (hcapacity : L-J ≤ ((K:ℝ)-1)*(a-p)) :
    (6*(n:ℝ)-2)*L ≤ (7*(n:ℝ)-3)*J := by
  have hn' : (2:ℝ) ≤ (n:ℝ) := by exact_mod_cast hn
  have hg : L-J ≤ p := by
    by_contra! hh
    have hm := mul_pos (show (0:ℝ)<(n:ℝ) by linarith) (show 0<L-J-p by linarith)
    nlinarith
  have hmain : 4*p+2*(L-J) ≤ J := by
    rcases (show K=2 ∨ K=3 ∨ 4≤K by omega) with hh|hh|hh
    · rw [hh] at hKJ hcapacity
      norm_num at hKJ hcapacity
      linarith
    · rw [hh] at hKJ hcapacity
      norm_num at hKJ hcapacity
      linarith
    · have h4 : (4:ℝ) ≤ (K:ℝ) := by exact_mod_cast hh
      have hh' := mul_le_mul_of_nonneg_right h4 hp.le
      linarith
  have hm := mul_le_mul_of_nonneg_left hmain (show 0≤(n:ℝ)-1 by linarith)
  nlinarith

theorem residual_critical_bound (b : ι → ℝ) (x : ℕ → ℝ)
    (wl wj : ℕ → ι) (N : ℕ) (r : ι) (J L p : ℝ)
    (hcrit : x N=p) (hr : wl N=r)
    (hL : baseSuffix b x wl (N+1) r=L)
    (hmin : ∀ i, baseSuffix b x wl N r ≤ baseSuffix b x wl N i)
    (hJ : ∀ i, baseSuffix b x wj (N+1) i≤J) :
    (Fintype.card ι:ℝ)*(L-J) ≤ ((Fintype.card ι:ℝ)-1)*p := by
  have hLcrit : baseSuffix b x wl N r = L-p := by
    unfold baseSuffix at hL ⊢
    rw [load_succ,hr,if_pos rfl,hcrit] at hL
    linarith
  have hsummin : (Fintype.card ι:ℝ)*(L-p) ≤ ∑ i, baseSuffix b x wl N i := by
    calc
      _ = ∑ _i : ι, (L-p) := by simp; ring
      _ ≤ _ := Finset.sum_le_sum (fun i _ => by rw [←hLcrit]; exact hmin i)
  have hsumJ : ∑ i, baseSuffix b x wj (N+1) i ≤ (Fintype.card ι:ℝ)*J := by
    calc
      _ ≤ ∑ _i : ι, J := Finset.sum_le_sum (fun i _ => hJ i)
      _ = _ := by simp
  unfold baseSuffix at hsummin hsumJ
  rw [Finset.sum_add_distrib, sum_load] at hsummin hsumJ
  rw [Finset.sum_range_succ,hcrit] at hsumJ
  nlinarith

-- Genuine arbitrary-player continuation theorem: after the shared first
-- nonminimum prefix, the last positive critical job witnesses the LPT load.
theorem critical_continuation_sharp (b : ι → ℝ) (x : ℕ → ℝ) (wl wj : ℕ → ι)
    (N : ℕ) (r : ι) (J L a p : ℝ)
    (hn : 2 ≤ Fintype.card ι)
    (hp : 0 < p) (hpa : p ≤ a)
    (hlower : ∀ j < N+1, p ≤ x j)
    (hupper : ∀ j < N+1, x j ≤ a)
    (hcrit : x N=p) (hr : wl N=r)
    (hbase : ∀ i, 2*a≤b i)
    (hJ : ∀ i, baseSuffix b x wj (N+1) i≤J)
    (hL : baseSuffix b x wl (N+1) r=L)
    (hmin : ∀ i, baseSuffix b x wl N r ≤ baseSuffix b x wl N i)
    (hgap : J < L) :
    (6*(Fintype.card ι:ℝ)-2)*L ≤ (7*(Fintype.card ι:ℝ)-3)*J := by
  obtain ⟨K,hK,hbudget,hcapacity⟩ :=
    residual_capacity b x wl wj N r J L a p hp hpa hlower hupper hcrit hr hbase hJ hL hmin hgap
  have hc := residual_critical_bound b x wl wj N r J L p hcrit hr hL hmin hJ
  exact scalar_sharp (Fintype.card ι) K J L a p hn hK hp hpa hgap hc hbudget hcapacity


theorem load_congr (x : ℕ → ℝ) (w v : ℕ → ι) (m : ℕ) (i : ι)
    (h : ∀ j<m, w j=v j) : load x w m i=load x v m i := by
  unfold load
  apply Finset.sum_congr rfl
  intro j hj
  rw [h j (Finset.mem_range.mp hj)]

theorem jobs_congr (w v : ℕ → ι) (m : ℕ) (i : ι)
    (h : ∀ j<m, w j=v j) : jobs w m i=jobs v m i := by
  unfold jobs
  apply Finset.sum_congr rfl
  intro j hj
  rw [h j (Finset.mem_range.mp hj)]

theorem LPT_prefix (x : ℕ → ℝ) (w : ℕ → ι) (m n : ℕ)
    (h : LPT x w n) (hm : m≤n) : LPT x w m :=
  fun j hj i => h j (hj.trans_le hm) i

theorem LPT_perm (x : ℕ → ℝ) (w v : ℕ → ι) (m : ℕ)
    (hw : LPT x w m) (hv : LPT x v m) :
    ∃ σ : ι ≃ ι, ∀ i, load x w m i=load x v m (σ i) := by
  classical
  induction m with
  | zero =>
    exact ⟨Equiv.refl ι,fun i => by simp [load]⟩
  | succ m ih =>
    obtain ⟨σ,hσ⟩ := ih (LPT_prefix x w m (m+1) hw (by omega))
      (LPT_prefix x v m (m+1) hv (by omega))
    let r := w m
    let s := v m
    have heq : load x v m (σ r)=load x v m s := by
      apply le_antisymm
      · rw [←hσ r,←show σ (σ.symm s)=s by simp,←hσ]
        exact hw m (by omega) (σ.symm s)
      · exact hv m (by omega) (σ r)
    let τ := σ.trans (Equiv.swap (σ r) s)
    have hτr : τ r=s := by simp [τ]
    have hτ : ∀ i, load x w m i = load x v m (τ i) := by
      intro i
      rw [hσ]
      change load x v m (σ i) = load x v m (Equiv.swap (σ r) s (σ i))
      rcases eq_or_ne (σ i) (σ r) with h|h
      · rw [h,Equiv.swap_apply_left,heq]
      · rcases eq_or_ne (σ i) s with h'|h'
        · rw [h',Equiv.swap_apply_right,heq]
        · rw [Equiv.swap_apply_of_ne_of_ne h h']
    refine ⟨τ,fun i => ?_⟩
    rw [load_succ,load_succ,hτ]
    by_cases hi : r=i
    · have he : s=τ i := by rw [←hi,hτr]
      simp [←show w m=r by rfl, ←show v m=s by rfl] at hi he
      rw [if_pos hi,if_pos he]
    · have he : s≠τ i := by
        intro heq'
        exact hi (τ.injective (hτr.trans heq'))
      change load x v m (τ i) + (if r=i then x m else 0) =
        load x v m (τ i)+(if s=τ i then x m else 0)
      rw [if_neg hi,if_neg he]

theorem extend_LPT [Nonempty ι] (x : ℕ → ℝ) (w : ℕ → ι) (m n : ℕ)
    (hm : m≤n) (hw : LPT x w m) :
    ∃ v : ℕ → ι, LPT x v n ∧ (∀ j<m, v j=w j) := by
  classical
  induction n with
  | zero =>
    have he : m=0 := by omega
    subst m
    exact ⟨w,hw,fun j hj => False.elim (Nat.not_lt_zero j hj)⟩
  | succ n ih =>
    by_cases he : m=n+1
    · subst m
      exact ⟨w,hw,fun j _ => rfl⟩
    · obtain ⟨v,hv,hvw⟩ := ih (by omega)
      obtain ⟨r,_,hr⟩ := Finset.exists_min_image Finset.univ (load x v n) Finset.univ_nonempty
      let u := Function.update v n r
      have hu : ∀ j<n, u j=v j := by
        intro j hj
        simp [u,Function.update_of_ne (Nat.ne_of_lt hj)]
      refine ⟨u,?_,fun j hj => (hu j (by omega)).trans (hvw j hj)⟩
      intro j hj i
      by_cases h : j=n
      · subst j
        have heq : u n=r := by simp [u]
        rw [heq,load_congr x u v n r hu,load_congr x u v n i hu]
        exact hr i (Finset.mem_univ i)
      · have hjn : j<n := by omega
        have huv : ∀ t<j,u t=v t := fun t ht => hu t (ht.trans hjn)
        rw [hu j hjn,load_congr x u v j (v j) huv,load_congr x u v j i huv]
        exact hv j hjn i

theorem load_add (x : ℕ → ℝ) (w : ℕ → ι) (m n : ℕ) (i : ι) :
    load x w (m+n) i = load x w m i +
      load (fun j => x (m+j)) (fun j => w (m+j)) n i := by
  unfold load
  rw [Finset.sum_range_add]

theorem jobs_add (w : ℕ → ι) (m n : ℕ) (i : ι) :
    jobs w (m+n) i = jobs w m i + jobs (fun j => w (m+j)) n i := by
  unfold jobs
  rw [Finset.sum_range_add]

def Nonnegative (x : ℕ → ℝ) (n : ℕ) : Prop := ∀ j<n, 0≤x j
def Decreasing (x : ℕ → ℝ) (n : ℕ) : Prop := ∀ j k, j≤k → k<n → x k≤x j

theorem load_mono (x : ℕ → ℝ) (w : ℕ → ι) (m n : ℕ) (i : ι)
    (hn : m≤n) (hx : Nonnegative x n) : load x w m i≤load x w n i := by
  unfold load
  apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hn)
  intro j hj _
  by_cases hij : w j=i
  · simpa [hij] using hx j (Finset.mem_range.mp hj)
  · simp [hij]

theorem critical_job (x : ℕ → ℝ) (w : ℕ → ι) (n : ℕ) (r : ι)
    (hx : Nonnegative x n) (hpos : 0<load x w n r) :
    ∃ j<n, w j=r ∧ 0<x j ∧ load x w (j+1) r=load x w n r := by
  classical
  let S := (Finset.range n).filter (fun i => w i=r ∧ 0<x i)
  have hS : S.Nonempty := by
    by_contra! h
    have he : S=∅ := h
    have hz : load x w n r=0 := by
      unfold load
      apply Finset.sum_eq_zero
      intro i hi
      by_cases hw : w i=r
      · have hnot : ¬ 0<x i := by
          intro hp
          have hm : i∈S := Finset.mem_filter.mpr ⟨hi,hw,hp⟩
          rw [he] at hm
          exact Finset.notMem_empty i hm
        simp [hw,show x i=0 by linarith [hx i (Finset.mem_range.mp hi)]]
      · simp [hw]
    linarith
  let j := S.max' hS
  have hjS : j∈S := Finset.max'_mem S hS
  obtain ⟨hj,hwr,hjp⟩ := Finset.mem_filter.mp hjS
  refine ⟨j,Finset.mem_range.mp hj,hwr,hjp,?_⟩
  apply le_antisymm
  · exact load_mono x w (j+1) n r (by have := Finset.mem_range.mp hj; omega) hx
  · unfold load
    have hle : j+1≤n := by have := Finset.mem_range.mp hj; omega
    apply le_of_eq
    symm
    apply Finset.sum_subset (Finset.range_mono hle)
    intro i hi hnoti
    by_cases hwi : w i=r
    · have hnotp : ¬0<x i := by
        intro hp
        have hiS : i∈S := Finset.mem_filter.mpr ⟨hi,hwi,hp⟩
        have hmax := Finset.le_max' S i hiS
        have hini : j + 1 ≤ i := by
          by_contra! hc
          exact hnoti (Finset.mem_range.mpr hc)
        omega
      simp [hwi,show x i=0 by linarith [hx i (Finset.mem_range.mp hi)]]
    · simp [hwi]


-- Actual source upper bound: every LPT final load is bounded against any
-- justified run's common upper bound, for arbitrary finite player type.
theorem all_player_makespan_upper (x : ℕ → ℝ) (wl wj : ℕ → ι) (n : ℕ) (J : ℝ)
    (hn : 2 ≤ Fintype.card ι) (hx : Nonnegative x n) (hd : Decreasing x n)
    (hl : LPT x wl n) (hj : Justified x wj n)
    (hcap : ∀ i, load x wj n i ≤ J) :
    ∀ r, (6*(Fintype.card ι:ℝ)-2)*load x wl n r ≤ (7*(Fintype.card ι:ℝ)-3)*J := by
  classical
  intro r
  let L := load x wl n r
  have hJnonneg : 0 ≤ J := (load_nonnegative x wj n r hx).trans (hcap r)
  have hnreal : (2:ℝ) ≤ (Fintype.card ι:ℝ) := by exact_mod_cast hn
  by_cases hgap : J < L
  · have hnot : ¬ LPT x wj n := by
      intro h
      obtain ⟨σ,hσ⟩ := LPT_perm x wl wj n hl h
      have hh := hcap (σ r)
      rw [←hσ] at hh
      exact (not_le_of_gt hgap) hh
    have hex : ∃ m, m<n ∧ ∃ s, load x wj m s < load x wj m (wj m) := by
      by_contra! h
      apply hnot
      intro j hj' i
      exact h j hj' i
    let m := Nat.find hex
    have hm := Nat.find_spec hex
    change m<n ∧ ∃ s,load x wj m s < load x wj m (wj m) at hm
    have hmLPT : LPT x wj m := by
      intro j hj' i
      by_contra! h
      exact (Nat.find_min' hex ⟨hj'.trans hm.1,i,h⟩).not_gt hj'
    haveI : Nonempty ι := ⟨r⟩
    obtain ⟨v,hv,hpre⟩ := extend_LPT x wj m n hm.1.le hmLPT
    obtain ⟨σ,hσ⟩ := LPT_perm x wl v n hl hv
    let R := σ r
    have hR : load x v n R=L := (hσ r).symm
    have hpos : 0<load x v n R := by rw [hR];linarith
    obtain ⟨t,ht,hvr,htpos,hRt⟩ := critical_job x v n R hx hpos
    have htL : load x v (t+1) R=L := hRt.trans hR
    have hmt : m≤t := by
      by_contra! hh
      have hcon := load_congr x v wj (t+1) R (fun q hq => hpre q (by omega))
      have hc := load_mono x wj (t+1) n R (by omega) hx
      rw [←hcon,htL] at hc
      exact (not_le_of_gt hgap) (hc.trans (hcap R))
    let N := t-m
    let b : ι → ℝ := load x wj m
    let y : ℕ → ℝ := fun j => x (m+j)
    let V : ℕ → ι := fun j => v (m+j)
    let W : ℕ → ι := fun j => wj (m+j)
    let a := x m
    let p := x t
    have hmN : m+N=t := by dsimp [N];omega
    have hmN1 : m+(N+1)=t+1 := by omega
    have hp : 0<p := htpos
    have hpa : p≤a := hd m t hmt ht
    have hlow : ∀ j<N+1,p≤y j := by
      intro j hq
      exact hd (m+j) t (by omega) ht
    have hupp : ∀ j<N+1,y j≤a := by
      intro j hq
      exact hd m (m+j) (by omega) (by omega)
    have hycrit : y N=p := by dsimp [y,p];rw [hmN]
    have hVcrit : V N=R := by dsimp [V];rw [hmN];exact hvr
    obtain ⟨s,_,hs⟩ := Finset.exists_min_image Finset.univ (load x wj m) Finset.univ_nonempty
    obtain ⟨s',hstrict⟩ := hm.2
    have hstr : load x wj m s < load x wj m (wj m) :=
      lt_of_le_of_lt (hs s' (Finset.mem_univ s')) hstrict
    have hbase : ∀ i, 2*a≤b i :=
      first_nonminimum_base x wj m (wj m) s a (hx m hm.1)
        (fun j hq => hd j m hq.le hm.1)
        (fun i => hs i (Finset.mem_univ i)) hstr (hj m hm.1)
    have hsplitJ : ∀ i, baseSuffix b y W (N+1) i≤J := by
      intro i
      change load x wj m i + load (fun j => x (m+j)) (fun j => wj (m+j)) (N+1) i≤J
      rw [←load_add,hmN1]
      exact (load_mono x wj (t+1) n i (by omega) hx).trans (hcap i)
    have hsplitV : ∀ j i, baseSuffix b y V j i=load x v (m+j) i := by
      intro j i
      change load x wj m i + load (fun j => x (m+j)) (fun j => v (m+j)) j i =
        load x v (m+j) i
      rw [←load_congr x v wj m i hpre,←load_add]
    have hsplitL : baseSuffix b y V (N+1) R=L := by
      rw [hsplitV,hmN1,htL]
    have hsplitMin : ∀ i, baseSuffix b y V N R≤baseSuffix b y V N i := by
      intro i
      rw [hsplitV,hsplitV,hmN,←hvr]
      exact hv t ht i
    exact critical_continuation_sharp b y V W N R J L a p hn hp hpa hlow hupp hycrit hVcrit
      hbase hsplitJ hsplitL hsplitMin hgap
  · have hle : L≤J := le_of_not_gt hgap
    change (6*(Fintype.card ι:ℝ)-2)*L ≤ (7*(Fintype.card ι:ℝ)-3)*J
    have hh := mul_le_mul_of_nonneg_left hle (show 0≤6*(Fintype.card ι:ℝ)-2 by linarith)
    have hh' := mul_nonneg (show 0≤(Fintype.card ι:ℝ)-1 by linarith) hJnonneg
    nlinarith


section Staircase

def stairJob (n t : ℕ) : ℝ :=
  if t<n-1 then 5*(n:ℝ)-3-t
  else if t<n+1 then 2*(n:ℝ)-1
  else if t<2*n then 3*(n:ℝ)-t
  else n

def stairJ (n : ℕ) (hn : 2≤n) (t : ℕ) : Fin n :=
  if h : t<n-1 then ⟨n-2-t,by omega⟩
  else if t<n+1 then ⟨n-1,by omega⟩
  else if h : t<2*n then ⟨t-(n+1),by omega⟩
  else ⟨n-1,by omega⟩

def stairL (n : ℕ) (hn : 2≤n) (t : ℕ) : Fin n :=
  if h : t<n-1 then ⟨n-2-t,by omega⟩
  else if t<n+2 then ⟨n-1,by omega⟩
  else if h : t<2*n+1 then ⟨t-(n+2),by omega⟩
  else ⟨n-1,by omega⟩

theorem stairJ_high_iff (n : ℕ) (hn : 2≤n) (i : Fin n) (hi : i.val<n-1) (t : ℕ) :
    stairJ n hn t=i ↔ t=n-2-i.val ∨ t=n+1+i.val := by
  unfold stairJ
  split_ifs <;> rw [Fin.ext_iff] <;> simp <;> omega

theorem stairL_high_iff (n : ℕ) (hn : 2≤n) (i : Fin n) (hi : i.val<n-1) (t : ℕ) :
    stairL n hn t=i ↔ t=n-2-i.val ∨ t=n+2+i.val := by
  unfold stairL
  split_ifs <;> rw [Fin.ext_iff] <;> simp <;> omega

def lowPlayer (n : ℕ) (hn : 2≤n) : Fin n := ⟨n-1,by omega⟩

theorem stairJ_low_iff (n : ℕ) (hn : 2≤n) (t : ℕ) (ht : t<2*n+2) :
    stairJ n hn t=lowPlayer n hn ↔ t=n-1 ∨ t=n ∨ t=2*n ∨ t=2*n+1 := by
  unfold stairJ lowPlayer
  split_ifs <;> rw [Fin.ext_iff] <;> simp <;> omega

theorem stairL_low_iff (n : ℕ) (hn : 2≤n) (t : ℕ) (ht : t<2*n+2) :
    stairL n hn t=lowPlayer n hn ↔ t=n-1 ∨ t=n ∨ t=n+1 ∨ t=2*n+1 := by
  unfold stairL lowPlayer
  split_ifs <;> rw [Fin.ext_iff] <;> simp <;> omega

theorem load_from_times (x : ℕ → ℝ) (w : ℕ → ι) (m : ℕ) (i : ι)
    (ts : Finset ℕ) (h : ∀ t<m, w t=i ↔ t∈ts) :
    load x w m i = ∑ t∈ts, if t<m then x t else 0 := by
  classical
  unfold load
  calc
    _ = ∑ j∈Finset.range m, ∑ t∈ts, if t=j then x t else 0 := by
      apply Finset.sum_congr rfl
      intro j hj
      simp [h j (Finset.mem_range.mp hj)]
    _ = _ := by rw [Finset.sum_comm];simp

theorem jobs_from_times (w : ℕ → ι) (m : ℕ) (i : ι)
    (ts : Finset ℕ) (h : ∀ t<m, w t=i ↔ t∈ts) :
    jobs w m i = ∑ t∈ts, if t<m then 1 else 0 := by
  classical
  unfold jobs
  calc
    _ = ∑ j∈Finset.range m, ∑ t∈ts, if t=j then (1:ℕ) else 0 := by
      apply Finset.sum_congr rfl
      intro j hj
      simp [h j (Finset.mem_range.mp hj)]
    _ = _ := by rw [Finset.sum_comm];simp

theorem stairJob_first (n : ℕ) (hn : 2≤n) (i : Fin n) (hi : i.val<n-1) :
    stairJob n (n-2-i.val) = 4*(n:ℝ)-1+i.val := by
  have hh : n-2-i.val<n-1 := by omega
  rw [stairJob,if_pos hh]
  have he : ((n-2-i.val:ℕ):ℝ) = (n:ℝ)-2-i.val := by
    push_cast [Nat.cast_sub (show 2≤n by omega), Nat.cast_sub (show i.val≤n-2 by omega)] <;> rfl
  linarith

theorem stairJob_J_second (n : ℕ) (hn : 2≤n) (i : Fin n) (hi : i.val<n-1) :
    stairJob n (n+1+i.val)=2*(n:ℝ)-1-i.val := by
  simp [stairJob,show ¬ n+1+i.val<n-1 by omega,show ¬ n+1+i.val<n+1 by omega,
    show n+1+i.val<2*n by omega]
  ring

theorem stairJob_L_second (n : ℕ) (hn : 2≤n) (i : Fin n) (hi : i.val<n-1) :
    stairJob n (n+2+i.val)=2*(n:ℝ)-2-i.val := by
  unfold stairJob
  rw [if_neg (by omega),if_neg (by omega)]
  split_ifs with h
  · push_cast;ring
  · have he : i.val=n-2 := by omega
    have hc : (i.val:ℝ)=(n:ℝ)-2 := by
      rw [he,Nat.cast_sub hn];norm_num
    linarith

theorem stairJ_high_load (n : ℕ) (hn : 2≤n) (i : Fin n) (hi : i.val<n-1) (m : ℕ) :
    load (stairJob n) (stairJ n hn) m i =
    (if n-2-i.val<m then 4*(n:ℝ)-1+i.val else 0) +
    (if n+1+i.val<m then 2*(n:ℝ)-1-i.val else 0) := by
  rw [load_from_times (stairJob n) (stairJ n hn) m i {n-2-i.val,n+1+i.val}
    (fun t _ => by rw [stairJ_high_iff n hn i hi];simp)]
  simp [Finset.sum_insert,show n-2-i.val≠n+1+i.val by omega,stairJob_first n hn i hi,
    stairJob_J_second n hn i hi]

theorem stairL_high_load (n : ℕ) (hn : 2≤n) (i : Fin n) (hi : i.val<n-1) (m : ℕ) :
    load (stairJob n) (stairL n hn) m i =
    (if n-2-i.val<m then 4*(n:ℝ)-1+i.val else 0) +
    (if n+2+i.val<m then 2*(n:ℝ)-2-i.val else 0) := by
  rw [load_from_times (stairJob n) (stairL n hn) m i {n-2-i.val,n+2+i.val}
    (fun t _ => by rw [stairL_high_iff n hn i hi];simp)]
  simp [Finset.sum_insert,show n-2-i.val≠n+2+i.val by omega,stairJob_first n hn i hi,
    stairJob_L_second n hn i hi]

theorem stairJ_high_jobs (n : ℕ) (hn : 2≤n) (i : Fin n) (hi : i.val<n-1) (m : ℕ) :
    jobs (stairJ n hn) m i =
    (if n-2-i.val<m then 1 else 0) + (if n+1+i.val<m then 1 else 0) := by
  rw [jobs_from_times (stairJ n hn) m i {n-2-i.val,n+1+i.val}
    (fun t _ => by rw [stairJ_high_iff n hn i hi];simp)]
  rw [Finset.sum_insert (by simp <;> omega),Finset.sum_singleton]

theorem stairJob_nminus (n : ℕ) (hn : 2≤n) : stairJob n (n-1)=2*(n:ℝ)-1 := by
  unfold stairJob; rw [if_neg (by omega),if_pos (by omega)]
theorem stairJob_n (n : ℕ) (hn : 2≤n) : stairJob n n=2*(n:ℝ)-1 := by
  unfold stairJob; rw [if_neg (by omega),if_pos (by omega)]
theorem stairJob_nplus (n : ℕ) (hn : 2≤n) : stairJob n (n+1)=2*(n:ℝ)-1 := by
  unfold stairJob; rw [if_neg (by omega),if_neg (by omega),if_pos (by omega)];push_cast;ring
theorem stairJob_twice (n : ℕ) (hn : 2≤n) : stairJob n (2*n)=n := by
  unfold stairJob;rw [if_neg (by omega),if_neg (by omega),if_neg (by omega)]
theorem stairJob_twiceplus (n : ℕ) (hn : 2≤n) : stairJob n (2*n+1)=n := by
  unfold stairJob;rw [if_neg (by omega),if_neg (by omega),if_neg (by omega)]

theorem stairJ_low_load (n : ℕ) (hn : 2≤n) (m : ℕ) (hm : m≤2*n+2) :
    load (stairJob n) (stairJ n hn) m (lowPlayer n hn) =
    (if n-1<m then 2*(n:ℝ)-1 else 0) +
    (if n<m then 2*(n:ℝ)-1 else 0) +
    (if 2*n<m then (n:ℝ) else 0) + (if 2*n+1<m then (n:ℝ) else 0) := by
  rw [load_from_times (stairJob n) (stairJ n hn) m (lowPlayer n hn) {n-1,n,2*n,2*n+1}
    (fun t ht => by rw [stairJ_low_iff n hn t (by omega)];simp)]
  rw [Finset.sum_insert (by simp <;> omega),Finset.sum_insert (by simp <;> omega),
    Finset.sum_insert (by simp <;> omega),Finset.sum_singleton]
  rw [stairJob_nminus n hn,stairJob_n n hn,stairJob_twice n hn,stairJob_twiceplus n hn]
  ring

theorem stairL_low_load (n : ℕ) (hn : 2≤n) (m : ℕ) (hm : m≤2*n+2) :
    load (stairJob n) (stairL n hn) m (lowPlayer n hn) =
    (if n-1<m then 2*(n:ℝ)-1 else 0) +
    (if n<m then 2*(n:ℝ)-1 else 0) +
    (if n+1<m then 2*(n:ℝ)-1 else 0) + (if 2*n+1<m then (n:ℝ) else 0) := by
  rw [load_from_times (stairJob n) (stairL n hn) m (lowPlayer n hn) {n-1,n,n+1,2*n+1}
    (fun t ht => by rw [stairL_low_iff n hn t (by omega)];simp)]
  rw [Finset.sum_insert (by simp <;> omega),Finset.sum_insert (by simp <;> omega),
    Finset.sum_insert (by simp <;> omega),Finset.sum_singleton]
  rw [stairJob_nminus n hn,stairJob_n n hn,stairJob_nplus n hn,stairJob_twiceplus n hn]
  ring

theorem stairJ_low_jobs (n : ℕ) (hn : 2≤n) (m : ℕ) (hm : m≤2*n+2) :
    jobs (stairJ n hn) m (lowPlayer n hn) =
    (if n-1<m then 1 else 0) + (if n<m then 1 else 0) +
    (if 2*n<m then 1 else 0) + (if 2*n+1<m then 1 else 0) := by
  rw [jobs_from_times (stairJ n hn) m (lowPlayer n hn) {n-1,n,2*n,2*n+1}
    (fun t ht => by rw [stairJ_low_iff n hn t (by omega)];simp)]
  rw [Finset.sum_insert (by simp <;> omega),Finset.sum_insert (by simp <;> omega),
    Finset.sum_insert (by simp <;> omega),Finset.sum_singleton]
  omega


theorem stair_positive (n : ℕ) (hn : 2≤n) : ∀ t<2*n+2, 0<stairJob n t := by
  intro t ht
  unfold stairJob
  have hnreal : (2:ℝ)≤(n:ℝ) := by exact_mod_cast hn
  split_ifs with h₁ h₂ h₃
  · have h : (t:ℝ)+2≤(n:ℝ) := by exact_mod_cast (show t+2≤n by omega)
    linarith
  · linarith
  · have h : (t:ℝ)<2*(n:ℝ) := by exact_mod_cast h₃
    linarith
  · linarith

theorem stair_decreasing (n : ℕ) (hn : 2≤n) : Decreasing (stairJob n) (2*n+2) := by
  intro j k hjk hk
  have hnreal : (2:ℝ)≤(n:ℝ) := by exact_mod_cast hn
  have hjkr : (j:ℝ)≤(k:ℝ) := by exact_mod_cast hjk
  have h₁ : j < n-1 → (j:ℝ)+2≤(n:ℝ) := by
    intro hh
    exact_mod_cast (show j+2≤n by omega)
  have h₂ : ¬ k<n+1 → (n:ℝ)+1≤(k:ℝ) := by
    intro hh
    exact_mod_cast (show n+1≤k by omega)
  have h₃ : j<2*n → (j:ℝ)<2*(n:ℝ) := by
    intro hh
    exact_mod_cast hh
  unfold stairJob
  split_ifs
  all_goals
    first
    | omega
    | (try have hj' := h₁ (by assumption)
       try have hk' := h₂ (by assumption)
       try have hj'' := h₃ (by assumption)
       linarith)

theorem player_is_low (n : ℕ) (hn : 2≤n) (i : Fin n) (h : ¬ i.val<n-1) :
    i=lowPlayer n hn := by
  apply Fin.ext
  unfold lowPlayer
  simp
  omega

theorem stair_LPT (n : ℕ) (hn : 2≤n) : LPT (stairJob n) (stairL n hn) (2*n+2) := by
  intro t ht i
  let r := stairL n hn t
  change load (stairJob n) (stairL n hn) t r ≤ load (stairJob n) (stairL n hn) t i
  have hnreal : (2:ℝ)≤(n:ℝ) := by exact_mod_cast hn
  have hnon : ∀ j<2*n+2, 0≤stairJob n j := fun j hj => (stair_positive n hn j hj).le
  by_cases hr : r.val<n-1
  · have hrreal : (r.val:ℝ)+2≤(n:ℝ) := by exact_mod_cast (show r.val+2≤n by omega)
    have hx : t=n-2-r.val ∨ t=n+2+r.val := (stairL_high_iff n hn r hr t).mp rfl
    rcases hx with hx|hx
    · rw [stairL_high_load n hn r hr]
      rw [if_neg (by omega),if_neg (by omega),add_zero]
      exact load_nonnegative (stairJob n) (stairL n hn) t i (fun j hj=>hnon j (hj.trans ht))
    · rw [stairL_high_load n hn r hr,if_pos (by omega),if_neg (by omega),add_zero]
      by_cases hi : i.val<n-1
      · have hireal : (i.val:ℝ)+2≤(n:ℝ) := by exact_mod_cast (show i.val+2≤n by omega)
        have hinon : 0≤(i.val:ℝ) := by positivity
        rw [stairL_high_load n hn i hi,if_pos (by omega)]
        split_ifs with h
        · linarith
        · have he : (r.val:ℝ)≤(i.val:ℝ) := by exact_mod_cast (show r.val ≤ i.val by omega)
          linarith
      · rw [player_is_low n hn i hi,stairL_low_load n hn t ht.le]
        rw [if_pos (by omega),if_pos (by omega),if_pos (by omega),if_neg (by omega)]
        linarith
  · have hrlow := player_is_low n hn r hr
    have hx : t=n-1 ∨ t=n ∨ t=n+1 ∨ t=2*n+1 :=
      (stairL_low_iff n hn t ht).mp hrlow
    rw [hrlow]
    by_cases hi : i.val<n-1
    · have hireal : (i.val:ℝ)+2≤(n:ℝ) := by exact_mod_cast (show i.val+2≤n by omega)
      have hinon : 0≤(i.val:ℝ) := by positivity
      rw [stairL_low_load n hn t ht.le,stairL_high_load n hn i hi]
      rcases hx with hx|hx|hx|hx <;> split_ifs <;> first | omega | linarith
    · rw [player_is_low n hn i hi]

theorem stair_justified (n : ℕ) (hn : 2≤n) :
    Justified (stairJob n) (stairJ n hn) (2*n+2) := by
  intro t ht i hjobs
  let r := stairJ n hn t
  change jobs (stairJ n hn) t i≤jobs (stairJ n hn) t r at hjobs
  change load (stairJob n) (stairJ n hn) t r≤load (stairJob n) (stairJ n hn) t i
  have hnreal : (2:ℝ)≤(n:ℝ) := by exact_mod_cast hn
  have hnon : ∀ j<2*n+2, 0≤stairJob n j := fun j hj => (stair_positive n hn j hj).le
  by_cases hr : r.val<n-1
  · have hrreal : (r.val:ℝ)+2≤(n:ℝ) := by exact_mod_cast (show r.val+2≤n by omega)
    have hx : t=n-2-r.val ∨ t=n+1+r.val := (stairJ_high_iff n hn r hr t).mp rfl
    rcases hx with hx|hx
    · rw [stairJ_high_load n hn r hr,if_neg (by omega),if_neg (by omega),add_zero]
      exact load_nonnegative (stairJob n) (stairJ n hn) t i (fun j hj=>hnon j (hj.trans ht))
    · rw [stairJ_high_load n hn r hr,if_pos (by omega),if_neg (by omega),add_zero]
      rw [stairJ_high_jobs n hn r hr,if_pos (by omega),if_neg (by omega),add_zero] at hjobs
      by_cases hi : i.val<n-1
      · rw [stairJ_high_jobs n hn i hi,if_pos (by omega)] at hjobs
        have hbare : ¬ n+1+i.val<t := by
          by_contra! hh
          rw [if_pos hh] at hjobs
          omega
        rw [stairJ_high_load n hn i hi,if_pos (by omega),if_neg hbare,add_zero]
        have he : (r.val:ℝ)≤(i.val:ℝ) := by exact_mod_cast (show r.val ≤ i.val by omega)
        linarith
      · rw [player_is_low n hn i hi,stairJ_low_jobs n hn t ht.le,
          if_pos (by omega),if_pos (by omega),if_neg (by omega),if_neg (by omega)] at hjobs
        omega
  · have hrlow := player_is_low n hn r hr
    have hx : t=n-1 ∨ t=n ∨ t=2*n ∨ t=2*n+1 :=
      (stairJ_low_iff n hn t ht).mp hrlow
    rw [hrlow]
    by_cases hi : i.val<n-1
    · have hireal : (i.val:ℝ)+2≤(n:ℝ) := by exact_mod_cast (show i.val+2≤n by omega)
      have hinon : 0≤(i.val:ℝ) := by positivity
      rw [stairJ_low_load n hn t ht.le,stairJ_high_load n hn i hi]
      rcases hx with hx|hx|hx|hx <;> split_ifs <;> first | omega | linarith
    · rw [player_is_low n hn i hi]

theorem staircase_attains (n : ℕ) (hn : 2≤n) :
    (∀ j<2*n+2, 0<stairJob n j) ∧
    Decreasing (stairJob n) (2*n+2) ∧
    LPT (stairJob n) (stairL n hn) (2*n+2) ∧
    Justified (stairJob n) (stairJ n hn) (2*n+2) ∧
    (∀ i, load (stairJob n) (stairJ n hn) (2*n+2) i=6*(n:ℝ)-2) ∧
    (∀ i, load (stairJob n) (stairL n hn) (2*n+2) i≤7*(n:ℝ)-3) ∧
    load (stairJob n) (stairL n hn) (2*n+2) (lowPlayer n hn)=7*(n:ℝ)-3 := by
  have hnreal : (2:ℝ)≤(n:ℝ) := by exact_mod_cast hn
  refine ⟨stair_positive n hn,stair_decreasing n hn,stair_LPT n hn,stair_justified n hn,?_,?_,?_⟩
  · intro i
    by_cases hi : i.val<n-1
    · rw [stairJ_high_load n hn i hi,if_pos (by omega),if_pos (by omega)]
      ring
    · rw [player_is_low n hn i hi,stairJ_low_load n hn (2*n+2) (le_refl _),
        if_pos (by omega),if_pos (by omega),if_pos (by omega),if_pos (by omega)]
      ring
  · intro i
    by_cases hi : i.val<n-1
    · rw [stairL_high_load n hn i hi,if_pos (by omega),if_pos (by omega)]
      linarith
    · rw [player_is_low n hn i hi,stairL_low_load n hn (2*n+2) (le_refl _),
        if_pos (by omega),if_pos (by omega),if_pos (by omega),if_pos (by omega)]
      linarith
  · rw [stairL_low_load n hn (2*n+2) (le_refl _),if_pos (by omega),if_pos (by omega),
      if_pos (by omega),if_pos (by omega)]
    ring


theorem stair_integer (n : ℕ) (hn : 2≤n) (t : ℕ) (ht : t<2*n+2) :
    ∃ z : ℤ, 0<z ∧ stairJob n t=(z:ℝ) := by
  let z : ℤ := if t<n-1 then 5*(n:ℤ)-3-t
    else if t<n+1 then 2*(n:ℤ)-1
    else if t<2*n then 3*(n:ℤ)-t else n
  have hz : stairJob n t=(z:ℝ) := by
    unfold z stairJob
    split_ifs <;> push_cast <;> rfl
  refine ⟨z,?_,hz⟩
  have hp := stair_positive n hn t ht
  rw [hz] at hp
  exact_mod_cast hp

-- Universal comparator constant, stated directly in the finite schedule model.
def UniversalFactor (n : ℕ) (C : ℝ) : Prop :=
  ∀ (m : ℕ) (x : ℕ → ℝ) (wl wj : ℕ → Fin n) (J : ℝ),
    Nonnegative x m → Decreasing x m → LPT x wl m → Justified x wj m →
    (∀ i, load x wj m i ≤ J) → ∀ r, load x wl m r ≤ C*J

theorem exact_sharp_factor (n : ℕ) (hn : 2≤n) (C : ℝ) :
    UniversalFactor n C ↔ (7*(n:ℝ)-3)/(6*(n:ℝ)-2) ≤ C := by
  have hnreal : (2:ℝ)≤(n:ℝ) := by exact_mod_cast hn
  have hden : 0<6*(n:ℝ)-2 := by linarith
  constructor
  · intro h
    obtain ⟨hp,hd,hl,hj,hJ,_,hL⟩ := staircase_attains n hn
    have hbound := h (2*n+2) (stairJob n) (stairL n hn) (stairJ n hn) (6*(n:ℝ)-2)
      (fun j h => (hp j h).le) hd hl hj (fun i => (hJ i).le) (lowPlayer n hn)
    rw [hL] at hbound
    exact (div_le_iff₀ hden).mpr hbound
  · intro h m x wl wj J hx hd hl hj hcap r
    have hbound := all_player_makespan_upper x wl wj m J (by simpa using hn) hx hd hl hj hcap r
    rw [Fintype.card_fin] at hbound
    have hJ : 0≤J := (load_nonnegative x wj m r hx).trans (hcap r)
    calc
      _ ≤ ((7*(n:ℝ)-3)*J)/(6*(n:ℝ)-2) := (le_div_iff₀ hden).mpr (by linarith)
      _ = ((7*(n:ℝ)-3)/(6*(n:ℝ)-2))*J := by ring
      _ ≤ C*J := mul_le_mul_of_nonneg_right h hJ

end Staircase
end ArslanAllN

#print axioms ArslanAllN.load
#print axioms ArslanAllN.jobs
#print axioms ArslanAllN.baseSuffix
#print axioms ArslanAllN.LPT
#print axioms ArslanAllN.Justified
#print axioms ArslanAllN.load_succ
#print axioms ArslanAllN.jobs_succ
#print axioms ArslanAllN.sum_jobs
#print axioms ArslanAllN.sum_load
#print axioms ArslanAllN.load_ge_count
#print axioms ArslanAllN.load_le_count
#print axioms ArslanAllN.load_nonnegative
#print axioms ArslanAllN.load_zero_of_jobs_zero
#print axioms ArslanAllN.first_nonminimum_base
#print axioms ArslanAllN.residual_capacity
#print axioms ArslanAllN.scalar_sharp
#print axioms ArslanAllN.residual_critical_bound
#print axioms ArslanAllN.critical_continuation_sharp
#print axioms ArslanAllN.load_congr
#print axioms ArslanAllN.jobs_congr
#print axioms ArslanAllN.LPT_prefix
#print axioms ArslanAllN.LPT_perm
#print axioms ArslanAllN.extend_LPT
#print axioms ArslanAllN.load_add
#print axioms ArslanAllN.jobs_add
#print axioms ArslanAllN.Nonnegative
#print axioms ArslanAllN.Decreasing
#print axioms ArslanAllN.load_mono
#print axioms ArslanAllN.critical_job
#print axioms ArslanAllN.all_player_makespan_upper
#print axioms ArslanAllN.stairJob
#print axioms ArslanAllN.stairJ
#print axioms ArslanAllN.stairL
#print axioms ArslanAllN.stairJ_high_iff
#print axioms ArslanAllN.stairL_high_iff
#print axioms ArslanAllN.lowPlayer
#print axioms ArslanAllN.stairJ_low_iff
#print axioms ArslanAllN.stairL_low_iff
#print axioms ArslanAllN.load_from_times
#print axioms ArslanAllN.jobs_from_times
#print axioms ArslanAllN.stairJob_first
#print axioms ArslanAllN.stairJob_J_second
#print axioms ArslanAllN.stairJob_L_second
#print axioms ArslanAllN.stairJ_high_load
#print axioms ArslanAllN.stairL_high_load
#print axioms ArslanAllN.stairJ_high_jobs
#print axioms ArslanAllN.stairJob_nminus
#print axioms ArslanAllN.stairJob_n
#print axioms ArslanAllN.stairJob_nplus
#print axioms ArslanAllN.stairJob_twice
#print axioms ArslanAllN.stairJob_twiceplus
#print axioms ArslanAllN.stairJ_low_load
#print axioms ArslanAllN.stairL_low_load
#print axioms ArslanAllN.stairJ_low_jobs
#print axioms ArslanAllN.stair_positive
#print axioms ArslanAllN.stair_decreasing
#print axioms ArslanAllN.player_is_low
#print axioms ArslanAllN.stair_LPT
#print axioms ArslanAllN.stair_justified
#print axioms ArslanAllN.staircase_attains
#print axioms ArslanAllN.stair_integer
#print axioms ArslanAllN.UniversalFactor
#print axioms ArslanAllN.exact_sharp_factor
