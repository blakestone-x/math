import Mathlib.Data.Fintype.Fin
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Complex.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
open scoped BigOperators
namespace ShahFrobenius
noncomputable section
set_option maxHeartbeats 5000000
set_option maxRecDepth 100000
set_option linter.unusedSimpArgs false
abbrev M := Fin 19
abbrev B := Fin 18

def oneM : M := 0
def zeroM : M := 18

def uMul (a b : ℕ) : ℕ :=
  if a=3 ∨ b=3 then 3 else if a=2 ∧ b=2 then 3 else if a=2 ∨ b=2 then 2 else (a+b)%2

def mul (a b : M) : M :=
  if a=zeroM ∨ b=zeroM then zeroM else
    let i := a.val/9
    let j := b.val/9
    let x := a.val%9
    let y := b.val%9
    let y1 := if i=1 then y%3 else y/3
    let y2 := if i=1 then y/3 else y%3
    let p := uMul (x/3) y1
    let q := uMul (x%3) y2
    if i+j≥2 ∨ p=3 ∨ q=3 then zeroM else
      ⟨(9*(i+j)+3*p+q)%19,Nat.mod_lt _ (by decide)⟩

theorem assoc : ∀ a b c : M,mul (mul a b) c=mul a (mul b c) := by decide
theorem M_one_mul : ∀ a : M,mul oneM a=a := by decide
theorem M_mul_one : ∀ a : M,mul a oneM=a := by decide
theorem M_zero_mul : ∀ a : M,mul zeroM a=zeroM := by decide
theorem M_mul_zero : ∀ a : M,mul a zeroM=zeroM := by decide

def Unit (a : M) : Prop := ∃ b : M,mul a b=oneM ∧ mul b a=oneM
instance (a : M) : Decidable (Unit a) := inferInstanceAs (Decidable (∃ b : M,mul a b=oneM ∧ mul b a=oneM))

theorem units_exact : ∀ a : M,Unit a ↔ a=0 ∨ a=1 ∨ a=3 ∨ a=4 := by decide
theorem units_commute : ∀ a b : M,Unit a→Unit b→mul a b=mul b a := by decide
theorem unit_closed : ∀ a b : M,Unit a→Unit b→Unit (mul a b) := by decide

def Nonunit (a : M) : Prop := ¬Unit a
instance (a : M) : Decidable (Nonunit a) := inferInstanceAs (Decidable (¬Unit a))

theorem nonunits_ideal : ∀ a b : M,Nonunit a→Nonunit (mul a b) ∧ Nonunit (mul b a) := by decide


def degree (a : M) : ℕ := a.val/9 + (if a.val%9/3=2 then 1 else 0) + (if a.val%3=2 then 1 else 0)
theorem degree_cap : ∀ a : M,a≠zeroM→degree a≤3 := by decide
theorem degree_nonunit : ∀ a : M,Nonunit a→a≠zeroM→0<degree a := by decide
theorem degree_add : ∀ a b : M,mul a b≠zeroM→degree (mul a b)=degree a+degree b := by decide
theorem nilpotent_four : ∀ a b c d : M,Nonunit a→Nonunit b→Nonunit c→Nonunit d→
    mul (mul (mul a b) c) d=zeroM := by
  intro a b c d ha hb hc hd
  by_contra h
  have habc : mul (mul a b) c≠zeroM := fun h' => h (by rw [h',M_zero_mul])
  have hab : mul a b≠zeroM := fun h' => habc (by rw [h',M_zero_mul])
  have ha' : a≠zeroM := fun hh => hab (by rw [hh,M_zero_mul])
  have hb' : b≠zeroM := fun hh => hab (by rw [hh,M_mul_zero])
  have hc' : c≠zeroM := fun hh => habc (by rw [hh,M_mul_zero])
  have hd' : d≠zeroM := fun hh => h (by rw [hh,M_mul_zero])
  have h1 := degree_add a b hab
  have h2 := degree_add (mul a b) c habc
  have h3 := degree_add (mul (mul a b) c) d h
  have hf := degree_cap (mul (mul (mul a b) c) d) h
  have hpa := degree_nonunit a ha ha'
  have hpb := degree_nonunit b hb hb'
  have hpc := degree_nonunit c hc hc'
  have hpd := degree_nonunit d hd hd'
  omega

theorem nilpotent_not_three : ∃ a b c : M,Nonunit a ∧ Nonunit b ∧ Nonunit c ∧
    mul (mul a b) c≠zeroM := by decide

theorem idempotents_exact : ∀ a : M,mul a a=a ↔ a=oneM ∨ a=zeroM := by decide

