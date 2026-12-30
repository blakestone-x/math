import OddGraph
namespace OddSwitchGraph
open EvenSwitchGraph SwitchingWalk

def degreeVals (h : ℤ) : Word → List ℤ
  | [] => []
  | a::w =>
    let d : ℤ := if a = -1 then -1 else 0
    [d-h,d+h]++degreeVals (h+a) w

theorem degreeVals_append (h : ℤ) (u v : Word) :
    degreeVals h (u++v)=degreeVals h u++degreeVals (h+u.sum) v := by
  induction u generalizing h with
  | nil => simp [degreeVals]
  | cons a u ih => simp [degreeVals,ih,add_assoc]

theorem degreeVals_down_count (h z : ℤ) (b : ℕ) :
    (degreeVals h (down b)).count z=
      (starts h (down b)).count (-1-z)+(starts h (down b)).count (z+1) := by
  induction b generalizing h with
  | zero => simp [down,degreeVals,starts,annotate]
  | succ b ih =>
    change (degreeVals h ((-1)::down b)).count z=
      (starts h ((-1)::down b)).count (-1-z)+(starts h ((-1)::down b)).count (z+1)
    rw [degreeVals,starts_cons,List.count_append,ih]
    simp only [if_true,List.count_cons,List.count_nil,beq_iff_eq]
    by_cases h1 : -1-h=z <;> by_cases h2 : -1+h=z <;>
      simp [h1,h2,show h=(-1-z) ↔ -1-h=z by omega,show h=z+1 ↔ -1+h=z by omega] <;> omega

theorem degreeVals_up_count (h z : ℤ) (b : ℕ) :
    (degreeVals h (up b)).count z=
      (starts h (up b)).count (-z)+(starts h (up b)).count z := by
  induction b generalizing h with
  | zero => simp [up,degreeVals,starts,annotate]
  | succ b ih =>
    change (degreeVals h ((1)::up b)).count z=
      (starts h ((1)::up b)).count (-z)+(starts h ((1)::up b)).count z
    rw [degreeVals,starts_cons,List.count_append,ih]
    simp only [show (1:ℤ)≠ -1 by decide,if_false,zero_sub,zero_add,List.count_cons,List.count_nil,beq_iff_eq]
    by_cases h1 : -h=z <;> by_cases h2 : h=z <;>
      simp [h1,h2,show h= -z ↔ -h=z by omega,eq_comm] <;> omega

