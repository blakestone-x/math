import Mathlib.Tactic
open scoped BigOperators
namespace Autarky
abbrev Window := List ℤ × ℕ
def totalLength (w : List Window) : ℕ := (w.map (fun p => p.1.length)).sum
def totalGap (w : List Window) : ℤ := (w.map (fun p => p.1.sum)).sum
def selected (w : List Window) : ℤ := (w.map (fun p => (p.1.take p.2).sum)).sum
def startPhase (M : ℤ) (w : List Window) : List ℤ :=
  w.flatMap (fun p => (p.1.take p.2).map (fun _ => M) ++ (p.1.drop p.2).map (fun g => M-g))
def endPhase (M : ℤ) (w : List Window) : List ℤ :=
  w.flatMap (fun p => (p.1.take p.2).map (fun g => M-g) ++ (p.1.drop p.2).map (fun _ => M))
def legalWindows (M : ℤ) (w : List Window) : Prop :=
  ∀ p ∈ w, p.2 ≤ p.1.length ∧ ∀ g ∈ p.1, 0 ≤ g ∧ g ≤ M
def run (C : ℤ) : List ℤ → ℤ → Option ℤ
  | [], b => if 0 ≤ b then some b else none
  | d::ds, b => if 0 ≤ b ∧ 0 ≤ min C (b+d) then run C ds (min C (b+d)) else none
theorem run_append (C b : ℤ) (u v : List ℤ) :
    run C (u++v) b = (run C u b).bind (run C v) := by
  induction u generalizing b with
  | nil =>
    by_cases h : 0 ≤ b
    · simp [run,h]
    · cases v <;> simp [run,h]
  | cons d ds ih =>
    simp only [List.cons_append,run]
    split <;> simp [ih]
theorem sum_nonneg (u : List ℤ) (h : ∀ d ∈ u, 0 ≤ d) : 0 ≤ u.sum := by
  induction u with
  | nil => simp
  | cons d ds ih =>
    simp only [List.sum_cons]
    exact add_nonneg (h d (by simp)) (ih fun e he => h e (by simp [he]))
theorem run_charge (C b : ℤ) (u : List ℤ) (hb : 0 ≤ b) (hC : 0 ≤ C)
    (h : ∀ d ∈ u, 0 ≤ d) :
    run C u b = some (if u.isEmpty then b else min C (b+u.sum)) := by
  induction u generalizing b with
  | nil => simp [run,hb]
  | cons d ds ih =>
    have hd := h d (by simp)
    have hn : 0 ≤ min C (b+d) := le_min hC (add_nonneg hb hd)
    have hh : ∀ e ∈ ds, 0 ≤ e := fun e he => h e (by simp [he])
    simp only [run, hb, hn, and_self, if_true, List.isEmpty_cons, Bool.false_eq_true, if_false,
      List.sum_cons]
    rw [ih _ hn hh]
    cases ds with
    | nil => simp
    | cons e es =>
      simp only [List.isEmpty_cons, Bool.false_eq_true, if_false, List.sum_cons, Option.some.injEq]
      have hs : 0 ≤ e+es.sum := sum_nonneg (e::es) hh
      rcases le_total C (b+d) with h1|h1
      · rw [min_eq_left h1,min_eq_left (by linarith : C ≤ C+(e+es.sum)),
            min_eq_left (by linarith : C ≤ b+(d+(e+es.sum)))]
      · rw [min_eq_right h1]
        congr 1
        ring
theorem sum_nonpos (u : List ℤ) (h : ∀ d ∈ u, d ≤ 0) : u.sum ≤ 0 := by
  induction u with
  | nil => simp
  | cons d ds ih =>
    simp only [List.sum_cons]
    exact add_nonpos (h d (by simp)) (ih fun e he => h e (by simp [he]))
theorem run_drain (C b : ℤ) (u : List ℤ) (hb : 0 ≤ b) (hC : b ≤ C)
    (h : ∀ d ∈ u, d ≤ 0) :
    run C u b = if 0 ≤ b+u.sum then some (b+u.sum) else none := by
  induction u generalizing b with
  | nil => simp [run,hb]
  | cons d ds ih =>
    have hd := h d (by simp)
    have hh : ∀ e ∈ ds, e ≤ 0 := fun e he => h e (by simp [he])
    have hs : ds.sum ≤ 0 := by
      exact sum_nonpos ds hh
    have hc : b+d ≤ C := by linarith
    simp only [run, min_eq_right hc, hb, true_and,List.sum_cons]
    by_cases hn : 0 ≤ b+d
    · rw [if_pos hn, ih _ hn hc hh]
      rw [add_assoc]
    · rw [if_neg hn,if_neg (by linarith : ¬ 0 ≤ b+(d+ds.sum))]

theorem sum_map_const (u : List ℤ) (M : ℤ) :
    (u.map (fun _ => M)).sum = (u.length:ℤ)*M := by
  induction u with
  | nil => simp
  | cons d ds ih => simp [add_mul,add_comm]
theorem sum_map_sub (u : List ℤ) (M : ℤ) :
    (u.map (fun g => M-g)).sum = (u.length:ℤ)*M-u.sum := by
  induction u with
  | nil => simp
  | cons d ds ih => simp [ih,add_mul]; ring
theorem phase_sum (M : ℤ) (w : List Window) :
    (startPhase M w).sum = (totalLength w:ℤ)*M-totalGap w+selected w ∧
    (endPhase M w).sum = (totalLength w:ℤ)*M-selected w := by
  induction w with
  | nil => simp [startPhase,endPhase,totalLength,totalGap,selected]
  | cons p ps ih =>
    have hl : ((p.1.take p.2).length:ℤ)+(p.1.drop p.2).length=p.1.length := by
      norm_cast
      simp
      omega
    have hs : (p.1.take p.2).sum+(p.1.drop p.2).sum=p.1.sum := by
      simp
    rcases ih with ⟨ih1,ih2⟩
    simp only [startPhase,endPhase,List.flatMap_cons,List.sum_append,sum_map_const,sum_map_sub]
    change _ + _ + (startPhase M ps).sum = _ ∧ _ + _ + (endPhase M ps).sum = _
    rw [ih1,ih2]
    simp only [totalLength,totalGap,selected,List.map_cons,List.sum_cons,Nat.cast_add]
    constructor
    · linear_combination M*hl - hs
    · linear_combination M*hl

theorem phase_length (M : ℤ) (w : List Window) :
    (startPhase M w).length = totalLength w ∧ (endPhase M w).length = totalLength w := by
  induction w with
  | nil => simp [startPhase,endPhase,totalLength]
  | cons p ps ih =>
    rcases ih with ⟨ih1,ih2⟩
    simp only [startPhase,endPhase,List.flatMap_cons,List.length_append,List.length_map]
    change _ + _ + (startPhase M ps).length = _ ∧ _ + _ + (endPhase M ps).length = _
    rw [ih1,ih2]
    simp [totalLength]
    omega
theorem phase_bounds (M : ℤ) (w : List Window) (hM : 0 ≤ M) (hw : legalWindows M w) :
    (∀ z ∈ startPhase M w, 0 ≤ z ∧ z ≤ M) ∧
    (∀ z ∈ endPhase M w, 0 ≤ z ∧ z ≤ M) := by
  induction w with
  | nil => simp [startPhase,endPhase]
  | cons p ps ih =>
    have hp := hw p (by simp)
    have hh : legalWindows M ps := fun p hp => hw p (by simp [hp])
    rcases ih hh with ⟨ih1,ih2⟩
    constructor
    · intro z hz
      simp only [startPhase,List.flatMap_cons,List.mem_append,List.mem_map] at hz
      rcases hz with (⟨g,hg,rfl⟩|⟨g,hg,rfl⟩)|hz
      · exact ⟨hM,le_rfl⟩
      · have hx := hp.2 g (List.mem_of_mem_drop hg); omega
      · exact ih1 z hz
    · intro z hz
      simp only [endPhase,List.flatMap_cons,List.mem_append,List.mem_map] at hz
      rcases hz with (⟨g,hg,rfl⟩|⟨g,hg,rfl⟩)|hz
      · have hx := hp.2 g (List.mem_of_mem_take hg); omega
      · exact ⟨hM,le_rfl⟩
      · exact ih2 z hz
theorem sum_le_length (M : ℤ) (u : List ℤ) (h : ∀ z ∈ u, z ≤ M) :
    u.sum ≤ (u.length:ℤ)*M := by
  induction u with
  | nil => simp
  | cons d ds ih =>
    have hd := h d (by simp)
    have hh := ih (fun z hz => h z (by simp [hz]))
    simp only [List.sum_cons,List.length_cons,Nat.cast_add,Nat.cast_one,add_mul,one_mul]
    linarith
