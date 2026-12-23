import SharpBound
import SharpEstimate
import Cluster
import Cyclic

/-! Even-order cyclic two-term covers approaching 130/324, with
room for the extra generators used in the lift. -/

namespace Lewis
open Finset

-- Enclose the chosen prime cluster in one of the intervals allowed
-- by the original cyclicity lemma.
private theorem sharpCyclic (K x : ℕ) (hK : 2*10^20 ≤ K) (hx : 10^25 ≤ x)
    (p : J → ℕ) (hinj : Function.Injective p)
    (hp : ∀ i, Nat.Prime (p i) ∧ K*x < p i ∧ p i ≤ (K+1)*x) :
    IsAddCyclic (Plane p) := by
  let y := K*x / 10^20
  have hlo : 2*10^20*x ≤ K*x := Nat.mul_le_mul_right x hK
  have hdiv : 10^20*y ≤ K*x := Nat.mul_div_le _ _
  have hrem := Nat.lt_mul_div_succ (K*x) (by decide : 0 < 10^20)
  have hu : (K+1)*x ≤ (10^20+1)*y := by
    rw [add_mul K,one_mul]
    unfold y
    omega
  have hy : 10000 ≤ y := by unfold y; omega
  have hc := cyclic y hy p hinj (fun i =>
    ⟨(hp i).1, hdiv.trans_lt (hp i).2.1, (hp i).2.2.trans hu⟩)
  have hn : N p = 130 * ∏ j, (p j - 1) := by rw [N]
  rw [← hn] at hc
  exact hc

private theorem sharpOrder (L : ℕ) (p : J → ℕ) (hl : ∀ i, L < p i) :
    130*L^38 ≤ (130 * ∏ i, (p i - 1)) * ∏ i, p i := by
  have lower (f : J → ℕ) (hf : ∀ i, L ≤ f i) : L^19 ≤ ∏ i, f i := by
    have h : (∏ _ : J, L) ≤ ∏ i, f i := prod_le_prod fun i _ => hf i
    simpa [J] using h
  have h₁ := lower (fun i => p i-1) (fun i => Nat.le_sub_one_of_lt (hl i))
  have h₂ := lower p (fun i => (hl i).le)
  calc
    _ = 130*L^19*L^19 := by ring
    _ ≤ _ := Nat.mul_le_mul (Nat.mul_le_mul_left 130 h₁) h₂

theorem sharp_seed (a b : ℕ) (hb : 0 < b) (h : 324*a < 130*b) :
    ∃ (n d r : ℕ) (_ : NeZero n) (S : Finset (ZMod n)),
      n % 2 = 0 ∧ 0 < r ∧ 3*d+1 ≤ r^2 ∧ S.card ≤ d ∧
      (∀ x ∈ S, -x ∈ S) ∧ (∀ z : ZMod n, ∃ x ∈ S, ∃ y ∈ S, x+y=z) ∧
      a*(d+4*r)^2 < b*n := by
  obtain ⟨K,hK,hs⟩ := sharpScale a b h
  obtain ⟨x,p,hx,hinj,hp⟩ :=
    cluster 19 K (max (10^25) (K+b)) (by decide) (by omega)
  obtain ⟨hx,hkx⟩ := max_le_iff.mp hx
  have hL : x ≤ K*x := Nat.le_mul_of_pos_left _ (by omega)
  have hsq : K*x+x ≤ x^2 := by
    rw [← add_one_mul, sq]
    exact Nat.mul_le_mul_right x ((Nat.add_le_add_left hb K).trans hkx)
  obtain ⟨S,hcard,hsym,hcover⟩ := sharpBuild (K*x) x hx hL hsq p (fun i =>
    ⟨(hp i).1, (hp i).2.1, by rw [← add_one_mul]; exact (hp i).2.2⟩)
  let M := K*x + 10^12*x
  obtain ⟨hr,hres,he⟩ := sharpReserve M (by unfold M; omega)
  have h₁ : 0 < N p := by
    rw [N]
    apply Nat.mul_pos (by decide)
    exact prod_pos (fun j _ => by have := (hp j).1.two_le; omega)
  let : NeZero (N p) := ⟨h₁.ne'⟩
  let : ∀ j, NeZero (p j) := fun j => ⟨(hp j).1.pos.ne'⟩
  let : IsAddCyclic (Plane p) := sharpCyclic K x hK hx p hinj hp
  let n := Nat.card (Plane p)
  have hsize : n = (130 * ∏ i, (p i - 1)) * ∏ i, p i := by
    unfold n
    rw [Nat.card_eq_fintype_card, Fintype.card_prod, ZMod.card, Fintype.card_pi]
    simp only [ZMod.card]
    rw [N]
  have hlo : 130*(K*x)^38 ≤ n := by
    rw [hsize]
    exact sharpOrder _ p (fun i => (hp i).2.1)
  have hn : 0 < n := lt_of_lt_of_le
    (Nat.mul_pos (by decide) (Nat.pow_pos (by omega))) hlo
  have heven : n % 2 = 0 := by
    rw [hsize]
    apply Nat.mod_eq_zero_of_dvd
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (by decide : 2 ∣ 130) _) _
  let : NeZero n := ⟨hn.ne'⟩
  let e : Plane p ≃+ ZMod n :=
    (zmodAddCyclicAddEquiv (G := Plane p) inferInstance).symm
  refine ⟨n, 18*M^19, M^10, inferInstance, S.image e, heven, hr, hres,
    card_image_le.trans hcard, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact mem_image.mpr ⟨-y,hsym _ hy,map_neg e y⟩
  · intro z
    obtain ⟨u,hu,v,hv,huv⟩ := hcover (e.symm z)
    refine ⟨_,mem_image_of_mem e hu,_,mem_image_of_mem e hv,?_⟩
    rw [← map_add, huv, e.apply_symm_apply]
  · exact (sharpEstimate a b K x M (by omega) rfl hs he).trans_le (Nat.mul_le_mul_left b hlo)

#print axioms sharp_seed
end Lewis
