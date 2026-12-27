import Mathlib.Data.Finset.Option
import Mathlib.Data.Finset.Sum
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Data.Nat.Factors
import Mathlib.Data.Nat.Log
import Mathlib.Logic.Relation
import Mathlib.Tactic

open Finset Relation
namespace BicircularPath
noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p
variable {V E : Type*}

structure MultiGraph (V E : Type*) where
  src : E → V
  dst : E → V

def Conn (G : MultiGraph V E) (S : Finset E) (u v : V) : Prop :=
  EqvGen (fun x y => ∃ e ∈ S, G.src e=x ∧ G.dst e=y) u v

theorem conn_refl (G : MultiGraph V E) (S : Finset E) (v : V) : Conn G S v v := .refl _
theorem conn_symm {G : MultiGraph V E} {S : Finset E} {u v : V} (h : Conn G S u v) :
    Conn G S v u := .symm _ _ h
theorem conn_trans {G : MultiGraph V E} {S : Finset E} {u v w : V}
    (h : Conn G S u v) (h' : Conn G S v w) : Conn G S u w := .trans _ _ _ h h'

theorem conn_map {V' E' : Type*} {G : MultiGraph V E} {H : MultiGraph V' E'}
    {S : Finset E} {T : Finset E'} (f : V → V')
    (h : ∀ e ∈ S, Conn H T (f (G.src e)) (f (G.dst e)))
    {u v : V} (huv : Conn G S u v) : Conn H T (f u) (f v) := by
  induction huv with
  | rel x y he =>
    obtain ⟨e,he,hs,hd⟩ := he
    rw [← hs,← hd]
    exact h e he
  | refl x => exact conn_refl _ _ _
  | symm x y h ih => exact conn_symm ih
  | trans x y z h1 h2 ih1 ih2 => exact conn_trans ih1 ih2

theorem conn_edge (G : MultiGraph V E) (S : Finset E) {e : E} (he : e ∈ S) :
    Conn G S (G.src e) (G.dst e) := .rel _ _ ⟨e,he,rfl,rfl⟩

def liftSet (S : Finset E) (b : Bool) : Finset (Option E) :=
  if b then S.insertNone else S.map Function.Embedding.some

theorem some_mem_liftSet (S : Finset E) (b : Bool) (e : E) :
    some e ∈ liftSet S b ↔ e ∈ S := by cases b <;> simp [liftSet]
theorem none_mem_liftSet (S : Finset E) (b : Bool) :
    none ∈ liftSet S b ↔ b=true := by cases b <;> simp [liftSet]

def addLoop (G : MultiGraph V E) (r : V) : MultiGraph V (Option E) where
  src := fun e => e.elim r G.src
  dst := fun e => e.elim r G.dst

def addBridge (G : MultiGraph V E) (r : V) : MultiGraph (Option V) (Option E) where
  src := fun e => e.elim (some r) (some ∘ G.src)
  dst := fun e => e.elim none (some ∘ G.dst)

@[simp] theorem loop_src_none (G : MultiGraph V E) (r : V) : (addLoop G r).src none = r := rfl
@[simp] theorem loop_src_some (G : MultiGraph V E) (r : V) (e : E) : (addLoop G r).src (some e) = G.src e := rfl
@[simp] theorem bridge_src_none (G : MultiGraph V E) (r : V) : (addBridge G r).src none = some r := rfl
@[simp] theorem bridge_src_some (G : MultiGraph V E) (r : V) (e : E) : (addBridge G r).src (some e) = some (G.src e) := rfl

theorem conn_loop_iff (G : MultiGraph V E) (r : V) (S : Finset E) (b : Bool) (u v : V) :
    Conn (addLoop G r) (liftSet S b) u v ↔ Conn G S u v := by
  constructor
  · intro h
    apply conn_map id (G := addLoop G r) (S := liftSet S b) (H := G) (T := S) _ h
    intro e he
    cases e with
    | none => exact conn_refl _ _ _
    | some e => exact conn_edge G S ((some_mem_liftSet S b e).mp he)
  · intro h
    apply conn_map id (G := G) (S := S) (H := addLoop G r) (T := liftSet S b) _ h
    intro e he
    exact conn_edge (addLoop G r) (liftSet S b) ((some_mem_liftSet S b e).mpr he)

theorem conn_bridge_some_iff (G : MultiGraph V E) (r : V) (S : Finset E) (b : Bool) (u v : V) :
    Conn (addBridge G r) (liftSet S b) (some u) (some v) ↔ Conn G S u v := by
  constructor
  · intro h
    have h' := conn_map (fun a : Option V => a.getD r) (G := addBridge G r)
      (S := liftSet S b) (H := G) (T := S) (by
        intro e he
        cases e with
        | none => exact conn_refl _ _ _
        | some e => exact conn_edge G S ((some_mem_liftSet S b e).mp he)) h
    exact h'
  · intro h
    apply conn_map some (G := G) (S := S) (H := addBridge G r) (T := liftSet S b) _ h
    intro e he
    exact conn_edge (addBridge G r) (liftSet S b) ((some_mem_liftSet S b e).mpr he)

theorem conn_bridge_false_sameSide (G : MultiGraph V E) (r : V) (S : Finset E) {u v : Option V}
    (h : Conn (addBridge G r) (liftSet S false) u v) : (u=none ↔ v=none) := by
  induction h with
  | rel x y he =>
    obtain ⟨e,he,hs,hd⟩ := he
    cases e with
    | none => simp [liftSet] at he
    | some e => rw [← hs,← hd]; simp [addBridge]
  | refl => rfl
  | symm x y h ih => exact ih.symm
  | trans x y z h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem conn_bridge_none_iff (G : MultiGraph V E) (r : V) (S : Finset E) (b : Bool) (u : V) :
    Conn (addBridge G r) (liftSet S b) none (some u) ↔ b=true ∧ Conn G S r u := by
  constructor
  · intro h
    have hb : b=true := by
      cases b with
      | false =>
        have hh := conn_bridge_false_sameSide G r S h
        simp at hh
      | true => rfl
    have h' := conn_map (fun a : Option V => a.getD r) (G := addBridge G r)
      (S := liftSet S b) (H := G) (T := S) (by
        intro e he
        cases e with
        | none => exact conn_refl _ _ _
        | some e => exact conn_edge G S ((some_mem_liftSet S b e).mp he)) h
    exact ⟨hb,h'⟩
  · rintro ⟨rfl,h⟩
    have h₁ : Conn (addBridge G r) (liftSet S true) (some r) none :=
      conn_edge (addBridge G r) (liftSet S true) (by simp [liftSet] : none ∈ liftSet S true)
    exact conn_trans (conn_symm h₁) ((conn_bridge_some_iff G r S true r u).mpr h)

theorem conn_congr_left {G : MultiGraph V E} {S : Finset E} {u v : V}
    (h : Conn G S u v) (w : V) : Conn G S u w ↔ Conn G S v w :=
  ⟨conn_trans (conn_symm h),conn_trans h⟩

def compV [Fintype V] (G : MultiGraph V E) (S : Finset E) (v : V) : Finset V :=
  univ.filter fun w => Conn G S v w

def compE (G : MultiGraph V E) (S : Finset E) (v : V) : Finset E :=
  S.filter fun e => Conn G S v (G.src e)

def vc [Fintype V] (G : MultiGraph V E) (S : Finset E) (v : V) : ℕ := (compV G S v).card
def ec (G : MultiGraph V E) (S : Finset E) (v : V) : ℕ := (compE G S v).card

theorem compV_congr [Fintype V] {G : MultiGraph V E} {S : Finset E} {u v : V}
    (h : Conn G S u v) : compV G S u = compV G S v := by
  classical
  ext w
  simp [compV,conn_congr_left h w]
theorem compE_congr {G : MultiGraph V E} {S : Finset E} {u v : V}
    (h : Conn G S u v) : compE G S u = compE G S v := by
  classical
  ext e
  simp [compE,conn_congr_left h (G.src e)]
theorem vc_congr [Fintype V] {G : MultiGraph V E} {S : Finset E} {u v : V}
    (h : Conn G S u v) : vc G S u = vc G S v := congrArg Finset.card (compV_congr h)
theorem ec_congr {G : MultiGraph V E} {S : Finset E} {u v : V}
    (h : Conn G S u v) : ec G S u = ec G S v := congrArg Finset.card (compE_congr h)

theorem vc_loop [Fintype V] (G : MultiGraph V E) (S : Finset E) (r v : V) (b : Bool) :
    vc (addLoop G r) (liftSet S b) v = vc G S v := by
  classical
  unfold vc
  congr 1
  ext w
  simp [compV,conn_loop_iff]

theorem ec_loop (G : MultiGraph V E) (S : Finset E) (r v : V) (b : Bool) :
    ec (addLoop G r) (liftSet S b) v = ec G S v + if b=true ∧ Conn G S v r then 1 else 0 := by
  classical
  unfold ec
  by_cases h : b=true ∧ Conn G S v r
  · have he : compE (addLoop G r) (liftSet S b) v = (compE G S v).insertNone := by
      ext (_|e) <;> simp [compE,none_mem_liftSet,some_mem_liftSet,conn_loop_iff,h]
    rw [he,card_insertNone,if_pos h]
  · have he : compE (addLoop G r) (liftSet S b) v = (compE G S v).map Function.Embedding.some := by
      ext (_|e) <;> simp [compE,none_mem_liftSet,some_mem_liftSet,conn_loop_iff,h]
    rw [he,card_map,if_neg h,add_zero]

theorem vc_bridge_some [Fintype V] (G : MultiGraph V E) (S : Finset E) (r v : V) (b : Bool) :
    vc (addBridge G r) (liftSet S b) (some v) = vc G S v +
      if b=true ∧ Conn G S r v then 1 else 0 := by
  classical
  have hn : Conn (addBridge G r) (liftSet S b) (some v) none ↔ b=true ∧ Conn G S r v :=
    ⟨fun h => (conn_bridge_none_iff G r S b v).mp (conn_symm h),
      fun h => conn_symm ((conn_bridge_none_iff G r S b v).mpr h)⟩
  unfold vc
  by_cases h : b=true ∧ Conn G S r v
  · have he : compV (addBridge G r) (liftSet S b) (some v) = (compV G S v).insertNone := by
      ext (_|w)
      · simp only [compV,mem_filter,mem_univ,true_and,none_mem_insertNone,iff_true]
        exact hn.mpr h
      · simp [compV,conn_bridge_some_iff]
    rw [he,card_insertNone,if_pos h]
  · have he : compV (addBridge G r) (liftSet S b) (some v) = (compV G S v).map Function.Embedding.some := by
      ext (_|w) <;> simp [compV,hn,conn_bridge_some_iff,h]
    rw [he,card_map,if_neg h,add_zero]

theorem ec_bridge_some (G : MultiGraph V E) (S : Finset E) (r v : V) (b : Bool) :
    ec (addBridge G r) (liftSet S b) (some v) = ec G S v +
      if b=true ∧ Conn G S r v then 1 else 0 := by
  classical
  have hn : b=true ∧ Conn G S v r ↔ b=true ∧ Conn G S r v :=
    ⟨fun ⟨hb,hc⟩ => ⟨hb,conn_symm hc⟩,fun ⟨hb,hc⟩ => ⟨hb,conn_symm hc⟩⟩
  unfold ec
  by_cases h : b=true ∧ Conn G S r v
  · have he : compE (addBridge G r) (liftSet S b) (some v) = (compE G S v).insertNone := by
      ext (_|e) <;> simp [compE,none_mem_liftSet,some_mem_liftSet,conn_bridge_some_iff,h,conn_symm h.2]
    rw [he,card_insertNone,if_pos h]
  · have he : compE (addBridge G r) (liftSet S b) (some v) = (compE G S v).map Function.Embedding.some := by
      ext (_|e) <;> simp [compE,none_mem_liftSet,some_mem_liftSet,conn_bridge_some_iff,hn,h]
    rw [he,card_map,if_neg h,add_zero]

theorem bridge_none_false [Fintype V] (G : MultiGraph V E) (S : Finset E) (r : V) :
    vc (addBridge G r) (liftSet S false) none = 1 ∧
    ec (addBridge G r) (liftSet S false) none = 0 := by
  classical
  have hv : compV (addBridge G r) (liftSet S false) none = {none} := by
    ext (_|v) <;> simp [compV,conn_refl,conn_bridge_none_iff]
  have he : compE (addBridge G r) (liftSet S false) none = ∅ := by
    ext (_|e) <;> simp [compE,none_mem_liftSet,some_mem_liftSet,conn_bridge_none_iff]
  simp [vc,ec,hv,he]

theorem bridge_none_true [Fintype V] (G : MultiGraph V E) (S : Finset E) (r : V) :
    vc (addBridge G r) (liftSet S true) none = vc G S r+1 ∧
    ec (addBridge G r) (liftSet S true) none = ec G S r+1 := by
  have hc := (conn_bridge_none_iff G r S true r).mpr ⟨rfl,conn_refl _ _ _⟩
  rw [vc_congr hc,ec_congr hc,vc_bridge_some,ec_bridge_some]
  simp [conn_refl]

def GoodB [Fintype V] (G : MultiGraph V E) (S : Finset E) : Prop :=
  ∀ v, ec G S v = vc G S v

def GoodR [Fintype V] (G : MultiGraph V E) (r : V) (S : Finset E) : Prop :=
  ∀ v, (Conn G S r v → ec G S v+1 = vc G S v) ∧
       (¬ Conn G S r v → ec G S v = vc G S v)

def Lower [Fintype V] (G : MultiGraph V E) : Prop :=
  ∀ S v, vc G S v ≤ ec G S v+1

theorem loop_B_false [Fintype V] (G : MultiGraph V E) (S : Finset E) (r : V) :
    GoodB (addLoop G r) (liftSet S false) ↔ GoodB G S := by
  classical
  simp [GoodB,ec_loop,vc_loop]

theorem loop_R_false [Fintype V] (G : MultiGraph V E) (S : Finset E) (r : V) :
    GoodR (addLoop G r) r (liftSet S false) ↔ GoodR G r S := by
  classical
  simp [GoodR,ec_loop,vc_loop,conn_loop_iff]

theorem loop_B_true [Fintype V] (G : MultiGraph V E) (S : Finset E) (r : V) :
    GoodB (addLoop G r) (liftSet S true) ↔ GoodR G r S := by
  classical
  unfold GoodB GoodR
  simp only [ec_loop,vc_loop,true_and]
  constructor
  · intro h v
    have hv := h v
    by_cases hc : Conn G S r v
    · have hc' := conn_symm hc
      simp [hc,hc'] at hv ⊢
      exact hv
    · have hc' : ¬ Conn G S v r := fun h => hc (conn_symm h)
      simp [hc,hc'] at hv ⊢
      exact hv
  · intro h v
    by_cases hc : Conn G S r v
    · simpa [conn_symm hc] using (h v).1 hc
    · have hc' : ¬ Conn G S v r := fun h => hc (conn_symm h)
      simpa [hc'] using (h v).2 hc

theorem loop_R_true_impossible [Fintype V] (G : MultiGraph V E) (S : Finset E) (r : V) (hL : Lower G) :
    ¬ GoodR (addLoop G r) r (liftSet S true) := by
  classical
  intro h
  have hr := (h r).1 (conn_refl _ _ _)
  rw [vc_loop,ec_loop] at hr
  simp [conn_refl] at hr
  have hel := hL S r
  omega

theorem bridge_B_false_impossible [Fintype V] (G : MultiGraph V E) (S : Finset E) (r : V) :
    ¬ GoodB (addBridge G r) (liftSet S false) := by
  intro h
  have hh := h none
  obtain ⟨hv,he⟩ := bridge_none_false G S r
  omega

theorem bridge_R_false [Fintype V] (G : MultiGraph V E) (S : Finset E) (r : V) :
    GoodR (addBridge G r) none (liftSet S false) ↔ GoodB G S := by
  classical
  constructor
  · intro h v
    have hn : ¬ Conn (addBridge G r) (liftSet S false) none (some v) := by
      simp [conn_bridge_none_iff]
    have hv := (h (some v)).2 hn
    simpa [ec_bridge_some,vc_bridge_some] using hv
  · intro h v
    cases v with
    | none =>
      obtain ⟨hv,he⟩ := bridge_none_false G S r
      simp [hv,he,conn_refl]
    | some v =>
      simp [conn_bridge_none_iff,ec_bridge_some,vc_bridge_some,h v]

theorem bridge_B_true [Fintype V] (G : MultiGraph V E) (S : Finset E) (r : V) :
    GoodB (addBridge G r) (liftSet S true) ↔ GoodB G S := by
  classical
  constructor
  · intro h v
    have hv := h (some v)
    rw [ec_bridge_some,vc_bridge_some] at hv
    omega
  · intro h v
    cases v with
    | none =>
      obtain ⟨hv,he⟩ := bridge_none_true G S r
      rw [hv,he,h r]
    | some v => simp [ec_bridge_some,vc_bridge_some,h v]

theorem bridge_R_true [Fintype V] (G : MultiGraph V E) (S : Finset E) (r : V) :
    GoodR (addBridge G r) none (liftSet S true) ↔ GoodR G r S := by
  classical
  constructor
  · intro h v
    have hv := h (some v)
    simp only [conn_bridge_none_iff,true_and,ec_bridge_some,vc_bridge_some] at hv
    by_cases hc : Conn G S r v
    · simp [hc] at hv ⊢
      omega
    · simp [hc] at hv ⊢
      exact hv
  · intro h v
    cases v with
    | none =>
      obtain ⟨hv,he⟩ := bridge_none_true G S r
      have hr := (h r).1 (conn_refl _ _ _)
      rw [hv,he]
      exact ⟨fun _ => by omega,fun hh => False.elim (hh (conn_refl _ _ _))⟩
    | some v =>
      simp only [conn_bridge_none_iff,true_and,ec_bridge_some,vc_bridge_some]
      constructor
      · intro hc
        simp [hc]
        have hv := (h v).1 hc
        omega
      · intro hc
        simpa [hc] using (h v).2 hc

def selections {E : Type*} (P : Finset E → Prop) : ℕ := Nat.card {s : Finset E // P s}

theorem liftSet_erase (S : Finset (Option E)) : liftSet S.eraseNone (if none ∈ S then true else false) = S := by
  classical
  by_cases h : none ∈ S
  · simp [liftSet,h]
  · simp [liftSet,h]

theorem erase_liftSet (S : Finset E) (b : Bool) : (liftSet S b).eraseNone=S := by
  cases b <;> simp [liftSet]

def splitSelections (P : Finset (Option E) → Prop) :
    {s : Finset (Option E) // P s} ≃
      {s : Finset E // P (liftSet s false)} ⊕ {s : Finset E // P (liftSet s true)} := by
  classical
  let F : {s : Finset (Option E) // P s} →
      {s : Finset E // P (liftSet s false)} ⊕ {s : Finset E // P (liftSet s true)} := fun s =>
    if h : none ∈ s.val then Sum.inr ⟨s.val.eraseNone,by
      have hh := liftSet_erase s.val
      simp [h] at hh
      rw [hh]
      exact s.prop⟩
    else Sum.inl ⟨s.val.eraseNone,by
      have hh := liftSet_erase s.val
      simp [h] at hh
      rw [hh]
      exact s.prop⟩
  let B : {s : Finset E // P (liftSet s false)} ⊕ {s : Finset E // P (liftSet s true)} →
      {s : Finset (Option E) // P s} := fun s => match s with
      | Sum.inl a => ⟨liftSet a.val false,a.prop⟩
      | Sum.inr a => ⟨liftSet a.val true,a.prop⟩
  refine ⟨F,B,?_,?_⟩
  · intro s
    by_cases h : none ∈ s.val
    · simp [F,B,h]
      exact Subtype.ext (by have hh := liftSet_erase s.val; simpa [h] using hh)
    · simp [F,B,h]
      exact Subtype.ext (by have hh := liftSet_erase s.val; simpa [h] using hh)
  · rintro (a|a) <;> simp [F,B,none_mem_liftSet,erase_liftSet]

theorem selections_split [Finite E] (P : Finset (Option E) → Prop) :
    selections P = selections (fun s => P (liftSet s false))+
      selections (fun s => P (liftSet s true)) := by
  unfold selections
  rw [Nat.card_congr (splitSelections P),Nat.card_sum]

theorem selections_congr (P Q : Finset E → Prop) (h : ∀ s, P s ↔ Q s) :
    selections P = selections Q := by
  unfold selections
  exact Nat.card_congr (Equiv.subtypeEquivRight h)

theorem selections_zero (P : Finset E → Prop) (h : ∀ s, ¬ P s) : selections P = 0 := by
  unfold selections
  letI : IsEmpty {s : Finset E // P s} := ⟨fun s => h s.val s.prop⟩
  simp

def Bcount [Fintype V] (G : MultiGraph V E) : ℕ := selections (GoodB G)
def Rcount [Fintype V] (G : MultiGraph V E) (r : V) : ℕ := selections (GoodR G r)

theorem addLoop_counts [Fintype V] [Finite E] (G : MultiGraph V E) (r : V) (hL : Lower G) :
    Rcount (addLoop G r) r = Rcount G r ∧
    Bcount (addLoop G r) = Bcount G+Rcount G r := by
  constructor
  · unfold Rcount
    rw [selections_split,selections_congr _ _ (fun s => loop_R_false G s r),
      selections_zero _ (fun s => loop_R_true_impossible G s r hL),add_zero]
  · unfold Bcount Rcount
    rw [selections_split,selections_congr _ _ (fun s => loop_B_false G s r),
      selections_congr _ _ (fun s => loop_B_true G s r)]

theorem addBridge_counts [Fintype V] [Finite E] (G : MultiGraph V E) (r : V) :
    Rcount (addBridge G r) none = Rcount G r+Bcount G ∧
    Bcount (addBridge G r) = Bcount G := by
  constructor
  · unfold Rcount Bcount
    rw [selections_split,selections_congr _ _ (fun s => bridge_R_false G s r),
      selections_congr _ _ (fun s => bridge_R_true G s r),add_comm]
  · unfold Bcount
    rw [selections_split,selections_zero _ (fun s => bridge_B_false_impossible G s r),
      selections_congr _ _ (fun s => bridge_B_true G s r),zero_add]

theorem addLoop_lower [Fintype V] (G : MultiGraph V E) (r : V) (hL : Lower G) :
    Lower (addLoop G r) := by
  intro S v
  rw [← liftSet_erase S,vc_loop,ec_loop]
  have h := hL S.eraseNone v
  omega

theorem addBridge_lower [Fintype V] (G : MultiGraph V E) (r : V) (hL : Lower G) :
    Lower (addBridge G r) := by
  intro S v
  rw [← liftSet_erase S]
  cases v with
  | some v =>
    rw [vc_bridge_some,ec_bridge_some]
    have h := hL S.eraseNone v
    omega
  | none =>
    by_cases h : none ∈ S
    · simp only [h,if_true]
      obtain ⟨hv,he⟩ := bridge_none_true G S.eraseNone r
      rw [hv,he]
      have h := hL S.eraseNone r
      omega
    · simp only [h,if_false]
      obtain ⟨hv,he⟩ := bridge_none_false G S.eraseNone r
      rw [hv,he]

structure PathData where
  Vert : Type
  Edge : Type
  [fv : Fintype Vert]
  [fe : Fintype Edge]
  graph : MultiGraph Vert Edge
  root : Vert
  lower : Lower graph
attribute [instance] PathData.fv PathData.fe

def baseGraph : MultiGraph Unit Unit := ⟨fun _ => (),fun _ => ()⟩

theorem base_vc (S : Finset Unit) (v : Unit) : vc baseGraph S v = 1 := by
  classical
  have he : compV baseGraph S v = univ := by ext x; cases x; cases v; simp [compV,conn_refl]
  simp [vc,he]
theorem base_ec (S : Finset Unit) (v : Unit) : ec baseGraph S v = S.card := by
  classical
  have he : compE baseGraph S v = S := by
    ext x
    cases x
    cases v
    simp [compE,baseGraph,conn_refl]
  simp [ec,he]

def base : PathData where
  Vert := Unit
  Edge := Unit
  graph := baseGraph
  root := ()
  lower := by intro S v; rw [base_vc,base_ec]; omega

def loop (P : PathData) : PathData where
  Vert := P.Vert
  Edge := Option P.Edge
  graph := addLoop P.graph P.root
  root := P.root
  lower := addLoop_lower _ _ P.lower

def bridge (P : PathData) : PathData where
  Vert := Option P.Vert
  Edge := Option P.Edge
  graph := addBridge P.graph P.root
  root := none
  lower := addBridge_lower _ _ P.lower

def PathData.R (P : PathData) : ℕ := Rcount P.graph P.root
def PathData.B (P : PathData) : ℕ := Bcount P.graph
def PathData.n (P : PathData) : ℕ := Nat.card P.Vert
def PathData.m (P : PathData) : ℕ := Nat.card P.Edge

theorem base_R_iff (S : Finset Unit) : GoodR baseGraph () S ↔ S = ∅ := by
  constructor
  · intro h
    have hh := (h ()).1 (conn_refl _ _ _)
    rw [base_vc,base_ec] at hh
    exact card_eq_zero.mp (by omega)
  · intro he v
    cases v
    simp [base_vc,base_ec,he,conn_refl]

theorem base_B_iff (S : Finset Unit) : GoodB baseGraph S ↔ S = univ := by
  constructor
  · intro h
    have hh := h ()
    rw [base_vc,base_ec] at hh
    exact eq_univ_of_card S (by simpa using hh)
  · intro he v
    rw [base_vc,base_ec,he,card_univ]
    simp

theorem selections_equal_one (s : Finset E) : selections (fun t => t=s) = 1 := by
  unfold selections
  let e : {t : Finset E // t=s} ≃ Unit :=
    ⟨fun _ => (),fun _ => ⟨s,rfl⟩,fun a => Subtype.ext a.prop.symm,fun _ => rfl⟩
  rw [Nat.card_congr e]
  simp

theorem base_counts : base.R=1 ∧ base.B=1 ∧ base.n=1 ∧ base.m=1 := by
  change selections (GoodR baseGraph ())=1 ∧ selections (GoodB baseGraph)=1 ∧ _ ∧ _
  rw [selections_congr _ _ base_R_iff,selections_congr _ _ base_B_iff,selections_equal_one,selections_equal_one]
  simp [PathData.n,PathData.m,base]

theorem loop_counts (P : PathData) : (loop P).R=P.R ∧ (loop P).B=P.B+P.R ∧
    (loop P).n=P.n ∧ (loop P).m=P.m+1 := by
  obtain ⟨hR,hB⟩ := addLoop_counts P.graph P.root P.lower
  exact ⟨hR,hB,rfl,by simp [PathData.m,loop,Fintype.card_option]⟩

theorem bridge_counts (P : PathData) : (bridge P).R=P.R+P.B ∧ (bridge P).B=P.B ∧
    (bridge P).n=P.n+1 ∧ (bridge P).m=P.m+1 := by
  obtain ⟨hR,hB⟩ := addBridge_counts P.graph P.root
  exact ⟨hR,hB,by simp [PathData.n,bridge,Fintype.card_option],by simp [PathData.m,bridge,Fintype.card_option]⟩

/-- The actual graph is constructed by one loop at the singleton and one edge per bit.
True means an additional distinct loop, false means a new endpoint and bridge. -/
def build : List Bool → PathData
  | [] => base
  | b::bs => if b then loop (build bs) else bridge (build bs)

theorem build_size (ops : List Bool) :
    (build ops).m=ops.length+1 ∧ (build ops).n≤(build ops).m := by
  induction ops with
  | nil =>
    obtain ⟨_,_,hn,hm⟩ := base_counts
    simp [build,hn,hm]
  | cons b bs ih =>
    cases b
    · obtain ⟨_,_,hn,hm⟩ := bridge_counts (build bs)
      simp [build,hm,hn,ih.1]
      omega
    · obtain ⟨_,_,hn,hm⟩ := loop_counts (build bs)
      simp [build,hm,hn,ih.1]
      omega

def subCost (r b : ℕ) : ℕ :=
  if hr : r=0 ∨ b=0 then 0
  else if h : b<r then subCost (r-b) b+1
  else if h' : r<b then subCost r (b-r)+1
  else 0
termination_by r+b
decreasing_by all_goals omega

theorem coprime_pair_realization (r b : ℕ) (hr : 0<r) (hb : 0<b) (hc : Nat.Coprime r b) :
    ∃ ops : List Bool, (build ops).R=r ∧ (build ops).B=b ∧ ops.length=subCost r b := by
  have aux : ∀ n r b, r+b=n → 0<r → 0<b → Nat.Coprime r b →
      ∃ ops : List Bool, (build ops).R=r ∧ (build ops).B=b ∧ ops.length=subCost r b := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro r b hn hr hb hc
      by_cases h : b<r
      · have hcp := (Nat.coprime_sub_self_left h.le).mpr hc
        obtain ⟨ops,hR,hB,hsize⟩ := ih ((r-b)+b) (by omega) (r-b) b rfl (by omega) hb hcp
        obtain ⟨hR',hB',_,_⟩ := bridge_counts (build ops)
        refine ⟨false::ops,?_⟩
        simp only [build,Bool.false_eq_true,if_false,List.length_cons]
        rw [hR',hB',hR,hB,hsize]
        have hcost : subCost r b = subCost (r-b) b+1 := by
          rw [subCost]
          simp [show ¬(r=0 ∨ b=0) by omega,h]
        rw [hcost]
        omega
      · by_cases h' : r<b
        · have hcp := (Nat.coprime_sub_self_right h'.le).mpr hc
          obtain ⟨ops,hR,hB,hsize⟩ := ih (r+(b-r)) (by omega) r (b-r) rfl hr (by omega) hcp
          obtain ⟨hR',hB',_,_⟩ := loop_counts (build ops)
          refine ⟨true::ops,?_⟩
          simp only [build,if_true,List.length_cons]
          rw [hR',hB',hR,hB,hsize]
          have hcost : subCost r b = subCost r (b-r)+1 := by
            rw [subCost]
            simp [show ¬(r=0 ∨ b=0) by omega,h,h']
          rw [hcost]
          omega
        · have he : b=r := by omega
          subst b
          have hr1 : r=1 := by simpa [Nat.Coprime] using hc
          subst r
          obtain ⟨hR,hB,_,_⟩ := base_counts
          exact ⟨[],hR,hB,by simp [subCost]⟩
  exact aux (r+b) r b rfl hr hb hc

theorem actual_pair_size (r b : ℕ) (hr : 0<r) (hb : 0<b) (hc : Nat.Coprime r b) :
    ∃ ops : List Bool, (build ops).R=r ∧ (build ops).B=b ∧
      (build ops).m=subCost r b+1 ∧ (build ops).n≤subCost r b+1 := by
  obtain ⟨ops,hR,hB,hsize⟩ := coprime_pair_realization r b hr hb hc
  obtain ⟨hm,hn⟩ := build_size ops
  exact ⟨ops,hR,hB,by omega,by omega⟩

def eqvSetoid (G : MultiGraph V E) (S : Finset E) : Setoid V where
  r := Conn G S
  iseqv := ⟨conn_refl G S,conn_symm,conn_trans⟩

def Indep [Fintype V] (G : MultiGraph V E) (S : Finset E) : Prop :=
  ∀ v, ec G S v ≤ vc G S v

theorem unicycle_full_rank [Fintype V] (G : MultiGraph V E) (S : Finset E) :
    GoodB G S ↔ Indep G S ∧ S.card=Fintype.card V := by
  classical
  let Q := Quotient (eqvSetoid G S)
  letI : Fintype Q := Fintype.ofFinite Q
  let f : V → Q := Quotient.mk _
  let a : Q → ℕ := fun c => (S.filter (fun e => f (G.src e)=c)).card
  let b : Q → ℕ := fun c => (univ.filter (fun v => f v=c)).card
  have hea (v : V) : a (f v)=ec G S v := by
    unfold a ec
    congr 1
    ext e
    simp only [mem_filter,compE]
    constructor <;> rintro ⟨he,hc⟩
    · exact ⟨he,conn_symm (Quotient.exact hc)⟩
    · exact ⟨he,Quotient.sound (conn_symm hc)⟩
  have hvb (v : V) : b (f v)=vc G S v := by
    unfold b vc
    congr 1
    ext w
    simp only [mem_filter,compV,mem_univ,true_and]
    exact ⟨fun h => conn_symm (Quotient.exact h), fun h => Quotient.sound (conn_symm h)⟩
  have hsumE : S.card=∑ c : Q, a c := by
    exact card_eq_sum_card_fiberwise (f := fun e => f (G.src e)) (t := univ) (fun _ _ => mem_univ _)
  have hsumV : Fintype.card V=∑ c : Q,b c := by
    rw [← card_univ]
    exact card_eq_sum_card_fiberwise (f := f) (t := univ) (fun _ _ => mem_univ _)
  constructor
  · intro h
    refine ⟨fun v => (h v).le,?_⟩
    rw [hsumE,hsumV]
    apply sum_congr rfl
    intro c _
    obtain ⟨v,rfl⟩ := Quotient.exists_rep c
    exact (hea v).trans ((h v).trans (hvb v).symm)
  · rintro ⟨h,hcard⟩ v
    by_contra hn
    have hlt : a (f v)<b (f v) := by rw [hea,hvb]; exact lt_of_le_of_ne (h v) hn
    have hle (c : Q) : a c ≤ b c := by
      obtain ⟨x,rfl⟩ := Quotient.exists_rep c
      rw [hea,hvb]
      exact h x
    have hsum := Finset.sum_lt_sum (s := (univ : Finset Q)) (fun c _ => hle c)
      ⟨f v,mem_univ _,hlt⟩
    omega

/-- Ordinary Euclidean quotient sum, including an initial zero quotient
when the first argument is smaller. -/
def euclidQ (r b : ℕ) : ℕ :=
  if b=0 then 0 else r/b + euclidQ b (r%b)
termination_by b
decreasing_by exact Nat.mod_lt _ (by omega)

theorem euclidQ_step {r b : ℕ} (hb : 0<b) :
    euclidQ r b = r/b + euclidQ b (r%b) := by
  rw [euclidQ]
  simp [Nat.ne_of_gt hb]

theorem euclidQ_comm {r b : ℕ} (hr : 0<r) (hb : 0<b) :
    euclidQ r b = euclidQ b r := by
  rcases lt_trichotomy r b with h|rfl|h
  · rw [euclidQ_step hb,Nat.div_eq_of_lt h,Nat.mod_eq_of_lt h,zero_add]
  · rfl
  · rw [euclidQ_step hr,Nat.div_eq_of_lt h,Nat.mod_eq_of_lt h,zero_add]

theorem euclidQ_sub_left {r b : ℕ} (hb : 0<b) (h : b<r) :
    euclidQ r b = euclidQ (r-b) b+1 := by
  rw [euclidQ_step hb,euclidQ_step hb]
  have he : r = (r-b)+b := by omega
  have hd : r/b = (r-b)/b+1 := by
    conv_lhs => rw [he]
    exact Nat.add_div_right _ hb
  have hm : r%b = (r-b)%b := by
    conv_lhs => rw [he]
    simp
  rw [hd,hm]
  omega

theorem subCost_eq_quotient {r b : ℕ} (hr : 0<r) (hb : 0<b) (hc : Nat.Coprime r b) :
    subCost r b+1=euclidQ r b := by
  have aux : ∀ n r b, r+b=n → 0<r → 0<b → Nat.Coprime r b →
      subCost r b+1=euclidQ r b := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro r b hn hr hb hc
      by_cases h : b<r
      · have hcp := (Nat.coprime_sub_self_left h.le).mpr hc
        have hh := ih ((r-b)+b) (by omega) (r-b) b rfl (by omega) hb hcp
        rw [euclidQ_sub_left hb h,← hh,subCost]
        simp [show ¬(r=0 ∨ b=0) by omega,h]
      · by_cases h' : r<b
        · have hcp := (Nat.coprime_sub_self_right h'.le).mpr hc
          have hh := ih (r+(b-r)) (by omega) r (b-r) rfl hr (by omega) hcp
          have hQ : euclidQ r b = euclidQ r (b-r)+1 := by
            rw [euclidQ_comm hr hb,euclidQ_sub_left hr h',euclidQ_comm (by omega : 0<b-r) hr]
          rw [hQ,← hh,subCost]
          simp [show ¬(r=0 ∨ b=0) by omega,h,h']
        · have he : b=r := by omega
          subst b
          have hr1 : r=1 := by simpa [Nat.Coprime] using hc
          subst r
          rw [subCost,euclidQ_step (by decide : 0<1)]
          have h0 : euclidQ 1 0=0 := by rw [euclidQ]; simp
          rw [show 1/1=1 by decide,show 1%1=0 by decide,h0]
          simp
  exact aux (r+b) r b rfl hr hb hc

theorem actual_quotient_pair (r b : ℕ) (hr : 0<r) (hb : 0<b) (hc : Nat.Coprime r b) :
    ∃ ops : List Bool, (build ops).R=r ∧ (build ops).B=b ∧
      (build ops).m=euclidQ r b ∧ (build ops).n≤euclidQ r b := by
  obtain ⟨ops,hR,hB,hm,hn⟩ := actual_pair_size r b hr hb hc
  have he := subCost_eq_quotient hr hb hc
  exact ⟨ops,hR,hB,hm.trans he,hn.trans_eq he⟩

theorem all_positive_counts (b : ℕ) (hb : 0<b) :
    ∃ ops : List Bool, (build ops).B=b := by
  obtain ⟨ops,_,hB,_,_⟩ := actual_pair_size 1 b (by decide) hb (Nat.coprime_one_left _)
  exact ⟨ops,hB⟩

variable {W F : Type*}
def graphSum (G : MultiGraph V E) (H : MultiGraph W F) : MultiGraph (V⊕W) (E⊕F) where
  src := Sum.elim (Sum.inl ∘ G.src) (Sum.inr ∘ H.src)
  dst := Sum.elim (Sum.inl ∘ G.dst) (Sum.inr ∘ H.dst)

@[simp] theorem sum_src_left (G : MultiGraph V E) (H : MultiGraph W F) (e : E) :
    (graphSum G H).src (Sum.inl e) = Sum.inl (G.src e) := rfl
@[simp] theorem sum_src_right (G : MultiGraph V E) (H : MultiGraph W F) (e : F) :
    (graphSum G H).src (Sum.inr e) = Sum.inr (H.src e) := rfl

theorem conn_sum_left_iff (G : MultiGraph V E) (H : MultiGraph W F)
    (S : Finset E) (T : Finset F) (u v : V) :
    Conn (graphSum G H) (S.disjSum T) (Sum.inl u) (Sum.inl v) ↔ Conn G S u v := by
  constructor
  · intro h
    have h' := conn_map (Sum.elim id (fun _ : W => u)) (G := graphSum G H)
      (S := S.disjSum T) (H := G) (T := S) (by
        intro e he
        cases e with
        | inl e => exact conn_edge G S (by simpa using he)
        | inr e => exact conn_refl _ _ _) h
    exact h'
  · intro h
    apply conn_map Sum.inl (G := G) (S := S) (H := graphSum G H) (T := S.disjSum T) _ h
    intro e he
    exact conn_edge (graphSum G H) (S.disjSum T) (e := Sum.inl e) (by simp [he])

theorem conn_sum_right_iff (G : MultiGraph V E) (H : MultiGraph W F)
    (S : Finset E) (T : Finset F) (u v : W) :
    Conn (graphSum G H) (S.disjSum T) (Sum.inr u) (Sum.inr v) ↔ Conn H T u v := by
  constructor
  · intro h
    have h' := conn_map (Sum.elim (fun _ : V => u) id) (G := graphSum G H)
      (S := S.disjSum T) (H := H) (T := T) (by
        intro e he
        cases e with
        | inr e => exact conn_edge H T (by simpa using he)
        | inl e => exact conn_refl _ _ _) h
    exact h'
  · intro h
    apply conn_map Sum.inr (G := H) (S := T) (H := graphSum G H) (T := S.disjSum T) _ h
    intro e he
    exact conn_edge (graphSum G H) (S.disjSum T) (e := Sum.inr e) (by simp [he])

theorem conn_sum_no_cross (G : MultiGraph V E) (H : MultiGraph W F)
    (S : Finset E) (T : Finset F) (u : V) (v : W) :
    ¬ Conn (graphSum G H) (S.disjSum T) (Sum.inl u) (Sum.inr v) := by
  have hmap {a b : V⊕W} (h : Conn (graphSum G H) (S.disjSum T) a b) :
      a.isLeft=b.isLeft := by
    induction h with
    | rel x y he =>
      obtain ⟨e,he,hs,hd⟩ := he
      rw [← hs,← hd]
      cases e <;> rfl
    | refl => rfl
    | symm x y h ih => exact ih.symm
    | trans x y z h1 h2 ih1 ih2 => exact ih1.trans ih2
  intro h
  have hh := hmap h
  simp at hh

theorem sum_vc_left [Fintype V] [Fintype W] (G : MultiGraph V E) (H : MultiGraph W F)
    (S : Finset E) (T : Finset F) (v : V) :
    vc (graphSum G H) (S.disjSum T) (Sum.inl v)=vc G S v := by
  classical
  have he : compV (graphSum G H) (S.disjSum T) (Sum.inl v) = (compV G S v).disjSum ∅ := by
    ext (_|w) <;> simp [compV,conn_sum_left_iff,conn_sum_no_cross]
  simp [vc,he]

theorem sum_vc_right [Fintype V] [Fintype W] (G : MultiGraph V E) (H : MultiGraph W F)
    (S : Finset E) (T : Finset F) (v : W) :
    vc (graphSum G H) (S.disjSum T) (Sum.inr v)=vc H T v := by
  classical
  have hn (w : V) : ¬ Conn (graphSum G H) (S.disjSum T) (Sum.inr v) (Sum.inl w) :=
    fun h => conn_sum_no_cross G H S T w v (conn_symm h)
  have he : compV (graphSum G H) (S.disjSum T) (Sum.inr v) = (∅ : Finset V).disjSum (compV H T v) := by
    ext (_|w) <;> simp [compV,conn_sum_right_iff,hn]
  simp [vc,he]

theorem sum_ec_left (G : MultiGraph V E) (H : MultiGraph W F)
    (S : Finset E) (T : Finset F) (v : V) :
    ec (graphSum G H) (S.disjSum T) (Sum.inl v)=ec G S v := by
  classical
  have he : compE (graphSum G H) (S.disjSum T) (Sum.inl v) = (compE G S v).disjSum ∅ := by
    ext (_|e) <;> simp [compE,conn_sum_left_iff,conn_sum_no_cross]
  simp [ec,he]

theorem sum_ec_right (G : MultiGraph V E) (H : MultiGraph W F)
    (S : Finset E) (T : Finset F) (v : W) :
    ec (graphSum G H) (S.disjSum T) (Sum.inr v)=ec H T v := by
  classical
  have hn (w : V) : ¬ Conn (graphSum G H) (S.disjSum T) (Sum.inr v) (Sum.inl w) :=
    fun h => conn_sum_no_cross G H S T w v (conn_symm h)
  have he : compE (graphSum G H) (S.disjSum T) (Sum.inr v) = (∅ : Finset E).disjSum (compE H T v) := by
    ext (_|e) <;> simp [compE,conn_sum_right_iff,hn]
  simp [ec,he]

theorem sum_goodB_iff [Fintype V] [Fintype W] (G : MultiGraph V E) (H : MultiGraph W F)
    (S : Finset E) (T : Finset F) :
    GoodB (graphSum G H) (S.disjSum T) ↔ GoodB G S ∧ GoodB H T := by
  constructor
  · intro h
    exact ⟨fun v => by simpa [sum_ec_left,sum_vc_left] using h (Sum.inl v),
      fun w => by simpa [sum_ec_right,sum_vc_right] using h (Sum.inr w)⟩
  · rintro ⟨hG,hH⟩ (v|w)
    · simp [sum_ec_left,sum_vc_left,hG v]
    · simp [sum_ec_right,sum_vc_right,hH w]

def sum_equiv [Fintype V] [Fintype W] (G : MultiGraph V E) (H : MultiGraph W F) :
    {S : Finset (E⊕F) // GoodB (graphSum G H) S} ≃
      {S : Finset E // GoodB G S} × {T : Finset F // GoodB H T} := by
  let forward : {S : Finset (E⊕F) // GoodB (graphSum G H) S} →
      {S : Finset E // GoodB G S} × {T : Finset F // GoodB H T} := fun S =>
    let h := (sum_goodB_iff G H S.val.toLeft S.val.toRight).mp (by
      rw [toLeft_disjSum_toRight]; exact S.prop)
    (⟨S.val.toLeft,h.1⟩,⟨S.val.toRight,h.2⟩)
  let backward : {S : Finset E // GoodB G S} × {T : Finset F // GoodB H T} →
      {S : Finset (E⊕F) // GoodB (graphSum G H) S} := fun S =>
    ⟨S.1.val.disjSum S.2.val,(sum_goodB_iff G H _ _).mpr ⟨S.1.prop,S.2.prop⟩⟩
  refine ⟨forward,backward,?_,?_⟩
  · intro s
    exact Subtype.ext toLeft_disjSum_toRight
  · rintro ⟨s,t⟩
    simp [forward,backward]

theorem sum_Bcount [Fintype V] [Fintype W] [Finite E] [Finite F]
    (G : MultiGraph V E) (H : MultiGraph W F) :
    Bcount (graphSum G H) = Bcount G*Bcount H := by
  unfold Bcount selections
  rw [Nat.card_congr (sum_equiv G H),Nat.card_prod]

structure ForestData where
  Vert : Type
  Edge : Type
  [fv : Fintype Vert]
  [fe : Fintype Edge]
  graph : MultiGraph Vert Edge
attribute [instance] ForestData.fv ForestData.fe

def forest : List (List Bool) → ForestData
  | [] => {Vert := Empty,Edge := Empty,graph := ⟨Empty.elim,Empty.elim⟩}
  | ops::rest =>
    {Vert := (build ops).Vert ⊕ (forest rest).Vert,
      Edge := (build ops).Edge ⊕ (forest rest).Edge,
      graph := graphSum (build ops).graph (forest rest).graph}

def ForestData.B (P : ForestData) : ℕ := Bcount P.graph
def ForestData.n (P : ForestData) : ℕ := Nat.card P.Vert
def ForestData.m (P : ForestData) : ℕ := Nat.card P.Edge

theorem empty_Bcount : (forest []).B=1 := by
  change selections (GoodB ((forest []).graph)) = 1
  rw [selections_congr _ (fun s => s=∅)]
  · exact selections_equal_one _
  · intro s
    constructor
    · intro _
      ext x
      exact x.elim
    · intro _ v
      exact v.elim

theorem forest_product (L : List (List Bool)) :
    (forest L).B=(L.map (fun ops => (build ops).B)).prod ∧
    (forest L).m=(L.map (fun ops => (build ops).m)).sum ∧
    (forest L).n≤(forest L).m := by
  induction L with
  | nil =>
    exact ⟨empty_Bcount,by simp [ForestData.m,forest],by simp [ForestData.n,ForestData.m,forest]⟩
  | cons ops rest ih =>
    have hB : (forest (ops::rest)).B=(build ops).B*(forest rest).B :=
      sum_Bcount _ _
    have hm : (forest (ops::rest)).m=(build ops).m+(forest rest).m := by
      simp [ForestData.m,PathData.m,forest]
    have hn : (forest (ops::rest)).n=(build ops).n+(forest rest).n := by
      simp [ForestData.n,PathData.n,forest]
    have hsize := (build_size ops).2
    simp only [List.map_cons,List.prod_cons,List.sum_cons]
    exact ⟨by rw [hB,ih.1],by rw [hm,ih.2.1],by rw [hn,hm]; omega⟩

/-- Given coprime positive pairs, construct the actual disjoint looped paths,
with exact count product and exact sum of ordinary Euclidean quotient costs.
The existence of small-quotient pairs (KS) is deliberately not assumed here. -/
theorem factor_realization (pairs : List (ℕ×ℕ))
    (h : ∀ p ∈ pairs, 0<p.1 ∧ 0<p.2 ∧ Nat.Coprime p.1 p.2) :
    ∃ L : List (List Bool), (forest L).B=(pairs.map Prod.snd).prod ∧
      (forest L).m=(pairs.map (fun p => euclidQ p.1 p.2)).sum ∧
      (forest L).n≤(forest L).m := by
  induction pairs with
  | nil => exact ⟨[],empty_Bcount,by simp [ForestData.m,forest],by simp [ForestData.n,ForestData.m,forest]⟩
  | cons p ps ih =>
    obtain ⟨hr,hb,hc⟩ := h p (by simp)
    obtain ⟨ops,_,hB,hm,hn⟩ := actual_quotient_pair p.1 p.2 hr hb hc
    obtain ⟨L,hrestB,hrestm,hrestn⟩ := ih (fun q hq => h q (by simp [hq]))
    have hpB := (forest_product (ops::L)).1
    have hpm := (forest_product (ops::L)).2.1
    have hLprod := (forest_product L).1
    have hLsum := (forest_product L).2.1
    simp only [List.map_cons,List.prod_cons,List.sum_cons] at hpB hpm ⊢
    refine ⟨ops::L,?_,?_,(forest_product _).2.2⟩
    · rw [hpB,hB,← hLprod,hrestB]
    · rw [hpm,hm,← hLsum,hrestm]

/-- Literal finite selected edge subsets satisfying the source full-rank
independence criterion. This is the bicircular basis count when rank=|V|. -/
def fullRankCount [Fintype V] (G : MultiGraph V E) : ℕ :=
  selections (fun S => Indep G S ∧ S.card=Fintype.card V)

theorem fullRankCount_eq_Bcount [Fintype V] (G : MultiGraph V E) :
    fullRankCount G=Bcount G :=
  selections_congr _ _ (fun S => (unicycle_full_rank G S).symm)

theorem factor_fullRank_realization (pairs : List (ℕ×ℕ))
    (h : ∀ p ∈ pairs, 0<p.1 ∧ 0<p.2 ∧ Nat.Coprime p.1 p.2) :
    ∃ L : List (List Bool), fullRankCount (forest L).graph=(pairs.map Prod.snd).prod ∧
      (forest L).m+(forest L).n≤2*(pairs.map (fun p => euclidQ p.1 p.2)).sum := by
  obtain ⟨L,hB,hm,hn⟩ := factor_realization pairs h
  refine ⟨L,?_,by omega⟩
  rw [fullRankCount_eq_Bcount]
  exact hB

theorem independent_card_bound [Fintype V] (G : MultiGraph V E) (S : Finset E)
    (h : Indep G S) : S.card≤Fintype.card V := by
  classical
  let Q := Quotient (eqvSetoid G S)
  letI : Fintype Q := Fintype.ofFinite Q
  let f : V → Q := Quotient.mk _
  let a : Q → ℕ := fun c => (S.filter (fun e => f (G.src e)=c)).card
  let b : Q → ℕ := fun c => (univ.filter (fun v => f v=c)).card
  have hea (v : V) : a (f v)=ec G S v := by
    unfold a ec
    congr 1
    ext e
    simp only [mem_filter,compE]
    constructor <;> rintro ⟨he,hc⟩
    · exact ⟨he,conn_symm (Quotient.exact hc)⟩
    · exact ⟨he,Quotient.sound (conn_symm hc)⟩
  have hvb (v : V) : b (f v)=vc G S v := by
    unfold b vc
    congr 1
    ext w
    simp only [mem_filter,compV,mem_univ,true_and]
    exact ⟨fun h => conn_symm (Quotient.exact h), fun h => Quotient.sound (conn_symm h)⟩
  have hsumE : S.card=∑ c : Q, a c := by
    exact card_eq_sum_card_fiberwise (f := fun e => f (G.src e)) (t := univ) (fun _ _ => mem_univ _)
  have hsumV : Fintype.card V=∑ c : Q,b c := by
    rw [← card_univ]
    exact card_eq_sum_card_fiberwise (f := f) (t := univ) (fun _ _ => mem_univ _)
  rw [hsumE,hsumV]
  apply sum_le_sum
  intro c _
  obtain ⟨x,rfl⟩ := Quotient.exists_rep c
  rw [hea,hvb]
  exact h x

/-- Maximum-cardinality independent edge subsets, the bases in the bicircular
matroid convention. No matroid connectivity premise is imposed. -/
def MaxBasis [Fintype V] (G : MultiGraph V E) (S : Finset E) : Prop :=
  Indep G S ∧ ∀ T, Indep G T → T.card ≤ S.card

def basisCount [Fintype V] (G : MultiGraph V E) : ℕ := selections (MaxBasis G)

theorem basis_iff_unicycle_of_exists [Fintype V] (G : MultiGraph V E)
    (hex : ∃ T, GoodB G T) (S : Finset E) : MaxBasis G S ↔ GoodB G S := by
  obtain ⟨T,hT⟩ := hex
  obtain ⟨hTi,hTc⟩ := (unicycle_full_rank G T).mp hT
  rw [unicycle_full_rank]
  constructor
  · rintro ⟨hS,hmax⟩
    have hle := independent_card_bound G S hS
    have hge := hmax T hTi
    exact ⟨hS,by omega⟩
  · rintro ⟨hS,hcard⟩
    exact ⟨hS,fun X hX => by rw [hcard]; exact independent_card_bound G X hX⟩

theorem basisCount_eq_Bcount_of_positive [Fintype V] [Finite E] (G : MultiGraph V E)
    (hpos : 0<Bcount G) : basisCount G=Bcount G := by
  have hpos' : 0<Nat.card {S : Finset E // GoodB G S} := hpos
  obtain ⟨a⟩ := Finite.card_pos_iff.mp hpos'
  exact selections_congr _ _ (basis_iff_unicycle_of_exists G ⟨a.val,a.prop⟩)

theorem factor_basis_realization (pairs : List (ℕ×ℕ))
    (h : ∀ p ∈ pairs, 0<p.1 ∧ 0<p.2 ∧ Nat.Coprime p.1 p.2) :
    ∃ L : List (List Bool), basisCount (forest L).graph=(pairs.map Prod.snd).prod ∧
      (forest L).m+(forest L).n≤2*(pairs.map (fun p => euclidQ p.1 p.2)).sum := by
  obtain ⟨L,hB,hm,hn⟩ := factor_realization pairs h
  have hpall : ∀ ps : List (ℕ×ℕ), (∀ p ∈ ps, 0<p.2) → 0<(ps.map Prod.snd).prod := by
    intro ps
    induction ps with
    | nil => simp
    | cons p ps ih =>
      intro hh
      simp only [List.map_cons,List.prod_cons]
      exact Nat.mul_pos (hh p (by simp)) (ih (fun q hq => hh q (by simp [hq])))
  have hpos := hpall pairs (fun p hp => (h p hp).2.1)
  have hp : 0<Bcount (forest L).graph := by
    change 0<(forest L).B
    rwa [hB]
  refine ⟨L,(basisCount_eq_Bcount_of_positive _ hp).trans hB,by omega⟩

theorem all_positive_basis_counts (b : ℕ) (hb : 0<b) :
    ∃ ops : List Bool, basisCount (build ops).graph=b := by
  obtain ⟨ops,hB⟩ := all_positive_counts b hb
  have hp : 0<Bcount (build ops).graph := by change 0<(build ops).B; omega
  exact ⟨ops,(basisCount_eq_Bcount_of_positive _ hp).trans hB⟩

theorem lift_univ_true [Fintype E] :
    liftSet (univ : Finset E) true = univ := by
  classical
  ext (_|e) <;> simp [liftSet]

theorem build_connected_loop (ops : List Bool) :
    (∀ v : (build ops).Vert, Conn (build ops).graph univ (build ops).root v) ∧
    (∃ e : (build ops).Edge, (build ops).graph.src e=(build ops).graph.dst e) := by
  induction ops with
  | nil =>
    constructor
    · intro v
      cases v
      exact conn_refl _ _ _
    · exact ⟨(),rfl⟩
  | cons a ops ih =>
    cases a
    · change (∀ v : Option (build ops).Vert,
        Conn (addBridge (build ops).graph (build ops).root) univ none v) ∧ _
      constructor
      · rintro (_|v)
        · exact conn_refl _ _ _
        · rw [← lift_univ_true]
          exact (conn_bridge_none_iff _ _ _ true v).mpr ⟨rfl,ih.1 v⟩
      · obtain ⟨e,he⟩ := ih.2
        exact ⟨some e,congrArg some he⟩
    · change (∀ v : (build ops).Vert, Conn (addLoop (build ops).graph (build ops).root)
        univ (build ops).root v) ∧ _
      constructor
      · intro v
        rw [← lift_univ_true]
        exact (conn_loop_iff _ _ _ true _ _).mpr (ih.1 v)
      · exact ⟨none,rfl⟩

theorem sum_log_le_log_prod (ps : List ℕ) (hp : ∀ p ∈ ps, 0<p) :
    (ps.map (Nat.log 2)).sum ≤ Nat.log 2 ps.prod := by
  have aux : ∀ ps : List ℕ, (∀ p ∈ ps, 0<p) →
      2^((ps.map (Nat.log 2)).sum) ≤ ps.prod := by
    intro ps
    induction ps with
    | nil => simp
    | cons p ps ih =>
      intro h
      simp only [List.map_cons,List.sum_cons,List.prod_cons,pow_add]
      exact Nat.mul_le_mul (Nat.pow_log_le_self 2 (by have := h p (by simp); omega))
        (ih (fun q hq => h q (by simp [hq])))
  exact Nat.le_log_of_pow_le (by decide) (aux ps hp)

theorem sum_map_mul_bound (ps : List ℕ) (f : ℕ→ℕ) (K : ℕ)
    (h : ∀ p ∈ ps, f p ≤ K*Nat.log 2 p) :
    (ps.map f).sum ≤ K*(ps.map (Nat.log 2)).sum := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have h₁ := h p (by simp)
    have h₂ := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons,List.sum_cons,Nat.mul_add]
    omega

/-- Exact transfer of the imported prime quotient-budget premise to all
positive integer basis counts, with a uniform logarithm-loglogarithm bound.
The numerical premise is the KS theorem (after changing log base/constants). -/
theorem conditional_prime_quotient_concise (C : ℕ)
    (hKS : ∀ p : ℕ, p.Prime → ∃ r, 0<r ∧ Nat.Coprime r p ∧
      euclidQ r p ≤ C*(Nat.log 2 p)*(1+Nat.log 2 (1+Nat.log 2 p)))
    (k : ℕ) (hk : 0<k) :
    ∃ L : List (List Bool), basisCount (forest L).graph=k ∧
      (forest L).m+(forest L).n ≤ 2*C*(Nat.log 2 k)*(1+Nat.log 2 (1+Nat.log 2 k)) := by
  classical
  let ps := k.primeFactorsList
  let r : ℕ → ℕ := fun p => if hp : p.Prime then Classical.choose (hKS p hp) else 1
  have hr (p : ℕ) (hp : p.Prime) : 0<r p ∧ Nat.Coprime (r p) p ∧
      euclidQ (r p) p ≤ C*(Nat.log 2 p)*(1+Nat.log 2 (1+Nat.log 2 p)) := by
    have he : r p = Classical.choose (hKS p hp) := by simp [r,hp]
    rw [he]
    exact Classical.choose_spec (hKS p hp)
  let pairs := ps.map (fun p => (r p,p))
  have hpairs : ∀ q ∈ pairs, 0<q.1 ∧ 0<q.2 ∧ Nat.Coprime q.1 q.2 := by
    intro q hq
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hq
    have hprime := Nat.prime_of_mem_primeFactorsList hp
    exact ⟨(hr p hprime).1,hprime.pos,(hr p hprime).2.1⟩
  obtain ⟨L,hB,hsize⟩ := factor_basis_realization pairs hpairs
  have hprod : ps.prod=k := Nat.prod_primeFactorsList hk.ne'
  have hB' : basisCount (forest L).graph=k := by simpa [pairs,List.map_map,Function.comp_def,hprod] using hB
  have hsize' : (forest L).m+(forest L).n≤2*(ps.map (fun p => euclidQ (r p) p)).sum := by
    simpa [pairs,List.map_map] using hsize
  have hlog := sum_log_le_log_prod ps (fun p hp => (Nat.prime_of_mem_primeFactorsList hp).pos)
  rw [hprod] at hlog
  let K := C*(1+Nat.log 2 (1+Nat.log 2 k))
  have hbound : ∀ p ∈ ps, euclidQ (r p) p ≤ K*Nat.log 2 p := by
    intro p hp
    have hprime := Nat.prime_of_mem_primeFactorsList hp
    have hpk : p≤k := Nat.le_of_dvd hk (Nat.dvd_of_mem_primeFactorsList hp)
    have hlogpk := Nat.log_mono_right (b := 2) hpk
    have hloglog : Nat.log 2 (1+Nat.log 2 p) ≤ Nat.log 2 (1+Nat.log 2 k) :=
      Nat.log_mono_right (by omega)
    calc
      _ ≤ C*(Nat.log 2 p)*(1+Nat.log 2 (1+Nat.log 2 p)) := (hr p hprime).2.2
      _ ≤ C*(Nat.log 2 p)*(1+Nat.log 2 (1+Nat.log 2 k)) := Nat.mul_le_mul_left _ (by omega)
      _ = K*Nat.log 2 p := by dsimp [K]; ring
  have hs := sum_map_mul_bound ps (fun p => euclidQ (r p) p) K hbound
  have hscaled := hs.trans (Nat.mul_le_mul_left K hlog)
  have hscaled2 := Nat.mul_le_mul_left 2 hscaled
  refine ⟨L,hB',hsize'.trans (hscaled2.trans_eq ?_)⟩
  dsimp [K]
  ring

end
end BicircularPath

#print axioms BicircularPath.conn_refl
#print axioms BicircularPath.conn_symm
#print axioms BicircularPath.conn_trans
#print axioms BicircularPath.conn_map
#print axioms BicircularPath.conn_edge
#print axioms BicircularPath.some_mem_liftSet
#print axioms BicircularPath.none_mem_liftSet
#print axioms BicircularPath.loop_src_none
#print axioms BicircularPath.loop_src_some
#print axioms BicircularPath.bridge_src_none
#print axioms BicircularPath.bridge_src_some
#print axioms BicircularPath.conn_loop_iff
#print axioms BicircularPath.conn_bridge_some_iff
#print axioms BicircularPath.conn_bridge_false_sameSide
#print axioms BicircularPath.conn_bridge_none_iff
#print axioms BicircularPath.conn_congr_left
#print axioms BicircularPath.compV_congr
#print axioms BicircularPath.compE_congr
#print axioms BicircularPath.vc_congr
#print axioms BicircularPath.ec_congr
#print axioms BicircularPath.vc_loop
#print axioms BicircularPath.ec_loop
#print axioms BicircularPath.vc_bridge_some
#print axioms BicircularPath.ec_bridge_some
#print axioms BicircularPath.bridge_none_false
#print axioms BicircularPath.bridge_none_true
#print axioms BicircularPath.loop_B_false
#print axioms BicircularPath.loop_R_false
#print axioms BicircularPath.loop_B_true
#print axioms BicircularPath.loop_R_true_impossible
#print axioms BicircularPath.bridge_B_false_impossible
#print axioms BicircularPath.bridge_R_false
#print axioms BicircularPath.bridge_B_true
#print axioms BicircularPath.bridge_R_true
#print axioms BicircularPath.liftSet_erase
#print axioms BicircularPath.erase_liftSet
#print axioms BicircularPath.selections_split
#print axioms BicircularPath.selections_congr
#print axioms BicircularPath.selections_zero
#print axioms BicircularPath.addLoop_counts
#print axioms BicircularPath.addBridge_counts
#print axioms BicircularPath.addLoop_lower
#print axioms BicircularPath.addBridge_lower
#print axioms BicircularPath.base_vc
#print axioms BicircularPath.base_ec
#print axioms BicircularPath.base_R_iff
#print axioms BicircularPath.base_B_iff
#print axioms BicircularPath.selections_equal_one
#print axioms BicircularPath.base_counts
#print axioms BicircularPath.loop_counts
#print axioms BicircularPath.bridge_counts
#print axioms BicircularPath.build_size
#print axioms BicircularPath.coprime_pair_realization
#print axioms BicircularPath.actual_pair_size
#print axioms BicircularPath.unicycle_full_rank
#print axioms BicircularPath.euclidQ_step
#print axioms BicircularPath.euclidQ_comm
#print axioms BicircularPath.euclidQ_sub_left
#print axioms BicircularPath.subCost_eq_quotient
#print axioms BicircularPath.actual_quotient_pair
#print axioms BicircularPath.all_positive_counts
#print axioms BicircularPath.sum_src_left
#print axioms BicircularPath.sum_src_right
#print axioms BicircularPath.conn_sum_left_iff
#print axioms BicircularPath.conn_sum_right_iff
#print axioms BicircularPath.conn_sum_no_cross
#print axioms BicircularPath.sum_vc_left
#print axioms BicircularPath.sum_vc_right
#print axioms BicircularPath.sum_ec_left
#print axioms BicircularPath.sum_ec_right
#print axioms BicircularPath.sum_goodB_iff
#print axioms BicircularPath.sum_Bcount
#print axioms BicircularPath.empty_Bcount
#print axioms BicircularPath.forest_product
#print axioms BicircularPath.factor_realization
#print axioms BicircularPath.fullRankCount_eq_Bcount
#print axioms BicircularPath.factor_fullRank_realization
#print axioms BicircularPath.independent_card_bound
#print axioms BicircularPath.basis_iff_unicycle_of_exists
#print axioms BicircularPath.basisCount_eq_Bcount_of_positive
#print axioms BicircularPath.factor_basis_realization
#print axioms BicircularPath.all_positive_basis_counts
#print axioms BicircularPath.lift_univ_true
#print axioms BicircularPath.build_connected_loop
#print axioms BicircularPath.sum_log_le_log_prod
#print axioms BicircularPath.sum_map_mul_bound
#print axioms BicircularPath.conditional_prime_quotient_concise
