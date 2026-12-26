import Mathlib.Tactic
import Mathlib.Data.Finset.Max
open Finset
set_option linter.unusedSectionVars false
namespace DubachPairs
variable {α : Type*} [DecidableEq α]
def chain (rel : α → α → Prop) (S : Finset α) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, x ≠ y → rel x y ∨ rel y x

def attainable (rel : α → α → Prop) (P : Finset α) (k : ℕ) : Prop :=
  ∃ S : Finset α, S ⊆ P ∧ chain rel S ∧ k ≤ S.card

theorem attainable_mono {rel : α → α → Prop} {P Q : Finset α} {k : ℕ}
    (hPQ : P ⊆ Q) (h : attainable rel P k) : attainable rel Q k := by
  rcases h with ⟨S,hS,hC,hk⟩
  exact ⟨S, hS.trans hPQ, hC,hk⟩

theorem pair_attainable_iff {rel : α → α → Prop} (P : Finset α) (a b : α) (k : ℕ)
    (hab : a ≠ b) (h₁ : ¬rel a b) (h₂ : ¬rel b a) :
    attainable rel (insert a (insert b P)) k ↔
      attainable rel (insert a P) k ∨ attainable rel (insert b P) k := by
  constructor
  · rintro ⟨S,hS,hC,hk⟩
    by_cases ha : a ∈ S
    · have hb : b ∉ S := fun hb => (hC a ha b hb hab).elim h₁ h₂
      left
      refine ⟨S, ?_, hC,hk⟩
      intro x hx
      have hh := hS hx
      simp only [mem_insert] at hh ⊢
      rcases hh with h | h | h
      · exact Or.inl h
      · exact False.elim (hb (h ▸ hx))
      · exact Or.inr h
    · right
      refine ⟨S, ?_, hC,hk⟩
      intro x hx
      have hh := hS hx
      simp only [mem_insert] at hh ⊢
      rcases hh with h | h
      · exact False.elim (ha (h ▸ hx))
      · exact h
  · intro h
    rcases h with h | h
    · exact attainable_mono (by intro x hx; simp only [mem_insert] at hx ⊢; tauto) h
    · exact attainable_mono (by intro x hx; simp [hx]) h

noncomputable def obs (rel : α → α → Prop) (k : ℕ) (P : Finset α) : ℝ := by
  classical
  exact if attainable rel P k then 1 else 0

theorem obs_mono (rel : α → α → Prop) (k : ℕ) {P Q : Finset α} (h : P ⊆ Q) :
    obs rel k P ≤ obs rel k Q := by
  classical
  unfold obs
  split_ifs with hP hQ hQ
  · norm_num
  · exact False.elim (hQ (attainable_mono h hP))
  · norm_num
  · norm_num

theorem obs_pair_cross (rel : α → α → Prop) (k : ℕ) (P : Finset α) (a b : α)
    (hab : a ≠ b) (h₁ : ¬rel a b) (h₂ : ¬rel b a) :
    obs rel k (insert a (insert b P)) + obs rel k P ≤
      obs rel k (insert a P) + obs rel k (insert b P) := by
  classical
  have hh := pair_attainable_iff P a b k hab h₁ h₂
  have hA : attainable rel P k → attainable rel (insert a P) k :=
    attainable_mono (subset_insert _ _)
  have hB : attainable rel P k → attainable rel (insert b P) k :=
    attainable_mono (subset_insert _ _)
  unfold obs
  rw [hh]
  split_ifs <;> norm_num <;> tauto

def paired (p : ℝ) (a b : α) (f : Finset α → ℝ) (P : Finset α) : ℝ :=
  (1-p)*f P + p*f (insert a (insert b P))

def independent (p : ℝ) (a b : α) (f : Finset α → ℝ) (P : Finset α) : ℝ :=
  (1-p)^2*f P + p*(1-p)*f (insert a P) +
    p*(1-p)*f (insert b P) + p^2*f (insert a (insert b P))

