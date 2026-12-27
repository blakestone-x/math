import Mathlib.Tactic
import Mathlib.Logic.Relation

noncomputable section
namespace MixedBranching

variable {V E : Type*}

structure Mixed (V E : Type*) where
  ends : E → V × V
  distinct : ∀ e, (ends e).1 ≠ (ends e).2
  fixed : V → V → Prop

def Endpoint (M : Mixed V E) (e : E) (v : V) : Prop :=
  v=(M.ends e).1 ∨ v=(M.ends e).2

def Adj (M : Mixed V E) (v w : V) : Prop :=
  ∃ e, (v=(M.ends e).1 ∧ w=(M.ends e).2) ∨
    (v=(M.ends e).2 ∧ w=(M.ends e).1)

theorem adj_symm (M : Mixed V E) {v w : V} (h : Adj M v w) : Adj M w v := by
  obtain ⟨e,h|h⟩ := h
  · exact ⟨e,Or.inr ⟨h.2,h.1⟩⟩
  · exact ⟨e,Or.inl ⟨h.2,h.1⟩⟩

theorem adj_ne (M : Mixed V E) {v w : V} (h : Adj M v w) : v≠w := by
  obtain ⟨e,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩ := h
  · exact M.distinct e
  · exact (M.distinct e).symm

theorem endpoint_adj (M : Mixed V E) {e : E} {v w : V}
    (hv : Endpoint M e v) (hw : Endpoint M e w) (hne : v≠w) : Adj M v w := by
  rcases hv with rfl|rfl <;> rcases hw with rfl|rfl
  · exact False.elim (hne rfl)
  · exact ⟨e,Or.inl ⟨rfl,rfl⟩⟩
  · exact ⟨e,Or.inr ⟨rfl,rfl⟩⟩
  · exact False.elim (hne rfl)

def OrderOK (M : Mixed V E) (r : V→ℕ) : Prop :=
  (∀ v w, Adj M v w → r v≠r w) ∧
  (∀ v w, M.fixed v w → r v<r w)

def RootArcs (M : Mixed V E) (s t : V) : Prop :=
  (∀ v, Adj M s v → M.fixed s v) ∧
  (∀ v, Adj M v t → M.fixed v t)

def Bipolar (M : Mixed V E) (s t : V) (r : V→ℕ) : Prop :=
  OrderOK M r ∧
  (∀ v, v≠s → ∃ w, Adj M w v ∧ r w<r v) ∧
  (∀ v, v≠t → ∃ w, Adj M v w ∧ r v<r w)

inductive LiftVertex (V E : Type*) where
  | old : V→LiftVertex V E
  | p : E→LiftVertex V E
  | q : E→LiftVertex V E

open LiftVertex

def LiftAdj (M : Mixed V E) : LiftVertex V E→LiftVertex V E→Prop
  | old v,old w => Adj M v w
  | old v,p e | p e,old v | old v,q e | q e,old v => Endpoint M e v
  | p e,q f | q f,p e => e=f
  | _,_ => False

def LiftFixed (M : Mixed V E) (s t : V) (v w : LiftVertex V E) : Prop :=
  (∃ a b, v=old a ∧ w=old b ∧ M.fixed a b) ∨
  (v=old s ∧ LiftAdj M v w) ∨ (w=old t ∧ LiftAdj M v w)

def LiftOrderOK (M : Mixed V E) (s t : V) (r : LiftVertex V E→ℕ) : Prop :=
  (∀ v w, LiftAdj M v w → r v≠r w) ∧ (∀ v w, LiftFixed M s t v w → r v<r w)

def OutCert {W : Type*} (adj : W→W→Prop) (rank : W→ℕ) (s : W) (O : W→W→Prop) : Prop :=
  (∀ a b, O a b → adj a b ∧ rank a<rank b) ∧ (∀ a, ¬O a s) ∧
    (∀ b, b≠s → ∃! a, O a b)

def InCert {W : Type*} (adj : W→W→Prop) (rank : W→ℕ) (t : W) (I : W→W→Prop) : Prop :=
  (∀ a b, I a b → adj a b ∧ rank a<rank b) ∧ (∀ b, ¬I t b) ∧
    (∀ a, a≠t → ∃! b, I a b)

def DisjointBranches (M : Mixed V E) (s t : V) (r : LiftVertex V E→ℕ)
    (O I : LiftVertex V E→LiftVertex V E→Prop) : Prop :=
  LiftOrderOK M s t r ∧ OutCert (LiftAdj M) r (old s) O ∧ InCert (LiftAdj M) r (old t) I ∧
    ∀ a b, ¬(O a b ∧ I a b)

def lo (M : Mixed V E) (r : V→ℕ) (e : E) : V :=
  if r (M.ends e).1<r (M.ends e).2 then (M.ends e).1 else (M.ends e).2

