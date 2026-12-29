import Mathlib.Tactic
namespace TriangleGreedy
open BigOperators
def T : ℕ → ℕ
| 0 => 0
| s+1 => T s+s+1
def V (s : ℕ) : ℕ := 2^s-1
def budget (xs : List ℕ) : ℕ := (xs.map T).sum
def score (xs : List ℕ) : ℕ := (xs.map V).sum
theorem twice_T (s : ℕ) : 2*T s=s*(s+1) := by
  induction s with
  | zero => rfl
  | succ s ih =>
    rw [T]
    nlinarith
theorem T_pos (s : ℕ) (hs : 0<s) : 0<T s := by
  cases s with
  | zero => omega
  | succ s => simp [T]
theorem T_mono : StrictMono T := by
  apply strictMono_nat_of_lt_succ
  intro s
  simp [T]
theorem V_cast (s : ℕ) : (V s:ℝ)=(2:ℝ)^s-1 := by
  unfold V
  rw [Nat.cast_sub]
  · simp
  · exact Nat.one_le_pow s 2 (by decide)
theorem T_cast (s : ℕ) : (T s:ℝ)=s*(s+1)/2 := by
  have h : (2:ℝ)*(T s:ℝ)=(s:ℝ)*((s:ℝ)+1) := by exact_mod_cast twice_T s
  linarith
