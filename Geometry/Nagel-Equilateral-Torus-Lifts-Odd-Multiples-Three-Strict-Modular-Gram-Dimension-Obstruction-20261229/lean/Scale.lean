import Full
open Matrix
namespace ScaleMod3

abbrev Big (M : ℕ) := ZMod (M*3)

def reduce (M : ℕ) : Big M →+* ZMod 3 :=
  ZMod.castHom (dvd_mul_left 3 M) (ZMod 3)

def lift (M : ℕ) (a : ZMod 3) : Big M := (M*a.val : ℕ)

theorem lift_reduce (M : ℕ) [NeZero M] (a : Big M) :
    lift M (reduce M a) = (M : Big M)*a := by
  have hmod : reduce M a = (a.val : ZMod 3) := by
    rw [reduce,ZMod.castHom_apply,← ZMod.natCast_val]
  rw [lift,hmod,ZMod.val_natCast]
  have h1 := Nat.mod_add_div a.val 3
  have h2 : ((M*3 : ℕ) : Big M) = 0 := ZMod.natCast_self _
  have h3 := congrArg (fun x : ℕ => (M*x : Big M)) h1
  push_cast at h3
  push_cast at h2
  rw [mul_add, ← mul_assoc, h2, zero_mul, add_zero] at h3
  push_cast at h3 ⊢
  simpa using h3

theorem injective_lift (M : ℕ) [NeZero M] : Function.Injective (lift M) := by
  intro a b hab
  have h := congrArg ZMod.val hab
  simp only [lift,ZMod.val_natCast,Nat.mul_mod_mul_left] at h
  rw [Nat.mod_eq_of_lt (ZMod.val_lt a), Nat.mod_eq_of_lt (ZMod.val_lt b)] at h
  exact ZMod.val_injective 3 (Nat.eq_of_mul_eq_mul_left (NeZero.pos M) h)

theorem lift_add (M : ℕ) [NeZero M] (a b : ZMod 3) :
    lift M (a+b) = lift M a + lift M b := by
  obtain ⟨x,rfl⟩ := ZMod.castHom_surjective (dvd_mul_left 3 M) a
  obtain ⟨y,rfl⟩ := ZMod.castHom_surjective (dvd_mul_left 3 M) b
  change lift M (reduce M x + reduce M y) = lift M (reduce M x) + lift M (reduce M y)
  rw [← map_add]
  simp only [lift_reduce,mul_add]

theorem lift_smul (M : ℕ) [NeZero M] (r : Big M) (a : ZMod 3) :
    lift M (reduce M r * a) = r * lift M a := by
  obtain ⟨x,rfl⟩ := ZMod.castHom_surjective (dvd_mul_left 3 M) a
  change lift M (reduce M r * reduce M x) = r * lift M (reduce M x)
  rw [← map_mul]
  simp only [lift_reduce]
  ring

theorem lift_zero (M : ℕ) : lift M 0 = 0 := by simp [lift]

def liftVec (M m : ℕ) (v : Fin m → ZMod 3) : Fin m → Big M := fun j => lift M (v j)

theorem injective_liftVec (M m : ℕ) [NeZero M] :
    Function.Injective (liftVec M m) := by
  intro a b h
  ext j
  exact injective_lift M (congrFun h j)

def redVec (M m : ℕ) (v : Fin m → Big M) : Fin m → ZMod 3 := fun j => reduce M (v j)

theorem redVec_surjective (M m : ℕ) : Function.Surjective (redVec M m) := by
  intro v
  choose w hw using fun j => ZMod.castHom_surjective (dvd_mul_left 3 M) (v j)
  exact ⟨w,funext hw⟩

theorem liftVec_add (M m : ℕ) [NeZero M] (a b : Fin m → ZMod 3) :
    liftVec M m (a+b) = liftVec M m a + liftVec M m b := by
  ext j
  exact lift_add M (a j) (b j)

theorem liftVec_smul (M m : ℕ) [NeZero M] (r : Big M) (a : Fin m → ZMod 3) :
    liftVec M m (reduce M r • a) = r • liftVec M m a := by
  ext j
  exact lift_smul M r (a j)

