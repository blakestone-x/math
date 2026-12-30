import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.ByContra
import Mathlib.Tactic.DeriveFintype

namespace EnrightFAS

inductive Core (n m : ℕ)
  | a | b | v
  | c (i : Fin m)
  | w (j : Fin n)
  | z (j : Fin n)
  deriving DecidableEq, Fintype

variable {n m h : ℕ}
variable (p q : Fin m→Fin n)

def budget (n m h : ℕ) := 2*n+m+h+3

def target : Core n m→ℕ
  | .a => budget n m h-1
  | .b => budget n m h-2
  | .v => budget n m h-1-h
  | .c _ => budget n m h-2
  | .w _ => budget n m h-1
  | .z _ => budget n m h-1

def baseOut (u : Core n m) : Finset (Core n m) :=
  match u with
  | .a => {.b}
  | .b => (Finset.univ.image Core.c) ∪ (Finset.univ.image Core.w) ∪ (Finset.univ.image Core.z)
  | .v => Finset.univ.image Core.w
  | .c i => insert .v ((Finset.univ.filter (fun j=>j≠p i ∧ j≠q i)).image Core.w)
  | .w j => {.z j}
  | .z _ => {.a}

theorem base_not_self (u : Core n m) : u∉baseOut p q u := by
  cases u <;> simp [baseOut]

theorem base_card_le_target (u : Core n m) :
    (baseOut p q u).card≤target (h:=h) u := by
  have hc : (Finset.univ.image (Core.c : Fin m→Core n m)).card≤m := by
    simpa using (Finset.card_image_le (s:=Finset.univ) (f:=(Core.c : Fin m→Core n m)))
  have hw : (Finset.univ.image (Core.w : Fin n→Core n m)).card≤n := by
    simpa using (Finset.card_image_le (s:=Finset.univ) (f:=(Core.w : Fin n→Core n m)))
  have hz : (Finset.univ.image (Core.z : Fin n→Core n m)).card≤n := by
    simpa using (Finset.card_image_le (s:=Finset.univ) (f:=(Core.z : Fin n→Core n m)))
  cases u with
  | a => simp [baseOut,target,budget]
  | b =>
    simp only [baseOut,target,budget]
    have h1 := Finset.card_union_le (Finset.univ.image (Core.c : Fin m→Core n m))
      (Finset.univ.image Core.w)
    have h2 := Finset.card_union_le ((Finset.univ.image (Core.c : Fin m→Core n m)) ∪
      (Finset.univ.image Core.w)) (Finset.univ.image Core.z)
    omega
  | v => simp only [baseOut,target,budget]; omega
  | c i =>
    simp only [baseOut,target,budget]
    have hi : ((Finset.univ.filter (fun j=>j≠p i ∧ j≠q i)).image Core.w : Finset (Core n m)).card≤n := by
      exact (Finset.card_image_le).trans (by simpa using (Finset.card_filter_le (s:=Finset.univ) (fun j=>j≠p i ∧ j≠q i)))
    have h1 := Finset.card_insert_le (Core.v : Core n m) ((Finset.univ.filter (fun j=>j≠p i ∧ j≠q i)).image Core.w)
    omega
  | w j => simp [baseOut,target,budget]
  | z j => simp [baseOut,target,budget]

def pad (u : Core n m) : ℕ := target (h:=h) u-(baseOut p q u).card

abbrev Vertex := Core n m ⊕ (Σ u : Core n m, Fin (pad (h:=h) p q u))

def cv (u : Core n m) : Vertex (h:=h) p q := Sum.inl u

def out (u : Vertex (h:=h) p q) : Finset (Vertex (h:=h) p q) :=
  match u with
  | Sum.inl k => (baseOut p q k).image (cv p q) ∪
      (Finset.univ.image (fun i : Fin (pad (h:=h) p q k)=>Sum.inr ⟨k,i⟩))
  | Sum.inr _ => ∅

def closedOut (u : Vertex (h:=h) p q) := insert u (out p q u)

