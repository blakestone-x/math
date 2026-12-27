import Mathlib.GroupTheory.Perm.DomMulAct
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Data.Sym.Card
import Mathlib.Tactic

set_option linter.unusedSectionVars false
namespace WeightedOccupancy
open scoped BigOperators
open Equiv Nat
variable {A B : Type*} [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]

def occupancy (f : A → B) (b : B) : ℕ :=
  (Finset.univ.filter fun a => f a=b).card

theorem occupancy_card (f : A → B) (b : B) :
    occupancy f b = Fintype.card {a // f a=b} := by
  rw [Fintype.card_subtype]
  rfl

theorem occupancy_sum (f : A → B) : ∑ b, occupancy f b = Fintype.card A := by
  exact (Finset.card_eq_sum_card_fiberwise (s := Finset.univ) (f := f)
    (t := Finset.univ) (fun a ha => Finset.mem_univ (f a))).symm.trans Finset.card_univ

def localKernel (f : A → B) : ℕ := ∏ b, (occupancy f b).factorial

theorem actual_stabilizer_card (f : A → B) :
    Fintype.card {p : Perm A // f ∘ p = f} = localKernel f := by
  rw [DomMulAct.stabilizer_card]
  simp_rw [← occupancy_card]
  rfl

def SameOccupancy (f g : A → B) : Prop := ∀ b, occupancy f b=occupancy g b

instance (f g : A→B) : Decidable (SameOccupancy f g) := by
  unfold SameOccupancy
  infer_instance

theorem permutation_preserves_occupancy (f : A→B) (p : Perm A) :
    SameOccupancy f (f ∘ p) := by
  intro b
  rw [occupancy_card,occupancy_card]
  apply Fintype.card_congr
  exact
    { toFun := fun a => ⟨p.symm a, by simpa [Function.comp_def] using a.2⟩
      invFun := fun a => ⟨p a,a.2⟩
      left_inv := by intro a; ext; simp
      right_inv := by intro a; ext; simp }

noncomputable def sameOccupancyPerm (f g : A → B) (h : SameOccupancy f g) : Perm A :=
  (Equiv.sigmaFiberEquiv g).symm.trans
    ((Equiv.sigmaCongrRight fun b => Fintype.equivOfCardEq
      (by rw [← occupancy_card,← occupancy_card]; exact (h b).symm)).trans
        (Equiv.sigmaFiberEquiv f))

theorem sameOccupancyPerm_spec (f g : A → B) (h : SameOccupancy f g) :
    f ∘ sameOccupancyPerm f g h = g := by
  funext a
  unfold sameOccupancyPerm
  simp only [Function.comp_apply,Equiv.trans_apply,Equiv.sigmaCongrRight_apply,
    Equiv.sigmaFiberEquiv_apply]
  exact (Fintype.equivOfCardEq (α := {x : A // g x = g a}) (β := {x : A // f x = g a}) _ ⟨a,rfl⟩).2

theorem sameOccupancy_iff (f g : A→B) :
    SameOccupancy f g ↔ ∃ p : Perm A, f ∘ p=g := by
  constructor
  · intro h
    exact ⟨sameOccupancyPerm f g h,sameOccupancyPerm_spec f g h⟩
  · rintro ⟨p,rfl⟩
    exact permutation_preserves_occupancy f p

def orbitMap (f : A→B) (p : Perm A) : {g : A→B // SameOccupancy f g} :=
  ⟨f ∘ p,permutation_preserves_occupancy f p⟩

noncomputable def orbitFiberEquiv (f : A→B) (g : {g : A→B // SameOccupancy f g}) :
    {p : Perm A // orbitMap f p=g} ≃ {p : Perm A // f ∘ p=f} := by
  let π := sameOccupancyPerm f g.1 g.2
  have hπ : f ∘ π = g.1 := sameOccupancyPerm_spec f g.1 g.2
  refine
    { toFun := fun p => ⟨π.symm.trans p.1,?_⟩
      invFun := fun p => ⟨π.trans p.1,?_⟩
      left_inv := ?_
      right_inv := ?_ }
  · have hp : f ∘ p.1 = g.1 := congrArg Subtype.val p.2
    funext a
    change f (p.1 (π.symm a)) = f a
    rw [show f (p.1 (π.symm a)) = g.1 (π.symm a) by exact congrFun hp _]
    rw [← hπ]
    simp
  · apply Subtype.ext
    funext a
    change f (p.1 (π a)) = g.1 a
    rw [show f (p.1 (π a)) = f (π a) by exact congrFun p.2 _]
    exact congrFun hπ _
  · intro p
    apply Subtype.ext
    ext a
    simp
  · intro p
    apply Subtype.ext
    ext a
    simp

theorem orbit_kernel_card (f : A→B) :
    (Fintype.card A).factorial =
      Fintype.card {g : A→B // SameOccupancy f g} * localKernel f := by
  calc
    _ = Fintype.card (Perm A) := (Fintype.card_perm).symm
    _ = Fintype.card (Σ g : {g : A→B // SameOccupancy f g}, {p : Perm A // orbitMap f p=g}) :=
      Fintype.card_congr (Equiv.sigmaFiberEquiv (orbitMap f)).symm
    _ = ∑ g : {g : A→B // SameOccupancy f g}, Fintype.card {p : Perm A // orbitMap f p=g} :=
      Fintype.card_sigma
    _ = _ := by
      simp_rw [fun g => Fintype.card_congr (orbitFiberEquiv f g),actual_stabilizer_card]
      simp

noncomputable def tupleMass (p : B→ℝ) (f : A→B) : ℝ := ∏ a, p (f a)

theorem tupleMass_occupancy (p : B→ℝ) (f : A→B) :
    tupleMass p f = ∏ b, (p b)^(occupancy f b) := by
  unfold tupleMass occupancy
  rw [← Finset.prod_fiberwise' Finset.univ f p]
  simp

theorem occupancy_mass_constant (p : B→ℝ) (f g : A→B) (h : SameOccupancy f g) :
    tupleMass p f = tupleMass p g := by
  rw [tupleMass_occupancy,tupleMass_occupancy]
  apply Finset.prod_congr rfl
  intro b hb
  rw [h b]

theorem localKernel_constant (f g : A→B) (h : SameOccupancy f g) :
    localKernel f = localKernel g := by
  unfold localKernel
  apply Finset.prod_congr rfl
  intro b hb
  rw [h b]

/-- Weighting actual tuples in the occupancy class by their coordinate
permutation kernel gives the factorial-canceled mass. -/
theorem weighted_class_mass (p : B→ℝ) (f : A→B) :
    ∑ g : {g : A→B // SameOccupancy f g},
      tupleMass p g.1*(localKernel g.1 : ℝ) =
      ((Fintype.card A).factorial:ℝ)*tupleMass p f := by
  have h (g : {g : A→B // SameOccupancy f g}) :
      tupleMass p g.1*(localKernel g.1 : ℝ) =
        tupleMass p f*(localKernel f : ℝ) := by
    rw [← occupancy_mass_constant p f g.1 g.2,← localKernel_constant f g.1 g.2]
  simp_rw [h]
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  rw [orbit_kernel_card f]
  push_cast
  ring

/-- The actual finite product class of a fiber-preserving coordinate
permutation and arbitrary scalar-unit choices at zero coordinates. -/
abbrev MonomialLocal (f : A→B) (zero : B) (units : ℕ) :=
  {p : Perm A // f ∘ p=f} × ({a // f a=zero} → Fin units)

theorem monomial_local_card (f : A→B) (zero : B) (units : ℕ) :
    Fintype.card (MonomialLocal f zero units) =
      localKernel f * units^(occupancy f zero) := by
  simp only [MonomialLocal,Fintype.card_prod,actual_stabilizer_card,Fintype.card_fun,Fintype.card_fin]
  rw [occupancy_card]

theorem tuple_mass_zero_multiplier (p : B→ℝ) (f : A→B) (zero : B) (units : ℕ)
    (a : ℝ) (hzero : p zero*units=a) (hother : ∀ b, b≠zero → p b=a) :
    tupleMass p f*(units:ℝ)^(occupancy f zero) = a^(Fintype.card A) := by
  rw [tupleMass_occupancy]
  have hf : (∏ b : B, (if b=zero then (units:ℝ) else 1)^(occupancy f b)) =
      (units:ℝ)^(occupancy f zero) := by
    rw [Finset.prod_eq_single zero]
    · simp
    · intro b hb hne; simp [hne]
    · simp
  rw [← hf,← Finset.prod_mul_distrib]
  simp_rw [← mul_pow]
  have he (b : B) : p b*(if b=zero then (units:ℝ) else 1) = a := by
    by_cases h : b=zero
    · subst b; simpa using hzero
    · simp [h,hother b h]
  simp_rw [he]
  rw [Finset.prod_pow_eq_pow_sum,occupancy_sum]

theorem monomial_weighted_class_mass (p : B→ℝ) (f : A→B) (zero : B) (units : ℕ)
    (a : ℝ) (hzero : p zero*units=a) (hother : ∀ b, b≠zero → p b=a) :
    ∑ g : {g : A→B // SameOccupancy f g},
      tupleMass p g.1*(Fintype.card (MonomialLocal g.1 zero units):ℝ) =
      ((Fintype.card A).factorial:ℝ)*a^(Fintype.card A) := by
  simp_rw [monomial_local_card,Nat.cast_mul,Nat.cast_pow]
  have h (g : {g : A→B // SameOccupancy f g}) :
      tupleMass p g.1*((localKernel g.1:ℝ)*(units:ℝ)^(occupancy g.1 zero)) =
      a^(Fintype.card A)*(localKernel f:ℝ) := by
    rw [← localKernel_constant f g.1 g.2]
    rw [mul_comm (localKernel f:ℝ),← mul_assoc,
      tuple_mass_zero_multiplier p g.1 zero units a hzero hother]
  simp_rw [h]
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  rw [orbit_kernel_card f]
  push_cast
  ring

theorem uniform_weighted_class (f : A→B) (p : ℝ) :
    ∑ g : {g : A→B // SameOccupancy f g},
      tupleMass (fun _=>p) g.1*(localKernel g.1:ℝ) =
      ((Fintype.card A).factorial:ℝ)*p^(Fintype.card A) := by
  rw [weighted_class_mass]
  simp [tupleMass]

noncomputable def geometricMass (r : ℝ) (k : ℕ) : ℝ := (1-r)*r^k

theorem geometric_normalized {r : ℝ} (hr : 0 ≤ r) (hr' : r < 1) :
    ∑' k : ℕ, geometricMass r k = 1 := by
  unfold geometricMass
  rw [tsum_mul_left,tsum_geometric_of_lt_one hr hr']
  exact mul_inv_cancel₀ (sub_ne_zero.mpr hr'.ne')

theorem geometric_equal_prob {r : ℝ} (hr : 0 ≤ r) (hr' : r < 1) :
    ∑' k : ℕ, geometricMass r k * geometricMass r k = (1-r)/(1+r) := by
  have he (k : ℕ) : geometricMass r k * geometricMass r k =
      (1-r)^2*(r^2)^k := by
    unfold geometricMass
    rw [← pow_mul, Nat.mul_comm 2 k, pow_mul]
    ring
  simp_rw [he]
  rw [tsum_mul_left,tsum_geometric_of_lt_one (by positivity) (by nlinarith)]
  have h1 : 1-r^2 ≠ 0 := by nlinarith
  have h2 : 1+r ≠ 0 := by positivity
  field_simp
  ring

theorem geometric_zero_prob (r : ℝ) : geometricMass r 0 = 1-r := by simp [geometricMass]

noncomputable def compositionMass (r : ℝ) (x : B→ℕ) : ℝ := ∏ b, geometricMass r (x b)
theorem composition_mass_formula (r : ℝ) (x : B→ℕ) :
    compositionMass r x = (1-r)^(Fintype.card B)*r^(∑ b,x b) := by
  unfold compositionMass geometricMass
  rw [Finset.prod_mul_distrib,Finset.prod_pow_eq_pow_sum]
  simp

theorem composition_mass_constant (r : ℝ) (x y : B→ℕ)
    (h : ∑ b,x b = ∑ b,y b) : compositionMass r x = compositionMass r y := by
  rw [composition_mass_formula,composition_mass_formula,h]

theorem saddle_geometric_equal (n b : ℝ) (hn : 0 ≤ n) (hb : 0 < b) :
    ∑' k : ℕ, geometricMass (n/(n+b)) k * geometricMass (n/(n+b)) k =
      1/(1+2*n/b) := by
  have hnb : 0 < n+b := by linarith
  rw [geometric_equal_prob (by positivity) ((div_lt_one hnb).mpr (by linarith))]
  field_simp
  ring

theorem saddle_geometric_zero (n b : ℝ) (hn : 0 ≤ n) (hb : 0 < b) :
    geometricMass (n/(n+b)) 0 = 1/(1+n/b) := by
  rw [geometric_zero_prob]
  have hnb : 0 < n+b := by linarith
  field_simp
  ring

def compMultiset (x : B→ℕ) : Multiset B := ∑ b, Multiset.replicate (x b) b

theorem compMultiset_count (x : B→ℕ) (b : B) :
    (compMultiset x).count b = x b := by
  have he (S : Finset B) :
      (∑ c ∈ S, Multiset.replicate (x c) c : Multiset B).count b =
        ∑ c ∈ S, if c=b then x c else 0 := by
    induction S using Finset.induction_on with
    | empty => simp
    | insert a S ha ih =>
      rw [Finset.sum_insert ha,Finset.sum_insert ha,Multiset.count_add,ih,Multiset.count_replicate]
  rw [compMultiset,he]
  simp

theorem compMultiset_card (x : B→ℕ) : (compMultiset x).card = ∑ b,x b := by
  have h := Multiset.sum_count_eq_card (m := compMultiset x) (s := Finset.univ)
      (fun _ _ => Finset.mem_univ _)
  simp_rw [compMultiset_count] at h
  exact h.symm

/-- Actual weak compositions as the usual size-n multiset type. -/
def compositionEquiv (n : ℕ) : {x : B→ℕ // ∑ b,x b=n} ≃ Sym B n where
  toFun x := Sym.mk (compMultiset x.1) ((compMultiset_card x.1).trans x.2)
  invFun s := ⟨fun b => (s.1 : Multiset B).count b,
    (Multiset.sum_count_eq_card (m := s.1) (s := Finset.univ)
      (fun _ _ => Finset.mem_univ _)).trans s.2⟩
  left_inv x := by
    apply Subtype.ext
    funext b
    exact compMultiset_count x.1 b
  right_inv s := by
    apply Subtype.ext
    apply Multiset.ext.mpr
    intro b
    exact compMultiset_count _ b

noncomputable instance (n : ℕ) : Fintype {x : B→ℕ // ∑ b,x b=n} :=
  Fintype.ofEquiv (Sym B n) (compositionEquiv n).symm

theorem composition_count (n : ℕ) :
    Fintype.card {x : B→ℕ // ∑ b,x b=n} = (Fintype.card B+n-1).choose n := by
  rw [Fintype.card_congr (compositionEquiv n),Sym.card_sym_eq_choose]

theorem conditioned_uniform (n : ℕ) {r : ℝ} (hr : 0 < r) (hr' : r<1)
    (x : {x : B→ℕ // ∑ b,x b=n}) :
    compositionMass r x.1 / (∑ y : {x : B→ℕ // ∑ b,x b=n}, compositionMass r y.1) =
      1/(Fintype.card {x : B→ℕ // ∑ b,x b=n}:ℝ) := by
  have h (y : {x : B→ℕ // ∑ b,x b=n}) :
      compositionMass r y.1 = (1-r)^(Fintype.card B)*r^n := by
    rw [composition_mass_formula,y.2]
  simp_rw [h]
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  have hm : 0 < (1-r)^(Fintype.card B)*r^n := by
    have hh : 0 < 1-r := by linarith
    positivity
  have hne : Nonempty {x : B→ℕ // ∑ b,x b=n} := ⟨x⟩
  have hc : (0:ℝ)<Fintype.card {x : B→ℕ // ∑ b,x b=n} := by exact_mod_cast Fintype.card_pos
  field_simp
  exact div_self (pow_ne_zero _ (sub_ne_zero.mpr hr'.ne'))

noncomputable def compTupleEquiv (n : ℕ) (x : {x : B→ℕ // ∑ b,x b=n}) :
    Fin n ≃ (Σ b : B, Fin (x.1 b)) :=
  Fintype.equivOfCardEq (by rw [Fintype.card_fin,Fintype.card_sigma]; simp [x.2])

noncomputable def compTuple (n : ℕ) (x : {x : B→ℕ // ∑ b,x b=n}) : Fin n → B :=
  fun i => (compTupleEquiv n x i).1

noncomputable def compTupleFiber (n : ℕ) (x : {x : B→ℕ // ∑ b,x b=n}) (b : B) :
    {i : Fin n // compTuple n x i=b} ≃ Fin (x.1 b) where
  toFun i := Fin.cast (congrArg x.1 i.2) (compTupleEquiv n x i.1).2
  invFun j := ⟨(compTupleEquiv n x).symm ⟨b,j⟩,by simp [compTuple]⟩
  left_inv i := by
    apply Subtype.ext
    apply (compTupleEquiv n x).injective
    simp only [Equiv.apply_symm_apply]
    obtain ⟨i,h⟩ := i
    apply Sigma.ext
    · exact h.symm
    · have hcase : (compTupleEquiv n x i).1 = b := h
      cases hcase
      rfl
  right_inv j := by
    apply Fin.ext
    change ((compTupleEquiv n x) ((compTupleEquiv n x).symm ⟨b,j⟩)).2.val = j.val
    rw [Equiv.apply_symm_apply]

theorem compTuple_occupancy (n : ℕ) (x : {x : B→ℕ // ∑ b,x b=n}) (b : B) :
    occupancy (compTuple n x) b = x.1 b := by
  rw [occupancy_card,Fintype.card_congr (compTupleFiber n x b),Fintype.card_fin]

def tupleComposition {n : ℕ} (f : Fin n→B) : {x : B→ℕ // ∑ b,x b=n} :=
  ⟨occupancy f,by simpa using occupancy_sum f⟩

theorem tupleComposition_eq_iff {n : ℕ} (f : Fin n→B)
    (x : {x : B→ℕ // ∑ b,x b=n}) :
    tupleComposition f=x ↔ SameOccupancy (compTuple n x) f := by
  constructor
  · intro h b
    have he := congrFun (congrArg Subtype.val h) b
    rw [compTuple_occupancy]
    exact he.symm
  · intro h
    apply Subtype.ext
    funext b
    have he := h b
    rw [compTuple_occupancy] at he
    exact he.symm

def tupleCompositionFiber {n : ℕ} (x : {x : B→ℕ // ∑ b,x b=n}) :
    {f : Fin n→B // tupleComposition f=x} ≃
    {f : Fin n→B // SameOccupancy (compTuple n x) f} :=
  Equiv.subtypeEquiv (Equiv.refl _) (fun f => tupleComposition_eq_iff f x)

/-- Exact total uniform tuple law weighted by its actual permutation kernel:
n! times p^n times the weak-composition count. -/
theorem total_uniform_weighted (n : ℕ) (p : ℝ) :
    ∑ f : Fin n→B, tupleMass (fun _=>p) f*(localKernel f:ℝ) =
      (n.factorial:ℝ)*p^n*((Fintype.card B+n-1).choose n:ℝ) := by
  classical
  rw [← Fintype.sum_fiberwise tupleComposition]
  have h (x : {x : B→ℕ // ∑ b,x b=n}) :
      (∑ f : {f : Fin n→B // tupleComposition f=x},
        tupleMass (fun _=>p) f.1*(localKernel f.1:ℝ)) = (n.factorial:ℝ)*p^n := by
    rw [Fintype.sum_equiv (tupleCompositionFiber x) _
      (fun f : {f : Fin n→B // SameOccupancy (compTuple n x) f} =>
        tupleMass (fun _=>p) f.1*(localKernel f.1:ℝ)) (fun i => by rfl)]
    simpa using uniform_weighted_class (compTuple n x) p
  simp_rw [h]
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,composition_count]
  ring

/-- Exact total monomial local weighting; zero-coordinate extra factor and
nonzero label probabilities cancel into the same uniform composition law. -/
theorem total_monomial_weighted (n : ℕ) (p : B→ℝ) (zero : B) (units : ℕ)
    (a : ℝ) (hzero : p zero*units=a) (hother : ∀ b, b≠zero → p b=a) :
    ∑ f : Fin n→B, tupleMass p f*(Fintype.card (MonomialLocal f zero units):ℝ) =
      (n.factorial:ℝ)*a^n*((Fintype.card B+n-1).choose n:ℝ) := by
  classical
  rw [← Fintype.sum_fiberwise tupleComposition]
  have h (x : {x : B→ℕ // ∑ b,x b=n}) :
      (∑ f : {f : Fin n→B // tupleComposition f=x},
        tupleMass p f.1*(Fintype.card (MonomialLocal f.1 zero units):ℝ)) =
        (n.factorial:ℝ)*a^n := by
    rw [Fintype.sum_equiv (tupleCompositionFiber x) _
      (fun f : {f : Fin n→B // SameOccupancy (compTuple n x) f} =>
        tupleMass p f.1*(Fintype.card (MonomialLocal f.1 zero units):ℝ)) (fun i => by rfl)]
    simpa using monomial_weighted_class_mass p (compTuple n x) zero units a hzero hother
  simp_rw [h]
  simp only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul,composition_count]
  ring

end WeightedOccupancy
#print axioms WeightedOccupancy.occupancy
#print axioms WeightedOccupancy.occupancy_card
#print axioms WeightedOccupancy.occupancy_sum
#print axioms WeightedOccupancy.localKernel
#print axioms WeightedOccupancy.actual_stabilizer_card
#print axioms WeightedOccupancy.SameOccupancy
#print axioms WeightedOccupancy.permutation_preserves_occupancy
#print axioms WeightedOccupancy.sameOccupancyPerm
#print axioms WeightedOccupancy.sameOccupancyPerm_spec
#print axioms WeightedOccupancy.sameOccupancy_iff
#print axioms WeightedOccupancy.orbitMap
#print axioms WeightedOccupancy.orbitFiberEquiv
#print axioms WeightedOccupancy.orbit_kernel_card
#print axioms WeightedOccupancy.tupleMass
#print axioms WeightedOccupancy.tupleMass_occupancy
#print axioms WeightedOccupancy.occupancy_mass_constant
#print axioms WeightedOccupancy.localKernel_constant
#print axioms WeightedOccupancy.weighted_class_mass
#print axioms WeightedOccupancy.MonomialLocal
#print axioms WeightedOccupancy.monomial_local_card
#print axioms WeightedOccupancy.tuple_mass_zero_multiplier
#print axioms WeightedOccupancy.monomial_weighted_class_mass
#print axioms WeightedOccupancy.uniform_weighted_class
#print axioms WeightedOccupancy.geometricMass
#print axioms WeightedOccupancy.geometric_normalized
#print axioms WeightedOccupancy.geometric_equal_prob
#print axioms WeightedOccupancy.geometric_zero_prob
#print axioms WeightedOccupancy.compositionMass
#print axioms WeightedOccupancy.composition_mass_formula
#print axioms WeightedOccupancy.composition_mass_constant
#print axioms WeightedOccupancy.saddle_geometric_equal
#print axioms WeightedOccupancy.saddle_geometric_zero
#print axioms WeightedOccupancy.compMultiset
#print axioms WeightedOccupancy.compMultiset_count
#print axioms WeightedOccupancy.compMultiset_card
#print axioms WeightedOccupancy.compositionEquiv
#print axioms WeightedOccupancy.composition_count
#print axioms WeightedOccupancy.conditioned_uniform
#print axioms WeightedOccupancy.compTupleEquiv
#print axioms WeightedOccupancy.compTuple
#print axioms WeightedOccupancy.compTupleFiber
#print axioms WeightedOccupancy.compTuple_occupancy
#print axioms WeightedOccupancy.tupleComposition
#print axioms WeightedOccupancy.tupleComposition_eq_iff
#print axioms WeightedOccupancy.tupleCompositionFiber
#print axioms WeightedOccupancy.total_uniform_weighted
#print axioms WeightedOccupancy.total_monomial_weighted
