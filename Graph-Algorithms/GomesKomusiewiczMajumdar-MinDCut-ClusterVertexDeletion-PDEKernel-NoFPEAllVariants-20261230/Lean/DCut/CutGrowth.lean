import Mathlib.Tactic
namespace CutGrowth
set_option maxHeartbeats 0
inductive V (r t : Nat)
| x : Fin r → V r t
| y : Fin r → V r t
| a : Fin r → Fin t → V r t
| b : Fin r → Fin t → V r t
deriving DecidableEq, Fintype

def adj {r t : Nat} : V r t → V r t → Prop
| .x i,.x j => i≠j
| .y i,.y j => i≠j
| .x i,.a j _ => i=j
| .a j _,.x i => i=j
| .y i,.b j _ => i=j
| .b j _,.y i => i=j
| .a i j,.b k l => i=k ∧ j=l
| .b k l,.a i j => i=k ∧ j=l
| _,_ => False
theorem adj_symm {r t : Nat} : Symmetric (adj (r:=r) (t:=t)) := by
  intro u v h
  cases u <;> cases v <;> simp_all [adj,eq_comm]
theorem adj_irrefl {r t : Nat} : Std.Irrefl (adj (r:=r) (t:=t)) := by
  constructor
  intro u
  cases u <;> simp [adj]
structure SimpleGraph (α : Type*) where
  Adj : α→α→Prop
  symm : Symmetric Adj
  loopless : Std.Irrefl Adj
def graph (r t : Nat) : SimpleGraph (V r t) where
  Adj := adj
  symm := adj_symm
  loopless := adj_irrefl
def label {r t : Nat} (sel : Fin r → Fin t) : V r t → Bool
| .x _ => false
| .y _ => true
| .a _ _ => false
| .b i j => decide (j≠sel i)
def crosses {α : Type*} (G : SimpleGraph α) (c : α→Bool) (u v : α) : Prop := G.Adj u v ∧ c u≠c v
theorem cross_symm {α : Type*} (G : SimpleGraph α) (c : α→Bool) : Symmetric (crosses G c) := by
  intro u v h
  exact ⟨G.symm h.1,Ne.symm h.2⟩
def nontrivial {α : Type*} (c : α→Bool) : Prop := ∃ u v,c u≠c v
def OneCut {α : Type*} (G : SimpleGraph α) (c : α→Bool) : Prop :=
  nontrivial c ∧ ∀ u v w,crosses G c u v→crosses G c u w→v=w
def CutSub {α : Type*} (G : SimpleGraph α) (c d : α→Bool) : Prop :=
  ∀ u v,crosses G c u v→crosses G d u v
def minOneCut {α : Type*} (G : SimpleGraph α) (c : α→Bool) : Prop :=
  OneCut G c ∧ ∀ d,OneCut G d→CutSub G d c→CutSub G c d
theorem no_new_cross_equal {α : Type*} (G : SimpleGraph α) (c d : α→Bool)
    (h : CutSub G d c) {u v : α} (ha : G.Adj u v) (he : c u=c v) : d u=d v := by
  by_contra hn
  exact (h u v ⟨ha,hn⟩).2 he
theorem label_oneCut {r t : Nat} (hr : 0<r) (sel : Fin r→Fin t) :
    OneCut (graph r t) (label sel) := by
  constructor
  · exact ⟨V.x ⟨0,hr⟩,V.y ⟨0,hr⟩,by simp [label]⟩
  · intro u v w hv hw
    cases u <;> cases v <;> cases w <;> simp_all [crosses,graph,adj,label]
theorem label_minimal {r t : Nat} (hr : 0<r) (sel : Fin r→Fin t) :
    minOneCut (graph r t) (label sel) := by
  refine ⟨label_oneCut hr sel,?_⟩
  intro d hd hsub
  let i0 : Fin r := ⟨0,hr⟩
  let L := d (.x i0)
  let R := d (.y i0)
  have hx (i : Fin r) : d (.x i)=L := by
    by_cases h:i=i0
    · subst i; rfl
    · exact no_new_cross_equal (graph r t) (label sel) d hsub h rfl
  have hy (i : Fin r) : d (.y i)=R := by
    by_cases h:i=i0
    · subst i; rfl
    · exact no_new_cross_equal (graph r t) (label sel) d hsub h rfl
  have ha (i : Fin r) (j : Fin t) : d (.a i j)=L :=
    (no_new_cross_equal (graph r t) (label sel) d hsub (u:=V.a i j) (v:=V.x i) (show i=i from rfl) rfl).trans (hx i)
  have hb (i : Fin r) (j : Fin t) : d (.b i j)=if j=sel i then L else R := by
    by_cases h:j=sel i
    · rw [if_pos h]
      exact (no_new_cross_equal (graph r t) (label sel) d hsub (u:=V.b i j) (v:=V.a i j)
        (show i=i ∧ j=j from ⟨rfl,rfl⟩) (by simp [label,h])).trans (ha i j)
    · rw [if_neg h]
      exact (no_new_cross_equal (graph r t) (label sel) d hsub (u:=V.b i j) (v:=V.y i) (show i=i from rfl) (by simp [label,h])).trans (hy i)
  have hall (u : V r t) : d u=if label sel u then R else L := by
    cases u <;> simp [label,hx,hy,ha,hb]
  have hne : L≠R := by
    intro h
    obtain ⟨u,v,huv⟩ := hd.1
    apply huv
    simp [hall,h]
  intro u v huv
  refine ⟨huv.1,?_⟩
  rw [hall,hall]
  have h := huv.2
  cases h1:label sel u <;> cases h2:label sel v <;> simp_all [Ne.symm hne]
