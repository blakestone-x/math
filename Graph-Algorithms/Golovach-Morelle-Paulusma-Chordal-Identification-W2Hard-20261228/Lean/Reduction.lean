import Complete
import Mathlib.Tactic.Ring

namespace ChordalId
open Finset
variable {A : Type*}

def CycAdj {n : ℕ} (i j : Fin n) : Prop :=
  i.val + 1 = j.val ∨ j.val + 1 = i.val ∨
  (i.val = 0 ∧ j.val + 1 = n) ∨ (j.val = 0 ∧ i.val + 1 = n)

def Chordal (R : A → A → Prop) : Prop :=
  ∀ (n : ℕ), 4 ≤ n → ∀ v : Fin n → A, Function.Injective v →
    ¬ (∀ i j, i ≠ j → (R (v i) (v j) ↔ CycAdj i j))

theorem cyc_neighbors {n : ℕ} (hn : 4 ≤ n) (i : Fin n) :
    ∃ j k : Fin n, i ≠ j ∧ i ≠ k ∧ j ≠ k ∧ CycAdj i j ∧ CycAdj i k ∧ ¬ CycAdj j k := by
  let j : Fin n := ⟨if i.val = 0 then n-1 else i.val-1, by split <;> omega⟩
  let k : Fin n := ⟨if i.val+1=n then 0 else i.val+1, by split <;> omega⟩
  refine ⟨j,k,?_,?_,?_,?_,?_,?_⟩
  all_goals simp only [ne_eq,Fin.ext_iff,CycAdj,j,k]
  all_goals split_ifs <;> (try simp_all) <;> omega

