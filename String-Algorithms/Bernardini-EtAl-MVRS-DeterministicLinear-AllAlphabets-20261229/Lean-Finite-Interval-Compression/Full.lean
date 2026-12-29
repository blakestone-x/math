import Mathlib.Data.List.Basic
import Mathlib.Data.List.Pairwise
import Mathlib.Tactic
namespace MVRS

/- Half-open integer intervals [l,r), equivalent to source inclusive
   [l,r-1]. This representation avoids subtraction at boundary zero. -/
abbrev Interval := ℕ×ℕ

def inside (I : Interval) (x : ℕ) : Prop := I.1≤x ∧ x<I.2
instance (I : Interval) (x : ℕ) : Decidable (inside I x) :=
  inferInstanceAs (Decidable (I.1≤x ∧ x<I.2))

def gap (l r : ℕ) : List Interval := if l<r then [(l,r)] else []

def gaps (l r : ℕ) : List Interval→List Interval
  | [] => gap l r
  | I::cs => gap l I.1 ++ gaps I.2 r cs

def validChildren (l r : ℕ) : List Interval→Prop
  | [] => l≤r
  | I::cs => l≤I.1 ∧ I.1<I.2 ∧ validChildren I.2 r cs

theorem gap_length (l r : ℕ) : (gap l r).length≤1 := by
  unfold gap; split <;> simp

theorem gap_mem (l r : ℕ) (I : Interval) :
    I∈gap l r ↔ l<r ∧ I=(l,r) := by
  unfold gap
  split <;> simp_all

theorem gaps_length (l r : ℕ) (cs : List Interval) :
    (gaps l r cs).length≤cs.length+1 := by
  induction cs generalizing l with
  | nil => exact gap_length l r
  | cons I cs ih =>
    simp only [gaps,List.length_append,List.length_cons]
    have h1 := gap_length l I.1
    have h2 := ih I.2
    omega

theorem valid_right (l r : ℕ) (cs : List Interval) (h : validChildren l r cs) :
    l≤r := by
  induction cs generalizing l with
  | nil => exact h
  | cons I cs ih =>
    exact le_trans h.1 (le_trans h.2.1.le (ih I.2 h.2.2))