open Classical in
noncomputable def crossDegree {α : Type*} [Fintype α] (G : SimpleGraph α) (c : α→Bool) (u : α) : Nat :=
  (Finset.univ.filter (fun v=>crosses G c u v)).card
def DCut {α : Type*} [Fintype α] (G : SimpleGraph α) (d : Nat) (c : α→Bool) : Prop :=
  nontrivial c ∧ ∀ u,crossDegree G c u≤d
def MinDCut {α : Type*} [Fintype α] (G : SimpleGraph α) (d : Nat) (c : α→Bool) : Prop :=
  DCut G d c ∧ ∀ b,DCut G d b→CutSub G b c→CutSub G c b
theorem oneCut_DCut {α : Type*} [Fintype α] (G : SimpleGraph α) {d : Nat} (hd : 1≤d)
    (c : α→Bool) (h : OneCut G c) : DCut G d c := by
  classical
  refine ⟨h.1,?_⟩
  intro u
  apply le_trans _ hd
  unfold crossDegree
  rw [Finset.card_le_one]
  intro v hv w hw
  exact h.2 u v w (Finset.mem_filter.mp hv).2 (Finset.mem_filter.mp hw).2
theorem label_bond {r t : Nat} (hr : 0<r) (sel : Fin r→Fin t) (d : V r t→Bool)
    (hd : nontrivial d) (hsub : CutSub (graph r t) d (label sel)) : CutSub (graph r t) (label sel) d := by
  let i0 : Fin r := ⟨0,hr⟩
  let L := d (.x i0)
  let R := d (.y i0)
  have hx (i : Fin r) : d (.x i)=L := by
    by_cases h:i=i0
    · subst i; rfl
    · exact no_new_cross_equal (graph r t) (label sel) d hsub h rfl
  have hy (i : Fin r) : d (.y i)=R := by
    by_cases h:i=i0
    · subst i; rfl
    · exact no_new_cross_equal (graph r t) (label sel) d hsub h rfl
  have ha (i : Fin r) (j : Fin t) : d (.a i j)=L :=
    (no_new_cross_equal (graph r t) (label sel) d hsub (u:=V.a i j) (v:=V.x i) (show i=i from rfl) rfl).trans (hx i)
  have hb (i : Fin r) (j : Fin t) : d (.b i j)=if j=sel i then L else R := by
    by_cases h:j=sel i
    · rw [if_pos h]
      exact (no_new_cross_equal (graph r t) (label sel) d hsub (u:=V.b i j) (v:=V.a i j)
        (show i=i ∧ j=j from ⟨rfl,rfl⟩) (by simp [label,h])).trans (ha i j)
    · rw [if_neg h]
      exact (no_new_cross_equal (graph r t) (label sel) d hsub (u:=V.b i j) (v:=V.y i) (show i=i from rfl) (by simp [label,h])).trans (hy i)
  have hall (u : V r t) : d u=if label sel u then R else L := by
    cases u <;> simp [label,hx,hy,ha,hb]
  have hne : L≠R := by
    intro h
    obtain ⟨u,v,huv⟩ := hd
    apply huv
    simp [hall,h]
  intro u v huv
  refine ⟨huv.1,?_⟩
  rw [hall,hall]
  have h := huv.2
  cases h1:label sel u <;> cases h2:label sel v <;> simp_all [Ne.symm hne]
theorem label_minDCut {r t d : Nat} (hr : 0<r) (hd : 1≤d) (sel : Fin r→Fin t) :
    MinDCut (graph r t) d (label sel) :=
  ⟨oneCut_DCut _ hd _ (label_oneCut hr sel),fun b hb hsub=>label_bond hr sel b hb.1 hsub⟩
def cutEdges {α : Type*} (G : SimpleGraph α) (c : α→Bool) : Set (α×α) :=
  {uv | crosses G c uv.1 uv.2}