def arc (u w : Vertex (h:=h) p q) : Prop := w∈out p q u

theorem cv_injective : Function.Injective (cv (h:=h) p q) := Sum.inl_injective

theorem base_arc (u w : Core n m) : arc (h:=h) p q (cv p q u) (cv p q w) ↔ w∈baseOut p q u := by
  simp [arc,out,cv]

theorem core_closed_mem (u w : Core n m) :
    cv (h:=h) p q w∈closedOut p q (cv p q u) ↔ w=u ∨ w∈baseOut p q u := by
  simp [closedOut,cv,out]

theorem out_card (u : Core n m) : (out p q (cv (h:=h) p q u)).card=target (h:=h) u := by
  classical
  unfold out cv
  have hd : Disjoint ((baseOut p q u).image (Sum.inl : Core n m→Vertex (h:=h) p q))
    (Finset.univ.image (fun i : Fin (pad (h:=h) p q u)=>Sum.inr ⟨u,i⟩)) := by
    apply Finset.disjoint_left.mpr
    intro x hx hy
    obtain ⟨x',_,rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨i,_,he⟩ := Finset.mem_image.mp hy
    contradiction
  rw [Finset.card_union_of_disjoint hd,Finset.card_image_of_injective _ Sum.inl_injective,
    Finset.card_image_of_injective]
  · simp only [Finset.card_univ]
    rw [Fintype.card_fin]
    unfold pad
    have hh := base_card_le_target (h:=h) p q u
    omega
  · intro i j he
    have hh : (⟨u,i⟩ : Σ u : Core n m, Fin (pad (h:=h) p q u))=⟨u,j⟩ := Sum.inr.inj he
    simpa using hh

theorem closed_card (u : Core n m) : (closedOut p q (cv (h:=h) p q u)).card=target (h:=h) u+1 := by
  rw [closedOut,Finset.card_insert_of_notMem,out_card]
  exact fun he=>base_not_self p q u ((base_arc p q u u).1 he)

-- Actual increasing walks in the concrete finite graph; all necessary
-- paths below have exactly two arcs and pairwise distinct vertices.
inductive Reach (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ)
    (u : Vertex (h:=h) p q) : Vertex (h:=h) p q→ℕ→Prop
  | edge {v} : arc p q u v→Reach t u v (t u v)
  | step {v w s} : Reach t u v s→arc p q v w→s<t v w→Reach t u w (t v w)

def reaches (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ) (u w : Vertex (h:=h) p q) : Prop :=
  u=w ∨ ∃ s, Reach p q t u w s

-- The necessity uses only lengths 0,1,2.  Bounding this set is
-- weaker than bounding all increasing paths.
def reaches2 (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ) (u w : Vertex (h:=h) p q) : Prop :=
  u=w ∨ arc p q u w ∨ ∃ v,arc p q u v ∧ arc p q v w ∧ t u v<t v w

noncomputable def Rfull (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ) (u : Vertex (h:=h) p q) : Finset (Vertex (h:=h) p q) := by
  classical
  exact Finset.univ.filter (reaches p q t u)

noncomputable def R (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ) (u : Vertex (h:=h) p q) : Finset (Vertex (h:=h) p q) := by
  classical
  exact Finset.univ.filter (reaches2 p q t u)

def distinctTimes (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ) :=
  ∀ u v w z, arc p q u v→arc p q w z→t u v=t w z→u=w ∧ v=z

def feasible (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ) :=
  ∀ u,(R p q t u).card≤budget n m h

theorem closed_subset_reach (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ) (u : Vertex (h:=h) p q) :
    closedOut p q u⊆R p q t u := by
  classical
  intro w hw
  simp only [closedOut,Finset.mem_insert] at hw
  simp only [R,Finset.mem_filter,Finset.mem_univ,true_and,reaches2]
  rcases hw with rfl|hw
  · exact Or.inl rfl
  · exact Or.inr (Or.inl hw)

