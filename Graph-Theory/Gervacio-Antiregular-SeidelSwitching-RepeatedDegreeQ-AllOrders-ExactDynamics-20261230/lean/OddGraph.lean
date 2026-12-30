import Graph
namespace OddSwitchGraph
open EvenSwitchGraph SwitchingWalk

abbrev OV (m : ℕ) := Option (V m)

def origO {m : ℕ} (u v : OV m) : Bool :=
  match u,v with
  | none,none => false
  | none,some _ | some _,none => true
  | some a,some b => if a.1=b.1 then false else orig a b

def adjO {m : ℕ} (x : OV m → Bool) (u v : OV m) : Bool :=
  switch (origO u v) (x u) (x v)

def pal {m : ℕ} (x : Fin m → Bool) : OV m → Bool
  | none => true
  | some a => x a.1

def labelO {m : ℕ} : OV m → Fin (2*m+1)
  | none => Fin.last (2*m)
  | some a => (label a).castSucc

theorem labelO_injective (m : ℕ) : Function.Injective (@labelO m) := by
  intro u v h
  cases u <;> cases v
  · rfl
  · rename_i v
    have hh := congrArg Fin.val h
    have hv := (label v).isLt
    simp [labelO] at hh
    omega
  · rename_i u
    have hh := congrArg Fin.val h
    have hu := (label u).isLt
    simp [labelO] at hh
    omega
  · rename_i u v
    exact congrArg some (label_injective m (Fin.castSucc_injective _ h))

theorem labelO_surjective (m : ℕ) : Function.Surjective (@labelO m) := by
  intro u
  by_cases h : u=Fin.last (2*m)
  · exact ⟨none,h.symm⟩
  · have hu : u.val < 2*m := by
      have hlt := u.isLt
      have hne : u.val ≠ 2*m := fun he => h (Fin.ext he)
      omega
    obtain ⟨a,ha⟩ := label_surjective m ⟨u.val,hu⟩
    refine ⟨some a,?_⟩
    exact Fin.ext (by simpa [labelO] using congrArg Fin.val ha)

noncomputable def labelOEquiv (m : ℕ) : OV m ≃ Fin (2*m+1) :=
  Equiv.ofBijective labelO ⟨labelO_injective m,labelO_surjective m⟩

def canonicalO {m : ℕ} (u v : Fin (2*m+1)) : Bool :=
  decide (u≠v ∧ 2*m≤u.val+v.val)

theorem origO_canonical {m : ℕ} (u v : OV m) :
    origO u v=canonicalO (labelO u) (labelO v) := by
  cases u <;> cases v
  · simp [origO,canonicalO,labelO]
  · rename_i v
    have hv := (label v).isLt
    have hne : Fin.last (2*m) ≠ (label v).castSucc := by
      intro he
      have hh := congrArg Fin.val he
      simp at hh
      omega
    simp [origO,canonicalO,labelO,hne]
  · rename_i u
    have hu := (label u).isLt
    have hne : (label u).castSucc ≠ Fin.last (2*m) := by
      intro he
      have hh := congrArg Fin.val he
      simp at hh
      omega
    simp [origO,canonicalO,labelO,hne]
  · rename_i u v
    rcases u with ⟨i,b⟩; rcases v with ⟨j,c⟩
    have hi := i.isLt
    have hj := j.isLt
    by_cases h : i=j
    · subst j
      cases b <;> cases c <;> simp [origO,canonicalO,labelO,label,Fin.ext_iff] <;> omega
    · by_cases hlt : i < j
      · have hh : i.val < j.val := hlt
        cases b <;> cases c <;> simp [origO,orig,canonicalO,labelO,label,Fin.ext_iff,h,hlt] <;> omega
      · have hh : ¬ i.val < j.val := hlt
        cases b <;> cases c <;> simp [origO,orig,canonicalO,labelO,label,Fin.ext_iff,h,hlt] <;> omega

theorem pal_edge {m : ℕ} (x : Fin m → Bool) (u v : V m) :
    adjO (pal x) (some u) (some v)=if u.1=v.1 then false else adj x u v := by
  unfold adjO origO pal adj switch
  by_cases h : u.1=v.1
  · simp [h]
  · simp [h]