theorem central_idempotents : ∀ a b : M,mul a a=a→mul a b=mul b a := by decide

theorem quotient_orbits : ∀ a g : M,Unit g→∃ h : M,Unit h ∧ mul a g=mul h a := by decide

def χ (g : M) : ℤ := if g.val/3%3=1 then -1 else 1

theorem char_one : χ oneM=1 := by decide
theorem char_nonzero : ∀ g : M,χ g≠0 := by decide
theorem char_mul : ∀ g h : M,Unit g→Unit h→χ (mul g h)=χ g*χ h := by decide

theorem char_nontrivial : ∃ g : M,Unit g ∧ χ g≠1 := by decide

def Ichi (a : M) : Prop := ∃ g : M,Unit g ∧ mul g a=a ∧ χ g≠1
instance (a : M) : Decidable (Ichi a) := inferInstanceAs (Decidable (∃ g : M,Unit g ∧ mul g a=a ∧ χ g≠1))

theorem ideal_failure : ∃ a b : M,Ichi b ∧ ¬Ichi (mul a b) := by decide

theorem explicit_stabilizers : (∀ g : M,Unit g→(mul g 6=6 ↔ g=0 ∨ g=3)) ∧
    mul 9 6=11 ∧ (∀ g : M,Unit g→(mul g 11=11 ↔ g=0 ∨ g=1)) := by decide

def embed (i : B) : M := ⟨i.val,by omega⟩
def lU (a : ℕ) : ℤ := if a=1 then 0 else 1
def functionalCoeff (a : M) : ℤ :=
  if 9≤a.val ∧ a.val<18 then lU (a.val%9/3)*lU (a.val%3) else 0

def D (i j : B) : ℤ := functionalCoeff (mul (embed i) (embed j))

def inv2 (i j : ℕ) : ℤ :=
  if (i=2 ∧ j=2) ∨ (i≠j ∧ i<2 ∧ j<2) then -1 else 1

def Inv4 (i j : B) : ℤ :=
  if i.val/9=j.val/9 then 0 else
    let x1 := i.val%9/3
    let x2 := i.val%3
    let y1 := j.val%9/3
    let y2 := j.val%3
    if i.val/9=0 then inv2 x2 y1*inv2 x1 y2 else inv2 x1 y1*inv2 x2 y2

theorem inverse_right : ∀ i j : B,(∑ k : B,D i k*Inv4 k j)=if i=j then 4 else 0 := by decide
theorem inverse_left : ∀ i j : B,(∑ k : B,Inv4 i k*D k j)=if i=j then 4 else 0 := by decide

abbrev Vector := B→ℂ

def contractMul (a b : Vector) : Vector :=
    fun k => ∑ i : B,∑ j : B,if mul (embed i) (embed j)=embed k then a i*b j else 0

def functional (a : Vector) : ℂ := ∑ i : B,a i*(functionalCoeff (embed i):ℂ)
def form (a b : Vector) : ℂ := ∑ i : B,∑ j : B,a i*(D i j:ℂ)*b j

theorem coeff_expansion : ∀ i j : B,
    (∑ k : B,if mul (embed i) (embed j)=embed k then functionalCoeff (embed k) else 0)=D i j := by decide