theorem reach_two (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ)
    {u v w : Vertex (h:=h) p q} (ha : arc p q u v) (hb : arc p q v w) (ht : t u v<t v w) :
    w∈R p q t u := by
  classical
  simp only [R,Finset.mem_filter,Finset.mem_univ,true_and,reaches2]
  exact Or.inr (Or.inr ⟨v,ha,hb,ht⟩)

theorem slack (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ) (hf : feasible p q t)
    (u : Core n m) (S : Finset (Vertex (h:=h) p q))
    (hR : S⊆R p q t (cv p q u)) (hout : Disjoint S (closedOut p q (cv p q u))) :
    S.card+target (h:=h) u+1≤budget n m h := by
  have hh := Finset.card_le_card (Finset.union_subset hR (closed_subset_reach p q t (cv p q u)))
  rw [Finset.card_union_of_disjoint hout,closed_card] at hh
  have h1 := hf (cv p q u)
  omega

def layerCore : Core n m→ℕ
  | .b => 0
  | .c _ => 1
  | .v => 2
  | .w _ => 3
  | .z _ => 4
  | .a => 5

def layer : Vertex (h:=h) p q→ℕ
  | .inl u => layerCore u
  | .inr _ => 6

theorem layer_after_feedback {u w : Vertex (h:=h) p q} (ha : arc p q u w)
    (hne : ¬(u=cv p q .a ∧ w=cv p q .b)) : layer p q u<layer p q w := by
  rcases u with k|s
  · rcases w with l|s
    · change arc p q (cv p q k) (cv p q l) at ha
      rw [base_arc] at ha
      cases k <;> cases l <;> simp [baseOut,cv,layer,layerCore] at ha hne ⊢
    · cases k <;> simp [layer,layerCore]
  · simp [arc,out] at ha

theorem loopless {u : Vertex (h:=h) p q} : ¬arc p q u u := by
  intro ha
  have hne : ¬(u=cv p q .a ∧ u=cv p q .b) := by
    rintro ⟨rfl,he⟩
    simp [cv] at he
  exact lt_irrefl _ (layer_after_feedback p q ha hne)

theorem reaches2_simple_iff (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ)
    (u w : Vertex (h:=h) p q) : reaches2 p q t u w ↔
    u=w ∨ arc p q u w ∨
      ∃ v,u≠v ∧ v≠w ∧ u≠w ∧ arc p q u v ∧ arc p q v w ∧ t u v<t v w := by
  constructor
  · rintro (he|ha|⟨v,ha,hb,ht⟩)
    · exact Or.inl he
    · exact Or.inr (Or.inl ha)
    · by_cases he : u=w
      · exact Or.inl he
      · refine Or.inr (Or.inr ⟨v,?_,?_,he,ha,hb,ht⟩)
        · intro he'; subst v; exact loopless p q ha
        · intro he'; subst w; exact loopless p q hb
  · rintro (he|ha|⟨v,_,_,_,ha,hb,ht⟩)
    · exact Or.inl he
    · exact Or.inr (Or.inl ha)
    · exact Or.inr (Or.inr ⟨v,ha,hb,ht⟩)

theorem R_subset_full (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ) (u : Vertex (h:=h) p q) :
    R p q t u⊆Rfull p q t u := by
  classical
  intro w hw
  simp only [R,Finset.mem_filter,Finset.mem_univ,true_and,reaches2] at hw
  simp only [Rfull,Finset.mem_filter,Finset.mem_univ,true_and,reaches]
  rcases hw with he|ha|⟨v,ha,hb,ht⟩
  · exact Or.inl he
  · exact Or.inr ⟨_,Reach.edge ha⟩
  · exact Or.inr ⟨_,Reach.step (Reach.edge ha) hb ht⟩

