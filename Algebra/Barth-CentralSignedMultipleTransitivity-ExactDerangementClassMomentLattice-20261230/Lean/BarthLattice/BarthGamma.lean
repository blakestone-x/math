import BarthLocalTable
import Mathlib.Algebra.GCDMonoid.Finset
open scoped BigOperators
namespace Barth

section Gamma

theorem gcd_column_mem {I:Type*} [DecidableEq I] (M:AddSubgroup Vec)
    (s:Finset I) (f:I→ℕ) (j:ℤ) (h:∀ i∈s,col (f i) j∈M) :
    col ((s.gcd f : ℕ):ℤ) j∈M := by
  induction s using Finset.induction_on with
  | empty =>
    rw [Finset.gcd_empty]
    have he:col ((0:ℕ):ℤ) j=(0:Vec):=by
      apply Prod.ext <;> simp [col]
    rw [he]
    exact M.zero_mem
  | @insert a s ha ih =>
    rw [Finset.gcd_insert]
    have h1:=h a (Finset.mem_insert_self _ _)
    have h2:=ih (fun i hi=>h i (Finset.mem_insert_of_mem hi))
    have h3:=M.add_mem (M.zsmul_mem h1 ((f a:ℤ).gcdA ((s.gcd f:ℕ):ℤ)))
      (M.zsmul_mem h2 ((f a:ℤ).gcdB ((s.gcd f:ℕ):ℤ)))
    have he:=Int.gcd_eq_gcd_ab (f a:ℤ) ((s.gcd f:ℕ):ℤ)
    rw [Int.gcd_natCast_natCast] at he
    have he': ((f a:ℤ).gcdA ((s.gcd f:ℕ):ℤ)) • col (f a) j +
      ((f a:ℤ).gcdB ((s.gcd f:ℕ):ℤ)) • col ((s.gcd f:ℕ):ℤ) j =
        col ((gcd (f a) (s.gcd f):ℕ):ℤ) j := by
      apply Prod.ext
      · change (f a:ℤ).gcdA ((s.gcd f:ℕ):ℤ)*(f a)+(f a:ℤ).gcdB ((s.gcd f:ℕ):ℤ)*((s.gcd f:ℕ):ℤ)=↑(Nat.gcd (f a) (s.gcd f))
        linear_combination -he
      · change (f a:ℤ).gcdA ((s.gcd f:ℕ):ℤ)*((f a:ℤ)*j)+(f a:ℤ).gcdB ((s.gcd f:ℕ):ℤ)*(((s.gcd f:ℕ):ℤ)*j)=↑(Nat.gcd (f a) (s.gcd f))*j
        linear_combination -j*he
    rwa [he'] at h3

def gammaSet (n j:ℕ) : Finset (Equiv.Perm (Fin n)) :=
  Finset.univ.filter fun g => g.cycleType.sum=n ∧ g.cycleType.count 2=j

def gamma (n j:ℕ) : ℕ := (gammaSet n j).gcd fun g=>classCount n g.cycleType

def gammaLattice (n:ℕ) : AddSubgroup Vec :=
  AddSubgroup.closure {v | ∃ j:ℕ, v=col (gamma n j) j}

theorem gamma_column_mem (n j:ℕ) : col (gamma n j) j∈momentLattice n := by
  unfold gamma
  apply gcd_column_mem
  intro g hg
  have he:(g.cycleType.sum=n ∧ g.cycleType.count 2=j):=by simpa [gammaSet] using hg
  rw [←he.2]
  exact actual_class_column_mem ⟨he.1,fun _ ha=>Equiv.Perm.two_le_of_mem_cycleType ha⟩

theorem momentLattice_eq_gamma (n:ℕ) : momentLattice n=gammaLattice n := by
  apply le_antisymm
  · apply (AddSubgroup.closure_le _).2
    rintro z ⟨ty,h,rfl⟩
    let j:=ty.count 2
    obtain ⟨g,hg⟩:∃ g:Equiv.Perm (Fin n),g.cycleType=ty :=
      (Equiv.Perm.exists_with_cycleType_iff (Fin n)).2 ⟨by rw [Fintype.card_fin,h.1],h.2⟩
    have hm:g∈gammaSet n j:=by simp [gammaSet,hg,h.1,j]
    have hdiv:gamma n j∣classCount n ty:=by
      have hd:=Finset.gcd_dvd (f:=fun g=>classCount n g.cycleType) hm
      change gamma n j ∣ classCount n g.cycleType at hd
      rwa [hg] at hd
    obtain ⟨a,ha⟩:=hdiv
    have hcol:col (gamma n j) j∈gammaLattice n:=AddSubgroup.subset_closure ⟨j,rfl⟩
    have he:col (classCount n ty) (ty.count 2)=(a:ℤ) • col (gamma n j) j:=by
      rw [ha,Nat.cast_mul]
      apply Prod.ext <;> simp [col,j] <;> ring
    rw [he]
    exact (gammaLattice n).zsmul_mem hcol _
  · apply (AddSubgroup.closure_le _).2
    rintro z ⟨j,rfl⟩
    exact gamma_column_mem n j

theorem sourceW_three : sourceW 3∈momentLattice 3 := by
  let ty:Multiset ℕ:={3}
  have ht:DerangementType 3 ty:=by simp [DerangementType,ty]
  have hc:=actual_class_factorial ht
  have hd:cycleDen ty=3:=cycleDen_single 3
  rw [hd] at hc
  have he:classCount 3 ty=2:=by norm_num [Nat.factorial] at hc; omega
  have hh:=actual_class_column_mem ht
  rw [he] at hh
  have hcount:ty.count 2=0:=by decide
  rw [hcount] at hh
  exact hh

/-- The two vectors occurring together in Barth's source for every n≥4. -/
theorem source_v_previous_w (n:ℕ) (hn:4≤n) :
    sourceV n∈gammaLattice n ∧ sourceW (n-1:ℕ)∈gammaLattice (n-1) := by
  rw [←momentLattice_eq_gamma,←momentLattice_eq_gamma]
  refine ⟨(barth_vw_membership n hn).1,?_⟩
  by_cases h:n=4
  · subst n
    exact sourceW_three
  · exact (barth_vw_membership (n-1) (by omega)).2

end Gamma

end Barth

#print axioms Barth.gcd_column_mem
#print axioms Barth.gamma_column_mem
#print axioms Barth.momentLattice_eq_gamma
#print axioms Barth.sourceW_three
#print axioms Barth.source_v_previous_w
