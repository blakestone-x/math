import Peak
namespace EvenSwitchGraph

abbrev V (m : ℕ) := Fin m × Bool

/-- Centre-out paired representation of the even connected antiregular graph. -/
def orig {m : ℕ} (u v : V m) : Bool :=
  if u.1=v.1 then u.2!=v.2 else if u.1<v.1 then v.2 else u.2

/-- Palindromic switching flips exactly edges across unequal pair signs. -/
def adj {m : ℕ} (x : Fin m → Bool) (u v : V m) : Bool :=
  if x u.1=x v.1 then orig u v else !orig u v

def weight (b : Bool) : ℤ := if b then 1 else 0
def sign (b : Bool) : ℤ := if b then 1 else -1

theorem sign_sq (b : Bool) : sign b*sign b=1 := by cases b <;> decide
theorem weight_flip (b : Bool) : weight (!b)=1-weight b := by cases b <;> decide

theorem orig_symm {m : ℕ} (u v : V m) : orig u v=orig v u := by
  rcases u with ⟨i,b⟩; rcases v with ⟨j,c⟩
  unfold orig
  dsimp
  by_cases h : i=j
  · subst j; cases b <;> cases c <;> simp
  · rcases lt_or_gt_of_ne h with hlt|hgt
    · simp [h,Ne.symm h,hlt,not_lt_of_ge hlt.le]
    · simp [h,Ne.symm h,hgt,not_lt_of_ge hgt.le]

theorem adj_symm {m : ℕ} (x : Fin m → Bool) (u v : V m) : adj x u v=adj x v u := by
  unfold adj
  rw [orig_symm u v]
  by_cases h : x u.1=x v.1
  · simp [h]
  · simp [h,Ne.symm h]

theorem adj_diag {m : ℕ} (x : Fin m → Bool) (u : V m) : adj x u u=false := by
  simp [adj,orig]

def pairDegree {m : ℕ} (x : Fin m → Bool) (u : V m) (j : Fin m) : ℤ :=
  weight (adj x u (j,false))+weight (adj x u (j,true))

theorem pairDegree_same {m : ℕ} (x : Fin m → Bool) (i : Fin m) (b : Bool) :
    pairDegree x (i,b) i=1 := by
  cases b <;> simp [pairDegree,adj,orig,weight]

theorem pairDegree_outer {m : ℕ} (x : Fin m → Bool) (i j : Fin m) (b : Bool) (h : i < j) :
    pairDegree x (i,b) j=1 := by
  by_cases hsign : x i=x j <;> simp [pairDegree,adj,orig,weight,h.ne,h,hsign]

theorem pairDegree_inner {m : ℕ} (x : Fin m → Bool) (i j : Fin m) (b : Bool) (h : j < i) :
    pairDegree x (i,b) j=1+sign b*sign (x i)*sign (x j) := by
  have hne : i ≠ j := Ne.symm h.ne
  have hlt : ¬ i < j := not_lt_of_ge h.le
  by_cases hs : x i=x j
  · rw [← hs]
    cases hb : x i <;> cases b <;> simp [pairDegree,adj,orig,weight,sign,hne,hlt,hs]
  · cases hi : x i <;> cases hj : x j <;> cases b <;> simp_all [pairDegree,adj,orig,weight,sign]

theorem pairDegree_formula {m : ℕ} (x : Fin m → Bool) (i j : Fin m) (b : Bool) :
    pairDegree x (i,b) j=1+if j < i then sign b*sign (x i)*sign (x j) else 0 := by
  by_cases h : j < i
  · rw [if_pos h,pairDegree_inner x i j b h]
  · rw [if_neg h,add_zero]
    rcases eq_or_lt_of_le (not_lt.mp h) with he|hl
    · subst j; exact pairDegree_same _ _ _
    · exact pairDegree_outer _ _ _ _ hl

def degree {m : ℕ} (x : Fin m → Bool) (u : V m) : ℤ :=
  ∑ j : Fin m, pairDegree x u j

def height {m : ℕ} (x : Fin m → Bool) (i : Fin m) : ℤ :=
  ∑ j : Fin m, if j < i then sign (x j) else 0

theorem degree_exact {m : ℕ} (x : Fin m → Bool) (i : Fin m) (b : Bool) :
    degree x (i,b)=(m:ℤ)+sign b*sign (x i)*height x i := by
  unfold degree height
  simp only [pairDegree_formula,Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one]
  rw [Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  split <;> simp_all

theorem normalized_pair {m : ℕ} (x : Fin m → Bool) (i : Fin m) :
    degree x (i,false)=(m:ℤ)-sign (x i)*height x i ∧
    degree x (i,true)=(m:ℤ)+sign (x i)*height x i := by
  rw [degree_exact,degree_exact]
  cases hx : x i <;> simp [sign,sub_eq_add_neg]

theorem degree_pair_unordered {m : ℕ} (x : Fin m → Bool) (i : Fin m) :
    {degree x (i,false),degree x (i,true)} = ({(m:ℤ)-height x i,(m:ℤ)+height x i}:Set ℤ) := by
  cases hx : x i <;> simp [degree_exact,sign,hx]
  · ext z; simp [Set.mem_insert_iff]; constructor <;> rintro (h|h) <;> first | left; linarith | right; linarith
  · ext z; simp [Set.mem_insert_iff]; constructor <;> rintro (h|h) <;> first | left; linarith | right; linarith

def Repeated {m : ℕ} (x : Fin m → Bool) (u : V m) : Prop :=
  ∃ v : V m, v≠u ∧ degree x v=degree x u

theorem pair_abs {m : ℕ} (x : Fin m → Bool) (i : Fin m) (b : Bool) :
    |degree x (i,b)-(m:ℤ)|=|height x i| := by
  rw [degree_exact]
  cases b <;> cases hx : x i <;> simp [sign]

theorem repeated_iff {m : ℕ} (x : Fin m → Bool) (i : Fin m) (b : Bool) :
    Repeated x (i,b) ↔ height x i=0 ∨ ∃ j : Fin m, j ≠ i ∧ |height x j|=|height x i| := by
  constructor
  · rintro ⟨⟨j,c⟩,hne,he⟩
    by_cases hji : j=i
    · subst j
      have hbc : c ≠ b := fun h => hne (by simp [h])
      left
      rw [degree_exact,degree_exact] at he
      cases b <;> cases c <;> try exact (hbc rfl).elim
      all_goals cases hx : x i <;> norm_num [sign,hx] at he <;> omega
    · right
      refine ⟨j,hji,?_⟩
      rw [← pair_abs x j c,← pair_abs x i b,he]
  · rintro (hz|⟨j,hji,hab⟩)
    · refine ⟨(i,!b),by cases b <;> simp,?_⟩
      simp [degree_exact,hz]
    · have h1 := pair_abs x i b
      have h2 := pair_abs x j true
      have hh : |degree x (j,true)-(m:ℤ)|=|degree x (i,b)-(m:ℤ)| := h2.trans (hab.trans h1.symm)
      rcases abs_eq_abs.mp hh with he|he
      · exact ⟨(j,true),fun h => hji (congrArg Prod.fst h),by omega⟩
      · refine ⟨(j,false),fun h => hji (congrArg Prod.fst h),?_⟩
        rw [degree_exact,degree_exact] at he ⊢
        cases b <;> cases hxi : x i <;> cases hxj : x j <;> simp [sign,hxi,hxj] at he ⊢ <;> omega

def label {m : ℕ} (u : V m) : Fin (2*m) :=
  ⟨if u.2 then m+u.1.val else m-1-u.1.val,by
    have h := u.1.isLt
    cases hu : u.2 <;> simp <;> omega⟩

theorem label_injective (m : ℕ) : Function.Injective (@label m) := by
  rintro ⟨i,b⟩ ⟨j,c⟩ he
  have he' := congrArg Fin.val he
  have hi := i.isLt
  have hj := j.isLt
  cases b <;> cases c <;> simp [label] at he'
  · have hh : i=j := Fin.ext (by omega)
    subst j; rfl
  · omega
  · omega
  · have hh : i=j := Fin.ext (by omega)
    subst j; rfl

theorem label_surjective (m : ℕ) : Function.Surjective (@label m) := by
  intro i
  have hi := i.isLt
  by_cases h : i.val<m
  · refine ⟨(⟨m-1-i.val,by omega⟩,false),Fin.ext ?_⟩
    simp [label]; omega
  · refine ⟨(⟨i.val-m,by omega⟩,true),Fin.ext ?_⟩
    simp [label]; omega

noncomputable def labelEquiv (m : ℕ) : V m ≃ Fin (2*m) :=
  Equiv.ofBijective label ⟨label_injective m,label_surjective m⟩

theorem labelEquiv_apply {m : ℕ} (u : V m) : labelEquiv m u=label u := rfl

def canonical {m : ℕ} (u v : Fin (2*m)) : Bool :=
  decide (u ≠ v ∧ 2*m-1≤u.val+v.val)

theorem orig_canonical {m : ℕ} (u v : V m) : orig u v=canonical (label u) (label v) := by
  rcases u with ⟨i,b⟩; rcases v with ⟨j,c⟩
  have hi := i.isLt
  have hj := j.isLt
  by_cases h : i=j
  · subst j
    cases b <;> cases c <;> simp [orig,canonical,label,Fin.ext_iff] <;> omega
  · have hv : i.val≠j.val := fun h' => h (Fin.ext h')
    by_cases hl : i<j
    · have hh : i.val<j.val := hl
      cases b <;> cases c <;> simp [orig,canonical,label,Fin.ext_iff,h,hl] <;> omega
    · have hh : ¬ i.val<j.val := hl
      cases b <;> cases c <;> simp [orig,canonical,label,Fin.ext_iff,h,hl] <;> omega