theorem no_opposite {u w : Vertex (h:=h) p q} (ha : arc p q u w) : ¬arc p q w u := by
  intro hb
  by_cases hf : u=cv p q .a ∧ w=cv p q .b
  · obtain ⟨rfl,rfl⟩ := hf
    simp [base_arc,baseOut] at hb
  · by_cases hg : w=cv p q .a ∧ u=cv p q .b
    · obtain ⟨rfl,rfl⟩ := hg
      simp [base_arc,baseOut] at ha
    · exact lt_asymm (layer_after_feedback p q ha hf) (layer_after_feedback p q hb hg)

theorem actual_triangle (j : Fin n) :
    arc p q (cv (h:=h) p q .a) (cv p q .b) ∧
    arc (h:=h) p q (cv p q .b) (cv p q (.z j)) ∧
    arc (h:=h) p q (cv p q (.z j)) (cv p q .a) := by simp [base_arc,baseOut]

theorem times_ne (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ) (ht : distinctTimes p q t)
    {u v w z : Vertex (h:=h) p q} (ha : arc p q u v) (hb : arc p q w z)
    (hne : u≠w) : t u v≠t w z :=
  fun he=>hne (ht _ _ _ _ ha hb he).1

theorem saturated (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ) (hf : feasible p q t)
    (u : Core n m) (hu : target (h:=h) u+1=budget n m h)
    {w : Vertex (h:=h) p q} (hw : w∈R p q t (cv p q u)) :
    w∈closedOut p q (cv p q u) := by
  by_contra! hn
  have hh := slack p q t hf u {w}
    (Finset.singleton_subset_iff.mpr hw) (by simpa using hn)
  rw [Finset.card_singleton] at hh
  omega

theorem one_slack (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ) (hf : feasible p q t)
    (u : Core n m) (hu : target (h:=h) u+2=budget n m h)
    {x y : Vertex (h:=h) p q} (hxy : x≠y)
    (hx : x∈R p q t (cv p q u)) (hy : y∈R p q t (cv p q u))
    (hxo : x∉closedOut p q (cv p q u)) (hyo : y∉closedOut p q (cv p q u)) : False := by
  have hh := slack p q t hf u {x,y} (by
    intro w hw
    simp only [Finset.mem_insert,Finset.mem_singleton] at hw
    rcases hw with rfl|rfl <;> assumption) (by
    apply Finset.disjoint_left.mpr
    intro w hw
    simp only [Finset.mem_insert,Finset.mem_singleton] at hw
    rcases hw with rfl|rfl <;> assumption)
  have hcard : ({x,y}:Finset (Vertex (h:=h) p q)).card=2 := by simp [hxy]
  rw [hcard] at hh
  omega

section Necessity

variable (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ)
variable (ht : distinctTimes p q t) (hf : feasible p q t)

def ftime := t (cv p q .a) (cv p q .b)

theorem feedback_arc : arc (h:=h) p q (cv p q .a) (cv p q .b) := by
  rw [base_arc]; simp [baseOut]

theorem b_outside_a (y : Vertex (h:=h) p q) (hy : arc p q (cv p q .b) y) :
    y∉closedOut p q (cv p q .a) := by
  rcases y with k|⟨k,i⟩
  · change arc p q (cv p q .b) (cv p q k) at hy
    rw [base_arc] at hy
    change cv p q k∉closedOut p q (cv p q .a)
    rw [core_closed_mem]
    cases k <;> simp [baseOut] at hy ⊢
  · simp [arc,out,cv] at hy
    obtain ⟨rfl,_⟩ := hy
    simp [closedOut,out,cv,baseOut]

include ht hf in
theorem b_pre (y : Vertex (h:=h) p q) (hy : arc p q (cv p q .b) y) :
    t (cv p q .b) y<ftime p q t := by
  have hne := times_ne p q t ht hy (feedback_arc (h:=h) p q) (by simp [cv])
  by_contra! hh
  have hlt : ftime p q t<t (cv p q .b) y := lt_of_le_of_ne hh (Ne.symm hne)
  have hr := reach_two p q t (feedback_arc (h:=h) p q) hy hlt
  exact b_outside_a p q y hy (saturated p q t hf .a (by simp [target,budget]) hr)

