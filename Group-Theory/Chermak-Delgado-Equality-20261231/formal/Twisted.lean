import BaseRing
open Subgroup CD
namespace Spectrum
noncomputable section

variable {B : Type} [CommGroup B] {p m n : ℕ}

@[ext] structure Tw (m : ℕ) (b : B →* Cyc p) where
  x : ZMod (p*m)
  y : B

variable (b : B →* Cyc p)
variable [NeZero p] [NeZero m] [Fact (p ∣ m)]

def pair (y : B) (z : ZMod (p*m)) := up p m ((b y).toAdd * res p m z)

omit [NeZero m] in
theorem rp (y : B) (z : ZMod (p*m)) : res p m (pair b y z) = 0 :=
  res_up (Fact.out : p ∣ m) _

omit [NeZero p] in
theorem bm (x y : B) : (b (x*y)).toAdd = (b x).toAdd + (b y).toAdd := by
  rw [map_mul]; rfl

omit [NeZero p] in
theorem bo : (b 1).toAdd = 0 := by rw [map_one]; rfl


instance : Group (Tw m b) where
  one := ⟨0,1⟩
  mul u v := ⟨u.x + v.x + pair b u.y v.x,u.y*v.y⟩
  inv u := ⟨-u.x - pair b u.y⁻¹ u.x,u.y⁻¹⟩
  mul_assoc u v w := by
    apply Tw.ext _ (mul_assoc _ _ _)
    change u.x+v.x+pair b u.y v.x+w.x+pair b (u.y*v.y) w.x =
      u.x+(v.x+w.x+pair b v.y w.x)+pair b u.y (v.x+w.x+pair b v.y w.x)
    have h := rp b v.y w.x
    unfold pair at *
    rw [bm,add_mul,map_add,map_add (res p m),h,add_zero,map_add (res p m),mul_add,
        map_add (up p m)]
    abel
  one_mul u := by
    apply Tw.ext _ (one_mul _)
    change 0+u.x+pair b 1 u.x = _
    simp [pair,bo]
  mul_one u := by
    apply Tw.ext _ (mul_one _)
    change u.x+0+pair b u.y 0 = _
    simp [pair]
  inv_mul_cancel u := by
    apply Tw.ext _ (inv_mul_cancel _)
    change -u.x-pair b u.y⁻¹ u.x+u.x+pair b u.y⁻¹ u.x = 0
    abel

def twEquiv : Tw m b ≃ ZMod (p*m) × B :=
  ⟨fun u => (u.x,u.y),fun u => ⟨u.1,u.2⟩, fun _ => rfl,fun _ => rfl⟩

instance [Finite B] : Finite (Tw m b) := Finite.of_equiv _ (twEquiv b).symm

omit [NeZero p] [NeZero m] [Fact (p ∣ m)] in
theorem twSize : Nat.card (Tw m b) = p*m*Nat.card B := by
  rw [Nat.card_congr (twEquiv b),Nat.card_prod,Nat.card_zmod]

def plane : Tw m b →* Cyc p × Cyc p where
  toFun u := (Multiplicative.ofAdd (res p m u.x),b u.y)
  map_one' := Prod.ext (congrArg Multiplicative.ofAdd (map_zero _)) (map_one b)
  map_mul' u v := by
    refine Prod.ext (congrArg Multiplicative.ofAdd ?_) (map_mul b u.y v.y)
    change res p m (u.x+v.x+pair b u.y v.x) = _ + _
    rw [map_add,rp,add_zero,map_add]
    rfl

omit [NeZero m] in
theorem plane_onto (hb : Function.Surjective b) : Function.Surjective (plane (m := m) b) := by
  rintro ⟨z,w⟩
  obtain ⟨y,hy⟩ := hb w
  refine ⟨⟨z.toAdd.val,y⟩,Prod.ext (congrArg Multiplicative.ofAdd ?_) hy⟩
  exact (map_natCast (res p m) z.toAdd.val).trans (ZMod.natCast_zmod_val z.toAdd)