def hi (M : Mixed V E) (r : V→ℕ) (e : E) : V :=
  if r (M.ends e).1<r (M.ends e).2 then (M.ends e).2 else (M.ends e).1

theorem sorted_endpoints (M : Mixed V E) (r : V→ℕ) (e : E) (v : V) :
    Endpoint M e v ↔ v=lo M r e ∨ v=hi M r e := by
  unfold Endpoint lo hi
  split_ifs <;> tauto

theorem sorted_adj (M : Mixed V E) (r : V→ℕ) (e : E) :
    Adj M (lo M r e) (hi M r e) := by
  unfold lo hi
  split_ifs
  · exact ⟨e,Or.inl ⟨rfl,rfl⟩⟩
  · exact ⟨e,Or.inr ⟨rfl,rfl⟩⟩

theorem sorted_lt (M : Mixed V E) (r : V→ℕ) (h : OrderOK M r) (e : E) :
    r (lo M r e)<r (hi M r e) := by
  have he := h.1 (M.ends e).1 (M.ends e).2 ⟨e,Or.inl ⟨rfl,rfl⟩⟩
  unfold lo hi
  split_ifs <;> omega

theorem sorted_edge_exists (M : Mixed V E) (r : V→ℕ) {v w : V} (h : Adj M v w)
    (hr : r v<r w) : ∃ e, lo M r e=v ∧ hi M r e=w := by
  obtain ⟨e,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩ := h
  · exact ⟨e,by simp [lo,hr],by simp [hi,hr]⟩
  · exact ⟨e,by simp [lo,not_lt_of_ge hr.le],by simp [hi,not_lt_of_ge hr.le]⟩

def liftRank (M : Mixed V E) (r : V→ℕ) : LiftVertex V E→ℕ
  | old v => 3*r v
  | p e => 2*r (lo M r e)+r (hi M r e)
  | q e => r (lo M r e)+2*r (hi M r e)

theorem local_ranks (M : Mixed V E) (r : V→ℕ) (h : OrderOK M r) (e : E) :
    liftRank M r (old (lo M r e))<liftRank M r (p e) ∧
    liftRank M r (p e)<liftRank M r (q e) ∧
    liftRank M r (q e)<liftRank M r (old (hi M r e)) := by
  have he := sorted_lt M r h e
  simp [liftRank]
  omega

theorem lift_order_valid (M : Mixed V E) (s t : V) (r : V→ℕ)
    (h : OrderOK M r) (hroot : RootArcs M s t) :
    LiftOrderOK M s t (liftRank M r) := by
  have hne (v w : LiftVertex V E) (ha : LiftAdj M v w) : liftRank M r v≠liftRank M r w := by
    cases v <;> cases w
    case old.old a b =>
      have he := h.1 a b ha
      simp [liftRank]
      omega
    case old.p a e =>
      change Endpoint M e a at ha
      rcases (sorted_endpoints M r e a).mp ha with rfl|rfl
      all_goals have hh := local_ranks M r h e; omega
    case old.q a e =>
      change Endpoint M e a at ha
      rcases (sorted_endpoints M r e a).mp ha with rfl|rfl
      all_goals have hh := local_ranks M r h e; omega
    case p.old e a =>
      change Endpoint M e a at ha
      rcases (sorted_endpoints M r e a).mp ha with rfl|rfl
      all_goals have hh := local_ranks M r h e; omega
    case q.old e a =>
      change Endpoint M e a at ha
      rcases (sorted_endpoints M r e a).mp ha with rfl|rfl
      all_goals have hh := local_ranks M r h e; omega
    case p.q e f =>
      change e=f at ha
      subst f
      exact (local_ranks M r h e).2.1.ne
    case q.p e f =>
      change f=e at ha
      subst f
      exact (local_ranks M r h e).2.1.ne.symm
    case p.p => exact False.elim ha
    case q.q => exact False.elim ha
  refine ⟨hne,?_⟩
  intro v w hf
  rcases hf with ⟨a,b,rfl,rfl,hab⟩|⟨rfl,ha⟩|⟨rfl,ha⟩
  · have hh := h.2 a b hab
    simp [liftRank]
    omega
  · cases w with
    | old b =>
      have hh := h.2 s b (hroot.1 b ha)
      simp [liftRank]
      omega
    | p e =>
      have hs : s=lo M r e := by
        rcases (sorted_endpoints M r e s).mp ha with hs|hs
        · exact hs
        · exfalso
          have he := sorted_adj M r e
          have hh := h.2 s (lo M r e) (hroot.1 _ (hs ▸ adj_symm M he))
          rw [hs] at hh
          exact (not_lt_of_ge (sorted_lt M r h e).le) hh
      rw [hs]
      exact (local_ranks M r h e).1
    | q e =>
      have hs : s=lo M r e := by
        rcases (sorted_endpoints M r e s).mp ha with hs|hs
        · exact hs
        · exfalso
          have he := sorted_adj M r e
          have hh := h.2 s (lo M r e) (hroot.1 _ (hs ▸ adj_symm M he))
          rw [hs] at hh
          exact (not_lt_of_ge (sorted_lt M r h e).le) hh
      rw [hs]
      exact (local_ranks M r h e).1.trans (local_ranks M r h e).2.1
  · cases v with
    | old a =>
      have hh := h.2 a t (hroot.2 a ha)
      simp [liftRank]
      omega
    | p e =>
      have ht : t=hi M r e := by
        rcases (sorted_endpoints M r e t).mp ha with ht|ht
        · exfalso
          have he := sorted_adj M r e
          have hh := h.2 (hi M r e) t (hroot.2 _ (ht ▸ adj_symm M he))
          rw [ht] at hh
          exact (not_lt_of_ge (sorted_lt M r h e).le) hh
        · exact ht
      rw [ht]
      exact (local_ranks M r h e).2.1.trans (local_ranks M r h e).2.2
    | q e =>
      have ht : t=hi M r e := by
        rcases (sorted_endpoints M r e t).mp ha with ht|ht
        · exfalso
          have he := sorted_adj M r e
          have hh := h.2 (hi M r e) t (hroot.2 _ (ht ▸ adj_symm M he))
          rw [ht] at hh
          exact (not_lt_of_ge (sorted_lt M r h e).le) hh
        · exact ht
      rw [ht]
      exact (local_ranks M r h e).2.2