theorem cutEdges_inj {r t : Nat} : Function.Injective (fun sel:Fin r→Fin t=>cutEdges (graph r t) (label sel)) := by
  intro sel sel' h
  funext i
  have hm : (V.y i,V.b i (sel i))∈cutEdges (graph r t) (label sel) := by simp [cutEdges,crosses,graph,adj,label]
  change cutEdges (graph r t) (label sel)=cutEdges (graph r t) (label sel') at h
  rw [h] at hm
  simpa [cutEdges,crosses,graph,adj,label] using hm
theorem count_min_family {r t d : Nat} (hr : 0<r) (hd : 1≤d) :
    ∃ F : Finset (Set (V r t×V r t)),F.card=t^r ∧ ∀ E∈F,∃ c,MinDCut (graph r t) d c ∧ E=cutEdges (graph r t) c := by
  classical
  let f : (Fin r→Fin t) ↪ Set (V r t×V r t) := ⟨_,cutEdges_inj⟩
  refine ⟨Finset.univ.map f,by simp,?_⟩
  intro E he
  obtain ⟨s,hs,rfl⟩ := Finset.mem_map.mp he
  exact ⟨label s,label_minDCut hr hd s,rfl⟩
theorem vertex_count (r t : Nat) : Fintype.card (V r t)=2*r*(t+1) := by
  let e : V r t ≃ Fin r ⊕ Fin r ⊕ (Fin r×Fin t) ⊕ (Fin r×Fin t) :=
    { toFun := fun u=>match u with
        | .x i=>.inl i
        | .y i=>.inr (.inl i)
        | .a i j=>.inr (.inr (.inl (i,j)))
        | .b i j=>.inr (.inr (.inr (i,j)))
      invFun := fun u=>match u with
        | .inl i=>.x i
        | .inr (.inl i)=>.y i
        | .inr (.inr (.inl (i,j)))=>.a i j
        | .inr (.inr (.inr (i,j)))=>.b i j
      left_inv := by intro u; cases u <;> rfl
      right_inv := by rintro (i|i|⟨i,j⟩|⟨i,j⟩) <;> rfl }
  rw [Fintype.card_congr e]
  simp
  ring
abbrev W (r t : Nat) := V r t ⊕ Fin r
def maxAdj {r t : Nat} : W r t→W r t→Prop
| .inl u,.inl v=>adj u v
| .inl (.x i),.inr j=>i=j
| .inr j,.inl (.x i)=>i=j
| _,_=>False
def maxGraph (r t : Nat) : SimpleGraph (W r t) where
  Adj := maxAdj
  symm := by
    intro u v h
    cases u <;> cases v
    · exact adj_symm h
    · rename_i u j
      cases u <;> simp_all [maxAdj]
    · rename_i i v
      cases v <;> simp_all [maxAdj]
    · exact h
  loopless := by
    constructor
    intro u
    cases u
    · exact adj_irrefl.irrefl _
    · simp [maxAdj]
def maxLabel {r t : Nat} (s : Fin r→Fin t) : W r t→Bool
| .inl u=>label s u
| .inr _=>true
def unsat {r t : Nat} (s : Fin r→Fin t) : W r t→Prop
| .inl (.a i j)=>j=s i
| _=>False
theorem max_label_oneCut {r t : Nat} (hr : 0<r) (s : Fin r→Fin t) : OneCut (maxGraph r t) (maxLabel s) := by
  constructor
  · exact ⟨Sum.inl (V.x ⟨0,hr⟩),Sum.inr ⟨0,hr⟩,by simp [maxLabel,label]⟩
  · intro u v w hv hw
    rcases u with u|u <;> rcases v with v|v <;> rcases w with w|w
    all_goals try cases u
    all_goals try cases v
    all_goals try cases w
    all_goals simp_all [crosses,maxGraph,maxAdj,maxLabel,label,adj]
theorem unsat_no_cross {r t : Nat} (s : Fin r→Fin t) {u : W r t} (hu : unsat s u) :
    ∀ v,¬crosses (maxGraph r t) (maxLabel s) u v := by
  intro v
  rcases u with u|u <;> rcases v with v|v
  all_goals try cases u
  all_goals try cases v
  all_goals simp_all [unsat,crosses,maxGraph,maxAdj,maxLabel,label,adj]
theorem saturated_cross {r t : Nat} (s : Fin r→Fin t) (u : W r t) (hu : ¬unsat s u) :
    ∃ v,crosses (maxGraph r t) (maxLabel s) u v := by
  rcases u with u|i
  · cases u with
    | x i => exact ⟨Sum.inr i,by simp [crosses,maxGraph,maxAdj,maxLabel,label]⟩
    | y i => exact ⟨Sum.inl (.b i (s i)),by simp [crosses,maxGraph,maxAdj,maxLabel,label,adj]⟩
    | a i j => exact ⟨Sum.inl (.b i j),by simpa [crosses,maxGraph,maxAdj,maxLabel,label,adj,unsat] using hu⟩
    | b i j =>
      by_cases h:j=s i
      · exact ⟨Sum.inl (.y i),by simp [crosses,maxGraph,maxAdj,maxLabel,label,adj,h]⟩
      · exact ⟨Sum.inl (.a i j),by simp [crosses,maxGraph,maxAdj,maxLabel,label,adj,h]⟩
  · exact ⟨Sum.inl (.x i),by simp [crosses,maxGraph,maxAdj,maxLabel,label]⟩
theorem unsat_independent {r t : Nat} (s : Fin r→Fin t) {u v : W r t}
    (hu : unsat s u) (hv : unsat s v) : ¬(maxGraph r t).Adj u v := by
  rcases u with u|u <;> rcases v with v|v
  all_goals try cases u
  all_goals try cases v
  all_goals simp_all [unsat,maxGraph,maxAdj,adj]
theorem unsat_neighbor {r t : Nat} (s : Fin r→Fin t) {u : W r t} (hu : unsat s u) :
    ∃ v,¬unsat s v ∧ (maxGraph r t).Adj u v := by
  rcases u with u|u
  · cases u <;> simp [unsat] at hu
    rename_i i j
    exact ⟨Sum.inl (.x i),by simp [unsat,maxGraph,maxAdj,adj]⟩
  · contradiction
def blowup {α : Type*} (G : SimpleGraph α) (d : Nat) : SimpleGraph (α×Fin d) where
  Adj u v := G.Adj u.1 v.1 ∨ (u.1=v.1 ∧ u.2≠v.2)
  symm := by
    intro u v h
    rcases h with h|⟨h1,h2⟩
    · exact Or.inl (G.symm h)
    · exact Or.inr ⟨h1.symm,h2.symm⟩
  loopless := by
    constructor
    intro u h
    rcases h with h|h
    · exact G.loopless.irrefl _ h
    · exact h.2 rfl
def liftLabel {α : Type*} (d : Nat) (c : α→Bool) : α×Fin d→Bool := fun u=>c u.1
theorem lift_cross {α : Type*} (G : SimpleGraph α) (d : Nat) (c : α→Bool) (u v : α×Fin d) :
    crosses (blowup G d) (liftLabel d c) u v ↔ crosses G c u.1 v.1 := by
  constructor
  · rintro ⟨h|⟨h1,h2⟩,h3⟩
    · exact ⟨h,h3⟩
    · exact False.elim (h3 (congrArg c h1))
  · exact fun h=>⟨Or.inl h.1,h.2⟩
theorem lift_degree {α : Type*} [Fintype α] (G : SimpleGraph α) (d : Nat) (c : α→Bool) (u : α×Fin d) :
    crossDegree (blowup G d) (liftLabel d c) u=crossDegree G c u.1*d := by
  classical
  unfold crossDegree
  have h : Finset.univ.filter (fun v=>crosses (blowup G d) (liftLabel d c) u v)=
      (Finset.univ.filter (fun v=>crosses G c u.1 v))×ˢ(Finset.univ : Finset (Fin d)) := by
    ext v
    simp [lift_cross]
  rw [h,Finset.card_product]
  simp
theorem saturated_degree_eq {α : Type*} [Fintype α] (G : SimpleGraph α) (c : α→Bool)
    (h : OneCut G c) {u v : α} (hv : crosses G c u v) : crossDegree G c u=1 := by
  classical
  unfold crossDegree
  have he : Finset.univ.filter (fun w=>crosses G c u w)={v} := by
    ext w
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_singleton]
    exact ⟨fun hw=>h.2 u w v hw hv,fun he=>he.symm ▸ hv⟩
  rw [he,Finset.card_singleton]
