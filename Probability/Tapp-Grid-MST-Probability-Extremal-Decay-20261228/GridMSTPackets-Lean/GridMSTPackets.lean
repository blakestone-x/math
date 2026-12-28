import Mathlib.Combinatorics.Hall.Finite
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Fin.Rev
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Logic.Equiv.Fintype

set_option linter.unusedSectionVars false

open Finset
open scoped BigOperators
namespace GridMSTPackets
variable {E C : Type*} [Fintype E] [Fintype C] [DecidableEq E] [DecidableEq C]

noncomputable def leftNeighbors (P : C → E → Prop) (s : Finset E) : Finset C := by
  classical exact univ.filter fun c => ∃ e ∈ s, P c e

noncomputable def rightNeighbors (P : C → E → Prop) (s : Finset C) : Finset E := by
  classical exact univ.filter fun e => ∃ c ∈ s, P c e

@[simp] theorem mem_leftNeighbors (P : C → E → Prop) (s : Finset E) (c : C) :
    c ∈ leftNeighbors P s ↔ ∃ e ∈ s, P c e := by
  classical simp [leftNeighbors]

@[simp] theorem mem_rightNeighbors (P : C → E → Prop) (s : Finset C) (e : E) :
    e ∈ rightNeighbors P s ↔ ∃ c ∈ s, P c e := by
  classical simp [rightNeighbors]

theorem dual_hall_from_cut_budget (P : C → E → Prop)
    (hcut : ∀ s : Finset E,
      s.card + Fintype.card C ≤ (leftNeighbors P s).card + Fintype.card E) :
    ∀ s : Finset C, s.card ≤ (rightNeighbors P s).card := by
  classical
  intro s
  let t : Finset E := univ \ rightNeighbors P s
  have ht : (leftNeighbors P t) ⊆ univ \ s := by
    intro c hc
    rw [mem_leftNeighbors] at hc
    obtain ⟨e, he, hp⟩ := hc
    simp only [t, mem_sdiff, mem_univ, true_and] at he ⊢
    intro hcs
    exact he ((mem_rightNeighbors P s e).2 ⟨c, hcs, hp⟩)
  have h1 := card_le_card ht
  have h2 := hcut t
  have h3 : t.card + (rightNeighbors P s).card = Fintype.card E := by
    simpa [t] using card_sdiff_add_card_eq_card (subset_univ (rightNeighbors P s))
  have h4 : (univ \ s).card + s.card = Fintype.card C := by
    simpa using card_sdiff_add_card_eq_card (subset_univ s)
  omega