theorem incoming_edge (M : Mixed V E) (s t : V) (r : V→ℕ) (h : Bipolar M s t r)
    (v : V) (hv : v≠s) : ∃ e, hi M r e=v := by
  obtain ⟨w,hw,hr⟩ := h.2.1 v hv
  obtain ⟨e,_,he⟩ := sorted_edge_exists M r hw hr
  exact ⟨e,he⟩

theorem outgoing_edge (M : Mixed V E) (s t : V) (r : V→ℕ) (h : Bipolar M s t r)
    (v : V) (hv : v≠t) : ∃ e, lo M r e=v := by
  obtain ⟨w,hw,hr⟩ := h.2.2 v hv
  obtain ⟨e,he,_⟩ := sorted_edge_exists M r hw hr
  exact ⟨e,he⟩

def predEdge (M : Mixed V E) (s t : V) (r : V→ℕ) (h : Bipolar M s t r) (v : V) (hv : v≠s) :
    E := Classical.choose (incoming_edge M s t r h v hv)
def succEdge (M : Mixed V E) (s t : V) (r : V→ℕ) (h : Bipolar M s t r) (v : V) (hv : v≠t) :
    E := Classical.choose (outgoing_edge M s t r h v hv)

theorem predEdge_hi (M : Mixed V E) (s t : V) (r : V→ℕ) (h : Bipolar M s t r) (v : V) (hv : v≠s) :
    hi M r (predEdge M s t r h v hv)=v := Classical.choose_spec (incoming_edge M s t r h v hv)
theorem succEdge_lo (M : Mixed V E) (s t : V) (r : V→ℕ) (h : Bipolar M s t r) (v : V) (hv : v≠t) :
    lo M r (succEdge M s t r h v hv)=v := Classical.choose_spec (outgoing_edge M s t r h v hv)

def liftOut (M : Mixed V E) (s t : V) (r : V→ℕ) (h : Bipolar M s t r) :
    LiftVertex V E→LiftVertex V E→Prop
  | old a,p e | old a,q e => a=lo M r e
  | p e,old b => ∃ hb : b≠s, e=predEdge M s t r h b hb
  | _,_ => False

def liftIn (M : Mixed V E) (s t : V) (r : V→ℕ) (h : Bipolar M s t r) :
    LiftVertex V E→LiftVertex V E→Prop
  | p e,q f => e=f
  | q e,old b => b=hi M r e
  | old a,old b => ∃ ha : a≠t, b=hi M r (succEdge M s t r h a ha)
  | _,_ => False