theorem degree_actual {m : ℕ} (x : Fin m → Bool) (u : V m) :
    degree x u=∑ v : V m, weight (adj x u v) := by
  rw [Fintype.sum_prod_type]
  unfold degree pairDegree
  apply Finset.sum_congr rfl
  intro j _
  rw [Fintype.sum_bool,add_comm]

noncomputable def repeatedPair {m : ℕ} (x : Fin m → Bool) (i : Fin m) : Bool := by
  classical
  exact decide (height x i=0 ∨ ∃ j : Fin m, j ≠ i ∧ |height x j|=|height x i|)

theorem repeatedPair_eq {m : ℕ} (x : Fin m → Bool) (u : V m) :
    repeatedPair x u.1=true ↔ Repeated x u := by
  classical
  rcases u with ⟨i,b⟩
  simp [repeatedPair,repeated_iff]

def toggle (x f : Bool) : Bool := if f then !x else x
def switch (e a b : Bool) : Bool := if a=b then e else !e

theorem switch_comp (e a b f g : Bool) :
    switch (switch e a b) f g=switch e (toggle a f) (toggle b g) := by
  cases e <;> cases a <;> cases b <;> cases f <;> cases g <;> decide
theorem switch_global_complement (e a b : Bool) :
    switch e (!a) (!b)=switch e a b := by cases e <;> cases a <;> cases b <;> decide
theorem toggle_complement (x f : Bool) : toggle x f= !(toggle x (!f)) := by cases x <;> cases f <;> decide

noncomputable def QSigns {m : ℕ} (x : Fin m → Bool) : Fin m → Bool :=
  fun i => toggle (x i) (repeatedPair x i)
noncomputable def ESigns {m : ℕ} (x : Fin m → Bool) : Fin m → Bool :=
  fun i => toggle (x i) (!(repeatedPair x i))

noncomputable def QAdj {m : ℕ} (x : Fin m → Bool) (u v : V m) : Bool := by
  classical
  exact switch (adj x u v) (decide (Repeated x u)) (decide (Repeated x v))

theorem Q_actual {m : ℕ} (x : Fin m → Bool) (u v : V m) :
    QAdj x u v=adj (QSigns x) u v := by
  classical
  have hu : decide (Repeated x u)=repeatedPair x u.1 := by
    apply Bool.eq_iff_iff.mpr
    simp [repeatedPair_eq]
  have hv : decide (Repeated x v)=repeatedPair x v.1 := by
    apply Bool.eq_iff_iff.mpr
    simp [repeatedPair_eq]
  unfold QAdj QSigns
  rw [hu,hv]
  exact switch_comp _ _ _ _ _

theorem E_complement {m : ℕ} (x : Fin m → Bool) (i : Fin m) : QSigns x i= !(ESigns x i) := by
  exact toggle_complement _ _

theorem Q_eq_E {m : ℕ} (x : Fin m → Bool) (u v : V m) : QAdj x u v=adj (ESigns x) u v := by
  rw [Q_actual]
  change switch (orig u v) (QSigns x u.1) (QSigns x v.1)=switch (orig u v) (ESigns x u.1) (ESigns x v.1)
  rw [E_complement,E_complement,switch_global_complement]

theorem E_unique_positive {m : ℕ} (x : Fin m → Bool) (i : Fin m) :
    ESigns x i= !x i ↔ height x i≠0 ∧ ∀ j : Fin m, j ≠ i → |height x j|≠|height x i| := by
  classical
  unfold ESigns toggle
  have hh : repeatedPair x i=false ↔ height x i≠0 ∧ ∀ j : Fin m, j ≠ i → |height x j|≠|height x i| := by
    simp [repeatedPair,not_exists]
  cases h : repeatedPair x i <;> cases hx : x i <;> simp_all

theorem degree_gauge_zero {m : ℕ} (x : Fin (m+1) → Bool) : height x 0=0 := by
  unfold height
  apply Finset.sum_eq_zero
  intro j _
  rw [if_neg (Fin.not_lt_zero _)]

theorem E_keeps_center {m : ℕ} (x : Fin (m+1) → Bool) : ESigns x 0=x 0 := by
  classical
  have h : repeatedPair x 0=true := by simp [repeatedPair,degree_gauge_zero]
  simp [ESigns,toggle,h]

theorem annotate_ofFn (n : ℕ) (f : Fin n → ℤ) (h : ℤ) :
    SwitchingWalk.annotate h (List.ofFn f)=List.ofFn
      (fun i => (h+∑ j : Fin n, (if j < i then f j else 0),f i)) := by
  induction n generalizing h with
  | zero => simp [SwitchingWalk.annotate,List.ofFn]
  | succ n ih =>
    rw [List.ofFn_succ,SwitchingWalk.annotate,List.ofFn_succ,ih]
    congr 1
    · congr 1
      have hsum : (∑ j : Fin (n+1), (if j < 0 then f j else 0))=0 := by
        apply Finset.sum_eq_zero
        intro j _
        rw [if_neg (Fin.not_lt_zero _)]
      rw [hsum,add_zero]
    · congr 1
      funext i
      congr 1
      rw [Fin.sum_univ_succ]
      have hpos : (0 : Fin (n+1)) < i.succ := by change 0 < i.val+1; omega
      simp only [hpos,if_true,Fin.succ_lt_succ_iff]
      ring

def word {m : ℕ} (x : Fin m → Bool) : SwitchingWalk.Word := List.ofFn fun i => sign (x i)

theorem annotation_word {m : ℕ} (x : Fin m → Bool) :
    SwitchingWalk.annotate 0 (word x)=List.ofFn (fun i => (height x i,sign (x i))) := by
  rw [word,annotate_ofFn]
  simp [height]

