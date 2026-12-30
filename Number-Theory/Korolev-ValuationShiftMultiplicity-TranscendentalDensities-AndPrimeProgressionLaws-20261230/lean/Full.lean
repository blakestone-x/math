import Mathlib.Tactic

namespace KorolevDepth

def Anc (q r t : ℕ) : Prop :=
  (q:ℤ)^t ∣ (r:ℤ)-(t:ℤ) ∧ ¬ (q:ℤ)^(t+1) ∣ (r:ℤ)-(t:ℤ)

instance (q r t : ℕ) : Decidable (Anc q r t) := by unfold Anc; infer_instance

def ancestors (q r : ℕ) : Finset ℕ := (Finset.range r).filter (Anc q r)
def depth (q r : ℕ) : ℕ := 1+(ancestors q r).card

theorem index_lt_pow (q t : ℕ) (hq : 2 ≤ q) : t < q^t := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [pow_succ]
    have hp : 1 ≤ q^t := by
      have h : 0 < q^t := by positivity
      omega
    have hh := Nat.mul_le_mul_left (q^t) hq
    omega

theorem index_lt_pow_int (q t : ℕ) (hq : 2 ≤ q) : (t:ℤ) < (q:ℤ)^t := by
  exact_mod_cast index_lt_pow q t hq

theorem small_dvd_zero (d x : ℤ) (hd : 0 < d) (hl : -d < x) (hu : x < d) (h : d∣x) : x=0 := by
  obtain ⟨k,rfl⟩ := h
  by_cases hk : k=0
  · simp [hk]
  · rcases lt_or_gt_of_ne hk with hneg|hpos
    · have hh := mul_le_mul_of_nonneg_left (show k≤-1 by omega) hd.le
      linarith
    · have hh := mul_le_mul_of_nonneg_left (show 1 ≤ k by omega) hd.le
      linarith

theorem no_anc_small (q r t : ℕ) (hq : 2 ≤ q)
    (hl : -(q:ℤ)^t < (r:ℤ)-(t:ℤ)) (hu : (r:ℤ)-(t:ℤ) < (q:ℤ)^t) :
    ¬Anc q r t := by
  rintro ⟨hd,hn⟩
  have hpos : 0 < (q:ℤ)^t := by exact_mod_cast (show 0 < q^t by positivity)
  have he := small_dvd_zero _ _ hpos (by simpa using hl) hu hd
  apply hn
  rw [he]
  exact dvd_zero _

theorem ancestor_lt (q r t : ℕ) (hq : 2 ≤ q) (h : Anc q r t) : t < r := by
  by_contra! hn
  have ht := index_lt_pow_int q t hq
  exact no_anc_small q r t hq (by omega) (by omega) h

theorem mem_ancestors (q r t : ℕ) (hq : 2 ≤ q) : t∈ancestors q r ↔ Anc q r t := by
  simp only [ancestors,Finset.mem_filter,Finset.mem_range]
  exact ⟨And.right,fun h => ⟨ancestor_lt q r t hq h,h⟩⟩

theorem dvd_shift (d x y : ℤ) (hy : d∣y) : d∣x+y ↔ d∣x := by
  constructor
  · intro h
    have hh := dvd_sub h hy
    simpa using hh
  · intro h
    exact dvd_add h hy

theorem low_shift (q r N t : ℕ) (ht : t < N) :
    Anc q (r+q^N) t ↔ Anc q r t := by
  unfold Anc
  push_cast
  have he : (r:ℤ)+(q:ℤ)^N-t=(r:ℤ)-t+(q:ℤ)^N := by ring
  rw [he,dvd_shift _ _ _ (pow_dvd_pow _ (by omega : t ≤ N)),
    dvd_shift _ _ _ (pow_dvd_pow _ (by omega : t+1 ≤ N))]