include ht hf in
theorem z_post (j : Fin n) :
    ftime p q t<t (cv p q (.z j)) (cv p q .a) := by
  have hz : arc (h:=h) p q (cv p q (.z j)) (cv p q .a) := by rw [base_arc]; simp [baseOut]
  have hne := times_ne p q t ht hz (feedback_arc (h:=h) p q) (by simp [cv])
  by_contra! hh
  have hlt : t (cv p q (.z j)) (cv p q .a)<ftime p q t := lt_of_le_of_ne hh hne
  have hr := reach_two p q t hz (feedback_arc (h:=h) p q) hlt
  have hh := saturated p q t hf (.z j) (by simp [target,budget]) hr
  simp [core_closed_mem,baseOut] at hh

include ht hf in
theorem w_post (j : Fin n) :
    ftime p q t<t (cv p q (.w j)) (cv p q (.z j)) := by
  have hw : arc (h:=h) p q (cv p q (.w j)) (cv p q (.z j)) := by rw [base_arc]; simp [baseOut]
  have hz : arc (h:=h) p q (cv p q (.z j)) (cv p q .a) := by rw [base_arc]; simp [baseOut]
  by_contra! hh
  have hr := reach_two p q t hw hz (lt_of_le_of_lt hh (z_post p q t ht hf j))
  have hh := saturated p q t hf (.w j) (by simp [target,budget]) hr
  simp [core_closed_mem,baseOut] at hh

include ht hf in
theorem b_reaches_a (hn : 0<n) : cv p q .a∈R p q t (cv p q .b) := by
  let j : Fin n := ⟨0,hn⟩
  have hb : arc (h:=h) p q (cv p q .b) (cv p q (.z j)) := by rw [base_arc]; simp [baseOut]
  have hz : arc (h:=h) p q (cv p q (.z j)) (cv p q .a) := by rw [base_arc]; simp [baseOut]
  exact reach_two p q t hb hz ((b_pre p q t ht hf _ hb).trans (z_post p q t ht hf j))

include ht hf in
theorem c_pre (hn : 0<n) (i : Fin m) :
    t (cv p q (.c i)) (cv p q .v)<ftime p q t := by
  have hc : arc (h:=h) p q (cv p q (.c i)) (cv p q .v) := by rw [base_arc]; simp [baseOut]
  have hb : arc (h:=h) p q (cv p q .b) (cv p q (.c i)) := by rw [base_arc]; simp [baseOut]
  have hne := times_ne p q t ht hc (feedback_arc (h:=h) p q) (by simp [cv])
  by_contra! hh
  have hv := reach_two p q t hb hc ((b_pre p q t ht hf _ hb).trans_le hh)
  exact one_slack p q t hf .b (by simp [target,budget]) (by simp [cv])
    (b_reaches_a p q t ht hf hn) hv (by simp [core_closed_mem,baseOut]) (by simp [core_closed_mem,baseOut])

def chosen : Finset (Fin n) :=
  Finset.univ.filter (fun j=>t (cv p q .v) (cv p q (.w j))<ftime p q t)

include ht hf in
theorem chosen_size : (chosen p q t).card≤h := by
  let S := (chosen p q t).image (fun j=>cv (h:=h) p q (.z j))
  have hR : S⊆R p q t (cv p q .v) := by
    intro y hy
    obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hy
    have hv : arc (h:=h) p q (cv p q .v) (cv p q (.w j)) := by rw [base_arc]; simp [baseOut]
    have hw : arc (h:=h) p q (cv p q (.w j)) (cv p q (.z j)) := by rw [base_arc]; simp [baseOut]
    have hpre := (Finset.mem_filter.mp hj).2
    exact reach_two p q t hv hw (hpre.trans (w_post p q t ht hf j))
  have hout : Disjoint S (closedOut p q (cv p q .v)) := by
    apply Finset.disjoint_left.mpr
    intro y hy
    obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hy
    simp [core_closed_mem,baseOut]
  have hh := slack p q t hf .v S hR hout
  have hcard : S.card=(chosen p q t).card := by
    apply Finset.card_image_of_injective
    intro x y he
    exact Core.z.inj ((cv_injective (h:=h) p q) he)
  rw [hcard] at hh
  simp only [target,budget] at hh
  omega

