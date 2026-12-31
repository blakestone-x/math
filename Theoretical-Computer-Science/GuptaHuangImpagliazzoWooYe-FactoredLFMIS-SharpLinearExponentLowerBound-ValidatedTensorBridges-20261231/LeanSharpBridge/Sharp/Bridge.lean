import Sharp.ValidatorGreedy
namespace Sharp
universe u v w z
variable {Pos : Type u} {S : Type v} {D : Type w} {V : Type z}
structure Proposal (Pos : Type u) (S : Type v) (D : Type w) where
  current : Pos
  proposed : Pos
  direction : D
  state : S
abbrev Cand (Pos : Type u) (S : Type v) := Pos × S
def predecessor (q : Proposal Pos S D) : Cand Pos S := (q.proposed,q.state)
def validProposal (pred : D → Pos → Option Pos) (q : Proposal Pos S D) : Prop :=
  pred q.direction q.current = some q.proposed
inductive Node (Pos : Type u) (S : Type v) (D : Type w) (V : Type z) where
  | cand : Cand Pos S → Node Pos S D V
  | first : Proposal Pos S D → Node Pos S D V
  | second : Proposal Pos S D → Node Pos S D V
  | validator : V → Node Pos S D V
inductive BridgeEdge (J : D → S → S → Prop) (block : Proposal Pos S D → V) (valEdge : V→V→Prop) :
    Node Pos S D V → Node Pos S D V → Prop
  | clique (p : Pos) (x y : S) (h : x≠y) : BridgeEdge J block valEdge (.cand (p,x)) (.cand (p,y))
  | input (q : Proposal Pos S D) : BridgeEdge J block valEdge (.first q) (.cand (predecessor q))
  | inverter (q : Proposal Pos S D) : BridgeEdge J block valEdge (.second q) (.first q)
  | output (q : Proposal Pos S D) (y : S) (h : J q.direction q.state y) :
      BridgeEdge J block valEdge (.second q) (.cand (q.current,y))
  | block1 (q : Proposal Pos S D) : BridgeEdge J block valEdge (.first q) (.validator (block q))
  | block2 (q : Proposal Pos S D) : BridgeEdge J block valEdge (.second q) (.validator (block q))
  | internal (u v : V) (h : valEdge u v) : BridgeEdge J block valEdge (.validator u) (.validator v)
def Greedy {X : Type*} (lt edge : X→X→Prop) (sel : X→Prop) : Prop :=
  ∀ v, sel v ↔ ¬∃ w, lt w v ∧ (edge v w ∨ edge w v) ∧ sel w
structure OrderConditions (pred : D→Pos→Option Pos)
    (block : Proposal Pos S D→V)
    (lt : Node Pos S D V→Node Pos S D V→Prop) (clt : Cand Pos S→Cand Pos S→Prop) : Prop where
  asymm : ∀ {x y}, lt x y → ¬lt y x
  candidateOrder : ∀ a b, lt (.cand a) (.cand b) ↔ clt a b
  validInput : ∀ q, validProposal pred q → lt (.cand (predecessor q)) (.first q)
  inverter : ∀ q, lt (.first q) (.second q)
  output : ∀ q y, lt (.second q) (.cand (q.current,y))
  block1 : ∀ q, lt (.validator (block q)) (.first q)
  block2 : ∀ q, lt (.validator (block q)) (.second q)
  predEarlier : ∀ q y, validProposal pred q → clt (predecessor q) (q.current,y)
variable (pred : D→Pos→Option Pos) (J : D→S→S→Prop)
  (block : Proposal Pos S D→V) (valEdge : V→V→Prop)
  (lt : Node Pos S D V→Node Pos S D V→Prop) (clt : Cand Pos S→Cand Pos S→Prop)
  (sel : Node Pos S D V→Prop)
theorem invalid_first (h : Greedy lt (BridgeEdge J block valEdge) sel)
    (ho : OrderConditions pred block lt clt) (hb : ∀ q, sel (.validator (block q)) ↔ ¬validProposal pred q)
    (q : Proposal Pos S D) (hn : ¬validProposal pred q) : ¬sel (.first q) := by
  intro hs
  exact (h _).1 hs ⟨.validator (block q),ho.block1 q,Or.inl (.block1 q),(hb q).2 hn⟩