theorem high_shift (q r N t : ℕ) (hq : 2 ≤ q) (ht : N < t)
    (hr : r < (q-1)*q^N) :
    ¬Anc q r t ∧ ¬Anc q (r+q^N) t := by
  have hq0 : 0 < (q:ℤ) := by exact_mod_cast (show 0 < q by omega)
  have hP : 0 < (q:ℤ)^N := by positivity
  have hR : (r:ℤ) < ((q:ℤ)-1)*(q:ℤ)^N := by
    have hh : (r:ℤ) < ((q-1:ℕ):ℤ)*(q:ℤ)^N := by exact_mod_cast hr
    rw [Nat.cast_sub (by omega : 1 ≤ q)] at hh
    exact hh
  have hpow : (q:ℤ)^(N+1) ≤ (q:ℤ)^t := by
    apply pow_le_pow_right₀ (by omega)
    omega
  rw [pow_succ] at hpow
  have hi := index_lt_pow_int q t hq
  have hr' : (r:ℤ)+(q:ℤ)^N < (q:ℤ)^t := by nlinarith
  constructor
  · apply no_anc_small q r t hq <;> omega
  · apply no_anc_small q (r+q^N) t hq <;> push_cast <;> omega

theorem middle_shift (q r N : ℕ) (hq : 2 ≤ q) (hN : 1 ≤ N)
    (hr : r < (q-1)*q^N) :
    Anc q (r+q^N) N ↔ Anc q r N ∨ r=N := by
  have hq0 : 0 < (q:ℤ) := by exact_mod_cast (show 0 < q by omega)
  have hP : 0 < (q:ℤ)^N := by positivity
  have hR : (r:ℤ) < ((q:ℤ)-1)*(q:ℤ)^N := by
    have hh : (r:ℤ) < ((q-1:ℕ):ℤ)*(q:ℤ)^N := by exact_mod_cast hr
    rw [Nat.cast_sub (by omega : 1 ≤ q)] at hh
    exact hh
  have hindex := index_lt_pow_int q N hq
  unfold Anc
  push_cast
  have hshift : (r:ℤ)+(q:ℤ)^N-N=(r:ℤ)-N+(q:ℤ)^N := by ring
  rw [hshift,dvd_shift _ _ _ (dvd_refl _)]
  by_cases h : (q:ℤ)^N∣(r:ℤ)-N
  · obtain ⟨j,hj⟩ := h
    have hj0 : 0 ≤ j := by
      by_contra! hn
      have hh := mul_le_mul_of_nonneg_left (show j≤-1 by omega) hP.le
      linarith
    have hjhi : j < (q:ℤ)-1 := by
      by_contra! hn
      have hh := mul_le_mul_of_nonneg_left hn hP.le
      nlinarith
    have hd1 : (q:ℤ)^(N+1)∣(r:ℤ)-N ↔ (q:ℤ)∣j := by
      rw [pow_succ,hj,Int.mul_dvd_mul_iff_left (ne_of_gt hP)]
    have hd2 : (q:ℤ)^(N+1)∣(r:ℤ)-N+(q:ℤ)^N ↔ (q:ℤ)∣(j+1) := by
      rw [pow_succ,hj,show (q:ℤ)^N*j+(q:ℤ)^N=(q:ℤ)^N*(j+1) by ring,Int.mul_dvd_mul_iff_left (ne_of_gt hP)]
    have hdivj : (q:ℤ)∣j ↔ j=0 := by
      exact ⟨fun hh => small_dvd_zero _ _ hq0 (by omega) (by omega) hh,fun hh => hh ▸ dvd_zero _⟩
    have hdivj1 : ¬(q:ℤ)∣(j+1) := by
      intro hh
      exact (by omega : j+1≠0) (small_dvd_zero _ _ hq0 (by omega) (by omega) hh)
    have he : r=N ↔ j=0 := by
      constructor
      · intro hh
        have hj' : (q:ℤ)^N*j=0 := by rw [←hj,hh]; simp
        exact (mul_eq_zero.mp hj').resolve_left (ne_of_gt hP)
      · intro hh
        simp [hh] at hj
        omega
    have hd : (q:ℤ)^N∣(r:ℤ)-N := ⟨j,hj⟩
    rw [hd1,hd2,hdivj]
    simp [hd,hdivj1,he]
    exact (Classical.em (j=0)).symm
  · have hn : r≠N := by intro hh; apply h; rw [hh]; simp
    simp [h,hn]

theorem ancestor_shift (q r N t : ℕ) (hq : 2 ≤ q) (hN : 1 ≤ N)
    (hr : r < (q-1)*q^N) :
    Anc q (r+q^N) t ↔ Anc q r t ∨ (r=N ∧ t=N) := by
  rcases lt_trichotomy t N with ht|ht|ht
  · rw [low_shift q r N t ht]
    simp [show t≠N by omega]
  · subst t
    simpa using middle_shift q r N hq hN hr
  · obtain ⟨h1,h2⟩ := high_shift q r N t hq ht hr
    simp [h1,h2,show t≠N by omega]

theorem isolated_depth_shift (q r N : ℕ) (hq : 2 ≤ q) (hN : 1 ≤ N)
    (hr : r < (q-1)*q^N) :
    depth q (r+q^N)=depth q r+(if r=N then 1 else 0) := by
  by_cases he : r=N
  · have hins : ancestors q (r+q^N)=insert N (ancestors q r) := by
      ext t
      rw [Finset.mem_insert,mem_ancestors _ _ _ hq,mem_ancestors _ _ _ hq,ancestor_shift q r N t hq hN hr]
      simp [he,or_comm]
    have hn : N∉ancestors q r := by
      intro h
      have hh := (Finset.mem_filter.mp h).1
      simp [he] at hh
    rw [depth,hins,Finset.card_insert_of_notMem hn,depth,if_pos he]
    omega
  · have hins : ancestors q (r+q^N)=ancestors q r := by
      ext t
      rw [mem_ancestors _ _ _ hq,mem_ancestors _ _ _ hq,ancestor_shift q r N t hq hN hr]
      simp [he]
    simp [depth,hins,he]

theorem positive_pow_ge_base (q t : ℕ) (hq : 2 ≤ q) (ht : 1 ≤ t) :
    (q:ℤ) ≤ (q:ℤ)^t := by
  have h1 : (1:ℤ) ≤ q := by omega
  simpa using pow_le_pow_right₀ h1 ht

theorem ancestor_transfer (q R s t : ℕ) (ht : t < s) (hs : Anc q R s) :
    Anc q R t ↔ Anc q s t := by
  have hdiv1 := dvd_trans (pow_dvd_pow (q:ℤ) (show t ≤ s by omega)) hs.1
  have hdiv2 := dvd_trans (pow_dvd_pow (q:ℤ) (show t+1 ≤ s by omega)) hs.1
  unfold Anc
  have he : (R:ℤ)-t=(s:ℤ)-t+((R:ℤ)-s) := by ring
  rw [he,dvd_shift _ _ _ hdiv1,dvd_shift _ _ _ hdiv2]

theorem ancestor_subset_exact (q R s : ℕ) (hq : 2 ≤ q) (hs : Anc q R s) :
    ancestors q s=(ancestors q R).filter (fun t => t < s) := by
  ext t
  rw [Finset.mem_filter,mem_ancestors _ _ _ hq,mem_ancestors _ _ _ hq]
  by_cases ht : t < s
  · rw [ancestor_transfer q R s t ht hs]
    simp [ht]
  · have hn : ¬Anc q s t := fun h => ht (ancestor_lt q s t hq h)
    simp [ht,hn]

theorem seed_zero_anc (q r : ℕ) (hq : 2 ≤ q) (hr : 0 < r) (hrq : r < q) :
    Anc q r 0 := by
  unfold Anc
  simp
  intro h
  have hq0 : 0 < (q:ℤ) := by omega
  have he := small_dvd_zero (q:ℤ) r hq0 (by omega) (by omega) h
  omega

theorem no_positive_ancestor_small_index (q r t : ℕ) (hq : 2 ≤ q) (hr : r ≤ q) (ht : 1 ≤ t) :
    ¬Anc q r t := by
  have hpow := positive_pow_ge_base q t hq ht
  have hidx := index_lt_pow_int q t hq
  apply no_anc_small q r t hq <;> omega

theorem seed_multiple_depth (q : ℕ) (hq : 2 ≤ q) : depth q q=1 := by
  have he : ancestors q q=∅ := by
    ext t
    rw [mem_ancestors _ _ _ hq]
    simp only [Finset.notMem_empty,iff_false]
    cases t with
    | zero => simp [Anc]
    | succ t => exact no_positive_ancestor_small_index q q (t+1) hq le_rfl (by omega)
  simp [depth,he]

theorem seed_nonzero_depth (q r : ℕ) (hq : 2 ≤ q) (hr : 0 < r) (hrq : r < q) :
    depth q r=2 := by
  have he : ancestors q r={0} := by
    ext t
    rw [mem_ancestors _ _ _ hq,Finset.mem_singleton]
    cases t with
    | zero => exact ⟨fun _ => rfl,fun _ => seed_zero_anc q r hq hr hrq⟩
    | succ t =>
      have hn := no_positive_ancestor_small_index q r (t+1) hq hrq.le (by omega)
      simp [hn]
  simp [depth,he]

def child (q r : ℕ) : ℕ := r+q^r

theorem depth_child (q r : ℕ) (hq : 2 ≤ q) : depth q (child q r)=depth q r+1 := by
  cases r with
  | zero =>
    have h := seed_nonzero_depth q 1 hq (by omega) (by omega)
    simpa [child,depth,ancestors] using h
  | succ r =>
    have hh := index_lt_pow q (r+1) hq
    have hmul : q^(r+1) ≤ (q-1)*q^(r+1) := by
      have h1 : 1 ≤ q-1 := by omega
      simpa using Nat.mul_le_mul_right (q^(r+1)) h1
    have h := isolated_depth_shift q (r+1) (r+1) hq (by omega) (hh.trans_le hmul)
    simpa [child] using h

theorem child_positive (q r : ℕ) (hq : 2 ≤ q) : 0 < child q r := by
  unfold child
  positivity

theorem shift_residue (q r N : ℕ) (hN : 1 ≤ N) :
    (r+q^N)%q=r%q := by
  have hd : q∣q^N := by simpa using pow_dvd_pow q hN
  rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd hd,Nat.add_zero,Nat.mod_mod]

