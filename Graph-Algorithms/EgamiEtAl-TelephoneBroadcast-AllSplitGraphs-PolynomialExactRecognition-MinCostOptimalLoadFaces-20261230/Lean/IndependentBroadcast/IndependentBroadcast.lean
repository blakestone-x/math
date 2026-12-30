import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Finset.SDiff
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace IndependentBroadcast
open Finset
noncomputable section
variable {R Q : Type*} [Fintype R] [DecidableEq R] [Fintype Q] [DecidableEq Q]

def expired {A : Type*} [Fintype A] (D : A→ℕ) (r : ℕ) : Finset A :=
  univ.filter (fun a=>D a≤r)

theorem expired_mono {A : Type*} [Fintype A] (D : A→ℕ) : Monotone (expired D) := by
  intro i j hij a ha
  simp [expired] at ha ⊢
  exact ha.trans hij

def active {A : Type*} [Fintype A] [DecidableEq A] (D : A→ℕ) (r : ℕ) (S : Finset A) :=
  S \ expired D r

def externalBonus (x : ℕ) : ℕ := if 0<x then 1 else 0

def Round (DR : R→ℕ) (DQ : Q→ℕ) (r : ℕ)
    (S U : Finset R) (T W : Finset Q) : Prop :=
  S⊆U ∧ T⊆W ∧ ∃ B : Finset R, B⊆U\S ∧ B.card≤1 ∧
    Nonempty ((↥((U\S)\B) ⊕ ↥(W\T)) ↪ (↥(active DR r S) ⊕ ↥(active DQ r T)))

theorem round_iff (DR : R→ℕ) (DQ : Q→ℕ) (r : ℕ)
    (S U : Finset R) (T W : Finset Q) (hR : expired DR r⊆S) (hQ : expired DQ r⊆T) :
    Round DR DQ r S U T W ↔
      S⊆U ∧ T⊆W ∧
      U.card-S.card+(W.card-T.card)≤
        S.card-(expired DR r).card+(T.card-(expired DQ r).card)+externalBonus (U.card-S.card) := by
  unfold Round
  constructor
  · rintro ⟨hs,ht,B,hB,hBc,⟨f⟩⟩
    have hcard := Fintype.card_le_of_embedding f
    simp only [Fintype.card_sum,Fintype.card_coe] at hcard
    unfold active at hcard
    rw [card_sdiff_of_subset hB,card_sdiff_of_subset hs,card_sdiff_of_subset ht,
      card_sdiff_of_subset hR,card_sdiff_of_subset hQ] at hcard
    have hBsize := card_le_card hB
    rw [card_sdiff_of_subset hs] at hBsize
    refine ⟨hs,ht,?_⟩
    unfold externalBonus
    split <;> omega
  · rintro ⟨hs,ht,hc⟩
    let δ := U.card-S.card
    let ε := W.card-T.card
    let A := S.card-(expired DR r).card+(T.card-(expired DQ r).card)
    change δ+ε≤A+externalBonus δ at hc
    have hδ : (U\S).card=δ := card_sdiff_of_subset hs
    have hε : (W\T).card=ε := card_sdiff_of_subset ht
    have hA : Fintype.card (↥(active DR r S) ⊕ ↥(active DQ r T))=A := by
      simp only [Fintype.card_sum,Fintype.card_coe]
      unfold active A
      rw [card_sdiff_of_subset hR,card_sdiff_of_subset hQ]
    refine ⟨hs,ht,?_⟩
    by_cases h : δ+ε≤A
    · refine ⟨∅,empty_subset _,by simp,?_⟩
      apply Function.Embedding.nonempty_of_card_le
      rw [hA,Fintype.card_sum,Fintype.card_coe,Fintype.card_coe,sdiff_empty,hδ,hε]
      exact h
    · have hδpos : 0<δ := by unfold externalBonus at hc; split at hc <;> omega
      obtain ⟨b,hb⟩ := card_pos.mp (by omega : 0<(U\S).card)
      let B : Finset R := {b}
      have hB : B⊆U\S := singleton_subset_iff.mpr hb
      refine ⟨B,hB,by simp [B],?_⟩
      apply Function.Embedding.nonempty_of_card_le
      rw [hA,Fintype.card_sum,Fintype.card_coe,Fintype.card_coe,card_sdiff_of_subset hB,hδ,hε]
      have hBc : B.card=1 := by simp [B]
      unfold externalBonus at hc
      rw [if_pos hδpos] at hc
      omega