theorem drain_exists (M Q : ℤ) (U : ℕ) (hM : 0 ≤ M) (hQ : 0 ≤ Q)
    (hbound : Q ≤ (U:ℤ)*M) :
    ∃ d : List ℤ, d.length=U ∧ d.sum= -Q ∧ ∀ z ∈ d, -M ≤ z ∧ z ≤ 0 := by
  induction U generalizing Q with
  | zero =>
    simp at hbound
    have h0 : Q=0 := by omega
    subst Q
    exact ⟨[],by simp⟩
  | succ U ih =>
    let g := min M Q
    have hg : 0 ≤ g := le_min hM hQ
    have hgM : g ≤ M := min_le_left ..
    have hgQ : g ≤ Q := min_le_right ..
    have hrem : Q-g ≤ (U:ℤ)*M := by
      simp [g]
      rcases le_total M Q with hl|hl
      · rw [min_eq_left hl]; push_cast at hbound; nlinarith
      · rw [min_eq_right hl]; simp; positivity
    obtain ⟨d,hl,hs,hd⟩ := ih (Q-g) (by omega) hrem
    refine ⟨-g::d,by simp [hl],by simp [hs]; omega,?_⟩
    intro z hz
    simp only [List.mem_cons] at hz
    rcases hz with rfl|hz
    · omega
    · exact hd z hz

theorem run_charge_under (C b : ℤ) (u : List ℤ) (hb : 0 ≤ b) (hC : b+u.sum ≤ C)
    (h : ∀ z ∈ u, 0 ≤ z) : run C u b = some (b+u.sum) := by
  have hc : 0 ≤ C := by have := sum_nonneg u h; omega
  rw [run_charge C b u hb hc h]
  cases u <;> simp_all
def capacity (M : ℤ) (L : ℕ) : ℤ := ((L+1:ℕ):ℤ)*M
def netSchedule (M : ℤ) (w : List Window) (d1 d2 : List ℤ) : List ℤ :=
  startPhase M w ++ d1 ++ List.replicate (totalLength w+1) M ++
    List.replicate (totalLength w+1) (-M) ++ endPhase M w ++ d2 ++
    List.replicate (2*(totalLength w+1)) 0
theorem run_full_charge (M b : ℤ) (U : ℕ) (hU : 0 < U) (hM : 0 ≤ M) (hb : 0 ≤ b) :
    run ((U:ℤ)*M) (List.replicate U M) b = some ((U:ℤ)*M) := by
  rw [run_charge _ _ _ hb (by positivity) (by simp [hM])]
  have hne : (List.replicate U M).isEmpty = false := by cases U <;> simp_all
  simp only [hne,Bool.false_eq_true,if_false,List.sum_replicate,nsmul_eq_mul]
  rw [min_eq_left (by linarith)]
theorem run_full_drain (M : ℤ) (U : ℕ) (hM : 0 ≤ M) :
    run ((U:ℤ)*M) (List.replicate U (-M)) ((U:ℤ)*M) = some 0 := by
  rw [run_drain _ _ _ (by positivity) le_rfl (by simp [hM])]
  simp [List.sum_replicate]
theorem run_zeros (C b : ℤ) (n : ℕ) (hb : 0 ≤ b) (hc : b ≤ C) :
    run C (List.replicate n 0) b = some b := by
  rw [run_charge_under _ _ _ hb (by simpa using hc) (by simp)]
  simp