theorem lift_oneCut_DCut {α : Type*} [Fintype α] (G : SimpleGraph α) (c : α→Bool) {d : Nat}
    (hd : 0<d) (h : OneCut G c) : DCut (blowup G d) d (liftLabel d c) := by
  constructor
  · obtain ⟨u,v,he⟩ := h.1
    exact ⟨(u,⟨0,hd⟩),(v,⟨0,hd⟩),he⟩
  · intro u
    rw [lift_degree]
    have hh := (oneCut_DCut G (d:=1) le_rfl c h).2 u.1
    exact (Nat.mul_le_mul_right d hh).trans_eq (Nat.one_mul d)
def MaxDCut {α : Type*} [Fintype α] (G : SimpleGraph α) (d : Nat) (c : α→Bool) : Prop :=
  DCut G d c ∧ ∀ b,DCut G d b→CutSub G c b→CutSub G b c
theorem no_new_at_saturated {α : Type*} [Fintype α] (G : SimpleGraph α) {d : Nat} (c b : α→Bool)
    (hb : DCut G d b) (hsub : CutSub G c b) {u : α} (hsat : crossDegree G c u=d) {v : α}
    (hnew : crosses G b u v) : crosses G c u v := by
  classical
  let F := Finset.univ.filter (fun v=>crosses G c u v)
  let H := Finset.univ.filter (fun v=>crosses G b u v)
  have hFH : F⊆H := by
    intro v hv
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,hsub _ _ (Finset.mem_filter.mp hv).2⟩
  have hc : H.card≤F.card := by
    change crossDegree G b u≤crossDegree G c u
    rw [hsat]
    exact hb.2 u
  have he := Finset.eq_of_subset_of_card_le hFH hc
  have hv : v∈H := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hnew⟩
  rw [←he] at hv
  exact (Finset.mem_filter.mp hv).2
