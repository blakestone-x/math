import PrimeCoordinates
namespace Orthotope
open scoped BigOperators
variable {K : Type*} [Fintype K]

def primePool (k : K→ℕ) : Finset ℕ := Finset.univ.biUnion (fun x=> (k x).primeFactors)

abbrev PrimeIndex (k : K→ℕ) := {p:ℕ // p∈primePool k}

def primeBasis (k : K→ℕ) : PrimeIndex k→ℕ := Subtype.val

def primeExponents (k : K→ℕ) (x : K) : PrimeIndex k→ℕ :=
  fun p=>(k x).factorization p.val

theorem pool_prime (k : K→ℕ) (p : PrimeIndex k) : Nat.Prime (primeBasis k p) := by
  obtain ⟨x,_,hp⟩:=Finset.mem_biUnion.mp p.property
  exact Nat.prime_of_mem_primeFactors hp

theorem primeBasis_injective (k : K→ℕ) : Function.Injective (primeBasis k) :=
  Subtype.val_injective

theorem primePool_representation (k : K→ℕ) (hk : ∀ x,0<k x) (x : K) :
    orderNumber (primeBasis k) (primeExponents k x)=k x := by
  classical
  unfold orderNumber primeBasis primeExponents
  rw [←Finset.prod_subtype (primePool k) (fun _=>Iff.rfl) (fun p=>p^(k x).factorization p)]
  have hsub:(k x).primeFactors⊆primePool k := fun p hp=>Finset.mem_biUnion.mpr ⟨x,Finset.mem_univ _,hp⟩
  have he : (∏ p∈primePool k,p^(k x).factorization p)=∏ p∈(k x).primeFactors,p^(k x).factorization p := by
    symm
    apply Finset.prod_subset hsub
    intro p _ hp
    have h0 : (k x).factorization p=0 := by
      have hh : p∉(k x).factorization.support := hp
      exact Finsupp.notMem_support_iff.mp hh
    rw [h0,pow_zero]
  rw [he,←Nat.prod_factorization_eq_prod_primeFactors (· ^ ·),Nat.prod_factorization_pow_eq_self (hk x).ne']

noncomputable def originalOrders (k : K→ℕ) (hk : ∀ x,0<k x) : Set PositiveRat :=
  Set.range (fun x=>positiveNat (k x) (hk x))

theorem originalOrders_eq (k : K→ℕ) (hk : ∀ x,0<k x) :
    originalOrders k hk=integerOrders (primeBasis k) (fun p=>(pool_prime k p).pos) (Set.range (primeExponents k)) := by
  ext q
  constructor
  · rintro ⟨x,rfl⟩
    refine ⟨primeExponents k x,⟨x,rfl⟩,?_⟩
    have he:=primePool_representation k hk x
    apply Subtype.ext
    apply Units.ext
    change ratVal _=ratVal _
    rw [positiveNat_val,positiveNat_val,he]
  · rintro ⟨a,⟨x,rfl⟩,rfl⟩
    refine ⟨x,?_⟩
    have he:=primePool_representation k hk x
    apply Subtype.ext
    apply Units.ext
    change ratVal _=ratVal _
    rw [positiveNat_val,positiveNat_val,he]


-- A literal D-axis integer-grid arithmetic witness for every order in a
-- finite integer family, with no idealized prime-coordinate hypotheses.
theorem finite_orders_grid {D : ℕ} [NeZero D] (k : K→ℕ) (hk : ∀ x,0<k x)
    (hdiv : Nat.card (generatedRadicals D (originalOrders k hk))∣D) :
    ∃ ell : Fin D→ℝ, (∀ i,0<ell i) ∧
      ∀ x:K,∃ perm : Fin D≃Fin D,∃ n : Fin D→ℕ,
        (∀ i,0<n i) ∧
        (∀ i,(k x:ℝ)^(1/(D:ℝ))*ell i=(n i:ℝ)*ell (perm i)) ∧
        (∏ i,n i)=k x := by
  classical
  let p:=primeBasis k
  let A:=Set.range (primeExponents k)
  let H:=exponentGroup D A
  letI : Fintype H:=Fintype.ofFinite H
  have hd : Nat.card (generatedRadicals D (integerOrders p (fun j=>(pool_prime k j).pos) A))∣D := by
    rw [←originalOrders_eq k hk]
    exact hdiv
  obtain ⟨m,hm,hpos,hgrid⟩:=simultaneous_exact_grid_witness (D:=D) p (pool_prime k)
    (primeBasis_injective k) A hd
  have hc : Fintype.card (H×Fin m)=D := by
    rw [Fintype.card_prod,Fintype.card_fin]
    exact hm
  let E : Fin D≃(H×Fin m):=(Fintype.equivFinOfCardEq hc).symm
  refine ⟨fun i=>sideLength p (E i).1.val,fun i=>hpos (E i),?_⟩
  intro x
  let a:=primeExponents k x
  obtain ⟨hpn,⟨shift,hshift⟩,hprod⟩:=hgrid a ⟨x,rfl⟩
  let perm : Fin D≃Fin D := E.trans (shift.trans E.symm)
  refine ⟨perm,fun i=>gridMult p a (E i).1.val,fun i=>hpn (E i),?_,?_⟩
  · intro i
    have he:=hshift (E i)
    change (orderNumber p a:ℝ)^(1/(D:ℝ))*sideLength p (E i).1.val=
      (gridMult p a (E i).1.val:ℝ)*sideLength p (shift (E i)).1.val at he
    have hE : E (perm i)=shift (E i) := by simp [perm]
    change (k x:ℝ)^(1/(D:ℝ))*sideLength p (E i).1.val=(gridMult p a (E i).1.val:ℝ)*sideLength p (E (perm i)).1.val
    rw [hE,←primePool_representation k hk x]
    exact he
  · rw [Equiv.prod_comp E (fun y:H×Fin m=>gridMult p a y.1.val)]
    exact hprod.trans (primePool_representation k hk x)

end Orthotope
#print axioms Orthotope.primePool
#print axioms Orthotope.PrimeIndex
#print axioms Orthotope.primeBasis
#print axioms Orthotope.primeExponents
#print axioms Orthotope.pool_prime
#print axioms Orthotope.primeBasis_injective
#print axioms Orthotope.primePool_representation
#print axioms Orthotope.originalOrders
#print axioms Orthotope.originalOrders_eq
#print axioms Orthotope.finite_orders_grid
