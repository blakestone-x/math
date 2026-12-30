import EnrightFAS
import Mathlib.Data.Fintype.Prod

namespace EnrightFAS
namespace Complete

variable {n m h : ℕ} (p q : Fin m→Fin n)
abbrev V := Vertex (h:=h) p q

def gap (S : Finset (Fin n)) (u w : V (h:=h) p q) : ℕ :=
  match u,w with
  | .inl .a,.inl .b => 1
  | _,.inr _ => 0
  | .inl .b,_ => 0
  | .inl (.c _),.inl .v => 0
  | .inl .v,.inl (.w j) => if j∈S then 0 else 2
  | _,_ => 2

theorem gap_le_two (S : Finset (Fin n)) (u w : V (h:=h) p q) : gap p q S u w≤2 := by
  rcases u with k|s <;> rcases w with l|s
  · cases k <;> cases l <;> simp [gap]
    split <;> decide
  · cases k <;> simp [gap]
  · cases l <;> simp [gap]
  · simp [gap]

theorem gap_feedback (S : Finset (Fin n)) (u w : V (h:=h) p q) :
    gap p q S u w=1 ↔ u=cv p q .a ∧ w=cv p q .b := by
  rcases u with k|s <;> rcases w with l|s
  · cases k <;> cases l <;> simp [gap,cv]
    split <;> decide
  · cases k <;> simp [gap,cv]
  · cases l <;> simp [gap,cv]
  · simp [gap,cv]

theorem layer_le_six (u : V (h:=h) p q) : layer p q u≤6 := by
  rcases u with k|s
  · cases k <;> simp [layer,layerCore]
  · simp [layer]

def key (S : Finset (Fin n)) (u w : V (h:=h) p q) : ℕ :=
  7*gap p q S u w+(6-layer p q u)

noncomputable def pairOrd := Fintype.equivFin ((V (h:=h) p q)×(V (h:=h) p q))

def width := Fintype.card ((V (h:=h) p q)×(V (h:=h) p q))+1

noncomputable def time (S : Finset (Fin n)) (u w : V (h:=h) p q) : ℕ :=
  key p q S u w*width (h:=h) p q+(pairOrd p q (u,w)).val

theorem key_lt_time_lt (S : Finset (Fin n)) (u v w z : V (h:=h) p q)
    (hk : key p q S u v<key p q S w z) : time p q S u v<time p q S w z := by
  have hix : (pairOrd p q (u,v)).val<width (h:=h) p q := by
    have hh := (pairOrd p q (u,v)).isLt
    unfold width
    omega
  have hk' := Nat.mul_le_mul_right (width (h:=h) p q) (Nat.succ_le_of_lt hk)
  unfold time
  rw [Nat.succ_mul] at hk'
  omega

theorem time_lt_key_le (S : Finset (Fin n)) (u v w z : V (h:=h) p q)
    (ht : time p q S u v<time p q S w z) : key p q S u v≤key p q S w z := by
  by_contra! h
  exact (not_lt_of_ge (key_lt_time_lt p q S w z u v h).le) ht

theorem time_distinct (S : Finset (Fin n)) : distinctTimes p q (time (h:=h) p q S) := by
  intro u v w z _ _ he
  have hk : key p q S u v=key p q S w z := by
    rcases lt_trichotomy (key p q S u v) (key p q S w z) with hl|hh|hg
    · exact (ne_of_lt (key_lt_time_lt p q S u v w z hl) he).elim
    · exact hh
    · exact (ne_of_gt (key_lt_time_lt p q S w z u v hg) he).elim
  have hi : (pairOrd p q (u,v)).val=(pairOrd p q (w,z)).val := by
    unfold time at he
    rw [hk] at he
    exact Nat.add_left_cancel he
  have hp := (pairOrd p q).injective (Fin.ext hi)
  exact ⟨congrArg Prod.fst hp,congrArg Prod.snd hp⟩