theorem starts_word {m : ℕ} (x : Fin m → Bool) :
    SwitchingWalk.starts 0 (word x)=List.ofFn (height x) := by
  unfold SwitchingWalk.starts
  rw [annotation_word]
  simp [List.ofFn_eq_map,List.map_map,Function.comp_def]

theorem count_ofFn_indicator {n : ℕ} (f : Fin n → ℤ) (z : ℤ) :
    (List.ofFn f).count z=∑ i : Fin n, (if f i=z then 1 else 0 : ℕ) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.ofFn_succ,List.count_cons,Fin.sum_univ_succ,ih]
    simp [add_comm]

theorem count_ofFn_one {n : ℕ} (f : Fin n → ℤ) (i : Fin n) :
    (List.ofFn f).count (f i)=1 ↔ ∀ j : Fin n, j ≠ i → f j≠f i := by
  classical
  rw [count_ofFn_indicator,← Finset.card_filter]
  constructor
  · intro hc j hji hval
    obtain ⟨a,ha⟩ := Finset.card_eq_one.mp hc
    have hi : i∈Finset.univ.filter (fun j => f j=f i) := by simp
    have hj : j∈Finset.univ.filter (fun j => f j=f i) := by simp [hval]
    rw [ha,Finset.mem_singleton] at hi hj
    exact hji (hj.trans hi.symm)
  · intro hh
    apply Finset.card_eq_one.mpr
    refine ⟨i,?_⟩
    ext j
    simp
    constructor
    · intro h
      by_contra hne
      exact hh j hne h
    · rintro rfl; rfl

def EWord (w : SwitchingWalk.Word) : SwitchingWalk.Word :=
  (SwitchingWalk.annotate 0 w).map fun p =>
    if p.1 ≠ 0 ∧ ((SwitchingWalk.starts 0 w).map abs).count |p.1|=1 then -p.2 else p.2

theorem EWord_word {m : ℕ} (x : Fin m → Bool) : EWord (word x)=word (ESigns x) := by
  classical
  unfold EWord
  rw [annotation_word,starts_word]
  have hmap : (List.ofFn (height x)).map abs=List.ofFn (fun i => |height x i|) := by
    simp [List.ofFn_eq_map,List.map_map,Function.comp_def]
  rw [hmap]
  simp only [List.ofFn_eq_map,List.map_map,Function.comp_def,word]
  apply List.map_congr_left
  intro i hi
  rw [← List.ofFn_eq_map]
  change (if height x i≠0 ∧
      (List.ofFn (fun j => |height x j|)).count |height x i|=1
    then -sign (x i) else sign (x i))=sign (ESigns x i)
  have hc := count_ofFn_one (fun j => |height x j|) i
  by_cases h : height x i≠0 ∧ ∀ j : Fin m, j ≠ i → |height x j|≠|height x i|
  · rw [if_pos ⟨h.1,hc.mpr h.2⟩,(E_unique_positive x i).2 h]
    cases hx : x i <;> simp [sign]
  · rw [if_neg (fun hh => h ⟨hh.1,hc.mp hh.2⟩)]
    have hh : ESigns x i≠ !x i := fun hflip => h ((E_unique_positive x i).1 hflip)
    cases hx : x i <;> cases he : ESigns x i <;> simp_all

open SwitchingWalk

theorem abs_shift_eq_of_range (k z t : ℤ) (_hk : 0<k) (hz : 0≤z) (ht : -2*k<t) :
    |k+t|=k+z ↔ t=z := by
  constructor
  · intro h
    by_cases hnon : 0≤k+t
    · rw [abs_of_nonneg hnon] at h
      omega
    · rw [abs_of_neg (by omega)] at h
      omega
  · rintro rfl
    rw [abs_of_nonneg (by omega)]