theorem lifted_mulVec (M m : ℕ) [NeZero M] (v : Fin m → Big M) :
    liftVec M m ((ModularGram.simpleGram (F:=ZMod 3) m).mulVec (redVec M m v)) =
      ((M:Big M) • ModularGram.simpleGram m).mulVec v := by
  ext i
  have h : reduce M ((ModularGram.simpleGram (F:=Big M) m).mulVec v i) =
      (ModularGram.simpleGram (F:=ZMod 3) m).mulVec (redVec M m v) i := by
    rw [ModularGram.mulVec_simplify,ModularGram.mulVec_simplify,map_add,map_sum]
    rfl
  change lift M _ = _
  rw [← h,lift_reduce,Matrix.smul_mulVec]
  rfl

theorem scaled_rank_lower (M m d : ℕ) [NeZero M] (hm : (m:ZMod 3)+1=0) (hp : 0<m)
    (A : Matrix (Fin m) (Fin d) (Big M)) (B : Matrix (Fin d) (Fin m) (Big M))
    (h : A*B = (M:Big M) • ModularGram.simpleGram m) : m-1 ≤ d := by
  let W := LinearMap.range (A*B).mulVecLin
  let U := LinearMap.range (ModularGram.simpleGram (F:=ZMod 3) m).mulVecLin
  have ex : ∀ w : W, ∃ y : Fin m → ZMod 3, liftVec M m y = w.val := by
    intro w
    obtain ⟨v,hv⟩ := LinearMap.mem_range.mp w.property
    refine ⟨(ModularGram.simpleGram m).mulVec (redVec M m v), ?_⟩
    rw [lifted_mulVec,← h]
    exact hv
  let Tfun : W → (Fin m → ZMod 3) := fun w => Classical.choose (ex w)
  have hTfun : ∀ w : W, liftVec M m (Tfun w) = w.val := fun w => Classical.choose_spec (ex w)
  let T : W →ₛₗ[reduce M] (Fin m → ZMod 3) :=
    { toFun := Tfun
      map_add' := by
        intro x y
        apply injective_liftVec M m
        rw [liftVec_add]
        simp only [hTfun]
        rfl
      map_smul' := by
        intro r x
        apply injective_liftVec M m
        rw [liftVec_smul]
        simp only [hTfun]
        rfl }
  have hr : Set.range T = ↑U := by
    ext y
    constructor
    · rintro ⟨w,rfl⟩
      obtain ⟨v,hv⟩ := LinearMap.mem_range.mp w.property
      refine ⟨redVec M m v, ?_⟩
      apply injective_liftVec M m
      change liftVec M m ((ModularGram.simpleGram m).mulVec (redVec M m v)) = liftVec M m (Tfun w)
      rw [lifted_mulVec,← h]
      exact hv.trans (hTfun w).symm
    · rintro ⟨v,rfl⟩
      obtain ⟨x,rfl⟩ := redVec_surjective M m v
      let w : W := ⟨(A*B).mulVec x, ⟨x,rfl⟩⟩
      refine ⟨w,?_⟩
      apply injective_liftVec M m
      change liftVec M m (Tfun w) = liftVec M m ((ModularGram.simpleGram m).mulVec (redVec M m x))
      rw [hTfun,lifted_mulVec,← h]
  letI : IsPrincipalIdealRing (Big M) :=
    IsPrincipalIdealRing.of_surjective (Int.castRingHom (Big M)) ZMod.intCast_surjective
  exact ModularGram.transfer_rank_lower (reduce M) hm hp A B T hr

theorem scaled_unit_rank_lower (M m d : ℕ) [NeZero M]
    (hm : (m:ZMod 3)+1=0) (hp : 0<m)
    (A : Matrix (Fin m) (Fin d) (Big M)) (B : Matrix (Fin d) (Fin m) (Big M))
    (u : (Big M)ˣ)
    (h : A*B = ((u:Big M)*(M:Big M)) • ModularGram.simpleGram m) : m-1 ≤ d := by
  apply scaled_rank_lower M m d hm hp ((↑u⁻¹:Big M) • A) B
  rw [Matrix.smul_mul,h,smul_smul,← mul_assoc,Units.inv_mul,one_mul]