theorem time_lt_gap_le (S : Finset (Fin n)) (u v w z : V (h:=h) p q)
    (ht : time p q S u v<time p q S w z) : gap p q S u v≤gap p q S w z := by
  have hk := time_lt_key_le p q S u v w z ht
  unfold key at hk
  omega

theorem into_a_post (S : Finset (Fin n)) {u : V (h:=h) p q}
    (ha : arc p q u (cv p q .a)) : gap p q S u (cv p q .a)=2 := by
  rcases u with k|s
  · change arc p q (cv p q k) (cv p q .a) at ha
    rw [base_arc] at ha
    cases k <;> simp [baseOut,gap,cv] at ha ⊢
  · simp [arc,out] at ha

theorem from_b_pre (S : Finset (Fin n)) {w : V (h:=h) p q}
    (_ha : arc p q (cv p q .b) w) : gap p q S (cv p q .b) w=0 := by
  rcases w with k|s
  · cases k <;> rfl
  · rfl

theorem increasing_pair_gaps (S : Finset (Fin n)) {u v w : V (h:=h) p q}
    (ha : arc p q u v) (hb : arc p q v w) (ht : time p q S u v<time p q S v w) :
    gap p q S u v=0 ∧ gap p q S v w=2 := by
  have hg := time_lt_gap_le p q S u v v w ht
  have hg1 := gap_le_two p q S u v
  have hg2 := gap_le_two p q S v w
  have hn1 : gap p q S u v≠1 := by
    intro he
    obtain ⟨rfl,rfl⟩ := (gap_feedback p q S u v).1 he
    rw [he,from_b_pre p q S hb] at hg
    omega
  have hn2 : gap p q S v w≠1 := by
    intro he
    obtain ⟨rfl,rfl⟩ := (gap_feedback p q S v w).1 he
    rw [he,into_a_post p q S ha] at hg
    omega
  have hne : gap p q S u v≠gap p q S v w := by
    intro he
    have hnot : ¬(u=cv p q .a ∧ v=cv p q .b) := fun h=>hn1 ((gap_feedback p q S u v).2 h)
    have hl := layer_after_feedback p q ha hnot
    have hmax := layer_le_six p q v
    have hk : key p q S v w<key p q S u v := by unfold key; omega
    exact (not_lt_of_ge (key_lt_time_lt p q S v w u v hk).le) ht
  omega

-- A temporal walk either has one edge, or two edges in the two
-- different gaps.  The last edge of the two-edge case is post.
theorem walk_shape (S : Finset (Fin n)) {u w : V (h:=h) p q} {last : ℕ}
    (hr : Reach p q (time p q S) u w last) :
    (arc p q u w ∧ last=time p q S u w) ∨
      ∃ v,arc p q u v ∧ arc p q v w ∧ gap p q S u v=0 ∧ gap p q S v w=2 ∧ last=time p q S v w := by
  induction hr with
  | edge ha => exact Or.inl ⟨ha,rfl⟩
  | @step v w last hr hb ht ih =>
    rcases ih with ⟨ha,he⟩|⟨x,ha,hx,hg0,hg2,he⟩
    · rw [he] at ht
      obtain ⟨h0,h2⟩ := increasing_pair_gaps p q S ha hb ht
      exact Or.inr ⟨v,ha,hb,h0,h2,rfl⟩
    · rw [he] at ht
      have hh := (increasing_pair_gaps p q S hx hb ht).1
      omega

-- The only allowed extra vertices in the canonical ordering.
def extras (S : Finset (Fin n)) (u : V (h:=h) p q) : Finset (V (h:=h) p q) :=
  match u with
  | .inl .b => {cv p q .a}
  | .inl (.c i) => (({p i,q i}:Finset (Fin n)).filter (fun j=>j∉S)).image (fun j=>cv p q (.w j))
  | .inl .v => S.image (fun j=>cv p q (.z j))
  | _=>∅