theorem child_residue (q r : ℕ) (hr : 1 ≤ r) : child q r%q=r%q := shift_residue q r r hr

def chain (q r : ℕ) : ℕ→ℕ
  | 0 => r
  | n+1 => child q (chain q r n)

theorem chain_properties (q r n : ℕ) (hq : 2 ≤ q) (hr : 0 < r) :
    0 < chain q r n ∧ depth q (chain q r n)=depth q r+n ∧ chain q r n%q=r%q := by
  induction n with
  | zero => simp [chain,hr]
  | succ n ih =>
    obtain ⟨hp,hd,hm⟩ := ih
    simp only [chain]
    exact ⟨child_positive _ _ hq,by rw [depth_child _ _ hq,hd]; omega,
      (child_residue q _ (by omega)).trans hm⟩

theorem all_cells (q i k : ℕ) (hq : 2 ≤ q) (hi : i < q)
    (hk : (if i=0 then 1 else 2) ≤ k) :
    ∃ r : ℕ, 0 < r ∧ depth q r=k ∧ r%q=i := by
  by_cases h : i=0
  · subst i
    simp at hk
    refine ⟨chain q q (k-1),?_⟩
    obtain ⟨hp,hd,hm⟩ := chain_properties q q (k-1) hq (by omega)
    rw [seed_multiple_depth q hq] at hd
    exact ⟨hp,by omega,by simpa using hm⟩
  · simp [h] at hk
    have hpos : 0 < i := by omega
    refine ⟨chain q i (k-2),?_⟩
    obtain ⟨hp,hd,hm⟩ := chain_properties q i (k-2) hq hpos
    rw [seed_nonzero_depth q i hq hpos hi] at hd
    exact ⟨hp,by omega,by simpa [Nat.mod_eq_of_lt hi] using hm⟩