theorem saturated_matching (P : C → E → Prop)
    (hcut : ∀ s : Finset E,
      s.card + Fintype.card C ≤ (leftNeighbors P s).card + Fintype.card E) :
    ∃ f : C → E, Function.Injective f ∧ ∀ c, P c (f c) := by
  classical
  let N : C → Finset E := fun c => univ.filter (P c)
  have hN (s : Finset C) : s.biUnion N = rightNeighbors P s := by
    ext e
    simp [N, mem_biUnion]
  have hH : ∀ s : Finset C, s.card ≤ (s.biUnion N).card := by
    intro s
    rw [hN]
    exact dual_hall_from_cut_budget P hcut s
  obtain ⟨f, hi, hf⟩ := (Finset.all_card_le_biUnion_card_iff_existsInjective' N).1 hH
  exact ⟨f, hi, fun c => (mem_filter.1 (hf c)).2⟩

/-- Source grid cut count: four boundary edges per component, 4n exterior edges. -/
theorem grid_cut_budget (n i k : ℕ)
    (h : 4*(i+1) ≤ 2*(i+k)+4*n) :
    i ≤ k + (2*n-2) := by omega

theorem grid_saturated_matching (n : ℕ) (P : C → E → Prop)
    (hn : 1 ≤ n) (hE : Fintype.card E = n*n-1)
    (hC : Fintype.card C = (n-1)*(n-1))
    (hcut : ∀ s : Finset E,
      4*(s.card+1) ≤ 2*(s.card+(leftNeighbors P s).card)+4*n) :
    ∃ f : C → E, Function.Injective f ∧ ∀ c, P c (f c) := by
  apply saturated_matching P
  intro s
  have h := grid_cut_budget n s.card (leftNeighbors P s).card (hcut s)
  have hID : Fintype.card C + (2*n-2) = Fintype.card E := by
    rw [hE,hC]
    have hn' : n = (n-1)+1 := by omega
    have x : (n-1)*(n-1)+ (2*n-2) +1 = n*n := by
      conv_rhs => rw [hn']
      have hn2 : 2*n-2 = 2*(n-1) := by omega
      rw [hn2]
      ring
    omega
  omega

/-- A retained chord assigned to a branch of a path block is triangular if its
path reaches the left or right end of that block. These predicates retain only
the selected incidence inequalities, not unrelated fundamental-path inequalities. -/
def Reach (P : C → E → Prop) (f : C → E) (block : E → ℕ)
    (pos : E → ℕ) (c : C) (right : Bool) : Prop :=
  ∀ e, block e = block (f c) →
    (if right then pos (f c) ≤ pos e else pos e ≤ pos (f c)) → P c e

theorem triangular_incidence (P : C → E → Prop) (f : C → E)
    (block pos : E → ℕ) (dir : C → Bool) (retained : Finset C)
    (hReach : ∀ c ∈ retained, Reach P f block pos c (dir c))
    (b : ℕ) (side : Bool)
    (m : ℕ) (g : Fin m → C)
    (hg : ∀ i, g i ∈ retained)
    (hb : ∀ i, block (f (g i)) = b)
    (hd : ∀ i, dir (g i) = side)
    (hp : Monotone (fun i => pos (f (g i)))) :
    ∀ i j, (if side then j ≤ i else i ≤ j) → P (g j) (f (g i)) := by
  intro i j hij
  apply hReach (g j) (hg j) (f (g i))
  · rw [hb, hb]
  · rw [hd]
    cases side <;> simp_all [hp hij]

/-- Reindexing the groups in the opposite direction reduces both to the
same triangular event. -/
def Triangular {α : Type*} [LT α] {m : ℕ} (A B : Fin m → α) : Prop :=
  ∀ i j, i ≤ j → A i < B j

theorem reverse_triangular {α : Type*} [LT α] {m : ℕ} (A B : Fin m → α)
    (h : ∀ i j, j ≤ i → A i < B j) :
    Triangular (A ∘ Fin.rev) (B ∘ Fin.rev) := by
  intro i j hij
  exact h _ _ (by
    simpa only [Fin.rev_le_rev] using hij)

/-- Packet index: A in block p, B in the next block p+1. -/
def packetA {m L : ℕ} (p : Fin (m/L-1)) (i : Fin L) : Fin m :=
  ⟨p.val*L+i.val, by
    have h1 : p.val+1 ≤ m/L := by omega
    have h2 := Nat.mul_le_mul_right L h1
    have h3 := Nat.div_mul_le_self m L
    have h4 : i.val < L := i.isLt
    simp only [Nat.add_mul, one_mul] at h2
    omega⟩

def packetB {m L : ℕ} (p : Fin (m/L-1)) (i : Fin L) : Fin m :=
  ⟨(p.val+1)*L+i.val, by
    have h1 : p.val+2 ≤ m/L := by omega
    have h2 := Nat.mul_le_mul_right L h1
    have h3 := Nat.div_mul_le_self m L
    have h4 : i.val < L := i.isLt
    simp only [Nat.add_mul] at h2 ⊢
    omega⟩

theorem packet_separation {α : Type*} [LT α] {m L : ℕ} (A B : Fin m → α)
    (h : Triangular A B) (p : Fin (m/L-1)) (i j : Fin L) :
    A (packetA p i) < B (packetB p j) := by
  apply h
  change p.val*L+i.val ≤ (p.val+1)*L+j.val
  simp only [Nat.add_mul, one_mul]
  omega

theorem packetA_injective {m L : ℕ} :
    Function.Injective (fun pi : Fin (m/L-1) × Fin L => packetA pi.1 pi.2) := by
  intro x y h
  have he := congrArg Fin.val h
  change x.1.val*L+x.2.val = y.1.val*L+y.2.val at he
  have hL : 0 < L := by omega
  have hmod := congrArg (fun n : ℕ => n % L) he
  simp [Nat.add_mod, Nat.mod_eq_of_lt x.2.isLt,
    Nat.mod_eq_of_lt y.2.isLt] at hmod
  have hc : x.1.val*L = y.1.val*L := by omega
  have hq : x.1.val = y.1.val := Nat.eq_of_mul_eq_mul_right hL hc
  exact Prod.ext (Fin.ext hq) (Fin.ext hmod)

theorem packetB_injective {m L : ℕ} :
    Function.Injective (fun pi : Fin (m/L-1) × Fin L => packetB pi.1 pi.2) := by
  intro x y h
  have he := congrArg Fin.val h
  change (x.1.val+1)*L+x.2.val = (y.1.val+1)*L+y.2.val at he
  have hL : 0 < L := by omega
  have hmod := congrArg (fun n : ℕ => n % L) he
  simp [Nat.add_mod, Nat.mod_eq_of_lt x.2.isLt,
    Nat.mod_eq_of_lt y.2.isLt] at hmod
  have hc : (x.1.val+1)*L = (y.1.val+1)*L := by omega
  have hq := Nat.eq_of_mul_eq_mul_right hL hc
  exact Prod.ext (Fin.ext (by omega)) (Fin.ext hmod)

/-- Distinct packet variables, including A versus B even when the numerical
indices coincide: the pair coordinates are distinct labels. -/
def packetLabel {m L : ℕ} (p : Fin (m/L-1) × (Bool × Fin L)) : Bool × Fin m :=
  (p.2.1, if p.2.1 then packetB p.1 p.2.2 else packetA p.1 p.2.2)

theorem packetLabel_injective {m L : ℕ} :
    Function.Injective (@packetLabel m L) := by
  rintro ⟨p, b, i⟩ ⟨q, c, j⟩ h
  have hbc : b = c := congrArg Prod.fst h
  subst c
  cases b
  · have he : packetA p i = packetA q j := by
      simpa [packetLabel] using congrArg Prod.snd h
    have hx := packetA_injective (a₁ := (p,i)) (a₂ := (q,j)) he
    cases hx
    rfl
  · have he : packetB p i = packetB q j := by
      simpa [packetLabel] using congrArg Prod.snd h
    have hx := packetB_injective (a₁ := (p,i)) (a₂ := (q,j)) he
    cases hx
    rfl

/-- Exact count of selected variables, not an asymptotic claim. -/
theorem packetLabel_card {m L : ℕ} :
    (univ.image (@packetLabel m L)).card = (m/L-1)*2*L := by
  rw [card_image_of_injective _ packetLabel_injective]
  simp [Nat.mul_assoc]

/-- If an interval of path edges meets a block and has more edges than that
block, it reaches at least one block end. Here endpoints are inclusive. -/
theorem long_interval_reaches_end (l r a b x K : ℕ)
    (hax : a ≤ x) (hxb : x ≤ b)
    (hblock : r+1-l ≤ K) (hlong : K < b+1-a) :
    (∀ y, l ≤ y → y ≤ x → a ≤ y ∧ y ≤ b) ∨
    (∀ y, x ≤ y → y ≤ r → a ≤ y ∧ y ≤ b) := by
  by_cases ha : a ≤ l
  · exact Or.inl (fun y hy1 hy2 => ⟨by omega, by omega⟩)
  · have hb : r ≤ b := by omega
    exact Or.inr (fun y hy1 hy2 => ⟨by omega, by omega⟩)

theorem group_packet_count {G : Type*} [Fintype G] (m : G → ℕ) (L : ℕ)
    (hL : 0 < L) :
    (∑ g, m g) ≤ L * (∑ g, ((m g/L-1)+2)) := by
  rw [Finset.mul_sum univ (fun g => (m g/L-1)+2) L]
  apply sum_le_sum
  intro g hg
  have hr := Nat.mod_lt (m g) hL
  have h := Nat.div_add_mod (m g) L
  have hq : m g / L ≤ (m g / L - 1) + 1 := by omega
  have hh := Nat.mul_le_mul_left L hq
  simp only [Nat.mul_add, Nat.mul_one] at hh ⊢
  omega

/-- The first L labels in a strict rank ordering of 2L distinct variables. -/
def lowLabels {L : ℕ} (r : (Bool × Fin L) ≃ Fin (L+L)) :
    Finset (Bool × Fin L) :=
  univ.image (fun i : Fin L => r.symm (Fin.castAdd L i))

def leftLabels (L : ℕ) : Finset (Bool × Fin L) :=
  univ.image (fun i : Fin L => (false,i))

theorem lowLabels_card {L : ℕ} (r : (Bool × Fin L) ≃ Fin (L+L)) :
    (lowLabels r).card = L := by
  rw [lowLabels, card_image_of_injective]
  · simp
  · intro a b h
    have hh : Fin.castAdd L a = Fin.castAdd L b := r.symm.injective h
    exact Fin.ext (congrArg (fun i : Fin (L+L) => i.val) hh)

theorem leftLabels_card (L : ℕ) : (leftLabels L).card = L := by
  rw [leftLabels, card_image_of_injective]
  · simp
  · intro a b h
    exact congrArg Prod.snd h

theorem mem_lowLabels {L : ℕ} (r : (Bool × Fin L) ≃ Fin (L+L))
    (x : Bool × Fin L) :
    x ∈ lowLabels r ↔ (r x).val < L := by
  simp only [lowLabels, mem_image, mem_univ, true_and]
  constructor
  · rintro ⟨i, hi⟩
    have hh := congrArg r hi
    simp only [Equiv.apply_symm_apply] at hh
    rw [← hh]
    exact i.isLt
  · intro hx
    refine ⟨⟨(r x).val, hx⟩, ?_⟩
    apply r.injective
    rw [Equiv.apply_symm_apply]
    exact Fin.ext rfl

@[simp] theorem mem_leftLabels {L : ℕ} (x : Bool × Fin L) :
    x ∈ leftLabels L ↔ x.1 = false := by
  cases x with
  | mk b i => cases b <;> simp [leftLabels]

/-- For every assignment of distinct ranks, the event all A's below all B's
is exactly the singleton low-label subset. -/
theorem packet_rank_event_iff {L : ℕ} (r : (Bool × Fin L) ≃ Fin (L+L)) :
    (∀ i j : Fin L, r (false,i) < r (true,j)) ↔ lowLabels r = leftLabels L := by
  constructor
  · intro h
    by_contra hn
    have hnsub : ¬ lowLabels r ⊆ leftLabels L := by
      intro hh
      exact hn (eq_of_subset_of_card_le hh (by rw [lowLabels_card,leftLabels_card]))
    rw [Finset.not_subset] at hnsub
    obtain ⟨x, hx, hxl⟩ := hnsub
    have hbool : x.1 = true := by
      rw [mem_leftLabels] at hxl
      cases hb : x.1 <;> simp_all
    have hnot : ¬ leftLabels L ⊆ lowLabels r := by
      intro hh
      exact hn (eq_of_subset_of_card_le hh (by rw [lowLabels_card,leftLabels_card])).symm
    rw [Finset.not_subset] at hnot
    obtain ⟨y, hy, hyl⟩ := hnot
    have hyb := (mem_leftLabels y).1 hy
    have hr := h y.2 x.2
    have he1 : (false,y.2) = y := Prod.ext hyb.symm rfl
    have he2 : (true,x.2) = x := Prod.ext hbool.symm rfl
    rw [he1,he2] at hr
    rw [mem_lowLabels] at hx hyl
    change (r y).val < (r x).val at hr
    omega
  · intro h i j
    have hi : (false,i) ∈ lowLabels r := by simp [h]
    have hj : (true,j) ∉ lowLabels r := by simp [h]
    rw [mem_lowLabels] at hi hj
    change (r (false,i)).val < (r (true,j)).val
    omega

/-- The equiprobable lower-rank label possibilities for one packet. -/
def rankSubsets (L : ℕ) : Finset (Finset (Bool × Fin L)) :=
  univ.powersetCard L

theorem rankSubsets_card (L : ℕ) : (rankSubsets L).card = Nat.choose (2*L) L := by
  simp [rankSubsets, card_powersetCard]

theorem rankSubsets_good (L : ℕ) :
    ((rankSubsets L).filter (· = leftLabels L)).card = 1 := by
  have hm : leftLabels L ∈ rankSubsets L := by simp [rankSubsets,leftLabels_card]
  have he : (rankSubsets L).filter (· = leftLabels L) = {leftLabels L} := by
    ext s
    simp only [mem_filter,mem_singleton]
    exact ⟨And.right, fun h => ⟨h.symm ▸ hm,h⟩⟩
  rw [he,card_singleton]

/-- Equal-size rank-label subsets have exactly equal numbers of complete
rank orders. This is an actual finite relabeling bijection. -/
noncomputable def lowLabelFiberEquiv {L : ℕ}
    (s t : Finset (Bool × Fin L)) (h : s.card = t.card) :
    {r : (Bool × Fin L) ≃ Fin (L+L) // lowLabels r = s} ≃
    {r : (Bool × Fin L) ≃ Fin (L+L) // lowLabels r = t} := by
  classical
  let e : ↥s ≃ ↥t := s.equivOfCardEq h
  let p : Equiv.Perm (Bool × Fin L) := e.extendSubtype
  have hp (x : Bool × Fin L) : p x ∈ t ↔ x ∈ s := by
    constructor
    · intro hx
      by_contra hnx
      exact (e.extendSubtype_not_mem x hnx) hx
    · intro hx
      exact e.extendSubtype_mem x hx
  have hforward (r : (Bool × Fin L) ≃ Fin (L+L)) (hr : lowLabels r = s) :
      lowLabels (p.symm.trans r) = t := by
    ext x
    rw [mem_lowLabels]
    change (r (p.symm x)).val < L ↔ x ∈ t
    rw [← mem_lowLabels,hr,← hp (p.symm x),Equiv.apply_symm_apply]
  have hback (r : (Bool × Fin L) ≃ Fin (L+L)) (hr : lowLabels r = t) :
      lowLabels (p.trans r) = s := by
    ext x
    rw [mem_lowLabels]
    change (r (p x)).val < L ↔ x ∈ s
    rw [← mem_lowLabels,hr,hp]
  exact {
    toFun := fun r => ⟨p.symm.trans r.val,hforward r.val r.prop⟩
    invFun := fun r => ⟨p.trans r.val,hback r.val r.prop⟩
    left_inv := by intro r; apply Subtype.ext; ext x; simp
    right_inv := by intro r; apply Subtype.ext; ext x; simp
  }

/-- Finite uniform complete rank order: the favorable event has exactly
one central-binomial fraction of all complete permutations. -/
theorem packet_rank_exact_count (L : ℕ) :
    Nat.choose (2*L) L *
      Fintype.card {r : (Bool × Fin L) ≃ Fin (L+L) // lowLabels r = leftLabels L} =
      Fintype.card ((Bool × Fin L) ≃ Fin (L+L)) := by
  classical
  let R := (Bool × Fin L) ≃ Fin (L+L)
  let S := ↥(rankSubsets L)
  let Fiber (s : S) := { r : R // lowLabels r = s.val }
  let E : R ≃ (Σ s : S, Fiber s) := {
    toFun := fun r => ⟨⟨lowLabels r, by simp [rankSubsets,lowLabels_card]⟩,⟨r,rfl⟩⟩
    invFun := fun s => s.2.val
    left_inv := by intro r; rfl
    right_inv := by
      rintro ⟨s,r,hr⟩
      cases s with
      | mk a ha =>
        change lowLabels r = a at hr
        subst a
        rfl
  }
  have hc (s : S) :
      Fintype.card (Fiber s) =
        Fintype.card {r : R // lowLabels r = leftLabels L} := by
    apply Fintype.card_congr
    apply lowLabelFiberEquiv
    have hs := (mem_powersetCard.1 s.prop).2
    simpa [leftLabels_card] using hs
  have hr := Fintype.card_congr E
  rw [Fintype.card_sigma] at hr
  simp_rw [hc] at hr
  simpa [S, R, rankSubsets_card] using hr.symm

/-- All independently ordered complete packet ranks: the joint event has
exactly the product of the single-packet central-binomial proportions. -/
theorem packet_joint_exact_count (L p : ℕ) :
    (Nat.choose (2*L) L)^p *
      Fintype.card (Fin p →
        {r : (Bool × Fin L) ≃ Fin (L+L) // lowLabels r = leftLabels L}) =
      Fintype.card (Fin p → ((Bool × Fin L) ≃ Fin (L+L))) := by
  rw [Fintype.card_pi_const, Fintype.card_pi_const, ← mul_pow, packet_rank_exact_count]

/-- Every rank ordering induced by distinct original numerical weights gives
the stipulated lower-label event on each selected packet. The independent
rank product above is therefore the exact relaxed finite counting model. -/
theorem triangular_packet_ranks {α : Type*} [LinearOrder α]
    {m L : ℕ} (A B : Fin m → α) (h : Triangular A B)
    (r : Fin (m/L-1) → ((Bool × Fin L) ≃ Fin (L+L)))
    (hr : ∀ p i j, A (packetA p i) < B (packetB p j) →
      r p (false,i) < r p (true,j)) :
    ∀ p, lowLabels (r p) = leftLabels L := by
  intro p
  apply (packet_rank_event_iff (r p)).1
  intro i j
  exact hr p i j (packet_separation A B h p i j)

end GridMSTPackets



#print axioms GridMSTPackets.leftNeighbors
#print axioms GridMSTPackets.rightNeighbors
#print axioms GridMSTPackets.mem_leftNeighbors
#print axioms GridMSTPackets.mem_rightNeighbors
#print axioms GridMSTPackets.dual_hall_from_cut_budget
#print axioms GridMSTPackets.saturated_matching
#print axioms GridMSTPackets.grid_cut_budget
#print axioms GridMSTPackets.grid_saturated_matching
#print axioms GridMSTPackets.Reach
#print axioms GridMSTPackets.triangular_incidence
#print axioms GridMSTPackets.Triangular
#print axioms GridMSTPackets.reverse_triangular
#print axioms GridMSTPackets.packetA
#print axioms GridMSTPackets.packetB
#print axioms GridMSTPackets.packet_separation
#print axioms GridMSTPackets.packetA_injective
#print axioms GridMSTPackets.packetB_injective
#print axioms GridMSTPackets.packetLabel
#print axioms GridMSTPackets.packetLabel_injective
#print axioms GridMSTPackets.packetLabel_card
#print axioms GridMSTPackets.long_interval_reaches_end
#print axioms GridMSTPackets.group_packet_count
#print axioms GridMSTPackets.lowLabels
#print axioms GridMSTPackets.leftLabels
#print axioms GridMSTPackets.lowLabels_card
#print axioms GridMSTPackets.leftLabels_card
#print axioms GridMSTPackets.mem_lowLabels
#print axioms GridMSTPackets.mem_leftLabels
#print axioms GridMSTPackets.packet_rank_event_iff
#print axioms GridMSTPackets.rankSubsets
#print axioms GridMSTPackets.rankSubsets_card
#print axioms GridMSTPackets.rankSubsets_good
#print axioms GridMSTPackets.lowLabelFiberEquiv
#print axioms GridMSTPackets.packet_rank_exact_count
#print axioms GridMSTPackets.packet_joint_exact_count
#print axioms GridMSTPackets.triangular_packet_ranks
