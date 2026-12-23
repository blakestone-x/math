import Collision
import Rich
import Labels
namespace Sharp
open Finset Transfer
set_option maxHeartbeats 12960

variable {n q L k P : ℕ} [NeZero n] [NeZero q]

def budget (n : ℕ) := n^2+16

private theorem cover (hL : (budget n).factorial ∣ L) (hpos : 0 < L)
    (hp : L.Coprime (q+L)) (z : V n q (q+L)) (x y : ZMod n)
    (e : x+y=z.1) (ne : slopeSq x ≠ slopeSq y) :
    ∃ u v : ℤ, |u| ≤ height (budget n) q L ∧ |v| ≤ height (budget n) q L ∧
      jump q (q+L) x u + jump q (q+L) y v = z := by
  obtain ⟨u,v,hu,hv,h,g⟩ := solve (budget n) q L _ _ (NeZero.pos q) hpos hL hp
    (small_slope x) (small_slope y) ne z.2.1
    (z.2.2 - ↑(x.valMinAbs^5) - ↑(y.valMinAbs^5))
  refine ⟨u,v,hu,hv,Prod.ext e (Prod.ext h ?_)⟩
  change ↑(x.valMinAbs^2*u+x.valMinAbs^5) +
    (↑(y.valMinAbs^2*v+y.valMinAbs^5):ZMod (q+L)) = z.2.2
  unfold slopeSq at g
  rw [Nat.cast_pow,Nat.cast_pow,Int.natAbs_sq,Int.natAbs_sq] at g
  rw [Int.cast_add,Int.cast_add]
  linear_combination g

theorem ordinary [Fact P.Prime] (hd : P ∣ q+L) (hn : 2*n < P) (hl : 15 < P)
    (hL : (budget n).factorial ∣ L) (hpos : 0 < L)
    (hp : L.Coprime (q+L)) (size : 2*k+296 ≤ n) (big : 4*height (budget n) q L < 3*q) :
    ∃ T : Finset (V n q (q+L)), T.card ≤ n*(q+2*(budget n+1)*L+1) ∧
      (∀ a ∈ T, -a ∈ T) ∧ (∀ a ∈ T, -a ≠ a) ∧
      ∀ z : V n q (q+L), z.1+z.1 ≠ 0 → Paths T k z := by
  classical
  let H := height (budget n) q L
  let A := univ.filter (fun x : ZMod n => -x ≠ x)
  let I := Icc (-H) H
  let f := fun t : ZMod n × ℤ => jump q (q+L) t.1 t.2
  let T := (A ×ˢ I).image f
  have incl (x : ZMod n) (hx : -x ≠ x) (u : ℤ) (hu : |u| ≤ H) :
      jump q (q+L) x u ∈ T :=
    mem_image.mpr ⟨(x,u),mem_product.mpr
      ⟨mem_filter.mpr ⟨mem_univ _,hx⟩,mem_Icc.mpr (abs_le.mp hu)⟩,rfl⟩
  have rep (a) (h : a ∈ T) :
      ∃ x, ∃ u : ℤ, 4*u.natAbs < 3*q ∧ a = jump q (q+L) x u := by
    obtain ⟨⟨x,u⟩,b,rfl⟩ := mem_image.mp h
    have g : |u| ≤ H := abs_le.mpr (mem_Icc.mp (mem_product.mp b).2)
    refine ⟨x,u,?_,rfl⟩
    have ge : 4*|u| < 3*(q : ℤ) := lt_of_le_of_lt (mul_le_mul_of_nonneg_left g (by decide)) big
    rw [← Int.natCast_natAbs] at ge
    exact_mod_cast ge
  refine ⟨T,?_,?_,?_,?_⟩
  · apply card_image_le.trans
    rw [card_product]
    apply Nat.mul_le_mul
    · exact (card_filter_le _ _).trans (by rw [card_univ,ZMod.card])
    unfold I H height
    rw [Int.card_Icc,Int.toNat_le,mul_assoc 2]
    push_cast
    omega
  · intro a ha
    obtain ⟨⟨x,u⟩,g,rfl⟩ := mem_image.mp ha
    have hx : -x ≠ x := (mem_filter.mp (mem_product.mp g).1).2
    have e : -f (x,u) = jump q (q+L) (-x) (-u) := by
      simp [f,jump,signed_label x hx]
      ring
    rw [e]
    exact incl _ (fun eq => hx (neg_injective eq)) _
      (by rw [abs_neg];exact abs_le.mpr (mem_Icc.mp (mem_product.mp g).2))
  · intro a ha eq
    obtain ⟨⟨x,u⟩,g,rfl⟩ := mem_image.mp ha
    exact (mem_filter.mp (mem_product.mp g).1).2 (congrArg Prod.fst eq)
  intro z hz
  let B := forbidden z.1 z.2.1 (ZMod.castHom hd (ZMod P) z.2.2)
  let J := T.filter fun a => z-a ∈ T ∧ a.1 ∉ B ∧ (z-a).1 ∉ B
  have count : 2*k ≤ J.card := by
    apply le_trans _ (card_image_le (s:=J) (f:=Prod.fst))
    apply many z.1 hz B _ (forbidden_card _ _ _ hn) size
    intro x y e hx hy ne b c
    obtain ⟨u,v,hu,hv,g⟩ := cover hL hpos hp z x y e ne
    refine mem_image.mpr ⟨jump q (q+L) x u,mem_filter.mpr ⟨incl _ hx _ hu,?_⟩,rfl⟩
    rw [← g,add_sub_cancel_left]
    exact ⟨incl _ hy _ hv,b,c⟩
  have cl : ∀ a ∈ J, z-a ∈ J := by
    intro a ha
    obtain ⟨a1,a2,a3,a4⟩ := mem_filter.mp ha
    exact mem_filter.mpr ⟨a2,by rw [sub_sub_cancel];exact ⟨a1,a4,a3⟩⟩
  have inv : ∀ a ∈ J, -a ∉ J := by
    intro a ha hneg
    obtain ⟨a1,a2,a3,_⟩ := mem_filter.mp ha
    have a4 := (mem_filter.mp hneg).2.1
    obtain ⟨x,u,hu,rfl⟩ := rep _ a1
    obtain ⟨y,v,hv,e⟩ := rep _ a2
    obtain ⟨h,w,hw,g⟩ := rep _ a4
    exact a3 (collision hd hn hl hz x y h u v w hu hv hw
      (by rw [← e,add_sub_cancel]) (by rw [← g,add_sub_cancel]))
  refine ⟨J,fun x h => ⟨(mem_filter.mp h).1,(mem_filter.mp h).2.1⟩,count,?_,inv⟩
  intro a ha b hb bad
  exact inv _ (cl a ha) (by rw [bad];exact cl b hb)

#print axioms ordinary
end Sharp