theorem arbitrarily_large_cells (q i k M : ℕ) (hq : 2 ≤ q) (hi : i < q)
    (hk : (if i=0 then 1 else 2) ≤ k) :
    ∃ r : ℕ, M < r ∧ depth q r=k ∧ r%q=i := by
  obtain ⟨r,hr,hd,hm⟩ := all_cells q i k hq hi hk
  let N := r+M+1
  have hN : 1 ≤ N := by dsimp [N]; omega
  have hh := index_lt_pow q N hq
  have hmul : q^N ≤ (q-1)*q^N := by
    have h1 : 1 ≤ q-1 := by omega
    simpa using Nat.mul_le_mul_right (q^N) h1
  have hrN : r < N := by dsimp [N]; omega
  have hr' : r < (q-1)*q^N := (hrN.trans hh).trans_le hmul
  have hshift := isolated_depth_shift q r N hq hN hr'
  refine ⟨r+q^N,?_,?_,?_⟩
  · dsimp [N] at hh ⊢
    omega
  · simp [show r≠N by omega,hd] at hshift
    exact hshift
  · rw [shift_residue q r N hN,hm]

def Hit (q a r : ℕ) : Prop :=
  (q:ℤ)^r ∣ (a:ℤ)+(r:ℤ) ∧ ¬ (q:ℤ)^(r+1) ∣ (a:ℤ)+(r:ℤ)