structure Schedule (DR : R→ℕ) (DQ : Q→ℕ) (T : ℕ) where
  S : ℕ→Finset R
  U : ℕ→Finset Q
  initR : S 0=∅
  initQ : U 0=∅
  finalR : S T=univ
  finalQ : U T=univ
  deadlinesR : ∀ r≤T, expired DR r⊆S r
  deadlinesQ : ∀ r≤T, expired DQ r⊆U r
  calls : ∀ r<T, Round DR DQ r (S r) (S (r+1)) (U r) (U (r+1))

structure Trace (DR : R→ℕ) (DQ : Q→ℕ) (T : ℕ) where
  x : ℕ→ℕ
  y : ℕ→ℕ
  initR : x 0=0
  initQ : y 0=0
  finalR : x T=Fintype.card R
  finalQ : y T=Fintype.card Q
  boundsR : ∀ r≤T,(expired DR r).card≤x r ∧ x r≤Fintype.card R
  boundsQ : ∀ r≤T,(expired DQ r).card≤y r ∧ y r≤Fintype.card Q
  transition : ∀ r<T,x r≤x (r+1) ∧ y r≤y (r+1) ∧
    x (r+1)-x r+(y (r+1)-y r)≤
    x r-(expired DR r).card+(y r-(expired DQ r).card)+externalBonus (x (r+1)-x r)

theorem schedule_to_trace (DR : R→ℕ) (DQ : Q→ℕ) (T : ℕ) (S : Schedule DR DQ T) :
    Nonempty (Trace DR DQ T) := by
  refine ⟨⟨fun r=>(S.S r).card,fun r=>(S.U r).card,by simp [S.initR],by simp [S.initQ],
    by simp [S.finalR],by simp [S.finalQ],
    fun r hr=>⟨card_le_card (S.deadlinesR r hr),card_le_univ _⟩,
    fun r hr=>⟨card_le_card (S.deadlinesQ r hr),card_le_univ _⟩,?_⟩⟩
  intro r hr
  obtain ⟨h1,h2,h3⟩ := (round_iff DR DQ r _ _ _ _ (S.deadlinesR r (by omega)) (S.deadlinesQ r (by omega))).mp
    (S.calls r hr)
  exact ⟨card_le_card h1,card_le_card h2,h3⟩