theorem child_bounds (l r : ℕ) (cs : List Interval) (h : validChildren l r cs)
    (I : Interval) (hi : I∈cs) : l≤I.1 ∧ I.1<I.2 ∧ I.2≤r := by
  induction cs generalizing l with
  | nil => simp at hi
  | cons J cs ih =>
    obtain ⟨hl,hJ,ht⟩ := h
    rcases List.mem_cons.mp hi with he|hi
    · subst I
      exact ⟨hl,hJ,valid_right J.2 r cs ht⟩
    · obtain ⟨hl',hI,hr⟩ := ih J.2 ht hi
      exact ⟨hl.trans (hJ.le.trans hl'),hI,hr⟩

theorem gap_bounds (l r : ℕ) (cs : List Interval) (h : validChildren l r cs)
    (I : Interval) (hi : I∈gaps l r cs) : l≤I.1 ∧ I.1<I.2 ∧ I.2≤r := by
  induction cs generalizing l with
  | nil =>
    obtain ⟨hh,rfl⟩ := (gap_mem l r I).1 hi
    exact ⟨le_rfl,hh,le_rfl⟩
  | cons J cs ih =>
    obtain ⟨hl,hJ,ht⟩ := h
    rcases List.mem_append.mp hi with hi|hi
    · obtain ⟨hh,rfl⟩ := (gap_mem l J.1 I).1 hi
      exact ⟨le_rfl,hh,hJ.le.trans (valid_right J.2 r cs ht)⟩
    · obtain ⟨hlo,hne,hhi⟩ := ih J.2 ht hi
      exact ⟨hl.trans (hJ.le.trans hlo),hne,hhi⟩

theorem gaps_exact (l r : ℕ) (cs : List Interval) (h : validChildren l r cs) (x : ℕ) :
    (∃I∈gaps l r cs,inside I x) ↔
      l≤x ∧ x<r ∧ ∀I∈cs,¬inside I x := by
  induction cs generalizing l with
  | nil =>
    constructor
    · rintro ⟨I,hi,hx⟩
      obtain ⟨_,rfl⟩ := (gap_mem l r I).1 hi
      exact ⟨hx.1,hx.2,by simp⟩
    · rintro ⟨hx,hxr,_⟩
      exact ⟨(l,r),(gap_mem l r _).2 ⟨by omega,rfl⟩,hx,hxr⟩
  | cons J cs ih =>
    obtain ⟨hl,hJ,ht⟩ := h
    have hr := valid_right J.2 r cs ht
    constructor
    · rintro ⟨I,hi,hx⟩
      rcases List.mem_append.mp hi with hi|hi
      · obtain ⟨_,rfl⟩ := (gap_mem l J.1 I).1 hi
        obtain ⟨hx1,hx2⟩ := hx
        refine ⟨hx1,by omega,?_⟩
        intro K hk
        rcases List.mem_cons.mp hk with rfl|hk
        · exact fun h => by rcases h with ⟨h1,h2⟩; omega
        · have hb := (child_bounds J.2 r cs ht K hk).1
          exact fun h => by rcases h with ⟨h1,h2⟩; omega
      · obtain ⟨hxlo,hxhi,hout⟩ := (ih J.2 ht).1 ⟨I,hi,hx⟩
        refine ⟨by omega,hxhi,?_⟩
        intro K hk
        rcases List.mem_cons.mp hk with rfl|hk
        · exact fun h => by rcases h with ⟨h1,h2⟩; omega
        · exact hout K hk
    · rintro ⟨hx,hxr,hout⟩
      by_cases he : x<J.1
      · exact ⟨(l,J.1),List.mem_append_left _ ((gap_mem l J.1 _).2 ⟨by omega,rfl⟩),hx,he⟩
      · have hnot := hout J (List.mem_cons_self)
        have hxlo : J.2≤x := by
          by_contra! hlt
          exact hnot ⟨by omega,hlt⟩
        obtain ⟨I,hi,hI⟩ := (ih J.2 ht).2
          ⟨hxlo,hxr,fun K hk => hout K (List.mem_cons_of_mem _ hk)⟩
        exact ⟨I,List.mem_append_right _ hi,hI⟩

/- Actual nonempty complement intervals occur in ascending order and
   have no overlap, including touching or equal parent/child bounds. -/
theorem gaps_ordered (l r : ℕ) (cs : List Interval) (h : validChildren l r cs) :
    (gaps l r cs).Pairwise (fun I J => I.2≤J.1) := by
  induction cs generalizing l with
  | nil => unfold gaps gap; split <;> simp
  | cons I cs ih =>
    obtain ⟨hl,hI,ht⟩ := h
    rw [gaps,List.pairwise_append]
    refine ⟨?_,ih I.2 ht,?_⟩
    · unfold gap; split <;> simp
    · intro J hJ K hK
      obtain ⟨_,rfl⟩ := (gap_mem l I.1 J).1 hJ
      have hk := (gap_bounds I.2 r cs ht K hK).1
      exact hI.le.trans hk


def activeIntervals (xs : List Interval) (x : ℕ) : List Interval :=
  xs.filter (fun I => decide (inside I x))

theorem active_mem (xs : List Interval) (x : ℕ) (I : Interval) :
    I∈activeIntervals xs x ↔ I∈xs ∧ inside I x := by
  simp [activeIntervals]

theorem ordered_active_length (xs : List Interval)
    (h : xs.Pairwise (fun I J => I.2≤J.1)) (x : ℕ) :
    (activeIntervals xs x).length≤1 := by
  induction xs with
  | nil => simp [activeIntervals]
  | cons I xs ih =>
    obtain ⟨hhead,htail⟩ := List.pairwise_cons.mp h
    by_cases hx : inside I x
    · have he : activeIntervals xs x=[] := by
        cases hh : activeIntervals xs x with
        | nil => rfl
        | cons J ys =>
          have hmem : J∈activeIntervals xs x := by rw [hh]; exact List.mem_cons_self
          obtain ⟨hJ,hJx⟩ := (active_mem xs x J).1 hmem
          have horder := hhead J hJ
          rcases hx with ⟨hx1,hx2⟩
          rcases hJx with ⟨hy1,hy2⟩
          omega
      simp [activeIntervals,hx,show xs.filter (fun I => decide (inside I x))=[] from he]
    · have htail' := ih htail
      simpa [activeIntervals,hx] using htail'

def labelsAt {α : Type*} (rs : List (Interval×α)) (x : ℕ) : List α :=
    (rs.filter (fun z => decide (inside z.1 x))).map Prod.snd

theorem labels_append {α : Type*} (rs ss : List (Interval×α)) (x : ℕ) :
    labelsAt (rs++ss) x = labelsAt rs x++labelsAt ss x := by simp [labelsAt]

theorem labels_map {α : Type*} (xs : List Interval) (x : ℕ) (a : α) :
    labelsAt (xs.map (fun I => (I,a))) x=(activeIntervals xs x).map (fun _ => a) := by
  induction xs with
  | nil => rfl
  | cons I xs ih =>
    by_cases hI : inside I x
    · simp [labelsAt,activeIntervals,hI] at ih ⊢
      exact ih
    · simp [labelsAt,activeIntervals,hI] at ih ⊢
      exact ih

theorem local_labels {α : Type*} (l r : ℕ) (cs : List Interval)
    (h : validChildren l r cs) (x : ℕ) (a : α) :
    labelsAt ((gaps l r cs).map (fun I => (I,a))) x =
      if l≤x ∧ x<r ∧ ∀I∈cs,¬inside I x then [a] else [] := by
  classical
  have hlen := ordered_active_length (gaps l r cs) (gaps_ordered l r cs h) x
  rw [labels_map]
  by_cases hx : l≤x ∧ x<r ∧ ∀I∈cs,¬inside I x
  · rw [if_pos hx]
    obtain ⟨I,hI,hIx⟩ := (gaps_exact l r cs h x).2 hx
    have hm := (active_mem (gaps l r cs) x I).2 ⟨hI,hIx⟩
    cases hlist : activeIntervals (gaps l r cs) x with
    | nil => simp [hlist] at hm
    | cons J js =>
      rw [hlist] at hlen
      have hj0 : js.length=0 := by simp only [List.length_cons] at hlen; omega
      have hj : js=[] := List.length_eq_zero_iff.mp hj0
      simp [hj]
  · rw [if_neg hx]
    have hn : activeIntervals (gaps l r cs) x=[] := by
      cases hlist : activeIntervals (gaps l r cs) x with
      | nil => rfl
      | cons J js =>
        have hm : J∈activeIntervals (gaps l r cs) x := by rw [hlist]; exact List.mem_cons_self
        obtain ⟨hJ,hJx⟩ := (active_mem (gaps l r cs) x J).1 hm
        exact False.elim (hx ((gaps_exact l r cs h x).1 ⟨J,hJ,hJx⟩))
    rw [hn]
    rfl

/- The augmented marked hierarchy for ONE letter: the dummy root is
   an ordinary outer record, and even an equal-interval immediate
   genuine root is allowed. Children are sorted disjoint subintervals. -/
universe u

mutual
  inductive MarkTree (α : Type u) where
    | node (I : Interval) (target : α) (children : MarkForest α) : MarkTree α
  inductive MarkForest (α : Type u) where
    | nil : MarkForest α
    | cons (child : MarkTree α) (rest : MarkForest α) : MarkForest α
end

def rootInterval {α : Type*} : MarkTree α→Interval
  | .node I _ _ => I

def forestIntervals {α : Type*} : MarkForest α→List Interval
  | .nil => []
  | .cons t F => rootInterval t::forestIntervals F

mutual
  def wellTree {α : Type*} : MarkTree α→Prop
    | .node I _ F => I.1<I.2 ∧ wellForest I.1 I.2 F
  def wellForest {α : Type*} (l r : ℕ) : MarkForest α→Prop
    | .nil => l≤r
    | .cons t F => l≤(rootInterval t).1 ∧ wellTree t ∧
        wellForest (rootInterval t).2 r F
end

theorem wellTree_nonempty {α : Type*} (t : MarkTree α) (h : wellTree t) :
    (rootInterval t).1<(rootInterval t).2 := by cases t; exact h.1

theorem forestValid {α : Type*} (l r : ℕ) (F : MarkForest α) (h : wellForest l r F) :
    validChildren l r (forestIntervals F) := by
  cases F with
  | nil => exact h
  | cons t F =>
    exact ⟨h.1,wellTree_nonempty t h.2.1,forestValid _ _ F h.2.2⟩

mutual
  def regionList {α : Type*} : MarkTree α→List (Interval×α)
    | .node I a F =>
      (gaps I.1 I.2 (forestIntervals F)).map (fun J => (J,a)) ++ forestRegions F
  def forestRegions {α : Type*} : MarkForest α→List (Interval×α)
    | .nil => []
    | .cons t F => regionList t++forestRegions F
end

mutual
  def nodeCount {α : Type*} : MarkTree α→ℕ
    | .node _ _ F => 1+forestCount F
  def forestCount {α : Type*} : MarkForest α→ℕ
    | .nil => 0
    | .cons t F => nodeCount t+forestCount F
end

mutual
  theorem regionCount {α : Type*} (t : MarkTree α) :
      (regionList t).length+1≤2*nodeCount t := by
    cases t with
    | node I a F =>
      have hg := gaps_length I.1 I.2 (forestIntervals F)
      have hf := forestRegionCount F
      simp only [regionList,List.length_append,List.length_map,nodeCount]
      omega
  theorem forestRegionCount {α : Type*} (F : MarkForest α) :
      (forestRegions F).length+(forestIntervals F).length≤2*forestCount F := by
    cases F with
    | nil => simp [forestRegions,forestIntervals,forestCount]
    | cons t F =>
      have ht := regionCount t
      have hf := forestRegionCount F
      simp only [forestRegions,List.length_append,forestIntervals,List.length_cons,forestCount]
      omega
end

mutual
  def lookupTree {α : Type*} (t : MarkTree α) (x : ℕ) : Option α :=
    match t with
    | .node I a F =>
      if inside I x then
        match lookupForest F x with
        | none => some a
        | some b => some b
      else none
  def lookupForest {α : Type*} (F : MarkForest α) (x : ℕ) : Option α :=
    match F with
    | .nil => none
    | .cons t F =>
      match lookupTree t x with
      | none => lookupForest F x
      | some a => some a
end

theorem lookupTree_none {α : Type*} (t : MarkTree α) (x : ℕ) :
    lookupTree t x=none ↔ ¬inside (rootInterval t) x := by
  cases t with
  | node I a F =>
    by_cases h : inside I x
    · simp [lookupTree,rootInterval,h]
      cases lookupForest F x <;> simp
    · simp [lookupTree,rootInterval,h]

theorem lookupForest_none {α : Type*} (F : MarkForest α) (x : ℕ) :
    lookupForest F x=none ↔ ∀I∈forestIntervals F,¬inside I x := by
  cases F with
  | nil => simp [lookupForest,forestIntervals]
  | cons t F =>
    cases ht : lookupTree t x with
    | none =>
      have hnot := (lookupTree_none t x).1 ht
      simp [lookupForest,forestIntervals,ht,hnot,lookupForest_none F x]
    | some a =>
      have hin : inside (rootInterval t) x := by
        by_contra! h
        rw [(lookupTree_none t x).2 h] at ht
        contradiction
      simp [lookupForest,forestIntervals,ht,hin]

mutual
  theorem tree_labels {α : Type*} (t : MarkTree α) (h : wellTree t) (x : ℕ) :
      labelsAt (regionList t) x=(lookupTree t x).toList := by
    classical
    cases t with
    | node I a F =>
      have hw := forestValid I.1 I.2 F h.2
      have hf := forest_labels I.1 I.2 F h.2 x
      rw [regionList,labels_append,hf,local_labels I.1 I.2 (forestIntervals F) hw x a]
      by_cases hx : inside I x
      · cases he : lookupForest F x with
        | none =>
          have hnone := (lookupForest_none F x).1 he
          rw [if_pos ⟨hx.1,hx.2,hnone⟩]
          simp [lookupTree,hx,he]
        | some b =>
          have hsome : ¬∀J∈forestIntervals F,¬inside J x := by
            intro hh
            have hn := (lookupForest_none F x).2 hh
            rw [hn] at he
            contradiction
          rw [if_neg (fun hh => hsome hh.2.2)]
          simp [lookupTree,hx,he]
      · have hnone : ∀J∈forestIntervals F,¬inside J x := by
          intro J hJ hJx
          have hb := child_bounds I.1 I.2 (forestIntervals F) hw J hJ
          apply hx
          exact ⟨hb.1.trans hJx.1,hJx.2.trans_le hb.2.2⟩
        have he := (lookupForest_none F x).2 hnone
        rw [if_neg (fun hh => hx ⟨hh.1,hh.2.1⟩)]
        simp [lookupTree,hx,he]
  theorem forest_labels {α : Type*} (l r : ℕ) (F : MarkForest α)
      (h : wellForest l r F) (x : ℕ) :
      labelsAt (forestRegions F) x=(lookupForest F x).toList := by
    cases F with
    | nil => rfl
    | cons t F =>
      have ht := tree_labels t h.2.1 x
      have hf := forest_labels (rootInterval t).2 r F h.2.2 x
      rw [forestRegions,labels_append,ht,hf]
      cases he : lookupTree t x with
      | none => simp [lookupForest,he]
      | some a =>
        have hx : inside (rootInterval t) x := by
          by_contra! hnot
          rw [(lookupTree_none t x).2 hnot] at he
          contradiction
        have hv := forestValid (rootInterval t).2 r F h.2.2
        have hn : ∀J∈forestIntervals F,¬inside J x := by
          intro J hJ hj
          have hb := child_bounds (rootInterval t).2 r (forestIntervals F) hv J hJ
          exact not_lt_of_ge (hb.1.trans hj.1) hx.2
        have hnone := (lookupForest_none F x).2 hn
        simp [lookupForest,he,hnone]
end

/- Exactly one emitted interval covers each index in the outer range,
   and its label is precisely the deepest marked record target. -/
theorem exact_inverse_regions {α : Type*} (t : MarkTree α) (h : wellTree t)
    (x : ℕ) (a : α) :
    (∃I : Interval,(I,a)∈regionList t ∧ inside I x) ↔ lookupTree t x=some a := by
  have hlist := tree_labels t h x
  constructor
  · rintro ⟨I,hm,hx⟩
    have he : a∈labelsAt (regionList t) x := by
      apply List.mem_map.mpr
      exact ⟨(I,a),List.mem_filter.mpr ⟨hm,by simpa using hx⟩,rfl⟩
    rw [hlist] at he
    cases hh : lookupTree t x <;> simp_all
  · intro he
    have hm : a∈labelsAt (regionList t) x := by rw [hlist,he]; simp
    obtain ⟨⟨I,b⟩,hIb,hba⟩ := List.mem_map.mp hm
    obtain ⟨hI,hx⟩ := List.mem_filter.mp hIb
    change b=a at hba
    subst b
    exact ⟨I,hI,by simpa using hx⟩

theorem outer_unique_region {α : Type*} (t : MarkTree α) (h : wellTree t) (x : ℕ)
    (hx : inside (rootInterval t) x) : (labelsAt (regionList t) x).length=1 := by
  rw [tree_labels t h x]
  cases he : lookupTree t x
  · exact False.elim ((lookupTree_none t x).1 he hx)
  · rfl


/- A safe label contains (letter,target), and forbidden sentinel none
   is discarded only AFTER overrides have carved the full regions. -/
abbrev SafeRecord (α β : Type*) := Interval×α×β

def safeRegions {α β : Type*} (a : α) (t : MarkTree (Option β)) : List (SafeRecord α β) :=
    (regionList t).filterMap (fun z => z.2.map (fun v => (z.1,a,v)))

theorem safe_region_mem {α β : Type*} (a : α) (t : MarkTree (Option β))
    (I : Interval) (b : α) (v : β) :
    (I,b,v)∈safeRegions a t ↔ b=a ∧ (I,some v)∈regionList t := by
  constructor
  · intro h
    obtain ⟨⟨J,q⟩,hJ,hq⟩ := List.mem_filterMap.mp h
    cases q with
    | none => simp at hq
    | some w =>
      simp only [Option.map_some,Option.some.injEq,Prod.mk.injEq] at hq
      obtain ⟨rfl,rfl,rfl⟩ := hq
      exact ⟨rfl,hJ⟩
  · rintro ⟨rfl,h⟩
    exact List.mem_filterMap.mpr ⟨(I,some v),h,rfl⟩

theorem safeRegions_count {α β : Type*} (a : α) (t : MarkTree (Option β)) :
    (safeRegions a t).length+1≤2*nodeCount t := by
  have h := regionCount t
  have he : (safeRegions a t).length≤(regionList t).length := List.length_filterMap_le _ _
  omega

theorem compressed_predecessor {α β : Type*} (a : α) (t : MarkTree (Option β))
    (h : wellTree t) (x : ℕ) (v : β) :
    (∃I,(I,a,v)∈safeRegions a t ∧ inside I x) ↔ lookupTree t x=some (some v) := by
  rw [←exact_inverse_regions t h x (some v)]
  constructor
  · rintro ⟨I,hI,hx⟩
    exact ⟨I,((safe_region_mem a t I a v).1 hI).2,hx⟩
  · rintro ⟨I,hI,hx⟩
    exact ⟨I,(safe_region_mem a t I a v).2 ⟨rfl,hI⟩,hx⟩

def allSafeRegions {α β : Type*} (ts : List (α×MarkTree (Option β))) : List (SafeRecord α β) :=
    ts.flatMap (fun z => safeRegions z.1 z.2)

theorem allSafe_count {α β : Type*} (ts : List (α×MarkTree (Option β))) :
    (allSafeRegions ts).length+ts.length≤2*(ts.map (fun z => nodeCount z.2)).sum := by
  induction ts with
  | nil => simp [allSafeRegions]
  | cons z zs ih =>
    have h := safeRegions_count z.1 z.2
    simp only [allSafeRegions,List.flatMap_cons,List.length_append,List.length_cons,List.map_cons,List.sum_cons] at ih ⊢
    omega

theorem all_predecessors_exact {α β : Type*} (ts : List (α×MarkTree (Option β)))
    (h : ∀z∈ts,wellTree z.2) (a : α) (x : ℕ) (v : β) :
    (∃I,(I,a,v)∈allSafeRegions ts ∧ inside I x) ↔
      ∃t : MarkTree (Option β),(a,t)∈ts ∧ lookupTree t x=some (some v) := by
  constructor
  · rintro ⟨I,hI,hx⟩
    obtain ⟨⟨b,t⟩,ht,hrec⟩ := List.mem_flatMap.mp hI
    obtain ⟨hab,_⟩ := (safe_region_mem b t I a v).1 hrec
    subst a
    exact ⟨t,ht,(compressed_predecessor b t (h _ ht) x v).1 ⟨I,hrec,hx⟩⟩
  · rintro ⟨t,ht,hl⟩
    obtain ⟨I,hI,hx⟩ := (compressed_predecessor a t (h _ ht) x v).2 hl
    exact ⟨I,List.mem_flatMap.mpr ⟨(a,t),ht,hI⟩,hx⟩

/- Dense and interval-compressed arcs agree. Reversed edges agree too,
   hence finite path existence at every length is identical. -/
def denseArc {α : Type*} (ts : List (α×MarkTree (Option ℕ))) (x y : ℕ) : Prop :=
    ∃a t,(a,t)∈ts ∧ lookupTree t x=some (some y)

def compressedArc {α : Type*} (ts : List (α×MarkTree (Option ℕ))) (x y : ℕ) : Prop :=
    ∃I a,(I,a,y)∈allSafeRegions ts ∧ inside I x

theorem arc_equiv {α : Type*} (ts : List (α×MarkTree (Option ℕ)))
    (h : ∀z∈ts,wellTree z.2) (x y : ℕ) : compressedArc ts x y ↔ denseArc ts x y := by
  constructor
  · rintro ⟨I,a,hI,hx⟩
    obtain ⟨t,ht,hl⟩ := (all_predecessors_exact ts h a x y).1 ⟨I,hI,hx⟩
    exact ⟨a,t,ht,hl⟩
  · rintro ⟨a,t,ht,hl⟩
    obtain ⟨I,hI,hx⟩ := (all_predecessors_exact ts h a x y).2 ⟨t,ht,hl⟩
    exact ⟨I,a,hI,hx⟩

def pathN (E : ℕ→ℕ→Prop) : ℕ→ℕ→ℕ→Prop
  | 0,x,y => x=y
  | k+1,x,y => ∃z,E x z ∧ pathN E k z y

theorem path_congr (E F : ℕ→ℕ→Prop) (h : ∀x y,E x y↔F x y)
    (k x y : ℕ) : pathN E k x y↔pathN F k x y := by
  induction k generalizing x y with
  | zero => rfl
  | succ k ih =>
    simp only [pathN,h,ih]

theorem compressed_reverse_paths {α : Type*} (ts : List (α×MarkTree (Option ℕ)))
    (h : ∀z∈ts,wellTree z.2) (k x y : ℕ) :
    pathN (fun a b => compressedArc ts b a) k x y ↔
    pathN (fun a b => denseArc ts b a) k x y :=
  path_congr _ _ (fun a b => arc_equiv ts h b a) k x y

/- Finite unvisited-state deletion accounting. The successful successor
   queries enumerate exactly the still-live indices in each interval.
   Removing one such index once gives a telescoping count; the one
   unsuccessful query per interval is charged separately. -/
def deleteInterval (U : Finset ℕ) (I : Interval) : Finset ℕ :=
  U.filter (fun x => ¬inside I x)
def discoverCount (U : Finset ℕ) (I : Interval) : ℕ :=
  (U.filter (fun x => inside I x)).card

theorem delete_count (U : Finset ℕ) (I : Interval) :
    discoverCount U I+(deleteInterval U I).card=U.card :=
  Finset.card_filter_add_card_filter_not (fun x => inside I x)

def scanIntervals (U : Finset ℕ) : List Interval→Finset ℕ×ℕ
  | [] => (U,0)
  | I::is =>
    let W := scanIntervals (deleteInterval U I) is
    (W.1,discoverCount U I+W.2)

theorem scan_count (U : Finset ℕ) (is : List Interval) :
    (scanIntervals U is).2+(scanIntervals U is).1.card=U.card := by
  induction is generalizing U with
  | nil => simp [scanIntervals]
  | cons I is ih =>
    have h1 := delete_count U I
    have h2 := ih (deleteInterval U I)
    simp only [scanIntervals]
    omega

theorem scan_query_bound (U : Finset ℕ) (is : List Interval) :
    (scanIntervals U is).2+is.length≤U.card+is.length := by
  have h := scan_count U is
  omega

end MVRS

#print axioms MVRS.gap_length
#print axioms MVRS.gap_mem
#print axioms MVRS.gaps_length
#print axioms MVRS.valid_right
#print axioms MVRS.child_bounds
#print axioms MVRS.gap_bounds
#print axioms MVRS.gaps_exact
#print axioms MVRS.gaps_ordered
#print axioms MVRS.active_mem
#print axioms MVRS.ordered_active_length
#print axioms MVRS.labels_append
#print axioms MVRS.labels_map
#print axioms MVRS.local_labels
#print axioms MVRS.wellTree_nonempty
#print axioms MVRS.forestValid
#print axioms MVRS.regionCount
#print axioms MVRS.forestRegionCount
#print axioms MVRS.lookupTree_none
#print axioms MVRS.lookupForest_none
#print axioms MVRS.tree_labels
#print axioms MVRS.forest_labels
#print axioms MVRS.exact_inverse_regions
#print axioms MVRS.outer_unique_region
#print axioms MVRS.safe_region_mem
#print axioms MVRS.safeRegions_count
#print axioms MVRS.compressed_predecessor
#print axioms MVRS.allSafe_count
#print axioms MVRS.all_predecessors_exact
#print axioms MVRS.arc_equiv
#print axioms MVRS.path_congr
#print axioms MVRS.compressed_reverse_paths
#print axioms MVRS.delete_count
#print axioms MVRS.scan_count
#print axioms MVRS.scan_query_bound