theorem liftOut_valid (M : Mixed V E) (s t : V) (r : V→ℕ) (h : Bipolar M s t r) :
    OutCert (LiftAdj M) (liftRank M r) (old s) (liftOut M s t r h) := by
  refine ⟨?_,?_,?_⟩
  · intro a b ha
    cases a <;> cases b
    case old.p a e =>
      change a=lo M r e at ha
      subst a
      exact ⟨(sorted_endpoints M r e _).mpr (Or.inl rfl),(local_ranks M r h.1 e).1⟩
    case old.q a e =>
      change a=lo M r e at ha
      subst a
      exact ⟨(sorted_endpoints M r e _).mpr (Or.inl rfl),
        (local_ranks M r h.1 e).1.trans (local_ranks M r h.1 e).2.1⟩
    case p.old e b =>
      obtain ⟨hb,rfl⟩ := ha
      have he := predEdge_hi M s t r h b hb
      have hh := (local_ranks M r h.1 (predEdge M s t r h b hb)).2.1.trans
        (local_ranks M r h.1 (predEdge M s t r h b hb)).2.2
      rw [he] at hh
      exact ⟨(sorted_endpoints M r _ _).mpr (Or.inr he.symm),hh⟩
    all_goals exact False.elim ha
  · intro a ha
    cases a
    case p e => obtain ⟨hs,_⟩ := ha; exact hs rfl
    all_goals exact ha
  · intro b hb
    cases b with
    | old b =>
      have hbs : b≠s := fun he=>hb (congrArg old he)
      refine ⟨p (predEdge M s t r h b hbs),⟨hbs,rfl⟩,?_⟩
      intro a ha
      cases a
      case p e => obtain ⟨hbe,he⟩ := ha; exact congrArg p he
      all_goals exact False.elim ha
    | p e =>
      refine ⟨old (lo M r e),rfl,?_⟩
      intro a ha
      cases a
      case old a => exact congrArg old ha
      all_goals exact False.elim ha
    | q e =>
      refine ⟨old (lo M r e),rfl,?_⟩
      intro a ha
      cases a
      case old a => exact congrArg old ha
      all_goals exact False.elim ha

theorem liftIn_valid (M : Mixed V E) (s t : V) (r : V→ℕ) (h : Bipolar M s t r) :
    InCert (LiftAdj M) (liftRank M r) (old t) (liftIn M s t r h) := by
  refine ⟨?_,?_,?_⟩
  · intro a b ha
    cases a <;> cases b
    case old.old a b =>
      obtain ⟨hn,rfl⟩ := ha
      have he := succEdge_lo M s t r h a hn
      have hadj := sorted_adj M r (succEdge M s t r h a hn)
      rw [he] at hadj
      refine ⟨hadj,?_⟩
      simp [liftRank]
      have hh := sorted_lt M r h.1 (succEdge M s t r h a hn)
      rw [he] at hh
      omega
    case p.q e f =>
      change e=f at ha
      subst f
      exact ⟨rfl,(local_ranks M r h.1 e).2.1⟩
    case q.old e b =>
      change b=hi M r e at ha
      subst b
      exact ⟨(sorted_endpoints M r e _).mpr (Or.inr rfl),(local_ranks M r h.1 e).2.2⟩
    all_goals exact False.elim ha
  · intro b hb
    cases b
    case old b => obtain ⟨ht,_⟩ := hb; exact ht rfl
    all_goals exact hb
  · intro a ha
    cases a with
    | old a =>
      have hat : a≠t := fun he=>ha (congrArg old he)
      refine ⟨old (hi M r (succEdge M s t r h a hat)),⟨hat,rfl⟩,?_⟩
      intro b hb
      cases b
      case old b => obtain ⟨hae,he⟩ := hb; exact congrArg old he
      all_goals exact False.elim hb
    | p e =>
      refine ⟨q e,rfl,?_⟩
      intro b hb
      cases b
      case q f => exact congrArg q hb.symm
      all_goals exact False.elim hb
    | q e =>
      refine ⟨old (hi M r e),rfl,?_⟩
      intro b hb
      cases b
      case old b => exact congrArg old hb
      all_goals exact False.elim hb

theorem lift_forward (M : Mixed V E) (s t : V) (r : V→ℕ)
    (hroot : RootArcs M s t) (h : Bipolar M s t r) :
    DisjointBranches M s t (liftRank M r) (liftOut M s t r h) (liftIn M s t r h) := by
  refine ⟨lift_order_valid M s t r h.1 hroot,liftOut_valid M s t r h,liftIn_valid M s t r h,?_⟩
  intro a b hh
  cases a <;> cases b <;> exact (by first | exact hh.1 | exact hh.2 : False)

theorem predecessor_exists {W : Type*} {adj : W→W→Prop} {rank : W→ℕ} {s : W} {O : W→W→Prop}
    (h : OutCert adj rank s O) {v : W} (hv : v≠s) : ∃ w, adj w v ∧ rank w<rank v := by
  obtain ⟨w,hw,_⟩ := h.2.2 v hv
  exact ⟨w,h.1 w v hw⟩

theorem successor_exists {W : Type*} {adj : W→W→Prop} {rank : W→ℕ} {t : W} {I : W→W→Prop}
    (h : InCert adj rank t I) {v : W} (hv : v≠t) : ∃ w, adj v w ∧ rank v<rank w := by
  obtain ⟨w,hw,_⟩ := h.2.2 v hv
  exact ⟨w,h.1 v w hw⟩