theorem invalid_second (h : Greedy lt (BridgeEdge J block valEdge) sel)
    (ho : OrderConditions pred block lt clt) (hb : ∀ q, sel (.validator (block q)) ↔ ¬validProposal pred q)
    (q : Proposal Pos S D) (hn : ¬validProposal pred q) : ¬sel (.second q) := by
  intro hs
  exact (h _).1 hs ⟨.validator (block q),ho.block2 q,Or.inl (.block2 q),(hb q).2 hn⟩
theorem valid_first (h : Greedy lt (BridgeEdge J block valEdge) sel)
    (ho : OrderConditions pred block lt clt) (hb : ∀ q, sel (.validator (block q)) ↔ ¬validProposal pred q)
    (q : Proposal Pos S D) (hv : validProposal pred q) :
    sel (.first q) ↔ ¬sel (.cand (predecessor q)) := by
  rw [h]
  constructor
  · intro hn hp
    exact hn ⟨.cand (predecessor q),ho.validInput q hv,Or.inl (.input q),hp⟩
  · intro hn
    rintro ⟨w,he,hw,hs⟩
    rcases hw with hw | hw
    · cases hw with
      | input => exact hn hs
      | block1 => exact (hb q).1 hs hv
    · cases hw with
      | inverter => exact ho.asymm (ho.inverter q) he
theorem valid_second (h : Greedy lt (BridgeEdge J block valEdge) sel)
    (ho : OrderConditions pred block lt clt) (hb : ∀ q, sel (.validator (block q)) ↔ ¬validProposal pred q)
    (q : Proposal Pos S D) (hv : validProposal pred q) :
    sel (.second q) ↔ sel (.cand (predecessor q)) := by
  have hn : sel (.second q) ↔ ¬sel (.first q) := by
    rw [h]
    constructor
    · intro hn hp
      exact hn ⟨.first q,ho.inverter q,Or.inl (.inverter q),hp⟩
    · intro hn
      rintro ⟨w,he,hw,hs⟩
      rcases hw with hw | hw
      · cases hw with
        | inverter => exact hn hs
        | output => exact ho.asymm (ho.output q _) he
        | block2 => exact (hb q).1 hs hv
      · cases hw
  rw [hn,valid_first pred J block valEdge lt clt sel h ho hb q hv,not_not]
def logicalEdge (pred : D→Pos→Option Pos) (J : D→S→S→Prop) (a b : Cand Pos S) : Prop :=
  (a.1=b.1 ∧ a.2≠b.2) ∨ ∃ d, pred d b.1=some a.1 ∧ J d a.2 b.2
theorem logical_pred_before (ho : OrderConditions pred block lt clt)
    (a b : Cand Pos S) (d : D) (hp : pred d b.1=some a.1) : clt a b := by
  let q : Proposal Pos S D := ⟨b.1,a.1,d,a.2⟩
  exact ho.predEarlier q b.2 hp
