import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Algebra.CharP.Algebra
import Mathlib.Data.ZMod.Basic
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel
import Mathlib.Data.Finset.Prod

/-! Unit-dilation lemma for direct cyclic factorizations.
Proof of a standard part of Sands' divisor exclusion by reduction modulo
a prime. The two factors need no reflection for this lemma. -/
namespace Layers
open Finset AddMonoidAlgebra
set_option maxHeartbeats 1500000
variable {m ℓ : ℕ} [NeZero m]
def onto (A B : Finset (ZMod m)) (k : ZMod m) : Prop :=
  ∀ z, ∃ x ∈ A, ∃ y ∈ B, x+k*y=z

theorem unique {A B : Finset (ZMod m)} {k : ZMod m}
    (sz : A.card*B.card=m) (h : onto A B k) :
    Set.InjOn (fun r : ZMod m × ZMod m => r.1+k*r.2) (↑(A ×ˢ B)) := by
  have g : (A ×ˢ B).image (fun r => r.1+k*r.2) = univ := by
    apply eq_univ_of_forall
    intro z
    obtain ⟨x,hx,y,hy,e⟩ := h z
    exact mem_image.mpr ⟨(x,y),mem_product.mpr ⟨hx,hy⟩,e⟩
  apply card_image_iff.mp
  rw [g,card_univ,ZMod.card,card_product,sz]

abbrev R (m ℓ : ℕ) := AddMonoidAlgebra (ZMod ℓ) (ZMod m)
noncomputable def e (ℓ : ℕ) (x : ZMod m) : R m ℓ := single x 1
noncomputable def all (m ℓ : ℕ) [NeZero m] := ∑ x : ZMod m, e ℓ x

omit [NeZero m] in
private theorem e_mul (x y : ZMod m) :
    e ℓ x*e ℓ y=e ℓ (x+y) := by rw [e,e,e,single_mul_single,one_mul]

private theorem all_mul (x : ZMod m) : all m ℓ * e ℓ x = all m ℓ := by
  unfold all
  rw [sum_mul]
  exact sum_nbij' (·+x) (·-x) (fun _ _ => mem_univ _) (fun _ _ => mem_univ _)
    (fun _ _ => add_sub_cancel_right _ _) (fun _ _ => sub_add_cancel _ _)
    (fun i _ => e_mul i x)

private theorem full (A B : Finset (ZMod m)) {k : ZMod m} (sz : A.card*B.card=m)
    (h : onto A B k) :
    (∑ i ∈ A,e ℓ i)*(∑ j ∈ B,e ℓ (k*j))=all m ℓ := by
  have r : (A ×ˢ B).image (fun u => u.1+k*u.2)=univ := by
    apply eq_univ_of_forall
    intro z
    obtain ⟨x,hx,y,hy,g⟩ := h z
    exact mem_image.mpr ⟨(x,y),mem_product.mpr ⟨hx,hy⟩,g⟩
  unfold all
  rw [← r,sum_image (unique sz h),sum_product,sum_mul]
  exact sum_congr rfl (fun _ _ => by rw [mul_sum]; exact sum_congr rfl (fun _ _ => e_mul _ _))