theorem earlier_endpoint_from_private (M : Mixed V E) (s : V) (r : LiftVertex V E→ℕ)
    (O : LiftVertex V E→LiftVertex V E→Prop) (h : OutCert (LiftAdj M) r (old s) O)
    (e : E) : ∃ w, Endpoint M e w ∧ r (old w)<r (p e) ∧ r (old w)<r (q e) := by
  rcases Nat.le_total (r (p e)) (r (q e)) with hp|hq
  · obtain ⟨w,hw,hr⟩ := predecessor_exists h (v:=p e) (by intro hh; cases hh)
    cases w with
    | old a => exact ⟨a,hw,hr,by omega⟩
    | p f => exact False.elim hw
    | q f =>
      change e=f at hw
      subst f
      omega
  · obtain ⟨w,hw,hr⟩ := predecessor_exists h (v:=q e) (by intro hh; cases hh)
    cases w with
    | old a => exact ⟨a,hw,by omega,hr⟩
    | p f =>
      change f=e at hw
      subst f
      omega
    | q f => exact False.elim hw

theorem later_endpoint_from_private (M : Mixed V E) (t : V) (r : LiftVertex V E→ℕ)
    (I : LiftVertex V E→LiftVertex V E→Prop) (h : InCert (LiftAdj M) r (old t) I)
    (e : E) : ∃ w, Endpoint M e w ∧ r (p e)<r (old w) ∧ r (q e)<r (old w) := by
  rcases Nat.le_total (r (p e)) (r (q e)) with hp|hq
  · obtain ⟨w,hw,hr⟩ := successor_exists h (v:=q e) (by intro hh; cases hh)
    cases w with
    | old a => exact ⟨a,hw,by omega,hr⟩
    | p f =>
      change f=e at hw
      subst f
      omega
    | q f => exact False.elim hw
  · obtain ⟨w,hw,hr⟩ := successor_exists h (v:=p e) (by intro hh; cases hh)
    cases w with
    | old a => exact ⟨a,hw,hr,by omega⟩
    | p f => exact False.elim hw
    | q f =>
      change e=f at hw
      subst f
      omega

theorem restricted_incoming (M : Mixed V E) (s : V) (r : LiftVertex V E→ℕ)
    (O : LiftVertex V E→LiftVertex V E→Prop) (h : OutCert (LiftAdj M) r (old s) O)
    (v : V) (hv : v≠s) : ∃ w, Adj M w v ∧ r (old w)<r (old v) := by
  obtain ⟨w,hw,hr⟩ := predecessor_exists h (v:=old v) (fun he=>hv (old.inj he))
  cases w with
  | old a => exact ⟨a,hw,hr⟩
  | p e =>
    obtain ⟨a,ha,hp,_⟩ := earlier_endpoint_from_private M s r O h e
    have hlt := hp.trans hr
    exact ⟨a,endpoint_adj M ha hw (fun h=>hlt.ne (congrArg (r∘old) h)),hlt⟩
  | q e =>
    obtain ⟨a,ha,_,hq⟩ := earlier_endpoint_from_private M s r O h e
    have hlt := hq.trans hr
    exact ⟨a,endpoint_adj M ha hw (fun h=>hlt.ne (congrArg (r∘old) h)),hlt⟩

theorem restricted_outgoing (M : Mixed V E) (t : V) (r : LiftVertex V E→ℕ)
    (I : LiftVertex V E→LiftVertex V E→Prop) (h : InCert (LiftAdj M) r (old t) I)
    (v : V) (hv : v≠t) : ∃ w, Adj M v w ∧ r (old v)<r (old w) := by
  obtain ⟨w,hw,hr⟩ := successor_exists h (v:=old v) (fun he=>hv (old.inj he))
  cases w with
  | old a => exact ⟨a,hw,hr⟩
  | p e =>
    obtain ⟨a,ha,hp,_⟩ := later_endpoint_from_private M t r I h e
    have hlt := hr.trans hp
    exact ⟨a,endpoint_adj M hw ha (fun h=>hlt.ne (congrArg (r∘old) h)),hlt⟩
  | q e =>
    obtain ⟨a,ha,_,hq⟩ := later_endpoint_from_private M t r I h e
    have hlt := hr.trans hq
    exact ⟨a,endpoint_adj M hw ha (fun h=>hlt.ne (congrArg (r∘old) h)),hlt⟩