theorem product_form (a b : Vector) : functional (contractMul a b)=form a b := by
  unfold functional contractMul form
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  have he : (∑ k : B,if mul (embed i) (embed j)=embed k then (functionalCoeff (embed k):ℂ) else 0)
      =(D i j:ℂ) := by exact_mod_cast coeff_expansion i j
  rw [← he]
  rw [Finset.mul_sum,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro k _
  split <;> ring

theorem right_test (a : Vector) (j : B) :
    form a (fun k => Inv4 k j)=4*a j := by
  change (∑ i : B,∑ k : B,a i*(D i k:ℂ)*(Inv4 k j:ℂ))=4*a j
  simp_rw [mul_assoc,← Finset.mul_sum]
  have hi : ∀ i : B,(∑ k : B,(D i k:ℂ)*(Inv4 k j:ℂ))=if i=j then 4 else 0 := by
    intro i
    exact_mod_cast inverse_right i j
  simp_rw [hi,mul_ite,mul_zero]
  simp
  ring

theorem left_test (b : Vector) (i : B) :
    form (fun k => Inv4 i k) b=4*b i := by
  change (∑ k : B,∑ j : B,(Inv4 i k:ℂ)*(D k j:ℂ)*b j)=4*b i
  rw [Finset.sum_comm]
  simp_rw [← Finset.sum_mul]
  have hi : ∀ j : B,(∑ k : B,(Inv4 i k:ℂ)*(D k j:ℂ))=if i=j then 4 else 0 := by
    intro j
    exact_mod_cast inverse_left i j
  simp_rw [hi,ite_mul,zero_mul]
  simp

theorem left_nondegenerate (a : Vector) (ha : ∀ b,form a b=0) : a=0 := by
  funext j
  have hh := ha (fun k => Inv4 k j)
  rw [right_test] at hh
  exact (mul_eq_zero.mp hh).resolve_left (by norm_num)

theorem right_nondegenerate (b : Vector) (hb : ∀ a,form a b=0) : b=0 := by
  funext i
  have hh := hb (fun k => Inv4 i k)
  rw [left_test] at hh
  exact (mul_eq_zero.mp hh).resolve_left (by norm_num)

theorem frobenius_functional :
    (∀ a : Vector,(∀ b, functional (contractMul a b)=0)→a=0) ∧
    ∀ b : Vector,(∀ a,functional (contractMul a b)=0)→b=0 := by
  constructor
  · intro a ha
    exact left_nondegenerate a (fun b => (product_form a b).symm.trans (ha b))
  · intro b hb
    exact right_nondegenerate b (fun a => (product_form a b).symm.trans (hb a))

theorem embed_inj : Function.Injective embed := fun _ _ h => Fin.ext (congrArg (fun z : M => z.val) h)

theorem embed_ne_zero (i : B) : embed i≠zeroM := by
  intro h
  have hh := congrArg Fin.val h
  change i.val=18 at hh
  omega

def C (i j k : B) : ℂ := if mul (embed i) (embed j)=embed k then 1 else 0

theorem contractMul_eq (a b : Vector) (k : B) :
    contractMul a b k=∑ i : B,∑ j : B,C i j k*a i*b j := by
  unfold contractMul
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  unfold C
  split <;> simp

theorem sum_select (m : M) (f : M→ℂ) (hf : f zeroM=0) :
    (∑ k : B,if m=embed k then f (embed k) else 0)=f m := by
  by_cases hm : m=zeroM
  · subst m
    simp [embed_ne_zero,Ne.symm,hf]
  · have hv : m.val<18 := by
      by_contra! h
      have he : m.val=18 := by omega
      exact hm (Fin.ext he)
    let j : B := ⟨m.val,hv⟩
    have hj : embed j=m := Fin.ext rfl
    rw [Finset.sum_eq_single j]
    · simp [hj]
    · intro k hk hne
      have hh : m≠embed k := fun he => hne (embed_inj (he.symm.trans hj.symm))
      simp [hh]
    · simp

theorem C_assoc (i j l k : B) :
    (∑ r : B,C i j r*C r l k) = ∑ r : B,C j l r*C i r k := by
  have hleft : (∑ r : B,C i j r*C r l k) =
      if mul (mul (embed i) (embed j)) (embed l)=embed k then 1 else 0 := by
    let f : M→ℂ := fun m => if mul m (embed l)=embed k then 1 else 0
    have hf : f zeroM=0 := by simp [f,M_zero_mul,embed_ne_zero,Ne.symm]
    change _ = f (mul (embed i) (embed j))
    rw [← sum_select (mul (embed i) (embed j)) f hf]
    apply Finset.sum_congr rfl
    intro r _
    unfold C f
    split <;> simp
  have hright : (∑ r : B,C j l r*C i r k) =
      if mul (embed i) (mul (embed j) (embed l))=embed k then 1 else 0 := by
    let f : M→ℂ := fun m => if mul (embed i) m=embed k then 1 else 0
    have hf : f zeroM=0 := by simp [f,M_mul_zero,embed_ne_zero,Ne.symm]
    change _ = f (mul (embed j) (embed l))
    rw [← sum_select (mul (embed j) (embed l)) f hf]
    apply Finset.sum_congr rfl
    intro r _
    unfold C f
    split <;> simp
  rw [hleft,hright,assoc]

theorem sum_swap_inner {f : B→B→B→ℂ} :
    (∑ a : B,∑ b : B,∑ c : B,f a b c)=∑ a : B,∑ c : B,∑ b : B,f a b c := by
  apply Finset.sum_congr rfl
  intro a _
  rw [Finset.sum_comm]

theorem contractMul_assoc (a b c : Vector) :
    contractMul (contractMul a b) c=contractMul a (contractMul b c) := by
  funext k
  rw [contractMul_eq,contractMul_eq]
  simp_rw [contractMul_eq,Finset.mul_sum,Finset.sum_mul]
  have hl : (∑ r : B,∑ l : B,∑ i : B,∑ j : B,C r l k*(C i j r*a i*b j)*c l) =
      ∑ i : B,∑ j : B,∑ l : B,∑ r : B,C r l k*(C i j r*a i*b j)*c l := by
    rw [Finset.sum_comm]
    have he : ∀ l : B,(∑ r : B,∑ i : B,∑ j : B,C r l k*(C i j r*a i*b j)*c l) =
        ∑ i : B,∑ j : B,∑ r : B,C r l k*(C i j r*a i*b j)*c l := by
      intro l
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro i _
      rw [Finset.sum_comm]
    simp_rw [he]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.sum_comm]
  rw [hl]
  have hr : (∑ i : B,∑ r : B,∑ j : B,∑ l : B,C i r k*a i*(C j l r*b j*c l)) =
      ∑ i : B,∑ j : B,∑ l : B,∑ r : B,C i r k*a i*(C j l r*b j*c l) := by
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    rw [Finset.sum_comm]
  rw [hr]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro l _
  have he1 : (∑ r : B,C r l k*(C i j r*a i*b j)*c l) =
      (a i*b j*c l)*∑ r : B,C i j r*C r l k := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro r _
    ring
  have he2 : (∑ r : B,C i r k*a i*(C j l r*b j*c l)) =
      (a i*b j*c l)*∑ r : B,C j l r*C i r k := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro r _
    ring
  rw [he1,he2,C_assoc]