theorem abs_shift_count (k z : ℤ) (l : List ℤ) (hk : 0<k) (hz : 0≤z)
    (hl : ∀ t∈l, -2*k<t) :
    ((l.map (fun t => |k+t|)).count (k+z))=l.count z := by
  induction l with
  | nil => simp
  | cons t l ih =>
    have ht := hl t (by simp)
    have hh := abs_shift_eq_of_range k z t hk hz ht
    have hl' : ∀ y∈l, -2*k<y := fun y hy => hl y (by simp [hy])
    simp only [List.map_cons,List.count_cons,ih hl',beq_iff_eq,hh]

theorem residual_prefix (p q : Word) (k : ℤ) (hk : 0<k) (hend : p.sum=k)
    (hp : ∀ z∈starts 0 p, |z|<k)
    (hc : ∀ z, 0 < z → z<k → 2≤((starts 0 p).map abs).count z)
    (hq : ∀ z∈starts 0 q, -2*k<z) :
    EWord (p++q)=p++C q := by
  unfold EWord C
  rw [annotate_append,starts_append,zero_add,hend,List.map_append,List.map_append]
  congr 1
  · calc
      _ = (annotate 0 p).map Prod.snd := by
        apply List.map_congr_left
        intro a ha
        have hm : a.1∈starts 0 p := List.mem_map.mpr ⟨a,ha,rfl⟩
        by_cases h : a.1=0
        · rw [if_neg (by simp [h])]
        · have hab : 0 < |a.1| := abs_pos.mpr h
          have hh := hc _ hab (hp _ hm)
          rw [List.count_append,if_neg (by omega)]
      _=p := annotate_steps _ _
  · rw [annotate_shift k q,List.map_map]
    apply List.map_congr_left
    intro a ha
    simp only [Function.comp_apply]
    have hm : a.1∈starts 0 q := List.mem_map.mpr ⟨a,ha,rfl⟩
    have hz := hq _ hm
    change (if k+a.1≠0 ∧ ((starts 0 p).map abs++(starts k q).map abs).count |k+a.1|=1
      then -a.2 else a.2)=flipAt (starts 0 q) a
    unfold flipAt
    by_cases h : 0≤a.1
    · have hn : 0<k+a.1 := by omega
      have hnot : k+a.1 ∉ (starts 0 p).map abs := by
        intro hm'
        obtain ⟨z,hz',he⟩ := List.mem_map.mp hm'
        have := hp z hz'
        omega
      rw [abs_of_nonneg hn.le,List.count_append,List.count_eq_zero_of_not_mem hnot,zero_add,
        starts_shift,List.map_map]
      change (if k+a.1≠0 ∧ ((starts 0 q).map (fun t => |k+t|)).count (k+a.1)=1
        then -a.2 else a.2)=_
      rw [abs_shift_count k a.1 _ hk h hq]
      simp [hn.ne',h]
    · by_cases hz0 : k+a.1=0
      · simp [hz0,h]
      · have hlt : |k+a.1| < k := abs_lt.mpr ⟨by omega,by omega⟩
        have hh := hc _ (abs_pos.mpr hz0) hlt
        rw [List.count_append,if_neg (by omega),if_neg (by omega)]

def negWord (w : Word) : Word := w.map Neg.neg

theorem negWord_append (p q : Word) : negWord (p++q)=negWord p++negWord q := by simp [negWord]
theorem negWord_sum (w : Word) : (negWord w).sum=-w.sum := by
  induction w with
  | nil => simp [negWord]
  | cons a w ih => simp [negWord,List.sum_cons] at ih ⊢; omega
theorem negWord_invol (w : Word) : negWord (negWord w)=w := by
  simp [negWord,List.map_map]
theorem neg_up (n : ℕ) : negWord (up n)=down n := by simp [negWord,up,down,List.map_replicate]
theorem neg_down (n : ℕ) : negWord (down n)=up n := by simp [negWord,up,down,List.map_replicate]

theorem annotate_neg (h : ℤ) (w : Word) :
    annotate (-h) (negWord w)=(annotate h w).map fun a => (-a.1,-a.2) := by
  induction w generalizing h with
  | nil => simp [negWord,annotate]
  | cons a w ih =>
    simp only [negWord,List.map_cons,annotate]
    have hh : -h + -a = -(h+a) := by omega
    rw [hh,← negWord,ih]

theorem starts_neg (h : ℤ) (w : Word) :
    starts (-h) (negWord w)=(starts h w).map Neg.neg := by
  unfold starts
  rw [annotate_neg]
  simp [List.map_map,Function.comp_def]

theorem EWord_neg (w : Word) : EWord (negWord w)=negWord (EWord w) := by
  unfold EWord
  have ha := annotate_neg 0 w
  rw [neg_zero] at ha
  have hh := starts_neg 0 w
  rw [neg_zero] at hh
  rw [ha,hh]
  simp only [List.map_map,Function.comp_def,abs_neg]
  change (annotate 0 w).map (fun a => if -a.1≠0 ∧ ((starts 0 w).map (fun z => |z|)).count |a.1|=1 then - -a.2 else -a.2)=_
  unfold negWord
  rw [List.map_map]
  apply List.map_congr_left
  intro a _
  by_cases h : a.1≠0 ∧ ((starts 0 w).map abs).count |a.1|=1
  · have hn : -a.1≠0 ∧ ((starts 0 w).map abs).count |a.1|=1 := ⟨neg_ne_zero.mpr h.1,h.2⟩
    simp [h]
  · have hn : ¬(-a.1≠0 ∧ ((starts 0 w).map abs).count |a.1|=1) := fun hh => h ⟨neg_ne_zero.mp hh.1,hh.2⟩
    simp [h]

theorem abs_count (l : List ℤ) (z : ℤ) (hz : 0 < z) :
    (l.map abs).count z=l.count z+l.count (-z) := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons,List.count_cons,ih,beq_iff_eq]
    have ha : |a|=z ↔ a=z ∨ a=-z := by
      constructor
      · intro h
        by_cases hh : 0≤a
        · left; rwa [abs_of_nonneg hh] at h
        · right; rw [abs_of_neg (by omega)] at h; omega
      · rintro (rfl|rfl)
        · exact abs_of_pos hz
        · rw [abs_neg,abs_of_pos hz]
    by_cases h : a=z
    · have hn : a≠-z := by omega
      rw [if_pos (ha.mpr (Or.inl h)),if_pos h,if_neg hn]
      omega
    · by_cases hn : a=-z
      · rw [if_pos (ha.mpr (Or.inr hn)),if_neg h,if_pos hn]
        omega
      · rw [if_neg (fun hh => (ha.mp hh).elim h hn),if_neg h,if_neg hn]
        omega

/-- Oriented square-block walk, with final extremum +k. -/
def W : ℕ → Word
  | 0 => []
  | k+1 => negWord (W k)++up (2*k+1)

theorem W_sum (k : ℕ) : (W k).sum=(k:ℤ) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [W,List.sum_append,negWord_sum,ih,up_sum]; push_cast; omega

theorem W_length (k : ℕ) : (W k).length=k*k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [W,List.length_append,negWord,List.length_map,ih,up,List.length_replicate]
    ring

theorem W_start_bound (k : ℕ) : ∀ z∈starts 0 (W k), |z|<(k:ℤ) := by
  induction k with
  | zero => simp [W,starts,annotate]
  | succ k ih =>
    intro z hz
    rw [W,starts_append,negWord_sum,W_sum,zero_add] at hz
    have hn := starts_neg 0 (W k)
    rw [neg_zero] at hn
    rw [hn,List.mem_append,List.mem_map] at hz
    rcases hz with ⟨y,hy,rfl⟩|hy
    · rw [abs_neg]; have hh := ih y hy; push_cast; omega
    · have hc := List.count_pos_iff.mpr hy
      rw [up_count] at hc
      have hh : -(k:ℤ)≤z ∧ z < -(k:ℤ)+(2*k+1:ℕ) := by split at hc <;> omega
      apply abs_lt.mpr
      constructor <;> push_cast at * <;> omega

theorem W_repeated (k : ℕ) (z : ℤ) (hz : 0 < z) (hzk : z<(k:ℤ)) :
    2≤((starts 0 (W k)).map abs).count z := by
  cases k with
  | zero => omega
  | succ k =>
    rw [W,starts_append,negWord_sum,W_sum,zero_add,List.map_append,List.count_append]
    have hh := abs_count (starts (-(k:ℤ)) (up (2*k+1))) z hz
    rw [hh,up_count,up_count]
    have h1 : -(k:ℤ)≤z ∧ z < -(k:ℤ)+(2*k+1:ℕ) := by push_cast at *; omega
    have h2 : -(k:ℤ)≤ -z ∧ -z < -(k:ℤ)+(2*k+1:ℕ) := by push_cast at *; omega
    rw [if_pos h1,if_pos h2]
    omega

def UnitWord (w : Word) : Prop := ∀ a∈w, a=1 ∨ a=-1

theorem unit_neg {w : Word} (h : UnitWord w) : UnitWord (negWord w) := by
  intro a ha
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha
  rcases h b hb with rfl|rfl <;> decide

theorem W_unit (k : ℕ) : UnitWord (W k) := by
  induction k with
  | zero => simp [W,UnitWord]
  | succ k ih =>
    intro a ha
    rw [W,List.mem_append] at ha
    rcases ha with ha|ha
    · exact unit_neg ih a ha
    · exact Or.inl (List.eq_of_mem_replicate ha)

theorem starts_unit_lower (w : Word) (h : UnitWord w) (j : ℤ) :
    ∀ z∈starts j w, j-(w.length:ℤ)<z := by
  induction w generalizing j with
  | nil => simp [starts,annotate]
  | cons a w ih =>
    have ha := h a (by simp)
    have hw : UnitWord w := fun b hb => h b (by simp [hb])
    intro z hz
    rw [starts_cons,List.mem_cons] at hz
    rcases hz with rfl|hz
    · simp
    · have hh := ih hw (j+a) z hz
      simp only [List.length_cons]
      push_cast
      omega

theorem W_residual (k : ℕ) (hk : 0<k) (q : Word) (hq : UnitWord q) (hlen : q.length≤2*k) :
    EWord (W k++q)=W k++C q := by
  apply residual_prefix _ _ (k:ℤ) (by exact_mod_cast hk) (W_sum k) (W_start_bound k)
    (fun z hz hzk => W_repeated k z hz hzk)
  intro z hz
  have hh := starts_unit_lower q hq 0 z hz
  omega

theorem initial_square_step (k b : ℕ) :
    EWord (W k++down (2*k+1+b))=W k++down (2*k+1)++up b := by
  let P := starts 0 (W k)
  let D := starts (k:ℤ) (down (2*k+1+b))
  let H := (P++D).map abs
  have hcount (z : ℤ) (hz : 0 < z) :
      H.count z=(P.map abs).count z+D.count z+D.count (-z) := by
    unfold H
    rw [List.map_append,List.count_append,abs_count D z hz]
    omega
  have hD (z : ℤ) : D.count z=if (k:ℤ)-(2*k+1+b:ℕ)<z ∧ z ≤ k then 1 else 0 := down_count _ _ _
  have low_keep (z : ℤ) (hz : |z|≤(k:ℤ)) :
      ¬(z≠0 ∧ H.count |z|=1) := by
    intro he
    have hp : 0 < |z| := abs_pos.mpr he.1
    have h1 : (k:ℤ)-(2*k+1+b:ℕ)< |z| ∧ |z| ≤ k := by push_cast; omega
    have h2 : (k:ℤ)-(2*k+1+b:ℕ)< -|z| ∧ -|z| ≤ k := by push_cast; omega
    have hh := hcount |z| hp
    rw [hD,if_pos h1,hD,if_pos h2] at hh
    omega
  have high_flip (z : ℤ) (hz : (k:ℤ)-(2*k+1+b:ℕ)<z) (hz' : z< -(k:ℤ)) :
      z≠0 ∧ H.count |z|=1 := by
    have hab : |z|= -z := abs_of_neg (by omega)
    have hab' : 0 < |z| := abs_pos.mpr (by omega)
    have hnot : |z|∉P.map abs := by
      intro hmem
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hmem
      have hh := W_start_bound k y hy
      omega
    have hh := hcount |z| hab'
    rw [List.count_eq_zero_of_not_mem hnot,hab,hD,hD,neg_neg] at hh
    have h1 : ¬ ((k:ℤ)-(2*k+1+b:ℕ)< -z ∧ -z ≤ k) := by omega
    have h2 : (k:ℤ)-(2*k+1+b:ℕ)<z ∧ z ≤ k := ⟨hz,by omega⟩
    rw [if_neg h1,if_pos h2] at hh
    exact ⟨by omega,by rw [hab]; omega⟩
  unfold EWord
  have hstarts : (starts 0 (W k++down (2*k+1+b))).map abs=H := by
    rw [starts_append,W_sum,zero_add]
  rw [hstarts,annotate_append,W_sum,zero_add]
  rw [show down (2*k+1+b)=down (2*k+1)++down b by simp only [down,List.replicate_add],
    annotate_append,down_sum,List.map_append,List.map_append]
  have hP : (annotate 0 (W k)).map (fun p =>
      if p.1≠0 ∧ H.count |p.1|=1 then -p.2 else p.2)=W k := by
    calc
      _ = (annotate 0 (W k)).map Prod.snd := by
        apply List.map_congr_left
        intro a ha
        have hm : a.1∈starts 0 (W k) := List.mem_map.mpr ⟨a,ha,rfl⟩
        rw [if_neg (low_keep a.1 (W_start_bound k a.1 hm).le)]
      _ = _ := annotate_steps _ _
  have hD1 : (annotate (k:ℤ) (down (2*k+1))).map (fun p =>
      if p.1≠0 ∧ H.count |p.1|=1 then -p.2 else p.2)=down (2*k+1) := by
    calc
      _ = (annotate (k:ℤ) (down (2*k+1))).map Prod.snd := by
        apply List.map_congr_left
        intro a ha
        have hh := down_annotation _ _ ha
        have hlow : |a.1|≤(k:ℤ) := abs_le.mpr (by constructor <;> push_cast at * <;> omega)
        rw [if_neg (low_keep _ hlow)]
      _ = _ := annotate_steps _ _
  have hD2 : (annotate ((k:ℤ)+ -(2*k+1:ℕ)) (down b)).map (fun p =>
      if p.1≠0 ∧ H.count |p.1|=1 then -p.2 else p.2)=up b := by
    calc
      _ = (annotate ((k:ℤ)+ -(2*k+1:ℕ)) (down b)).map (fun p => -p.2) := by
        apply List.map_congr_left
        intro a ha
        have hh := down_annotation _ _ ha
        rw [if_pos (high_flip a.1 (by push_cast at *; omega) (by push_cast at *; omega))]
      _ = _ := by
        have hh : (annotate ((k:ℤ)+ -(2*k+1:ℕ)) (down b)).map (fun p => -p.2)=
          ((annotate ((k:ℤ)+ -(2*k+1:ℕ)) (down b)).map Prod.snd).map Neg.neg := by
            rw [List.map_map]; rfl
        rw [hh,annotate_steps]
        exact neg_down b
  rw [hP,hD1,hD2,List.append_assoc]

theorem initial_square_step_oriented (k b : ℕ) :
    EWord (W k++down (2*k+1+b))=negWord (W (k+1)++down b) := by
  rw [initial_square_step,W,negWord_append,negWord_append,negWord_invol,neg_up,neg_down]

def EOrbit : ℕ → Word → Word
  | 0,w => w
  | n+1,w => EWord (EOrbit n w)

theorem EOrbit_neg (n : ℕ) (w : Word) : EOrbit n (negWord w)=negWord (EOrbit n w) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [EOrbit,ih,EOrbit,EWord_neg]

theorem EOrbit_add (n k : ℕ) (w : Word) : EOrbit (n+k) w=EOrbit n (EOrbit k w) := by
  induction n with
  | zero => simp [EOrbit]
  | succ n ih => rw [show n+1+k=n+k+1 by omega,EOrbit,EOrbit,ih]

def SameOrNeg (a b : Word) : Prop := a=b ∨ a=negWord b
theorem sameOrNeg_neg (a b : Word) (h : SameOrNeg a (negWord b)) : SameOrNeg a b := by
  rcases h with h|h
  · exact Or.inr h
  · exact Or.inl (h.trans (negWord_invol _))
theorem sameOrNeg_map (a b : Word) (h : SameOrNeg a b) : SameOrNeg (EWord a) (EWord b) := by
  rcases h with rfl|h
  · exact Or.inl rfl
  · exact Or.inr (by rw [h,EWord_neg])
theorem sameOrNeg_trans (a b c : Word) (h : SameOrNeg a b) (h' : SameOrNeg b c) : SameOrNeg a c := by
  rcases h with rfl|h
  · exact h'
  · rcases h' with rfl|h'
    · exact Or.inr h
    · exact Or.inl (by rw [h,h',negWord_invol])

theorem initial_progression (m k : ℕ) (hk : k*k≤m) :
    SameOrNeg (EOrbit k (up m)) (W k++down (m-k*k)) := by
  induction k with
  | zero =>
    right
    simp [EOrbit,W,neg_down]
  | succ k ih =>
    have hk' : k*k≤m := by nlinarith
    have hm : 2*k+1+(m-(k+1)*(k+1))=m-k*k := by
      rw [show (k+1)*(k+1)=k*k+2*k+1 by ring] at hk ⊢
      omega
    have h := sameOrNeg_map _ _ (ih hk')
    rw [← hm,initial_square_step_oriented] at h
    exact sameOrNeg_neg _ _ h

theorem entry_equiv (m k r : ℕ) (hk : 0<k) (hm : m=k*k+r) :
    SameOrNeg (EOrbit (k-1) (up m)) (W k++up r) := by
  obtain ⟨u,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : k≠0)
  have hk' : u*u≤m := by nlinarith
  have hh := initial_progression m u hk'
  have hsplit : m-u*u=2*u+1+r := by
    rw [show u.succ*u.succ=u*u+2*u+1 by simp only [Nat.succ_eq_add_one]; ring] at hm
    omega
  rw [hsplit] at hh
  have he : W u++down (2*u+1+r)=negWord (W (u+1)++up r) := by
    rw [W,negWord_append,negWord_append,negWord_invol,neg_up,neg_up,
      show down (2*u+1+r)=down (2*u+1)++down r by simp only [down,List.replicate_add]]
    simp only [List.append_assoc]
  rw [he] at hh
  simpa using sameOrNeg_neg _ _ hh

theorem C_unit (w : Word) (hw : UnitWord w) : UnitWord (C w) := by
  intro a ha
  obtain ⟨p,hp,rfl⟩ := List.mem_map.mp ha
  have hh : p.2∈w := by rw [← annotate_steps 0 w]; exact List.mem_map.mpr ⟨p,hp,rfl⟩
  rcases hw p.2 hh with h|h <;> unfold flipAt <;> split <;> simp [h]

theorem C_length_local (w : Word) : (C w).length=w.length := by
  have hl (h : ℤ) (w : Word) : (annotate h w).length=w.length := by
    induction w generalizing h with
    | nil => rfl
    | cons a l ih => simp [annotate,ih]
  simp [C,hl]

theorem orbit_unit (n : ℕ) (w : Word) (h : UnitWord w) : UnitWord (orbit n w) := by
  induction n with
  | zero => exact h
  | succ n ih => exact C_unit _ ih

theorem orbit_length_local (n : ℕ) (w : Word) : (orbit n w).length=w.length := by
  induction n with
  | zero => rfl
  | succ n ih => rw [orbit,C_length_local,ih]

theorem up_unit (r : ℕ) : UnitWord (up r) := fun _ ha => Or.inl (List.eq_of_mem_replicate ha)

theorem W_residual_orbit (k r n : ℕ) (hk : 0<k) (hr : r≤2*k) :
    EOrbit n (W k++up r)=W k++orbit n (up r) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [EOrbit,ih]
    have hlen : (orbit n (up r)).length≤2*k := by
      rw [orbit_length_local]; simpa [up] using hr
    rw [W_residual k hk _ (orbit_unit n _ (up_unit r)) hlen,orbit]

theorem even_walk_after_entry (m k r : ℕ) (hk : 0<k) (hm : m=k*k+r) (hr : r≤2*k) :
    ∃ neg : Bool, ∀ n, EOrbit (k-1+n) (up m)=
      if neg then negWord (W k++orbit n (up r)) else W k++orbit n (up r) := by
  rcases entry_equiv m k r hk hm with h|h
  · refine ⟨false,fun n => ?_⟩
    rw [show k-1+n=n+(k-1) by omega,EOrbit_add,h,W_residual_orbit k r n hk hr]
    rfl
  · refine ⟨true,fun n => ?_⟩
    rw [show k-1+n=n+(k-1) by omega,EOrbit_add,h,EOrbit_neg,W_residual_orbit k r n hk hr]
    rfl

theorem graph_gauge_injective {m : ℕ} (x y : Fin (m+1) → Bool) (h0 : x 0=y 0)
    (he : ∀ u v, adj x u v=adj y u v) : x=y := by
  funext i
  by_cases hi : i=0
  · rwa [hi]
  · have hlt : (0:Fin (m+1)) < i := by
      have hv : i.val≠0 := fun hh => hi (Fin.ext hh)
      change 0 < i.val
      omega
    have hh := he (0,false) (i,true)
    simp only [adj,orig,show (0:Fin (m+1))≠i by exact Ne.symm hi,if_false,hlt,if_true,h0] at hh
    cases h1 : y 0 <;> cases h2 : x i <;> cases h3 : y i <;> simp_all

theorem word_injective {m : ℕ} : Function.Injective (@word m) := by
  intro x y h
  have he : (fun i => sign (x i))=(fun i => sign (y i)) := List.ofFn_injective h
  funext i
  have h' := congrFun he i
  cases hx : x i <;> cases hy : y i <;> simp [sign,hx,hy] at h' ⊢

noncomputable def signOrbit {m : ℕ} : ℕ → (Fin m → Bool)
  | 0 => fun _ => true
  | n+1 => ESigns (signOrbit n)

theorem signOrbit_word {m n : ℕ} : word (@signOrbit m n)=EOrbit n (up m) := by
  induction n with
  | zero => simp [signOrbit,word,EOrbit,sign,up,List.ofFn_const]
  | succ n ih => rw [signOrbit,← EWord_word,ih,EOrbit]

theorem signOrbit_center {m n : ℕ} : (@signOrbit (m+1) n) 0=true := by
  induction n with
  | zero => rfl
  | succ n ih => rw [signOrbit,E_keeps_center,ih]

theorem graphOrbit_step {m : ℕ} (n : ℕ) (u v : V m) :
    QAdj (@signOrbit m n) u v=adj (@signOrbit m (n+1)) u v := by
  rw [Q_eq_E,signOrbit]

theorem graphOrbit_repeat_iff {m : ℕ} (i j : ℕ) :
    (∀ u v, adj (@signOrbit (m+1) i) u v=adj (@signOrbit (m+1) j) u v) ↔
    EOrbit i (up (m+1))=EOrbit j (up (m+1)) := by
  constructor
  · intro h
    have he := graph_gauge_injective (@signOrbit (m+1) i) (@signOrbit (m+1) j)
      (by rw [signOrbit_center,signOrbit_center]) h
    rw [← signOrbit_word,← signOrbit_word,he]
  · intro h
    rw [← signOrbit_word,← signOrbit_word] at h
    have he := word_injective h
    intro u v; rw [he]

def changesFrom (x : ℤ) : Word → ℕ
  | [] => 0
  | y::ys => (if x=y then 0 else 1)+changesFrom y ys

def changes : Word → ℕ
  | [] => 0
  | x::xs => changesFrom x xs

def lastD (x : ℤ) : Word → ℤ
  | [] => x
  | y::ys => lastD y ys

theorem changesFrom_append (x : ℤ) (p q : Word) :
    changesFrom x (p++q)=changesFrom x p+changesFrom (lastD x p) q := by
  induction p generalizing x with
  | nil => simp [changesFrom,lastD]
  | cons a p ih => simp [changesFrom,lastD,ih,add_assoc]

theorem changes_append (p q : Word) (x : ℤ) (hp : p≠[]) :
    changes (p++q)=changes p+changesFrom (lastD x p) q := by
  cases p with
  | nil => contradiction
  | cons a p => simp [changes,changesFrom_append,lastD]

theorem changesFrom_neg (x : ℤ) (w : Word) :
    changesFrom (-x) (negWord w)=changesFrom x w := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    change (if -x= -a then 0 else 1)+changesFrom (-a) (negWord w)=(if x=a then 0 else 1)+changesFrom a w
    rw [ih]
    simp

theorem changes_neg (w : Word) : changes (negWord w)=changes w := by
  cases w with
  | nil => rfl
  | cons a w => exact changesFrom_neg a w

theorem changesFrom_replicate (x y : ℤ) (n : ℕ) (hn : 0<n) :
    changesFrom x (List.replicate n y)=if x=y then 0 else 1 := by
  have hzero : ∀ n : ℕ, changesFrom y (List.replicate n y)=0 := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => simp [List.replicate_succ,changesFrom,ih]
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
  simp [List.replicate_succ,changesFrom,hzero]

theorem lastD_replicate (x y : ℤ) (n : ℕ) (hn : 0<n) :
    lastD x (List.replicate n y)=y := by
  have hh : ∀ n : ℕ, lastD y (List.replicate n y)=y := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => simpa [List.replicate_succ,lastD] using ih
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
  simp [List.replicate_succ,lastD,hh]

theorem lastD_append (x : ℤ) (p q : Word) :
    lastD x (p++q)=lastD (lastD x p) q := by
  induction p generalizing x with
  | nil => rfl
  | cons a p ih => simp [lastD,ih]

theorem lastD_neg (x : ℤ) (w : Word) :
    lastD (-x) (negWord w)= -(lastD x w) := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih => exact ih a

theorem W_last (k : ℕ) (hk : 0<k) (x : ℤ) : lastD x (W k)=1 := by
  obtain ⟨u,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : k≠0)
  rw [W,lastD_append]
  exact lastD_replicate _ _ _ (by omega)

theorem W_nonempty (k : ℕ) (hk : 0<k) : W k≠[] := by
  intro h
  have hh := W_length k
  rw [h] at hh
  simp at hh
  omega

theorem W_changes (k : ℕ) (hk : 0<k) : changes (W k)=k-1 := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h0 : k=0
    · subst k; decide
    have hn : negWord (W k)≠[] := by
      intro hh
      have h := congrArg negWord hh
      rw [negWord_invol] at h
      exact W_nonempty k (by omega) h
    rw [W,changes_append _ _ 0 hn,changes_neg,ih (by omega)]
    have hlast : lastD 0 (negWord (W k)) = -1 := by
      have hh := lastD_neg 0 (W k)
      rw [neg_zero,W_last k (by omega) 0] at hh
      exact hh
    rw [hlast,up,changesFrom_replicate _ _ _ (by omega)]
    norm_num
    omega

theorem down_changes (n : ℕ) : changes (down n)=0 := by
  cases n with
  | zero => rfl
  | succ n =>
    unfold down
    rw [List.replicate_succ,changes]
    by_cases hn : n=0
    · subst n; rfl
    · rw [changesFrom_replicate _ _ _ (by omega)]
      simp

theorem early_changes_bound (m t : ℕ) (hm : t*t≤m) :
    changes (EOrbit t (up m))≤t := by
  have hh := initial_progression m t hm
  have he : changes (EOrbit t (up m))=changes (W t++down (m-t*t)) := by
    rcases hh with h|h
    · rw [h]
    · rw [h,changes_neg]
  rw [he]
  by_cases ht : t=0
  · subst t; simp [W,down_changes]
  have hp := W_nonempty t (by omega)
  rw [changes_append _ _ 0 hp,W_changes t (by omega),W_last t (by omega) 0]
  by_cases hb : m-t*t=0
  · rw [hb]
    simp [down,changesFrom]
  · rw [down,changesFrom_replicate _ _ _ (by omega)]
    norm_num
    omega

theorem late_changes_lower (m k r n : ℕ) (hk : 0<k) (hm : m=k*k+r) (hr : r≤2*k) :
    k-1≤changes (EOrbit (k-1+n) (up m)) := by
  obtain ⟨b,hb⟩ := even_walk_after_entry m k r hk hm hr
  rw [hb n]
  cases b <;> simp only [Bool.false_eq_true,if_false,if_true,changes_neg] <;>
    rw [changes_append _ _ 0 (W_nonempty k hk),W_changes k hk] <;> omega

theorem EOrbit_repeat_mul (w : Word) (i d : ℕ) (h : EOrbit (i+d) w=EOrbit i w) (n : ℕ) :
    EOrbit (i+n*d) w=EOrbit i w := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      EOrbit (i+(n+1)*d) w=EOrbit (n*d) (EOrbit (i+d) w) := by rw [← EOrbit_add]; congr 1; ring
      _=EOrbit (n*d) (EOrbit i w) := by rw [h]
      _=EOrbit i w := by rw [← EOrbit_add,show n*d+i=i+n*d by omega,ih]

theorem no_early_repeat (m k r i j : ℕ) (hk : 0<k) (hm : m=k*k+r) (hr : r≤2*k)
    (hij : i < j) (he : EOrbit i (up m)=EOrbit j (up m)) : k-1 ≤ i := by
  by_contra hh
  have hi : i<k-1 := by omega
  have hmass : i*i≤m := by
    have hle : i≤k := by omega
    have hsq := Nat.mul_le_mul hle hle
    omega
  have hchanges := early_changes_bound m i hmass
  let d := j-i
  have hd : 0<d := by dsimp [d]; omega
  have hreturn : EOrbit (i+d) (up m)=EOrbit i (up m) := by rw [show i+d=j by dsimp [d]; omega]; exact he.symm
  have hret := EOrbit_repeat_mul (up m) i d hreturn k
  have hge : k-1 ≤ i+k*d := by
    have hmul := Nat.mul_le_mul_left k (show 1≤d by omega)
    omega
  have hlate := late_changes_lower m k r (i+k*d-(k-1)) hk hm hr
  rw [show k-1+(i+k*d-(k-1))=i+k*d by omega,hret] at hlate
  omega

theorem even_after_repeat_iff (m k r i j : ℕ) (hk : 0<k) (hm : m=k*k+r) (hr : r≤2*k) :
    EOrbit (k-1+i) (up m)=EOrbit (k-1+j) (up m) ↔ orbit i (up r)=orbit j (up r) := by
  obtain ⟨b,hb⟩ := even_walk_after_entry m k r hk hm hr
  rw [hb i,hb j]
  cases b
  · simp
  · simp only [if_true]
    constructor
    · intro he
      have hh := congrArg negWord he
      rw [negWord_invol,negWord_invol] at hh
      simpa using hh
    · intro he; rw [he]

theorem even_walk_exact (m k r : ℕ) (hk : 0<k) (hm : m=k*k+r) (hr : r≤2*k) :
    let T := k-1+transient r
    let P := period r
    0 < P ∧ EOrbit (T+P) (up m)=EOrbit T (up m) ∧
    ∀ (i j : ℕ), i < j → EOrbit i (up m) = EOrbit j (up m) → T ≤ i ∧ P ∣ j-i := by
  dsimp
  have hc := all_residual_exact r
  refine ⟨hc.1,?_,?_⟩
  · rw [show k-1+transient r+period r=k-1+(transient r+period r) by omega]
    exact (even_after_repeat_iff m k r _ _ hk hm hr).2 hc.2.1
  · intro i j hij he
    have hi := no_early_repeat m k r i j hk hm hr hij he
    have hj : k-1 ≤ j := by omega
    have he' : orbit (i-(k-1)) (up r)=orbit (j-(k-1)) (up r) := by
      apply (even_after_repeat_iff m k r _ _ hk hm hr).1
      rwa [show k-1+(i-(k-1))=i by omega,show k-1+(j-(k-1))=j by omega]
    have ht := hc.2.2 _ _ (by omega) he'
    refine ⟨by omega,?_⟩
    have hd := ht.2
    rwa [show j-(k-1)-(i-(k-1))=j-i by omega] at hd

/-- Actual labelled repeated-degree Seidel switching on every even graph,
    in the canonical centre-out equivalent labelling. -/
theorem even_graph_exact (m k r : ℕ) (hk : 0<k) (hm : m+1=k*k+r) (hr : r≤2*k) :
    let T := k-1+transient r
    let P := period r
    0 < P ∧ (∀ u v, adj (@signOrbit (m+1) (T+P)) u v=adj (@signOrbit (m+1) T) u v) ∧
    ∀ (i j : ℕ), i < j → (∀ u v, adj (@signOrbit (m+1) i) u v=adj (@signOrbit (m+1) j) u v) →
        T ≤ i ∧ P ∣ j-i := by
  dsimp
  have hh := even_walk_exact (m+1) k r hk hm hr
  exact ⟨hh.1,(graphOrbit_repeat_iff _ _ (m:=m)).2 hh.2.1,
    fun i j hij he => hh.2.2 i j hij ((graphOrbit_repeat_iff i j).1 he)⟩

theorem sqrt_parameters (m : ℕ) (hm : 0<m) :
    let k := m.sqrt
    let r := m-k*k
    0<k ∧ m=k*k+r ∧ r≤2*k := by
  dsimp
  have h1 := Nat.sqrt_le m
  have h2 := Nat.lt_succ_sqrt m
  rw [show m.sqrt.succ*m.sqrt.succ=m.sqrt*m.sqrt+2*m.sqrt+1 by simp only [Nat.succ_eq_add_one]; ring] at h2
  exact ⟨Nat.sqrt_pos.mpr hm,by omega,by omega⟩

/-- Canonically labelled graph on Fin(2m), so the result refers to the
    threshold A_n from the original problem rather than an abstract quotient. -/
noncomputable def canonicalOrbit (m n : ℕ) (u v : Fin (2*m)) : Bool :=
  adj (@signOrbit m n) ((labelEquiv m).symm u) ((labelEquiv m).symm v)

theorem canonicalOrbit_zero (m : ℕ) (u v : Fin (2*m)) :
    canonicalOrbit m 0 u v=canonical u v := by
  unfold canonicalOrbit
  change orig ((labelEquiv m).symm u) ((labelEquiv m).symm v)=_
  rw [orig_canonical,← labelEquiv_apply,← labelEquiv_apply,Equiv.apply_symm_apply,Equiv.apply_symm_apply]

def graphDegree {n : ℕ} (g : Fin n → Fin n → Bool) (u : Fin n) : ℤ :=
  ∑ v, weight (g u v)

def graphRepeated {n : ℕ} (g : Fin n → Fin n → Bool) (u : Fin n) : Prop :=
  ∃ v, v≠u ∧ graphDegree g v=graphDegree g u

noncomputable def graphQ {n : ℕ} (g : Fin n → Fin n → Bool) (u v : Fin n) : Bool := by
  classical
  exact switch (g u v) (decide (graphRepeated g u)) (decide (graphRepeated g v))

theorem canonical_degree (m n : ℕ) (u : Fin (2*m)) :
    graphDegree (canonicalOrbit m n) u=degree (@signOrbit m n) ((labelEquiv m).symm u) := by
  rw [degree_actual]
  unfold graphDegree canonicalOrbit
  exact (labelEquiv m).symm.sum_comp (fun v => weight (adj (@signOrbit m n) ((labelEquiv m).symm u) v))

theorem canonical_repeat (m n : ℕ) (u : Fin (2*m)) :
    graphRepeated (canonicalOrbit m n) u ↔ Repeated (@signOrbit m n) ((labelEquiv m).symm u) := by
  constructor
  · rintro ⟨v,hv,he⟩
    refine ⟨(labelEquiv m).symm v,fun hh => hv ((labelEquiv m).symm.injective hh),?_⟩
    simpa only [canonical_degree] using he
  · rintro ⟨v,hv,he⟩
    refine ⟨labelEquiv m v,fun hh => hv ((labelEquiv m).injective (by simpa using hh)),?_⟩
    rw [canonical_degree,canonical_degree,Equiv.symm_apply_apply,he]

theorem canonicalOrbit_step (m n : ℕ) (u v : Fin (2*m)) :
    graphQ (canonicalOrbit m n) u v=canonicalOrbit m (n+1) u v := by
  classical
  unfold graphQ canonicalOrbit
  have hu : decide (graphRepeated (canonicalOrbit m n) u)=
      decide (Repeated (@signOrbit m n) ((labelEquiv m).symm u)) :=
    Bool.eq_iff_iff.mpr (by simp [canonical_repeat])
  have hv : decide (graphRepeated (canonicalOrbit m n) v)=
      decide (Repeated (@signOrbit m n) ((labelEquiv m).symm v)) :=
    Bool.eq_iff_iff.mpr (by simp [canonical_repeat])
  change switch (canonicalOrbit m n u v) (decide (graphRepeated (canonicalOrbit m n) u))
    (decide (graphRepeated (canonicalOrbit m n) v)) = canonicalOrbit m (n+1) u v
  rw [hu,hv]
  exact graphOrbit_step n _ _

theorem canonicalOrbit_repeat_iff (m i j : ℕ) :
    (∀ u v, canonicalOrbit m i u v=canonicalOrbit m j u v) ↔
    (∀ u v, adj (@signOrbit m i) u v=adj (@signOrbit m j) u v) := by
  constructor
  · intro h u v
    have hh := h (labelEquiv m u) (labelEquiv m v)
    simpa [canonicalOrbit] using hh
  · intro h u v
    exact h ((labelEquiv m).symm u) ((labelEquiv m).symm v)

theorem actual_even_labelled_classification (m : ℕ) :
    let k := (m+1).sqrt
    let r := m+1-k*k
    let T := k-1+transient r
    let P := period r
    0 < P ∧ (∀ u v, canonicalOrbit (m+1) (T+P) u v=canonicalOrbit (m+1) T u v) ∧
    ∀ (i j : ℕ), i < j → (∀ u v, canonicalOrbit (m+1) i u v=canonicalOrbit (m+1) j u v) →
      T ≤ i ∧ P ∣ j-i := by
  dsimp
  obtain ⟨hk,hm,hr⟩ := sqrt_parameters (m+1) (by omega)
  have hh := even_graph_exact m (m+1).sqrt (m+1-(m+1).sqrt*(m+1).sqrt) hk hm hr
  dsimp at hh
  refine ⟨hh.1,(canonicalOrbit_repeat_iff _ _ _).2 hh.2.1,?_⟩
  intro i j hij he
  exact hh.2.2 i j hij ((canonicalOrbit_repeat_iff _ _ _).1 he)

#print axioms sign_sq
#print axioms weight_flip
#print axioms orig_symm
#print axioms adj_symm
#print axioms adj_diag
#print axioms pairDegree_same
#print axioms pairDegree_outer
#print axioms pairDegree_inner
#print axioms pairDegree_formula
#print axioms degree_exact
#print axioms normalized_pair
#print axioms degree_pair_unordered
#print axioms pair_abs
#print axioms repeated_iff
#print axioms label_injective
#print axioms label_surjective
#print axioms labelEquiv_apply
#print axioms orig_canonical
#print axioms degree_actual
#print axioms repeatedPair_eq
#print axioms switch_comp
#print axioms switch_global_complement
#print axioms toggle_complement
#print axioms Q_actual
#print axioms E_complement
#print axioms Q_eq_E
#print axioms E_unique_positive
#print axioms degree_gauge_zero
#print axioms E_keeps_center
#print axioms annotate_ofFn
#print axioms annotation_word
#print axioms starts_word
#print axioms count_ofFn_indicator
#print axioms count_ofFn_one
#print axioms EWord_word
#print axioms abs_shift_eq_of_range
#print axioms abs_shift_count
#print axioms residual_prefix
#print axioms negWord_append
#print axioms negWord_sum
#print axioms negWord_invol
#print axioms neg_up
#print axioms neg_down
#print axioms annotate_neg
#print axioms starts_neg
#print axioms EWord_neg
#print axioms abs_count
#print axioms W_sum
#print axioms W_length
#print axioms W_start_bound
#print axioms W_repeated
#print axioms unit_neg
#print axioms W_unit
#print axioms starts_unit_lower
#print axioms W_residual
#print axioms initial_square_step
#print axioms initial_square_step_oriented
#print axioms EOrbit_neg
#print axioms EOrbit_add
#print axioms sameOrNeg_neg
#print axioms sameOrNeg_map
#print axioms sameOrNeg_trans
#print axioms initial_progression
#print axioms entry_equiv
#print axioms C_unit
#print axioms C_length_local
#print axioms orbit_unit
#print axioms orbit_length_local
#print axioms up_unit
#print axioms W_residual_orbit
#print axioms even_walk_after_entry
#print axioms graph_gauge_injective
#print axioms word_injective
#print axioms signOrbit_word
#print axioms signOrbit_center
#print axioms graphOrbit_step
#print axioms graphOrbit_repeat_iff
#print axioms changesFrom_append
#print axioms changes_append
#print axioms changesFrom_neg
#print axioms changes_neg
#print axioms changesFrom_replicate
#print axioms lastD_replicate
#print axioms lastD_append
#print axioms lastD_neg
#print axioms W_last
#print axioms W_nonempty
#print axioms W_changes
#print axioms down_changes
#print axioms early_changes_bound
#print axioms late_changes_lower
#print axioms EOrbit_repeat_mul
#print axioms no_early_repeat
#print axioms even_after_repeat_iff
#print axioms even_walk_exact
#print axioms even_graph_exact
#print axioms sqrt_parameters
#print axioms canonicalOrbit_zero
#print axioms canonical_degree
#print axioms canonical_repeat
#print axioms canonicalOrbit_step
#print axioms canonicalOrbit_repeat_iff
#print axioms actual_even_labelled_classification
end EvenSwitchGraph
