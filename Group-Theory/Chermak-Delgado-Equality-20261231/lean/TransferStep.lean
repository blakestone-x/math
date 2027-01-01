import SmallCenter
import Mathlib.GroupTheory.Transfer

open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G] {x y : G} {p : ℕ}

/-- Transfer into a cyclic factor on any element that complements it
    setwise. No normality hypothesis is needed. -/
theorem cyclic_transfer (X : Subgroup G) [IsCyclic X] :
    ∃ f : G →* G, (∀ z, f z ∈ X) ∧
      ∀ z, Covers X (zpowers z) → f z = z^X.index := by
  letI := IsCyclic.commGroup (α := X)
  refine ⟨X.subtype.comp (MonoidHom.transfer (MonoidHom.id X)),fun z => Subtype.property _,?_⟩
  intro z h
  have key (k : ℕ) (g : G) (hg : g⁻¹ * z^k * g ∈ X) :
      g⁻¹ * z^k * g = z^k := by
    obtain ⟨u,v,rfl⟩ := h.symm g
    have hc : (u : G) * z^k = z^k * u :=
      (zpowers z).mul_comm_of_mem_isMulCommutative u.2 (pow_mem (mem_zpowers _) _)
    have eq : ((u : G)*v)⁻¹*z^k*((u : G)*v) = (v : G)⁻¹*z^k*v := by
      rw [mul_inv_rev,mul_assoc,← mul_assoc (z^k),← hc]
      group
    rw [eq] at hg ⊢
    have w := X.mul_comm_of_mem_isMulCommutative v.2 hg
    apply mul_right_cancel (b := (v : G))
    exact w.symm.trans (by group)
  rw [MonoidHom.comp_apply,MonoidHom.transfer_eq_pow _ _ key]
  rfl

theorem Covers.factor_size {X Y : Subgroup G} (h : Covers X Y) :
    Nat.card ↥(X ⊓ Y) * X.index = Nat.card Y := by
  apply Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := X))
  rw [h.order,← X.card_mul_index]
  ring

theorem Covers.index_bound {X : Subgroup G} {z : G} {m : ℕ}
    (h : Covers X (zpowers z)) (hm : 0 < m) (hz : z^m ∈ X) : X.index ≤ m := by
  have le : zpowers (z^m) ≤ X ⊓ zpowers z :=
    le_inf (zpowers_le.mpr hz) (zpowers_le.mpr (pow_mem (mem_zpowers _) _))
  have k := card_le_of_le le
  rw [Nat.card_zpowers,orderOf_pow] at k
  have b := h.factor_size
  rw [Nat.card_zpowers] at b
  have d := Nat.mul_le_mul_right ((orderOf z).gcd m) k
  rw [Nat.div_mul_cancel (Nat.gcd_dvd_left _ _),← b] at d
  exact (Nat.le_of_mul_le_mul_left d Nat.card_pos).trans
    (Nat.le_of_dvd hm (Nat.gcd_dvd_right _ _))

theorem in_smaller (hp : p.Prime) (pg : IsPGroup p G) {X : Subgroup G} [IsCyclic X]
    {u v : G} (hu : u ∈ X) (hv : v ∈ X) (le : orderOf u ≤ orderOf v) : u ∈ zpowers v := by
  rcases nested hp pg (zpowers_le.mpr hu) (zpowers_le.mpr hv) with h|h
  · exact zpowers_le.mp h
  apply zpowers_le.mp
  exact (eq_of_le_of_card_ge h (by rwa [Nat.card_zpowers,Nat.card_zpowers])).ge


/- A short transfer test. All twists by the first factor are long.
    For the second factor only two transversals are required. -/