theorem extra_core_pair (S : Finset (Fin n)) (u mid w : Core n m)
    (ha : mid∈baseOut p q u) (hb : w∈baseOut p q mid)
    (h0 : gap (h:=h) p q S (cv p q u) (cv p q mid)=0)
    (h2 : gap (h:=h) p q S (cv p q mid) (cv p q w)=2) :
    cv (h:=h) p q w∈closedOut p q (cv p q u) ∨ cv (h:=h) p q w∈extras p q S (cv p q u) := by
  cases u <;> cases mid <;> cases w <;>
    simp [baseOut,gap,cv,extras,closedOut,out] at ha hb h0 h2 ⊢
  all_goals try simp_all
  rename_i i j
  by_cases hp : j=p i <;> by_cases hq : j=q i <;> simp [hp,hq]

theorem extra_pair (S : Finset (Fin n)) {u v w : V (h:=h) p q}
    (ha : arc p q u v) (hb : arc p q v w)
    (h0 : gap p q S u v=0) (h2 : gap p q S v w=2) :
    w∈closedOut p q u ∨ w∈extras p q S u := by
  rcases u with x|x
  · rcases v with y|y
    · rcases w with z|z
      · change arc p q (cv p q x) (cv p q y) at ha
        change arc p q (cv p q y) (cv p q z) at hb
        exact extra_core_pair p q S x y z ((base_arc p q x y).1 ha) ((base_arc p q y z).1 hb) h0 h2
      · cases y <;> simp [gap] at h2
    · simp [arc,out] at hb
  · simp [arc,out] at ha

theorem full_subset_closed_extras (S : Finset (Fin n)) (u : V (h:=h) p q) :
    Rfull p q (time p q S) u ⊆ closedOut p q u ∪ extras p q S u := by
  classical
  intro w hw
  simp only [Rfull,Finset.mem_filter,Finset.mem_univ,true_and,reaches] at hw
  apply Finset.mem_union.mpr
  rcases hw with rfl|⟨last,hr⟩
  · exact Or.inl (Finset.mem_insert_self _ _)
  · rcases walk_shape p q S hr with ⟨ha,_⟩|⟨v,ha,hb,h0,h2,_⟩
    · exact Or.inl (Finset.mem_insert_of_mem ha)
    · exact extra_pair p q S ha hb h0 h2

theorem clause_extra_small (S : Finset (Fin n)) (i : Fin m)
    (hc : p i∈S ∨ q i∈S) : (({p i,q i}:Finset (Fin n)).filter (fun j=>j∉S)).card≤1 := by
  apply Finset.card_le_one.mpr
  intro x hx y hy
  rcases hc with hp|hq
  · have hxx := (Finset.mem_filter.mp hx).1
    have hyy := (Finset.mem_filter.mp hy).1
    simp only [Finset.mem_insert,Finset.mem_singleton] at hxx hyy
    rcases hxx with rfl|rfl
    · exact False.elim ((Finset.mem_filter.mp hx).2 hp)
    · rcases hyy with he|he
      · exact False.elim ((Finset.mem_filter.mp hy).2 (he.symm ▸ hp))
      · exact he.symm
  · have hxx := (Finset.mem_filter.mp hx).1
    have hyy := (Finset.mem_filter.mp hy).1
    simp only [Finset.mem_insert,Finset.mem_singleton] at hxx hyy
    rcases hxx with rfl|rfl
    · rcases hyy with he|he
      · exact he.symm
      · exact False.elim ((Finset.mem_filter.mp hy).2 (he.symm ▸ hq))
    · exact False.elim ((Finset.mem_filter.mp hx).2 hq)

theorem closed_extra_card (S : Finset (Fin n)) (hS : S.card≤h)
    (hc : ∀ i,p i∈S ∨ q i∈S) (u : V (h:=h) p q) :
    (closedOut p q u).card+(extras p q S u).card≤budget n m h := by
  rcases u with k|s
  · change (closedOut p q (cv p q k)).card+(extras p q S (cv p q k)).card≤_
    rw [closed_card]
    cases k with
    | a => simp [extras,cv,target,budget]
    | b => simp [extras,cv,target,budget]
    | w j => simp [extras,cv,target,budget]
    | z j => simp [extras,cv,target,budget]
    | v =>
      have hh : (extras p q S (cv (h:=h) p q .v)).card≤S.card := Finset.card_image_le
      simp only [target,budget]
      omega
    | c i =>
      have hh : (extras p q S (cv (h:=h) p q (.c i))).card≤1 :=
        Finset.card_image_le.trans (clause_extra_small p q S i (hc i))
      simp only [target,budget]
      omega
  · simp [closedOut,out,extras,budget]