theorem later_clique_chordal {R : A → A → Prop} {r : A → ℕ}
    (h : LaterClique R r) : Chordal R := by
  intro n hn v hinj he
  classical
  have hne : (univ.image (r ∘ v)).Nonempty := by
    refine ⟨r (v ⟨0,by omega⟩),mem_image.mpr ⟨⟨0,by omega⟩,mem_univ _,rfl⟩⟩
  obtain ⟨i,_,hi⟩ := mem_image.mp (min'_mem _ hne)
  obtain ⟨j,k,hij,hik,hjk,ha,hb,hc⟩ := cyc_neighbors hn i
  have hmin (t : Fin n) : r (v i) ≤ r (v t) := by
    have ht := min'_le (univ.image (r ∘ v)) (r (v t)) (mem_image.mpr ⟨t,mem_univ _,rfl⟩)
    simpa [←hi] using ht
  exact hc ((he j k hjk).mp
    (h _ _ _ (fun hh => hjk (hinj hh)) ((he i j hij).mpr ha) ((he i k hik).mpr hb) (hmin j) (hmin k)))

def quad (w x y z : A) : Fin 4 → A
| ⟨0,_⟩ => w
| ⟨1,_⟩ => x
| ⟨2,_⟩ => y
| ⟨3,_⟩ => z

theorem chordal_noC4 {R : A → A → Prop} (hs : Symmetric R) (h : Chordal R) : NoC4 R := by
  intro w x y z hwx hwy hwz hxy hxz hyz e1 e2 e3 e4
  by_contra hn
  push Not at hn
  have hi : Function.Injective (quad w x y z) := by
    intro i j he
    fin_cases i <;> fin_cases j <;> simp [quad] at he ⊢ <;> tauto
  have hh : ∀ i j, i ≠ j → (R (quad w x y z i) (quad w x y z j) ↔ CycAdj i j) := by
    intro i j hij
    have e1' := hs e1
    have e2' := hs e2
    have e3' := hs e3
    have e4' := hs e4
    have hn1 : ¬ R y w := fun a => hn.1 (hs a)
    have hn2 : ¬ R z x := fun a => hn.2 (hs a)
    fin_cases i <;> fin_cases j <;> simp [quad,CycAdj] at hij ⊢ <;> tauto
  exact h 4 (by decide) _ hi hh

variable {U J B : Type*} [Fintype U] [DecidableEq U] [Fintype J] [DecidableEq J] [DecidableEq B]
variable {L : ℕ}

omit [Fintype U] [DecidableEq U] [Fintype J] [DecidableEq J] in
theorem adj_symm (S : J → Finset U) : Symmetric (Adj (L:=L) S) := by
  intro x y h
  cases x with
  | inl x => cases y with
    | inl y => exact Ne.symm h
    | inr y => cases x <;> exact h
  | inr x => cases y with
    | inl y => cases y <;> exact h
    | inr y =>
      obtain ⟨j,l,i⟩ := x
      obtain ⟨j',l',i'⟩ := y
      simp only [Adj] at h ⊢
      exact ⟨h.1.symm,h.2.1.symm,by rcases h.2.2 with h' | h' <;> tauto⟩

omit [Fintype U] [DecidableEq U] [Fintype J] [DecidableEq J] [DecidableEq B] in
theorem qadj_symm (S : J → Finset U) (f : V U J L → B) : Symmetric (QAdj S f) := by
  intro x y h
  obtain ⟨hne,v,w,hv,hw,he⟩ := h
  exact ⟨hne.symm,w,v,hw,hv,adj_symm S he⟩

theorem reduction (S : J → Finset U) (k : ℕ) (hL : 2*k < L) :
  (∃ H : Finset U, H.card ≤ k ∧ ∀ j, ∃ x ∈ H, x ∈ S j) ↔
  (∃ f : V U J L → V U J L, cost f ≤ k ∧ Chordal (QAdj S f)) := by
  constructor
  · rintro ⟨H,hcard,hH⟩
    exact ⟨merge H,by rwa [merge_cost],later_clique_chordal (merge_later_clique hH)⟩
  · rintro ⟨f,hcard,hch⟩
    exact ⟨extract f,soundness S f hcard hL (chordal_noC4 (qadj_symm S f) hch)⟩

theorem exact_optimum_transfer (S : J → Finset U) (hS : ∀ j, (S j).Nonempty)
    (f : V U J (2*Fintype.card U+1) → B) (hch : Chordal (QAdj S f)) :
  ∃ H : Finset U, H.card ≤ cost f ∧ ∀ j, ∃ x ∈ H, x ∈ S j := by
  by_cases h : cost f ≤ Fintype.card U
  · exact ⟨extract f,soundness S f (le_refl _) (by omega) (chordal_noC4 (qadj_symm S f) hch)⟩
  · refine ⟨univ,by simp; omega,?_⟩
    intro j
    obtain ⟨x,hx⟩ := hS j
    exact ⟨x,mem_univ _,hx⟩

theorem cost_eq_card_sub {X : Type*} [Fintype X] (f : X → B) :
    cost f = Fintype.card X - (univ.image f).card := by
  classical
  unfold cost
  rw [sum_tsub_distrib _ (f := fun y => (fiber f y).card) (g := fun _ => 1)]
  · have hc := card_eq_sum_card_fiberwise (f:=f) (s:=univ) (t:=univ.image f)
        (fun x _ => mem_image_of_mem f (mem_univ x))
    simp only [card_univ] at hc
    rw [hc]
    simp [fiber]
  · intro y hy
    obtain ⟨x,_,rfl⟩ := mem_image.mp hy
    exact card_pos.mpr ⟨x,by simp [mem_fiber]⟩

omit [DecidableEq U] [DecidableEq J] in
theorem vertex_card : Fintype.card (V U J L) = Fintype.card U + 1 + 3*Fintype.card J*L := by
  simp [V,Fintype.card_sum,Fintype.card_option,Fintype.card_prod]
  ring

theorem exact_optimum_iff (S : J → Finset U) (hS : ∀ j, (S j).Nonempty) (k : ℕ) :
  (∃ H : Finset U, H.card ≤ k ∧ ∀ j, ∃ x ∈ H, x ∈ S j) ↔
  (∃ f : V U J (2*Fintype.card U+1) → V U J (2*Fintype.card U+1),
      cost f ≤ k ∧ Chordal (QAdj S f)) := by
  constructor
  · rintro ⟨H,hcard,hH⟩
    exact ⟨merge H,by rwa [merge_cost],later_clique_chordal (merge_later_clique hH)⟩
  · rintro ⟨f,hcard,hch⟩
    obtain ⟨H,hH,hh⟩ := exact_optimum_transfer S hS f hch
    exact ⟨H,hH.trans hcard,hh⟩

#print axioms CycAdj
#print axioms Chordal
#print axioms cyc_neighbors
#print axioms later_clique_chordal
#print axioms quad
#print axioms chordal_noC4
#print axioms adj_symm
#print axioms qadj_symm
#print axioms reduction
#print axioms exact_optimum_transfer
#print axioms cost_eq_card_sub
#print axioms vertex_card
#print axioms exact_optimum_iff

end ChordalId
