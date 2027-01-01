import Fibres

open Subgroup CD
namespace Spectrum
noncomputable section
variable {p m n : ℕ}

def drop (p m : ℕ) : ZMod (p*m) →+* ZMod m :=
  ZMod.castHom (dvd_mul_left _ _) _

def res (p m : ℕ) : ZMod (p*m) →+* ZMod p :=
  ZMod.castHom (dvd_mul_right _ _) _

def up (p m : ℕ) : ZMod p →+ ZMod (p*m) :=
  ZMod.lift p ⟨{ toFun := fun z => (z : ZMod (p*m)) * m
                 map_zero' := by simp
                 map_add' := by intros; simp [add_mul] },by
    change ((p : ℤ) : ZMod (p*m)) * m = 0
    rw [Int.cast_natCast,← Nat.cast_mul,ZMod.natCast_self]⟩

theorem up_nat (n : ℕ) : up p m n = (n : ZMod (p*m))*m := by
  rw [← Int.cast_natCast,up,ZMod.lift_coe]
  change ((n : ℤ) : ZMod (p*m)) * m = _
  rw [Int.cast_natCast]

theorem down_up [NeZero p] (z : ZMod p) : drop p m (up p m z) = 0 := by
  rw [← ZMod.natCast_zmod_val z,up_nat,map_mul,map_natCast,map_natCast,ZMod.natCast_self,mul_zero]

theorem res_up [NeZero p] (hm : p ∣ m) (z : ZMod p) : res p m (up p m z) = 0 := by
  rw [← ZMod.natCast_zmod_val z,up_nat,map_mul,map_natCast,map_natCast,
      (ZMod.natCast_zmod_eq_zero_iff_dvd _ _).mpr hm,mul_zero]

theorem up_inj [NeZero p] [NeZero m] : Function.Injective (up p m) := by
  have z (x : ZMod p) (hx : up p m x = 0) : x = 0 := by
    rw [← ZMod.natCast_zmod_val x,up_nat,← Nat.cast_mul,ZMod.natCast_zmod_eq_zero_iff_dvd] at hx
    rw [← ZMod.natCast_zmod_val x,ZMod.natCast_zmod_eq_zero_iff_dvd]
    exact Nat.dvd_of_mul_dvd_mul_right (NeZero.pos m) hx
  exact fun x y h => sub_eq_zero.mp (z _ (by rw [map_sub,h,sub_self]))

theorem down_zero [NeZero p] [NeZero m] {z : ZMod (p*m)} :
    drop p m z = 0 ↔ ∃ a, up p m a = z := by
  constructor
  · intro h
    rw [← ZMod.natCast_zmod_val z,map_natCast,ZMod.natCast_zmod_eq_zero_iff_dvd] at h
    obtain ⟨a,ha⟩ := h
    exact ⟨a,by rw [up_nat,mul_comm (a : ZMod (p*m)),← Nat.cast_mul,← ha,ZMod.natCast_zmod_val]⟩
  · rintro ⟨a,rfl⟩
    exact down_up _

theorem kill_drop [NeZero p] [NeZero m] {z : ZMod (p*m)} (h : (p : ZMod (p*m))*z = 0) :
    drop p m z = 0 := by
  rw [← ZMod.natCast_zmod_val z,← Nat.cast_mul,ZMod.natCast_zmod_eq_zero_iff_dvd] at h
  rw [← ZMod.natCast_zmod_val z,map_natCast,ZMod.natCast_zmod_eq_zero_iff_dvd]
  exact Nat.dvd_of_mul_dvd_mul_left (NeZero.pos p) h

theorem cardKer {G D : Type} [Group G] [Group D] [Finite G] [Finite D]
    (f : G →* D) (hf : Function.Surjective f) (sz : Nat.card G = n * Nat.card D) :
    Nat.card f.ker = n := by
  apply Nat.eq_of_mul_eq_mul_right (Nat.card_pos (α := D))
  rw [← sz,← card_top (G := D),← MonoidHom.range_eq_top.mpr hf,← index_ker,card_mul_index]

variable {B : Type} [Group B] [Finite B] {G : Type} [Group G] [Finite G]

theorem tower [NeZero p] [NeZero m] (hp : p.Prime) (hm : m = p^n)
    (tors : ∀ b : B, b^p = 1)
    (f : G →* Cyc m × B) (j : Cyc p × B →* G)
    (hf : Function.Surjective f) (hj : Function.Injective j)
    (sz : Nat.card G = p*m*Nat.card B)
    (cyc : IsCyclic ((MonoidHom.snd (Cyc m) B).comp f).ker)
    (fj : ∀ x, f (j x) = (1,x.2))
    (kill : ∀ x : G, x^p = 1 → x ∈ j.range) :
    total G + total B = total (Cyc m × B) + total (Cyc p × B) := by
  let g := MonoidHom.snd (Cyc p) B
  let q := (MonoidHom.snd (Cyc m) B).comp f
  have gs : Function.Surjective g := fun b => ⟨(1,b),rfl⟩
  have qs : Function.Surjective q := fun b => by
    obtain ⟨x,hx⟩ := hf (1,b)
    exact ⟨x,by rw [show q x = (f x).2 from rfl,hx]⟩
  have cf : Nat.card f.ker = p := cardKer f hf (by rw [sz,Nat.card_prod,cardC,mul_assoc])
  have cg : Nat.card g.ker = p := cardKer g gs (by rw [Nat.card_prod,cardC])
  have cq : Nat.card q.ker = p^(n+1) := cardKer q qs (by rw [sz,hm,pow_succ',mul_assoc])
  refine fibres f j g hf hj gs ?_ ?_
  · apply eq_of_le_of_card_ge _ (by rw [card_map_of_injective hj,cf,cg])
    rintro x ⟨w,hw,rfl⟩
    rw [MonoidHom.mem_ker,fj]
    exact Prod.ext rfl hw
  intro H no x hx
  have kl : f.ker ≤ q.ker := by
    intro z hz
    rw [MonoidHom.mem_ker] at hz
    change (f z).2 = 1
    rw [hz]; rfl
  have dis := avoids hp q.ker f.ker cq cf kl H no
  apply kill
  exact disjoint_def.mp dis (show x^p ∈ q.ker by
    rw [MonoidHom.mem_ker,map_pow,tors]) (H.pow_mem hx p)

variable [NeZero p] [NeZero m]

def shrink (p m : ℕ) (B : Type) [Group B] : Cyc (p*m) × B →* Cyc m × B where
  toFun x := (Multiplicative.ofAdd (drop p m x.1.toAdd),x.2)
  map_one' := Prod.ext (congrArg Multiplicative.ofAdd (map_zero _)) rfl
  map_mul' x y := Prod.ext (congrArg Multiplicative.ofAdd (map_add _ x.1.toAdd y.1.toAdd)) rfl

def expand (p m : ℕ) (B : Type) [Group B] : Cyc p × B →* Cyc (p*m) × B where
  toFun x := (Multiplicative.ofAdd (up p m x.1.toAdd),x.2)
  map_one' := Prod.ext (congrArg Multiplicative.ofAdd (map_zero _)) rfl
  map_mul' x y := Prod.ext (congrArg Multiplicative.ofAdd (map_add _ x.1.toAdd y.1.toAdd)) rfl

theorem cyc_power (x : Cyc n) (a : ℕ) : (x^a).toAdd = (a:ZMod n) * x.toAdd := by
  induction a with
  | zero => rw [pow_zero,Nat.cast_zero,zero_mul]; rfl
  | succ a ih =>
    rw [pow_succ, Nat.cast_succ,add_mul,one_mul,← ih]
    rfl

theorem flat_step (hp : p.Prime) (hm : m = p^n)
    (tors : ∀ b : B, b^p = 1) :
    total (Cyc (p*m) × B) + total B = total (Cyc m × B) + total (Cyc p × B) := by
  refine tower hp hm tors (shrink p m B) (expand p m B) ?_ ?_ ?_ ?_ ?_ ?_
  · rintro ⟨x,b⟩
    refine ⟨(Multiplicative.ofAdd x.toAdd.val,b),Prod.ext ?_ rfl⟩
    exact congrArg Multiplicative.ofAdd ((map_natCast (drop p m) x.toAdd.val).trans
      (ZMod.natCast_zmod_val x.toAdd))
  · intro x y h
    exact Prod.ext (Multiplicative.toAdd.injective (up_inj (congrArg
      (fun z : Cyc (p*m) × B => z.1.toAdd) h))) (congrArg (fun z : Cyc (p*m) × B => z.2) h)
  · rw [Nat.card_prod,cardC]
  · apply isCyclic_of_injective ((MonoidHom.fst (Cyc (p*m)) B).comp (MonoidHom.ker _).subtype)
    exact fun x y h => Subtype.ext (Prod.ext h
      ((show x.val.2 = 1 from x.property).trans (show y.val.2 = 1 from y.property).symm))
  · exact fun x => Prod.ext (congrArg Multiplicative.ofAdd (down_up x.1.toAdd)) rfl
  intro x h
  have e : (p : ZMod (p*m))*x.1.toAdd = 0 := by
    rw [← cyc_power]; exact congrArg Multiplicative.toAdd (show x.1^p = 1 by simpa only [map_pow,map_one] using congrArg (MonoidHom.fst (Cyc (p*m)) B) h)
  obtain ⟨a,ha⟩ := down_zero.mp (kill_drop e)
  exact ⟨(Multiplicative.ofAdd a,x.2),Prod.ext (congrArg Multiplicative.ofAdd ha) rfl⟩

theorem flat (hp : p.Prime) (tors : ∀ b : B, b^p = 1) (n : ℕ) :
    total (Cyc (p^n) × B) + n * total B = total B + n * total (Cyc p × B) := by
  induction n with
  | zero =>
    haveI : Subsingleton (Cyc (p^0)) :=
      (Nat.card_eq_one_iff_unique.mp ((cardC _).trans (pow_zero _))).1
    simp only [Nat.zero_mul,add_zero]
    letI := uniqueOfSubsingleton (1 : Cyc (p^0))
    exact total_iso MulEquiv.uniqueProd
  | succ n ih =>
    have t := flat_step (m := p^n) hp rfl tors
    rw [pow_succ',Nat.succ_mul,Nat.succ_mul]
    omega
end
end Spectrum