theorem canonical_feasible (S : Finset (Fin n)) (hS : S.card≤h)
    (hc : ∀ i,p i∈S ∨ q i∈S) :
    ∀ u,(Rfull p q (time (h:=h) p q S) u).card≤budget n m h := by
  intro u
  exact (Finset.card_le_card (full_subset_closed_extras p q S u)).trans
    ((Finset.card_union_le _ _).trans (closed_extra_card p q S hS hc u))

theorem reduction_iff (hn : 0<n) (hneq : ∀ i,p i≠q i) :
    (∃ S : Finset (Fin n),S.card≤h ∧ ∀ i,p i∈S ∨ q i∈S) ↔
    ∃ t : V (h:=h) p q→V (h:=h) p q→ℕ, distinctTimes p q t ∧
      ∀ u,(Rfull p q t u).card≤budget n m h := by
  constructor
  · rintro ⟨S,hS,hc⟩
    exact ⟨time p q S,time_distinct p q S,canonical_feasible p q S hS hc⟩
  · rintro ⟨t,ht,hf⟩
    exact full_feasible_implies_cover p q t ht hf hn hneq

theorem closed_extra_card_plus_one (S : Finset (Fin n)) (hS : S.card≤h)
    (u : V (h:=h) p q) :
    (closedOut p q u).card+(extras p q S u).card≤budget n m h+1 := by
  rcases u with k|s
  · change (closedOut p q (cv p q k)).card+(extras p q S (cv p q k)).card≤_
    rw [closed_card]
    cases k with
    | a => simp [extras,cv,target,budget]
    | b => simp [extras,cv,target,budget]
    | w j => simp [extras,cv,target,budget]
    | z j => simp [extras,cv,target,budget]
    | v =>
      have hh : (extras p q S (cv (h:=h) p q .v)).card≤S.card := Finset.card_image_le
      simp only [target,budget]
      omega
    | c i =>
      have hh : (extras p q S (cv (h:=h) p q (.c i))).card≤2 := by
        apply Finset.card_image_le.trans
        apply (Finset.card_filter_le _ _).trans
        exact (Finset.card_insert_le _ _).trans (by simp)
      simp only [target,budget]
      omega
  · simp [closedOut,out,extras,budget]

theorem unconditional_plus_one :
    ∃ t : V (h:=h) p q→V (h:=h) p q→ℕ, distinctTimes p q t ∧
      ∀ u,(Rfull p q t u).card≤budget n m h+1 := by
  refine ⟨time p q ∅,time_distinct p q ∅,fun u=>?_⟩
  exact (Finset.card_le_card (full_subset_closed_extras p q ∅ u)).trans
    ((Finset.card_union_le _ _).trans (closed_extra_card_plus_one p q ∅ (by simp) u))

theorem unconditional_lower (t : V (h:=h) p q→V (h:=h) p q→ℕ) :
    budget n m h≤(Rfull p q t (cv p q .a)).card := by
  have hh := Finset.card_le_card ((closed_subset_reach p q t (cv p q .a)).trans
    (R_subset_full p q t (cv p q .a)))
  rw [closed_card] at hh
  simpa [target,budget] using hh

-- Compress arbitrary distinct natural timestamps to a literal bijection
-- with the first |A| positive integers, preserving all strict order tests.
def edgeSet : Finset (V (h:=h) p q×V (h:=h) p q) :=
  Finset.univ.filter (fun e=>e.2∈out p q e.1)

theorem mem_edgeSet (u w : V (h:=h) p q) :
    (u,w)∈edgeSet p q ↔ arc p q u w := by simp [edgeSet,arc]