theorem lift_reverse (M : Mixed V E) (s t : V) (r : LiftVertex V E→ℕ)
    (O I : LiftVertex V E→LiftVertex V E→Prop)
    (h : DisjointBranches M s t r O I) : Bipolar M s t (r∘old) := by
  refine ⟨⟨?_,?_⟩,restricted_incoming M s r O h.2.1,
    restricted_outgoing M t r I h.2.2.1⟩
  · intro v w hv
    exact h.1.1 (old v) (old w) hv
  · intro v w hf
    exact h.1.2 (old v) (old w) (Or.inl ⟨v,w,rfl,rfl,hf⟩)

theorem K4_lift_equivalence (M : Mixed V E) (s t : V) (hroot : RootArcs M s t) :
    (∃ r, Bipolar M s t r) ↔
    (∃ r O I, DisjointBranches M s t r O I) := by
  constructor
  · rintro ⟨r,h⟩
    exact ⟨liftRank M r,liftOut M s t r h,liftIn M s t r h,lift_forward M s t r hroot h⟩
  · rintro ⟨r,O,I,h⟩
    exact ⟨r∘old,lift_reverse M s t r O I h⟩
section Rooted
variable {W : Type*}

theorem forward_rank_path {A : W→W→Prop} {r : W→ℕ}
    (h : ∀ a b,A a b → r a<r b) {a b : W} (p : Relation.TransGen A a b) :
    r a<r b := by
  induction p with
  | single h' => exact h _ _ h'
  | tail _ h' ih => exact ih.trans (h _ _ h')

theorem rank_acyclic {A : W→W→Prop} {r : W→ℕ}
    (h : ∀ a b,A a b → r a<r b) : ∀ v, ¬ Relation.TransGen A v v := by
  intro v hv
  exact (lt_irrefl _) (forward_rank_path h hv)

theorem out_reachable {adj : W→W→Prop} {r : W→ℕ} {s : W} {O : W→W→Prop}
    (h : OutCert adj r s O) (v : W) : Relation.ReflTransGen O s v := by
  generalize he : r v=n
  induction n using Nat.strong_induction_on generalizing v with
  | h n ih =>
    by_cases hv : v=s
    · subst v
      exact Relation.ReflTransGen.refl
    · obtain ⟨w,hw,_⟩ := h.2.2 v hv
      have hlt := (h.1 _ _ hw).2
      exact Relation.ReflTransGen.tail (ih (r w) (by omega) w rfl) hw

theorem in_reachable [Fintype W] {adj : W→W→Prop} {r : W→ℕ} {t : W} {I : W→W→Prop}
    (h : InCert adj r t I) (v : W) : Relation.ReflTransGen I v t := by
  let K := Finset.univ.sup r
  have hle (a : W) : r a≤K := Finset.le_sup (f:=r) (Finset.mem_univ a)
  generalize he : K-r v=n
  induction n using Nat.strong_induction_on generalizing v with
  | h n ih =>
    by_cases hv : v=t
    · subst v
      exact Relation.ReflTransGen.refl
    · obtain ⟨w,hw,_⟩ := h.2.2 v hv
      have hlt := (h.1 _ _ hw).2
      have hwle := hle w
      exact Relation.ReflTransGen.head hw (ih (K-r w) (by omega) w rfl)

theorem out_acyclic {adj : W→W→Prop} {r : W→ℕ} {s : W} {O : W→W→Prop}
    (h : OutCert adj r s O) : ∀ v, ¬Relation.TransGen O v v :=
  rank_acyclic (fun a b ha=>(h.1 a b ha).2)

theorem in_acyclic {adj : W→W→Prop} {r : W→ℕ} {t : W} {I : W→W→Prop}
    (h : InCert adj r t I) : ∀ v, ¬Relation.TransGen I v v :=
  rank_acyclic (fun a b ha=>(h.1 a b ha).2)

end Rooted

theorem lift_adj_symm (M : Mixed V E) (v w : LiftVertex V E) :
    LiftAdj M v w ↔ LiftAdj M w v := by
  cases v <;> cases w <;> try rfl
  exact ⟨adj_symm M,adj_symm M⟩

theorem lift_adj_irrefl (M : Mixed V E) (v : LiftVertex V E) : ¬LiftAdj M v v := by
  cases v
  case old a => exact fun h=>(adj_ne M h) rfl
  all_goals exact id

def LiftArc (M : Mixed V E) (r : LiftVertex V E→ℕ) (v w : LiftVertex V E) : Prop :=
  LiftAdj M v w ∧ r v<r w

theorem lift_orientation (M : Mixed V E) (s t : V) (r : LiftVertex V E→ℕ)
    (h : LiftOrderOK M s t r) (v w : LiftVertex V E) (ha : LiftAdj M v w) :
    (LiftArc M r v w ∧ ¬LiftArc M r w v) ∨
    (LiftArc M r w v ∧ ¬LiftArc M r v w) := by
  have hne := h.1 v w ha
  rcases lt_or_gt_of_ne hne with hl|hl
  · exact Or.inl ⟨⟨ha,hl⟩,fun h=>hl.not_gt h.2⟩
  · exact Or.inr ⟨⟨(lift_adj_symm M v w).mp ha,hl⟩,fun h=>hl.not_gt h.2⟩