theorem mult_iff (u v : Tw m b) : u*v = v*u ↔
    (b u.y).toAdd * res p m v.x = (b v.y).toAdd * res p m u.x := by
  have hr : (u*v).x = (v*u).x ↔ _ :=
    show u.x + v.x + pair b u.y v.x = v.x + u.x + pair b v.y u.x ↔
      (b u.y).toAdd * res p m v.x = (b v.y).toAdd * res p m u.x by
        rw [add_comm v.x,add_right_inj]
        exact up_inj.eq_iff
  exact ⟨fun h => hr.mp (congrArg Tw.x h),fun h => Tw.ext (hr.mpr h) (mul_comm u.y v.y)⟩

theorem plane_ker (hb : Function.Surjective b) :
    (plane (m := m) b).ker = center (Tw m b) := by
  ext u
  rw [mem_center_iff,MonoidHom.mem_ker]
  constructor
  · intro h v
    have hx : res p m u.x = 0 := congrArg (fun z : Cyc p × Cyc p => z.1.toAdd) h
    have hy : (b u.y).toAdd = 0 := congrArg (fun z : Cyc p × Cyc p => z.2.toAdd) h
    rw [mult_iff,hx,hy,mul_zero,zero_mul]
  intro h
  obtain ⟨y,hy⟩ := hb (Multiplicative.ofAdd 1)
  have hx := (mult_iff b _ _).mp (h ⟨0,y⟩)
  have hz := (mult_iff b _ _).mp (h ⟨1,1⟩)
  simp [hy] at hx
  simp at hz
  exact Prod.ext (congrArg Multiplicative.ofAdd hx)
    (Multiplicative.toAdd.injective hz.symm)

theorem twNoncomm (hp : p.Prime) (hb : Function.Surjective b) : ¬IsMulCommutative (Tw m b) := by
  intro h
  obtain ⟨y,hy⟩ := hb (Multiplicative.ofAdd 1)
  have e := (mult_iff b _ _).mp (mul_comm (⟨0,y⟩ : Tw m b) ⟨1,1⟩)
  haveI : Fact p.Prime := ⟨hp⟩
  simp [hy] at e

def reduce : Tw m b →* Cyc m × B where
  toFun u := (Multiplicative.ofAdd (drop p m u.x),u.y)
  map_one' := Prod.ext (congrArg Multiplicative.ofAdd (map_zero _)) rfl
  map_mul' u v := by
    refine Prod.ext (congrArg Multiplicative.ofAdd ?_) rfl
    change drop p m (u.x+v.x+pair b u.y v.x) = _ + _
    rw [pair,map_add,down_up,add_zero,map_add]
    rfl

def level : Cyc p × B →* Tw m b where
  toFun u := ⟨up p m u.1.toAdd,u.2⟩
  map_one' := Tw.ext (map_zero _) rfl
  map_mul' u v := by
    refine Tw.ext ?_ rfl
    change up p m (u.1.toAdd+v.1.toAdd) =
      up p m u.1.toAdd + up p m v.1.toAdd + pair b u.2 (up p m v.1.toAdd)
    rw [map_add,pair,res_up (Fact.out : p ∣ m),mul_zero,map_zero,add_zero]

omit [NeZero m] in
theorem twCyclic : IsCyclic ((MonoidHom.snd (Cyc m) B).comp (reduce b)).ker := by
  let H := ((MonoidHom.snd (Cyc m) B).comp (reduce b)).ker
  have yy (u : H) : u.val.y = 1 := u.property
  let f : H →* Cyc (p*m) := {
    toFun u := Multiplicative.ofAdd u.val.x
    map_one' := rfl
    map_mul' := by
      intro u v
      apply Multiplicative.toAdd.injective
      change u.val.x + v.val.x + pair b u.val.y v.val.x = u.val.x + v.val.x
      rw [yy,pair,bo,zero_mul,map_zero,add_zero] }
  exact isCyclic_of_injective f fun x y h =>
    Subtype.ext (Tw.ext (congrArg Multiplicative.toAdd h) ((yy _).trans (yy _).symm))