private theorem read_back (A B : Finset (ZMod m)) {k : ZMod m} [Fact ℓ.Prime]
    (h : (∑ i ∈ A,e ℓ i)*(∑ j ∈ B,e ℓ (k*j))=all m ℓ) : onto A B k := by
  intro z
  by_contra! ne
  have g := congrArg (fun x : R m ℓ => x.coeff z) h
  have a : (all m ℓ).coeff z=1 := by
    simp [all,e,coeff_sum,Finset.sum_apply',coeff_single,Finsupp.single_apply]
  rw [sum_mul] at g
  simp only [mul_sum,e_mul] at g
  have b : (∑ i ∈ A,∑ j ∈ B,e ℓ (i+k*j)).coeff z=0 := by
    rw [coeff_sum,Finset.sum_apply']
    refine sum_eq_zero fun i hi => ?_
    rw [coeff_sum,Finset.sum_apply']
    refine sum_eq_zero fun j hj => ?_
    simp [e,coeff_single,ne i hi j hj]
  exact zero_ne_one (b.symm.trans (g.trans a))

private theorem prime_dilate {A B : Finset (ZMod m)} (sz : A.card*B.card=m)
    {k : ZMod m} (h : onto A B k) (pr : ℓ.Prime) (u : ℓ.Coprime m) :
    onto A B (ℓ*k) := by
  have : Fact ℓ.Prime := ⟨pr⟩
  have : CharP (R m ℓ) ℓ := charP_of_injective_ringHom
    (singleZeroRingHom (R:=ZMod ℓ) (M:=ZMod m)).injective ℓ
  let Y := ∑ j ∈ B, e ℓ (k*j)
  have g : all m ℓ * Y=B.card • all m ℓ := by
    unfold Y
    rw [mul_sum]
    simp only [all_mul,sum_const]
  have p (r : ℕ) : all m ℓ * Y^r=B.card^r • all m ℓ := by
    induction r with
    | zero => simp
    | succ r ih => rw [pow_succ,← mul_assoc,ih,smul_mul_assoc,g,smul_smul,pow_succ]
  have inv : (B.card:ZMod ℓ)≠0 := by
    rw [Ne,ZMod.natCast_eq_zero_iff]
    exact fun e => (pr.coprime_iff_not_dvd.mp u) (sz ▸ dvd_mul_of_dvd_right e A.card)
  have ver : all m ℓ * Y^(ℓ-1)=all m ℓ := by
    rw [p]
    apply AddMonoidAlgebra.ext
    ext x
    rw [coeff_smul,Finsupp.smul_apply,nsmul_eq_mul,Nat.cast_pow,
      ZMod.pow_card_sub_one_eq_one inv,one_mul]
  have top : Y^ℓ=∑ j ∈ B,e ℓ ((ℓ:ZMod m)*k*j) := by
    unfold Y
    rw [sum_pow_char ℓ]
    apply sum_congr rfl
    intro i _
    rw [e,e,single_pow,nsmul_eq_mul,one_pow,mul_assoc]
  apply read_back (ℓ:=ℓ)
  rw [← top,show Y^ℓ=Y*Y^(ℓ-1) by rw [← pow_succ',Nat.sub_add_cancel pr.pos],
    ← mul_assoc,full A B sz h,ver]


theorem dilate {A B : Finset (ZMod m)} (hm : 2 ≤ m)
    (sz : A.card*B.card=m) (h : onto A B 1)
    (k : ZMod m) (u : IsUnit k) : onto A B k := by
  have aux (r : ℕ) : r.Coprime m → ∀ x, onto A B x → onto A B (r*x) := by
    induction r using Nat.recOnMul with
    | zero => intro g;simp at g;omega
    | one => intro _ x j;simpa
    | prime p hp => exact fun a _ b => prime_dilate sz b hp a
    | mul a b ha hb =>
      intro g x i
      obtain ⟨r,s⟩ := Nat.coprime_mul_iff_left.mp g
      rw [Nat.cast_mul,mul_assoc];exact ha r _ (hb s _ i)
  have g : k.val.Coprime m := (ZMod.isUnit_iff_coprime _ _).mp (by rwa [ZMod.natCast_zmod_val])
  simpa using aux _ g 1 h

def Sparse (A : Finset (ZMod m)) : Prop := ∀ i ∈ A, ∀ j ∈ A, ¬ IsUnit (i-j)

theorem sands {A B : Finset (ZMod m)} (hm : 2 ≤ m)
    (sz : A.card*B.card=m) (h : onto A B 1) : Sparse A ∨ Sparse B := by
  by_contra! g
  unfold Sparse at g
  push Not at g
  obtain ⟨⟨x,hx,z,hz,u⟩,y,hy,t,ht,v⟩ := g
  obtain ⟨a,e⟩ := u
  obtain ⟨b,l⟩ := v
  let k : ZMod m := ↑(a*b⁻¹)
  have val : k*(y-t)=x-z := by
    unfold k;rw [← e,← l,← Units.val_mul];simp
  have j := unique sz (dilate hm sz h k (a*b⁻¹).isUnit)
  have p : (x,t)=(z,y) := by
    apply j (mem_product.mpr ⟨hx,ht⟩) (mem_product.mpr ⟨hz,hy⟩)
    change x+k*t=z+k*y
    rw [mul_sub] at val
    have r := congrArg (fun i => z+i+k*t) val
    rw [show z+(k*y-k*t)+k*t=z+k*y by abel,show z+(x-z)+k*t=x+k*t by abel] at r
    exact r.symm
  have mm : 1<m := hm
  have : Fact (1<m) := ⟨mm⟩
  have unit : IsUnit (x-z) := e ▸ a.isUnit
  rw [(Prod.mk.inj p).1,sub_self] at unit
  exact not_isUnit_zero unit

#print axioms sands
end Layers
