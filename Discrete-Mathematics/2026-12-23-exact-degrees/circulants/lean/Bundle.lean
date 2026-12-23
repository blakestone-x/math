import Repair
import Mathlib.Data.ZMod.QuotientRing
import Mathlib.Data.Nat.Factorial.Basic
namespace Transfer
open Finset
set_option maxHeartbeats 800000

private theorem send {n q p : ℕ} [NeZero n] [NeZero q] [NeZero p] [NeZero (n*(q*p))]
    (e : V n q p ≃+ ZMod (n*(q*p))) (D : ℕ) (hn : n%2 = 0) (hd : D+1 < n*(q*p))
    (T : Finset (V n q p)) (hc : T.card+1 < D)
    (hs : ∀ x ∈ T, -x ∈ T) (hf : ∀ x ∈ T, -x ≠ x)
    (ha : ∀ z : V n q p, ∃ x ∈ T, ∃ y ∈ T, x+y=z) :
    Lewis.ExactTwo (n*(q*p)) D := by
  apply finish D hd (by rw [Nat.mul_mod,hn,zero_mul];decide) (T.image e)
  · intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact mem_image.mpr ⟨-y,hs _ hy,map_neg e y⟩
  · intro x hx eq
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact hf y hy (e.injective ((map_neg e _).trans eq))
  · exact (Nat.add_le_add_right card_image_le 1).trans_lt hc
  · intro z
    obtain ⟨x,hx,y,hy,he⟩ := ha (e.symm z)
    refine ⟨_,mem_image_of_mem _ hx,_,mem_image_of_mem _ hy,?_⟩
    rw [← map_add,he,e.apply_symm_apply]

def overhead (n d r L : ℕ) := d*(2*(n+1)*L+1)+2*(r*L+r^2)

theorem bundle {n : ℕ} [NeZero n] (hn : n%2 = 0) (d r q L D : ℕ)
    (hr : 0 < r) (hq : 2 < q) (hp : r+r < q+L)
    (hpos : 0 < L) (hL : n.factorial ∣ L) (hcp : L.Coprime q)
    (hcost : (d+4*r)*q + overhead n d r L + 1 < D) (hd : D+1 < n*(q*(q+L)))
    (S E : Finset (ZMod n)) (hsz : S.card ≤ d) (hb : E.card + 3*d+1 ≤ r^2)
    (hs : ∀ x ∈ S, -x ∈ S) (hc : ∀ z : ZMod n, z ∉ E → ∃ x ∈ S, ∃ y ∈ S, x+y=z) :
    Lewis.ExactTwo (n*(q*(q+L))) D := by
  have : NeZero q := ⟨by omega⟩
  have : NeZero (q+L) := ⟨by omega⟩
  have hcp' : L.Coprime (q+L) := Nat.coprime_add_self_right.mpr hcp
  have hnL : n ∣ L := dvd_trans (Nat.dvd_factorial (NeZero.pos n) le_rfl) hL
  have h1 : n.Coprime (q*(q+L)) :=
    Nat.coprime_mul_iff_right.mpr ⟨hcp.of_dvd_left hnL,hcp'.of_dvd_left hnL⟩
  have h2 : q.Coprime (q+L) := by rw [add_comm];exact Nat.coprime_add_self_right.mpr hcp.symm
  let e := ((ZMod.chineseRemainder h1).trans
    (RingEquiv.prodCongr (RingEquiv.refl _) (ZMod.chineseRemainder h2))).toAddEquiv.symm
  obtain ⟨A,B,hA,hB,s,f,c⟩ := separate S E hs hc
  obtain ⟨T,ht,st,ft,ct⟩ := liftLines q L (by omega) hpos hL hcp' A B s f c
  obtain ⟨U,hu,su,fu,cu⟩ := repair hq hp hr B (by omega)
  refine send e D hn hd (T ∪ U) ?_ ?_ ?_ ?_
  · have h := ht.trans (Nat.mul_le_mul_right _ (hA.trans hsz))
    have := card_union_le T U
    have he : d*(q+2*(n+1)*L+1) + 2*(q*r+r*(q+L)+r^2) =
        (d+4*r)*q + overhead n d r L := by unfold overhead; ring
    omega
  · intro x hx
    exact mem_union.mpr ((mem_union.mp hx).imp (st x) (su x))
  · intro x hx
    exact (mem_union.mp hx).elim (ft x) (fu x)
  · intro z
    by_cases hz : z.1 ∈ B
    · obtain ⟨x,hx,y,hy,he⟩ := cu z hz
      exact ⟨x,mem_union.mpr (.inr hx),y,mem_union.mpr (.inr hy),he⟩
    · obtain ⟨x,hx,y,hy,he⟩ := ct z hz
      exact ⟨x,mem_union.mpr (.inl hx),y,mem_union.mpr (.inl hy),he⟩

#print axioms bundle
end Transfer
