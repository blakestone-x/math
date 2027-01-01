import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Data.Fin.SuccPred
import Mathlib.Tactic
namespace ChanPakInsertion
open Equiv
open scoped BigOperators
variable {α:Type*}

def insertRank {n:ℕ} (q:α≃Fin n) (t:Fin (n+1)):Option α≃Fin (n+1) :=
  (optionCongr q).trans (finSuccEquiv' t).symm

@[simp] theorem insert_none {n:ℕ} (q:α≃Fin n) (t:Fin (n+1)):
    insertRank q t none=t:=rfl
@[simp] theorem insert_some {n:ℕ} (q:α≃Fin n) (t:Fin (n+1)) (x:α):
    insertRank q t (some x)=t.succAbove (q x):=rfl

def removeRank {n:ℕ} (γ:Option α≃Fin (n+1)):α≃Fin n :=
  (γ.trans (finSuccEquiv' (γ none))).removeNone

theorem remove_some {n:ℕ} (γ:Option α≃Fin (n+1)) (x:α):
    insertRank (removeRank γ) (γ none) (some x)=γ (some x) := by
  let e:=γ.trans (finSuccEquiv' (γ none))
  have hn:e (some x)≠none:=fun H=>Option.some_ne_none x (e.injective (H.trans (by simp [e])))
  have hs:∃j,e (some x)=some j:=by cases he:e (some x) <;> simp [he] at *
  have H:=e.removeNone_some hs
  change some (removeRank γ x)=finSuccEquiv' (γ none) (γ (some x)) at H
  have HH:=congrArg (finSuccEquiv' (γ none)).symm H
  simpa using HH

theorem insert_remove {n:ℕ} (γ:Option α≃Fin (n+1)):
    insertRank (removeRank γ) (γ none)=γ := by
  apply Equiv.ext
  intro x
  cases x
  · rfl
  · exact remove_some γ _

theorem remove_insert {n:ℕ} (q:α≃Fin n) (t:Fin (n+1)):
    removeRank (insertRank q t)=q := by
  apply Equiv.ext
  intro x
  have H:=remove_some (insertRank q t) x
  simp only [insert_none,insert_some] at H
  exact Fin.succAbove_right_injective H

def rankInsertionEquiv (n:ℕ): (Option α≃Fin (n+1)) ≃ (α≃Fin n) × Fin (n+1) where
  toFun γ:=(removeRank γ,γ none)
  invFun z:=insertRank z.1 z.2
  left_inv:=insert_remove
  right_inv z:=by rcases z with ⟨q,t⟩; simp [remove_insert]

def validRank {n:ℕ} (r:α→α→Prop) (q:α≃Fin n):Prop := ∀x y,r x y→q x<q y

def markedRel (r:α→α→Prop) (L U:α→Prop):Option α→Option α→Prop
| some x,some y=>r x y
| some x,none=>L x
| none,some y=>U y
| none,none=>False

def validGap {n:ℕ} (L U:α→Prop) (q:α≃Fin n) (t:Fin (n+1)):Prop :=
  (∀x,L x→(q x).val<t.val) ∧ (∀x,U x→t.val≤(q x).val)

theorem insert_valid_iff {n:ℕ} (r:α→α→Prop) (L U:α→Prop) (q:α≃Fin n) (t:Fin (n+1)):
    validRank (markedRel r L U) (insertRank q t)↔validRank r q ∧ validGap L U q t := by
  constructor
  · intro H
    refine ⟨?_,?_,?_⟩
    · intro x y h
      have HH:=H (some x) (some y) h
      simpa [insert_some] using HH
    · intro x hx
      have HH:=H (some x) none hx
      rw [insert_some,insert_none,Fin.succAbove_lt_iff_castSucc_lt] at HH
      exact HH
    · intro y hy
      have HH:=H none (some y) hy
      rw [insert_some,insert_none,Fin.lt_succAbove_iff_le_castSucc] at HH
      exact HH
  · rintro ⟨hr,hL,hU⟩ x y h
    cases x <;> cases y
    · exact False.elim h
    · rw [insert_none,insert_some,Fin.lt_succAbove_iff_le_castSucc]; exact hU _ h
    · rw [insert_none,insert_some,Fin.succAbove_lt_iff_castSucc_lt]; exact hL _ h
    · simpa [insert_some] using (hr _ _ h)

def Orders (r:α→α→Prop) (n:ℕ):= {q:α≃Fin n // validRank r q}

noncomputable instance [Fintype α] {r:α→α→Prop} {n:ℕ}:Fintype (Orders r n) := by
  classical
  unfold Orders
  infer_instance

noncomputable def orderInsertionEquiv (r:α→α→Prop) (L U:α→Prop) (n:ℕ):
    Orders (markedRel r L U) (n+1) ≃ Σ q:Orders r n,{t:Fin (n+1) // validGap L U q.val t} where
  toFun γ:=by
    have h:(validRank r (removeRank γ.val))∧validGap L U (removeRank γ.val) (γ.val none):=
      (insert_valid_iff r L U _ _).mp ((insert_remove γ.val).symm ▸ γ.property)
    exact ⟨⟨removeRank γ.val,h.1⟩,γ.val none,h.2⟩
  invFun z:=⟨insertRank z.1.val z.2.val,(insert_valid_iff _ _ _ _ _).2 ⟨z.1.property,z.2.property⟩⟩
  left_inv γ:=Subtype.ext (insert_remove γ.val)
  right_inv z:=by
    obtain ⟨q,t⟩:=z
    apply Sigma.ext
    · exact Subtype.ext (remove_insert q.val t.val)
    · apply (Subtype.heq_iff_coe_eq (fun x=>by
        change validGap L U (removeRank (insertRank q.val t.val)) x↔validGap L U q.val x
        rw [remove_insert])).2
      rfl

@[implicit_reducible] noncomputable def gapFintype {n:ℕ} {L U:α→Prop} (q:α≃Fin n):
    Fintype {t:Fin (n+1) // validGap L U q t} := by classical infer_instance

theorem insertion_count [Fintype α] (r:α→α→Prop) (L U:α→Prop) (n:ℕ):
    Fintype.card (Orders (markedRel r L U) (n+1))=
      ∑q:Orders r n,@Fintype.card {t:Fin (n+1) // validGap L U q.val t} (gapFintype q.val) := by
  classical
  letI (q:Orders r n):Fintype {t:Fin (n+1) // validGap L U q.val t}:=gapFintype q.val
  rw [Fintype.card_congr (orderInsertionEquiv r L U n),Fintype.card_sigma]
end ChanPakInsertion
#print axioms ChanPakInsertion.insert_none
#print axioms ChanPakInsertion.insert_some
#print axioms ChanPakInsertion.remove_some
#print axioms ChanPakInsertion.insert_remove
#print axioms ChanPakInsertion.remove_insert
#print axioms ChanPakInsertion.insert_valid_iff
#print axioms ChanPakInsertion.insertion_count
