import Semigroup.Scalar
open scoped BigOperators
namespace SemigroupCover
variable {q : ℕ} [NeZero q]

abbrev pairFiber (a b c d : ℤ) (r s : ZMod q) :=
  {p : ZMod q×ZMod q // (a:ZMod q)*p.1+(b:ZMod q)*p.2=r ∧
    (c:ZMod q)*p.1+(d:ZMod q)*p.2=s}

theorem triangular_fiber_bound (g h k : ℤ) (hg : g≠0) (hk : k≠0) (r s : ZMod q) :
    Nat.card (pairFiber g 0 h k r s) ≤ g.natAbs*k.natAbs := by
  classical
  let A := {x : ZMod q // (g:ZMod q)*x=r}
  let B : A→Type := fun x=>{y : ZMod q // (k:ZMod q)*y=s-(h:ZMod q)*x.val}
  let f : pairFiber g 0 h k r s→Sigma B := fun p=>
    ⟨⟨p.val.1,by simpa using p.property.1⟩,⟨p.val.2,by
      apply eq_sub_of_add_eq
      simpa [add_comm] using p.property.2⟩⟩
  have hf : Function.Injective f := by
    intro x y he
    apply Subtype.ext
    apply Prod.ext
    · exact congrArg (fun t : Sigma B=>t.1.val) he
    · exact congrArg (fun t : Sigma B=>t.2.val) he
  letI : Fintype A := Fintype.ofFinite A
  have hcard : Nat.card (Sigma B) ≤ g.natAbs*k.natAbs := by
    rw [Nat.card_sigma]
    calc _ ≤ ∑ _ : A,k.natAbs := Finset.sum_le_sum (fun x _=>scalar_int_fiber k hk _)
      _=Nat.card A*k.natAbs := by simp [Nat.card_eq_fintype_card]
      _≤g.natAbs*k.natAbs := Nat.mul_le_mul_right _ (scalar_int_fiber g hg r)
  exact (Nat.card_le_card_of_injective f hf).trans hcard

theorem bezout_normalized (a b : ℤ) (h : a.gcd b≠0) :
    let g : ℤ := a.gcd b
    let x : ℤ := a/g
    let y : ℤ := b/g
    let u : ℤ := a.gcdA b
    let v : ℤ := a.gcdB b
    x*g=a ∧ y*g=b ∧ u*x+v*y=1 := by
  dsimp only
  have hx := Int.ediv_mul_cancel (Int.gcd_dvd_left a b)
  have hy := Int.ediv_mul_cancel (Int.gcd_dvd_right a b)
  refine ⟨hx,hy,?_⟩
  have hg : (↑(a.gcd b):ℤ)≠0 := by exact_mod_cast h
  apply Int.eq_of_mul_eq_mul_right hg
  calc _=a.gcdA b*a+a.gcdB b*b := by rw [add_mul,mul_assoc,hx,mul_assoc,hy]
    _=(a.gcd b:ℤ) := by rw [mul_comm (a.gcdA b),mul_comm (a.gcdB b)]; exact (Int.gcd_eq_gcd_ab a b).symm
    _=_:=by ring

theorem pair_fiber_det_bound (a b c d : ℤ) (hD : a*d-b*c≠0) (r s : ZMod q) :
    Nat.card (pairFiber a b c d r s) ≤ (a*d-b*c).natAbs := by
  classical
  let g : ℤ := a.gcd b
  let x : ℤ := a/g
  let y : ℤ := b/g
  let u : ℤ := a.gcdA b
  let v : ℤ := a.gcdB b
  let k : ℤ := d*x-c*y
  let h : ℤ := c*u+d*v
  have hg0 : a.gcd b≠0 := by
    intro he
    obtain ⟨ha,hb⟩:=(Int.gcd_eq_zero_iff).mp he
    apply hD
    simp [ha,hb]
  have hg : g≠0 := by dsimp [g]; exact_mod_cast hg0
  obtain ⟨hx,hy,hbez⟩ := bezout_normalized a b hg0
  change x*g=a at hx
  change y*g=b at hy
  change u*x+v*y=1 at hbez
  have hDet : g*k=a*d-b*c := by
    dsimp [k]
    calc _=d*(x*g)-c*(y*g) := by ring
      _=_:=by rw [hx,hy]; ring
  have hk : k≠0 := by intro he; apply hD; rw [←hDet,he,mul_zero]
  have hxq : (x:ZMod q)*(g:ZMod q)=a := by simpa only [Int.cast_mul] using congrArg (fun z : ℤ=>(z:ZMod q)) hx
  have hyq : (y:ZMod q)*(g:ZMod q)=b := by simpa only [Int.cast_mul] using congrArg (fun z : ℤ=>(z:ZMod q)) hy
  have hbq : (u:ZMod q)*(x:ZMod q)+(v:ZMod q)*(y:ZMod q)=1 := by simpa only [Int.cast_mul,Int.cast_add,Int.cast_one] using congrArg (fun z : ℤ=>(z:ZMod q)) hbez
  have hkq : (k:ZMod q)=(d:ZMod q)*(x:ZMod q)-(c:ZMod q)*(y:ZMod q) := by dsimp [k]; push_cast; rfl
  have hhq : (h:ZMod q)=(c:ZMod q)*(u:ZMod q)+(d:ZMod q)*(v:ZMod q) := by dsimp [h]; push_cast; rfl
  let X : ZMod q×ZMod q→ZMod q := fun p=>(x:ZMod q)*p.1+(y:ZMod q)*p.2
  let Y : ZMod q×ZMod q→ZMod q := fun p=>-(v:ZMod q)*p.1+(u:ZMod q)*p.2
  have rec1 (p : ZMod q×ZMod q) : (u:ZMod q)*X p-(y:ZMod q)*Y p=p.1 := by
    calc _=((u:ZMod q)*(x:ZMod q)+(v:ZMod q)*(y:ZMod q))*p.1 := by dsimp [X,Y]; ring
      _=_:=by rw [hbq,one_mul]
  have rec2 (p : ZMod q×ZMod q) : (v:ZMod q)*X p+(x:ZMod q)*Y p=p.2 := by
    calc _=((u:ZMod q)*(x:ZMod q)+(v:ZMod q)*(y:ZMod q))*p.2 := by dsimp [X,Y]; ring
      _=_:=by rw [hbq,one_mul]
  let f : pairFiber a b c d r s→pairFiber g 0 h k r s := fun p=>
    ⟨(X p.val,Y p.val),by
      constructor
      · change (g:ZMod q)*X p.val+(0:ℤ)*Y p.val=r
        simp only [Int.cast_zero,zero_mul,add_zero]
        calc _=(x:ZMod q)*(g:ZMod q)*p.val.1+(y:ZMod q)*(g:ZMod q)*p.val.2 := by dsimp [X]; ring
          _=r := by rw [hxq,hyq]; exact p.property.1
      · change (h:ZMod q)*X p.val+(k:ZMod q)*Y p.val=s
        rw [hhq,hkq]
        calc _=(c:ZMod q)*((u:ZMod q)*X p.val-(y:ZMod q)*Y p.val)+
          (d:ZMod q)*((v:ZMod q)*X p.val+(x:ZMod q)*Y p.val) := by ring
          _=s:=by rw [rec1,rec2]; exact p.property.2⟩
  have hf : Function.Injective f := by
    intro p p' he
    have hX : X p.val=X p'.val := congrArg (fun z : pairFiber g 0 h k r s=>z.val.1) he
    have hY : Y p.val=Y p'.val := congrArg (fun z : pairFiber g 0 h k r s=>z.val.2) he
    apply Subtype.ext
    apply Prod.ext
    · rw [←rec1 p.val,←rec1 p'.val,hX,hY]
    · rw [←rec2 p.val,←rec2 p'.val,hX,hY]
  calc _≤Nat.card (pairFiber g 0 h k r s) := Nat.card_le_card_of_injective f hf
    _≤g.natAbs*k.natAbs := triangular_fiber_bound g h k hg hk r s
    _=(a*d-b*c).natAbs := by rw [←Int.natAbs_mul,hDet]

end SemigroupCover

#print axioms SemigroupCover.pairFiber
#print axioms SemigroupCover.triangular_fiber_bound
#print axioms SemigroupCover.bezout_normalized
#print axioms SemigroupCover.pair_fiber_det_bound
