import Recover
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Analysis.PSeries
open scoped BigOperators
namespace Erdos318
def SignedPartitionProperty (A : Set ℕ) (w : ℕ→ℝ) : Prop :=
  ∀ X : Set ℕ,X⊆A→X.Nonempty→(A\X).Nonempty→
    ∃ U V : Finset ℕ, (↑U : Set ℕ)⊆X ∧ (↑V : Set ℕ)⊆A\X ∧
      U.Nonempty ∧ V.Nonempty ∧ weightSum w U=weightSum w V
noncomputable def tailWeight (A : Set ℕ) (w : ℕ→ℝ) (d : ℕ) (n : ℕ) : ℝ := by
  classical
  exact if n∈A ∧ d<n then w n else 0
theorem strict_tail_necessary {A : Set ℕ} {w : ℕ→ℝ}
    (hpos : ∀ n∈A,0<w n) (hanti : ∀ n∈A,∀ d∈A,n<d→w d<w n)
    (hunbounded : ∀ N,∃ n∈A,N<n) (hsum : ∀ d,Summable (tailWeight A w d))
    (hprop : SignedPartitionProperty A w) (d : ℕ) (hd : d∈A) :
    w d < ∑' n,tailWeight A w d n := by
  classical
  obtain ⟨n,hn,hnd⟩ := hunbounded d
  obtain ⟨U,V,hU,hV,hUne,hVne,heq⟩ := hprop {d}
    (by simpa using hd) ⟨d,by simp⟩ ⟨n,hn,by simp [hnd.ne']⟩
  have hUeq : U={d} := by
    ext x
    constructor
    · intro hx
      simpa using hU hx
    · intro hx
      have hx' : x=d := by simpa using hx
      obtain ⟨z,hz⟩ := hUne
      have hz' : z=d := by simpa using hU hz
      simpa [hx',hz'] using hz
  have hwV : weightSum w V=w d := by simpa [hUeq,weightSum] using heq.symm
  have hVgt (j : ℕ) (hj : j∈V) : d<j := by
    have hjA : j∈A := (hV hj).1
    have hjne : j≠d := by simpa using (hV hj).2
    by_contra! hle
    have hjlt : j<d := lt_of_le_of_ne hle hjne
    have hbig := hanti j hjA d hd hjlt
    have hs : w j≤weightSum w V := Finset.single_le_sum (fun i hi=>(hpos i (hV hi).1).le) hj
    linarith
  obtain ⟨k,hk,hkgt⟩ := hunbounded (max d (V.sup id))
  have hknV : k∉V := fun hh=>by
    have hv : k≤V.sup id := Finset.le_sup (f:=id) hh
    omega
  have hkd : d<k := by omega
  have hnonneg (i : ℕ) : 0≤tailWeight A w d i := by
    unfold tailWeight
    split
    next h => exact (hpos _ h.1).le
    · exact le_rfl
  have hf : (∑ i∈insert k V,tailWeight A w d i)≤∑' i,tailWeight A w d i :=
    (hsum d).sum_le_tsum _ (fun i hi=>hnonneg i)
  have hvsum : (∑ i∈V,tailWeight A w d i)=weightSum w V := by
    apply Finset.sum_congr rfl
    intro i hi
    simp [tailWeight,(hV hi).1,hVgt i hi]
  rw [Finset.sum_insert hknV,hvsum,hwV] at hf
  have htail : tailWeight A w d k=w k := by simp [tailWeight,hk,hkd]
  rw [htail] at hf
  linarith [hpos k hk]
noncomputable def reciprocalPower (r n : ℕ) : ℝ := ((n:ℝ)^r)⁻¹
theorem reciprocalPower_pos {r n : ℕ} (hn : 0<n) : 0<reciprocalPower r n := by
  unfold reciprocalPower
  positivity
theorem reciprocalPower_strict {r n d : ℕ} (hr : 0<r) (hn : 0<n) (hnd : n<d) :
    reciprocalPower r d<reciprocalPower r n := by
  unfold reciprocalPower
  have hd : 0<d := by omega
  apply (inv_lt_inv₀ (by positivity) (by positivity)).2
  exact pow_lt_pow_left₀ (by exact_mod_cast hnd) (by positivity) (by omega)
theorem reciprocalPower_necessary {A : Set ℕ} {r : ℕ} (hr : 0<r)
    (hA : ∀ n∈A,0<n) (hunbounded : ∀ N,∃ n∈A,N<n)
    (hsum : ∀ d,Summable (tailWeight A (reciprocalPower r) d))
    (hprop : SignedPartitionProperty A (reciprocalPower r)) (d : ℕ) (hd : d∈A) :
    reciprocalPower r d<∑' n,tailWeight A (reciprocalPower r) d n :=
  strict_tail_necessary (fun n hn=>reciprocalPower_pos (hA n hn))
    (fun n hn _ _ hnd=>reciprocalPower_strict hr (hA n hn) hnd) hunbounded hsum hprop d hd
theorem reciprocalPower_tail_summable {r : ℕ} (hr : 1<r) (A : Set ℕ) (d : ℕ) :
    Summable (tailWeight A (reciprocalPower r) d) := by
  classical
  apply Summable.of_nonneg_of_le (f:=reciprocalPower r)
  · intro n
    unfold tailWeight reciprocalPower
    split <;> positivity
  · intro n
    unfold tailWeight reciprocalPower
    split
    · exact le_rfl
    · positivity
  · exact Real.summable_nat_pow_inv.mpr hr
theorem full_integer_tail_necessary {r M : ℕ} (hr : 1<r) (hM : 0<M)
    (hp : SignedPartitionProperty (Set.Ici M) (reciprocalPower r)) :
    reciprocalPower r M<∑' n,tailWeight (Set.Ici M) (reciprocalPower r) M n :=
  reciprocalPower_necessary (A:=Set.Ici M) (by omega) (fun n hn=>lt_of_lt_of_le hM hn)
    (fun N=>⟨max N M+1,by change M≤max N M+1; omega,by omega⟩)
    (reciprocalPower_tail_summable hr _) hp M (Set.mem_Ici.mpr le_rfl)
end Erdos318

#print axioms Erdos318.SignedPartitionProperty
#print axioms Erdos318.tailWeight
#print axioms Erdos318.strict_tail_necessary
#print axioms Erdos318.reciprocalPower
#print axioms Erdos318.reciprocalPower_pos
#print axioms Erdos318.reciprocalPower_strict
#print axioms Erdos318.reciprocalPower_necessary
#print axioms Erdos318.reciprocalPower_tail_summable
#print axioms Erdos318.full_integer_tail_necessary