def rankSet (t : V (h:=h) p q→V (h:=h) p q→ℕ) (u w : V (h:=h) p q) :=
  (edgeSet p q).filter (fun e=>t e.1 e.2≤t u w)

def denseTime (t : V (h:=h) p q→V (h:=h) p q→ℕ) (u w : V (h:=h) p q) :=
  (rankSet p q t u w).card

theorem rank_subset (t : V (h:=h) p q→V (h:=h) p q→ℕ) (u v w z : V (h:=h) p q)
    (ht : t u v≤t w z) : rankSet p q t u v⊆rankSet p q t w z := by
  intro e he
  obtain ⟨he,ht'⟩ := Finset.mem_filter.mp he
  exact Finset.mem_filter.mpr ⟨he,ht'.trans ht⟩

theorem dense_lt_iff (t : V (h:=h) p q→V (h:=h) p q→ℕ) (u v w z : V (h:=h) p q)
    (hb : arc p q w z) : denseTime p q t u v<denseTime p q t w z ↔ t u v<t w z := by
  constructor
  · intro hh
    by_contra! hn
    exact (not_lt_of_ge (Finset.card_le_card (rank_subset p q t w z u v hn))) hh
  · intro hh
    apply Finset.card_lt_card
    apply Finset.ssubset_iff_subset_ne.mpr
    refine ⟨rank_subset p q t u v w z hh.le,?_⟩
    intro he
    have hm : (w,z)∈rankSet p q t w z :=
      Finset.mem_filter.mpr ⟨(mem_edgeSet p q w z).2 hb,le_rfl⟩
    rw [←he] at hm
    exact (not_le_of_gt hh) (Finset.mem_filter.mp hm).2

theorem dense_distinct (t : V (h:=h) p q→V (h:=h) p q→ℕ) (ht : distinctTimes p q t) :
    distinctTimes p q (denseTime p q t) := by
  intro u v w z ha hb he
  apply ht _ _ _ _ ha hb
  rcases lt_trichotomy (t u v) (t w z) with hl|hh|hg
  · exact (ne_of_lt ((dense_lt_iff p q t u v w z hb).2 hl) he).elim
  · exact hh
  · exact (ne_of_gt ((dense_lt_iff p q t w z u v ha).2 hg) he).elim

theorem dense_bounds (t : V (h:=h) p q→V (h:=h) p q→ℕ) {u w : V (h:=h) p q}
    (ha : arc p q u w) : 1≤denseTime p q t u w ∧ denseTime p q t u w≤(edgeSet (h:=h) p q).card := by
  have hm : (u,w)∈rankSet p q t u w :=
    Finset.mem_filter.mpr ⟨(mem_edgeSet p q u w).2 ha,le_rfl⟩
  exact ⟨Finset.card_pos.mpr ⟨_,hm⟩,Finset.card_filter_le _ _⟩

theorem dense_image (t : V (h:=h) p q→V (h:=h) p q→ℕ) (ht : distinctTimes p q t) :
    (edgeSet p q).image (fun e=>denseTime p q t e.1 e.2)=
    (Finset.range ((edgeSet (h:=h) p q).card+1)).erase 0 := by
  have hi : Set.InjOn (fun e : V (h:=h) p q×V (h:=h) p q=>denseTime p q t e.1 e.2)
      ((edgeSet (h:=h) p q : Finset _) : Set _) := by
    rintro ⟨u,v⟩ ha ⟨w,z⟩ hb he
    have hh := dense_distinct p q t ht _ _ _ _ ((mem_edgeSet p q u v).1 ha)
      ((mem_edgeSet p q w z).1 hb) he
    exact Prod.ext hh.1 hh.2
  apply Finset.eq_of_subset_of_card_le
  · intro x hx
    obtain ⟨⟨u,v⟩,he,rfl⟩ := Finset.mem_image.mp hx
    have hh := dense_bounds p q t ((mem_edgeSet p q u v).1 he)
    change denseTime p q t u v∈(Finset.range ((edgeSet (h:=h) p q).card+1)).erase 0
    exact Finset.mem_erase.mpr ⟨Nat.ne_of_gt (lt_of_lt_of_le (by decide) hh.1),Finset.mem_range.mpr (Nat.lt_succ_of_le hh.2)⟩
  · rw [Finset.card_image_of_injOn hi,Finset.card_erase_of_mem,Finset.card_range]
    · omega
    · simp

