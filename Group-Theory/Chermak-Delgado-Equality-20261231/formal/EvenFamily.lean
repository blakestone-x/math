import Twisted
import Vector4
import Vector9
import Vector27
open CD Subgroup
namespace Spectrum
noncomputable section

variable {p n : ℕ} {B : Type} [CommGroup B] [Finite B]

theorem cyctors (p : ℕ) (x : Cyc p) : x^p = 1 := by
  apply Multiplicative.toAdd.injective
  rw [cyc_power,ZMod.natCast_self,zero_mul]; rfl

theorem twData [NeZero p] (hp : p.Prime) (n : ℕ) [Fact (p ∣ p^n)]
    (cas : p = 3 ∨ p = 2 ∧ 4 ∣ p^n)
    (b : B →* Cyc p) (hb : Function.Surjective b) (tors : ∀ z : B, z^p = 1) :
    ¬ IsMulCommutative (Tw (p^n) b) ∧
    good (Tw (p^n) b) = total (Cyc p × Cyc p) ∧
    total (Tw (p^n) b) + n * total B = (n+1) * total (Cyc p × B) := by
  refine ⟨twNoncomm b hp hb, central_good hp (plane b) (plane_onto b hb) (plane_ker b hb)
    (by rw [Nat.card_prod,cardC,sq]),?_⟩
  rw [twTotal b hp rfl cas tors,← pow_succ']
  have t := flat hp tors (n+1)
  rw [Nat.succ_mul (n) (total B)] at t
  omega

def NilValue (k : ℕ) : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : Finite G), Group.IsNilpotent G ∧
    ¬IsMulCommutative G ∧ delta G = k ∧ ∀ q : ℕ, q.Prime → q ∣ Nat.card G → small q

theorem NilValue.occurs {k : ℕ} (h : NilValue k) : Occurs k small := by
  obtain ⟨G,g,f,_,n,d,r⟩ := h
  exact ⟨G,g,f,n,d,r⟩

theorem nil_power {G : Type} [Group G] [Finite G] {k p a : ℕ}
    (hp : p.Prime) (hs : small p) (sz : Nat.card G = p^a) (nc : ¬IsMulCommutative G)
    (hd : delta G = k) : NilValue k := by
  haveI := Fact.mk hp
  refine ⟨G,inferInstance,inferInstance,(IsPGroup.of_card sz).isNilpotent,nc,hd,?_⟩
  intro q hq dv
  rw [sz] at dv
  exact ((Nat.prime_dvd_prime_iff_eq hq hp).mp (hq.dvd_of_dvd_pow dv)).symm ▸ hs

theorem times_three (n : ℕ) (lo : 2 ≤ n) : NilValue (3*n) := by
  let b := MonoidHom.id (Cyc 2)
  haveI : Fact (2 ∣ 2^n) := ⟨dvd_pow_self _ (by omega)⟩
  have d : 4 ∣ 2^n := Nat.pow_dvd_pow 2 lo
  obtain ⟨nc,g,l⟩ := twData Nat.prime_two n (.inr ⟨rfl,d⟩) b (fun x => ⟨x,rfl⟩) (cyctors 2)
  have c : total (Cyc 2) = 2 := total_cyc (a := 1) Nat.prime_two (cardC _)
  have e : total (Cyc 2 × Cyc 2) = 5 := Census.Vector4.counted
  rw [e] at g
  rw [c,e] at l
  apply nil_power Nat.prime_two (.inl rfl) (a := n+2) _ nc
  · have := partition (Tw (2^n) b)
    omega
  rw [twSize,cardC,← pow_succ',← pow_succ]

theorem attach {G : Type} [Group G] [Finite G] (a : ℕ)
    (size : Nat.card G = 3^a) (nc : ¬IsMulCommutative G) (g : good G = 6)
    {k d : ℕ} (hd : 0 < d) (hk : k+6 = total G * d) : NilValue k := by
  let B := Cyc (2^(d-1))
  haveI : IsMulCommutative B := ⟨IsCyclic.commutative⟩
  have sz : Nat.card B = 2^(d-1) := cardC _
  have cp : (Nat.card G).Coprime (Nat.card B) := by
    rw [size,sz]; exact Nat.coprime_pow_primes _ _ (by decide) Nat.prime_two (by decide)
  haveI := (IsPGroup.of_card size).isNilpotent
  haveI := (IsPGroup.of_card sz).isNilpotent
  refine ⟨G × B,inferInstance,inferInstance,inferInstance,?_,?_,?_⟩
  · intro _
    exact nc ⟨⟨fun x y => congrArg Prod.fst (mul_comm (x,(1 : B)) (y,1))⟩⟩
  · have t := partition (G × B)
    have eq : total (G × B) = total G * total B :=
      (Nat.card_congr (prodEquiv cp).symm).trans (Nat.card_prod _ _)
    rw [good_prod cp,g,abelian_good,eq,total_cyc Nat.prime_two sz,
      Nat.sub_add_cancel hd] at t
    omega
  intro q hq dv
  rw [Nat.card_prod,size,sz] at dv
  rcases hq.dvd_mul.mp dv with w|w
  · exact Or.inr ((Nat.prime_dvd_prime_iff_eq hq (by decide : Nat.Prime 3)).mp
      (hq.dvd_of_dvd_pow w))
  exact Or.inl ((Nat.prime_dvd_prime_iff_eq hq Nat.prime_two).mp (hq.dvd_of_dvd_pow w))

theorem from_three {k d n : ℕ} (hd : 0 < d) (hn : 0 < n)
    (eq : k+6 = (4*n+6)*d) : NilValue k := by
  let b := MonoidHom.id (Cyc 3)
  haveI : Fact (3 ∣ 3^n) := ⟨dvd_pow_self _ hn.ne'⟩
  have pr : Nat.Prime 3 := by decide
  obtain ⟨nc,g,l⟩ := twData pr n (Or.inl rfl) b (fun x => ⟨x,rfl⟩) (cyctors 3)
  have c : total (Cyc 3) = 2 := total_cyc (a := 1) pr (cardC _)
  have e : total (Cyc 3 × Cyc 3) = 6 := Census.Vector9.counted
  rw [e] at g
  rw [c,e] at l
  refine attach (n+2) ?_ nc g hd ?_
  · rw [twSize,cardC,← pow_succ',← pow_succ]
  rw [show total (Tw (3^n) b) = 4*n+6 by omega,eq]

theorem block {k d : ℕ} (hd : 0 < d) (eq : k+6 = 512*d) : NilValue k := by
  let b := MonoidHom.fst (Cyc 3) (Cyc 3)
  haveI : Fact (3 ∣ 3^22) := ⟨dvd_pow_self _ (by decide)⟩
  have pr : Nat.Prime 3 := by decide
  obtain ⟨nc,g,l⟩ := twData pr 22 (Or.inl rfl) b (fun x => ⟨(x,1),rfl⟩)
    (fun u => Prod.ext (cyctors _ u.1) (cyctors _ u.2))
  have e : total (Cyc 3 × Cyc 3) = 6 := Census.Vector9.counted
  have j : total (Cyc 3 × Cyc 3 × Cyc 3) = 28 := Census.Vector27.counted
  rw [e] at g
  rw [e,j] at l
  refine attach 25 ?_ nc g hd ?_
  · rw [twSize,Nat.card_prod,cardC]; rfl
  rw [show total (Tw (3^22) b) = 512 by omega,eq]
end
end Spectrum
