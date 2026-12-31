import Semigroup.Coverage
open scoped BigOperators
namespace SemigroupCover
set_option linter.unusedSectionVars false
variable {q : ℕ} [NeZero q] {I : Type*} [Fintype I] [DecidableEq I]

theorem missing_fraction_exact (V : Finset (I→ℤ)) (X : I→ZMod q) :
    missingFraction V X=(q-(V.image (fun w=>residueSum w X)).card : ℕ)/(q:ℝ) := by
  classical
  unfold missingFraction
  rw [sum_indicator,Nat.card_eq_fintype_card,Fintype.card_subtype]
  have he := attainable_residue_count V X
  have h : (Finset.univ.filter (fun r : ZMod q=>countAt V r X=0)).card =
      q-(V.image (fun w=>residueSum w X)).card := by omega
  rw [h]

theorem missing_fraction_tail_bound (V : Finset (I→ℤ)) (M : ℕ) (τ : ℝ) (hτ : 0<τ)
    (hne : V.Nonempty)
    (hsum : ∀ w∈V,∀ v∈V,∑ i,w i=∑ i,v i)
    (hpos : ∀ w∈V,0<∑ i,w i)
    (hunit : ∀ w∈V,∃ i,w i=1) (hb : ∀ w∈V,∀ i,0≤w i ∧ w i≤M)
    (hn : 2≤Fintype.card I) :
    avg (q:=q) (fun X=>indicator (τ<missingFraction V X))≤
      ((q:ℝ)/(V.card:ℝ)+(M:ℝ)^2*badPairs V/(V.card:ℝ)^2)/τ :=
  (missing_fraction_markov V τ hτ).trans
    (div_le_div_of_nonneg_right (avg_missing_fraction V M hne hsum hpos hunit hb hn) hτ.le)

def profileSum (w : I→ℤ) (a : I→ℕ) : ℕ := ∑ i,(w i).toNat*a i

theorem profileSum_mem (S : AddSubmonoid ℕ) (w : I→ℤ) (a : I→ℕ)
    (ha : ∀ i,a i∈S) : profileSum w a∈S := by
  unfold profileSum
  apply S.sum_mem
  intro i hi
  have he := S.nsmul_mem (ha i) (w i).toNat
  simpa [nsmul_eq_mul] using he

theorem profileSum_residue (w : I→ℤ) (a : I→ℕ) (hw : ∀ i,0≤w i) :
    (profileSum w a:ZMod q)=residueSum w (fun i=>(a i:ZMod q)) := by
  unfold profileSum residueSum
  push_cast
  apply Finset.sum_congr rfl
  intro i hi
  have he : (↑(w i).toNat:ℤ)=w i := Int.toNat_of_nonneg (hw i)
  have h := congrArg (fun z : ℤ=>(z:ZMod q)) he
  simpa only [Int.cast_natCast] using congrArg (fun z : ZMod q=>z*(a i:ZMod q)) h

theorem profile_residue_representatives (S : AddSubmonoid ℕ) (V : Finset (I→ℤ))
    (a : I→ℕ) (ha : ∀ i,a i∈S) (hw : ∀ w∈V,∀ i,0≤w i) (R : ℕ)
    (hR : ∀ w∈V,profileSum w a≤R)
    (y : ZMod q) (hy : y∈V.image (fun w=>residueSum w (fun i=>(a i:ZMod q)))) :
    ∃ x∈S,x≤R ∧ (x:ZMod q)=y := by
  obtain ⟨w,hwV,rfl⟩:=Finset.mem_image.mp hy
  exact ⟨profileSum w a,profileSum_mem S w a ha,hR w hwV,profileSum_residue w a (hw w hwV)⟩

theorem profile_shift_saturation (S : AddSubmonoid ℕ) (hq : q∈S) (V : Finset (I→ℤ))
    (a : I→ℕ) (ha : ∀ i,a i∈S) (hw : ∀ w∈V,∀ i,0≤w i) (R U : ℕ)
    (hR : ∀ w∈V,profileSum w a≤R) (k : ℕ) (fresh : Fin k→ℕ)
    (hFresh : ∀ j,fresh j∈S ∧ fresh j≤U)
    (hcover : ∀ y : ZMod q,∃ j : Fin k,y-(fresh j:ZMod q)∈
      V.image (fun w=>residueSum w (fun i=>(a i:ZMod q)))) :
    ∀ n≥R+U,n∈S :=
  modular_shift_saturation S hq R U _ k fresh hFresh
    (profile_residue_representatives S V a ha hw R hR) hcover

end SemigroupCover

#print axioms SemigroupCover.missing_fraction_exact
#print axioms SemigroupCover.missing_fraction_tail_bound
#print axioms SemigroupCover.profileSum
#print axioms SemigroupCover.profileSum_mem
#print axioms SemigroupCover.profileSum_residue
#print axioms SemigroupCover.profile_residue_representatives
#print axioms SemigroupCover.profile_shift_saturation