theorem paired_le_independent (p : ℝ) (a b : α) (f : Finset α → ℝ) (P : Finset α)
    (hp : 0 ≤ p) (hp1 : p ≤ 1)
    (hc : f (insert a (insert b P)) + f P ≤ f (insert a P) + f (insert b P)) :
    paired p a b f P ≤ independent p a b f P := by
  unfold paired independent
  have h := mul_nonneg (mul_nonneg hp (sub_nonneg.mpr hp1))
    (sub_nonneg.mpr hc)
  linarith only [show
      (1-p)^2*f P + p*(1-p)*f (insert a P) + p*(1-p)*f (insert b P) +
      p^2*f (insert a (insert b P)) - ((1-p)*f P + p*f (insert a (insert b P))) =
      p*(1-p)*(f (insert a P) + f (insert b P) -
      (f (insert a (insert b P)) + f P)) by ring, h]
def cross (rel : α → α → Prop) (f : Finset α → ℝ) : Prop :=
  ∀ P a b, a ≠ b → ¬rel a b → ¬rel b a →
    f (insert a (insert b P)) + f P ≤ f (insert a P) + f (insert b P)

theorem cross_insert (rel : α → α → Prop) (f : Finset α → ℝ)
    (hc : cross rel f) (c : α) : cross rel (fun P => f (insert c P)) := by
  intro P a b hab h₁ h₂
  simpa only [insert_comm] using hc (insert c P) a b hab h₁ h₂

theorem cross_add (rel : α → α → Prop) (f g : Finset α → ℝ)
    (hf : cross rel f) (hg : cross rel g) :
    cross rel (fun P => f P + g P) := by
  intro P a b hab h₁ h₂
  have H := hf P a b hab h₁ h₂
  have G := hg P a b hab h₁ h₂
  dsimp
  linarith

theorem cross_smul (rel : α → α → Prop) (f : Finset α → ℝ)
    (hf : cross rel f) (p : ℝ) (hp : 0 ≤ p) :
    cross rel (fun P => p*f P) := by
  intro P a b hab h₁ h₂
  have H := mul_le_mul_of_nonneg_left (hf P a b hab h₁ h₂) hp
  dsimp
  linarith only [H, mul_add p (f (insert a (insert b P))) (f P),
    mul_add p (f (insert a P)) (f (insert b P))]

theorem cross_independent (rel : α → α → Prop) (f : Finset α → ℝ)
    (hf : cross rel f) (p : ℝ) (hp : 0 ≤ p) (hp1 : p ≤ 1) (a b : α) :
    cross rel (independent p a b f) := by
  unfold independent
  apply cross_add
  · apply cross_add
    · apply cross_add
      · exact cross_smul rel f hf _ (sq_nonneg _)
      · exact cross_smul rel _ (cross_insert rel f hf a) _ (mul_nonneg hp (sub_nonneg.mpr hp1))
    · exact cross_smul rel _ (cross_insert rel f hf b) _ (mul_nonneg hp (sub_nonneg.mpr hp1))
  · exact cross_smul rel _ (cross_insert rel _ (cross_insert rel f hf a) b) _ (sq_nonneg _)

theorem paired_mono (p : ℝ) (hp : 0 ≤ p) (hp1 : p ≤ 1) (a b : α)
    (f g : Finset α → ℝ) (h : ∀ P, f P ≤ g P) (P : Finset α) :
    paired p a b f P ≤ paired p a b g P := by
  unfold paired
  exact add_le_add (mul_le_mul_of_nonneg_left (h P) (sub_nonneg.mpr hp1))
    (mul_le_mul_of_nonneg_left (h _) hp)

structure cluster (α : Type*) where
  p : ℝ
  a : α
  b : α