theorem max_lift_maximal {r t d : Nat} (hr : 0<r) (hd : 0<d) (s : Fin r→Fin t) :
    MaxDCut (blowup (maxGraph r t) d) d (liftLabel d (maxLabel s)) := by
  let G := maxGraph r t
  let c := maxLabel s
  let H := blowup G d
  let a := liftLabel d c
  refine ⟨lift_oneCut_DCut G c hd (max_label_oneCut hr s),?_⟩
  intro b hb hsub u v huv
  have hs (w : W r t×Fin d) (hw : ¬unsat s w.1) : crossDegree H a w=d := by
    obtain ⟨z,hz⟩ := saturated_cross s w.1 hw
    change crossDegree (blowup G d) (liftLabel d c) w=d
    rw [lift_degree,saturated_degree_eq G c (max_label_oneCut hr s) hz,Nat.one_mul]
  by_cases hu:unsat s u.1
  · by_cases hv:unsat s v.1
    · have he : u.1=v.1 := by
        rcases huv.1 with he|he
        · exact False.elim (unsat_independent s hu hv he)
        · exact he.1
      obtain ⟨w,hw₁,ha⟩ := unsat_neighbor s hu
      let z : W r t×Fin d := (w,⟨0,hd⟩)
      have hzu : H.Adj z u := Or.inl (G.symm ha)
      have hzv : H.Adj z v := Or.inl (by rw [←he]; exact G.symm ha)
      have hno (w : W r t×Fin d) (hw : unsat s w.1) (he : H.Adj z w) : b z=b w := by
        by_contra hn
        have hcross := no_new_at_saturated H a b hb hsub (hs z hw₁) ⟨he,hn⟩
        exact unsat_no_cross s hw z.1 ((lift_cross G d c w z).mp (cross_symm H a hcross))
      exact False.elim (huv.2 ((hno u hu hzu).symm.trans (hno v hv hzv)))
    · exact cross_symm H a (no_new_at_saturated H a b hb hsub (hs v hv) (cross_symm H b huv))
  · exact no_new_at_saturated H a b hb hsub (hs u hu) huv