theorem lift_fixed_respected (M : Mixed V E) (s t : V) (r : LiftVertex V E→ℕ)
    (h : LiftOrderOK M s t r) (hfix : ∀ v w,M.fixed v w → Adj M v w)
    (v w : LiftVertex V E) (hf : LiftFixed M s t v w) : LiftArc M r v w := by
  refine ⟨?_,h.2 v w hf⟩
  rcases hf with ⟨a,b,rfl,rfl,hf⟩|⟨_,ha⟩|⟨_,ha⟩
  · exact hfix a b hf
  · exact ha
  · exact ha

theorem lift_arc_acyclic (M : Mixed V E) (r : LiftVertex V E→ℕ) :
    ∀ v, ¬Relation.TransGen (LiftArc M r) v v :=
  rank_acyclic (fun _ _ h=>h.2)

theorem root_forced_out (M : Mixed V E) (s t : V) (r : LiftVertex V E→ℕ)
    (h : LiftOrderOK M s t r) (O : LiftVertex V E→LiftVertex V E→Prop)
    (S : LiftVertex V E) (ho : OutCert (LiftAdj M) r S O) : S=old s := by
  by_contra hn
  obtain ⟨a,ha,hr⟩ := predecessor_exists ho (v:=old s) (fun he=>hn he.symm)
  have hfixed : LiftFixed M s t (old s) a := Or.inr (Or.inl ⟨rfl,(lift_adj_symm M a (old s)).mp ha⟩)
  exact hr.not_gt (h.2 _ _ hfixed)

theorem root_forced_in (M : Mixed V E) (s t : V) (r : LiftVertex V E→ℕ)
    (h : LiftOrderOK M s t r) (I : LiftVertex V E→LiftVertex V E→Prop)
    (T : LiftVertex V E) (hi : InCert (LiftAdj M) r T I) : T=old t := by
  by_contra hn
  obtain ⟨a,ha,hr⟩ := successor_exists hi (v:=old t) (fun he=>hn he.symm)
  have hfixed : LiftFixed M s t a (old t) := Or.inr (Or.inr ⟨rfl,(lift_adj_symm M (old t) a).mp ha⟩)
  exact hr.not_gt (h.2 _ _ hfixed)

theorem K4_lift_unprescribed_equivalence (M : Mixed V E) (s t : V) (hroot : RootArcs M s t) :
    (∃ r, Bipolar M s t r) ↔
    (∃ r O I S T, LiftOrderOK M s t r ∧ OutCert (LiftAdj M) r S O ∧
      InCert (LiftAdj M) r T I ∧ ∀ a b, ¬(O a b ∧ I a b)) := by
  constructor
  · rintro ⟨r,h⟩
    exact ⟨liftRank M r,liftOut M s t r h,liftIn M s t r h,old s,old t,
      lift_forward M s t r hroot h⟩
  · rintro ⟨r,O,I,S,T,h,ho,hi,hd⟩
    have hs := root_forced_out M s t r h O S ho
    have ht := root_forced_in M s t r h I T hi
    rw [hs] at ho
    rw [ht] at hi
    exact ⟨r∘old,lift_reverse M s t r O I ⟨h,ho,hi,hd⟩⟩
open Classical in
def initialLiftRank (M : Mixed V E) (s : V) (r : V→ℕ) : LiftVertex V E→ℕ :=
  fun v => match v with
  | old a => 3*r a+3
  | p e | q e => if Endpoint M e s then 3*r s+4 else 0

open Classical in
theorem initial_private_to_t (M : Mixed V E) (s t : V) (hst : s≠t) (r : V→ℕ)
    (hroot : RootArcs M s t) (h : ∀ a b,M.fixed a b → r a<r b)
    (e : E) (ht : Endpoint M e t) :
    (if Endpoint M e s then 3*r s+4 else 0)<3*r t+3 := by
  split_ifs with hs
  · have he := endpoint_adj M hs ht hst
    have hr := h s t (hroot.1 _ he)
    omega
  · omega

