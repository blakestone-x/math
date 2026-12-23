import Carries
namespace Sharp
open Finset Transfer Polynomial
set_option maxHeartbeats 1400000

variable {n q p P : ℕ} [NeZero n] [NeZero q] [Fact P.Prime]

def jump (q p : ℕ) (x : ZMod n) (u : ℤ) : V n q p :=
  (x,↑u,↑(x.valMinAbs^2*u + x.valMinAbs^5))

private theorem root_of_pair (t : ZMod P) (x y h u v w : ℤ)
    (e : ↑(x^2*u+x^5) + (↑(y^2*v+y^5) : ZMod P) = t)
    (f : -↑(x^2*u+x^5) + (↑(h^2*w+h^5) : ZMod P) = t) :
    (poly (↑(x+y)) (↑(h-x)) (↑(u+v)) (↑(w-u)) t).IsRoot ↑x := by
  push_cast at e f ⊢
  apply eliminates (y:=↑u)
  · rw [add_sub_cancel_left,add_sub_cancel_left]
    exact e
  · rw [sub_add_cancel,sub_add_cancel]
    exact f

theorem collision (hd : P ∣ p) (hn : 2*n < P) (hl : 15 < P)
    {z : V n q p} (hz : z.1+z.1 ≠ 0)
    (x y h : ZMod n) (u v w : ℤ)
    (hu : 4*u.natAbs < 3*q) (hv : 4*v.natAbs < 3*q) (hw : 4*w.natAbs < 3*q)
    (e : jump q p x u + jump q p y v = z)
    (f : -jump q p x u + jump q p h w = z) :
    x ∈ forbidden z.1 z.2.1 (ZMod.castHom hd (ZMod P) z.2.2) := by
  let ρ := ZMod.castHom hd (ZMod P)
  let A := x.valMinAbs+y.valMinAbs
  let B := h.valMinAbs-x.valMinAbs
  have a : (A : ZMod n) = z.1 := by
    unfold A
    rw [Int.cast_add,ZMod.coe_valMinAbs,ZMod.coe_valMinAbs]
    exact congrArg Prod.fst e
  have b : (B : ZMod n) = z.1 := by
    unfold B
    rw [Int.cast_sub,ZMod.coe_valMinAbs,ZMod.coe_valMinAbs,sub_eq_add_neg,add_comm]
    exact congrArg Prod.fst f
  have na : A.natAbs ≤ n := by
    have := ZMod.natAbs_valMinAbs_le x
    have := ZMod.natAbs_valMinAbs_le y
    unfold A
    omega
  have nb : B.natAbs ≤ n := by
    have := ZMod.natAbs_valMinAbs_le h
    have := ZMod.natAbs_valMinAbs_le x
    unfold B
    omega
  have nz : z.1 ≠ 0 := by intro eq; exact hz (by rw [eq,zero_add])
  have ea := small_nonzero P (w:=A) (by omega) (by intro g;apply nz;rw [← a,g,Int.cast_zero])
  have eb := small_nonzero P (w:=B) (by omega) (by intro g;apply nz;rw [← b,g,Int.cast_zero])
  have ec : (A : ZMod P)+B ≠ 0 := by
    rw [← Int.cast_add]
    apply small_nonzero P (by omega)
    intro g
    apply hz
    have e0 := congrArg (fun t : ℤ => (t:ZMod n)) g
    change (↑(A+B):ZMod n) = ↑(0:ℤ) at e0
    rw [Int.cast_add A B,a,b,Int.cast_zero] at e0
    exact e0
  have eo : (15:ZMod P) ≠ 0 := by
    exact_mod_cast small_nonzero P (w:=15) hl (by decide)
  have su : (↑(u+v) : ZMod q) = z.2.1 := by
    rw [Int.cast_add]
    exact congrArg (fun r => r.2.1) e
  have sv : (↑(w-u) : ZMod q) = z.2.1 := by
    rw [Int.cast_sub,sub_eq_add_neg,add_comm]
    exact congrArg (fun r => r.2.1) f
  have et := congrArg ρ (show ↑(x.valMinAbs^2*u+x.valMinAbs^5) +
      (↑(y.valMinAbs^2*v+y.valMinAbs^5) : ZMod p) = z.2.2 from congrArg (fun r => r.2.2) e)
  have ft := congrArg ρ (show -↑(x.valMinAbs^2*u+x.valMinAbs^5) +
      (↑(h.valMinAbs^2*w+h.valMinAbs^5) : ZMod p) = z.2.2 from congrArg (fun r => r.2.2) f)
  simp only [map_add,map_neg,map_intCast] at et ft
  have ne : poly (A:ZMod P) ↑B ↑(u+v) ↑(w-u) (ρ z.2.2) ≠ 0 := by
    intro eq
    have g := degree_four _ _ ↑(u+v) ↑(w-u) (ρ z.2.2) (mul_ne_zero (mul_ne_zero (mul_ne_zero eo ea) eb) ec)
    rw [eq,natDegree_zero] at g
    contradiction
  refine mem_filter.mpr ⟨mem_univ _,mem_biUnion.mpr ⟨((↑A,↑B),(↑(u+v),↑(w-u))),?_,?_⟩⟩
  · exact mem_product.mpr ⟨mem_product.mpr ⟨label_shift P A na a nz,label_shift P B nb b nz⟩,
      mem_product.mpr ⟨shift P _ (by omega) su,shift P _ (by omega) sv⟩⟩
  · exact Multiset.mem_toFinset.mpr ((mem_roots ne).mpr
      (root_of_pair _ _ _ _ _ _ _ et ft))

#print axioms collision
end Sharp