theorem final_negative_block_counts (k : ℕ) (hk : 0<k) (z : ℤ) :
    (degreeVals ((k:ℤ)-1) (down (2*k-1))).count z=
      if -(k:ℤ)≤z ∧ z≤(k:ℤ)-2 then 2 else 0 := by
  rw [degreeVals_down_count,down_count,down_count]
  have hk' : ((2*k-1:ℕ):ℤ)=2*(k:ℤ)-1 := by omega
  rw [hk']
  split <;> split <;> split <;> omega

theorem final_positive_block_counts (k : ℕ) (hk : 0<k) (z : ℤ) :
    (degreeVals (1-(k:ℤ)) (up (2*k-1))).count z=
      if 1-(k:ℤ)≤z ∧ z≤(k:ℤ)-1 then 2 else 0 := by
  rw [degreeVals_up_count,up_count,up_count]
  have hk' : ((2*k-1:ℕ):ℤ)=2*(k:ℤ)-1 := by omega
  rw [hk']
  split <;> split <;> split <;> omega

def VWord (k : ℕ) : Word := negWord (W k)

theorem VWord_succ (k : ℕ) : VWord (k+1)=W k++down (2*k+1) := by
  simp [VWord,W,negWord_append,negWord_invol,neg_up]

theorem VWord_sum (k : ℕ) : (VWord k).sum=-(k:ℤ) := by
  simp [VWord,negWord_sum,W_sum]

theorem VWord_repeated (k : ℕ) (hk : 0<k) (z : ℤ)
    (hz1 : -(k:ℤ)≤z) (hz2 : z≤(k:ℤ)-2) :
    2≤(degreeVals 0 (VWord k)).count z := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : k≠0)
  rw [VWord_succ,degreeVals_append,W_sum,zero_add,List.count_append]
  have h := final_negative_block_counts (j+1) (by omega) z
  rw [show 2*(j+1)-1=2*j+1 by omega,show ((j+1:ℕ):ℤ)-1=j by push_cast; omega] at h
  rw [if_pos ⟨hz1,hz2⟩] at h
  rw [h]
  omega

def pairVals (p : ℤ×ℤ) : List ℤ :=
  let d := if p.2 = -1 then (-1:ℤ) else 0
  [d-p.1,d+p.1]

theorem degreeVals_annotate (h : ℤ) (w : Word) :
    degreeVals h w=(annotate h w).flatMap pairVals := by
  induction w generalizing h with
  | nil => rfl
  | cons a w ih => simp [degreeVals,annotate,pairVals,ih]

theorem actual_pair_count {m : ℕ} (x : Fin m → Bool) (z : ℤ) :
    (degreeVals 0 (word x)).count z=
      ∑ u : V m, (if degreeO (pal x) (some u)-(m:ℤ)=z then 1 else 0 : ℕ) := by
  rw [degreeVals_annotate,annotation_word,List.count_flatMap,List.map_ofFn,List.sum_ofFn,Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro i _
  rw [Fintype.sum_bool,degreeO_pair_formula,degreeO_pair_formula]
  cases hx : x i <;> simp [Function.comp_def,pairVals,sign,hx,List.count_cons]
  all_goals ring_nf
 

def degreeTotal (w : Word) : List ℤ := w.sum :: degreeVals 0 w

theorem actual_total_count {m : ℕ} (x : Fin m → Bool) (z : ℤ) :
    (degreeTotal (word x)).count z=
      ∑ u : OV m, (if degreeO (pal x) u-(m:ℤ)=z then 1 else 0 : ℕ) := by
  rw [degreeTotal,List.count_cons,actual_pair_count,Fintype.sum_option,degreeO_universal]
  have hh : (word x).sum=∑ i : Fin m, sign (x i) := by simp [word,List.sum_ofFn]
  rw [hh]
  simp only [beq_iff_eq]
  have hs : (m:ℤ)+(∑ i : Fin m, sign (x i))-(m:ℤ)=∑ i : Fin m, sign (x i) := by ring
  rw [hs]
  omega

theorem actual_repeated_iff_count {m : ℕ} (x : Fin m → Bool) (u : OV m) :
    RepeatedO (pal x) u ↔ 2≤(degreeTotal (word x)).count (degreeO (pal x) u-(m:ℤ)) := by
  classical
  rw [actual_total_count,← Finset.card_filter]
  let S := (Finset.univ : Finset (OV m)).filter (fun v => degreeO (pal x) v-(m:ℤ)=degreeO (pal x) u-(m:ℤ))
  change RepeatedO (pal x) u ↔ 2≤S.card
  have hu : u∈S := by simp [S]
  constructor
  · rintro ⟨v,hv,he⟩
    have hv' : v∈S := by simp [S,he]
    exact Finset.one_lt_card.mpr ⟨u,hu,v,hv',Ne.symm hv⟩
  · intro h
    obtain ⟨v,hv,w,hw,hne⟩ := Finset.one_lt_card.mp h
    by_cases hh : v=u
    · subst v
      refine ⟨w,Ne.symm hne,?_⟩
      have hh := (Finset.mem_filter.mp hw).2
      omega
    · refine ⟨v,hh,?_⟩
      have hh := (Finset.mem_filter.mp hv).2
      omega

theorem W_degree_bound (k : ℕ) (z : ℤ) (hz : z∈degreeVals 0 (W k)) :
    -(k:ℤ)≤z ∧ z≤(k:ℤ)-1 := by
  rw [degreeVals_annotate,List.mem_flatMap] at hz
  obtain ⟨p,hp,hz⟩ := hz
  have hh := W_start_bound k p.1 (List.mem_map.mpr ⟨p,hp,rfl⟩)
  have ha := abs_lt.mp hh
  unfold pairVals at hz
  split at hz <;> simp only [List.mem_cons,List.not_mem_nil,or_false] at hz
  all_goals rcases hz with he|he <;> omega

theorem VWord_degree_bound (k : ℕ) (z : ℤ) (hz : z∈degreeVals 0 (VWord k)) :
    -(k:ℤ)≤z ∧ z≤(k:ℤ)-2 := by
  cases k with
  | zero => simp [VWord,W,negWord,degreeVals] at hz
  | succ j =>
    rw [VWord_succ,degreeVals_append,W_sum,zero_add,List.mem_append] at hz
    rcases hz with hp|hq
    · have h := W_degree_bound j z hp
      omega
    · have h := final_negative_block_counts (j+1) (by omega) z
      rw [show 2*(j+1)-1=2*j+1 by omega,show ((j+1:ℕ):ℤ)-1=j by push_cast; omega] at h
      have hpos : 0<(degreeVals (j:ℤ) (down (2*j+1))).count z := List.count_pos_iff.mpr hq
      rw [h] at hpos
      by_cases hh : -(↑(j+1):ℤ)≤z ∧ z≤(↑(j+1):ℤ)-2
      · exact hh
      · rw [if_neg hh] at hpos
        omega

theorem degreeTotal_early_formula (t R : ℕ) (z : ℤ) :
    (degreeTotal (VWord t++up R)).count z=
      (degreeVals 0 (VWord t)).count z+
        (if -(t:ℤ)≤ -z ∧ -z < (R:ℤ)-t then 1 else 0)+
        (if -(t:ℤ)≤z ∧ z < (R:ℤ)-t then 1 else 0)+
        (if z=(R:ℤ)-t then 1 else 0) := by
  rw [degreeTotal,List.count_cons,List.sum_append,VWord_sum,up_sum,degreeVals_append,VWord_sum,zero_add,
      List.count_append,degreeVals_up_count,up_count,up_count]
  simp only [beq_iff_eq]
  have hh : -(t:ℤ)+(R:ℤ)=(R:ℤ)-t := by ring
  rw [hh]
  by_cases h : z=(R:ℤ)-t <;> simp [h,eq_comm]; omega

theorem early_count_small (t R : ℕ) (hR : 2*t+1≤R) (z : ℤ) (hz : |z|≤(t:ℤ)) :
    2≤(degreeTotal (VWord t++up R)).count z := by
  have hh := abs_le.mp hz
  rw [degreeTotal_early_formula]
  have ha : -(t:ℤ)≤ -z ∧ -z < (R:ℤ)-t := by omega
  have hb : -(t:ℤ)≤z ∧ z < (R:ℤ)-t := by omega
  rw [if_pos ha,if_pos hb]
  omega

theorem early_count_large (t R : ℕ) (z : ℤ)
    (hz : (t:ℤ) < |z|) (hz' : |z| < (R:ℤ)-t) :
    (degreeTotal (VWord t++up R)).count z=1 := by
  rw [degreeTotal_early_formula]
  have hc : (degreeVals 0 (VWord t)).count z=0 := by
    apply List.count_eq_zero.mpr
    intro h
    have hh := VWord_degree_bound t z h
    have ha := abs_le.mpr (show -(t:ℤ)≤z ∧ z≤(t:ℤ) by omega)
    omega
  rw [hc]
  have hab := abs_lt.mp hz'
  by_cases h : 0≤z
  · rw [abs_of_nonneg h] at hz
    have ha : ¬ (-(t:ℤ)≤ -z ∧ -z < (R:ℤ)-t) := by omega
    have hb : -(t:ℤ)≤z ∧ z < (R:ℤ)-t := by omega
    have he : z≠(R:ℤ)-t := by omega
    rw [if_neg ha,if_pos hb,if_neg he]
  · rw [abs_of_neg (by omega)] at hz
    have ha : -(t:ℤ)≤ -z ∧ -z < (R:ℤ)-t := by omega
    have hb : ¬ (-(t:ℤ)≤z ∧ z < (R:ℤ)-t) := by omega
    have he : z≠(R:ℤ)-t := by omega
    simp [ha,hb,he]

theorem early_universal_unique (t R : ℕ) (hR : 2*t+1≤R) :
    (degreeTotal (VWord t++up R)).count ((R:ℤ)-t)=1 := by
  rw [degreeTotal_early_formula]
  have hc : (degreeVals 0 (VWord t)).count ((R:ℤ)-t)=0 := by
    apply List.count_eq_zero.mpr
    intro h
    have hh := VWord_degree_bound t _ h
    omega
  rw [hc]
  have ha : ¬ (-(t:ℤ)≤ -((R:ℤ)-t) ∧ -((R:ℤ)-t) < (R:ℤ)-t) := by omega
  rw [if_neg ha,if_neg (by omega : ¬ (-(t:ℤ)≤(R:ℤ)-t ∧ (R:ℤ)-t < (R:ℤ)-t)),if_pos rfl]

#print axioms degreeVals_append
#print axioms degreeVals_down_count
#print axioms degreeVals_up_count
#print axioms final_negative_block_counts
#print axioms final_positive_block_counts
#print axioms VWord_succ
#print axioms VWord_sum
#print axioms VWord_repeated
#print axioms degreeVals_annotate
#print axioms actual_pair_count
#print axioms actual_total_count
#print axioms actual_repeated_iff_count
#print axioms W_degree_bound
#print axioms VWord_degree_bound
#print axioms degreeTotal_early_formula
#print axioms early_count_small
#print axioms early_count_large
#print axioms early_universal_unique

end OddSwitchGraph