instance (q a r : ℕ) : Decidable (Hit q a r) := by unfold Hit; infer_instance

def hits (q a : ℕ) : Finset ℕ := (Finset.range (a+1)).filter (Hit q a)
def multiplicity (q a : ℕ) : ℕ := (hits q a).card

theorem twice_index_le_pow (q r : ℕ) (hq : 2 ≤ q) : 2*r ≤ q^r := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [pow_succ]
    have hh := Nat.mul_le_mul_left (q^r) hq
    by_cases hr : r=0
    · subst r; simpa using hq
    · omega

theorem hit_le_index (q a r : ℕ) (hq : 2 ≤ q) (ha : 0 < a) (h : Hit q a r) :
    r ≤ a := by
  obtain ⟨j,hj⟩ := h.1
  have hP : 0 < (q:ℤ)^r := by exact_mod_cast (show 0 < q^r by positivity)
  have hjp : 1 ≤ j := by
    by_contra! hn
    have hh := mul_nonpos_of_nonneg_of_nonpos hP.le (show j ≤ 0 by omega)
    omega
  have hmul := mul_le_mul_of_nonneg_left hjp hP.le
  have hpow : (2:ℤ)*r ≤ (q:ℤ)^r := by exact_mod_cast twice_index_le_pow q r hq
  linarith

theorem mem_hits (q a r : ℕ) (hq : 2 ≤ q) (ha : 0 < a) : r∈hits q a ↔ Hit q a r := by
  simp only [hits,Finset.mem_filter,Finset.mem_range]
  exact ⟨And.right,fun h => ⟨by have hh := hit_le_index q a r hq ha h; omega,h⟩⟩

theorem hit_transfer (q a R r : ℕ) (hr : r < R) (hR : Hit q a R) :
    Hit q a r ↔ Anc q R r := by
  have hdiv1 := dvd_trans (pow_dvd_pow (q:ℤ) (show r ≤ R by omega)) hR.1
  have hdiv2 := dvd_trans (pow_dvd_pow (q:ℤ) (show r+1 ≤ R by omega)) hR.1
  unfold Hit Anc
  have he : (a:ℤ)+r=-((R:ℤ)-r)+((a:ℤ)+R) := by ring
  rw [he,dvd_shift _ _ _ hdiv1,dvd_shift _ _ _ hdiv2]
  simp only [dvd_neg]

theorem hit_ancestor_set (q a r : ℕ) (hq : 2 ≤ q) (ha : 0 < a) (h : Hit q a r) :
    ancestors q r=(hits q a).filter (fun t => t < r) := by
  ext t
  rw [Finset.mem_filter,mem_hits _ _ _ hq ha,mem_ancestors _ _ _ hq]
  by_cases ht : t < r
  · rw [hit_transfer q a r t ht h]
    simp [ht]
  · have hn : ¬Anc q r t := fun h' => ht (ancestor_lt q r t hq h')
    simp [ht,hn]