def cluster.Valid (rel : α → α → Prop) (c : cluster α) : Prop :=
  0 ≤ c.p ∧ c.p ≤ 1 ∧ c.a ≠ c.b ∧ ¬rel c.a c.b ∧ ¬rel c.b c.a

def pairFold (cs : List (cluster α)) (f : Finset α → ℝ) : Finset α → ℝ :=
  match cs with
  | [] => f
  | c::cs => paired c.p c.a c.b (pairFold cs f)

def indFold (cs : List (cluster α)) (f : Finset α → ℝ) : Finset α → ℝ :=
  match cs with
  | [] => f
  | c::cs => independent c.p c.a c.b (indFold cs f)

theorem cross_indFold (rel : α → α → Prop) (cs : List (cluster α)) (f : Finset α → ℝ)
    (hf : cross rel f) (hs : ∀ c ∈ cs, c.Valid rel) :
    cross rel (indFold cs f) := by
  induction cs with
  | nil => exact hf
  | cons c cs ih =>
    have hc := hs c (List.mem_cons_self)
    exact cross_independent rel _ (ih (fun d hd => hs d (List.mem_cons_of_mem _ hd))) c.p hc.1 hc.2.1 c.a c.b

theorem fold_comparison (rel : α → α → Prop) (cs : List (cluster α)) (f : Finset α → ℝ)
    (hf : cross rel f) (hs : ∀ c ∈ cs, c.Valid rel) (P : Finset α) :
    pairFold cs f P ≤ indFold cs f P := by
  induction cs generalizing P with
  | nil => rfl
  | cons c cs ih =>
    have hc := hs c List.mem_cons_self
    have ht : ∀ d ∈ cs, d.Valid rel := fun d hd => hs d (List.mem_cons_of_mem _ hd)
    simp only [pairFold, indFold]
    calc
      _ ≤ paired c.p c.a c.b (indFold cs f) P := paired_mono c.p hc.1 hc.2.1 _ _ _ _ (ih ht) P
      _ ≤ _ := paired_le_independent _ _ _ _ _ hc.1 hc.2.1
        (cross_indFold rel cs f hf ht P c.a c.b hc.2.2.1 hc.2.2.2.1 hc.2.2.2.2)

def strictXY (x y : ℝ × ℝ) : Prop := x.1 < y.1 ∧ x.2 < y.2

def transpose (p : ℝ × ℝ) : ℝ × ℝ := (p.2,p.1)

theorem transpose_incomparable (p : ℝ × ℝ) (hd : p.1 ≠ p.2) :
    p ≠ transpose p ∧ ¬strictXY p (transpose p) ∧ ¬strictXY (transpose p) p := by
  refine ⟨?_,?_,?_⟩
  · intro h
    exact hd (congrArg Prod.fst h)
  · rintro ⟨h₁,h₂⟩
    exact (not_lt_of_ge h₁.le) h₂
  · rintro ⟨h₁,h₂⟩
    exact (not_lt_of_ge h₁.le) h₂

theorem transpose_cluster_comparison (cs : List (cluster (ℝ × ℝ))) (k : ℕ)
    (hs : ∀ c ∈ cs, 0 ≤ c.p ∧ c.p ≤ 1 ∧ c.a.1 ≠ c.a.2 ∧ c.b = transpose c.a)
    (P : Finset (ℝ × ℝ)) :
    pairFold cs (obs strictXY k) P ≤ indFold cs (obs strictXY k) P := by
  apply fold_comparison
  · exact obs_pair_cross strictXY k
  · intro c hc
    rcases hs c hc with ⟨hp,hp1,hd,hb⟩
    have h := transpose_incomparable c.a hd
    exact ⟨hp,hp1, hb ▸ h.1,hb ▸ h.2.1,hb ▸ h.2.2⟩

#print axioms pair_attainable_iff
#print axioms obs_pair_cross
#print axioms fold_comparison
#print axioms transpose_cluster_comparison
#print axioms paired_le_independent
end DubachPairs