theorem form_associative (a b c : Vector) :
    form (contractMul a b) c=form a (contractMul b c) := by
  rw [← product_form,← product_form,contractMul_assoc]


def contractOne : Vector := fun i => if i=0 then 1 else 0

theorem contractOne_mul (b : Vector) : contractMul contractOne b=b := by
  funext k
  rw [contractMul_eq]
  have h : ∀ j : B,C 0 j k=(if j=k then 1 else 0) := by
    intro j
    unfold C
    change (if mul oneM (embed j)=embed k then 1 else 0)=_
    rw [M_one_mul]
    by_cases he : j=k
    · simp [he]
    · have hh : embed j≠embed k := fun h => he (embed_inj h)
      simp [he,hh]
  simp_rw [contractOne,mul_ite,mul_one,mul_zero,ite_mul,zero_mul]
  rw [show (∑ i : B,∑ j : B,if i=0 then C i j k*b j else 0) =
      ∑ j : B,∑ i : B,if i=0 then C i j k*b j else 0 by rw [Finset.sum_comm]]
  simp [h,ite_mul]

theorem contractMul_one (a : Vector) : contractMul a contractOne=a := by
  funext k
  rw [contractMul_eq]
  have h : ∀ i : B,C i 0 k=(if i=k then 1 else 0) := by
    intro i
    unfold C
    change (if mul (embed i) oneM=embed k then 1 else 0)=_
    rw [M_mul_one]
    by_cases he : i=k
    · simp [he]
    · have hh : embed i≠embed k := fun h => he (embed_inj h)
      simp [he,hh]
  simp_rw [contractOne,mul_ite,mul_one,mul_zero]
  simp [h,ite_mul]

