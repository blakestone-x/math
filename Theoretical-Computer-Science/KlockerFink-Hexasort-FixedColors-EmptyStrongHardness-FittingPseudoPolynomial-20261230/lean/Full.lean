import Mathlib.Tactic
namespace HexaQuotient
open Finset

def clip (t h : ℕ) : ℕ := min t h

def capAdd (t a b : ℕ) : ℕ := clip t (a+b)

theorem clip_add (t a b : ℕ) : clip t (clip t a+clip t b)=clip t (a+b) := by
  unfold clip
  omega

theorem clip_add_left (t a b : ℕ) : clip t (clip t a+b)=clip t (a+b) := by
  unfold clip
  omega

theorem clip_add_right (t a b : ℕ) : clip t (a+clip t b)=clip t (a+b) := by
  unfold clip
  omega

theorem capAdd_assoc (t a b c : ℕ) : capAdd t (capAdd t a b) c = capAdd t a (capAdd t b c) := by
  unfold capAdd
  rw [clip_add_left,clip_add_right,Nat.add_assoc]

theorem capAdd_comm (t a b : ℕ) : capAdd t a b=capAdd t b a := by simp [capAdd,add_comm]

theorem clip_sum {α : Type*} (s : Finset α) (f : α → ℕ) (t : ℕ) :
    clip t (∑ i ∈ s, clip t (f i)) = clip t (∑ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [sum_insert ha,sum_insert ha,clip_add_left]
    calc
      _ = clip t (f a+clip t (∑ i ∈ s, clip t (f i))) := (clip_add_right t _ _).symm
      _ = _ := by rw [ih,clip_add_right]

variable {I T C X : Type*}
variable [Fintype I] [Fintype T] [Fintype C] [Fintype X]
variable [DecidableEq I] [DecidableEq T] [DecidableEq C] [DecidableEq X]

abbrev Stack (C : Type*) := Option (C × ℕ)

def mass (c : C) : Stack C → ℕ
  | none => 0
  | some (d,h) => if c=d then h else 0

def cnt (c : C) : Stack C → ℕ
  | none => 0
  | some (d,_) => if c=d then 1 else 0

def occupied : Stack C → ℕ
  | none => 0
  | some _ => 1

def clear (c : C) : Stack C → Stack C
  | none => none
  | some (d,h) => if c=d then none else some (d,h)

def finish (t : ℕ) (c : C) (h : ℕ) : Stack C :=
  if h=t then none else some (c,h)

def bucket (typeOf : I → T) (τ : T) (f : I → ℕ) : ℕ :=
  ∑ i, if typeOf i=τ then f i else 0

omit [DecidableEq I] in
theorem bucket_fiber_sum (typeOf : I → T) (neighbor : T → Bool) (f : I → ℕ) :
    (∑ τ, if neighbor τ then bucket typeOf τ f else 0) =
      ∑ i, if neighbor (typeOf i) then f i else 0 := by
  classical
  unfold bucket
  calc
    _ = ∑ τ : T, ∑ i : I, if typeOf i=τ then (if neighbor τ then f i else 0) else 0 := by
      apply sum_congr rfl
      intro τ _
      by_cases h : neighbor τ = true
      · simp [h]
      · simp [h]
    _ = _ := by
      rw [sum_comm]
      apply sum_congr rfl
      intro i _
      simp [sum_ite_eq]

omit [DecidableEq I] in
theorem clipped_bucket_sum (t : ℕ) (typeOf : I → T) (neighbor : T → Bool) (f : I → ℕ) :
    clip t (∑ τ, if neighbor τ then clip t (bucket typeOf τ f) else 0) =
      clip t (∑ i, if neighbor (typeOf i) then f i else 0) := by
  have h : (∑ τ, if neighbor τ then clip t (bucket typeOf τ f) else (0:ℕ)) =
      ∑ τ, clip t (if neighbor τ then bucket typeOf τ f else 0) := by
    apply sum_congr rfl
    intro τ _
    cases neighbor τ <;> simp [clip]
  rw [h,clip_sum,bucket_fiber_sum]

omit [Fintype C] in
theorem mass_clear (c d : C) (s : Stack C) :
    mass d (clear c s) = if d=c then 0 else mass d s := by
  rcases s with _|⟨a,h⟩
  · simp [mass,clear]
  · by_cases hc : c=a
    · subst a
      by_cases hd : d=c <;> simp [mass,clear,hd]
    · by_cases hd : d=c
      · subst d
        simp [mass,clear,hc]
      · simp [mass,clear,hc,hd]

omit [Fintype C] in
theorem cnt_clear (c d : C) (s : Stack C) :
    cnt d (clear c s) = if d=c then 0 else cnt d s := by
  rcases s with _|⟨a,h⟩
  · simp [cnt,clear]
  · by_cases hc : c=a
    · subst a
      simp [cnt,clear]
    · by_cases hd : d=c
      · subst d
        simp [cnt,clear,hc]
      · simp [cnt,clear,hc,hd]

theorem count_colors (s : Stack C) : (∑ c : C, cnt c s) = occupied s := by
  rcases s with _|⟨c,h⟩
  · simp [cnt,occupied]
  · simp [cnt,occupied]

def emptyCount : Stack C → ℕ
  | none => 1
  | some _ => 0

omit [DecidableEq I] [Fintype T] in
theorem bucket_count_colors (typeOf : I → T) (τ : T) (s : I → Stack C) :
    (∑ c : C, bucket typeOf τ (fun i => cnt c (s i))) = bucket typeOf τ (fun i => occupied (s i)) := by
  unfold bucket
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  by_cases hi : typeOf i=τ
  · simp [hi,count_colors]
  · simp [hi]

omit [DecidableEq I] [Fintype T] [Fintype C] [DecidableEq C] in
theorem bucket_occupied_empty (typeOf : I → T) (τ : T) (s : I → Stack C) :
    bucket typeOf τ (fun i => occupied (s i)) + bucket typeOf τ (fun i => emptyCount (s i)) =
      bucket typeOf τ (fun _ => 1) := by
  unfold bucket
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  by_cases hi : typeOf i=τ
  · cases hs : s i <;> simp [hi,hs,occupied,emptyCount]
  · simp [hi]

omit [DecidableEq I] [Fintype T] in
theorem capacity_iff (typeOf : I → T) (τ : T) (s : I → Stack C) :
    (∑ c : C, bucket typeOf τ (fun i => cnt c (s i))) < bucket typeOf τ (fun _ => 1) ↔
      ∃ i, typeOf i=τ ∧ s i=none := by
  rw [bucket_count_colors,← bucket_occupied_empty typeOf τ s]
  rw [Nat.lt_add_right_iff_pos]
  unfold bucket
  rw [Finset.sum_pos_iff]
  simp only [mem_univ,true_and]
  constructor
  · rintro ⟨i,hi⟩
    by_cases hh : typeOf i=τ
    · refine ⟨i,hh,?_⟩
      rw [if_pos hh] at hi
      cases hs : s i <;> simp [emptyCount,hs] at hi ⊢
    · simp [hh] at hi
  · rintro ⟨i,hi,hs⟩
    exact ⟨i,by simp [hi,hs,emptyCount]⟩

omit [Fintype T] [Fintype C] [DecidableEq C] in
theorem bucket_update (typeOf : I → T) (τ : T) (s : I → Stack C)
    (i : I) (w : Stack C) (h : s i = none) (f : Stack C → ℕ) (h0 : f none=0) :
    bucket typeOf τ (fun j => f (Function.update s i w j)) =
      bucket typeOf τ (fun j => f (s j)) + (if typeOf i=τ then f w else 0) := by
  unfold bucket
  have he : (fun j => if typeOf j=τ then f (Function.update s i w j) else 0) =
      Function.update (fun j => if typeOf j=τ then f (s j) else 0) i (if typeOf i=τ then f w else 0) := by
    funext j
    by_cases hj : j=i
    · subst j; simp
    · simp [Function.update_of_ne hj]
  rw [he,sum_update_of_mem (mem_univ i)]
  have hs := sum_erase_add univ (fun j => if typeOf j=τ then f (s j) else 0) (mem_univ i)
  have hf0 : (if typeOf i=τ then f (s i) else 0)=0 := by simp [h,h0]
  dsimp at hs
  rw [hf0,add_zero] at hs
  have he' : (univ : Finset I) \ {i} = univ.erase i := by ext j; simp
  rw [he',hs,add_comm]

abbrev Concrete (X I C : Type*) := (X → Stack C) × (I → Stack C)
abbrev Aggregate (X T C : Type*) := (X → Stack C) × (T → C → ℕ × ℕ)

def project (t : ℕ) (typeOf : I → T) (s : Concrete X I C) : Aggregate X T C :=
  (s.1,fun τ c => (bucket typeOf τ (fun i => cnt c (s.2 i)),
    clip t (bucket typeOf τ (fun i => mass c (s.2 i)))))

def coverMass (s : X → Stack C) (N : X → Bool) (c : C) : ℕ :=
  ∑ x, if N x then mass c (s x) else 0

def coverRemove (s : X → Stack C) (N : X → Bool) (c : C) : X → Stack C :=
  fun x => if N x then clear c (s x) else s x

def coverTotal (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (s : Concrete X I C) (x : X) (c : C) (h : ℕ) : ℕ :=
  clip t (h+coverMass s.1 (adj x) c+∑ i, if nbr x (typeOf i) then mass c (s.2 i) else 0)

def abstractCoverTotal (t : ℕ) (adj : X → X → Bool) (nbr : X → T → Bool)
    (q : Aggregate X T C) (x : X) (c : C) (h : ℕ) : ℕ :=
  clip t (h+coverMass q.1 (adj x) c+∑ τ, if nbr x τ then (q.2 τ c).2 else 0)

omit [DecidableEq I] [Fintype C] [DecidableEq X] in
theorem coverTotal_exact (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (s : Concrete X I C) (x : X) (c : C) (h : ℕ) :
    coverTotal t typeOf adj nbr s x c h = abstractCoverTotal t adj nbr (project t typeOf s) x c h := by
  unfold coverTotal abstractCoverTotal project
  have hh := clipped_bucket_sum t typeOf (nbr x) (fun i => mass c (s.2 i))
  rw [← clip_add_right t (h+coverMass s.1 (adj x) c) (∑ i, if nbr x (typeOf i) then mass c (s.2 i) else 0),
    ← hh, clip_add_right]

def coverStep (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (s : Concrete X I C) (x : X) (c : C) (h : ℕ) : Concrete X I C :=
  (Function.update (coverRemove s.1 (adj x) c) x (finish t c (coverTotal t typeOf adj nbr s x c h)),
   fun i => if nbr x (typeOf i) then clear c (s.2 i) else s.2 i)

def aggregateCoverStep (t : ℕ) (adj : X → X → Bool) (nbr : X → T → Bool)
    (q : Aggregate X T C) (x : X) (c : C) (h : ℕ) : Aggregate X T C :=
  (Function.update (coverRemove q.1 (adj x) c) x (finish t c (abstractCoverTotal t adj nbr q x c h)),
   fun τ d => if nbr x τ = true ∧ d=c then (0,0) else q.2 τ d)

omit [DecidableEq I] [Fintype T] [Fintype C] in
theorem bucket_clear (typeOf : I → T) (τ : T) (s : I → Stack C) (N : T → Bool)
    (c d : C) (f : Stack C → ℕ) (hf : ∀ a, f (clear c a)=if d=c then 0 else f a) :
    bucket typeOf τ (fun i => f (if N (typeOf i) then clear c (s i) else s i)) =
      if N τ = true ∧ d=c then 0 else bucket typeOf τ (fun i => f (s i)) := by
  unfold bucket
  by_cases hn : N τ=true
  · by_cases hd : d=c
    · simp only [hn,hd,and_self,↓reduceIte]
      apply sum_eq_zero
      intro i _
      by_cases hi : typeOf i=τ <;> simp [hi,hn,hf,hd]
    · simp only [hn,hd,and_false,↓reduceIte]
      apply sum_congr rfl
      intro i _
      by_cases hi : typeOf i=τ <;> simp [hi,hn,hf,hd]
  · simp only [hn]
    apply sum_congr rfl
    intro i _
    by_cases hi : typeOf i=τ <;> simp [hi,hn]

omit [Fintype C] [DecidableEq I] in
theorem coverStep_exact (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (s : Concrete X I C) (x : X) (c : C) (h : ℕ) :
    project t typeOf (coverStep t typeOf adj nbr s x c h) =
      aggregateCoverStep t adj nbr (project t typeOf s) x c h := by
  have hz := coverTotal_exact t typeOf adj nbr s x c h
  apply Prod.ext
  · simp only [project,coverStep,aggregateCoverStep]
    rw [hz]
    rfl
  · funext τ d
    simp only [project,coverStep,aggregateCoverStep]
    rw [bucket_clear typeOf τ s.2 (nbr x) c d (cnt d) (cnt_clear c d),
      bucket_clear typeOf τ s.2 (nbr x) c d (mass d) (mass_clear c d)]
    by_cases hh : nbr x τ=true ∧ d=c <;> simp [hh,clip]

def outsideTotal (t : ℕ) (nbr : X → T → Bool)
    (s : X → Stack C) (τ : T) (c : C) (h : ℕ) : ℕ :=
  clip t (h+coverMass s (fun x => nbr x τ) c)

def outsideStep (t : ℕ) (typeOf : I → T) (nbr : X → T → Bool)
    (s : Concrete X I C) (i : I) (c : C) (h : ℕ) : Concrete X I C :=
  (coverRemove s.1 (fun x => nbr x (typeOf i)) c,
   Function.update s.2 i (finish t c (outsideTotal t nbr s.1 (typeOf i) c h)))

def aggregateOutsideStep (t : ℕ) (nbr : X → T → Bool)
    (q : Aggregate X T C) (τ : T) (c : C) (h : ℕ) : Aggregate X T C :=
  let z := outsideTotal t nbr q.1 τ c h
  (coverRemove q.1 (fun x => nbr x τ) c,
   fun σ d => if z≠t ∧ σ=τ ∧ d=c then
     ((q.2 σ d).1+1,clip t ((q.2 σ d).2+z)) else q.2 σ d)

omit [Fintype T] [Fintype C] [DecidableEq X] in
theorem outsideStep_exact (t : ℕ) (typeOf : I → T) (nbr : X → T → Bool)
    (s : Concrete X I C) (i : I) (c : C) (h : ℕ) (hi : s.2 i=none) :
    project t typeOf (outsideStep t typeOf nbr s i c h) =
      aggregateOutsideStep t nbr (project t typeOf s) (typeOf i) c h := by
  apply Prod.ext
  · rfl
  · funext σ d
    let z := outsideTotal t nbr s.1 (typeOf i) c h
    change (bucket typeOf σ (fun j => cnt d (Function.update s.2 i (finish t c z) j)),
      clip t (bucket typeOf σ (fun j => mass d (Function.update s.2 i (finish t c z) j)))) =
      if z≠t ∧ σ=typeOf i ∧ d=c then
        (bucket typeOf σ (fun j => cnt d (s.2 j))+1,
          clip t (clip t (bucket typeOf σ (fun j => mass d (s.2 j)))+z)) else
        (bucket typeOf σ (fun j => cnt d (s.2 j)),
          clip t (bucket typeOf σ (fun j => mass d (s.2 j))))
    rw [bucket_update typeOf σ s.2 i (finish t c z) hi (cnt d) rfl,
      bucket_update typeOf σ s.2 i (finish t c z) hi (mass d) rfl]
    by_cases hσ : typeOf i=σ
    · subst σ
      by_cases hz : z=t <;> by_cases hd : d=c <;>
        simp [hz,hd,finish,cnt,mass,clip_add_left]
    · have hσ' : σ≠typeOf i := Ne.symm hσ
      simp [hσ,hσ']

def finishRaw (t : ℕ) (c : C) (h : ℕ) : Stack C :=
  if t ≤ h then none else some (c,h)

omit [Fintype C] [DecidableEq C] in
theorem clippedFinish_exact (t : ℕ) (c : C) (h : ℕ) :
    finish t c (clip t h) = finishRaw t c h := by
  unfold finish finishRaw clip
  by_cases ht : t≤h
  · simp [ht]
  · have hlt : h<t := by omega
    simp [min_eq_right (Nat.le_of_lt hlt),ht,Nat.ne_of_lt hlt]

def concreteLegal (s : Concrete X I C) : X⊕I → Prop
  | .inl x => s.1 x = none
  | .inr i => s.2 i = none

def abstractLegal (typeOf : I → T) (q : Aggregate X T C) : X⊕T → Prop
  | .inl x => q.1 x = none
  | .inr τ => (∑ c, (q.2 τ c).1) < bucket typeOf τ (fun _ => 1)

def label (typeOf : I → T) : X⊕I → X⊕T := Sum.map id typeOf

def concreteMove (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (s : Concrete X I C) (c : C) (h : ℕ) : X⊕I → Concrete X I C
  | .inl x => coverStep t typeOf adj nbr s x c h
  | .inr i => outsideStep t typeOf nbr s i c h

def abstractMove (t : ℕ) (adj : X → X → Bool) (nbr : X → T → Bool)
    (q : Aggregate X T C) (c : C) (h : ℕ) : X⊕T → Aggregate X T C
  | .inl x => aggregateCoverStep t adj nbr q x c h
  | .inr τ => aggregateOutsideStep t nbr q τ c h

omit [DecidableEq I] [Fintype T] [Fintype X] [DecidableEq X] in
theorem legal_projection (t : ℕ) (typeOf : I → T) (s : Concrete X I C) (m : X⊕I)
    (hm : concreteLegal s m) : abstractLegal typeOf (project t typeOf s) (label typeOf m) := by
  cases m with
  | inl x => exact hm
  | inr i =>
    apply (capacity_iff typeOf (typeOf i) s.2).mpr
    exact ⟨i,rfl,hm⟩

omit [DecidableEq I] [Fintype T] [Fintype X] [DecidableEq X] in
theorem legal_lift (t : ℕ) (typeOf : I → T) (s : Concrete X I C) (m : X⊕T)
    (hm : abstractLegal typeOf (project t typeOf s) m) :
    ∃ m' : X⊕I, concreteLegal s m' ∧ label typeOf m'=m := by
  cases m with
  | inl x => exact ⟨Sum.inl x,hm,rfl⟩
  | inr τ =>
    obtain ⟨i,hi,hempty⟩ := (capacity_iff typeOf τ s.2).mp hm
    exact ⟨Sum.inr i,hempty,by simp [label,hi]⟩

omit [Fintype C] in
theorem move_exact (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (s : Concrete X I C) (c : C) (h : ℕ) (m : X⊕I) (hm : concreteLegal s m) :
    project t typeOf (concreteMove t typeOf adj nbr s c h m) =
      abstractMove t adj nbr (project t typeOf s) c h (label typeOf m) := by
  cases m with
  | inl x => exact coverStep_exact t typeOf adj nbr s x c h
  | inr i => exact outsideStep_exact t typeOf nbr s i c h hm

theorem abstractTransition_iff (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (s : Concrete X I C) (c : C) (h : ℕ) (q : Aggregate X T C) :
    (∃ m : X⊕T, abstractLegal typeOf (project t typeOf s) m ∧
      abstractMove t adj nbr (project t typeOf s) c h m = q) ↔
    (∃ m : X⊕I, concreteLegal s m ∧ project t typeOf (concreteMove t typeOf adj nbr s c h m)=q) := by
  constructor
  · rintro ⟨m,hm,hq⟩
    obtain ⟨m',hm',he⟩ := legal_lift t typeOf s m hm
    refine ⟨m',hm',?_⟩
    rw [move_exact t typeOf adj nbr s c h m' hm',he,hq]
  · rintro ⟨m,hm,hq⟩
    refine ⟨label typeOf m,legal_projection t typeOf s m hm,?_⟩
    rw [← move_exact t typeOf adj nbr s c h m hm,hq]

def concreteReach (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool) :
    List (C×ℕ) → Concrete X I C → Concrete X I C → Prop
  | [], s, s' => s=s'
  | (c,h)::L, s, s' => ∃ m, concreteLegal s m ∧
      concreteReach t typeOf adj nbr L (concreteMove t typeOf adj nbr s c h m) s'

def abstractReach (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool) :
    List (C×ℕ) → Aggregate X T C → Aggregate X T C → Prop
  | [], q, q' => q=q'
  | (c,h)::L, q, q' => ∃ m, abstractLegal typeOf q m ∧
      abstractReach t typeOf adj nbr L (abstractMove t adj nbr q c h m) q'

theorem reach_exact (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (L : List (C×ℕ)) (s : Concrete X I C) (q : Aggregate X T C) :
    abstractReach t typeOf adj nbr L (project t typeOf s) q ↔
      ∃ s', concreteReach t typeOf adj nbr L s s' ∧ project t typeOf s'=q := by
  induction L generalizing s with
  | nil =>
    simp [abstractReach,concreteReach]
  | cons item L ih =>
    obtain ⟨c,h⟩ := item
    constructor
    · rintro ⟨m,hm,hrest⟩
      obtain ⟨m',hm',he⟩ := legal_lift t typeOf s m hm
      have hstep := move_exact t typeOf adj nbr s c h m' hm'
      rw [he] at hstep
      rw [← hstep] at hrest
      obtain ⟨s',hs',hq⟩ := (ih _).mp hrest
      exact ⟨s',⟨m',hm',hs'⟩,hq⟩
    · rintro ⟨s',⟨m,hm,hrest⟩,hq⟩
      refine ⟨label typeOf m,legal_projection t typeOf s m hm,?_⟩
      rw [← move_exact t typeOf adj nbr s c h m hm]
      exact (ih _).mpr ⟨s',hrest,hq⟩

def ConcreteEmpty (s : Concrete X I C) : Prop :=
  (∀ x, s.1 x=none) ∧ (∀ i, s.2 i=none)

def AggregateEmpty (q : Aggregate X T C) : Prop :=
  (∀ x, q.1 x=none) ∧ (∀ τ c, (q.2 τ c).1=0)

omit [DecidableEq I] [Fintype T] [Fintype C] [Fintype X] [DecidableEq X] in
theorem empty_exact (t : ℕ) (typeOf : I → T) (s : Concrete X I C) :
    AggregateEmpty (project t typeOf s) ↔ ConcreteEmpty s := by
  constructor
  · rintro ⟨hX,hI⟩
    refine ⟨hX,?_⟩
    intro i
    cases hi : s.2 i with
    | none => rfl
    | some a =>
      obtain ⟨c,h⟩ := a
      have hh := hI (typeOf i) c
      change bucket typeOf (typeOf i) (fun j => cnt c (s.2 j))=0 at hh
      unfold bucket at hh
      have h0 := (Finset.sum_eq_zero_iff.mp hh) i (mem_univ i)
      simp [hi,cnt] at h0
  · rintro ⟨hX,hI⟩
    refine ⟨hX,?_⟩
    intro τ c
    change bucket typeOf τ (fun i => cnt c (s.2 i))=0
    unfold bucket
    apply sum_eq_zero
    intro i _
    simp [hI,cnt]

theorem fitting_exact (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (L : List (C×ℕ)) (s : Concrete X I C) :
    (∃ q, abstractReach t typeOf adj nbr L (project t typeOf s) q) ↔
      ∃ s', concreteReach t typeOf adj nbr L s s' := by
  constructor
  · rintro ⟨q,hq⟩
    obtain ⟨s',hs',_⟩ := (reach_exact t typeOf adj nbr L s q).mp hq
    exact ⟨s',hs'⟩
  · rintro ⟨s',hs'⟩
    exact ⟨project t typeOf s',(reach_exact t typeOf adj nbr L s _).mpr ⟨s',hs',rfl⟩⟩

theorem empty_reach_exact (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (L : List (C×ℕ)) (s : Concrete X I C) :
    (∃ q, abstractReach t typeOf adj nbr L (project t typeOf s) q ∧ AggregateEmpty q) ↔
      ∃ s', concreteReach t typeOf adj nbr L s s' ∧ ConcreteEmpty s' := by
  constructor
  · rintro ⟨q,hq,he⟩
    obtain ⟨s',hs',hproj⟩ := (reach_exact t typeOf adj nbr L s q).mp hq
    exact ⟨s',hs',(empty_exact t typeOf s').mp (hproj.symm ▸ he)⟩
  · rintro ⟨s',hs',he⟩
    exact ⟨project t typeOf s',(reach_exact t typeOf adj nbr L s _).mpr ⟨s',hs',rfl⟩,
      (empty_exact t typeOf s').mpr he⟩

def stackAt (s : Concrete X I C) : X⊕I → Stack C := Sum.elim s.1 s.2

/-- Literal finite simple graph data. -/
structure Graph (V : Type*) where
  adj : V → V → Bool
  symm : ∀ x y, adj x y = adj y x
  loopless : ∀ x, adj x x = false

def GraphMatches (G : Graph (X⊕I)) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool) : Prop :=
  (∀ x y, G.adj (.inl x) (.inl y) = adj x y) ∧
  (∀ x i, G.adj (.inl x) (.inr i) = nbr x (typeOf i)) ∧
  (∀ i j, G.adj (.inr i) (.inr j)=false)

def rawGraphMass (G : Graph (X⊕I))
    (s : X⊕I → Stack C) (u : X⊕I) (c : C) : ℕ :=
  ∑ v, if G.adj u v then mass c (s v) else 0

def rawGraphMove (G : Graph (X⊕I)) (t : ℕ)
    (s : X⊕I → Stack C) (u : X⊕I) (c : C) (h : ℕ) : X⊕I → Stack C :=
  fun v => if v=u then finishRaw t c (h+rawGraphMass G s u c)
    else if G.adj u v then clear c (s v) else s v

omit [Fintype T] [Fintype C] [DecidableEq X] [DecidableEq I] [DecidableEq T] in
theorem graphMassCover (G : Graph (X⊕I))
    (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (hG : GraphMatches G typeOf adj nbr) (s : Concrete X I C) (x : X) (c : C) :
    rawGraphMass G (stackAt s) (.inl x) c = coverMass s.1 (adj x) c +
      ∑ i, if nbr x (typeOf i) then mass c (s.2 i) else 0 := by
  unfold rawGraphMass coverMass
  rw [Fintype.sum_sum_type]
  simp [stackAt,hG.1,hG.2.1]

omit [Fintype T] [Fintype C] [DecidableEq X] [DecidableEq I] [DecidableEq T] in
theorem graphMassOutside (G : Graph (X⊕I))
    (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (hG : GraphMatches G typeOf adj nbr) (s : Concrete X I C) (i : I) (c : C) :
    rawGraphMass G (stackAt s) (.inr i) c = coverMass s.1 (fun x => nbr x (typeOf i)) c := by
  unfold rawGraphMass coverMass
  rw [Fintype.sum_sum_type]
  have hx : ∀ x, G.adj (.inr i) (.inl x) = nbr x (typeOf i) :=
    fun x => (G.symm _ _).trans (hG.2.1 x i)
  simp [stackAt,hx,hG.2.2]

omit [Fintype T] [Fintype C] [DecidableEq T] in
theorem graphMove_exact (G : Graph (X⊕I))
    (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (hG : GraphMatches G typeOf adj nbr) (s : Concrete X I C) (m : X⊕I) (c : C) (h : ℕ) :
    stackAt (concreteMove t typeOf adj nbr s c h m) = rawGraphMove G t (stackAt s) m c h := by
  funext v
  cases m with
  | inl x =>
    have hz : coverTotal t typeOf adj nbr s x c h =
        clip t (h+rawGraphMass G (stackAt s) (.inl x) c) := by
      rw [graphMassCover G typeOf adj nbr hG]
      simp [coverTotal,add_assoc]
    cases v with
    | inl y =>
      by_cases hy : y=x
      · subst y
        simp [stackAt,concreteMove,coverStep,rawGraphMove,hz,clippedFinish_exact]
      · simp [stackAt,concreteMove,coverStep,rawGraphMove,hy,coverRemove,hG.1]
    | inr j =>
      simp [stackAt,concreteMove,coverStep,rawGraphMove,hG.2.1]
  | inr i =>
    have hz : outsideTotal t nbr s.1 (typeOf i) c h =
        clip t (h+rawGraphMass G (stackAt s) (.inr i) c) := by
      rw [graphMassOutside G typeOf adj nbr hG]
      rfl
    cases v with
    | inl x =>
      have hx : G.adj (.inr i) (.inl x) = nbr x (typeOf i) :=
        (G.symm _ _).trans (hG.2.1 x i)
      simp [stackAt,concreteMove,outsideStep,rawGraphMove,coverRemove,hx]
    | inr j =>
      by_cases hj : j=i
      · subst j
        simp [stackAt,concreteMove,outsideStep,rawGraphMove,hz,clippedFinish_exact]
      · simp [stackAt,concreteMove,outsideStep,rawGraphMove,hj,hG.2.2]

section ArbitraryGraph
variable {V W : Type*} [Fintype V] [DecidableEq V]

def Graph.relabel (G : Graph V) (f : W → V) : Graph W where
  adj := fun x y => G.adj (f x) (f y)
  symm := fun _ _ => G.symm _ _
  loopless := fun _ => G.loopless _

def IsCover (G : Graph V) (K : Finset V) : Prop :=
  ∀ u v, u ∉ K → v ∉ K → G.adj u v=false

def coverType (G : Graph V) (K : Finset V) (i : {v // v∉K}) : Finset ↥K :=
  univ.filter (fun x => G.adj x.val i.val=true)

def coverAdj (G : Graph V) (K : Finset V) (x y : ↥K) : Bool := G.adj x.val y.val

def coverNbr (K : Finset V) (x : ↥K) (τ : Finset ↥K) : Bool := decide (x∈τ)

omit [Fintype V] in
theorem arbitraryCoverGraph (G : Graph V) (K : Finset V) (hK : IsCover G K) :
    GraphMatches (G.relabel (Equiv.sumCompl (fun v => v∈K)))
      (coverType G K) (coverAdj G K) (coverNbr K) := by
  refine ⟨?_,?_,?_⟩
  · intro x y
    rfl
  · intro x i
    simp [Graph.relabel,coverType,coverNbr]
  · intro i j
    exact hK i.val j.val i.property j.property

omit [Fintype V] [DecidableEq V] in
theorem typeCount (K : Finset V) : Fintype.card (Finset ↥K) = 2^K.card := by
  simp

end ArbitraryGraph

def GoodStack (t : ℕ) (s : Stack C) : Prop :=
  ∀ c h, s=some (c,h) → 0<h ∧ h<t

def BoundedAggregate (t n : ℕ) (q : Aggregate X T C) : Prop :=
  (∀ x, GoodStack t (q.1 x)) ∧
  (∀ τ c, (q.2 τ c).1≤n ∧ (q.2 τ c).2≤t)

abbrev Code (X T C : Type*) (t n : ℕ) :=
  (X → Option (C×Fin (t-1))) × (T → C → Fin (n+1) × Fin (t+1))

def decodeStack {t : ℕ} : Option (C×Fin (t-1)) → Stack C
  | none => none
  | some (c,h) => some (c,h.val+1)

def decodeCode {t n : ℕ} (q : Code X T C t n) : Aggregate X T C :=
  (fun x => decodeStack (q.1 x),fun τ c => ((q.2 τ c).1.val,(q.2 τ c).2.val))

omit [Fintype X] [Fintype T] [Fintype C] [DecidableEq X] [DecidableEq T] [DecidableEq C] in
theorem boundedCode_exists (t n : ℕ) (q : Aggregate X T C)
    (h : BoundedAggregate t n q) : ∃ Q : Code X T C t n, decodeCode Q=q := by
  classical
  have hX : ∀ x, ∃ u : Option (C×Fin (t-1)), decodeStack u=q.1 x := by
    intro x
    cases hx : q.1 x with
    | none => exact ⟨none,rfl⟩
    | some a =>
      obtain ⟨c,k⟩ := a
      have hk := h.1 x c k hx
      refine ⟨some (c,⟨k-1,by omega⟩),?_⟩
      simp [decodeStack,show k-1+1=k by omega]
  choose u hu using hX
  refine ⟨(u,fun τ c => (⟨(q.2 τ c).1,by have := (h.2 τ c).1; omega⟩,
    ⟨(q.2 τ c).2,by have := (h.2 τ c).2; omega⟩)),?_⟩
  apply Prod.ext
  · funext x
    exact hu x
  · rfl

omit [DecidableEq I] [Fintype T] [Fintype C] [Fintype X] [DecidableEq X] in
theorem projectBounded (t : ℕ) (typeOf : I → T) (s : Concrete X I C)
    (h : ∀ x, GoodStack t (s.1 x)) : BoundedAggregate t (Fintype.card I) (project t typeOf s) := by
  refine ⟨h,?_⟩
  intro τ c
  constructor
  · change bucket typeOf τ (fun i => cnt c (s.2 i)) ≤ Fintype.card I
    unfold bucket
    rw [← card_univ (α:=I)]
    calc
      _ ≤ ∑ _ : I, (1:ℕ) := by
        apply sum_le_sum
        intro i _
        by_cases hi : typeOf i=τ
        · rcases hs : s.2 i with _|⟨d,k⟩
          · simp [hi,hs,cnt]
          · by_cases hc : c=d <;> simp [hi,hs,cnt,hc]
        · simp [hi]
      _ = _ := by simp
  · exact Nat.min_le_left _ _

theorem codeCard (t n : ℕ) :
    Fintype.card (Code X T C t n) =
      (1+Fintype.card C*(t-1))^(Fintype.card X) *
        ((n+1)*(t+1))^(Fintype.card C*Fintype.card T) := by
  simp [pow_mul,add_comm]

omit [Fintype C] [DecidableEq C] in
theorem goodNone (t : ℕ) : GoodStack t (none : Stack C) := by
  intro c h hh
  contradiction

omit [Fintype C] [DecidableEq C] in
theorem goodFinish (t : ℕ) (c : C) (h : ℕ) (ht : 0<t) (hh : 0<h) :
    GoodStack t (finish t c (clip t h)) := by
  intro d k he
  unfold finish at he
  by_cases hclear : clip t h=t
  · simp [hclear] at he
  · simp [hclear] at he
    obtain ⟨_,hk⟩ := he
    unfold clip at hclear hk
    omega

omit [Fintype C] in
theorem goodClear (t : ℕ) (s : Stack C) (c : C) (h : GoodStack t s) :
    GoodStack t (clear c s) := by
  rcases s with _|⟨d,k⟩
  · exact goodNone t
  · by_cases hc : c=d
    · simp only [clear,hc,↓reduceIte]
      exact goodNone t
    · simpa [clear,hc] using h

def ConcreteGood (t : ℕ) (s : Concrete X I C) : Prop :=
  (∀ x, GoodStack t (s.1 x)) ∧ (∀ i, GoodStack t (s.2 i))

omit [Fintype T] [Fintype C] [DecidableEq T] in
theorem concreteMove_good (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (s : Concrete X I C) (m : X⊕I) (c : C) (h : ℕ) (ht : 0<t) (hh : 0<h)
    (hs : ConcreteGood t s) : ConcreteGood t (concreteMove t typeOf adj nbr s c h m) := by
  cases m with
  | inl x =>
    refine ⟨?_,?_⟩
    · intro y
      change GoodStack t (Function.update (coverRemove s.1 (adj x) c) x
        (finish t c (coverTotal t typeOf adj nbr s x c h)) y)
      by_cases hy : y=x
      · subst y
        rw [Function.update_self]
        unfold coverTotal
        apply goodFinish _ _ _ ht
        omega
      · rw [Function.update_of_ne hy]
        unfold coverRemove
        split
        · exact goodClear t _ c (hs.1 y)
        · exact hs.1 y
    · intro i
      change GoodStack t (if nbr x (typeOf i) then clear c (s.2 i) else s.2 i)
      split
      · exact goodClear t _ c (hs.2 i)
      · exact hs.2 i
  | inr i =>
    refine ⟨?_,?_⟩
    · intro x
      change GoodStack t (if nbr x (typeOf i) then clear c (s.1 x) else s.1 x)
      split
      · exact goodClear t _ c (hs.1 x)
      · exact hs.1 x
    · intro j
      change GoodStack t (Function.update s.2 i (finish t c (outsideTotal t nbr s.1 (typeOf i) c h)) j)
      by_cases hj : j=i
      · subst j
        rw [Function.update_self]
        unfold outsideTotal
        apply goodFinish _ _ _ ht
        omega
      · rw [Function.update_of_ne hj]
        exact hs.2 j

omit [Fintype T] [Fintype C] [DecidableEq T] in
theorem reachGood (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (L : List (C×ℕ)) (s s' : Concrete X I C) (ht : 0<t)
    (hL : ∀ item ∈ L, 0 < item.2) (hs : ConcreteGood t s)
    (hr : concreteReach t typeOf adj nbr L s s') : ConcreteGood t s' := by
  induction L generalizing s with
  | nil =>
    have he : s=s' := hr
    rwa [← he]
  | cons item L ih =>
    obtain ⟨c,h⟩ := item
    obtain ⟨m,_,hr'⟩ := hr
    exact ih _ (fun z hz => hL z (List.mem_cons_of_mem _ hz))
      (concreteMove_good t typeOf adj nbr s m c h ht (hL _ List.mem_cons_self) hs) hr'

theorem reachableFiniteCode (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (L : List (C×ℕ)) (s : Concrete X I C) (q : Aggregate X T C)
    (ht : 0<t) (hL : ∀ item ∈ L, 0 < item.2) (hs : ConcreteGood t s)
    (hr : abstractReach t typeOf adj nbr L (project t typeOf s) q) :
    ∃ Q : Code X T C t (Fintype.card I), decodeCode Q=q := by
  obtain ⟨s',hr',hproj⟩ := (reach_exact t typeOf adj nbr L s q).mp hr
  rw [← hproj]
  exact boundedCode_exists _ _ _ (projectBounded t typeOf s' (reachGood t typeOf adj nbr L s s' ht hL hs hr').1)

omit [Fintype T] [Fintype C] [DecidableEq T] [DecidableEq I] [DecidableEq X] in
theorem coverInputClip (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (s : Concrete X I C) (x : X) (c : C) (h : ℕ) :
    coverTotal t typeOf adj nbr s x c (clip t h) = coverTotal t typeOf adj nbr s x c h := by
  simp only [coverTotal,Nat.add_assoc]
  exact clip_add_left _ _ _

omit [Fintype T] [Fintype C] [DecidableEq T] [DecidableEq X] in
theorem outsideInputClip (t : ℕ) (nbr : X → T → Bool) (s : X → Stack C) (τ : T) (c : C) (h : ℕ) :
    outsideTotal t nbr s τ c (clip t h) = outsideTotal t nbr s τ c h := by
  exact clip_add_left _ _ _

omit [Fintype T] [Fintype C] [DecidableEq T] in
theorem concreteInputClip (t : ℕ) (typeOf : I → T) (adj : X → X → Bool) (nbr : X → T → Bool)
    (s : Concrete X I C) (m : X⊕I) (c : C) (h : ℕ) :
    concreteMove t typeOf adj nbr s c (clip t h) m = concreteMove t typeOf adj nbr s c h m := by
  cases m
  · simp [concreteMove,coverStep,coverInputClip]
  · simp [concreteMove,outsideStep,outsideInputClip]

end HexaQuotient

#print axioms HexaQuotient.clip_add
#print axioms HexaQuotient.clip_add_left
#print axioms HexaQuotient.clip_add_right
#print axioms HexaQuotient.capAdd_assoc
#print axioms HexaQuotient.capAdd_comm
#print axioms HexaQuotient.clip_sum
#print axioms HexaQuotient.bucket_fiber_sum
#print axioms HexaQuotient.clipped_bucket_sum
#print axioms HexaQuotient.mass_clear
#print axioms HexaQuotient.cnt_clear
#print axioms HexaQuotient.count_colors
#print axioms HexaQuotient.bucket_count_colors
#print axioms HexaQuotient.bucket_occupied_empty
#print axioms HexaQuotient.capacity_iff
#print axioms HexaQuotient.bucket_update
#print axioms HexaQuotient.coverTotal_exact
#print axioms HexaQuotient.bucket_clear
#print axioms HexaQuotient.coverStep_exact
#print axioms HexaQuotient.outsideStep_exact
#print axioms HexaQuotient.clippedFinish_exact
#print axioms HexaQuotient.legal_projection
#print axioms HexaQuotient.legal_lift
#print axioms HexaQuotient.move_exact
#print axioms HexaQuotient.abstractTransition_iff
#print axioms HexaQuotient.reach_exact
#print axioms HexaQuotient.empty_exact
#print axioms HexaQuotient.fitting_exact
#print axioms HexaQuotient.empty_reach_exact
#print axioms HexaQuotient.graphMassCover
#print axioms HexaQuotient.graphMassOutside
#print axioms HexaQuotient.graphMove_exact
#print axioms HexaQuotient.arbitraryCoverGraph
#print axioms HexaQuotient.typeCount
#print axioms HexaQuotient.boundedCode_exists
#print axioms HexaQuotient.projectBounded
#print axioms HexaQuotient.codeCard
#print axioms HexaQuotient.goodNone
#print axioms HexaQuotient.goodFinish
#print axioms HexaQuotient.goodClear
#print axioms HexaQuotient.concreteMove_good
#print axioms HexaQuotient.reachGood
#print axioms HexaQuotient.reachableFiniteCode
#print axioms HexaQuotient.coverInputClip
#print axioms HexaQuotient.outsideInputClip
#print axioms HexaQuotient.concreteInputClip