-- A strict-order-preserving relabelling carries a temporal walk to
-- a temporal walk with the same endpoints and corresponding last arc.
theorem walk_order_map (t t' : V (h:=h) p q→V (h:=h) p q→ℕ)
    (ho : ∀ u v w z,arc p q u v→arc p q w z→t u v<t w z→t' u v<t' w z)
    {u w : V (h:=h) p q} {last : ℕ} (hr : Reach p q t u w last) :
    ∃ x,arc p q x w ∧ last=t x w ∧ Reach p q t' u w (t' x w) := by
  induction hr with
  | edge ha => exact ⟨u,ha,rfl,Reach.edge ha⟩
  | @step v w last hr ha ht ih =>
    obtain ⟨x,hx,he,hr'⟩ := ih
    rw [he] at ht
    exact ⟨v,ha,rfl,Reach.step hr' ha (ho _ _ _ _ hx ha ht)⟩

theorem dense_reach (t : V (h:=h) p q→V (h:=h) p q→ℕ) (u : V (h:=h) p q) :
    Rfull p q (denseTime p q t) u=Rfull p q t u := by
  classical
  ext w
  simp only [Rfull,Finset.mem_filter,Finset.mem_univ,true_and,reaches]
  constructor
  · rintro (he|⟨l,hr⟩)
    · exact Or.inl he
    · obtain ⟨x,hx,he,hr'⟩ := walk_order_map p q (denseTime p q t) t
        (fun a b c d ha hb hh=>(dense_lt_iff p q t a b c d hb).1 hh) hr
      exact Or.inr ⟨_,hr'⟩
  · rintro (he|⟨l,hr⟩)
    · exact Or.inl he
    · obtain ⟨x,hx,he,hr'⟩ := walk_order_map p q t (denseTime p q t)
        (fun a b c d ha hb hh=>(dense_lt_iff p q t a b c d hb).2 hh) hr
      exact Or.inr ⟨_,hr'⟩

def literalOrder (t : V (h:=h) p q→V (h:=h) p q→ℕ) : Prop :=
  distinctTimes p q t ∧
    (edgeSet p q).image (fun e=>t e.1 e.2)=(Finset.range ((edgeSet (h:=h) p q).card+1)).erase 0

theorem literal_reduction_iff (hn : 0<n) (hneq : ∀ i,p i≠q i) :
    (∃ S : Finset (Fin n),S.card≤h ∧ ∀ i,p i∈S ∨ q i∈S) ↔
    ∃ t : V (h:=h) p q→V (h:=h) p q→ℕ, literalOrder p q t ∧
      ∀ u,(Rfull p q t u).card≤budget n m h := by
  constructor
  · rintro ⟨S,hS,hc⟩
    let t := time (h:=h) p q S
    refine ⟨denseTime p q t,⟨dense_distinct p q t (time_distinct p q S),
      dense_image p q t (time_distinct p q S)⟩,fun u=>?_⟩
    rw [dense_reach]
    exact canonical_feasible p q S hS hc u
  · rintro ⟨t,ht,hf⟩
    exact full_feasible_implies_cover p q t ht.1 hf hn hneq

theorem literal_plus_one :
    ∃ t : V (h:=h) p q→V (h:=h) p q→ℕ, literalOrder p q t ∧
      ∀ u,(Rfull p q t u).card≤budget n m h+1 := by
  obtain ⟨t,ht,hf⟩ := unconditional_plus_one (h:=h) p q
  refine ⟨denseTime p q t,⟨dense_distinct p q t ht,dense_image p q t ht⟩,fun u=>?_⟩
  rw [dense_reach]
  exact hf u