theorem contractMul_add_left (a a' b : Vector) :
    contractMul (a+a') b=contractMul a b+contractMul a' b := by
  funext k
  simp only [Pi.add_apply,contractMul_eq,mul_add,add_mul,Finset.sum_add_distrib]

theorem contractMul_add_right (a b b' : Vector) :
    contractMul a (b+b')=contractMul a b+contractMul a b' := by
  funext k
  simp only [Pi.add_apply,contractMul_eq,mul_add,add_mul,Finset.sum_add_distrib]

theorem contractMul_smul_left (z : ℂ) (a b : Vector) :
    contractMul (z • a) b=z • contractMul a b := by
  funext k
  simp only [Pi.smul_apply,contractMul_eq,smul_eq_mul,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem contractMul_smul_right (z : ℂ) (a b : Vector) :
    contractMul a (z • b)=z • contractMul a b := by
  funext k
  simp only [Pi.smul_apply,contractMul_eq,smul_eq_mul,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem functional_add (a b : Vector) : functional (a+b)=functional a+functional b := by
  simp [functional,Pi.add_apply,add_mul,Finset.sum_add_distrib]

theorem functional_smul (z : ℂ) (a : Vector) : functional (z • a)=z*functional a := by
  simp [functional,Pi.smul_apply,smul_eq_mul,mul_assoc,Finset.mul_sum]

/-- Exact finite source counterexample. Monoid laws, ideal conditions,
character obstruction and contracted complex algebra's associative
nondegenerate form all hold for the same actual multiplication table. -/
theorem source_counterexample :
    (∀ a b c : M,mul (mul a b) c=mul a (mul b c)) ∧
    (∀ a : M,mul oneM a=a ∧ mul a oneM=a ∧ mul zeroM a=zeroM ∧ mul a zeroM=zeroM) ∧
    (∀ a b : M,Unit a→Unit b→mul a b=mul b a) ∧
    (∀ a b : M,Nonunit a→Nonunit (mul a b) ∧ Nonunit (mul b a)) ∧
    (∀ a b c d : M,Nonunit a→Nonunit b→Nonunit c→Nonunit d→mul (mul (mul a b) c) d=zeroM) ∧
    (∀ a b : M,mul a a=a→mul a b=mul b a) ∧
    (∀ a g : M,Unit g→∃ h : M,Unit h ∧ mul a g=mul h a) ∧
    (χ oneM=1 ∧ (∀ g : M,χ g≠0) ∧ (∀ g h : M,Unit g→Unit h→χ (mul g h)=χ g*χ h) ∧
      ∃ g : M,Unit g ∧ χ g≠1) ∧
    (∀ a b c : Vector,contractMul (contractMul a b) c=contractMul a (contractMul b c)) ∧
    (∀ a : Vector,(∀ b,functional (contractMul a b)=0)→a=0) ∧
    (∀ b : Vector,(∀ a,functional (contractMul a b)=0)→b=0) ∧
    ∃ a b : M,Ichi b ∧ ¬Ichi (mul a b) :=
  ⟨assoc,fun a => ⟨M_one_mul a,M_mul_one a,M_zero_mul a,M_mul_zero a⟩,units_commute,nonunits_ideal,
    nilpotent_four,central_idempotents,quotient_orbits,⟨char_one,char_nonzero,char_mul,char_nontrivial⟩,
    contractMul_assoc,frobenius_functional.1,frobenius_functional.2,ideal_failure⟩

end
end ShahFrobenius



#print axioms ShahFrobenius.assoc
#print axioms ShahFrobenius.M_one_mul
#print axioms ShahFrobenius.M_mul_one
#print axioms ShahFrobenius.M_zero_mul
#print axioms ShahFrobenius.M_mul_zero
#print axioms ShahFrobenius.units_exact
#print axioms ShahFrobenius.units_commute
#print axioms ShahFrobenius.unit_closed
#print axioms ShahFrobenius.nonunits_ideal
#print axioms ShahFrobenius.degree_cap
#print axioms ShahFrobenius.degree_nonunit
#print axioms ShahFrobenius.degree_add
#print axioms ShahFrobenius.nilpotent_four
#print axioms ShahFrobenius.nilpotent_not_three
#print axioms ShahFrobenius.idempotents_exact
#print axioms ShahFrobenius.central_idempotents
#print axioms ShahFrobenius.quotient_orbits
#print axioms ShahFrobenius.char_one
#print axioms ShahFrobenius.char_nonzero
#print axioms ShahFrobenius.char_mul
#print axioms ShahFrobenius.char_nontrivial
#print axioms ShahFrobenius.ideal_failure
#print axioms ShahFrobenius.explicit_stabilizers
#print axioms ShahFrobenius.inverse_right
#print axioms ShahFrobenius.inverse_left
#print axioms ShahFrobenius.coeff_expansion
#print axioms ShahFrobenius.product_form
#print axioms ShahFrobenius.right_test
#print axioms ShahFrobenius.left_test
#print axioms ShahFrobenius.left_nondegenerate
#print axioms ShahFrobenius.right_nondegenerate
#print axioms ShahFrobenius.frobenius_functional
#print axioms ShahFrobenius.embed_inj
#print axioms ShahFrobenius.embed_ne_zero
#print axioms ShahFrobenius.contractMul_eq
#print axioms ShahFrobenius.sum_select
#print axioms ShahFrobenius.C_assoc
#print axioms ShahFrobenius.sum_swap_inner
#print axioms ShahFrobenius.contractMul_assoc
#print axioms ShahFrobenius.form_associative
#print axioms ShahFrobenius.contractOne_mul
#print axioms ShahFrobenius.contractMul_one
#print axioms ShahFrobenius.contractMul_add_left
#print axioms ShahFrobenius.contractMul_add_right
#print axioms ShahFrobenius.contractMul_smul_left
#print axioms ShahFrobenius.contractMul_smul_right
#print axioms ShahFrobenius.functional_add
#print axioms ShahFrobenius.functional_smul
#print axioms ShahFrobenius.source_counterexample