theorem twKill (cas : p = 3 ∨ (p = 2 ∧ 4 ∣ m))
    (u : Tw m b) (h : u^p = 1) : u ∈ (level b).range := by
  suffices hx : (p : ZMod (p*m))*u.x = 0 by
    obtain ⟨w,hw⟩ := down_zero.mp (kill_drop hx)
    exact ⟨(Multiplicative.ofAdd w,u.y),Tw.ext hw rfl⟩
  rcases cas with rfl|⟨rfl,hm⟩
  · have e := congrArg Tw.x h
    rw [pow_succ,sq] at e
    change u.x + u.x + pair b u.y u.x + u.x + pair b (u.y*u.y) u.x = 0 at e
    unfold pair at e
    rw [bm,add_mul,map_add] at e
    have c (z : ZMod 3) : up 3 m z + up 3 m z + up 3 m z = 0 := by
      rw [← map_add,← map_add,show z+z+z = 0 from (by decide : ∀ z : ZMod 3, z+z+z=0) z,
        map_zero]
    push_cast
    calc
      _ = u.x + u.x + up 3 m ((b u.y).toAdd * res 3 m u.x) + u.x +
        (up 3 m ((b u.y).toAdd * res 3 m u.x) + up 3 m ((b u.y).toAdd * res 3 m u.x)) := by
          have t := c ((b u.y).toAdd * res 3 m u.x)
          linear_combination -t
      _ = 0 := e
  · have e := congrArg Tw.x h
    rw [sq] at e
    change u.x + u.x + pair b u.y u.x = 0 at e
    let z := (b u.y).toAdd * res 2 m u.x
    have t : 2 ∣ u.x.val := by
      have w : u.x + u.x + up 2 m z = 0 := e
      rw [← ZMod.natCast_zmod_val z,up_nat,← ZMod.natCast_zmod_val u.x,← Nat.cast_mul,
        ← Nat.cast_add,← Nat.cast_add,ZMod.natCast_zmod_eq_zero_iff_dvd] at w
      have k := (hm.trans (dvd_mul_left m 2)).trans w
      have d := dvd_mul_of_dvd_right hm z.val
      omega
    have zr : res 2 m u.x = 0 := by
      rw [← ZMod.natCast_zmod_val u.x,map_natCast,ZMod.natCast_zmod_eq_zero_iff_dvd]
      exact t
    rw [pair,zr,mul_zero,map_zero,add_zero] at e
    simpa only [Nat.cast_ofNat,two_mul] using e

theorem twTotal [Finite B] (hp : p.Prime) (hm : m = p^n)
    (cas : p = 3 ∨ (p = 2 ∧ 4 ∣ m)) (tors : ∀ y : B, y^p = 1) :
    total (Tw m b) = total (Cyc (p*m) × B) := by
  have key : total (Tw m b) + total B = total (Cyc m × B) + total (Cyc p × B) := by
    refine tower hp hm tors (reduce b) (level b) ?_ ?_ (twSize b) (twCyclic b) ?_ (twKill b cas)
    · rintro ⟨x,y⟩
      exact ⟨⟨x.toAdd.val,y⟩,Prod.ext (congrArg Multiplicative.ofAdd
        ((map_natCast (drop p m) x.toAdd.val).trans (ZMod.natCast_zmod_val x.toAdd))) rfl⟩
    · intro x y h
      exact Prod.ext (Multiplicative.toAdd.injective (up_inj (congrArg Tw.x h)))
        (congrArg Tw.y h)
    exact fun u => Prod.ext (congrArg Multiplicative.ofAdd (down_up u.1.toAdd)) rfl
  exact Nat.add_right_cancel (key.trans (flat_step hp hm tors).symm)
end
end Spectrum