theorem initial_lift_rank_valid (M : Mixed V E) (s t : V) (hst : s≠t) (r : V→ℕ)
    (hroot : RootArcs M s t) (h : ∀ a b,M.fixed a b → r a<r b) :
    ∀ a b, LiftFixed M s t a b → initialLiftRank M s r a < initialLiftRank M s r b := by
  classical
  intro a b hf
  rcases hf with ⟨v,w,rfl,rfl,hw⟩|⟨rfl,ha⟩|⟨rfl,ha⟩
  · have hh := h v w hw
    simp [initialLiftRank]
    omega
  · cases b with
    | old v =>
      have hh := h s v (hroot.1 _ ha)
      simp [initialLiftRank]
      omega
    | p e => change Endpoint M e s at ha; simp [initialLiftRank,ha]
    | q e => change Endpoint M e s at ha; simp [initialLiftRank,ha]
  · cases a with
    | old v =>
      have hh := h v t (hroot.2 _ ha)
      simp [initialLiftRank]
      omega
    | p e =>
      change Endpoint M e t at ha
      exact initial_private_to_t M s t hst r hroot h e ha
    | q e =>
      change Endpoint M e t at ha
      exact initial_private_to_t M s t hst r hroot h e ha

theorem initial_lift_acyclic (M : Mixed V E) (s t : V) (hst : s≠t) (r : V→ℕ)
    (hroot : RootArcs M s t) (h : ∀ a b,M.fixed a b → r a<r b) :
    ∀ v, ¬Relation.TransGen (LiftFixed M s t) v v :=
  rank_acyclic (initial_lift_rank_valid M s t hst r hroot h)

def liftVertexEquiv : LiftVertex V E ≃ V ⊕ E ⊕ E where
  toFun
    | old v => Sum.inl v
    | p e => Sum.inr (Sum.inl e)
    | q e => Sum.inr (Sum.inr e)
  invFun
    | Sum.inl v => old v
    | Sum.inr (Sum.inl e) => p e
    | Sum.inr (Sum.inr e) => q e
  left_inv := by intro v; cases v <;> rfl
  right_inv := by intro v; rcases v with v|e|e <;> rfl

instance [Fintype V] [Fintype E] : Fintype (LiftVertex V E) :=
  Fintype.ofEquiv (V ⊕ E ⊕ E) liftVertexEquiv.symm

theorem lift_vertex_count [Fintype V] [Fintype E] :
    Fintype.card (LiftVertex V E)=Fintype.card V+2*Fintype.card E := by
  rw [Fintype.card_congr liftVertexEquiv]
  simp
  omega

theorem forward_branches_reachable [Fintype V] [Fintype E] (M : Mixed V E) (s t : V) (r : V→ℕ)
    (h : Bipolar M s t r) :
    (∀ v, Relation.ReflTransGen (liftOut M s t r h) (old s) v) ∧
    (∀ v, Relation.ReflTransGen (liftIn M s t r h) v (old t)) :=
  ⟨out_reachable (liftOut_valid M s t r h),in_reachable (liftIn_valid M s t r h)⟩
end MixedBranching

#print axioms MixedBranching.adj_symm
#print axioms MixedBranching.adj_ne
#print axioms MixedBranching.endpoint_adj
#print axioms MixedBranching.sorted_endpoints
#print axioms MixedBranching.sorted_adj
#print axioms MixedBranching.sorted_lt
#print axioms MixedBranching.sorted_edge_exists
#print axioms MixedBranching.local_ranks
#print axioms MixedBranching.lift_order_valid
#print axioms MixedBranching.incoming_edge
#print axioms MixedBranching.outgoing_edge
#print axioms MixedBranching.predEdge_hi
#print axioms MixedBranching.succEdge_lo
#print axioms MixedBranching.liftOut_valid
#print axioms MixedBranching.liftIn_valid
#print axioms MixedBranching.lift_forward
#print axioms MixedBranching.predecessor_exists
#print axioms MixedBranching.successor_exists
#print axioms MixedBranching.earlier_endpoint_from_private
#print axioms MixedBranching.later_endpoint_from_private
#print axioms MixedBranching.restricted_incoming
#print axioms MixedBranching.restricted_outgoing
#print axioms MixedBranching.lift_reverse
#print axioms MixedBranching.K4_lift_equivalence
#print axioms MixedBranching.forward_rank_path
#print axioms MixedBranching.rank_acyclic
#print axioms MixedBranching.out_reachable
#print axioms MixedBranching.in_reachable
#print axioms MixedBranching.out_acyclic
#print axioms MixedBranching.in_acyclic
#print axioms MixedBranching.lift_adj_symm
#print axioms MixedBranching.lift_adj_irrefl
#print axioms MixedBranching.lift_orientation
#print axioms MixedBranching.lift_fixed_respected
#print axioms MixedBranching.lift_arc_acyclic
#print axioms MixedBranching.root_forced_out
#print axioms MixedBranching.root_forced_in
#print axioms MixedBranching.K4_lift_unprescribed_equivalence
#print axioms MixedBranching.initial_private_to_t
#print axioms MixedBranching.initial_lift_rank_valid
#print axioms MixedBranching.initial_lift_acyclic
#print axioms MixedBranching.lift_vertex_count
#print axioms MixedBranching.forward_branches_reachable