theorem backward_sets_aux {A : Type*} [Fintype A] [DecidableEq A]
    (E : ℕ→Finset A) (hE : Monotone E) (X : ℕ→ℕ) (T : ℕ)
    (hX : ∀ r<T,X r≤X (r+1)) (hneed : ∀ r≤T,(E r).card≤X r)
    (U : Finset A) (hU : E T⊆U) (hUc : U.card=X T) :
    ∃ S : ℕ→Finset A,
      S T=U ∧ (∀ r≤T,E r⊆S r ∧ (S r).card=X r) ∧ (∀ r<T,S r⊆S (r+1)) := by
  induction T generalizing U with
  | zero =>
    refine ⟨fun _=>U,rfl,?_,fun r hr=>by omega⟩
    intro r hr
    have he : r=0 := by omega
    subst r
    exact ⟨hU,hUc⟩
  | succ t ih =>
    have hsub : E t⊆U := (hE (by omega : t≤t+1)).trans hU
    obtain ⟨W,hW,hWU,hWc⟩ := exists_subsuperset_card_eq hsub (hneed t (by omega))
      (hUc.symm▸hX t (by omega))
    obtain ⟨S,hS,hSc,hSm⟩ := ih (fun r hr=>hX r (by omega)) (fun r hr=>hneed r (by omega)) W hW hWc
    let S' : ℕ→Finset A := fun r=>if r=t+1 then U else S r
    refine ⟨S',by simp [S'],?_,?_⟩
    · intro r hr
      by_cases he : r=t+1
      · subst r; simpa [S'] using And.intro hU hUc
      · simpa [S',he] using hSc r (by omega)
    · intro r hr
      by_cases he : r=t
      · subst r; simp [S',hS,hWU]
      · have h1 : r≠t+1 := by omega
        have h2 : r+1≠t+1 := by omega
        simpa [S',h1,h2,he] using hSm r (by omega)

theorem trace_to_schedule (DR : R→ℕ) (DQ : Q→ℕ) (T : ℕ) (X : Trace DR DQ T) :
    Nonempty (Schedule DR DQ T) := by
  obtain ⟨S,hS,hSc,hSm⟩ := backward_sets_aux (expired DR) (expired_mono DR) X.x T
    (fun r hr=>(X.transition r hr).1) (fun r hr=>(X.boundsR r hr).1)
    univ (subset_univ _) (by simp [X.finalR])
  obtain ⟨U,hU,hUc,hUm⟩ := backward_sets_aux (expired DQ) (expired_mono DQ) X.y T
    (fun r hr=>(X.transition r hr).2.1) (fun r hr=>(X.boundsQ r hr).1)
    univ (subset_univ _) (by simp [X.finalQ])
  have hS0 : S 0=∅ := card_eq_zero.mp ((hSc 0 (by omega)).2.trans X.initR)
  have hU0 : U 0=∅ := card_eq_zero.mp ((hUc 0 (by omega)).2.trans X.initQ)
  refine ⟨⟨S,U,hS0,hU0,hS,hU,fun r hr=>(hSc r hr).1,fun r hr=>(hUc r hr).1,?_⟩⟩
  intro r hr
  apply (round_iff DR DQ r _ _ _ _ (hSc r (by omega)).1 (hUc r (by omega)).1).2
  refine ⟨hSm r hr,hUm r hr,?_⟩
  rw [(hSc r (by omega)).2,(hSc (r+1) (by omega)).2,(hUc r (by omega)).2,(hUc (r+1) (by omega)).2]
  exact (X.transition r hr).2.2

theorem fixed_histogram_exact (DR : R→ℕ) (DQ : Q→ℕ) (T : ℕ) :
    Nonempty (Schedule DR DQ T) ↔ Nonempty (Trace DR DQ T) :=
  ⟨fun ⟨S⟩=>schedule_to_trace DR DQ T S,fun ⟨X⟩=>trace_to_schedule DR DQ T X⟩


section FiniteDP
variable {α : Type*} [Fintype α]

def reachable (start : α) (valid : ℕ→α→Prop) (advance : ℕ→α→α→Prop) : ℕ→Finset α
  | 0=>by classical exact ({start} : Finset α).filter (valid 0)
  | n+1=>by classical exact univ.filter (fun z=>valid (n+1) z ∧
      ∃ w∈reachable start valid advance n,advance n w z)

theorem reachable_zero (start : α) (valid : ℕ→α→Prop) (advance : ℕ→α→α→Prop) (z : α) :
    z∈reachable start valid advance 0 ↔ z=start ∧ valid 0 z := by
  classical
  simp [reachable]

theorem reachable_succ (start : α) (valid : ℕ→α→Prop) (advance : ℕ→α→α→Prop)
    (n : ℕ) (z : α) :
    z∈reachable start valid advance (n+1) ↔ valid (n+1) z ∧
      ∃ w∈reachable start valid advance n,advance n w z := by
  classical
  simp [reachable]

theorem reachable_iff_history (start : α) (valid : ℕ→α→Prop) (advance : ℕ→α→α→Prop)
    (n : ℕ) (z : α) :
    z∈reachable start valid advance n ↔ ∃ p : ℕ→α,
      p 0=start ∧ p n=z ∧ (∀ r≤n,valid r (p r)) ∧ (∀ r<n,advance r (p r) (p (r+1))) := by
  induction n generalizing z with
  | zero =>
    rw [reachable_zero]
    constructor
    · rintro ⟨he,h⟩
      subst z
      refine ⟨fun _=>start,rfl,rfl,?_,fun r hr=>by omega⟩
      intro r hr
      have he : r=0 := by omega
      subst r
      exact h
    · rintro ⟨p,h0,he,hv,ha⟩
      exact ⟨he.symm.trans h0,he ▸ hv 0 le_rfl⟩
  | succ n ih =>
    rw [reachable_succ]
    constructor
    · rintro ⟨hz,w,hw,hstep⟩
      obtain ⟨p,h0,he,hv,ha⟩ := (ih w).mp hw
      let p' : ℕ→α := fun r=>if r=n+1 then z else p r
      refine ⟨p',by simp [p',h0],by simp [p'],?_,?_⟩
      · intro r hr
        by_cases h : r=n+1
        · subst r; simpa [p'] using hz
        · simpa [p',h] using hv r (by omega)
      · intro r hr
        by_cases h : r=n
        · subst r; simpa [p',he] using hstep
        · have h1 : r≠n+1 := by omega
          have h2 : r+1≠n+1 := by omega
          simpa [p',h,h1,h2] using ha r (by omega)
    · rintro ⟨p,h0,he,hv,ha⟩
      exact ⟨he▸hv _ le_rfl,p n,(ih _).mpr
        ⟨p,h0,rfl,fun r hr=>hv r (by omega),fun r hr=>ha r (by omega)⟩,he▸ha n (by omega)⟩

end FiniteDP

abbrev CountState (R Q : Type*) [Fintype R] [Fintype Q] :=
  Fin (Fintype.card R+1) × Fin (Fintype.card Q+1)

def startState (R Q : Type*) [Fintype R] [Fintype Q] : CountState R Q := (0,0)

def finishState (R Q : Type*) [Fintype R] [Fintype Q] : CountState R Q :=
  (⟨Fintype.card R,by omega⟩,⟨Fintype.card Q,by omega⟩)

def validCount (DR : R→ℕ) (DQ : Q→ℕ) (r : ℕ) (w : CountState R Q) : Prop :=
  (expired DR r).card≤w.1.val ∧ (expired DQ r).card≤w.2.val

def advanceCount (DR : R→ℕ) (DQ : Q→ℕ) (r : ℕ) (w z : CountState R Q) : Prop :=
  w.1.val≤z.1.val ∧ w.2.val≤z.2.val ∧
  z.1.val-w.1.val+(z.2.val-w.2.val)≤
    w.1.val-(expired DR r).card+(w.2.val-(expired DQ r).card)+externalBonus (z.1.val-w.1.val)

def countDP (DR : R→ℕ) (DQ : Q→ℕ) (T : ℕ) :=
  reachable (startState R Q) (validCount DR DQ) (advanceCount DR DQ) T

theorem countDP_exact (DR : R→ℕ) (DQ : Q→ℕ) (T : ℕ) :
    finishState R Q∈countDP DR DQ T ↔ Nonempty (Schedule DR DQ T) := by
  rw [countDP,reachable_iff_history,fixed_histogram_exact]
  constructor
  · rintro ⟨p,h0,hT,hv,ha⟩
    refine ⟨⟨fun r=>(p r).1.val,fun r=>(p r).2.val,?_,?_,?_,?_,?_,?_,?_⟩⟩
    · dsimp only; rw [h0]; rfl
    · dsimp only; rw [h0]; rfl
    · dsimp only; rw [hT]; rfl
    · dsimp only; rw [hT]; rfl
    · intro r hr
      dsimp only
      exact ⟨(hv r hr).1,by have h:=(p r).1.isLt; omega⟩
    · intro r hr
      dsimp only
      exact ⟨(hv r hr).2,by have h:=(p r).2.isLt; omega⟩
    · exact ha
  · rintro ⟨X⟩
    let p : ℕ→CountState R Q := fun r=>if h:r≤T then
      (⟨X.x r,by have h' := (X.boundsR r h).2; omega⟩,
       ⟨X.y r,by have h' := (X.boundsQ r h).2; omega⟩)
      else finishState R Q
    have hval (r : ℕ) (hr : r≤T) : (p r).1.val=X.x r ∧ (p r).2.val=X.y r := by simp [p,hr]
    refine ⟨p,?_,?_,?_,?_⟩
    · apply Prod.ext <;> apply Fin.ext
      · rw [(hval 0 (by omega)).1,X.initR]; rfl
      · rw [(hval 0 (by omega)).2,X.initQ]; rfl
    · apply Prod.ext <;> apply Fin.ext
      · rw [(hval T le_rfl).1,X.finalR]; rfl
      · rw [(hval T le_rfl).2,X.finalQ]; rfl
    · intro r hr
      unfold validCount
      rw [(hval r hr).1,(hval r hr).2]
      exact ⟨(X.boundsR r hr).1,(X.boundsQ r hr).1⟩
    · intro r hr
      unfold advanceCount
      rw [(hval r (by omega)).1,(hval r (by omega)).2,
        (hval (r+1) (by omega)).1,(hval (r+1) (by omega)).2]
      exact X.transition r hr


section FlexibleGroups
variable {A G : Type*} [Fintype A] [DecidableEq A] [DecidableEq G]

def groupedDeadline (group : A→Option G) (time : G→ℕ) (fixed : A→ℕ) (high : A→Bool) (a : A) : ℕ :=
  match group a with
  | none=>fixed a
  | some g=>time g+(if high a then 0 else 1)

def fixedExpired (group : A→Option G) (fixed : A→ℕ) (r : ℕ) : Finset A :=
  univ.filter (fun a=>group a=none ∧ fixed a≤r)

def pastGroups (group : A→Option G) (time : G→ℕ) (r : ℕ) : Finset A := by
  classical
  exact univ.filter (fun a=>match group a with | none=>False | some g=>time g<r)

def currentHigh (group : A→Option G) (time : G→ℕ) (high : A→Bool) (r : ℕ) : Finset A := by
  classical
  exact univ.filter (fun a=>match group a with | none=>False | some g=>time g=r ∧ high a=true)

omit [DecidableEq G] in
theorem expired_group_union (group : A→Option G) (time : G→ℕ) (fixed : A→ℕ) (high : A→Bool) (r : ℕ) :
    expired (groupedDeadline group time fixed high) r=
      fixedExpired group fixed r ∪ pastGroups group time r ∪ currentHigh group time high r := by
  ext a
  cases hg:group a with
  | none => simp [expired,groupedDeadline,fixedExpired,pastGroups,currentHigh,hg]
  | some g =>
    cases hh:high a <;>
      simp [expired,groupedDeadline,fixedExpired,pastGroups,currentHigh,hg,hh] <;> omega

omit [DecidableEq G] in
theorem grouped_deadline_count (group : A→Option G) (time : G→ℕ) (fixed : A→ℕ) (high : A→Bool) (r : ℕ) :
    (expired (groupedDeadline group time fixed high) r).card=
      (fixedExpired group fixed r).card+(pastGroups group time r).card+(currentHigh group time high r).card := by
  have hdis : Disjoint (fixedExpired group fixed r) (pastGroups group time r) := by
    rw [disjoint_left]
    intro a ha hb
    have hg : group a=none := ((mem_filter.mp ha).2).1
    simp [pastGroups,hg] at hb
  have hdis' : Disjoint (fixedExpired group fixed r ∪ pastGroups group time r) (currentHigh group time high r) := by
    rw [disjoint_left]
    intro a ha hb
    rcases mem_union.mp ha with hfix|hpast
    · have hg : group a=none := ((mem_filter.mp hfix).2).1
      simp [currentHigh,hg] at hb
    · cases hg:group a with
      | none => simp [pastGroups,hg] at hpast
      | some g =>
        simp [pastGroups,hg] at hpast
        simp [currentHigh,hg] at hb
        omega
  rw [expired_group_union,card_union_of_disjoint hdis',card_union_of_disjoint hdis]

omit [DecidableEq A] in
theorem currentHigh_unique (group : A→Option G) (time : G→ℕ) (ht : Function.Injective time)
    (high : A→Bool) (g : G) :
    currentHigh group time high (time g)=univ.filter (fun a=>group a=some g ∧ high a=true) := by
  ext a
  cases hg:group a with
  | none => simp [currentHigh,hg]
  | some h =>
    simp [currentHigh,hg,ht.eq_iff]

end FlexibleGroups


section FlexibleDP
variable {Z : Type*} [Fintype Z]

abbrev FlexState (R Q Z : Type*) [Fintype R] [Fintype Q] := CountState R Q × Z

def flexValid (allowed : ℕ→Z→Prop) (ER EQ : ℕ→Z→ℕ) (r : ℕ) (w : FlexState R Q Z) : Prop :=
  allowed r w.2 ∧ ER r w.2≤w.1.1.val ∧ EQ r w.2≤w.1.2.val

def flexAdvance (ER EQ : ℕ→Z→ℕ) (r : ℕ) (w z : FlexState R Q Z) : Prop :=
  w.1.1.val≤z.1.1.val ∧ w.1.2.val≤z.1.2.val ∧
  z.1.1.val-w.1.1.val+(z.1.2.val-w.1.2.val)≤
    w.1.1.val-ER r w.2+(w.1.2.val-EQ r w.2)+externalBonus (z.1.1.val-w.1.1.val)

def flexDP (z0 : Z) (allowed : ℕ→Z→Prop) (ER EQ : ℕ→Z→ℕ) (T : ℕ) : Finset (FlexState R Q Z) :=
  reachable (startState R Q,z0) (flexValid allowed ER EQ) (flexAdvance ER EQ) T

def Realized (ER EQ : ℕ→Z→ℕ) (T : ℕ) (choice : ℕ→Z) (DR : R→ℕ) (DQ : Q→ℕ) : Prop :=
  ∀ r≤T,(expired DR r).card=ER r (choice r) ∧ (expired DQ r).card=EQ r (choice r)

theorem flexDP_exact (z0 : Z) (allowed : ℕ→Z→Prop) (ER EQ : ℕ→Z→ℕ) (T : ℕ)
    (realize : ∀ z : ℕ→Z, z 0=z0 → (∀ r≤T,allowed r (z r)) →
      ∃ DR : R→ℕ, ∃ DQ : Q→ℕ,Realized ER EQ T z DR DQ) :
    (∃ zT,(finishState R Q,zT)∈flexDP z0 allowed ER EQ T) ↔
      ∃ z : ℕ→Z, z 0=z0 ∧ (∀ r≤T,allowed r (z r)) ∧
        ∃ DR : R→ℕ, ∃ DQ : Q→ℕ,Realized ER EQ T z DR DQ ∧ Nonempty (Schedule DR DQ T) := by
  constructor
  · rintro ⟨zT,hzT⟩
    rw [flexDP,reachable_iff_history] at hzT
    obtain ⟨p,h0,hT,hv,ha⟩ := hzT
    let z : ℕ→Z := fun r=>(p r).2
    have hz0 : z 0=z0 := congrArg Prod.snd h0
    have hz : ∀ r≤T,allowed r (z r) := fun r hr=>(hv r hr).1
    obtain ⟨DR,DQ,hreal⟩ := realize z hz0 hz
    refine ⟨z,hz0,hz,DR,DQ,hreal,(countDP_exact DR DQ T).mp ?_⟩
    rw [countDP,reachable_iff_history]
    refine ⟨fun r=>(p r).1,congrArg Prod.fst h0,congrArg Prod.fst hT,?_,?_⟩
    · intro r hr
      have h1 := hreal r hr
      change (expired DR r).card≤(p r).1.1.val ∧ (expired DQ r).card≤(p r).1.2.val
      rw [h1.1,h1.2]
      exact (hv r hr).2
    · intro r hr
      have h1 := hreal r (by omega)
      change (p r).1.1.val≤(p (r+1)).1.1.val ∧ (p r).1.2.val≤(p (r+1)).1.2.val ∧
        (p (r+1)).1.1.val-(p r).1.1.val+((p (r+1)).1.2.val-(p r).1.2.val)≤
        (p r).1.1.val-(expired DR r).card+((p r).1.2.val-(expired DQ r).card)+
          externalBonus ((p (r+1)).1.1.val-(p r).1.1.val)
      rw [h1.1,h1.2]
      exact ha r hr
  · rintro ⟨z,hz0,hz,DR,DQ,hreal,hS⟩
    have hh := (countDP_exact DR DQ T).mpr hS
    rw [countDP,reachable_iff_history] at hh
    obtain ⟨p,h0,hT,hv,ha⟩ := hh
    refine ⟨z T,?_⟩
    rw [flexDP,reachable_iff_history]
    refine ⟨fun r=>(p r,z r),Prod.ext h0 hz0,Prod.ext hT rfl,?_,?_⟩
    · intro r hr
      unfold flexValid
      have h1 := hreal r hr
      rw [←h1.1,←h1.2]
      exact ⟨hz r hr,hv r hr⟩
    · intro r hr
      unfold flexAdvance
      have h1 := hreal r (by omega)
      rw [←h1.1,←h1.2]
      exact ha r hr

end FlexibleDP
end
end IndependentBroadcast
#print axioms IndependentBroadcast.expired_mono
#print axioms IndependentBroadcast.round_iff
#print axioms IndependentBroadcast.schedule_to_trace
#print axioms IndependentBroadcast.backward_sets_aux
#print axioms IndependentBroadcast.trace_to_schedule
#print axioms IndependentBroadcast.fixed_histogram_exact
#print axioms IndependentBroadcast.reachable_zero
#print axioms IndependentBroadcast.reachable_succ
#print axioms IndependentBroadcast.reachable_iff_history
#print axioms IndependentBroadcast.countDP_exact
#print axioms IndependentBroadcast.expired_group_union
#print axioms IndependentBroadcast.grouped_deadline_count
#print axioms IndependentBroadcast.currentHigh_unique
#print axioms IndependentBroadcast.flexDP_exact