theorem pal_universal {m : ℕ} (x : Fin m → Bool) (u : V m) :
    adjO (pal x) (some u) none=x u.1 ∧ adjO (pal x) none (some u)=x u.1 := by
  cases h : x u.1 <;> simp [adjO,origO,pal,switch,h]

def degreeO {m : ℕ} (x : OV m → Bool) (u : OV m) : ℤ :=
  ∑ v : OV m, weight (adjO x u v)

def pairDegreeO {m : ℕ} (x : Fin m → Bool) (u : V m) (j : Fin m) : ℤ :=
  weight (adjO (pal x) (some u) (some (j,false)))+
  weight (adjO (pal x) (some u) (some (j,true)))

theorem pairDegreeO_exact {m : ℕ} (x : Fin m → Bool) (i j : Fin m) (b : Bool) :
    pairDegreeO x (i,b) j=pairDegree x (i,b) j-(if i=j then 1 else 0) := by
  by_cases h : i=j
  · subst j
    simp [pairDegreeO,pal_edge,weight,pairDegree_same]
  · simp [pairDegreeO,pal_edge,h,pairDegree]

theorem degreeO_pair {m : ℕ} (x : Fin m → Bool) (i : Fin m) (b : Bool) :
    degreeO (pal x) (some (i,b))=degree x (i,b)-1+weight (x i) := by
  rw [degreeO,Fintype.sum_option,(pal_universal x (i,b)).1]
  rw [Fintype.sum_prod_type]
  have hh : (∑ j : Fin m, ∑ c : Bool, weight (adjO (pal x) (some (i,b)) (some (j,c))))=
      ∑ j : Fin m, pairDegreeO x (i,b) j := by
    apply Finset.sum_congr rfl
    intro j _
    rw [Fintype.sum_bool,add_comm]
    rfl
  rw [hh]
  simp only [pairDegreeO_exact,Finset.sum_sub_distrib]
  have hs : (∑ j : Fin m, (if i=j then 1 else 0 : ℤ))=1 := by
    rw [Finset.sum_eq_single i] <;> simp_all [eq_comm]
  rw [hs]
  unfold degree
  ring

theorem weight_sign (b : Bool) : 2*weight b=1+sign b := by cases b <;> decide

theorem degreeO_pair_formula {m : ℕ} (x : Fin m → Bool) (i : Fin m) (b : Bool) :
    degreeO (pal x) (some (i,b))=(m:ℤ)-(if x i then 0 else 1)+sign b*sign (x i)*height x i := by
  rw [degreeO_pair,degree_exact]
  cases hx : x i <;> simp [weight]; ring

theorem degreeO_universal {m : ℕ} (x : Fin m → Bool) :
    degreeO (pal x) none=(m:ℤ)+∑ i : Fin m, sign (x i) := by
  rw [degreeO,Fintype.sum_option,Fintype.sum_prod_type]
  have h0 : weight (adjO (pal x) none none)=0 := rfl
  rw [h0,zero_add]
  calc
    _ = ∑ j : Fin m, (1+sign (x j)) := by
      apply Finset.sum_congr rfl
      intro j _
      rw [Fintype.sum_bool,(pal_universal x (j,true)).2,(pal_universal x (j,false)).2]
      have hw := weight_sign (x j)
      change weight (x j)+weight (x j)=1+sign (x j)
      omega
    _ = _ := by simp [Finset.sum_add_distrib]


def RepeatedO {m : ℕ} (x : OV m → Bool) (u : OV m) : Prop :=
  ∃ v : OV m, v≠u ∧ degreeO x v=degreeO x u

noncomputable def QSignsO {m : ℕ} (x : OV m → Bool) : OV m → Bool := by
  classical
  exact fun u => toggle (x u) (decide (RepeatedO x u))

noncomputable def QAdjO {m : ℕ} (x : OV m → Bool) (u v : OV m) : Bool := by
  classical
  exact switch (adjO x u v) (decide (RepeatedO x u)) (decide (RepeatedO x v))

theorem QActualO {m : ℕ} (x : OV m → Bool) (u v : OV m) :
    QAdjO x u v=adjO (QSignsO x) u v := by
  unfold QAdjO adjO QSignsO
  rw [switch_comp]

theorem degreeO_adj_eq {m : ℕ} (x y : OV m → Bool)
    (h : ∀ u v, adjO x u v=adjO y u v) (u : OV m) :
    degreeO x u=degreeO y u := by
  unfold degreeO
  simp only [h]