def Achievable (k : ℕ) : Prop :=
  ∃ t : V (h:=h) p q→V (h:=h) p q→ℕ, literalOrder p q t ∧
    ∀ u,(Rfull p q t u).card≤k

theorem exact_optimum (hn : 0<n) (hneq : ∀ i,p i≠q i) :
    let C := ∃ S : Finset (Fin n),S.card≤h ∧ ∀ i,p i∈S ∨ q i∈S
    (C → Achievable (h:=h) p q (budget n m h) ∧ ∀ r,Achievable (h:=h) p q r→budget n m h≤r) ∧
    (¬C → Achievable (h:=h) p q (budget n m h+1) ∧ ∀ r,Achievable (h:=h) p q r→budget n m h+1≤r) := by
  constructor
  · intro hc
    refine ⟨(literal_reduction_iff p q hn hneq).1 hc,?_⟩
    rintro r ⟨t,ht,hr⟩
    exact (unconditional_lower p q t).trans (hr _)
  · intro hnc
    refine ⟨literal_plus_one p q,?_⟩
    rintro r ⟨t,ht,hr⟩
    by_contra! hlt
    have hle : r≤budget n m h := by omega
    exact hnc ((literal_reduction_iff (h:=h) p q hn hneq).2 ⟨t,ht,fun u=>(hr u).trans hle⟩)

-- Literal undirected reachability of the simple oriented graph.
inductive Weak (p q : Fin m→Fin n) : V (h:=h) p q→V (h:=h) p q→Prop
  | refl (u) : Weak p q u u
  | edge {u w} : arc p q u w→Weak p q u w
  | symm {u w} : Weak p q u w→Weak p q w u
  | trans {u v w} : Weak p q u v→Weak p q v w→Weak p q u w

theorem core_connected_to_b (hn : 0<n) (u : Core n m) :
    Weak (h:=h) p q (cv p q u) (cv p q .b) := by
  cases u with
  | a => exact Weak.edge (by rw [base_arc]; simp [baseOut])
  | b => exact Weak.refl _
  | c i => exact Weak.symm (Weak.edge (by rw [base_arc]; simp [baseOut]))
  | w j => exact Weak.symm (Weak.edge (by rw [base_arc]; simp [baseOut]))
  | z j => exact Weak.symm (Weak.edge (by rw [base_arc]; simp [baseOut]))
  | v =>
    let j : Fin n := ⟨0,hn⟩
    have ha : arc (h:=h) p q (cv p q .v) (cv p q (.w j)) := by rw [base_arc]; simp [baseOut]
    have hb : arc (h:=h) p q (cv p q .b) (cv p q (.w j)) := by rw [base_arc]; simp [baseOut]
    exact Weak.trans (Weak.edge ha) (Weak.symm (Weak.edge hb))

theorem weak_connected (hn : 0<n) (u w : V (h:=h) p q) : Weak p q u w := by
  have hh (x : V (h:=h) p q) : Weak p q x (cv p q .b) := by
    rcases x with k|⟨k,i⟩
    · exact core_connected_to_b p q hn k
    · have ha : arc (h:=h) p q (cv p q k) (Sum.inr ⟨k,i⟩) := by
        simp [arc,out,cv]
      exact Weak.trans (Weak.symm (Weak.edge ha)) (core_connected_to_b p q hn k)
  exact Weak.trans (hh u) (Weak.symm (hh w))

theorem layer_after_vertex_delete {u w : V (h:=h) p q}
    (ha : arc p q u w) (hu : u≠cv p q .a) : layer p q u<layer p q w :=
  layer_after_feedback p q ha (fun hh=>hu hh.1)