theorem order_rank_card (S : Finset ℕ) (i : Fin S.card) :
    (S.filter (fun t => t < ((S.orderIsoOfFin rfl i).val))).card=i.val := by
  classical
  let e := S.orderIsoOfFin rfl
  let r := (e i).val
  let T := S.filter (fun t => t < r)
  let f : T→Fin i.val := fun x =>
    let z : S := ⟨x.val,(Finset.mem_filter.mp x.prop).1⟩
    ⟨(e.symm z).val,by
      have h : z < e i := (Finset.mem_filter.mp x.prop).2
      have he := e.symm.strictMono h
      simpa using he⟩
  have hinj : Function.Injective f := by
    intro x y h
    apply Subtype.ext
    have hh := congrArg (fun z : Fin i.val => z.val) h
    have h' : e.symm (⟨x.val,(Finset.mem_filter.mp x.prop).1⟩:S)=
        e.symm (⟨y.val,(Finset.mem_filter.mp y.prop).1⟩:S) := Fin.ext hh
    exact congrArg (fun z : S => z.val) (e.symm.injective h')
  have hsurj : Function.Surjective f := by
    intro j
    let j' : Fin S.card := ⟨j.val, j.isLt.trans i.isLt⟩
    have hj : j' < i := j.isLt
    let z : T := ⟨(e j').val,Finset.mem_filter.mpr ⟨(e j').prop,e.strictMono hj⟩⟩
    refine ⟨z,?_⟩
    apply Fin.ext
    have he : (⟨z.val,(Finset.mem_filter.mp z.prop).1⟩:S)=e j' := rfl
    change (e.symm (⟨z.val,(Finset.mem_filter.mp z.prop).1⟩:S)).val=j.val
    rw [he,e.symm_apply_apply]
  have hc := Fintype.card_congr (Equiv.ofBijective f ⟨hinj,hsurj⟩)
  simpa [T,r,e] using hc

theorem depth_at_rank (q a : ℕ) (hq : 2 ≤ q) (ha : 0 < a) (i : Fin (hits q a).card) :
    depth q ((hits q a).orderIsoOfFin rfl i).val=i.val+1 := by
  let r := ((hits q a).orderIsoOfFin rfl i).val
  have hr : r∈hits q a := ((hits q a).orderIsoOfFin rfl i).prop
  have hh := (mem_hits q a r hq ha).mp hr
  have he := hit_ancestor_set q a r hq ha hh
  have hcard := order_rank_card (hits q a) i
  unfold depth
  rw [he]
  change 1+((hits q a).filter (fun t => t < r)).card=i.val+1
  change ((hits q a).filter (fun t => t < r)).card=i.val at hcard
  omega

theorem unique_level (q a k : ℕ) (hq : 2 ≤ q) (ha : 0 < a) (hk : 1 ≤ k) :
    k ≤ multiplicity q a ↔ ∃! r, Hit q a r ∧ depth q r=k := by
  let S := hits q a
  let e := S.orderIsoOfFin rfl
  constructor
  · intro h
    have hs : k ≤ S.card := h
    let i : Fin S.card := ⟨k-1,by omega⟩
    let r := (e i).val
    have hr : Hit q a r := (mem_hits _ _ _ hq ha).mp (e i).prop
    have hd := depth_at_rank q a hq ha i
    change depth q r=i.val+1 at hd
    refine ⟨r,⟨hr,by dsimp [i] at hd; omega⟩,?_⟩
    intro t ht
    let j := e.symm (⟨t,(mem_hits _ _ _ hq ha).mpr ht.1⟩:S)
    have ht' := depth_at_rank q a hq ha j
    change depth q (e j).val=j.val+1 at ht'
    have he : (e j).val=t := by simp [j]
    rw [he,ht.2] at ht'
    have hij : i=j := Fin.ext (by dsimp [i]; omega)
    change t=(e i).val
    rw [hij,he]
  · rintro ⟨r,hr,hu⟩
    let i := e.symm (⟨r,(mem_hits _ _ _ hq ha).mpr hr.1⟩:S)
    have hd := depth_at_rank q a hq ha i
    change depth q (e i).val=i.val+1 at hd
    have he : (e i).val=r := by simp [i]
    rw [he,hr.2] at hd
    change k ≤ S.card
    have hi := i.isLt
    omega

def ExactVal (q n r : ℕ) : Prop := q^r∣n ∧ ¬q^(r+1)∣n

theorem exactVal_exists_unique (q n : ℕ) (hq : 2 ≤ q) (hn : 0 < n) :
    ∃! r, ExactVal q n r := by
  let S := (Finset.range n).filter (fun r => q^r∣n)
  have h0 : 0∈S := by simp [S,hn]
  let r := S.max' ⟨0,h0⟩
  have hr : r∈S := Finset.max'_mem S _
  have hd : q^r∣n := (Finset.mem_filter.mp hr).2
  have hnxt : ¬q^(r+1)∣n := by
    intro h
    have hh := Nat.le_of_dvd hn h
    have hi := index_lt_pow q (r+1) hq
    have hm : r+1∈S := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (hi.trans_le hh),h⟩
    have hle := Finset.le_max' S (r+1) hm
    change r+1 ≤ r at hle
    omega
  refine ⟨r,⟨hd,hnxt⟩,?_⟩
  intro t ht
  rcases lt_trichotomy t r with h|h|h
  · exact (ht.2 (dvd_trans (pow_dvd_pow q (by omega)) hd)).elim
  · exact h
  · exact (hnxt (dvd_trans (pow_dvd_pow q (by omega)) ht.1)).elim

theorem hit_exactVal (q a r : ℕ) : Hit q a r ↔ ExactVal q (a+r) r := by
  unfold Hit ExactVal
  rw [←Nat.cast_pow,←Nat.cast_add,Int.natCast_dvd_natCast,
    ←Nat.cast_pow,Int.natCast_dvd_natCast]

theorem actual_preimages (q a : ℕ) (hq : 2 ≤ q) (ha : 0 < a) :
    ∃ S : Finset ℕ, S.card=multiplicity q a ∧
      ∀ n : ℕ, n∈S ↔ ∃ r : ℕ, n=a+r ∧ ExactVal q n r := by
  let S := (hits q a).image (fun r => a+r)
  refine ⟨S,?_ ,?_⟩
  · unfold multiplicity
    exact Finset.card_image_of_injective _ (fun r t h => Nat.add_left_cancel h)
  · intro n
    constructor
    · intro hn
      obtain ⟨r,hr,rfl⟩ := Finset.mem_image.mp hn
      exact ⟨r,rfl,(hit_exactVal q a r).mp ((mem_hits _ _ _ hq ha).mp hr)⟩
    · rintro ⟨r,rfl,hr⟩
      exact Finset.mem_image.mpr ⟨r,(mem_hits _ _ _ hq ha).mpr ((hit_exactVal q a r).mpr hr),rfl⟩

theorem exact_progressions (q a r : ℕ) (hq : 2 ≤ q) :
    Hit q a r ↔ ∃ j : ℤ, 1 ≤ j ∧ j < q ∧ (q:ℤ)^(r+1)∣(a:ℤ)+r-j*(q:ℤ)^r := by
  have hq0 : 0 < (q:ℤ) := by omega
  have hP : 0 < (q:ℤ)^r := by exact_mod_cast (show 0 < q^r by positivity)
  constructor
  · rintro ⟨⟨c,hc⟩,hn⟩
    let j := c%(q:ℤ)
    have hj0 : 0 ≤ j := Int.emod_nonneg _ (ne_of_gt hq0)
    have hjq : j < q := Int.emod_lt_of_pos _ hq0
    have he := Int.emod_add_mul_ediv c (q:ℤ)
    change j+(q:ℤ)*(c/(q:ℤ))=c at he
    have hjne : j≠0 := by
      intro h
      apply hn
      rw [pow_succ,hc]
      apply (Int.mul_dvd_mul_iff_left (ne_of_gt hP)).mpr
      exact ⟨c/(q:ℤ),by omega⟩
    refine ⟨j,by omega,hjq,c/(q:ℤ),?_⟩
    rw [pow_succ,hc]
    nlinarith
  · rintro ⟨j,hj,hjq,⟨c,hc⟩⟩
    rw [pow_succ] at hc
    have he : (a:ℤ)+r=(q:ℤ)^r*(j+(q:ℤ)*c) := by linarith
    refine ⟨⟨j+(q:ℤ)*c,he⟩,?_⟩
    intro hn
    rw [pow_succ,he,Int.mul_dvd_mul_iff_left (ne_of_gt hP)] at hn
    have hd := (dvd_shift (q:ℤ) j ((q:ℤ)*c) (dvd_mul_right _ _)).mp hn
    have hzero := small_dvd_zero _ _ hq0 (by omega) hjq hd
    omega

theorem nonzero_residue_min_depth (q r : ℕ) (hq : 2 ≤ q) (hr : r%q≠0) :
    2 ≤ depth q r := by
  have ha : Anc q r 0 := by
    unfold Anc
    simp only [pow_zero,Nat.zero_add,pow_one,Nat.cast_zero,sub_zero,one_dvd,true_and]
    intro h
    exact hr (Nat.mod_eq_zero_of_dvd (Int.natCast_dvd_natCast.mp h))
  have hh := (mem_ancestors q r 0 hq).mpr ha
  have hcard := Finset.card_pos.mpr ⟨0,hh⟩
  unfold depth
  omega

theorem positive_hit_residue (q a r : ℕ) (hr : 1 ≤ r) (h : Hit q a r) :
    (a+r)%q=0 := by
  have hh : (q:ℤ)∣(a:ℤ)+r := dvd_trans (by simpa using pow_dvd_pow (q:ℤ) hr) h.1
  apply Nat.mod_eq_zero_of_dvd
  exact Int.natCast_dvd_natCast.mp (by simpa using hh)

end KorolevDepth

#print axioms KorolevDepth.index_lt_pow
#print axioms KorolevDepth.index_lt_pow_int
#print axioms KorolevDepth.small_dvd_zero
#print axioms KorolevDepth.no_anc_small
#print axioms KorolevDepth.ancestor_lt
#print axioms KorolevDepth.mem_ancestors
#print axioms KorolevDepth.dvd_shift
#print axioms KorolevDepth.low_shift
#print axioms KorolevDepth.high_shift
#print axioms KorolevDepth.middle_shift
#print axioms KorolevDepth.ancestor_shift
#print axioms KorolevDepth.isolated_depth_shift
#print axioms KorolevDepth.positive_pow_ge_base
#print axioms KorolevDepth.ancestor_transfer
#print axioms KorolevDepth.ancestor_subset_exact
#print axioms KorolevDepth.seed_zero_anc
#print axioms KorolevDepth.no_positive_ancestor_small_index
#print axioms KorolevDepth.seed_multiple_depth
#print axioms KorolevDepth.seed_nonzero_depth
#print axioms KorolevDepth.depth_child
#print axioms KorolevDepth.child_positive
#print axioms KorolevDepth.shift_residue
#print axioms KorolevDepth.child_residue
#print axioms KorolevDepth.chain_properties
#print axioms KorolevDepth.all_cells
#print axioms KorolevDepth.arbitrarily_large_cells
#print axioms KorolevDepth.twice_index_le_pow
#print axioms KorolevDepth.hit_le_index
#print axioms KorolevDepth.mem_hits
#print axioms KorolevDepth.hit_transfer
#print axioms KorolevDepth.hit_ancestor_set
#print axioms KorolevDepth.order_rank_card
#print axioms KorolevDepth.depth_at_rank
#print axioms KorolevDepth.unique_level
#print axioms KorolevDepth.exactVal_exists_unique
#print axioms KorolevDepth.hit_exactVal
#print axioms KorolevDepth.actual_preimages
#print axioms KorolevDepth.exact_progressions
#print axioms KorolevDepth.nonzero_residue_min_depth
#print axioms KorolevDepth.positive_hit_residue