theorem odd_gauge_injective {m : ℕ} (x y : OV m → Bool) (hx : x none=true) (hy : y none=true)
    (h : ∀ u v, adjO x u v=adjO y u v) : x=y := by
  funext u
  cases u with
  | none => rw [hx,hy]
  | some a =>
    have hh := h (some a) none
    cases h1 : x (some a) <;> cases h2 : y (some a) <;>
      simp_all [adjO,origO,switch]

noncomputable def QUniqueSignsO {m : ℕ} (x : OV m → Bool) : OV m → Bool := by
  classical
  exact fun a => toggle (x a) (!(decide (RepeatedO x a)))

theorem odd_unique_complement {m : ℕ} (x : OV m → Bool) (u v : OV m) :
    QAdjO x u v=adjO (QUniqueSignsO x) u v := by
  classical
  rw [QActualO]
  unfold adjO QSignsO QUniqueSignsO
  cases origO u v <;> cases x u <;> cases x v <;>
    cases decide (RepeatedO x u) <;> cases decide (RepeatedO x v) <;> decide


theorem adjO_toggle {m : ℕ} (x f : OV m → Bool) (u v : OV m) :
    adjO (fun a => toggle (x a) (f a)) u v=
      switch (adjO x u v) (f u) (f v) := by
  unfold adjO
  rw [switch_comp]

theorem weight_switch {e a b : Bool} :
    weight (switch e a b)=if a=b then weight e else 1-weight e := by
  cases e <;> cases a <;> cases b <;> decide

theorem degreeO_toggle_unselected {m : ℕ} (x f : OV m → Bool) (u : OV m) (hu : f u=false) :
    degreeO (fun a => toggle (x a) (f a)) u = degreeO x u +
      ∑ v : OV m, (if f v then 1-2*weight (adjO x u v) else 0) := by
  unfold degreeO
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro v _
  rw [adjO_toggle,weight_switch,hu]
  cases hf : f v <;> simp; ring