theorem candidate_blockers (h : Greedy lt (BridgeEdge J block valEdge) sel)
    (ho : OrderConditions pred block lt clt) (hb : ∀ q, sel (.validator (block q)) ↔ ¬validProposal pred q)
    (c : Cand Pos S) :
    (∃ w, lt w (.cand c) ∧ (BridgeEdge J block valEdge (.cand c) w ∨ BridgeEdge J block valEdge w (.cand c)) ∧ sel w) ↔
    ∃ a, clt a c ∧ (logicalEdge pred J c a ∨ logicalEdge pred J a c) ∧ sel (.cand a) := by
  constructor
  · rintro ⟨w,he,hw,hs⟩
    rcases hw with hw | hw
    · cases hw with
      | clique p x y hne =>
        exact ⟨(p,y),(ho.candidateOrder _ _).1 he,Or.inl (Or.inl ⟨rfl,hne⟩),hs⟩
    · cases hw with
      | clique p x y hne =>
        exact ⟨(p,x),(ho.candidateOrder _ _).1 he,Or.inr (Or.inl ⟨rfl,hne⟩),hs⟩
      | input q =>
        classical
        by_cases hv : validProposal pred q
        · exact False.elim (ho.asymm (ho.validInput q hv) he)
        · exact False.elim (invalid_first pred J block valEdge lt clt sel h ho hb q hv hs)
      | output q y hj =>
        classical
        by_cases hv : validProposal pred q
        · exact ⟨predecessor q,ho.predEarlier q y hv,
            Or.inr (Or.inr ⟨q.direction,hv,hj⟩), (valid_second pred J block valEdge lt clt sel h ho hb q hv).1 hs⟩
        · exact False.elim (invalid_second pred J block valEdge lt clt sel h ho hb q hv hs)
  · rintro ⟨a,he,ha,hs⟩
    have hf := (ho.candidateOrder a c).2 he
    rcases ha with (hc | ⟨d,hp,hj⟩) | (hc | ⟨d,hp,hj⟩)
    · obtain ⟨hpos,hne⟩ := hc
      rcases a with ⟨p,x⟩; rcases c with ⟨p',y⟩
      dsimp at hpos hne
      subst p'
      exact ⟨.cand (p,x),hf,Or.inl (.clique p y x hne),hs⟩
    · exact False.elim (ho.asymm ((ho.candidateOrder c a).2
        (logical_pred_before pred block lt clt ho c a d hp)) hf)
    · obtain ⟨hpos,hne⟩ := hc
      rcases a with ⟨p,x⟩; rcases c with ⟨p',y⟩
      dsimp at hpos hne
      subst p'
      exact ⟨.cand (p,x),hf,Or.inr (.clique p x y hne),hs⟩
    · let q : Proposal Pos S D := ⟨c.1,a.1,d,a.2⟩
      have hv : validProposal pred q := hp
      exact ⟨.second q, ho.output q c.2,Or.inr (.output q c.2 hj),
        (valid_second pred J block valEdge lt clt sel h ho hb q hv).2 hs⟩
theorem restricted_is_greedy (h : Greedy lt (BridgeEdge J block valEdge) sel)
    (ho : OrderConditions pred block lt clt) (hb : ∀ q, sel (.validator (block q)) ↔ ¬validProposal pred q) :
    Greedy clt (logicalEdge pred J) (fun c => sel (.cand c)) := by
  intro c
  dsimp only
  rw [h (.cand c),candidate_blockers pred J block valEdge lt clt sel h ho hb c]
theorem greedy_unique {X : Type*} (lt edge : X→X→Prop) (hwf : WellFounded lt)
    (s t : X→Prop) (hs : Greedy lt edge s) (ht : Greedy lt edge t) : ∀ x, s x ↔ t x := by
  intro x
  induction x using hwf.induction with
  | h x ih =>
    rw [hs x,ht x]
    constructor <;> intro hn <;> rintro ⟨y,hy,he,hsel⟩
    · exact hn ⟨y,hy,he,(ih y hy).2 hsel⟩
    · exact hn ⟨y,hy,he,(ih y hy).1 hsel⟩
theorem exact_bridge_simulation (h : Greedy lt (BridgeEdge J block valEdge) sel)
    (ho : OrderConditions pred block lt clt) (hb : ∀ q, sel (.validator (block q)) ↔ ¬validProposal pred q)
    (hwf : WellFounded clt) (original : Cand Pos S→Prop) (horig : Greedy clt (logicalEdge pred J) original) :
    ∀ c, sel (.cand c) ↔ original c :=
  greedy_unique clt (logicalEdge pred J) hwf _ original
    (restricted_is_greedy pred J block valEdge lt clt sel h ho hb) horig
end Sharp

#print axioms Sharp.Proposal
#print axioms Sharp.Cand
#print axioms Sharp.predecessor
#print axioms Sharp.validProposal
#print axioms Sharp.Node
#print axioms Sharp.BridgeEdge
#print axioms Sharp.Greedy
#print axioms Sharp.OrderConditions
#print axioms Sharp.invalid_first
#print axioms Sharp.invalid_second
#print axioms Sharp.valid_first
#print axioms Sharp.valid_second
#print axioms Sharp.logicalEdge
#print axioms Sharp.logical_pred_before
#print axioms Sharp.candidate_blockers
#print axioms Sharp.restricted_is_greedy
#print axioms Sharp.greedy_unique
#print axioms Sharp.exact_bridge_simulation