theorem canonical_full_eq_short (S : Finset (Fin n)) (u : V (h:=h) p q) :
    Rfull p q (time p q S) u=R p q (time p q S) u := by
  classical
  apply Finset.Subset.antisymm _ (R_subset_full p q (time p q S) u)
  intro w hw
  simp only [Rfull,Finset.mem_filter,Finset.mem_univ,true_and,reaches] at hw
  simp only [R,Finset.mem_filter,Finset.mem_univ,true_and,reaches2]
  rcases hw with he|⟨last,hr⟩
  · exact Or.inl he
  · rcases walk_shape p q S hr with ⟨ha,_⟩|⟨v,ha,hb,h0,h2,he⟩
    · exact Or.inr (Or.inl ha)
    · have hk : key p q S u v<key p q S v w := by unfold key; omega
      exact Or.inr (Or.inr ⟨v,ha,hb,key_lt_time_lt p q S u v v w hk⟩)

-- The same threshold already holds for actual simple paths with at
-- most two edges.  This and the full-walk theorem sandwich arbitrary
-- simple temporal-path reachability with exactly the same optimum.
theorem literal_reduction_iff_short (hn : 0<n) (hneq : ∀ i,p i≠q i) :
    (∃ S : Finset (Fin n),S.card≤h ∧ ∀ i,p i∈S ∨ q i∈S) ↔
    ∃ t : V (h:=h) p q→V (h:=h) p q→ℕ, literalOrder p q t ∧
      ∀ u,(R p q t u).card≤budget n m h := by
  constructor
  · intro hs
    obtain ⟨t,ht,hf⟩ := (literal_reduction_iff p q hn hneq).1 hs
    exact ⟨t,ht,fun u=>(Finset.card_le_card (R_subset_full p q t u)).trans (hf u)⟩
  · rintro ⟨t,ht,hf⟩
    exact feasible_implies_cover p q t ht.1 hf hn hneq

end Complete
end EnrightFAS

#print axioms EnrightFAS.Complete.gap_le_two
#print axioms EnrightFAS.Complete.gap_feedback
#print axioms EnrightFAS.Complete.layer_le_six
#print axioms EnrightFAS.Complete.key_lt_time_lt
#print axioms EnrightFAS.Complete.time_lt_key_le
#print axioms EnrightFAS.Complete.time_distinct
#print axioms EnrightFAS.Complete.time_lt_gap_le
#print axioms EnrightFAS.Complete.into_a_post
#print axioms EnrightFAS.Complete.from_b_pre
#print axioms EnrightFAS.Complete.increasing_pair_gaps
#print axioms EnrightFAS.Complete.walk_shape
#print axioms EnrightFAS.Complete.extra_core_pair
#print axioms EnrightFAS.Complete.extra_pair
#print axioms EnrightFAS.Complete.full_subset_closed_extras
#print axioms EnrightFAS.Complete.clause_extra_small
#print axioms EnrightFAS.Complete.closed_extra_card
#print axioms EnrightFAS.Complete.canonical_feasible
#print axioms EnrightFAS.Complete.reduction_iff
#print axioms EnrightFAS.Complete.closed_extra_card_plus_one
#print axioms EnrightFAS.Complete.unconditional_plus_one
#print axioms EnrightFAS.Complete.unconditional_lower
#print axioms EnrightFAS.Complete.mem_edgeSet
#print axioms EnrightFAS.Complete.rank_subset
#print axioms EnrightFAS.Complete.dense_lt_iff
#print axioms EnrightFAS.Complete.dense_distinct
#print axioms EnrightFAS.Complete.dense_bounds
#print axioms EnrightFAS.Complete.dense_image
#print axioms EnrightFAS.Complete.walk_order_map
#print axioms EnrightFAS.Complete.dense_reach
#print axioms EnrightFAS.Complete.literal_reduction_iff
#print axioms EnrightFAS.Complete.literal_plus_one
#print axioms EnrightFAS.Complete.exact_optimum
#print axioms EnrightFAS.Complete.core_connected_to_b
#print axioms EnrightFAS.Complete.weak_connected
#print axioms EnrightFAS.Complete.layer_after_vertex_delete
#print axioms EnrightFAS.Complete.canonical_full_eq_short
#print axioms EnrightFAS.Complete.literal_reduction_iff_short
