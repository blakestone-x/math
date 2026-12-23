import Bends
import Rectangles
import Scale
import Mathlib.Data.Nat.Prime.Factorial

namespace Sharp
open Finset Transfer
set_option maxHeartbeats 1250000

def Model (k W : ℕ) (S : Finset (ZMod W)) : Prop :=
  W%2=0 ∧ (∀ a ∈ S, -a ∈ S) ∧ (∀ a ∈ S, -a ≠ a) ∧ ∀ z, Paths S k z

def constantCost (n R L : ℕ) := n*(2*(budget n+1)*L+1)+4*R*L

theorem assemble {n q L k R : ℕ} [NeZero n]
    (size : 2*k+296 ≤ n) (even : 4 ∣ n) (hs : 2*k ≤ R^2)
    (hL : (budget n).factorial ∣ L) (hpos : 0 < L) (hcp : L.Coprime q)
    (large : 4*(budget n+1)*L+R < q) :
    ∃ S : Finset (ZMod (n*(q*(q+L)))), Model k _ S ∧
      S.card ≤ (n+4*R)*q + constantCost n R L := by
  have : NeZero q := ⟨by omega⟩
  have : NeZero (q+L) := ⟨by omega⟩
  have cp : L.Coprime (q+L) := Nat.coprime_add_self_right.mpr hcp
  obtain ⟨P,prime,hd⟩ := Nat.exists_prime_and_dvd (show q+L ≠ 1 by omega)
  have : Fact P.Prime := ⟨prime⟩
  have b : budget n < P := by
    by_contra! h
    exact prime.coprime_iff_not_dvd.mp
      (cp.of_dvd_left (dvd_trans (prime.dvd_factorial.mpr h) hL)) hd
  have t : 2*n+15 ≤ budget n := by unfold budget;nlinarith
  have hnL : n ∣ L := dvd_trans (Nat.dvd_factorial (NeZero.pos n) (by omega)) hL
  have h1 : n.Coprime (q*(q+L)) :=
    Nat.coprime_mul_iff_right.mpr ⟨hcp.of_dvd_left hnL,cp.of_dvd_left hnL⟩
  have h2 : q.Coprime (q+L) := by rw [add_comm];exact Nat.coprime_add_self_right.mpr hcp.symm
  let e := ((ZMod.chineseRemainder h1).trans
    (RingEquiv.prodCongr (RingEquiv.refl _) (ZMod.chineseRemainder h2))).toAddEquiv.symm
  have high : 4*height (budget n) q L < 3*q := by
    rw [mul_assoc 4] at large
    unfold height
    have h : (↑((budget n+1)*L) : ℤ) = (budget n+1:ℤ)*L := by push_cast;rfl
    rw [← h]
    omega
  obtain ⟨A,ca,sa,fa,pa⟩ := ordinary hd (by omega) (by omega) hL hpos cp size high
  obtain ⟨B,cb,sb,fb,pb⟩ := Sharp.repair (n:=n) (q:=q) (p:=q+L)
    even R (by omega) (by omega) (by omega) hs
  refine ⟨(A ∪ B).image e,⟨by rw [Nat.mul_mod,show n%2=0 by omega,zero_mul];decide,?_,?_,transport e _ ?_⟩,?_⟩
  · intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact mem_image.mpr ⟨-y,mem_union.mpr ((mem_union.mp hy).imp (sa _) (sb _)),map_neg e y⟩
  · intro x hx eq
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact (mem_union.mp hy).elim (fa _) (fb _) (e.injective ((map_neg e _).trans eq))
  · intro z
    by_cases hz : z.1+z.1=0
    · exact (pb z hz).mono subset_union_right
    · exact (pa z hz).mono subset_union_left
  · apply card_image_le.trans
    apply (card_union_le _ _).trans
    exact (Nat.add_le_add ca cb).trans_eq (by unfold constantCost;ring)

theorem model_scale {n k R : ℕ} (size : 2*k+296 ≤ n) (even : 4 ∣ n) (hs : 2*k ≤ R^2)
    (r s : ℕ) (gain : r*(n+4*R)^2 < s*k*n) :
    ∃ d₀ : ℕ, ∀ d ≥ d₀, ∃ (W : ℕ) (_ : NeZero W) (S : Finset (ZMod W)),
      Model k W S ∧ S.card+3 < d ∧ d+1 < W ∧ r*d^2 < s*k*W := by
  have : NeZero n := ⟨by omega⟩
  let L := (budget n).factorial
  have hl : 0 < L := Nat.factorial_pos _
  obtain ⟨d₀,h⟩ := scale r (s*k) n (n+4*R) (constantCost n R L+2) L
    (2*((budget n+1)*L)+L+R) (by omega) (by omega) hl gain
  refine ⟨d₀,fun d hd => ?_⟩
  obtain ⟨t,q,eq,hq,big,cost,w,g⟩ := h d hd
  have hcp : L.Coprime q := by rw [eq,Nat.coprime_mul_right_add_right];simp
  have large : 4*(budget n+1)*L+R < q := by rw [mul_assoc 4];omega
  obtain ⟨S,M,c⟩ := assemble size even hs (dvd_refl L) hl hcp large
  exact ⟨_,⟨by omega⟩,S,M,by omega,w,g⟩
#print axioms model_scale
end Sharp
