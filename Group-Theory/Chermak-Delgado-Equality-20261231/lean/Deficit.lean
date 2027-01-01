import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.GroupTheory.Sylow
import Mathlib.GroupTheory.Subgroup.Centralizer
import Mathlib.NumberTheory.Divisors
import Mathlib.Tactic.Group
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.NumberTheory.ArithmeticFunction
import Mathlib.GroupTheory.SchurZassenhaus

/- Finite subgroup counts and their behavior under genuine group operations. -/
open Subgroup
namespace CD
noncomputable section
universe u v
variable {G : Type u} {B : Type v} [Group G] [Group B]

def m (H : Subgroup G) : ℕ := Nat.card H * Nat.card (centralizer (H : Set G))
def Maximal (H : Subgroup G) := ∀ K : Subgroup G, m K ≤ m H

def total (G : Type*) [Group G] := Nat.card (Subgroup G)
def good (G : Type*) [Group G] := Nat.card {H : Subgroup G // Maximal H}
def delta (G : Type*) [Group G] := Nat.card {H : Subgroup G // ¬ Maximal H}
def tau (n : ℕ) := n.divisors.card
def target (G : Type*) := tau (Nat.card G)

theorem card_prod_sub (H : Subgroup G) (K : Subgroup B) :
    Nat.card (H.prod K) = Nat.card H * Nat.card K :=
  (Nat.card_congr (H.prodEquiv K).toEquiv).trans (Nat.card_prod _ _)

theorem central_prod (H : Subgroup G) (K : Subgroup B) :
    centralizer (H.prod K : Set (G × B)) =
    (centralizer (H : Set G)).prod (centralizer (K : Set B)) := by
  ext ⟨x,y⟩
  rw [mem_centralizer_iff, mem_prod, mem_centralizer_iff, mem_centralizer_iff]
  constructor
  · intro h
    exact ⟨fun a ha => congrArg Prod.fst (h (a,1) ⟨ha,K.one_mem⟩),
           fun b hb => congrArg Prod.snd (h (1,b) ⟨H.one_mem,hb⟩)⟩
  · rintro ⟨hx,hy⟩ ⟨a,b⟩ ⟨ha,hb⟩
    exact Prod.ext (hx a ha) (hy b hb)

theorem m_prod (H : Subgroup G) (K : Subgroup B) :
    m (H.prod K) = m H * m K := by
  unfold m
  rw [central_prod, card_prod_sub, card_prod_sub]
  ring

theorem m_iso (e : G ≃* B) (H : Subgroup G) :
    m (e.mapSubgroup H) = m H := by
  have he : centralizer (e.mapSubgroup H : Set B) =
      (centralizer (H : Set G)).map e.toMonoidHom := by
    ext y
    rw [mem_map_equiv, mem_centralizer_iff, mem_centralizer_iff]
    constructor
    · intro h x hx
      apply e.injective
      simpa only [map_mul, MulEquiv.apply_symm_apply] using h (e x) (show e x ∈ H.map e.toMonoidHom from ⟨x,hx,rfl⟩)
    · intro h z hz
      obtain ⟨x,hx,rfl⟩ := (show ∃ x ∈ H, e x = z from hz)
      simpa only [map_mul, MulEquiv.apply_symm_apply] using congrArg e (h x hx)
  unfold m
  rw [he]
  exact congrArg₂ Nat.mul (Nat.card_congr (e.subgroupMap H).symm.toEquiv)
    (Nat.card_congr (e.subgroupMap (centralizer (H : Set G))).symm.toEquiv)

theorem max_iso (e : G ≃* B) (H : Subgroup G) :
    Maximal H ↔ Maximal (e.mapSubgroup H) := by
  constructor
  · intro h K
    obtain ⟨J,rfl⟩ := e.mapSubgroup.surjective K
    simpa only [m_iso] using (show m (e.mapSubgroup J) ≤ m (e.mapSubgroup H) by
      rw [m_iso,m_iso]; exact h J)
  · intro h K
    simpa only [m_iso] using h (e.mapSubgroup K)

theorem delta_iso (e : G ≃* B) : delta G = delta B :=
  Nat.card_congr (Equiv.subtypeEquiv e.mapSubgroup.toEquiv fun H => not_congr (max_iso e H))

theorem good_iso (e : G ≃* B) : good G = good B :=
  Nat.card_congr (Equiv.subtypeEquiv e.mapSubgroup.toEquiv fun H => max_iso e H)

theorem target_iso (e : G ≃* B) : target G = target B :=
  congrArg tau (Nat.card_congr e.toEquiv)

theorem cyclic_iso (e : G ≃* B) : IsCyclic G ↔ IsCyclic B :=
  ⟨fun _ => isCyclic_of_surjective e e.surjective, fun _ => isCyclic_of_surjective e.symm e.symm.surjective⟩

variable [Finite G] [Finite B]

theorem partition (G : Type*) [Group G] [Finite G] : delta G + good G = total G := by
  classical
  letI := Fintype.ofFinite (Subgroup G)
  unfold delta good total
  rw [add_comm, ← Nat.card_sum]
  exact Nat.card_congr (Equiv.sumCompl (Maximal (G := G)))

theorem good_pos (G : Type*) [Group G] [Finite G] : 0 < good G := by
  classical
  letI := Fintype.ofFinite (Subgroup G)
  obtain ⟨H,_,h⟩ := Finset.exists_max_image (Finset.univ : Finset (Subgroup G)) m Finset.univ_nonempty
  exact Finite.card_pos_iff.mpr ⟨⟨H, fun K => h K (Finset.mem_univ _)⟩⟩

theorem max_pos (H : Subgroup G) : 0 < m H :=
  Nat.mul_pos Nat.card_pos Nat.card_pos

omit [Finite G] [Finite B] in
theorem prod_split (h : (Nat.card G).Coprime (Nat.card B))
    (S : Subgroup (G × B)) (x : G) (y : B) (hxy : (x,y) ∈ S) :
    (x, (1 : B)) ∈ S ∧ ((1 : G),y) ∈ S := by
  have h₁ : (x ^ Nat.card B, (1 : B)) ∈ S := by
    have e : (x,y) ^ Nat.card B = (x ^ Nat.card B, (1 : B)) :=
      Prod.ext (by simp) (by simp)
    exact e ▸ S.pow_mem hxy (Nat.card B)
  have h₂ := S.zpow_mem h₁ ((Nat.card G).gcdB (Nat.card B))
  have hx : (x, (1 : B)) ∈ S := by
    have e : (x ^ Nat.card B, (1 : B)) ^ ((Nat.card G).gcdB (Nat.card B)) = (x, (1 : B)) :=
      Prod.ext (by simpa using (powCoprime h).symm_apply_apply x) (by simp)
    exact e ▸ h₂
  exact ⟨hx, by simpa using S.mul_mem (S.inv_mem hx) hxy⟩

def prodEquiv (h : (Nat.card G).Coprime (Nat.card B)) :
    Subgroup G × Subgroup B ≃ Subgroup (G × B) where
  toFun t := t.1.prod t.2
  invFun S := (S.comap (MonoidHom.inl G B), S.comap (MonoidHom.inr G B))
  left_inv := by
    rintro ⟨H,K⟩
    apply Prod.ext
    · ext x
      exact (show x ∈ H ∧ (1 : B) ∈ K ↔ x ∈ H from and_iff_left K.one_mem)
    · ext y
      exact (show (1 : G) ∈ H ∧ y ∈ K ↔ y ∈ K from and_iff_right H.one_mem)
  right_inv := by
    intro S
    ext ⟨x,y⟩
    change (x,(1 : B)) ∈ S ∧ ((1 : G),y) ∈ S ↔ (x,y) ∈ S
    exact ⟨fun hx => by simpa using S.mul_mem hx.1 hx.2, prod_split h S x y⟩

theorem max_prod_iff (h : (Nat.card G).Coprime (Nat.card B))
    (H : Subgroup G) (K : Subgroup B) :
    Maximal (H.prod K) ↔ Maximal H ∧ Maximal K := by
  constructor
  · intro ha
    constructor
    · intro J
      have hu := ha (J.prod K)
      rw [m_prod,m_prod] at hu
      exact le_of_mul_le_mul_right hu (max_pos K)
    · intro J
      have hu := ha (H.prod J)
      rw [m_prod,m_prod] at hu
      exact le_of_mul_le_mul_left hu (max_pos H)
  · rintro ⟨hh,hk⟩ S
    obtain ⟨⟨U,V⟩,rfl⟩ := (prodEquiv h).surjective S
    change m (U.prod V) ≤ m (H.prod K)
    rw [m_prod,m_prod]
    exact Nat.mul_le_mul (hh U) (hk V)

theorem good_prod (h : (Nat.card G).Coprime (Nat.card B)) :
    good (G × B) = good G * good B := by
  unfold good
  rw [← Nat.card_prod]
  let E := Equiv.subtypeEquiv (prodEquiv h)
    (p := fun z => Maximal z.1 ∧ Maximal z.2) (q := Maximal)
    (by intro z; rw [show prodEquiv h z = z.1.prod z.2 from rfl, max_prod_iff h])
  let D := Equiv.subtypeProdEquivProd (p := Maximal (G := G)) (q := Maximal (G := B))
  exact Nat.card_congr (E.symm.trans D)

theorem delta_prod (h : (Nat.card G).Coprime (Nat.card B)) :
    delta (G × B) = delta G * delta B + delta G * good B + good G * delta B := by
  have hc : total (G × B) = total G * total B :=
    (Nat.card_congr (prodEquiv h).symm).trans (Nat.card_prod _ _)
  rw [← partition, ← partition, ← partition, good_prod h] at hc
  nlinarith

omit [Group G] [Group B] [Finite G] [Finite B] in
theorem target_prod (h : (Nat.card G).Coprime (Nat.card B)) :
    target (G × B) = target G * target B := by
  unfold target tau
  rw [Nat.card_prod, h.card_divisors_mul]

end
end CD