noncomputable def density (s : ℕ) : ℝ := (V s:ℝ)/(T s:ℝ)
theorem density_step (s : ℕ) (hs : 1≤s) : density s≤density (s+1) := by
  unfold density
  have hT : 0<(T s:ℝ) := by exact_mod_cast T_pos s (by omega)
  have hT' : 0<(T (s+1):ℝ) := by exact_mod_cast T_pos (s+1) (by omega)
  apply (div_le_div_iff₀ hT hT').2
  rw [V_cast,V_cast,T_cast,T_cast,pow_succ]
  push_cast
  by_cases h : s=1
  · subst s; norm_num
  · have hsr : (2:ℝ)≤s := by exact_mod_cast (show 2≤s by omega)
    have hbase : 0≤(2:ℝ)^s*(s-2) := mul_nonneg (by positivity) (by linarith)
    have hfac : 0≤((s:ℝ)+1)*((2:ℝ)^s*(s-2)+2) := by positivity
    nlinarith
theorem density_mono (a b : ℕ) (ha : 1≤a) (hab : a≤b) : density a≤density b := by
  induction b,hab using Nat.le_induction with
  | base => rfl
  | succ b hb ih => exact ih.trans (density_step b (ha.trans hb))
theorem score_bound (s : ℕ) (_hs : 1≤s) (xs : List ℕ)
    (h : ∀ x∈xs, 1≤x ∧ x≤s) :
    (score xs:ℝ)≤density s*(budget xs:ℝ) := by
  induction xs with
  | nil => simp [score,budget]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : 0<(T x:ℝ) := by exact_mod_cast T_pos x (by omega)
    have hd := density_mono x s hx.1 hx.2
    unfold density at hd
    have he := (div_le_iff₀ ht).mp hd
    have hm := ih (fun y hy => h y (by simp [hy]))
    simp only [score,budget,List.map_cons,List.sum_cons,Nat.cast_add] at *
    change (V x:ℝ)≤density s*(T x:ℝ) at he
    rw [mul_add]
    exact add_le_add he hm
theorem T_succ (s : ℕ) : T (s+1)=T s+s+1 := rfl
theorem T_gt (s : ℕ) (hs : 2≤s) : s<T s := by
  have h := twice_T s
  nlinarith
theorem budget_ge_item (xs : List ℕ) (x : ℕ) (hx : x∈xs) : T x≤budget xs := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    rcases List.mem_cons.mp hx with h|h
    · subst y; simp [budget]
    · have H := ih h
      simp [budget] at H ⊢
      omega
theorem items_le_largest (s j : ℕ) (xs : List ℕ) (hb : budget xs=j)
    (hj : j<T (s+1)) : ∀ x∈xs, x≤s := by
  intro x hx
  by_contra! h
  have h' := T_mono.monotone (show s+1≤x by omega)
  have h'' := budget_ge_item xs x hx
  omega
theorem large_omit_score (s j : ℕ) (xs : List ℕ) (hs : 5≤s)
    (hj : j<T (s+1)) (hb : budget xs=j)
    (hp : ∀ x∈xs, 1≤x) (ho : s∉xs) :
    score xs<V s := by
  have hout : ∀ x∈xs, 1≤x ∧ x≤s-1 := by
    intro x hx
    have hh := items_le_largest s j xs hb hj x hx
    have hne : x≠s := fun h=>ho (h ▸ hx)
    exact ⟨hp x hx,by omega⟩
  have hbound := score_bound (s-1) (by omega) xs hout
  have hbudget : j≤2*T (s-1) := by
    have h1 := twice_T s
    have h2 := twice_T (s-1)
    rw [T_succ] at hj
    have hs' : s-1+1=s := by omega
    rw [hs'] at h2
    have hJ : j≤T s+s := by omega
    have hsR : (5:ℝ)≤s := by exact_mod_cast hs
    have h1R := T_cast s
    have h2R := T_cast (s-1)
    rw [Nat.cast_sub (by omega : 1≤s)] at h2R
    push_cast at h2R
    have hJR : (j:ℝ)≤(T s:ℝ)+s := by exact_mod_cast hJ
    have H : (j:ℝ)≤2*(T (s-1):ℝ) := by
      nlinarith [mul_nonneg (show (0:ℝ)≤s by positivity) (sub_nonneg.mpr hsR)]
    exact_mod_cast H
  have hT : 0<(T (s-1):ℝ) := by exact_mod_cast T_pos (s-1) (by omega)
  have hD : 0≤density (s-1) := by unfold density; positivity
  rw [hb] at hbound
  have hB : (j:ℝ)≤2*(T (s-1):ℝ) := by exact_mod_cast hbudget
  have hc := hbound.trans (mul_le_mul_of_nonneg_left hB hD)
  have hcancel : density (s-1)*(2*(T (s-1):ℝ))=2*(V (s-1):ℝ) := by
    unfold density
    field_simp
  rw [hcancel] at hc
  have hv : 2*V (s-1)<V s := by
    have he : s-1+1=s := by omega
    have hpow : 2^(s-1+1)=2^(s-1)*2 := by rw [pow_succ]
    rw [he] at hpow
    unfold V
    have hp' : 1≤2^(s-1) := Nat.one_le_pow _ _ (by decide)
    omega
  have hvR : (2:ℝ)*(V (s-1):ℝ)<(V s:ℝ) := by exact_mod_cast hv
  have H := hc.trans_lt hvR
  exact_mod_cast H
theorem small_score (xs : List ℕ) (hp : ∀ x∈xs, 1≤x ∧ x≤2) : score xs=budget xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    obtain ⟨hx1,hx2⟩ := hp x (by simp)
    have h := ih (fun y hy => hp y (by simp [hy]))
    have he : V x=T x := by interval_cases x <;> decide
    simp only [score,budget,List.map_cons,List.sum_cons] at *
    omega
theorem medium_score (xs : List ℕ) (hp : ∀ x∈xs, 1≤x ∧ x≤3) :
  score xs=budget xs+xs.count 3 ∧ 6*xs.count 3≤budget xs := by
  induction xs with
  | nil => simp [score,budget]
  | cons x xs ih =>
    obtain ⟨hx1,hx2⟩ := hp x (by simp)
    have h := ih (fun y hy => hp y (by simp [hy]))
    interval_cases x <;> simp [score,budget,V,T] at * <;> omega
theorem score_candidate (s j : ℕ) (h : T s≤j) :
  budget (s::List.replicate (j-T s) 1)=j ∧
  score (s::List.replicate (j-T s) 1)=V s+j-T s := by
  simp [budget,score,T,V]
  omega
def feasible (xs : List ℕ) (j : ℕ) : Prop :=
 budget xs=j ∧ ∀ x∈xs, 1≤x
def optimal (xs : List ℕ) (j : ℕ) : Prop :=
 feasible xs j ∧ ∀ ys, feasible ys j → score ys≤score xs
theorem force_largest (xs : List ℕ) (j s : ℕ) (hs : 3≤s)
    (hfit : T s≤j) (hnext : j<T (s+1)) (hopt : optimal xs j) : s∈xs := by
  by_contra ho
  obtain ⟨⟨hb,hpos⟩,hbest⟩ := hopt
  obtain ⟨hcb,hcs⟩ := score_candidate s j hfit
  have hc : feasible (s::List.replicate (j-T s) 1) j := by
    refine ⟨hcb,?_⟩
    intro x hx
    rcases List.mem_cons.mp hx with h|h
    · omega
    · have he := List.eq_of_mem_replicate h
      omega
  have hcmp := hbest _ hc
  rw [hcs] at hcmp
  have hle : ∀ x∈xs, 1≤x ∧ x≤s-1 := by
    intro x hx
    have h1 := items_le_largest s j xs hb hnext x hx
    have h2 : x≠s := fun he=>ho (he ▸ hx)
    exact ⟨hpos x hx,by omega⟩
  by_cases hbig : 5≤s
  · have H := large_omit_score s j xs hbig hnext hb hpos ho
    omega
  · have hsmall : s=3 ∨ s=4 := by omega
    rcases hsmall with he|he
    · subst s
      have H := small_score xs (by simpa using hle)
      have hT : T 3=6 := by decide
      have hV : V 3=7 := by decide
      rw [hT,hV] at hcmp
      omega
    · subst s
      have H := medium_score xs (by simpa using hle)
      have hT : T 4=10 := by decide
      have hT' : T 5=15 := by decide
      have hV : V 4=15 := by decide
      rw [hT,hV] at hcmp
      rw [hT'] at hnext
      omega
theorem count_budget (xs : List ℕ) (s : ℕ) : T s * xs.count s≤budget xs := by
  induction xs with
  | nil => simp [budget]
  | cons x xs ih =>
    by_cases h : x=s
    · subst x
      simp [budget,Nat.mul_add] at *
      omega
    · simp [budget,h] at *
      omega
theorem force_once (xs : List ℕ) (j s : ℕ) (hs : 3≤s)
    (hfit : T s≤j) (hnext : j<T (s+1)) (hopt : optimal xs j) : xs.count s=1 := by
  have hm := force_largest xs j s hs hfit hnext hopt
  have hn : 0<xs.count s := List.count_pos_iff.mpr hm
  have hb := count_budget xs s
  rw [hopt.1.1] at hb
  rw [T_succ] at hnext
  have hT := T_gt s (by omega)
  by_contra! hne
  have h2 : 2≤xs.count s := by omega
  have hh := Nat.mul_le_mul_left (T s) h2
  omega
theorem budget_perm {xs ys : List ℕ} (h : xs.Perm ys) : budget xs=budget ys := by
  exact (h.map T).sum_eq
theorem score_perm {xs ys : List ℕ} (h : xs.Perm ys) : score xs=score ys := by
  exact (h.map V).sum_eq
theorem erase_remaining (xs : List ℕ) (j s : ℕ) (hs : 3≤s)
    (hfit : T s≤j) (hnext : j<T (s+1)) (hopt : optimal xs j) :
    optimal (xs.erase s) (j-T s) ∧ score xs=V s+score (xs.erase s) := by
  have hm := force_largest xs j s hs hfit hnext hopt
  have hp : xs.Perm (s::xs.erase s) := List.perm_cons_erase hm
  have hB := budget_perm hp
  have hS := score_perm hp
  simp only [budget,score,List.map_cons,List.sum_cons] at hB hS
  change budget xs=T s+budget (xs.erase s) at hB
  change score xs=V s+score (xs.erase s) at hS
  have hB' : budget (xs.erase s)=j-T s := by rw [hopt.1.1] at hB; omega
  refine ⟨⟨⟨hB',?_⟩,?_⟩,hS⟩
  · intro x hx
    exact hopt.1.2 x (List.mem_of_mem_erase hx)
  · intro ys hy
    have hfeas : feasible (s::ys) j := by
      constructor
      · simp only [budget,List.map_cons,List.sum_cons]
        change T s+budget ys=j
        rw [hy.1]
        omega
      · intro x hx
        rcases List.mem_cons.mp hx with he|he
        · omega
        · exact hy.2 x he
    have hc := hopt.2 _ hfeas
    change V s+score ys≤score xs at hc
    omega
theorem leftover_all (xs : List ℕ) (j : ℕ) (hj : j≤5) (hfeas : feasible xs j) :
    (∀ x∈xs, x=1 ∨ x=2) ∧ score xs=j ∧ optimal xs j := by
  have h2 : ∀ x∈xs, 1≤x ∧ x≤2 := by
    intro x hx
    have hp := hfeas.2 x hx
    have hB := budget_ge_item xs x hx
    rw [hfeas.1] at hB
    by_contra! h
    have hh := T_mono.monotone (show 3≤x by omega)
    have hT : T 3=6 := by decide
    omega
  have hS := small_score xs h2
  rw [hfeas.1] at hS
  refine ⟨?_,hS, hfeas,?_⟩
  · intro x hx
    obtain ⟨h1,h2'⟩ := h2 x hx
    omega
  · intro ys hy
    have h' : ∀ x∈ys, 1≤x ∧ x≤2 := by
      intro x hx
      have hp := hy.2 x hx
      have hB := budget_ge_item ys x hx
      rw [hy.1] at hB
      by_contra! h
      have hh := T_mono.monotone (show 3≤x by omega)
      have hT : T 3=6 := by decide
      omega
    rw [small_score ys h',hy.1,hS]
theorem extend_optimal (xs ys : List ℕ) (j s : ℕ) (hs : 3≤s)
    (hfit : T s≤j) (hnext : j<T (s+1)) (hopt : optimal xs j)
    (hy : optimal ys (j-T s)) : optimal (s::ys) j := by
  obtain ⟨hR,hS⟩ := erase_remaining xs j s hs hfit hnext hopt
  have he : score ys=score (xs.erase s) := le_antisymm (hR.2 _ hy.1) (hy.2 _ hR.1)
  refine ⟨⟨?_,?_⟩,?_⟩
  · change T s+budget ys=j
    rw [hy.1.1]
    omega
  · intro x hx
    rcases List.mem_cons.mp hx with h|h
    · omega
    · exact hy.1.2 x h
  · intro zs hz
    have h := hopt.2 _ hz
    change score zs≤V s+score ys
    omega
theorem leftover_count (xs : List ℕ) (j : ℕ) (hj : j≤5) (hf : feasible xs j) :
    xs.count 1+3*xs.count 2=j := by
  have H := (leftover_all xs j hj hf).1
  have he : ∀ l : List ℕ, (∀ x∈l, x=1 ∨ x=2) → budget l=l.count 1+3*l.count 2 := by
    intro l hl
    induction l with
    | nil => rfl
    | cons x l ih =>
      have hm := ih (fun y hy => hl y (by simp [hy]))
      rcases hl x (by simp) with h|h <;> subst x <;>
        simp [budget,T] at * <;> omega
  rw [← he xs H,hf.1]
theorem T_ge (s : ℕ) : s≤T s := by
  cases s <;> simp [T]
theorem length_budget (xs : List ℕ) (hp : ∀ x∈xs, 1≤x) :
    xs.length≤budget xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have h1 := hp x (by simp)
    have h2 := ih (fun y hy => hp y (by simp [hy]))
    have h3 := T_ge x
    simp [budget] at *
    omega
theorem score_length_bound (xs : List ℕ) (j : ℕ) (hp : ∀ x∈xs, x≤j) :
    score xs≤xs.length*2^j := by
  induction xs with
  | nil => simp [score]
  | cons x xs ih =>
    have h1 := hp x (by simp)
    have h2 := ih (fun y hy => hp y (by simp [hy]))
    have h3 : V x≤2^j := by
      unfold V
      exact (Nat.sub_le ..).trans (Nat.pow_le_pow_right (by decide) h1)
    simp [score,Nat.add_mul] at *
    omega
theorem optimal_exists (j : ℕ) : ∃ xs, optimal xs j := by
  classical
  have hbound (xs : List ℕ) (hf : feasible xs j) : score xs≤j*2^j := by
    have hL := length_budget xs hf.2
    rw [hf.1] at hL
    have hs := score_length_bound xs j (by
      intro x hx
      have h := budget_ge_item xs x hx
      rw [hf.1] at h
      exact (T_ge x).trans h)
    exact hs.trans (Nat.mul_le_mul_right _ hL)
  let P : ℕ→Prop := fun k => ∃ xs, feasible xs j ∧ score xs=k
  have hfe : feasible (List.replicate j 1) j := by
    constructor
    · simp [budget,T]
    · intro x hx
      have he := List.eq_of_mem_replicate hx
      omega
  have hm : P (score (List.replicate j 1)) := ⟨_,hfe,rfl⟩
  obtain ⟨xs,hf,he⟩ := Nat.findGreatest_spec (P:=P) (hbound _ hfe) hm
  refine ⟨xs,hf,?_⟩
  intro ys hy
  rw [he]
  exact Nat.le_findGreatest (P:=P) (hbound _ hy) ⟨ys,hy,rfl⟩
theorem largest_exists (j : ℕ) (hj : 6≤j) :
    ∃ s, 3≤s ∧ T s≤j ∧ j<T (s+1) := by
  let P : ℕ→Prop := fun s => T s≤j
  let s := Nat.findGreatest P j
  have h3 : P 3 := by
    change T 3≤j
    exact hj
  have hs : 3≤s := Nat.le_findGreatest (P:=P) (by omega) h3
  have hfit : T s≤j := Nat.findGreatest_spec (P:=P) (by omega) h3
  refine ⟨s,hs,hfit,?_⟩
  by_contra! hnext
  have hsuc : s+1≤j := (T_ge _).trans hnext
  have hh : s+1≤s := Nat.le_findGreatest (P:=P) hsuc hnext
  omega
inductive Greedy : ℕ→List ℕ→Prop
| base (j : ℕ) (xs : List ℕ) : j≤5 → feasible xs j → Greedy j xs
| step (j s : ℕ) (xs : List ℕ) : 3≤s → T s≤j → j<T (s+1) →
    Greedy (j-T s) xs → Greedy j (s::xs)
theorem greedy_optimal {j : ℕ} {xs : List ℕ} (h : Greedy j xs) : optimal xs j := by
  induction h with
  | base j xs hj hf => exact (leftover_all xs j hj hf).2.2
  | step j s xs hs hf hn h ih =>
    obtain ⟨ys,hy⟩ := optimal_exists j
    exact extend_optimal ys xs j s hs hf hn hy ih
theorem optimal_greedy (j : ℕ) (xs : List ℕ) (h : optimal xs j) :
    ∃ ys, xs.Perm ys ∧ Greedy j ys := by
  induction j using Nat.strong_induction_on generalizing xs with
  | h j ih =>
    by_cases hj : j≤5
    · exact ⟨xs,List.Perm.refl _,Greedy.base j xs hj h.1⟩
    · obtain ⟨s,hs,hf,hn⟩ := largest_exists j (by omega)
      obtain ⟨hr,_⟩ := erase_remaining xs j s hs hf hn h
      have hT := T_pos s (by omega)
      have hj' : j-T s<j := by omega
      obtain ⟨ys,hp,hg⟩ := ih (j-T s) hj' (xs.erase s) hr
      have hm := force_largest xs j s hs hf hn h
      exact ⟨s::ys,(List.perm_cons_erase hm).trans (List.Perm.cons s hp),Greedy.step j s ys hs hf hn hg⟩
end TriangleGreedy

#print axioms TriangleGreedy.twice_T
#print axioms TriangleGreedy.T_pos
#print axioms TriangleGreedy.T_mono
#print axioms TriangleGreedy.V_cast
#print axioms TriangleGreedy.T_cast
#print axioms TriangleGreedy.density_step
#print axioms TriangleGreedy.density_mono
#print axioms TriangleGreedy.score_bound
#print axioms TriangleGreedy.T_succ
#print axioms TriangleGreedy.T_gt
#print axioms TriangleGreedy.budget_ge_item
#print axioms TriangleGreedy.items_le_largest
#print axioms TriangleGreedy.large_omit_score
#print axioms TriangleGreedy.small_score
#print axioms TriangleGreedy.medium_score
#print axioms TriangleGreedy.score_candidate
#print axioms TriangleGreedy.force_largest
#print axioms TriangleGreedy.count_budget
#print axioms TriangleGreedy.force_once
#print axioms TriangleGreedy.budget_perm
#print axioms TriangleGreedy.score_perm
#print axioms TriangleGreedy.erase_remaining
#print axioms TriangleGreedy.leftover_all
#print axioms TriangleGreedy.extend_optimal
#print axioms TriangleGreedy.leftover_count
#print axioms TriangleGreedy.T_ge
#print axioms TriangleGreedy.length_budget
#print axioms TriangleGreedy.score_length_bound
#print axioms TriangleGreedy.optimal_exists
#print axioms TriangleGreedy.largest_exists
#print axioms TriangleGreedy.greedy_optimal
#print axioms TriangleGreedy.optimal_greedy