set_option maxHeartbeats 800000 in
theorem transfer_test (hp : p.Prime) (pg : IsPGroup p G)
    (h : Covers (zpowers x) (zpowers y)) (le : orderOf y ≤ orderOf x)
    (common : 1 < Nat.card ↥(zpowers x ⊓ zpowers y))
    (all : ∀ a ∈ zpowers x, Covers (zpowers x) (zpowers (a*y)) ∧ orderOf y ≤ orderOf (a*y))
    (pos : Covers (zpowers y) (zpowers (x*y)))
    (neg : Covers (zpowers y) (zpowers (x⁻¹*y))) :
    orderOf y = orderOf x ∧ Nat.card ↥(zpowers x ⊓ zpowers y) = 2 ∧
      orderOf (x*y) = orderOf x := by
  let X := zpowers x
  let Y := zpowers y
  let I := X ⊓ Y
  let m := X.index
  haveI : IsCyclic X := X.isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,rfl⟩
  haveI : IsCyclic Y := Y.isCyclic_iff_exists_zpowers_eq_top.mpr ⟨y,rfl⟩
  obtain ⟨f,hf,F⟩ := cyclic_transfer X
  obtain ⟨g,_,D⟩ := cyclic_transfer Y
  have fy : f y = y^m := F y h
  have ym : y^m ∈ X := fy ▸ hf y
  have yc : Nat.card I * m = orderOf y := h.factor_size.trans (Nat.card_zpowers _)
  have mp : 0 < m := Nat.pos_of_ne_zero (fun e => by rw [e,mul_zero] at yc; exact (orderOf_pos y).ne yc)
  have lt : m < orderOf y := by
    rw [← yc]
    exact (one_mul m).symm.trans_lt (Nat.mul_lt_mul_of_pos_right common mp)
  have no : y^m ∉ zpowers (f x) := by
    intro mem
    obtain ⟨j,hj⟩ := mem_zpowers_iff.mp mem
    have u := all ((x^j)⁻¹) (X.inv_mem (X.zpow_mem (mem_zpowers _) j))
    have kill := (F _ u.1).symm
    rw [map_mul,map_inv,map_zpow,hj,fy,inv_mul_cancel] at kill
    exact (not_le.mpr lt) (u.2.trans (Nat.le_of_dvd mp (orderOf_dvd_of_pow_eq_one kill)))
  have sm : orderOf (f x) < orderOf (y^m) :=
    lt_of_not_ge fun ge => no (in_smaller hp pg ym (hf _) ge)
  have fx := in_smaller hp pg (hf _) ym sm.le
  have v := all x (mem_zpowers _)
  have eq := F _ v.1
  rw [map_mul,fy] at eq
  have vm : (x*y)^m ∈ Y := by
    rw [← eq]
    exact Y.mul_mem (zpowers_le.mpr (Y.pow_mem (mem_zpowers _) m) fx) (Y.pow_mem (mem_zpowers _) m)
  have ix : Y.index = m := by
    apply le_antisymm (pos.index_bound mp vm)
    refine Nat.le_of_mul_le_mul_left ?_ (Nat.card_pos (α := Y))
    change Nat.card Y * m ≤ Nat.card Y * Y.index
    rw [Y.card_mul_index,← X.card_mul_index]
    exact Nat.mul_le_mul_right m (by unfold X Y; rwa [Nat.card_zpowers,Nat.card_zpowers])
  have sz : orderOf y = orderOf x := by
    have c := Y.card_mul_index.trans X.card_mul_index.symm
    rw [ix] at c
    rw [← Nat.card_zpowers,← Nat.card_zpowers]
    exact Nat.eq_of_mul_eq_mul_right mp c
  have gx : g x = x^m := (D x h.symm).trans (by rw [ix])
  have compare (a : G) (ha : a ∈ X) (cv : Covers Y (zpowers (a*y))) :
      f a * f y = g a * g y := by
    rw [← map_mul,← map_mul,F _ (all a ha).1,D _ cv,ix]
  have q := compare x (mem_zpowers _) pos
  have r := compare x⁻¹ (inv_mem (mem_zpowers _)) neg
  rw [map_inv,map_inv] at r
  have sqeq : (f x)^2 = (x^m)^2 := by
    rw [← gx]
    calc
      _ = f x * f y * (f x⁻¹ * f y)⁻¹ := by rw [map_inv,sq]; group
      _ = _ := by rw [map_inv,q,r,sq]; group
  have oy : orderOf (y^m) = Nat.card I := by
    rw [orderOf_pow_of_dvd mp.ne' (by rw [← yc]; exact dvd_mul_left _ _),
      ← yc,Nat.mul_div_cancel _ mp]
  have ox : orderOf (x^m) = Nat.card I := by rw [orderOf_pow,← sz,← orderOf_pow,oy]
  have xm : x^m ∈ X := X.pow_mem (mem_zpowers _) _
  rw [oy] at sm
  have ub : orderOf (x^m) ≤ 2 := by
    let z := x^m * (f x)⁻¹
    have zm : z ∈ X := X.mul_mem xm (X.inv_mem (hf _))
    have c : Commute (x^m) ((f x)⁻¹) := X.mul_comm_of_mem_isMulCommutative xm (X.inv_mem (hf _))
    have cz : z^2 = 1 := by rw [show z = x^m * (f x)⁻¹ from rfl,c.mul_pow,inv_pow,sqeq,mul_inv_cancel]
    have oz := Nat.le_of_dvd (by decide : 0 < 2) (orderOf_dvd_of_pow_eq_one cz)
    apply le_of_not_gt
    intro gt
    let U := zpowers (f x)
    let V := zpowers z
    have lt' (W : Subgroup G) (hW : x^m ∈ W) : Nat.card I ≤ Nat.card W :=
      ox ▸ (Nat.card_zpowers _).symm.le.trans (card_le_of_le (zpowers_le.mpr hW))
    have e : z * f x = x^m := inv_mul_cancel_right _ _
    rcases nested hp pg (zpowers_le.mpr (hf x)) (zpowers_le.mpr zm) with a|a
    · have u := lt' V (e ▸ V.mul_mem (mem_zpowers _) (zpowers_le.mp a))
      rw [show V = zpowers z from rfl,Nat.card_zpowers] at u
      omega
    have u := lt' U (e ▸ U.mul_mem (zpowers_le.mp a) (mem_zpowers _))
    rw [show U = zpowers (f x) from rfl,Nat.card_zpowers] at u
    omega
  have two : Nat.card I = 2 := by change 1 < Nat.card I at common; omega
  refine ⟨sz,two,le_antisymm ?_ (sz ▸ v.2)⟩
  have one := orderOf_eq_one_iff.mp (show orderOf (f x) = 1 from
    by have := orderOf_pos (f x); omega)
  rw [one,one_mul] at eq
  apply Nat.le_of_dvd (orderOf_pos _)
  apply orderOf_dvd_of_pow_eq_one
  rw [← sz,← yc,mul_comm,pow_mul,← eq,oy.symm]
  exact pow_orderOf_eq_one _
end
end CD