include ht hf in
theorem chosen_cover (hn : 0<n) (hneq : ∀ i,p i≠q i) (i : Fin m) :
    p i∈chosen p q t ∨ q i∈chosen p q t := by
  by_contra! hh
  have hp : ftime p q t≤t (cv p q .v) (cv p q (.w (p i))) := by
    simpa [chosen,not_lt] using hh.1
  have hq : ftime p q t≤t (cv p q .v) (cv p q (.w (q i))) := by
    simpa [chosen,not_lt] using hh.2
  have hc : arc (h:=h) p q (cv p q (.c i)) (cv p q .v) := by rw [base_arc]; simp [baseOut]
  have hv (j : Fin n) : arc (h:=h) p q (cv p q .v) (cv p q (.w j)) := by rw [base_arc]; simp [baseOut]
  have hpre := c_pre p q t ht hf hn i
  have hrp := reach_two p q t hc (hv (p i)) (hpre.trans_le hp)
  have hrq := reach_two p q t hc (hv (q i)) (hpre.trans_le hq)
  exact one_slack p q t hf (.c i) (by simp [target,budget])
    (by simp [cv,hneq i]) hrp hrq (by simp [core_closed_mem,baseOut]) (by simp [core_closed_mem,baseOut])

include ht hf in
theorem feasible_implies_cover (hn : 0<n) (hneq : ∀ i,p i≠q i) :
    ∃ S : Finset (Fin n), S.card≤h ∧ ∀ i,p i∈S ∨ q i∈S :=
  ⟨chosen p q t,chosen_size p q t ht hf,chosen_cover p q t ht hf hn hneq⟩

end Necessity

theorem full_feasible_implies_cover (t : Vertex (h:=h) p q→Vertex (h:=h) p q→ℕ)
    (ht : distinctTimes p q t) (hf : ∀ u,(Rfull p q t u).card≤budget n m h)
    (hn : 0<n) (hneq : ∀ i,p i≠q i) :
    ∃ S : Finset (Fin n), S.card≤h ∧ ∀ i,p i∈S ∨ q i∈S := by
  apply feasible_implies_cover p q t ht _ hn hneq
  intro u
  exact (Finset.card_le_card (R_subset_full p q t u)).trans (hf u)

end EnrightFAS

#print axioms EnrightFAS.base_not_self
#print axioms EnrightFAS.base_card_le_target
#print axioms EnrightFAS.cv_injective
#print axioms EnrightFAS.base_arc
#print axioms EnrightFAS.core_closed_mem
#print axioms EnrightFAS.out_card
#print axioms EnrightFAS.closed_card
#print axioms EnrightFAS.closed_subset_reach
#print axioms EnrightFAS.reach_two
#print axioms EnrightFAS.slack
#print axioms EnrightFAS.layer_after_feedback
#print axioms EnrightFAS.loopless
#print axioms EnrightFAS.reaches2_simple_iff
#print axioms EnrightFAS.R_subset_full
#print axioms EnrightFAS.no_opposite
#print axioms EnrightFAS.actual_triangle
#print axioms EnrightFAS.times_ne
#print axioms EnrightFAS.saturated
#print axioms EnrightFAS.one_slack
#print axioms EnrightFAS.feedback_arc
#print axioms EnrightFAS.b_outside_a
#print axioms EnrightFAS.b_pre
#print axioms EnrightFAS.z_post
#print axioms EnrightFAS.w_post
#print axioms EnrightFAS.b_reaches_a
#print axioms EnrightFAS.c_pre
#print axioms EnrightFAS.chosen_size
#print axioms EnrightFAS.chosen_cover
#print axioms EnrightFAS.feasible_implies_cover
#print axioms EnrightFAS.full_feasible_implies_cover