theorem net_schedule_exact (M : ℤ) (w : List Window) (q : ℤ)
    (d1 d2 : List ℤ) (hM : 0 ≤ M) (hw : legalWindows M w)
    (h1 : d1.sum= -((totalLength w:ℤ)*M-totalGap w+q))
    (h2 : d2.sum= -((totalLength w:ℤ)*M-q))
    (hd1 : ∀ z ∈ d1, z ≤ 0) (hd2 : ∀ z ∈ d2, z ≤ 0) :
    run (capacity M (totalLength w)) (netSchedule M w d1 d2) 0 =
      if selected w=q then some 0 else none := by
  rcases phase_sum M w with ⟨hs1,hs2⟩
  rcases phase_bounds M w hM hw with ⟨hb1,hb2⟩
  rcases phase_length M w with ⟨hl1,hl2⟩
  have b1 := sum_nonneg _ (fun z hz => (hb1 z hz).1)
  have b2 := sum_nonneg _ (fun z hz => (hb2 z hz).1)
  have c1 := sum_le_length M _ (fun z hz => (hb1 z hz).2)
  have c2 := sum_le_length M _ (fun z hz => (hb2 z hz).2)
  rw [hl1] at c1
  rw [hl2] at c2
  have hc1 : (startPhase M w).sum ≤ capacity M (totalLength w) := by
    simp [capacity,add_mul]; linarith
  have hc2 : (endPhase M w).sum ≤ capacity M (totalLength w) := by
    simp [capacity,add_mul]; linarith
  simp only [netSchedule,run_append,Option.bind_assoc]
  rw [run_charge_under _ _ _ (by omega) (by simpa using hc1) (fun z hz => (hb1 z hz).1)]
  simp only [zero_add,Option.bind]
  rw [run_drain _ _ _ b1 hc1 hd1]
  rw [h1,hs1]
  have hsub : (↑(totalLength w) * M - totalGap w + selected w) +
      -(↑(totalLength w) * M - totalGap w + q) = selected w-q := by ring
  rw [hsub]
  by_cases hy : 0 ≤ selected w-q
  · simp only [hy,if_true]
    have hc : capacity M (totalLength w) = ((totalLength w+1:ℕ):ℤ)*M := rfl
    rw [hc,run_full_charge M _ _ (by omega) hM hy]
    dsimp only
    rw [run_full_drain M _ hM]
    dsimp only
    rw [run_charge_under _ _ _ (by omega) (by simpa [hc] using hc2) (fun z hz => (hb2 z hz).1)]
    simp only [zero_add]
    rw [run_drain _ _ _ b2 (by simpa [hc] using hc2) hd2,h2,hs2]
    have hh : (↑(totalLength w)*M-selected w)+ -(↑(totalLength w)*M-q)=q-selected w := by ring
    rw [hh]
    by_cases hx : selected w=q
    · subst q
      simp only [sub_self,le_refl,if_true]
      exact run_zeros _ _ _ (by omega) (by positivity)
    · have hx' : ¬ selected w ≤ q := by omega
      simp [hx,hx']
  · have hx : selected w ≠ q := by omega
    have hy' : ¬ q ≤ selected w := by omega
    simp [hy',hx]

def pref (l : ℕ → ℕ) (i : ℕ) : ℕ := ∑ h ∈ Finset.range i, l h
theorem prefix_succ (l : ℕ → ℕ) (i : ℕ) :
    pref l (i+1)=pref l i+l i := by simp [pref,Finset.sum_range_succ]
theorem prefix_mono (l : ℕ → ℕ) : Monotone (pref l) := by
  intro i j hij
  exact Finset.sum_le_sum_of_subset (Finset.range_subset_range.mpr hij)
def start (l x : ℕ → ℕ) (i : ℕ) := pref l i+x i
def duration (l : ℕ → ℕ) (m : ℕ) := pref l m+3*(pref l m+1)
def active (l x : ℕ → ℕ) (m i t : ℕ) : Prop :=
  start l x i ≤ t ∧ t < start l x i+duration l m
theorem start_bounds (l x : ℕ → ℕ) (m i : ℕ) (hi : i<m)
    (hx : ∀ h<m, x h≤l h) :
    pref l i ≤ start l x i ∧ start l x i ≤ pref l (i+1) ∧ start l x i≤pref l m := by
  have hm := prefix_mono l (show i+1≤m by omega)
  rw [prefix_succ] at hm
  unfold start
  rw [prefix_succ]
  have := hx i hi
  omega
theorem first_active (l x : ℕ → ℕ) (m i h j : ℕ) (hi : i<m) (hh : h<m)
    (hj : j<l i) (hx : ∀ h<m, x h≤l h) :
    active l x m h (pref l i+j) ↔ h < i ∨ h=i ∧ x i≤j := by
  obtain ⟨hs1,hs2,hs3⟩ := start_bounds l x m h hh hx
  have hb := prefix_mono l (show i+1≤m by omega)
  rw [prefix_succ] at hb
  have hfin : pref l i+j < start l x h+duration l m := by unfold duration; omega
  unfold active
  rw [and_iff_left hfin]
  rcases lt_trichotomy h i with hlt|heq|hgt
  · have := prefix_mono l (show h+1 ≤ i by omega)
    omega
  · subst h
    unfold start
    omega
  · have := prefix_mono l (show i+1 ≤ h by omega)
    rw [prefix_succ] at this
    omega
theorem second_active (l x : ℕ → ℕ) (m i h j : ℕ) (_hi : i<m) (hh : h<m)
    (hj : j<l i) (hx : ∀ h<m, x h≤l h) :
    active l x m h (duration l m+pref l i+j) ↔ i < h ∨ h=i ∧ j<x i := by
  obtain ⟨hs1,hs2,hs3⟩ := start_bounds l x m h hh hx
  have hs : start l x h ≤ duration l m+pref l i+j := by unfold duration; omega
  unfold active
  rw [and_iff_right hs]
  rcases lt_trichotomy h i with hlt|heq|hgt
  · have := prefix_mono l (show h+1 ≤ i by omega)
    omega
  · subst h
    unfold start
    omega
  · have := prefix_mono l (show i+1 ≤ h by omega)
    rw [prefix_succ] at this
    omega
theorem middle_active (l x : ℕ → ℕ) (m h t : ℕ) (hh : h<m)
    (ht1 : pref l m≤t) (ht2 : t<duration l m)
    (hx : ∀ h<m, x h≤l h) :
    active l x m h t := by
  obtain ⟨_,_,hs⟩ := start_bounds l x m h hh hx
  exact ⟨by omega,by omega⟩
theorem after_inactive (l x : ℕ → ℕ) (m h t : ℕ) (hh : h<m)
    (ht : duration l m+pref l m≤t) (hx : ∀ h<m, x h≤l h) :
    ¬ active l x m h t := by
  obtain ⟨_,_,hs⟩ := start_bounds l x m h hh hx
  unfold active
  omega
theorem clipped_forecast (M g E : ℤ) (u : Bool)
    (hg : 0 ≤ g ∧ g ≤ M) :
    min M ((E+2*M-g)-(E+if u then M else 0)) = if u then M-g else M := by
  cases u <;> simp <;> omega

noncomputable def activeCount (l x : ℕ → ℕ) (m t : ℕ) : ℕ := by
  classical
  exact ((Finset.range m).filter (fun h => active l x m h t)).card
theorem count_first (l x : ℕ → ℕ) (m i j : ℕ) (hi : i<m) (hj : j<l i)
    (hx : ∀ h<m, x h≤l h) :
    activeCount l x m (pref l i+j)=i+(if x i≤j then 1 else 0) := by
  classical
  unfold activeCount
  have he : (Finset.range m).filter (fun h => active l x m h (pref l i+j)) =
    Finset.range i ∪ (if x i≤j then {i} else ∅) := by
    ext h
    simp only [Finset.mem_filter,Finset.mem_range,Finset.mem_union]
    by_cases hh : h<m
    · rw [first_active l x m i h j hi hh hj hx]
      by_cases hxj : x i≤j <;> simp [hh,hxj]
    · have hni : ¬ h < i := by omega
      have hne : h≠i := by omega
      by_cases hxj : x i≤j <;> simp [hh,hni,hne,hxj]
  rw [he,Finset.card_union_of_disjoint]
  · by_cases h : x i≤j <;> simp [h]
  · by_cases h : x i≤j <;> simp [h]
theorem count_second (l x : ℕ → ℕ) (m i j : ℕ) (hi : i<m) (hj : j<l i)
    (hx : ∀ h<m, x h≤l h) :
    activeCount l x m (duration l m+pref l i+j)=m-(i+1)+(if j<x i then 1 else 0) := by
  classical
  unfold activeCount
  have he : (Finset.range m).filter (fun h => active l x m h (duration l m+pref l i+j)) =
    (Finset.range m \ Finset.range (i+1)) ∪ (if j<x i then {i} else ∅) := by
    ext h
    simp only [Finset.mem_filter,Finset.mem_range,Finset.mem_union,Finset.mem_sdiff]
    by_cases hh : h<m
    · rw [second_active l x m i h j hi hh hj hx]
      by_cases hxj : j<x i <;> simp [hh,hxj]
    · have hne : h≠i := by omega
      by_cases hxj : j<x i <;> simp [hh,hne,hxj]
  rw [he,Finset.card_union_of_disjoint]
  · rw [Finset.card_sdiff]
    have hsub : Finset.range (i+1) ⊆ Finset.range m := Finset.range_subset_range.mpr (by omega)
    rw [Finset.inter_eq_left.mpr hsub]
    by_cases h : j<x i <;> simp [h]
  · by_cases h : j<x i <;> simp [h]
def forecastFirst (M g : ℤ) (i : ℕ) := ((i+1:ℕ):ℤ)*M+2*M-g
def forecastSecond (M g : ℤ) (m i : ℕ) := ((m-i:ℕ):ℤ)*M+2*M-g
noncomputable def demand (M : ℤ) (l x : ℕ → ℕ) (m t : ℕ) :=
  ((activeCount l x m t+1:ℕ):ℤ)*M
theorem first_slot (M g : ℤ) (l x : ℕ → ℕ) (m i j : ℕ) (hi : i<m) (hj : j<l i)
    (hx : ∀ h<m, x h≤l h) (hg : 0 ≤ g ∧ g≤M) :
    min M (forecastFirst M g i-demand M l x m (pref l i+j)) =
      if x i≤j then M-g else M := by
  unfold forecastFirst demand
  rw [count_first l x m i j hi hj hx]
  by_cases h : x i≤j <;> simp [h,add_mul] <;> omega
theorem second_slot (M g : ℤ) (l x : ℕ → ℕ) (m i j : ℕ) (hi : i<m) (hj : j<l i)
    (hx : ∀ h<m, x h≤l h) (hg : 0 ≤ g ∧ g≤M) :
    min M (forecastSecond M g m i-demand M l x m (duration l m+pref l i+j)) =
      if j<x i then M-g else M := by
  unfold forecastSecond demand
  rw [count_second l x m i j hi hj hx]
  have hh : m-(i+1)+1=m-i := by omega
  by_cases h : j<x i
  · simp only [h,if_true]
    have hh' : m-(i+1)+1+1=m-i+1 := by omega
    rw [hh']
    push_cast
    simp [add_mul]
    omega
  · simp only [h,if_false,add_zero]
    rw [hh]
    simp
    omega

theorem gap_bound (M : ℤ) (w : List Window) (hw : legalWindows M w) :
    0 ≤ totalGap w ∧ totalGap w ≤ (totalLength w:ℤ)*M := by
  induction w with
  | nil => simp [totalGap,totalLength]
  | cons p ps ih =>
    have hp := hw p (by simp)
    have hh : legalWindows M ps := fun p hp => hw p (by simp [hp])
    obtain ⟨h0,h1⟩ := ih hh
    have h2 := sum_nonneg p.1 (fun g hg => (hp.2 g hg).1)
    have h3 := sum_le_length M p.1 (fun g hg => (hp.2 g hg).2)
    simp only [totalGap,totalLength,List.map_cons,List.sum_cons,Nat.cast_add]
    constructor
    · change 0 ≤ p.1.sum + totalGap ps
      omega
    · change p.1.sum + totalGap ps ≤ ((p.1.length:ℤ)+totalLength ps)*M
      rw [add_mul]; linarith
theorem net_schedule_length (M : ℤ) (w : List Window) (d1 d2 : List ℤ)
    (h1 : d1.length=totalLength w+1) (h2 : d2.length=totalLength w+1) :
    (netSchedule M w d1 d2).length=2*(totalLength w+3*(totalLength w+1)) := by
  obtain ⟨hl1,hl2⟩ := phase_length M w
  simp [netSchedule,hl1,hl2,h1,h2]
  omega
theorem exact_drains_exist (M : ℤ) (w : List Window) (q : ℤ)
    (hM : 0 ≤ M) (hw : legalWindows M w) (hq0 : 0 ≤ q) (hq1 : q ≤ totalGap w) :
    ∃ d1 d2 : List ℤ, d1.length=totalLength w+1 ∧ d2.length=totalLength w+1 ∧
      (∀ z ∈ d1, -M≤z ∧ z≤0) ∧ (∀ z ∈ d2, -M≤z ∧ z≤0) ∧
      (netSchedule M w d1 d2).length=2*(totalLength w+3*(totalLength w+1)) ∧
      run (capacity M (totalLength w)) (netSchedule M w d1 d2) 0 =
        if selected w=q then some 0 else none := by
  obtain ⟨hG0,hG1⟩ := gap_bound M w hw
  obtain ⟨d1,hl1,hs1,hd1⟩ := drain_exists M
    ((totalLength w:ℤ)*M-totalGap w+q) (totalLength w+1) hM
    (by linarith) (by push_cast; rw [add_mul]; linarith)
  obtain ⟨d2,hl2,hs2,hd2⟩ := drain_exists M
    ((totalLength w:ℤ)*M-q) (totalLength w+1) hM
    (by linarith) (by push_cast; rw [add_mul]; linarith)
  refine ⟨d1,d2,hl1,hl2,hd1,hd2,net_schedule_length M w d1 d2 hl1 hl2,?_⟩
  exact net_schedule_exact M w q d1 d2 hM hw hs1 hs2
    (fun z hz => (hd1 z hz).2) (fun z hz => (hd2 z hz).2)
theorem sentinel_count (D t : ℕ) (ht : t<2*D) :
    (if t<D then 1 else 0)+(if D≤t ∧ t<D+D then 1 else 0)= (1:ℕ) := by
  by_cases h : t<D
  · have hn : ¬(D≤t ∧ t<D+D) := by omega
    simp [h,hn]
  · have hn : D≤t ∧ t<D+D := by omega
    simp [h,hn]
theorem count_middle (l x : ℕ → ℕ) (m t : ℕ)
    (ht1 : pref l m≤t) (ht2 : t<duration l m)
    (hx : ∀ h<m, x h≤l h) : activeCount l x m t=m := by
  classical
  unfold activeCount
  rw [Finset.filter_true_of_mem]
  · simp
  · intro h hh
    exact middle_active l x m h t (Finset.mem_range.mp hh) ht1 ht2 hx
theorem count_after (l x : ℕ → ℕ) (m t : ℕ)
    (ht : duration l m+pref l m≤t) (hx : ∀ h<m, x h≤l h) :
    activeCount l x m t=0 := by
  classical
  unfold activeCount
  rw [Finset.filter_false_of_mem]
  · simp
  · intro h hh
    exact after_inactive l x m h t (Finset.mem_range.mp hh) ht hx
theorem middle_slot (M d : ℤ) (l x : ℕ → ℕ) (m t : ℕ)
    (ht1 : pref l m≤t) (ht2 : t<duration l m)
    (hx : ∀ h<m, x h≤l h) (hd : d≤M) :
    min M (((m+1:ℕ):ℤ)*M+d-demand M l x m t)=d := by
  simp [demand,count_middle l x m t ht1 ht2 hx,min_eq_right hd]
theorem after_slot (M d : ℤ) (l x : ℕ → ℕ) (m t : ℕ)
    (ht : duration l m+pref l m≤t) (hx : ∀ h<m, x h≤l h) (hd : d≤M) :
    min M (M+d-demand M l x m t)=d := by
  simp [demand,count_after l x m t ht hx,min_eq_right hd]

def block (M : ℤ) (b : Bool) (p : Window) : List ℤ :=
    (p.1.take p.2).map (if b then fun _ => M else fun g => M-g) ++
    (p.1.drop p.2).map (if b then fun g => M-g else fun _ => M)
theorem block_length (M : ℤ) (b : Bool) (p : Window) : (block M b p).length=p.1.length := by
  simp [block]
  omega
theorem block_index (M : ℤ) (b : Bool) (p : Window) (j : ℕ) (hj : j<p.1.length)
    (hx : p.2≤p.1.length) :
    (block M b p)[j]?=some (if (if b then p.2≤j else j<p.2) then M-(p.1)[j]! else M) := by
  unfold block
  by_cases h : j<p.2
  · rw [List.getElem?_append_left (by simpa [List.length_take,min_eq_left hx] using h),
      List.getElem?_map,List.getElem?_take,if_pos h,List.getElem?_eq_getElem hj,getElem!_pos p.1 j hj]
    cases b <;> simp [h,show ¬p.2≤j by omega]
  · rw [List.getElem?_append_right (by simp [List.length_take,min_eq_left hx]; omega),
      List.getElem?_map,List.length_map,List.length_take,min_eq_left hx,List.getElem?_drop]
    have hh : p.2+(j-p.2)=j := by omega
    rw [hh,List.getElem?_eq_getElem hj,getElem!_pos p.1 j hj]
    cases b <;> simp [h,show p.2≤j by omega]
def winLength (w : List Window) (i : ℕ) := (w[i]!).1.length
def winChoice (w : List Window) (i : ℕ) := (w[i]!).2
theorem pref_cons (p : Window) (w : List Window) (i : ℕ) :
    pref (winLength (p::w)) (i+1)=p.1.length+pref (winLength w) i := by
  unfold pref
  rw [Finset.sum_range_succ']
  simp [winLength,add_comm]
theorem pref_total (w : List Window) : pref (winLength w) w.length=totalLength w := by
  induction w with
  | nil => simp [pref,totalLength]
  | cons p ps ih =>
    simp only [List.length_cons,pref_cons,ih,totalLength,List.map_cons,List.sum_cons]
theorem windows_choice (M : ℤ) (w : List Window) (hw : legalWindows M w) :
    ∀ h<w.length, winChoice w h≤winLength w h := by
  intro h hh
  have hp : w[h]! ∈ w := by rw [getElem!_pos w h hh]; exact List.getElem_mem ..
  exact (hw _ hp).1
theorem flat_phase_index (M : ℤ) (b : Bool) (w : List Window) (i j : ℕ)
    (hi : i<w.length) (hj : j<winLength w i) (hw : legalWindows M w) :
    (w.flatMap (block M b))[pref (winLength w) i+j]? =
      some (if (if b then winChoice w i≤j else j<winChoice w i) then M-((w[i]!).1)[j]! else M) := by
  induction w generalizing i with
  | nil => simp at hi
  | cons p ps ih =>
    cases i with
    | zero =>
      have hp := hw p (by simp)
      simp only [List.flatMap_cons,pref,Finset.range_zero,Finset.sum_empty,zero_add,winChoice,
        List.getElem!_cons_zero]
      have hj' : j<p.1.length := by simpa [winLength] using hj
      rw [List.getElem?_append_left (by simpa [block_length] using hj')]
      exact block_index M b p j hj' hp.1
    | succ i =>
      have hi' : i<ps.length := by simpa using hi
      have hj' : j<winLength ps i := by simpa [winLength] using hj
      have hh : legalWindows M ps := fun p hp => hw p (by simp [hp])
      simp only [List.flatMap_cons,pref_cons]
      rw [List.getElem?_append_right (by rw [block_length]; omega),block_length]
      have he : p.1.length+pref (winLength ps) i+j-p.1.length=pref (winLength ps) i+j := by omega
      rw [he]
      simpa [winChoice] using ih i hi' hj' hh
theorem flat_start_eq (M : ℤ) (w : List Window) : w.flatMap (block M true)=startPhase M w := by
  rfl
theorem flat_end_eq (M : ℤ) (w : List Window) : w.flatMap (block M false)=endPhase M w := by
  rfl
theorem phase_actual_first (M : ℤ) (w : List Window) (i j : ℕ)
    (hi : i<w.length) (hj : j<winLength w i) (hw : legalWindows M w) :
    (startPhase M w)[pref (winLength w) i+j]? =
      some (min M (forecastFirst M ((w[i]!).1)[j]! i -
        demand M (winLength w) (winChoice w) w.length (pref (winLength w) i+j))) := by
  have hp : w[i]! ∈ w := by rw [getElem!_pos w i hi]; exact List.getElem_mem ..
  have hg : ((w[i]!).1)[j]! ∈ (w[i]!).1 := by
    rw [getElem!_pos (w[i]!).1 j hj]
    exact List.getElem_mem ..
  rw [first_slot _ _ _ _ _ _ _ hi hj (windows_choice M w hw) ((hw _ hp).2 _ hg), ←flat_start_eq]
  exact flat_phase_index M true w i j hi hj hw
theorem phase_actual_second (M : ℤ) (w : List Window) (i j : ℕ)
    (hi : i<w.length) (hj : j<winLength w i) (hw : legalWindows M w) :
    (endPhase M w)[pref (winLength w) i+j]? =
      some (min M (forecastSecond M ((w[i]!).1)[j]! w.length i -
        demand M (winLength w) (winChoice w) w.length
          (duration (winLength w) w.length+pref (winLength w) i+j))) := by
  have hp : w[i]! ∈ w := by rw [getElem!_pos w i hi]; exact List.getElem_mem ..
  have hg : ((w[i]!).1)[j]! ∈ (w[i]!).1 := by
    rw [getElem!_pos (w[i]!).1 j hj]
    exact List.getElem_mem ..
  rw [second_slot _ _ _ _ _ _ _ hi hj (windows_choice M w hw) ((hw _ hp).2 _ hg), ←flat_end_eq]
  exact flat_phase_index M false w i j hi hj hw

theorem owner_exists (l : ℕ → ℕ) (m t : ℕ) (ht : t<pref l m) :
    ∃ i, i<m ∧ pref l i≤t ∧ t<pref l (i+1) := by
  induction m with
  | zero => simp [pref] at ht
  | succ m ih =>
    by_cases hm : t<pref l m
    · obtain ⟨i,hi,ha,hb⟩ := ih hm
      exact ⟨i,by omega,ha,hb⟩
    · exact ⟨m,by omega,by omega,ht⟩
theorem owner_unique (l : ℕ → ℕ) (i h t : ℕ)
    (hi : pref l i≤t ∧ t<pref l (i+1)) (hh : pref l h≤t ∧ t<pref l (h+1)) :
    i=h := by
  rcases lt_trichotomy i h with hlt|heq|hgt
  · have := prefix_mono l (show i+1≤h by omega)
    omega
  · exact heq
  · have := prefix_mono l (show h+1 ≤ i by omega)
    omega
noncomputable def owner (l : ℕ → ℕ) (m t : ℕ) : ℕ := by
  classical
  exact if h : ∃ i, i<m ∧ pref l i≤t ∧ t<pref l (i+1) then h.choose else 0
theorem owner_spec (l : ℕ → ℕ) (m t : ℕ) (ht : t<pref l m) :
    owner l m t<m ∧ pref l (owner l m t)≤t ∧ t<pref l (owner l m t+1) := by
  classical
  unfold owner
  rw [dif_pos (owner_exists l m t ht)]
  exact (owner_exists l m t ht).choose_spec
theorem owner_at (l : ℕ → ℕ) (m i j : ℕ) (hi : i<m) (hj : j<l i) :
    owner l m (pref l i+j)=i := by
  have hb : pref l i+j<pref l (i+1) := by rw [prefix_succ]; omega
  have hc := prefix_mono l (show i+1≤m by omega)
  have ho := owner_spec l m (pref l i+j) (by omega)
  exact owner_unique l _ i _ ho.2 ⟨by omega,hb⟩
noncomputable def phaseForecast (M : ℤ) (b : Bool) (w : List Window) (t : ℕ) : ℤ :=
  let i := owner (winLength w) w.length t
  let j := t-pref (winLength w) i
  let g := ((w[i]!).1)[j]!
  if b then forecastFirst M g i else forecastSecond M g w.length i
theorem phase_forecast_at (M : ℤ) (b : Bool) (w : List Window) (i j : ℕ)
    (hi : i<w.length) (hj : j<winLength w i) :
    phaseForecast M b w (pref (winLength w) i+j) =
      if b then forecastFirst M ((w[i]!).1)[j]! i else forecastSecond M ((w[i]!).1)[j]! w.length i := by
  unfold phaseForecast
  rw [owner_at _ _ _ _ hi hj]
  have he : pref (winLength w) i+j-pref (winLength w) i=j := by omega
  dsimp only
  rw [he]
theorem phase_forecast_independent (M : ℤ) (b : Bool) (u w : List Window)
    (h : u.map Prod.fst=w.map Prod.fst) (t : ℕ) :
    phaseForecast M b u t=phaseForecast M b w t := by
  have hl : u.length=w.length := by simpa using congrArg List.length h
  have hg : ∀ i : ℕ, (u[i]!).1=(w[i]!).1 := by
    intro i
    by_cases hi : i<u.length
    · have hw : i<w.length := by omega
      have he := congrArg (fun v : List (List ℤ) => v[i]?) h
      simp only [List.getElem?_map,List.getElem?_eq_getElem hi,List.getElem?_eq_getElem hw,
        Option.map_some,Option.some.injEq] at he
      simpa [getElem!_pos u i hi,getElem!_pos w i hw] using he
    · have hw : w.length ≤ i := by omega
      simp [List.getElem!_eq_getElem?_getD,List.getElem?_eq_none (by omega : u.length ≤ i),List.getElem?_eq_none hw]
  have hh : winLength u=winLength w := funext fun i => congrArg List.length (hg i)
  simp only [phaseForecast,hh,hl,hg]
theorem phase_run_list (M : ℤ) (b : Bool) (w : List Window) (hw : legalWindows M w) :
    (List.range (totalLength w)).map (fun t =>
      min M (phaseForecast M b w t-
        demand M (winLength w) (winChoice w) w.length
          (if b then t else duration (winLength w) w.length+t))) =
    if b then startPhase M w else endPhase M w := by
  apply List.ext_getElem?
  intro t
  have hp := pref_total w
  by_cases ht : t<totalLength w
  · obtain ⟨i,hi,ha,hb⟩ := owner_exists (winLength w) w.length t (by omega)
    let j := t-pref (winLength w) i
    have hj : j<winLength w i := by rw [prefix_succ] at hb; dsimp [j]; omega
    have he : pref (winLength w) i+j=t := by dsimp [j]; omega
    simp only [List.getElem?_map,List.getElem?_range ht,Option.map_some]
    rw [←he,phase_forecast_at M b w i j hi hj]
    cases b
    · simp only [Bool.false_eq_true,if_false]
      rw [phase_actual_second M w i j hi hj hw]
      rw [Nat.add_assoc]
    · simp only [if_true]
      rw [phase_actual_first M w i j hi hj hw]
  · have hl := phase_length M w
    rw [List.getElem?_eq_none (by simpa using (show totalLength w≤t by omega))]
    cases b <;> simp only [Bool.false_eq_true,if_false,if_true] <;>
      rw [List.getElem?_eq_none (by omega)]

noncomputable def realize (M : ℤ) (l x : ℕ → ℕ) (m : ℕ) : ℕ → List ℤ → List ℤ
  | _,[] => []
  | t,f::fs => min M (f-demand M l x m t)::realize M l x m (t+1) fs
theorem realize_length (M : ℤ) (l x : ℕ → ℕ) (m t : ℕ) (fs : List ℤ) :
    (realize M l x m t fs).length=fs.length := by
  induction fs generalizing t with
  | nil => rfl
  | cons f fs ih => simp [realize,ih]
theorem realize_append (M : ℤ) (l x : ℕ → ℕ) (m t : ℕ) (u v : List ℤ) :
    realize M l x m t (u++v)=realize M l x m t u++realize M l x m (t+u.length) v := by
  induction u generalizing t with
  | nil => simp [realize]
  | cons f fs ih =>
    simp only [List.cons_append,realize,List.length_cons,ih,List.cons.injEq,true_and]
    rw [show t+1+fs.length=t+(fs.length+1) by omega]
theorem realize_index (M : ℤ) (l x : ℕ → ℕ) (m t : ℕ) (fs : List ℤ) (j : ℕ) :
    (realize M l x m t fs)[j]? = fs[j]?.map (fun f => min M (f-demand M l x m (t+j))) := by
  induction fs generalizing t j with
  | nil => simp [realize]
  | cons f fs ih =>
    cases j with
    | zero => simp [realize]
    | succ j =>
      simp only [realize,List.getElem?_cons_succ,ih]
      rw [show t+1+j=t+(j+1) by omega]
theorem realize_phase (M : ℤ) (b : Bool) (w : List Window) (hw : legalWindows M w) :
    realize M (winLength w) (winChoice w) w.length
      (if b then 0 else duration (winLength w) w.length)
      ((List.range (totalLength w)).map (phaseForecast M b w)) =
      if b then startPhase M w else endPhase M w := by
  rw [←phase_run_list M b w hw]
  apply List.ext_getElem?
  intro j
  rw [realize_index,List.getElem?_map,List.getElem?_map]
  by_cases hj : j<totalLength w
  · rw [List.getElem?_range hj]
    cases b <;> simp
  · rw [List.getElem?_eq_none (by simpa using (show totalLength w≤j by omega))]
    rfl
theorem realize_middle (M : ℤ) (l x : ℕ → ℕ) (m t : ℕ) (ds : List ℤ)
    (ht : pref l m≤t) (hend : t+ds.length≤duration l m)
    (hx : ∀ h<m, x h≤l h) (hd : ∀ z ∈ ds, z≤M) :
    realize M l x m t (ds.map (fun z => ((m+1:ℕ):ℤ)*M+z))=ds := by
  induction ds generalizing t with
  | nil => rfl
  | cons d ds ih =>
    simp only [List.map_cons,realize,List.cons.injEq]
    simp only [List.length_cons] at hend
    constructor
    · exact middle_slot M d l x m t ht (by omega) hx (hd d (by simp))
    · exact ih (t+1) (by omega) (by omega) (fun z hz => hd z (by simp [hz]))
theorem realize_after (M : ℤ) (l x : ℕ → ℕ) (m t : ℕ) (ds : List ℤ)
    (ht : duration l m+pref l m≤t) (hx : ∀ h<m, x h≤l h) (hd : ∀ z ∈ ds, z≤M) :
    realize M l x m t (ds.map (fun z => M+z))=ds := by
  induction ds generalizing t with
  | nil => rfl
  | cons d ds ih =>
    simp only [List.map_cons,realize,List.cons.injEq]
    constructor
    · exact after_slot M d l x m t ht hx (hd d (by simp))
    · exact ih (t+1) (by omega) (fun z hz => hd z (by simp [hz]))
def midSteps (M : ℤ) (U : ℕ) (d1 : List ℤ) : List ℤ :=
  d1 ++ List.replicate U M ++ List.replicate U (-M)
def lastSteps (U : ℕ) (d2 : List ℤ) : List ℤ := d2 ++ List.replicate (2*U) 0
noncomputable def fullForecast (M : ℤ) (w : List Window) (d1 d2 : List ℤ) : List ℤ :=
    (List.range (totalLength w)).map (phaseForecast M true w) ++
    (midSteps M (totalLength w+1) d1).map (fun z => ((w.length+1:ℕ):ℤ)*M+z) ++
    (List.range (totalLength w)).map (phaseForecast M false w) ++
    (lastSteps (totalLength w+1) d2).map (fun z => M+z)
theorem realize_full (M : ℤ) (w : List Window) (d1 d2 : List ℤ) (hM : 0≤M)
    (hw : legalWindows M w)
    (h1 : d1.length=totalLength w+1) (h2 : d2.length=totalLength w+1)
    (hd1 : ∀ z ∈ d1, z≤0) (hd2 : ∀ z ∈ d2, z≤0) :
    realize M (winLength w) (winChoice w) w.length 0 (fullForecast M w d1 d2) =
      netSchedule M w d1 d2 := by
  have hp := pref_total w
  have hd : duration (winLength w) w.length=totalLength w+3*(totalLength w+1) := by simp [duration,hp]
  have hx := windows_choice M w hw
  have hm : ∀ z ∈ midSteps M (totalLength w+1) d1, z≤M := by
    intro z hz
    simp only [midSteps,List.mem_append,List.mem_replicate] at hz
    rcases hz with (hz|⟨_,rfl⟩)|⟨_,rfl⟩
    · exact le_trans (hd1 z hz) hM
    · exact le_rfl
    · omega
  have he : ∀ z ∈ lastSteps (totalLength w+1) d2, z≤M := by
    intro z hz
    simp only [lastSteps,List.mem_append,List.mem_replicate] at hz
    rcases hz with hz|⟨_,rfl⟩
    · exact le_trans (hd2 z hz) hM
    · exact hM
  have hmL : (midSteps M (totalLength w+1) d1).length=3*(totalLength w+1) := by
    simp [midSteps,h1]; omega
  have hmid := realize_middle M (winLength w) (winChoice w) w.length (totalLength w)
    (midSteps M (totalLength w+1) d1) (by omega) (by omega) hx hm
  have hend := realize_after M (winLength w) (winChoice w) w.length
    (duration (winLength w) w.length+totalLength w) (lastSteps (totalLength w+1) d2)
    (by omega) hx he
  have hf1 := realize_phase M true w hw
  have hf2 := realize_phase M false w hw
  simp only [if_true] at hf1
  simp only [Bool.false_eq_true,if_false] at hf2
  simp only [fullForecast,realize_append,List.length_map,List.length_range,List.length_append,zero_add,hmL]
  rw [hf1,hmid,←hd,hf2,hend]
  simp [netSchedule,midSteps,lastSteps,List.append_assoc]

theorem totals_independent (u w : List Window) (h : u.map Prod.fst=w.map Prod.fst) :
    totalLength u=totalLength w ∧ totalGap u=totalGap w := by
  constructor
  · simpa [totalLength,List.map_map,Function.comp_def] using congrArg (fun v : List (List ℤ) => (v.map List.length).sum) h
  · simpa [totalGap,List.map_map,Function.comp_def] using congrArg (fun v : List (List ℤ) => (v.map List.sum).sum) h
theorem forecast_independent (M : ℤ) (u w : List Window) (d1 d2 : List ℤ)
    (h : u.map Prod.fst=w.map Prod.fst) :
    fullForecast M u d1 d2=fullForecast M w d1 d2 := by
  obtain ⟨hl,hg⟩ := totals_independent u w h
  have hm : u.length=w.length := by simpa using congrArg List.length h
  have hf : ∀ b, phaseForecast M b u=phaseForecast M b w :=
    fun b => funext (phase_forecast_independent M b u w h)
  simp [fullForecast,hl,hm,hf]
theorem phase_forecast_nonneg (M : ℤ) (b : Bool) (w : List Window) (t : ℕ)
    (ht : t<totalLength w) (hM : 0≤M) (hw : legalWindows M w) :
    0≤phaseForecast M b w t := by
  have hp := pref_total w
  obtain ⟨i,hi,ha,hb⟩ := owner_exists (winLength w) w.length t (by omega)
  let j := t-pref (winLength w) i
  have hj : j<winLength w i := by rw [prefix_succ] at hb; dsimp [j]; omega
  have he : pref (winLength w) i+j=t := by dsimp [j]; omega
  have hp' : w[i]! ∈ w := by rw [getElem!_pos w i hi]; exact List.getElem_mem ..
  have hg : ((w[i]!).1)[j]! ∈ (w[i]!).1 := by rw [getElem!_pos (w[i]!).1 j hj]; exact List.getElem_mem ..
  have hz := (hw _ hp').2 _ hg
  rw [←he,phase_forecast_at M b w i j hi hj]
  cases b
  · simp only [Bool.false_eq_true,if_false,forecastSecond]
    have hpos : 0≤((w.length-i:ℕ):ℤ)*M := by positivity
    linarith [hz.2]
  · simp only [if_true,forecastFirst]
    have hpos : 0≤((i+1:ℕ):ℤ)*M := by positivity
    linarith [hz.2]
theorem full_forecast_nonneg (M : ℤ) (w : List Window) (d1 d2 : List ℤ)
    (hM : 0≤M) (hw : legalWindows M w)
    (hd1 : ∀ z ∈ d1, -M≤z) (hd2 : ∀ z ∈ d2, -M≤z) :
    ∀ f ∈ fullForecast M w d1 d2, 0≤f := by
  intro f hf
  simp only [fullForecast,List.mem_append,List.mem_map,List.mem_range] at hf
  rcases hf with ((⟨t,ht,rfl⟩|⟨z,hz,rfl⟩)|⟨t,ht,rfl⟩)|⟨z,hz,rfl⟩
  · exact phase_forecast_nonneg M true w t ht hM hw
  · simp only [midSteps,List.mem_append,List.mem_replicate] at hz
    have h : -M≤z := by
      rcases hz with (hz|⟨_,rfl⟩)|⟨_,rfl⟩
      · exact hd1 z hz
      · omega
      · omega
    push_cast
    have hp : 0≤(w.length:ℤ)*M := by positivity
    nlinarith
  · exact phase_forecast_nonneg M false w t ht hM hw
  · simp only [lastSteps,List.mem_append,List.mem_replicate] at hz
    rcases hz with hz|⟨_,rfl⟩
    · have := hd2 z hz; omega
    · omega
/-- A single nonnegative integral forecast with the same duration, demand, capacity
    and loading cap works for every choice vector on the given gap lists. -/
theorem homogeneous_schedule (M : ℤ) (w : List Window) (q : ℤ)
    (hM : 0<M) (hw : legalWindows M w) (hq0 : 0≤q) (hq1 : q≤totalGap w) :
    ∃ F : List ℤ,
      F.length=2*(totalLength w+3*(totalLength w+1)) ∧
      (∀ f ∈ F, 0≤f) ∧
      ∀ u : List Window, legalWindows M u → u.map Prod.fst=w.map Prod.fst →
        run (capacity M (totalLength w))
          (realize M (winLength u) (winChoice u) u.length 0 F) 0 =
          if selected u=q then some 0 else none := by
  obtain ⟨hG0,hG1⟩ := gap_bound M w hw
  obtain ⟨d1,hl1,hs1,hd1⟩ := drain_exists M
    ((totalLength w:ℤ)*M-totalGap w+q) (totalLength w+1) (by omega)
    (by linarith) (by push_cast; rw [add_mul]; linarith)
  obtain ⟨d2,hl2,hs2,hd2⟩ := drain_exists M
    ((totalLength w:ℤ)*M-q) (totalLength w+1) (by omega)
    (by linarith) (by push_cast; rw [add_mul]; linarith)
  let F := fullForecast M w d1 d2
  have hr := realize_full M w d1 d2 (by omega) hw hl1 hl2
    (fun z hz => (hd1 z hz).2) (fun z hz => (hd2 z hz).2)
  have hlen : F.length=2*(totalLength w+3*(totalLength w+1)) := by
    have hlen' := congrArg List.length hr
    rw [realize_length,net_schedule_length M w d1 d2 hl1 hl2] at hlen'
    exact hlen'
  refine ⟨F,hlen,full_forecast_nonneg M w d1 d2 (by omega) hw
    (fun z hz => (hd1 z hz).1) (fun z hz => (hd2 z hz).1),?_⟩
  intro u hu he
  obtain ⟨hl,hg⟩ := totals_independent u w he
  have hf : F=fullForecast M u d1 d2 := (forecast_independent M u w d1 d2 he).symm
  have hl1' : d1.length=totalLength u+1 := by omega
  have hl2' : d2.length=totalLength u+1 := by omega
  rw [hf,realize_full M u d1 d2 (by omega) hu hl1' hl2'
    (fun z hz => (hd1 z hz).2) (fun z hz => (hd2 z hz).2),←hl]
  exact net_schedule_exact M u q d1 d2 (by omega) hu
    (by simpa [hl,hg] using hs1) (by simpa [hl] using hs2)
    (fun z hz => (hd1 z hz).2) (fun z hz => (hd2 z hz).2)

theorem radix_inj (B : ℕ) (u v : List ℕ) (hB : 0<B)
    (hlen : u.length=v.length) (hu : ∀ a ∈ u, a<B) (hv : ∀ a ∈ v, a<B)
    (h : Nat.ofDigits B u=Nat.ofDigits B v) : u=v := by
  induction u generalizing v with
  | nil => cases v <;> simp_all
  | cons a u ih =>
    cases v with
    | nil => simp at hlen
    | cons b v =>
      rw [Nat.ofDigits_cons,Nat.ofDigits_cons] at h
      have ha := hu a (by simp)
      have hb := hv b (by simp)
      have hab := congrArg (fun n => n%B) h
      dsimp only at hab
      rw [Nat.add_mul_mod_self_left,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt ha,Nat.mod_eq_of_lt hb] at hab
      subst b
      have he : Nat.ofDigits B u=Nat.ofDigits B v :=
        Nat.eq_of_mul_eq_mul_left hB (Nat.add_left_cancel h)
      exact congrArg (List.cons a) (ih v (by simpa using hlen)
        (fun n hn => hu n (by simp [hn])) (fun n hn => hv n (by simp [hn])) he)
theorem radix_zip_add (B : ℕ) (u v : List ℕ) (h : u.length=v.length) :
    Nat.ofDigits B (List.zipWith (·+·) u v)=Nat.ofDigits B u+Nat.ofDigits B v := by
  induction u generalizing v with
  | nil => cases v <;> simp_all [Nat.ofDigits]
  | cons a u ih =>
    cases v with
    | nil => simp at h
    | cons b v =>
      rw [List.zipWith_cons_cons,Nat.ofDigits_cons,Nat.ofDigits_cons,Nat.ofDigits_cons,
        ih v (by simpa using h)]
      ring
def digitsValue (B : ℕ) (k : ℕ) (f : ℕ → ℕ) : ℕ := ∑ j ∈ Finset.range k, f j*B^j
theorem digits_linearity {ι : Type*} (s : Finset ι) (B k : ℕ) (a : ι → ℕ → ℕ) :
    (∑ i ∈ s, digitsValue B k (a i)) = digitsValue B k (fun j => ∑ i ∈ s, a i j) := by
  simp only [digitsValue,Finset.sum_mul]
  exact Finset.sum_comm
theorem digits_list_value (B k : ℕ) (f : ℕ → ℕ) :
    Nat.ofDigits B ((List.range k).map f)=digitsValue B k f := by
  induction k generalizing f with
  | zero => simp [digitsValue]
  | succ k ih =>
    rw [List.range_succ_eq_map]
    simp only [List.map_cons,List.map_map,Nat.ofDigits_cons,Function.comp_def,
      digitsValue,Finset.sum_range_succ']
    rw [ih (fun j => f (j+1))]
    simp only [digitsValue,pow_succ,pow_zero,mul_one]
    rw [Finset.mul_sum,add_comm (f 0)]
    congr 1
    · apply Finset.sum_congr rfl
      intro j hj
      ring
theorem digit_column_injective (B k : ℕ) (f g : ℕ → ℕ) (hB : 0<B)
    (hf : ∀ j<k, f j<B) (hg : ∀ j<k, g j<B)
    (he : digitsValue B k f=digitsValue B k g) :
    ∀ j<k, f j=g j := by
  rw [←digits_list_value,←digits_list_value] at he
  have hh := radix_inj B ((List.range k).map f) ((List.range k).map g) hB (by simp)
    (by simpa using hf) (by simpa using hg) he
  intro j hj
  have hget := congrArg (fun t : List ℕ => t[j]?) hh
  simpa [List.getElem?_map,List.getElem?_range hj] using hget
theorem grouped_sum_exact {ι : Type*} (s : Finset ι) (N k : ℕ)
    (a : ι → ℕ → ℕ) (v e : ℕ → ℕ)
    (hv : ∀ j<k, v j≤N) (he : ∀ j<k, e j≤N)
    (ha : ∀ j<k, ∑ i ∈ s, a i j=v j+(N-e j)) :
    (∑ i ∈ s, digitsValue (2*N+1) k (a i))=digitsValue (2*N+1) k (fun _ => N) ↔
      ∀ j<k, v j=e j := by
  rw [digits_linearity]
  constructor
  · intro h
    have hc := digit_column_injective (2*N+1) k _ _ (by omega) (by
      intro j hj
      rw [ha j hj]
      have := hv j hj
      omega) (by intro j hj; omega) h
    intro j hj
    have h1 := hc j hj
    rw [ha j hj] at h1
    have := he j hj
    omega
  · intro hh
    apply Finset.sum_congr rfl
    intro j hj
    have hj' := Finset.mem_range.mp hj
    dsimp only
    rw [ha j hj',hh j hj']
    have h : e j + (N-e j)=N := by have := he j hj'; omega
    rw [h]

def gaps (a : ℤ) : List ℤ → List ℤ
  | [] => []
  | z::zs => (z-a)::gaps z zs
theorem gaps_length (a : ℤ) (z : List ℤ) : (gaps a z).length=z.length := by
  induction z generalizing a with
  | nil => rfl
  | cons b bs ih => simp [gaps,ih]
theorem gaps_telescoping (a : ℤ) (z : List ℤ) (x : ℕ) (hx : x≤z.length) :
    (gaps a z |>.take x).sum=(a::z)[x]!-a := by
  induction z generalizing a x with
  | nil =>
    have he : x=0 := by simpa using hx
    subst x
    simp [gaps]
  | cons b bs ih =>
    cases x with
    | zero => simp [gaps]
    | succ x =>
      simp only [gaps,List.take_succ_cons,List.sum_cons,List.getElem!_cons_succ]
      rw [ih b x (by simpa using hx)]
      ring
def boundedSuccessive (M a : ℤ) : List ℤ → Prop
  | [] => True
  | z::zs => (0≤z-a ∧ z-a≤M) ∧ boundedSuccessive M z zs
theorem gaps_legal (M a : ℤ) (z : List ℤ) (h : boundedSuccessive M a z) :
    ∀ d ∈ gaps a z, 0≤d ∧ d≤M := by
  induction z generalizing a with
  | nil => simp [gaps]
  | cons b bs ih =>
    intro d hd
    simp only [gaps,List.mem_cons] at hd
    rcases hd with rfl|hd
    · exact h.1
    · exact ih b h.2 d hd
def choiceWindows (a : List (ℤ × List ℤ × ℕ)) : List Window :=
  a.map (fun p => (gaps p.1 p.2.1,p.2.2))
theorem choice_windows_legal (M : ℤ) (a : List (ℤ × List ℤ × ℕ))
    (ha : ∀ p ∈ a, p.2.2≤p.2.1.length ∧ boundedSuccessive M p.1 p.2.1) :
    legalWindows M (choiceWindows a) := by
  intro p hp
  obtain ⟨p',hp',rfl⟩ := List.mem_map.mp hp
  exact ⟨by rw [gaps_length]; exact (ha p' hp').1,gaps_legal M _ _ (ha p' hp').2⟩
theorem selected_original (a : List (ℤ × List ℤ × ℕ))
    (ha : ∀ p ∈ a, p.2.2≤p.2.1.length) :
    selected (choiceWindows a) =
      (a.map (fun p => (p.1::p.2.1)[p.2.2]!)).sum-(a.map Prod.fst).sum := by
  induction a with
  | nil => simp [choiceWindows,selected]
  | cons p ps ih =>
    have h := ha p (by simp)
    have hh : ∀ p ∈ ps, p.2.2≤p.2.1.length := fun p hp => ha p (by simp [hp])
    simp only [choiceWindows,List.map_cons,selected,List.sum_cons]
    rw [gaps_telescoping p.1 p.2.1 p.2.2 h]
    change _+selected (choiceWindows ps)=_
    rw [ih hh]
    ring
section Grouped
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
def edgeRow (i j : I) : I×I := (min i j,max i j)
def contribution (N : ℕ) (v : I → ℕ) (e : I×I → I → ℕ) (p : I×I)
    (row : I ⊕ (I×I)) : ℕ :=
    (if row=Sum.inl p.1 then v p.1 else 0) +
      (if row=Sum.inr (edgeRow p.1 p.2) then N-e (edgeRow p.1 p.2) p.1 else 0)
theorem contribution_sum (N : ℕ) (v : I → ℕ) (e : I×I → I → ℕ) (p : I×I) :
    (∑ row : I ⊕ (I×I), contribution N v e p row)=v p.1+(N-e (edgeRow p.1 p.2) p.1) := by
  simp [contribution,Finset.sum_add_distrib]
theorem grouped_incidence_exact [Inhabited I] (N : ℕ) (p : List (I×I)) (v : I → ℕ) (e : I×I → I → ℕ)
    (hv : ∀ i, v i≤N) (he : ∀ ij i, e ij i≤N) :
    (∑ row : I ⊕ (I×I), digitsValue (2*N+1) p.length (fun j => contribution N v e p[j]! row)) =
      digitsValue (2*N+1) p.length (fun _ => N) ↔
      ∀ j<p.length, v p[j]!.1=e (edgeRow p[j]!.1 p[j]!.2) p[j]!.1 := by
  classical
  exact grouped_sum_exact Finset.univ N p.length _ _ _
    (fun j _ => hv _) (fun j _ => he _ _)
    (fun j _ => contribution_sum N v e p[j]!)

theorem grouped_clique_extraction [Inhabited I] {V : Type*}
    (N : ℕ) (p : List (I×I)) (v : I → V) (e : I×I → I → V)
    (label : I → V → ℕ) (adj : V → V → Prop)
    (hinj : ∀ i, Function.Injective (label i))
    (hv : ∀ i, label i (v i)≤N) (he : ∀ ij i, label i (e ij i)≤N)
    (hp : ∀ i j, i≠j → (i,j)∈p)
    (hedge : ∀ i j, i≠j → adj (e (edgeRow i j) i) (e (edgeRow i j) j))
    (h : (∑ row : I ⊕ (I×I), digitsValue (2*N+1) p.length
        (fun j => contribution N (fun i => label i (v i))
          (fun ij i => label i (e ij i)) p[j]! row)) =
        digitsValue (2*N+1) p.length (fun _ => N)) :
    ∀ i j, i≠j → adj (v i) (v j) := by
  have hh := (grouped_incidence_exact N p (fun i => label i (v i))
    (fun ij i => label i (e ij i)) hv he).mp h
  have hmatch : ∀ i j, i≠j → v i=e (edgeRow i j) i := by
    intro i j hij
    obtain ⟨k,hk,hij'⟩ := List.mem_iff_getElem.mp (hp i j hij)
    have hk' := hh k hk
    rw [getElem!_pos p k hk,hij'] at hk'
    exact hinj i hk'
  intro i j hij
  have h1 := hmatch i j hij
  have h2 := hmatch j i (Ne.symm hij)
  have heq : edgeRow j i=edgeRow i j := by simp [edgeRow,min_comm,max_comm]
  rw [heq] at h2
  rw [h1,h2]
  exact hedge i j hij
theorem grouped_clique_lift [Inhabited I] {V : Type*}
    (N : ℕ) (p : List (I×I)) (v : I → V) (label : I → V → ℕ)
    (hv : ∀ i, label i (v i)≤N) :
    (∑ row : I ⊕ (I×I), digitsValue (2*N+1) p.length
      (fun j => contribution N (fun i => label i (v i))
        (fun _ i => label i (v i)) p[j]! row)) =
      digitsValue (2*N+1) p.length (fun _ => N) := by
  exact (grouped_incidence_exact N p (fun i => label i (v i))
    (fun _ i => label i (v i)) hv (fun _ i => hv i)).mpr (by simp)
end Grouped
end Autarky

#print axioms Autarky.run_append
#print axioms Autarky.sum_nonneg
#print axioms Autarky.run_charge
#print axioms Autarky.sum_nonpos
#print axioms Autarky.run_drain
#print axioms Autarky.sum_map_const
#print axioms Autarky.sum_map_sub
#print axioms Autarky.phase_sum
#print axioms Autarky.phase_length
#print axioms Autarky.phase_bounds
#print axioms Autarky.sum_le_length
#print axioms Autarky.drain_exists
#print axioms Autarky.run_charge_under
#print axioms Autarky.run_full_charge
#print axioms Autarky.run_full_drain
#print axioms Autarky.run_zeros
#print axioms Autarky.net_schedule_exact
#print axioms Autarky.prefix_succ
#print axioms Autarky.prefix_mono
#print axioms Autarky.start_bounds
#print axioms Autarky.first_active
#print axioms Autarky.second_active
#print axioms Autarky.middle_active
#print axioms Autarky.after_inactive
#print axioms Autarky.clipped_forecast
#print axioms Autarky.count_first
#print axioms Autarky.count_second
#print axioms Autarky.first_slot
#print axioms Autarky.second_slot
#print axioms Autarky.gap_bound
#print axioms Autarky.net_schedule_length
#print axioms Autarky.exact_drains_exist
#print axioms Autarky.sentinel_count
#print axioms Autarky.count_middle
#print axioms Autarky.count_after
#print axioms Autarky.middle_slot
#print axioms Autarky.after_slot
#print axioms Autarky.block_length
#print axioms Autarky.block_index
#print axioms Autarky.pref_cons
#print axioms Autarky.pref_total
#print axioms Autarky.windows_choice
#print axioms Autarky.flat_phase_index
#print axioms Autarky.flat_start_eq
#print axioms Autarky.flat_end_eq
#print axioms Autarky.phase_actual_first
#print axioms Autarky.phase_actual_second
#print axioms Autarky.owner_exists
#print axioms Autarky.owner_unique
#print axioms Autarky.owner_spec
#print axioms Autarky.owner_at
#print axioms Autarky.phase_forecast_at
#print axioms Autarky.phase_forecast_independent
#print axioms Autarky.phase_run_list
#print axioms Autarky.realize_length
#print axioms Autarky.realize_append
#print axioms Autarky.realize_index
#print axioms Autarky.realize_phase
#print axioms Autarky.realize_middle
#print axioms Autarky.realize_after
#print axioms Autarky.realize_full
#print axioms Autarky.totals_independent
#print axioms Autarky.forecast_independent
#print axioms Autarky.phase_forecast_nonneg
#print axioms Autarky.full_forecast_nonneg
#print axioms Autarky.homogeneous_schedule
#print axioms Autarky.radix_inj
#print axioms Autarky.radix_zip_add
#print axioms Autarky.digits_linearity
#print axioms Autarky.digits_list_value
#print axioms Autarky.digit_column_injective
#print axioms Autarky.grouped_sum_exact
#print axioms Autarky.gaps_length
#print axioms Autarky.gaps_telescoping
#print axioms Autarky.gaps_legal
#print axioms Autarky.choice_windows_legal
#print axioms Autarky.selected_original
#print axioms Autarky.contribution_sum
#print axioms Autarky.grouped_incidence_exact
#print axioms Autarky.grouped_clique_extraction
#print axioms Autarky.grouped_clique_lift