theorem prime_power_obstruction (k m d : ℕ) (hm : (m:ZMod 3)+1=0)
    (hp : 0<m)
    (A : Matrix (Fin m) (Fin d) (Big (3^k)))
    (B : Matrix (Fin d) (Fin m) (Big (3^k)))
    (u : (Big (3^k))ˣ)
    (h : A*B = ((u:Big (3^k))*((3^k:ℕ):Big (3^k))) • ModularGram.simpleGram m) :
    m-1 ≤ d :=
  scaled_unit_rank_lower _ m d hm hp A B u h

theorem six_sum_sq (N : ℕ) :
    6 * (∑ j ∈ Finset.range N, j^2) = N*(N-1)*(2*N-1) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ, Nat.mul_add,ih]
    cases N with
    | zero => simp
    | succ n =>
      have h1 : n.succ - 1 = n := by omega
      have h2 : 2*n.succ - 1 = 2*n+1 := by omega
      have h3 : n.succ.succ - 1 = n+1 := by omega
      have h4 : 2*n.succ.succ - 1 = 2*n+3 := by omega
      rw [h1,h2,h3,h4]
      ring

theorem square_coefficient_unit (k t : ℕ) (ht : ¬ 3 ∣ t)
    (N : ℕ) (hN : N=3^k*3*t) (c : Big (3^k))
    (hc : 4*c = ((∑ j ∈ Finset.range N, j^2 : ℕ) : Big (3^k))) :
    ∃ u : (Big (3^k))ˣ, c = (u:Big (3^k))*((3^k:ℕ):Big (3^k)) := by
  have h3N : 3 ∣ N := ⟨3^k*t, by rw [hN]; ring⟩
  have h3a : ¬ 3 ∣ N-1 := by
    have hp : 0 < N := by
      rw [hN]
      have ht0 : 0<t := by
        by_contra! h
        have : t=0 := by omega
        simp [this] at ht
      positivity
    omega
  have h3b : ¬ 3 ∣ 2*N-1 := by
    have hp : 0 < N := by
      rw [hN]
      have ht0 : 0<t := by
        by_contra! h
        have : t=0 := by omega
        simp [this] at ht
      positivity
    omega
  have H := six_sum_sq N
  have H'' : 6 * (∑ j ∈ Finset.range N, j^2) = 3*(3^k*t*(N-1)*(2*N-1)) := by
    rw [H]
    have hN' : N = 3*(3^k*t) := by rw [hN]; ring
    nth_rw 1 [hN']
    ring
  have H' : 2 * (∑ j ∈ Finset.range N, j^2) = 3^k*t*(N-1)*(2*N-1) := by omega
  let R := Big (3^k)
  have hcop : (t*(N-1)*(2*N-1)).Coprime (3^k*3) := by
    have hprim : Nat.Prime 3 := by decide
    have hcop3 : (t*(N-1)*(2*N-1)).Coprime 3 := by
      apply Nat.Coprime.symm
      rw [hprim.coprime_iff_not_dvd, hprim.dvd_mul, hprim.dvd_mul]
      exact not_or.mpr ⟨not_or.mpr ⟨ht,h3a⟩,h3b⟩
    exact (hcop3.pow_right k).mul_right hcop3
  have h8cop : Nat.Coprime 8 (3^k*3) := ((by decide : Nat.Coprime 8 3).pow_right k).mul_right (by decide)
  let v : Rˣ := ZMod.unitOfCoprime (t*(N-1)*(2*N-1)) hcop
  let w : Rˣ := ZMod.unitOfCoprime 8 h8cop
  have hv : (v:R) = ((t*(N-1)*(2*N-1):ℕ):R) := ZMod.coe_unitOfCoprime _ _
  have hw : (w:R) = 8 := ZMod.coe_unitOfCoprime _ _
  have hcast := congrArg (fun x : ℕ => (x:Big (3^k))) H'
  push_cast at hcast
  have hcc : (w:R)*c = (v:R)*((3^k:ℕ):R) := by
    rw [hw,hv]
    change 8*c = ((t*(N-1)*(2*N-1):ℕ):Big (3^k))*((3^k:ℕ):Big (3^k))
    push_cast
    push_cast at hc
    linear_combination 2*hc+hcast
  refine ⟨w⁻¹*v, ?_⟩
  apply (Units.mul_right_inj w).mp
  rw [hcc, Units.val_mul, ← mul_assoc, ← mul_assoc, Units.mul_inv, one_mul]

theorem exact_modular_gram_obstruction (k t N d : ℕ) (ht : ¬3 ∣ t)
    (hN : N=3^k*3*t) (hpos : 3 < N)
    (V : Matrix (Fin (N-1)) (Fin d) (Big (3^k)))
    (hn : ∀ i, 2*(∑ j, V i j^2) = ((∑ l ∈ Finset.range N, l^2 : ℕ) : Big (3^k)))
    (hp : ∀ i r, i ≠ r → 2*(∑ j, (V i j-V r j)^2) =
      ((∑ l ∈ Finset.range N, l^2 : ℕ) : Big (3^k))) : N-2 ≤ d := by
  let R := Big (3^k)
  have hu2 : IsUnit (2:R) := (ZMod.isUnit_iff_coprime 2 _).mpr
    (((by decide : Nat.Coprime 2 3).pow_right k).mul_right (by decide))
  obtain ⟨a,ha⟩ := hu2
  let S : R := ((∑ l ∈ Finset.range N, l^2 : ℕ) : R)
  let c : R := ((↑a⁻¹:R)^2)*S
  have hc : 4*c=S := by
    dsimp [c]
    have h1 : (2:R)*(↑a⁻¹:R)=1 := by rw [← ha, Units.mul_inv]
    calc
      4 * ((↑a⁻¹:R)^2*S) = ((2:R)*(↑a⁻¹:R))^2*S := by ring
      _ = S := by rw [h1]; ring
  obtain ⟨u,hu⟩ := square_coefficient_unit k t ht N hN c hc
  have hn' : ∀ i, ∑ j, V i j^2 = 2*c := by
    intro i
    apply (Units.mul_right_inj a).mp
    rw [ha, hn i, show (2:R)*(2*c)=4*c by ring, hc]
  have hp' : ∀ i r, i ≠ r → ∑ j, (V i j-V r j)^2 = 2*c := by
    intro i r hir
    apply (Units.mul_right_inj a).mp
    rw [ha, hp i r hir, show (2:R)*(2*c)=4*c by ring, hc]
  have hg := ModularGram.gram_from_distances (N-1) d V c ⟨a,ha⟩ hn' hp'
  rw [hu] at hg
  have hm' : ((N-1+1:ℕ):ZMod 3)=0 := by
    rw [Nat.sub_add_cancel (by omega : 1≤N),hN]
    push_cast
    rw [show (3:ZMod 3)=0 by decide, mul_zero,zero_mul]
  have hm : ((N-1:ℕ):ZMod 3)+1=0 := by simpa only [Nat.cast_add,Nat.cast_one] using hm'
  have h := prime_power_obstruction k (N-1) d hm (by omega) V V.transpose u hg
  omega

end ScaleMod3
#print axioms ScaleMod3.lift_reduce
#print axioms ScaleMod3.injective_lift
#print axioms ScaleMod3.lift_add
#print axioms ScaleMod3.lift_smul
#print axioms ScaleMod3.lift_zero
#print axioms ScaleMod3.injective_liftVec
#print axioms ScaleMod3.redVec_surjective
#print axioms ScaleMod3.liftVec_add
#print axioms ScaleMod3.liftVec_smul
#print axioms ScaleMod3.lifted_mulVec
#print axioms ScaleMod3.scaled_rank_lower
#print axioms ScaleMod3.scaled_unit_rank_lower
#print axioms ScaleMod3.prime_power_obstruction
#print axioms ScaleMod3.six_sum_sq
#print axioms ScaleMod3.square_coefficient_unit
#print axioms ScaleMod3.exact_modular_gram_obstruction