theorem max_cutEdges_inj {r t d : Nat} (hd : 0<d) :
    Function.Injective (fun s:Fin r→Fin t=>cutEdges (blowup (maxGraph r t) d) (liftLabel d (maxLabel s))) := by
  intro s s' h
  funext i
  let u : W r t×Fin d := (.inl (.y i),⟨0,hd⟩)
  let v : W r t×Fin d := (.inl (.b i (s i)),⟨0,hd⟩)
  have hm : (u,v)∈cutEdges (blowup (maxGraph r t) d) (liftLabel d (maxLabel s)) := by
    change crosses _ _ u v
    rw [lift_cross]
    simp [u,v,crosses,maxGraph,maxAdj,maxLabel,label,adj]
  change cutEdges (blowup (maxGraph r t) d) (liftLabel d (maxLabel s))=
    cutEdges (blowup (maxGraph r t) d) (liftLabel d (maxLabel s')) at h
  rw [h] at hm
  change crosses _ _ u v at hm
  rw [lift_cross] at hm
  simpa [u,v,crosses,maxGraph,maxAdj,maxLabel,label,adj] using hm
theorem count_max_family {r t d : Nat} (hr : 0<r) (hd : 0<d) :
    ∃ F : Finset (Set ((W r t×Fin d)×(W r t×Fin d))), F.card=t^r ∧
      ∀ E∈F,∃ c,MaxDCut (blowup (maxGraph r t) d) d c ∧ E=cutEdges (blowup (maxGraph r t) d) c := by
  classical
  let f : (Fin r→Fin t) ↪ Set ((W r t×Fin d)×(W r t×Fin d)) := ⟨_,max_cutEdges_inj hd⟩
  refine ⟨Finset.univ.map f,by simp,?_⟩
  intro E he
  obtain ⟨s,hs,rfl⟩ := Finset.mem_map.mp he
  exact ⟨liftLabel d (maxLabel s),max_lift_maximal hr hd s,rfl⟩
theorem max_vertex_count (r t d : Nat) : Fintype.card (W r t×Fin d)=d*r*(2*t+3) := by
  simp [W,vertex_count]
  ring
def outsideKey {r t : Nat} : V r t→Option (Fin r×Fin t)
| .a i j=>some (i,j)
| .b i j=>some (i,j)
| _=>none
theorem outside_cluster {r t : Nat} {u v : V r t}
    (hu : outsideKey u≠none) (hv : outsideKey v≠none) :
    adj u v ↔ outsideKey u=outsideKey v ∧ u≠v := by
  cases u <;> cases v <;> simp_all [outsideKey,adj,eq_comm]
noncomputable def modulator (r t : Nat) : Finset (V r t) :=
  Finset.univ.filter (fun u=>outsideKey u=none)
theorem modulator_card (r t : Nat) : (modulator r t).card=2*r := by
  classical
  let ex : Fin r ↪ V r t := ⟨V.x,by intro i j h; cases h; rfl⟩
  let ey : Fin r ↪ V r t := ⟨V.y,by intro i j h; cases h; rfl⟩
  let X := Finset.univ.map ex
  let Y := Finset.univ.map ey
  have hD : Disjoint X Y := by
    apply Finset.disjoint_left.mpr
    intro u hu hv
    obtain ⟨i,hi,he⟩ := Finset.mem_map.mp hu
    obtain ⟨j,hj,hf⟩ := Finset.mem_map.mp hv
    have hcontra : V.x i=V.y j := he.trans hf.symm
    cases hcontra
  have he : modulator r t=X∪Y := by
    ext u
    cases u <;> simp [modulator,outsideKey,X,Y,ex,ey]
  rw [he,Finset.card_union_of_disjoint hD]
  simp [X,Y]
  omega
def maxOutsideKey {r t : Nat} : W r t→Option ((Fin r×Fin t)⊕Fin r)
| .inl u=>(outsideKey u).map Sum.inl
| .inr i=>some (.inr i)
theorem max_outside_cluster {r t : Nat} {u v : W r t}
    (hu : maxOutsideKey u≠none) (hv : maxOutsideKey v≠none) :
    (maxGraph r t).Adj u v ↔ maxOutsideKey u=maxOutsideKey v ∧ u≠v := by
  rcases u with u|u <;> rcases v with v|v
  all_goals try cases u
  all_goals try cases v
  all_goals simp_all [maxOutsideKey,outsideKey,maxGraph,maxAdj,adj,eq_comm]
theorem max_blowup_outside_cluster {r t d : Nat} {u v : W r t×Fin d}
    (hu : maxOutsideKey u.1≠none) (hv : maxOutsideKey v.1≠none) :
    (blowup (maxGraph r t) d).Adj u v↔maxOutsideKey u.1=maxOutsideKey v.1 ∧ u≠v := by
  change (maxGraph r t).Adj u.1 v.1 ∨ (u.1=v.1 ∧ u.2≠v.2)↔_
  rw [max_outside_cluster hu hv]
  rcases u with ⟨u,i⟩
  rcases v with ⟨v,j⟩
  by_cases h:u=v <;> simp_all
noncomputable def maxModulator (r t d : Nat) : Finset (W r t×Fin d) :=
  Finset.univ.filter (fun u=>maxOutsideKey u.1=none)
theorem max_modulator_card (r t d : Nat) : (maxModulator r t d).card=2*d*r := by
  classical
  let e : V r t ↪ W r t := ⟨Sum.inl,Sum.inl_injective⟩
  have he : maxModulator r t d=(modulator r t).map e ×ˢ(Finset.univ : Finset (Fin d)) := by
    ext u
    rcases u with ⟨u,k⟩
    rcases u with u|i
    · cases u <;> simp [maxModulator,modulator,maxOutsideKey,outsideKey,e]
    · simp [maxModulator,maxOutsideKey,e]
  rw [he,Finset.card_product,Finset.card_map,modulator_card]
  simp
  ring
def Connected {α : Type*} (G : SimpleGraph α) : Prop :=
  ∀ u v,Relation.ReflTransGen G.Adj u v
theorem reach_symm {α : Type*} (G : SimpleGraph α) {u v : α}
    (h : Relation.ReflTransGen G.Adj u v) : Relation.ReflTransGen G.Adj v u := by
  induction h with
  | refl => exact .refl
  | tail h he ih => exact (Relation.ReflTransGen.single (G.symm he)).trans ih
theorem connected_graph {r t : Nat} (hr : 0<r) (ht : 0<t) : Connected (graph r t) := by
  let G := graph r t
  let i0 : Fin r := ⟨0,hr⟩
  let j0 : Fin t := ⟨0,ht⟩
  have hx (i : Fin r) : Relation.ReflTransGen G.Adj (.x i) (.x i0) := by
    by_cases h:i=i0
    · subst i; exact .refl
    · exact .single h
  have hy (i : Fin r) : Relation.ReflTransGen G.Adj (.y i) (.y i0) := by
    by_cases h:i=i0
    · subst i; exact .refl
    · exact .single h
  have hYX : Relation.ReflTransGen G.Adj (.y i0) (.x i0) :=
    (Relation.ReflTransGen.single (show G.Adj (.y i0) (.b i0 j0) from rfl)).tail
      (show G.Adj (.b i0 j0) (.a i0 j0) from ⟨rfl,rfl⟩) |>.tail
      (show G.Adj (.a i0 j0) (.x i0) from rfl)
  have h (u : V r t) : Relation.ReflTransGen G.Adj u (.x i0) := by
    cases u with
    | x i => exact hx i
    | y i => exact (hy i).trans hYX
    | a i j => exact (Relation.ReflTransGen.single (show G.Adj (.a i j) (.x i) from rfl)).trans (hx i)
    | b i j => exact (Relation.ReflTransGen.single (show G.Adj (.b i j) (.y i) from rfl)).trans ((hy i).trans hYX)
  exact fun u v=>(h u).trans (reach_symm G (h v))
theorem connected_maxGraph {r t : Nat} (hr : 0<r) (ht : 0<t) : Connected (maxGraph r t) := by
  let G := maxGraph r t
  let i0 : Fin r := ⟨0,hr⟩
  have inlReach {u v : V r t} (h : Relation.ReflTransGen (graph r t).Adj u v) :
      Relation.ReflTransGen G.Adj (.inl u) (.inl v) := by
    induction h with
    | refl => exact .refl
    | tail h he ih => exact ih.tail he
  have h (u : W r t) : Relation.ReflTransGen G.Adj u (.inl (.x i0)) := by
    cases u with
    | inl u => exact inlReach (connected_graph hr ht u (.x i0))
    | inr i =>
      exact (Relation.ReflTransGen.single (show G.Adj (.inr i) (.inl (.x i)) from rfl)).trans (inlReach (connected_graph hr ht (.x i) (.x i0)))
  exact fun u v=>(h u).trans (reach_symm G (h v))
theorem connected_blowup {α : Type*} (G : SimpleGraph α) (d : Nat) (h : Connected G) :
    Connected (blowup G d) := by
  intro u v
  have hclone {x y : α} (hxy : Relation.ReflTransGen G.Adj x y) (i : Fin d) :
      Relation.ReflTransGen (blowup G d).Adj (x,i) (y,i) := by
    induction hxy with
    | refl => exact .refl
    | tail h he ih => exact ih.tail (Or.inl he)
  have h1 := hclone (h u.1 v.1) u.2
  by_cases he:u.2=v.2
  · have he' : (v.1,u.2)=v := Prod.ext rfl he
    rw [he'] at h1
    exact h1
  · exact h1.tail (Or.inr ⟨rfl,he⟩)
theorem power_growth (c K C : Nat) : ∃ t:Nat,0<t ∧ C*(K*t)^c<t^(c+1) := by
  let t := C*K^c+1
  have ht : 0<t := by dsimp [t]; omega
  refine ⟨t,ht,?_⟩
  rw [mul_pow,pow_succ,←mul_assoc,mul_comm (t^c) t]
  exact Nat.mul_lt_mul_of_pos_right (by dsimp [t]; omega) (pow_pos ht _)
theorem min_growth_obstruction (c : Nat) (C : Nat→Nat) :
    ∃ r t : Nat,0<r ∧ 0<t ∧ C r*(Fintype.card (V r t))^c<t^r := by
  let r := c+1
  obtain ⟨t,ht,h⟩ := power_growth c (4*r) (C r)
  refine ⟨r,t,by dsimp [r];omega,ht,?_⟩
  have hn : Fintype.card (V r t)≤4*r*t := by
    rw [vertex_count]
    nlinarith [Nat.mul_le_mul_left (2*r) (show t+1≤2*t by omega)]
  exact (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hn _)).trans_lt h
theorem max_growth_obstruction (c d : Nat) (C : Nat→Nat) :
    ∃ r t : Nat,0<r ∧ 0<t ∧ C r*(Fintype.card (W r t×Fin d))^c<t^r := by
  let r := c+1
  obtain ⟨t,ht,h⟩ := power_growth c (5*d*r) (C r)
  refine ⟨r,t,by dsimp [r];omega,ht,?_⟩
  have hn : Fintype.card (W r t×Fin d)≤5*d*r*t := by
    rw [max_vertex_count]
    nlinarith [Nat.mul_le_mul_left (d*r) (show 2*t+3≤5*t by omega)]
  exact (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hn _)).trans_lt h
theorem min_cut_lower_witness {r t d : Nat} (hr : 0<r) (ht : 0<t) (hd : 1≤d) :
    Connected (graph r t) ∧ Fintype.card (V r t)=2*r*(t+1) ∧
    (modulator r t).card=2*r ∧
    (∀ u v : V r t,u∉modulator r t→v∉modulator r t→
      ((graph r t).Adj u v ↔ outsideKey u=outsideKey v ∧ u≠v)) ∧
    ∃ F : Finset (Set (V r t×V r t)),F.card=t^r ∧
      ∀ E∈F,∃ c,MinDCut (graph r t) d c ∧ E=cutEdges (graph r t) c := by
  refine ⟨connected_graph hr ht,vertex_count r t,modulator_card r t,?_,count_min_family hr hd⟩
  intro u v hu hv
  apply outside_cluster
  · simpa [modulator] using hu
  · simpa [modulator] using hv
theorem max_cut_lower_witness {r t d : Nat} (hr : 0<r) (ht : 0<t) (hd : 0<d) :
    Connected (blowup (maxGraph r t) d) ∧ Fintype.card (W r t×Fin d)=d*r*(2*t+3) ∧
    (maxModulator r t d).card=2*d*r ∧
    (∀ u v : W r t×Fin d,u∉maxModulator r t d→v∉maxModulator r t d→
      ((blowup (maxGraph r t) d).Adj u v ↔ maxOutsideKey u.1=maxOutsideKey v.1 ∧ u≠v)) ∧
    ∃ F : Finset (Set ((W r t×Fin d)×(W r t×Fin d))), F.card=t^r ∧
      ∀ E∈F,∃ c,MaxDCut (blowup (maxGraph r t) d) d c ∧ E=cutEdges (blowup (maxGraph r t) d) c := by
  refine ⟨connected_blowup _ _ (connected_maxGraph hr ht),max_vertex_count r t d,max_modulator_card r t d,?_,count_max_family hr hd⟩
  intro u v hu hv
  apply max_blowup_outside_cluster
  · simpa [maxModulator] using hu
  · simpa [maxModulator] using hv
end CutGrowth

#print axioms CutGrowth.adj_symm
#print axioms CutGrowth.adj_irrefl
#print axioms CutGrowth.cross_symm
#print axioms CutGrowth.no_new_cross_equal
#print axioms CutGrowth.label_oneCut
#print axioms CutGrowth.label_minimal
#print axioms CutGrowth.oneCut_DCut
#print axioms CutGrowth.label_bond
#print axioms CutGrowth.label_minDCut
#print axioms CutGrowth.cutEdges_inj
#print axioms CutGrowth.count_min_family
#print axioms CutGrowth.vertex_count
#print axioms CutGrowth.max_label_oneCut
#print axioms CutGrowth.unsat_no_cross
#print axioms CutGrowth.saturated_cross
#print axioms CutGrowth.unsat_independent
#print axioms CutGrowth.unsat_neighbor
#print axioms CutGrowth.lift_cross
#print axioms CutGrowth.lift_degree
#print axioms CutGrowth.saturated_degree_eq
#print axioms CutGrowth.lift_oneCut_DCut
#print axioms CutGrowth.no_new_at_saturated
#print axioms CutGrowth.max_lift_maximal
#print axioms CutGrowth.max_cutEdges_inj
#print axioms CutGrowth.count_max_family
#print axioms CutGrowth.max_vertex_count
#print axioms CutGrowth.outside_cluster
#print axioms CutGrowth.modulator_card
#print axioms CutGrowth.max_outside_cluster
#print axioms CutGrowth.max_blowup_outside_cluster
#print axioms CutGrowth.max_modulator_card
#print axioms CutGrowth.reach_symm
#print axioms CutGrowth.connected_graph
#print axioms CutGrowth.connected_maxGraph
#print axioms CutGrowth.connected_blowup
#print axioms CutGrowth.power_growth
#print axioms CutGrowth.min_growth_obstruction
#print axioms CutGrowth.max_growth_obstruction
#print axioms CutGrowth.min_cut_lower_witness
#print axioms CutGrowth.max_cut_lower_witness