theorem degreeO_toggle_selected {m : ℕ} (x f : OV m → Bool) (u : OV m) (hu : f u=true) :
    degreeO (fun a => toggle (x a) (f a)) u = -degreeO x u +
      ∑ v : OV m, (if f v then 2*weight (adjO x u v) else 1) := by
  unfold degreeO
  rw [← Finset.sum_neg_distrib,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro v _
  rw [adjO_toggle,weight_switch,hu]
  cases hf : f v <;> simp <;> ring

noncomputable def canonicalX {m : ℕ} (x : OV m → Bool) (u v : Fin (2*m+1)) : Bool :=
  adjO x ((labelOEquiv m).symm u) ((labelOEquiv m).symm v)

theorem labelOEquiv_apply (m : ℕ) (u : OV m) : labelOEquiv m u=labelO u := rfl

theorem canonicalX_initial (m : ℕ) (u v : Fin (2*m+1)) :
    canonicalX (fun _ => true) u v=canonicalO u v := by
  unfold canonicalX adjO switch
  simp only [if_true]
  rw [origO_canonical,← labelOEquiv_apply,← labelOEquiv_apply,Equiv.apply_symm_apply,Equiv.apply_symm_apply]

theorem canonicalX_degree {m : ℕ} (x : OV m → Bool) (u : Fin (2*m+1)) :
    graphDegree (canonicalX x) u=degreeO x ((labelOEquiv m).symm u) := by
  unfold graphDegree degreeO canonicalX
  exact (labelOEquiv m).symm.sum_comp (fun v => weight (adjO x ((labelOEquiv m).symm u) v))

theorem canonicalX_repeated {m : ℕ} (x : OV m → Bool) (u : Fin (2*m+1)) :
    graphRepeated (canonicalX x) u ↔ RepeatedO x ((labelOEquiv m).symm u) := by
  constructor
  · rintro ⟨v,hv,he⟩
    refine ⟨(labelOEquiv m).symm v,fun hh => hv ((labelOEquiv m).symm.injective hh),?_⟩
    simpa only [canonicalX_degree] using he
  · rintro ⟨v,hv,he⟩
    refine ⟨labelOEquiv m v,fun hh => hv ((labelOEquiv m).injective (by simpa using hh)),?_⟩
    rw [canonicalX_degree,canonicalX_degree,Equiv.symm_apply_apply,he]

theorem canonicalX_step {m : ℕ} (x : OV m → Bool) (u v : Fin (2*m+1)) :
    graphQ (canonicalX x) u v=canonicalX (QSignsO x) u v := by
  classical
  unfold graphQ
  have hu : decide (graphRepeated (canonicalX x) u)=
      decide (RepeatedO x ((labelOEquiv m).symm u)) :=
    Bool.eq_iff_iff.mpr (by simp [canonicalX_repeated])
  have hv : decide (graphRepeated (canonicalX x) v)=
      decide (RepeatedO x ((labelOEquiv m).symm v)) :=
    Bool.eq_iff_iff.mpr (by simp [canonicalX_repeated])
  rw [hu,hv]
  exact QActualO _ _ _

theorem height_all_true {m : ℕ} (i : Fin m) :
    height (fun _ : Fin m => true) i=(i.val:ℤ) := by
  have h : Finset.univ.filter (fun j : Fin m => j < i)=Finset.Iio i := by
    ext j
    simp
  simp [height,sign,h,Fin.card_Iio]

theorem pal_const_true (m : ℕ) : pal (fun _ : Fin m => true)=(fun _ : OV m => true) := by
  funext u
  cases u <;> rfl

theorem initial_degree_pair {m : ℕ} (i : Fin m) (b : Bool) :
    degreeO (fun _ : OV m => true) (some (i,b))=(m:ℤ)+sign b*i.val := by
  rw [← pal_const_true m]
  rw [degreeO_pair_formula,height_all_true]
  simp [sign]

theorem initial_degree_none (m : ℕ) :
    degreeO (fun _ : OV m => true) none=2*(m:ℤ) := by
  rw [← pal_const_true m]
  rw [degreeO_universal]
  simp [sign]
  ring

theorem initial_repeated_pair {m : ℕ} (i : Fin m) (b : Bool) :
    RepeatedO (fun _ : OV m => true) (some (i,b)) ↔ i.val=0 := by
  constructor
  · rintro ⟨v,hv,he⟩
    cases v with
    | none =>
      rw [initial_degree_none,initial_degree_pair] at he
      have hi := i.isLt
      cases b <;> simp [sign] at he <;> omega
    | some v =>
      rcases v with ⟨j,c⟩
      rw [initial_degree_pair,initial_degree_pair] at he
      cases b <;> cases c <;> simp [sign] at he
      · have hji : i=j := Fin.ext (by omega)
        subst j; exact (hv rfl).elim
      · omega
      · omega
      · have hji : i=j := Fin.ext (by omega)
        subst j; exact (hv rfl).elim
  · intro h
    refine ⟨some (i,!b),by cases b <;> simp,?_⟩
    rw [initial_degree_pair,initial_degree_pair,h]
    simp

theorem initial_none_unique (m : ℕ) :
    ¬ RepeatedO (fun _ : OV m => true) none := by
  rintro ⟨v,hv,he⟩
  cases v with
  | none => exact hv rfl
  | some v =>
    rcases v with ⟨i,b⟩
    rw [initial_degree_none,initial_degree_pair] at *
    have hi := i.isLt
    cases b <;> simp [sign] at he <;> omega

theorem initial_QSigns (m : ℕ) :
    QSignsO (fun _ : OV m => true)=pal (fun i => decide (i.val≠0)) := by
  classical
  funext u
  cases u with
  | none => simp [QSignsO,toggle,pal,initial_none_unique]
  | some u =>
    rcases u with ⟨i,b⟩
    simp [QSignsO,toggle,pal,initial_repeated_pair]

theorem adjO_diag {m : ℕ} (x : OV m → Bool) (u : OV m) :
    adjO x u u=false := by
  cases u <;> simp [adjO,switch,origO]

def oneFlip {m : ℕ} (a : OV m) : OV m → Bool := fun v => decide (v=a)

def twoFlip {m : ℕ} (a b : OV m) : OV m → Bool := fun v => decide (v=a ∨ v=b)

theorem degreeO_one_unselected {m : ℕ} (x : OV m → Bool) (a u : OV m) (hu : u≠a) :
    degreeO (fun v => toggle (x v) (oneFlip a v)) u=
      degreeO x u+1-2*weight (adjO x u a) := by
  rw [degreeO_toggle_unselected _ _ _ (by simp [oneFlip,hu])]
  have hs : (∑ v : OV m, (if oneFlip a v then 1-2*weight (adjO x u v) else 0))=
      1-2*weight (adjO x u a) := by
    rw [Finset.sum_eq_single a] <;> simp_all [oneFlip]
  rw [hs]
  ring

theorem degreeO_one_selected {m : ℕ} (x : OV m → Bool) (a : OV m) :
    degreeO (fun v => toggle (x v) (oneFlip a v)) a=2*(m:ℤ)-degreeO x a := by
  rw [degreeO_toggle_selected _ _ _ (by simp [oneFlip])]
  have hh : ∀ v : OV m, (if oneFlip a v then 2*weight (adjO x a v) else 1)=
      1-(if v=a then 1 else 0) := by
    intro v
    by_cases h : v=a
    · subst v
      simp [oneFlip,adjO_diag,weight]
    · simp [oneFlip,h]
  simp only [hh,Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,Fintype.card_option,
    Fintype.card_prod,Fintype.card_fin,Fintype.card_bool,nsmul_eq_mul,mul_one,Nat.cast_add,Nat.cast_mul,Nat.cast_one,Nat.cast_ofNat]
  have hs : (∑ v : OV m, (if v=a then 1 else 0 : ℤ))=1 := by
    rw [Finset.sum_eq_single a] <;> simp_all
  rw [hs]
  ring

theorem sum_two_single {m : ℕ} (a b : OV m) (hab : a≠b) (f : OV m → ℤ) :
    (∑ v : OV m, (if v=a ∨ v=b then f v else 0))=f a+f b := by
  have hh : ∀ v : OV m, (if v=a ∨ v=b then f v else 0)=
      (if v=a then f v else 0)+(if v=b then f v else 0) := by
    intro v
    by_cases ha : v=a <;> by_cases hb : v=b
    · exact (hab (ha.symm.trans hb)).elim
    · simp [ha,hab]
    · simp [hb,Ne.symm hab]
    · simp [ha,hb]
  simp only [hh,Finset.sum_add_distrib]
  congr 1
  · rw [Finset.sum_eq_single a] <;> simp_all
  · rw [Finset.sum_eq_single b] <;> simp_all

theorem degreeO_two_unselected {m : ℕ} (x : OV m → Bool) (a b u : OV m)
    (hab : a≠b) (ha : u≠a) (hb : u≠b) :
    degreeO (fun v => toggle (x v) (twoFlip a b v)) u=
      degreeO x u+2-2*weight (adjO x u a)-2*weight (adjO x u b) := by
  rw [degreeO_toggle_unselected _ _ _ (by simp [twoFlip,ha,hb])]
  simp only [twoFlip,decide_eq_true_eq]
  rw [sum_two_single a b hab]
  ring

theorem degreeO_two_selected {m : ℕ} (x : OV m → Bool) (a b : OV m) (hab : a≠b) :
    degreeO (fun v => toggle (x v) (twoFlip a b v)) a=
      2*(m:ℤ)-1-degreeO x a+2*weight (adjO x a b) := by
  rw [degreeO_toggle_selected _ _ _ (by simp [twoFlip])]
  have hh : ∀ v : OV m, (if twoFlip a b v then 2*weight (adjO x a v) else 1)=
    1+(if v=a ∨ v=b then 2*weight (adjO x a v)-1 else 0) := by
    intro v
    by_cases hv : v=a ∨ v=b <;> simp [twoFlip,hv]
  simp only [hh,Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,Fintype.card_option,
    Fintype.card_prod,Fintype.card_fin,Fintype.card_bool,nsmul_eq_mul,mul_one,Nat.cast_add,Nat.cast_mul,Nat.cast_one,Nat.cast_ofNat]
  rw [sum_two_single a b hab,adjO_diag]
  simp [weight]
  ring

def RepeatInterval {m : ℕ} (x : OV m → Bool) (a b : ℤ) : Prop :=
  ∀ z : ℤ, a≤z → z≤b →
    ∃ u v : OV m, u≠v ∧ degreeO x u=(m:ℤ)+z ∧ degreeO x v=(m:ℤ)+z

theorem repeat_interval_union {m : ℕ} (x : OV m → Bool) {a b c d : ℤ}
    (hab : RepeatInterval x a b) (hcd : RepeatInterval x c d) (hjoin : c≤b+1) :
    RepeatInterval x a d := by
  intro z hz1 hz2
  by_cases hz : z≤b
  · exact hab z hz1 hz
  · exact hcd z (by omega) hz2

theorem interval_all_repeated {m : ℕ} (x : OV m → Bool) {a b : ℤ}
    (hrep : RepeatInterval x a b)
    (hbound : ∀ u : OV m, a≤degreeO x u-(m:ℤ) ∧ degreeO x u-(m:ℤ)≤b) :
    ∀ u : OV m, RepeatedO x u := by
  intro u
  obtain ⟨v,w,hvw,hv,hw⟩ := hrep _ (hbound u).1 (hbound u).2
  by_cases h : v=u
  · subst v
    exact ⟨w,Ne.symm hvw,by omega⟩
  · exact ⟨v,h,by omega⟩

theorem all_repeated_fixed {m : ℕ} (x : OV m → Bool) (h : ∀ u : OV m, RepeatedO x u) :
    ∀ u v, QAdjO x u v=adjO x u v := by
  classical
  intro u v
  simp [QAdjO,h,switch]

theorem fixed_from_interval {m : ℕ} (x : OV m → Bool) {a b : ℤ}
    (hrep : RepeatInterval x a b)
    (hbound : ∀ u : OV m, a≤degreeO x u-(m:ℤ) ∧ degreeO x u-(m:ℤ)≤b) :
    ∀ u v, QAdjO x u v=adjO x u v :=
  all_repeated_fixed x (interval_all_repeated x hrep hbound)

theorem terminal_two_interval {m : ℕ} (x : OV m → Bool) (k : ℤ) (hk : 4≤k)
    (hneg : RepeatInterval x (-k-2) (k-4))
    (hpos : RepeatInterval x (4-k) k)
    (hbound : ∀ u : OV m, -k-2≤degreeO x u-(m:ℤ) ∧ degreeO x u-(m:ℤ)≤k) :
    ∀ u v, QAdjO x u v=adjO x u v :=
  fixed_from_interval x (repeat_interval_union x hneg hpos (by omega)) hbound

theorem terminal_one_interval {m : ℕ} (x : OV m → Bool) (k : ℤ) (hk : 4≤k)
    (hneg : RepeatInterval x (-k-1) (k-3))
    (hpos : RepeatInterval x (3-k) (k-1))
    (hbound : ∀ u : OV m, -k-1≤degreeO x u-(m:ℤ) ∧ degreeO x u-(m:ℤ)≤k-1) :
    ∀ u v, QAdjO x u v=adjO x u v :=
  fixed_from_interval x (repeat_interval_union x hneg hpos (by omega)) hbound

#print axioms labelO_injective
#print axioms labelO_surjective
#print axioms origO_canonical
#print axioms pal_edge
#print axioms pal_universal
#print axioms pairDegreeO_exact
#print axioms degreeO_pair
#print axioms weight_sign
#print axioms degreeO_pair_formula
#print axioms degreeO_universal
#print axioms QActualO
#print axioms degreeO_adj_eq
#print axioms odd_gauge_injective
#print axioms odd_unique_complement
#print axioms adjO_toggle
#print axioms weight_switch
#print axioms degreeO_toggle_unselected
#print axioms degreeO_toggle_selected
#print axioms labelOEquiv_apply
#print axioms canonicalX_initial
#print axioms canonicalX_degree
#print axioms canonicalX_repeated
#print axioms canonicalX_step
#print axioms height_all_true
#print axioms pal_const_true
#print axioms initial_degree_pair
#print axioms initial_degree_none
#print axioms initial_repeated_pair
#print axioms initial_none_unique
#print axioms initial_QSigns
#print axioms adjO_diag
#print axioms degreeO_one_unselected
#print axioms degreeO_one_selected
#print axioms sum_two_single
#print axioms degreeO_two_unselected
#print axioms degreeO_two_selected
#print axioms repeat_interval_union
#print axioms interval_all_repeated
#print axioms all_repeated_fixed
#print axioms fixed_from_interval
#print axioms terminal_two_interval
#print axioms terminal_one_interval

end OddSwitchGraph
